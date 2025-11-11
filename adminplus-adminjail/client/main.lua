local L0_1, L1_1, L2_1, L3_1
L0_1 = false
L1_1 = RegisterNetEvent
L2_1 = "adminjail:setInAdminJail"
L1_1(L2_1)
L1_1 = AddEventHandler
L2_1 = "adminjail:setInAdminJail"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L0_1 = A0_2
  L1_2 = L0_1
  if L1_2 then
    L1_2 = SetEntityCoords
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = Config
    L3_2 = L3_2.jailLocation
    L3_2 = L3_2.x
    L4_2 = Config
    L4_2 = L4_2.jailLocation
    L4_2 = L4_2.y
    L5_2 = Config
    L5_2 = L5_2.jailLocation
    L5_2 = L5_2.z
    L6_2 = 0
    L7_2 = 0
    L8_2 = 0
    L9_2 = false
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  end
end
L1_1(L2_1, L3_1)
L1_1 = Citizen
L1_1 = L1_1.CreateThread
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = Config
  L0_2 = L0_2.DistanceCheck
  while true do
    L1_2 = 5000
    L2_2 = L0_1
    if L2_2 then
      L1_2 = 2500
      L2_2 = PlayerPedId
      L2_2 = L2_2()
      L3_2 = GetEntityCoords
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      L4_2 = vector3
      L5_2 = Config
      L5_2 = L5_2.jailLocation
      L5_2 = L5_2.x
      L6_2 = Config
      L6_2 = L6_2.jailLocation
      L6_2 = L6_2.y
      L7_2 = Config
      L7_2 = L7_2.jailLocation
      L7_2 = L7_2.z
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L4_2 = L3_2 - L4_2
      L4_2 = #L4_2
      if L0_2 < L4_2 then
        L5_2 = SetEntityCoords
        L6_2 = L2_2
        L7_2 = Config
        L7_2 = L7_2.jailLocation
        L7_2 = L7_2.x
        L8_2 = Config
        L8_2 = L8_2.jailLocation
        L8_2 = L8_2.y
        L9_2 = Config
        L9_2 = L9_2.jailLocation
        L9_2 = L9_2.z
        L10_2 = false
        L11_2 = false
        L12_2 = false
        L13_2 = false
        L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
        L5_2 = TriggerEvent
        L6_2 = "chatMessage"
        L7_2 = "SYSTEM"
        L8_2 = {}
        L9_2 = 255
        L10_2 = 0
        L11_2 = 0
        L8_2[1] = L9_2
        L8_2[2] = L10_2
        L8_2[3] = L11_2
        L9_2 = Config
        L9_2 = L9_2.DistanceMessage
        L5_2(L6_2, L7_2, L8_2, L9_2)
      end
    end
    L2_2 = Citizen
    L2_2 = L2_2.Wait
    L3_2 = L1_2
    L2_2(L3_2)
  end
end
L1_1(L2_1)
L1_1 = Citizen
L1_1 = L1_1.CreateThread
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  while true do
    L0_2 = 5000
    L1_2 = L0_1
    if L1_2 then
      L0_2 = 0
      L1_2 = pairs
      L2_2 = Config
      L2_2 = L2_2.DisabledControls
      L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
      for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
        L7_2 = DisableControlAction
        L8_2 = 0
        L9_2 = L6_2
        L10_2 = true
        L7_2(L8_2, L9_2, L10_2)
      end
    end
    L1_2 = Citizen
    L1_2 = L1_2.Wait
    L2_2 = L0_2
    L1_2(L2_2)
  end
end
L1_1(L2_1)
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = SendNUIMessage
  L2_2 = {}
  L2_2.type = "clipboard"
  L2_2.data = A0_2
  L1_2(L2_2)
  L1_2 = lib
  L1_2 = L1_2.notify
  L2_2 = {}
  L3_2 = Config
  L3_2 = L3_2.Strings
  L3_2 = L3_2.admin_menu_clipboard
  L4_2 = A0_2
  L3_2 = L3_2 .. L4_2
  L2_2.description = L3_2
  L2_2.type = "success"
  L1_2(L2_2)
