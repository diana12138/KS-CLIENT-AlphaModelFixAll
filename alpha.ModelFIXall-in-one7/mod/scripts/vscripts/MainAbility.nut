global function MainAbility_Init


void function MainAbility_Init()
{
	thread CompetitionSummaryGUI()
}

var MainAbilityDisplay = null
var AbilityDescriptDisplay = null

void function CompetitionSummaryGUI()
{
  	MainAbilityDisplay = RuiCreate($"ui/cockpit_console_text_top_left.rpak", clGlobal.topoCockpitHudPermanent, RUI_DRAW_COCKPIT, 0)
  	RuiSetInt( MainAbilityDisplay, "maxLines", 1 )
  	RuiSetInt( MainAbilityDisplay, "lineNum", 1 )
  	RuiSetFloat2( MainAbilityDisplay, "msgPos", < 0.700, 0.7, 0.0 > )
  	RuiSetString( MainAbilityDisplay, "msgText", "" )
  	RuiSetFloat( MainAbilityDisplay, "msgFontSize", 25.0 )
  	RuiSetFloat( MainAbilityDisplay, "msgAlpha", 1 )
  	RuiSetFloat( MainAbilityDisplay, "thicken", 0.0 )
 	RuiSetFloat3( MainAbilityDisplay, "msgColor", < 1.0, 1.0, 1.0 > )

	AbilityDescriptDisplay = RuiCreate($"ui/cockpit_console_text_top_left.rpak", clGlobal.topoCockpitHudPermanent, RUI_DRAW_COCKPIT, 0)
  	RuiSetInt( AbilityDescriptDisplay, "maxLines", 1 )
  	RuiSetInt( AbilityDescriptDisplay, "lineNum", 1 )
  	RuiSetFloat2( AbilityDescriptDisplay, "msgPos", < 0.700, 0.75, 0.0 > )
  	RuiSetString( AbilityDescriptDisplay, "msgText", "" )
  	RuiSetFloat( AbilityDescriptDisplay, "msgFontSize", 25.0 )
  	RuiSetFloat( AbilityDescriptDisplay, "msgAlpha", 1 )
  	RuiSetFloat( AbilityDescriptDisplay, "thicken", 0.0 )
 	RuiSetFloat3( AbilityDescriptDisplay, "msgColor", < 1.0, 1.0, 1.0 > )

	thread CompetitionSummaryMain()
}
void function CompetitionSummaryMain()
{
	while ( true ) 
	{
		WaitFrame()

		string title = ""
		string des = ""

		if ( GameRules_GetGameMode() != FD )
		{
			RuiSetFloat( MainAbilityDisplay, "msgAlpha", 0.0 )
			RuiSetFloat( AbilityDescriptDisplay, "msgAlpha", 0.0 )
			continue
		}
		if ( IsLobby() || IsMenuLevel() || IsWatchingReplay() )
		{
			RuiSetFloat( MainAbilityDisplay, "msgAlpha", 0.0 )
			RuiSetFloat( AbilityDescriptDisplay, "msgAlpha", 0.0 )
			continue
		}
		entity player = GetLocalClientPlayer()
        if ( player == null || IsSpectre(player) )
		{
			RuiSetFloat( MainAbilityDisplay, "msgAlpha", 0.0 )
			RuiSetFloat( AbilityDescriptDisplay, "msgAlpha", 0.0 )
			continue
		}
		if ( !IsAlive(player) )
		{
			RuiSetFloat( MainAbilityDisplay, "msgAlpha", 0.0 )
			RuiSetFloat( AbilityDescriptDisplay, "msgAlpha", 0.0 )
			continue
		}


		if ( player.IsTitan() )
		{
			RuiSetFloat( MainAbilityDisplay, "msgAlpha", 1 )
			RuiSetFloat( AbilityDescriptDisplay, "msgAlpha", 1 )

			//string titanName = GetTitanCharacterName( player )
			
			asset titanModelName = player.GetModelName()
			switch ( titanModelName )
			{
				case $"models/titans/light/titan_light_raptor.mdl":
				case $"models/titans/light/titan_light_northstar_prime.mdl":
					if ( player.GetModelName() == $"models/titans/light/titan_light_raptor.mdl" && player.GetSkin() == 3 )
					{
						// northstar_salvo
						RuiSetFloat3( MainAbilityDisplay, "msgColor", < 0.11, 0.11, 1.0 > )
						title += "核心能力：" + "\n" 
						title += "++ 全自動 40mm"
						RuiSetString( MainAbilityDisplay, "msgText", title )

						des += "適用於輕型泰坦的 40mm" + "\n"
						des += "全自動開火高效標記"
						RuiSetString( AbilityDescriptDisplay, "msgText", des )
					}
					else
					{
						RuiSetFloat3( MainAbilityDisplay, "msgColor", < 0.11, 0.11, 1.0 > )
						title += "核心能力：" + "\n" 
						title += "++ VIPER3 對地導彈"
						RuiSetString( MainAbilityDisplay, "msgText", title )

						des += "可以遠距離鎖定並延遲" + "\n"
						des += "引爆區域的空對地武器"
						RuiSetString( AbilityDescriptDisplay, "msgText", des )
					}
            		break
				
				case $"models/titans/light/titan_light_locust.mdl":
				case $"models/titans/light/titan_light_ronin_prime.mdl":
					RuiSetFloat3( MainAbilityDisplay, "msgColor", < 0.11, 0.11, 1.0 > )
					title += "核心能力：" + "\n" 
					title += "++ 電弧恢復力"
					RuiSetString( MainAbilityDisplay, "msgText", title )

					des += "電弧波每命中一具泰坦" + "\n"
					des += "會為自身恢復健康值：" + "\n"
					des += "700 電量 + 750 護盾"
					RuiSetString( AbilityDescriptDisplay, "msgText", des )
            		break
				
				case $"models/titans/medium/titan_medium_ajax.mdl":
				case $"models/titans/medium/titan_medium_ion_prime.mdl":
					RuiSetFloat3( MainAbilityDisplay, "msgColor", < 0.0, 0.4, 0.0 > )
					title += "核心能力：" + "\n" 
					title += "++ 相位轉換器"
					RuiSetString( MainAbilityDisplay, "msgText", title )

					des += "可隨意開關的相位轉移" + "\n"
					des += "在相位空間內自由活動"
					RuiSetString( AbilityDescriptDisplay, "msgText", des )
            		break

				case $"models/titans/medium/titan_medium_wraith.mdl":
				case $"models/titans/medium/titan_medium_tone_prime.mdl":
					RuiSetFloat3( MainAbilityDisplay, "msgColor", < 0.0, 0.4, 0.0 > )
					title += "核心能力：" + "\n" 
					title += "++ 連射填充器"
					RuiSetString( MainAbilityDisplay, "msgText", title )

					des += "按住右鍵瞄準使得 40mm" + "\n"
					des += "進行快速的連續射擊"
					RuiSetString( AbilityDescriptDisplay, "msgText", des )
            		break

				case $"models/titans/medium/titan_medium_vanguard.mdl":
					RuiSetFloat3( MainAbilityDisplay, "msgColor", < 0.0, 0.4, 0.0 > )
					title += "核心能力：" + "\n" 
					title += "++ 電量轉換"
					RuiSetString( MainAbilityDisplay, "msgText", title )

					des += "能量汲取會獲得額外電量" + "\n"
					des += "用電量轉換治療友方泰坦"
					RuiSetString( AbilityDescriptDisplay, "msgText", des )
            		break

				case $"models/titans/heavy/titan_heavy_deadbolt.mdl":
				case $"models/titans/heavy/titan_heavy_legion_prime.mdl":
					if ( player.GetModelName() == $"models/titans/heavy/titan_heavy_deadbolt.mdl" && player.GetSkin() == 4 )
					{
						// legion_sword
						RuiSetFloat3( MainAbilityDisplay, "msgColor", < 0.8, 0.4, 0.0 > )
						title += "核心能力：" + "\n" 
						title += "++ 重型大劍"
						RuiSetString( MainAbilityDisplay, "msgText", title )

						des += "能夠造成硬直的強大揮劍" + "\n"
						des += "劍核心會增幅擊退距離"
						RuiSetString( AbilityDescriptDisplay, "msgText", des )
					}
					else if ( player.GetModelName() == $"models/titans/heavy/titan_heavy_deadbolt.mdl" && player.GetSkin() == 3 )
					{
						// legion_salvo
						RuiSetFloat3( MainAbilityDisplay, "msgColor", < 0.8, 0.4, 0.0 > )
						title += "核心能力：" + "\n" 
						title += "++ 速射機炮"
						RuiSetString( MainAbilityDisplay, "msgText", title )

						des += "射速逐漸提高的機炮" + "\n"
						des += "默認裝備高爆彈藥"
						RuiSetString( AbilityDescriptDisplay, "msgText", des )
					}
					else
					{
						RuiSetFloat3( MainAbilityDisplay, "msgColor", < 0.8, 0.4, 0.0 > )
						title += "核心能力：" + "\n" 
						title += "++ 阻滯彈藥"
						RuiSetString( MainAbilityDisplay, "msgText", title )

						des += "獵殺者機炮命中敵方泰坦" + "\n"
						des += "使其大幅減速並減緩動作"
						RuiSetString( AbilityDescriptDisplay, "msgText", des )
					}
            		break

				case $"models/titans/heavy/titan_heavy_ogre.mdl":
				case $"models/titans/heavy/titan_heavy_scorch_prime.mdl":
					RuiSetFloat3( MainAbilityDisplay, "msgColor", < 0.8, 0.4, 0.0 > )
					title += "核心能力：" + "\n" 
					title += "++ 熱能反應護盾"
					RuiSetString( MainAbilityDisplay, "msgText", title )

					des += "熱能護盾開啟期間會" + "\n"
					des += "持續恢復泰坦防護罩"
					RuiSetString( AbilityDescriptDisplay, "msgText", des )
            		break

				case $"models/titans/buddy/titan_buddy.mdl":
					RuiSetFloat3( MainAbilityDisplay, "msgColor", < 0.0, 0.4, 0.0 > )
					title += "核心能力：" + "\n" 
					title += "++ 先鋒級機體"
					RuiSetString( MainAbilityDisplay, "msgText", title )

					des += "更強大的防禦" + "\n"
					des += "更高的機動性"
					RuiSetString( AbilityDescriptDisplay, "msgText", des )
            		break

				default:
					break
			}
			//RuiSetFloat( MainAbilityDisplay, "msgAlpha", 1 )
			//RuiSetString( MainAbilityDisplay, "msgText", title )
		}
		else
		{
			RuiSetFloat( MainAbilityDisplay, "msgAlpha", 0.0 )
			RuiSetFloat( AbilityDescriptDisplay, "msgAlpha", 0.0 )
		}
	}
	
}