end
copyToClipboard = L1_1
L1_1 = Config
L1_1 = L1_1.Framework
if 1 == L1_1 then
  L1_1 = RegisterNetEvent
  L2_1 = "adminjail:recdata"
  L1_1(L2_1)
  L1_1 = AddEventHandler
  L2_1 = "adminjail:recdata"
  function L3_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
    L2_2 = {}
    L3_2 = ipairs
    L4_2 = A0_2
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
    for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
      L9_2 = L8_2.firstname
      L10_2 = " "
      L11_2 = L8_2.lastname
      L12_2 = " ("
      L13_2 = L8_2.id
      L14_2 = ")"
      L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
      L10_2 = L8_2.reason
      L11_2 = L8_2.jail_time
      L11_2 = L11_2 / 60
      L12_2 = #L2_2
      L12_2 = L12_2 + 1
      L13_2 = {}
      L13_2.title = L9_2
      L14_2 = Config
      L14_2 = L14_2.Strings
      L14_2 = L14_2.admin_menu_reason
      L15_2 = L10_2
      L16_2 = Config
      L16_2 = L16_2.Strings
      L16_2 = L16_2.admin_menu_jail_time
      L17_2 = L11_2
      L18_2 = Config
      L18_2 = L18_2.Strings
      L18_2 = L18_2.minutes
      L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2
      L13_2.description = L14_2
      function L14_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
        L0_3 = Config
        L0_3 = L0_3.ckToggle
        if L0_3 then
          L0_3 = Config
          L0_3 = L0_3.unckToggle
          if L0_3 then
            L0_3 = lib
            L0_3 = L0_3.registerContext
            L1_3 = {}
            L1_3.id = "adminjail2"
            L2_3 = L8_2.firstname
            L3_3 = " "
            L4_3 = L8_2.lastname
            L2_3 = L2_3 .. L3_3 .. L4_3
            L1_3.title = L2_3
            L2_3 = {}
            L3_3 = {}
            L4_3 = Config
            L4_3 = L4_3.Strings
            L4_3 = L4_3.admin_menu_update_user_time
            L3_3.title = L4_3
            L4_3 = Config
            L4_3 = L4_3.Strings
            L4_3 = L4_3.admin_menu_update_user_time_desc
            L3_3.description = L4_3
            L3_3.icon = "user-plus"
            function L4_3()
              local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
              L0_4 = lib
              L0_4 = L0_4.inputDialog
              L1_4 = Config
              L1_4 = L1_4.Strings
              L1_4 = L1_4.admin_menu_update_user_time
              L2_4 = {}
              L3_4 = {}
              L3_4.type = "number"
              L4_4 = ""
              L5_4 = L8_2.firstname
              L6_4 = " "
              L7_4 = L8_2.lastname
              L8_4 = ""
              L4_4 = L4_4 .. L5_4 .. L6_4 .. L7_4 .. L8_4
              L3_4.label = L4_4
              L4_4 = Config
              L4_4 = L4_4.Strings
              L4_4 = L4_4.admin_menu_update_input_user_time_desc
              L3_4.description = L4_4
              L3_4.icon = "hashtag"
              L2_4[1] = L3_4
              L0_4 = L0_4(L1_4, L2_4)
              if not L0_4 then
                return
              end
              L1_4 = tonumber
              L2_4 = L0_4[1]
              L1_4 = L1_4(L2_4)
              if not L1_4 or 0 == L1_4 then
                L2_4 = lib
                L2_4 = L2_4.notify
                L3_4 = {}
                L4_4 = Config
                L4_4 = L4_4.Strings
                L4_4 = L4_4.admin_menu_name
                L3_4.title = L4_4
                L4_4 = Config
                L4_4 = L4_4.Strings
                L4_4 = L4_4.invalid_time
                L3_4.description = L4_4
                L3_4.type = "error"
                L2_4(L3_4)
                return
              end
              L2_4 = TriggerServerEvent
              L3_4 = "adminjail:upd"
              L4_4 = L8_2.id
              L5_4 = L1_4
              L6_4 = L8_2.firstname
              L7_4 = L8_2.lastname
              L2_4(L3_4, L4_4, L5_4, L6_4, L7_4)
            end
            L3_3.onSelect = L4_3
            L4_3 = {}
            L5_3 = Config
            L5_3 = L5_3.Strings
            L5_3 = L5_3.admin_menu_remove_admin_jail_title
            L4_3.title = L5_3
            L5_3 = Config
            L5_3 = L5_3.Strings
            L5_3 = L5_3.admin_menu_remove_admin_jail_desc
            L4_3.description = L5_3
            L4_3.icon = "user-minus"
            function L5_3()
              local L0_4, L1_4, L2_4, L3_4, L4_4
              L0_4 = TriggerServerEvent
              L1_4 = "adminjail:del"
              L2_4 = L8_2.id
              L3_4 = L8_2.firstname
              L4_4 = L8_2.lastname
              L0_4(L1_4, L2_4, L3_4, L4_4)
            end
            L4_3.onSelect = L5_3
            L5_3 = {}
            L6_3 = Config
            L6_3 = L6_3.Strings
            L6_3 = L6_3.admin_menu_remove_ck_title
            L5_3.title = L6_3
            L6_3 = Config
            L6_3 = L6_3.Strings
            L6_3 = L6_3.admin_menu_remove_ck_desc
            L5_3.description = L6_3
            L5_3.icon = "user-xmark"
            function L6_3()
              local L0_4, L1_4, L2_4, L3_4, L4_4
              L0_4 = TriggerServerEvent
              L1_4 = "adminjail:del:ck"
              L2_4 = L8_2.id
              L3_4 = L8_2.firstname
              L4_4 = L8_2.lastname
              L0_4(L1_4, L2_4, L3_4, L4_4)
            end
            L5_3.onSelect = L6_3
            L6_3 = {}
            L7_3 = Config
            L7_3 = L7_3.Strings
            L7_3 = L7_3.admin_menu_remove_copy_title
            L6_3.title = L7_3
            L7_3 = Config
            L7_3 = L7_3.Strings
            L7_3 = L7_3.admin_menu_remove_copy_desc
            L6_3.description = L7_3
            L6_3.icon = "copy"
            function L7_3()
              local L0_4, L1_4
              L0_4 = copyToClipboard
              L1_4 = L8_2.id
              L0_4(L1_4)
            end
            L6_3.onSelect = L7_3
            L7_3 = {}
            L8_3 = Config
            L8_3 = L8_3.Strings
            L8_3 = L8_3.admin_menu_remove_back_title
            L7_3.title = L8_3
            L8_3 = Config
            L8_3 = L8_3.Strings
            L8_3 = L8_3.admin_menu_remove_back_desc
            L7_3.description = L8_3
            L7_3.icon = "arrow-left"
            function L8_3()
              local L0_4, L1_4
              L0_4 = lib
              L0_4 = L0_4.showContext
              L1_4 = "jailData"
              L0_4(L1_4)
            end
            L7_3.onSelect = L8_3
            L2_3[1] = L3_3
            L2_3[2] = L4_3
            L2_3[3] = L5_3
            L2_3[4] = L6_3
            L2_3[5] = L7_3
            L1_3.options = L2_3
            L0_3(L1_3)
            L0_3 = lib
            L0_3 = L0_3.showContext
            L1_3 = "adminjail2"
            L0_3(L1_3)
        end
        else
          L0_3 = lib
          L0_3 = L0_3.registerContext
          L1_3 = {}
          L1_3.id = "adminjail2"
          L2_3 = L8_2.firstname
          L3_3 = " "
          L4_3 = L8_2.lastname
          L2_3 = L2_3 .. L3_3 .. L4_3
          L1_3.title = L2_3
          L2_3 = {}
          L3_3 = {}
          L4_3 = Config
          L4_3 = L4_3.Strings
          L4_3 = L4_3.admin_menu_update_user_time
          L3_3.title = L4_3
          L4_3 = Config
          L4_3 = L4_3.Strings
          L4_3 = L4_3.admin_menu_update_user_time_desc
          L3_3.description = L4_3
          L3_3.icon = "user-plus"
          function L4_3()
            local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
            L0_4 = lib
            L0_4 = L0_4.inputDialog
            L1_4 = Config
            L1_4 = L1_4.Strings
            L1_4 = L1_4.admin_menu_update_user_time
            L2_4 = {}
            L3_4 = {}
            L3_4.type = "number"
            L4_4 = ""
            L5_4 = L8_2.firstname
            L6_4 = " "
            L7_4 = L8_2.lastname
            L8_4 = ""
            L4_4 = L4_4 .. L5_4 .. L6_4 .. L7_4 .. L8_4
            L3_4.label = L4_4
            L4_4 = Config
            L4_4 = L4_4.Strings
            L4_4 = L4_4.admin_menu_update_input_user_time_desc
            L3_4.description = L4_4
            L3_4.icon = "hashtag"
            L2_4[1] = L3_4
            L0_4 = L0_4(L1_4, L2_4)
            if not L0_4 then
              return
            end
            L1_4 = tonumber
            L2_4 = L0_4[1]
            L1_4 = L1_4(L2_4)
            if not L1_4 or 0 == L1_4 then
              L2_4 = lib
              L2_4 = L2_4.notify
              L3_4 = {}
              L4_4 = Config
              L4_4 = L4_4.Strings
              L4_4 = L4_4.admin_menu_name
              L3_4.title = L4_4
              L4_4 = Config
              L4_4 = L4_4.Strings
              L4_4 = L4_4.invalid_time
              L3_4.description = L4_4
              L3_4.type = "error"
              L2_4(L3_4)
              return
            end
            L2_4 = TriggerServerEvent
            L3_4 = "adminjail:upd"
            L4_4 = L8_2.id
            L5_4 = L1_4
            L6_4 = L8_2.firstname
            L7_4 = L8_2.lastname
            L2_4(L3_4, L4_4, L5_4, L6_4, L7_4)
          end
          L3_3.onSelect = L4_3
          L4_3 = {}
          L5_3 = Config
          L5_3 = L5_3.Strings
          L5_3 = L5_3.admin_menu_remove_admin_jail_title
          L4_3.title = L5_3
          L5_3 = Config
          L5_3 = L5_3.Strings
          L5_3 = L5_3.admin_menu_remove_admin_jail_desc
          L4_3.description = L5_3
          L4_3.icon = "user-minus"
          function L5_3()
            local L0_4, L1_4, L2_4, L3_4, L4_4
            L0_4 = TriggerServerEvent
            L1_4 = "adminjail:del"
            L2_4 = L8_2.id
            L3_4 = L8_2.firstname
            L4_4 = L8_2.lastname
            L0_4(L1_4, L2_4, L3_4, L4_4)
          end
          L4_3.onSelect = L5_3
          L5_3 = {}
          L6_3 = Config
          L6_3 = L6_3.Strings
          L6_3 = L6_3.admin_menu_remove_copy_title
          L5_3.title = L6_3
          L6_3 = Config
          L6_3 = L6_3.Strings
          L6_3 = L6_3.admin_menu_remove_copy_desc
          L5_3.description = L6_3
          L5_3.icon = "copy"
          function L6_3()
            local L0_4, L1_4
            L0_4 = copyToClipboard
            L1_4 = L8_2.id
            L0_4(L1_4)
          end
          L5_3.onSelect = L6_3
          L6_3 = {}
          L7_3 = Config
          L7_3 = L7_3.Strings
          L7_3 = L7_3.admin_menu_remove_back_title
          L6_3.title = L7_3
          L7_3 = Config
          L7_3 = L7_3.Strings
          L7_3 = L7_3.admin_menu_remove_back_desc
          L6_3.description = L7_3
          L6_3.icon = "arrow-left"
          function L7_3()
            local L0_4, L1_4
            L0_4 = lib
            L0_4 = L0_4.showContext
            L1_4 = "jailData"
            L0_4(L1_4)
          end
          L6_3.onSelect = L7_3
          L2_3[1] = L3_3
          L2_3[2] = L4_3
          L2_3[3] = L5_3
          L2_3[4] = L6_3
          L1_3.options = L2_3
          L0_3(L1_3)
          L0_3 = lib
          L0_3 = L0_3.showContext
          L1_3 = "adminjail2"
          L0_3(L1_3)
        end
      end
      L13_2.onSelect = L14_2
      L2_2[L12_2] = L13_2
    end
    L3_2 = lib
    L3_2 = L3_2.registerContext
    L4_2 = {}
    L4_2.id = "jailData"
    L5_2 = Config
    L5_2 = L5_2.Strings
    L5_2 = L5_2.admin_menu_list
    L6_2 = "("
    L7_2 = A1_2
    L8_2 = ")"
    L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
    L4_2.title = L5_2
    L4_2.options = L2_2
    L3_2(L4_2)
    L3_2 = lib
    L3_2 = L3_2.showContext
    L4_2 = "jailData"
    L3_2(L4_2)
  end
  L1_1(L2_1, L3_1)
else
  L1_1 = Config
  L1_1 = L1_1.Framework
  if 2 == L1_1 then
    L1_1 = RegisterNetEvent
    L2_1 = "adminjail:recdata"
    L1_1(L2_1)
    L1_1 = AddEventHandler
    L2_1 = "adminjail:recdata"
    function L3_1(A0_2, A1_2)
      local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
      L2_2 = {}
      L3_2 = ipairs
      L4_2 = A0_2
      L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
      for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
        L9_2 = L8_2.firstname
        L10_2 = " "
        L11_2 = L8_2.lastname
        L12_2 = " ("
        L13_2 = L8_2.id
        L14_2 = ")"
        L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
        L10_2 = L8_2.reason
        L11_2 = L8_2.jail_time
        L11_2 = L11_2 / 60
        L12_2 = #L2_2
        L12_2 = L12_2 + 1
        L13_2 = {}
        L13_2.title = L9_2
        L14_2 = Config
        L14_2 = L14_2.Strings
        L14_2 = L14_2.admin_menu_reason
        L15_2 = L10_2
        L16_2 = Config
        L16_2 = L16_2.Strings
        L16_2 = L16_2.admin_menu_jail_time
        L17_2 = L11_2
        L18_2 = Config
        L18_2 = L18_2.Strings
        L18_2 = L18_2.minutes
        L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2
        L13_2.description = L14_2
        function L14_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
          L0_3 = Config
          L0_3 = L0_3.ckToggle
          if L0_3 then
            L0_3 = Config
            L0_3 = L0_3.unckToggle
            if L0_3 then
              L0_3 = lib
              L0_3 = L0_3.registerContext
              L1_3 = {}
              L1_3.id = "adminjail2"
              L2_3 = L8_2.firstname
              L3_3 = " "
              L4_3 = L8_2.lastname
              L2_3 = L2_3 .. L3_3 .. L4_3
              L1_3.title = L2_3
              L2_3 = {}
              L3_3 = {}
              L4_3 = Config
              L4_3 = L4_3.Strings
              L4_3 = L4_3.admin_menu_update_user_time
              L3_3.title = L4_3
              L4_3 = Config
              L4_3 = L4_3.Strings
              L4_3 = L4_3.admin_menu_update_user_time_desc
              L3_3.description = L4_3
              L3_3.icon = "user-plus"
              function L4_3()
                local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
                L0_4 = lib
                L0_4 = L0_4.inputDialog
                L1_4 = Config
                L1_4 = L1_4.Strings
                L1_4 = L1_4.admin_menu_update_user_time
                L2_4 = {}
                L3_4 = {}
                L3_4.type = "number"
                L4_4 = ""
                L5_4 = L8_2.firstname
                L6_4 = " "
                L7_4 = L8_2.lastname
                L8_4 = ""
                L4_4 = L4_4 .. L5_4 .. L6_4 .. L7_4 .. L8_4
                L3_4.label = L4_4
                L4_4 = Config
                L4_4 = L4_4.Strings
                L4_4 = L4_4.admin_menu_update_input_user_time_desc
                L3_4.description = L4_4
                L3_4.icon = "hashtag"
                L2_4[1] = L3_4
                L0_4 = L0_4(L1_4, L2_4)
                if not L0_4 then
                  return
                end
                L1_4 = tonumber
                L2_4 = L0_4[1]
                L1_4 = L1_4(L2_4)
                if not L1_4 or 0 == L1_4 then
                  L2_4 = lib
                  L2_4 = L2_4.notify
                  L3_4 = {}
                  L4_4 = Config
                  L4_4 = L4_4.Strings
                  L4_4 = L4_4.admin_menu_name
                  L3_4.title = L4_4
                  L4_4 = Config
                  L4_4 = L4_4.Strings
                  L4_4 = L4_4.invalid_time
                  L3_4.description = L4_4
                  L3_4.type = "error"
                  L2_4(L3_4)
                  return
                end
                L2_4 = TriggerServerEvent
                L3_4 = "adminjail:upd"
                L4_4 = L8_2.id
                L5_4 = L1_4
                L6_4 = L8_2.firstname
                L7_4 = L8_2.lastname
                L2_4(L3_4, L4_4, L5_4, L6_4, L7_4)
              end
              L3_3.onSelect = L4_3
              L4_3 = {}
              L5_3 = Config
              L5_3 = L5_3.Strings
              L5_3 = L5_3.admin_menu_remove_admin_jail_title
              L4_3.title = L5_3
              L5_3 = Config
              L5_3 = L5_3.Strings
              L5_3 = L5_3.admin_menu_remove_admin_jail_desc
              L4_3.description = L5_3
              L4_3.icon = "user-minus"
              function L5_3()
                local L0_4, L1_4, L2_4, L3_4, L4_4
                L0_4 = TriggerServerEvent
                L1_4 = "adminjail:del"
                L2_4 = L8_2.id
                L3_4 = L8_2.firstname
                L4_4 = L8_2.lastname
                L0_4(L1_4, L2_4, L3_4, L4_4)
              end
              L4_3.onSelect = L5_3
              L5_3 = {}
              L6_3 = Config
              L6_3 = L6_3.Strings
              L6_3 = L6_3.admin_menu_remove_ck_title
              L5_3.title = L6_3
              L6_3 = Config
              L6_3 = L6_3.Strings
              L6_3 = L6_3.admin_menu_remove_ck_desc
              L5_3.description = L6_3
              L5_3.icon = "user-xmark"
              function L6_3()
                local L0_4, L1_4, L2_4, L3_4, L4_4
                L0_4 = TriggerServerEvent
                L1_4 = "adminjail:del:ck"
                L2_4 = L8_2.id
                L3_4 = L8_2.firstname
                L4_4 = L8_2.lastname
                L0_4(L1_4, L2_4, L3_4, L4_4)
              end
              L5_3.onSelect = L6_3
              L6_3 = {}
              L7_3 = Config
              L7_3 = L7_3.Strings
              L7_3 = L7_3.admin_menu_remove_copy_title
              L6_3.title = L7_3
              L7_3 = Config
              L7_3 = L7_3.Strings
              L7_3 = L7_3.admin_menu_remove_copy_desc
              L6_3.description = L7_3
              L6_3.icon = "copy"
              function L7_3()
                local L0_4, L1_4
                L0_4 = copyToClipboard
                L1_4 = L8_2.id
                L0_4(L1_4)
              end
              L6_3.onSelect = L7_3
              L7_3 = {}
              L8_3 = Config
              L8_3 = L8_3.Strings
              L8_3 = L8_3.admin_menu_remove_back_title
              L7_3.title = L8_3
              L8_3 = Config
              L8_3 = L8_3.Strings
              L8_3 = L8_3.admin_menu_remove_back_desc
              L7_3.description = L8_3
              L7_3.icon = "arrow-left"
              function L8_3()
                local L0_4, L1_4
                L0_4 = lib
                L0_4 = L0_4.showContext
                L1_4 = "jailData"
                L0_4(L1_4)
              end
              L7_3.onSelect = L8_3
              L2_3[1] = L3_3
              L2_3[2] = L4_3
              L2_3[3] = L5_3
              L2_3[4] = L6_3
              L2_3[5] = L7_3
              L1_3.options = L2_3
              L0_3(L1_3)
              L0_3 = lib
              L0_3 = L0_3.showContext
              L1_3 = "adminjail2"
              L0_3(L1_3)
          end
          else
            L0_3 = lib
            L0_3 = L0_3.registerContext
            L1_3 = {}
            L1_3.id = "adminjail2"
            L2_3 = L8_2.firstname
            L3_3 = " "
            L4_3 = L8_2.lastname
            L2_3 = L2_3 .. L3_3 .. L4_3
            L1_3.title = L2_3
            L2_3 = {}
            L3_3 = {}
            L4_3 = Config
            L4_3 = L4_3.Strings
            L4_3 = L4_3.admin_menu_update_user_time
            L3_3.title = L4_3
            L4_3 = Config
            L4_3 = L4_3.Strings
            L4_3 = L4_3.admin_menu_update_user_time_desc
            L3_3.description = L4_3
            L3_3.icon = "user-plus"
            function L4_3()
              local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
              L0_4 = lib
              L0_4 = L0_4.inputDialog
              L1_4 = Config
              L1_4 = L1_4.Strings
              L1_4 = L1_4.admin_menu_update_user_time
              L2_4 = {}
              L3_4 = {}
              L3_4.type = "number"
              L4_4 = ""
              L5_4 = L8_2.firstname
              L6_4 = " "
              L7_4 = L8_2.lastname
              L8_4 = ""
              L4_4 = L4_4 .. L5_4 .. L6_4 .. L7_4 .. L8_4
              L3_4.label = L4_4
              L4_4 = Config
              L4_4 = L4_4.Strings
              L4_4 = L4_4.admin_menu_update_input_user_time_desc
              L3_4.description = L4_4
              L3_4.icon = "hashtag"
              L2_4[1] = L3_4
              L0_4 = L0_4(L1_4, L2_4)
              if not L0_4 then
                return
              end
              L1_4 = tonumber
              L2_4 = L0_4[1]
              L1_4 = L1_4(L2_4)
              if not L1_4 or 0 == L1_4 then
                L2_4 = lib
                L2_4 = L2_4.notify
                L3_4 = {}
                L4_4 = Config
                L4_4 = L4_4.Strings
                L4_4 = L4_4.admin_menu_name
                L3_4.title = L4_4
                L4_4 = Config
                L4_4 = L4_4.Strings
                L4_4 = L4_4.invalid_time
                L3_4.description = L4_4
                L3_4.type = "error"
                L2_4(L3_4)
                return
              end
              L2_4 = TriggerServerEvent
              L3_4 = "adminjail:upd"
              L4_4 = L8_2.id
              L5_4 = L1_4
              L6_4 = L8_2.firstname
              L7_4 = L8_2.lastname
              L2_4(L3_4, L4_4, L5_4, L6_4, L7_4)
            end
            L3_3.onSelect = L4_3
            L4_3 = {}
            L5_3 = Config
            L5_3 = L5_3.Strings
            L5_3 = L5_3.admin_menu_remove_admin_jail_title
            L4_3.title = L5_3
            L5_3 = Config
            L5_3 = L5_3.Strings
            L5_3 = L5_3.admin_menu_remove_admin_jail_desc
            L4_3.description = L5_3
            L4_3.icon = "user-minus"
            function L5_3()
              local L0_4, L1_4, L2_4, L3_4, L4_4
              L0_4 = TriggerServerEvent
              L1_4 = "adminjail:del"
              L2_4 = L8_2.id
              L3_4 = L8_2.firstname
              L4_4 = L8_2.lastname
              L0_4(L1_4, L2_4, L3_4, L4_4)
            end
            L4_3.onSelect = L5_3
            L5_3 = {}
            L6_3 = Config
            L6_3 = L6_3.Strings
            L6_3 = L6_3.admin_menu_remove_copy_title
            L5_3.title = L6_3
            L6_3 = Config
            L6_3 = L6_3.Strings
            L6_3 = L6_3.admin_menu_remove_copy_desc
            L5_3.description = L6_3
            L5_3.icon = "copy"
            function L6_3()
              local L0_4, L1_4
              L0_4 = copyToClipboard
              L1_4 = L8_2.id
              L0_4(L1_4)
            end
            L5_3.onSelect = L6_3
            L6_3 = {}
            L7_3 = Config
            L7_3 = L7_3.Strings
            L7_3 = L7_3.admin_menu_remove_back_title
            L6_3.title = L7_3
            L7_3 = Config
            L7_3 = L7_3.Strings
            L7_3 = L7_3.admin_menu_remove_back_desc
            L6_3.description = L7_3
            L6_3.icon = "arrow-left"
            function L7_3()
              local L0_4, L1_4
              L0_4 = lib
              L0_4 = L0_4.showContext
              L1_4 = "jailData"
              L0_4(L1_4)
            end
            L6_3.onSelect = L7_3
            L2_3[1] = L3_3
            L2_3[2] = L4_3
            L2_3[3] = L5_3
            L2_3[4] = L6_3
            L1_3.options = L2_3
            L0_3(L1_3)
            L0_3 = lib
            L0_3 = L0_3.showContext
            L1_3 = "adminjail2"
            L0_3(L1_3)
          end
        end
        L13_2.onSelect = L14_2
        L2_2[L12_2] = L13_2
      end
      L3_2 = lib
      L3_2 = L3_2.registerContext
      L4_2 = {}
      L4_2.id = "jailData"
      L5_2 = Config
      L5_2 = L5_2.Strings
      L5_2 = L5_2.admin_menu_list
      L6_2 = "("
      L7_2 = A1_2
      L8_2 = ")"
      L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
      L4_2.title = L5_2
      L4_2.options = L2_2
      L3_2(L4_2)
      L3_2 = lib
      L3_2 = L3_2.showContext
      L4_2 = "jailData"
      L3_2(L4_2)
    end
    L1_1(L2_1, L3_1)
  else
    L1_1 = print
    L2_1 = "no framework found for adminjaillist menu"
    L1_1(L2_1)
  end
end
