CREATE OR REPLACE PACKAGE NAVIGATOR_SYS IS

module_                   CONSTANT VARCHAR2(6)      := 'FNDBAS';
service_                  CONSTANT VARCHAR2(30)     := 'FndNavigator';
lu_name_                  CONSTANT VARCHAR2(30)     := 'FndNavigator';
lu_type_                  CONSTANT VARCHAR2(30)     := 'SystemService';

-----------------------------------------------------------------------------
-------------------- PUBLIC DECLARATIONS ------------------------------------
-----------------------------------------------------------------------------

TYPE Entry_Rec IS RECORD
  (entry_name                fnd_navigator_entry_tab.entry_name%TYPE,
   label                     fnd_navigator_entry_tab.label%TYPE,
   entry_type                fnd_navigator_entry_tab.entry_type%TYPE,
   entry_command             fnd_navigator_entry_tab.entry_command%TYPE,
   client_origin             fnd_navigator_entry_tab.client_origin%TYPE,
   projection                fnd_navigator_entry_tab.projection%TYPE,
   selector                  fnd_navigator_entry_tab.selector%TYPE,
   action                    fnd_navigator_entry_tab.action%TYPE,
   filter                    fnd_navigator_entry_tab.filter%TYPE,
   layer_no                  fnd_navigator_entry_tab.layer_no%TYPE,
   context                   fnd_navigator_entry_tab.context%TYPE,
   home_for_entity           fnd_navigator_entry_tab.home_for_entity%TYPE,
   scope_id                  fnd_navigator_entry_tab.scope_id%TYPE,
   visibility                fnd_navigator_entry_tab.visibility%TYPE,
   rowkey                    fnd_navigator_entry_tab.rowkey%TYPE,
   "rowid"                   rowid);

TYPE Structure_Rec IS RECORD
  (parent_entry_name         fnd_navigator_structure_tab.parent_entry_name%TYPE,
   child_entry_name          fnd_navigator_structure_tab.child_entry_name%TYPE,
   client_origin             fnd_navigator_structure_tab.client_origin%TYPE,
   ordinal                   fnd_navigator_structure_tab.ordinal%TYPE,
   layer_no                  fnd_navigator_structure_tab.layer_no%TYPE,
   scope_id                  fnd_navigator_structure_tab.scope_id%TYPE,
   visibility                fnd_navigator_structure_tab.visibility%TYPE,
   hidden                    fnd_navigator_structure_tab.hidden%TYPE,
   rowkey                    fnd_navigator_structure_tab.rowkey%TYPE,
   "rowid"                   rowid);

TYPE Navigator_Rec IS RECORD
  (projection                VARCHAR2(200),
   client                    VARCHAR2(200),
   id                        NUMBER,
   scope_id                  VARCHAR2(100),
   name                      VARCHAR2(250),
   parent_id                 NUMBER,
   label                     VARCHAR2(250),
   page_type                 VARCHAR2(250),
   page                      VARCHAR2(250),
   dynamic_records           VARCHAR2(250),
   filter                    VARCHAR2(2000),
   sort_order                NUMBER,
   selector                  VARCHAR2(250),
   action                    VARCHAR2(250),
   entry_granted             VARCHAR2(5),
   context                   VARCHAR2(100),
   home_for_entity           VARCHAR2(30),
   hidden                    VARCHAR2(5)
 );

TYPE Navigator_Rec_Set IS TABLE OF Navigator_Rec;


-----------------------------------------------------------------------------
-------------------- LU SPECIFIC PUBLIC METHODS -----------------------------
-----------------------------------------------------------------------------
-- Insert_Navigator_Entries
--
-- Clean_Navigation_For_Client
--
-- Add_Menu
--
-- Add_Page_Navigation
--
-- Add_Lobby_Navigation
--
-- Add_Assistant_Navigation
--
-- Add_External_Navigation
--
-- Add_Internal_Navigation
--
-- Add_Report_Navigation
--
-- Add_Top_Menu_Item
--
-- Add_Menu_Structure_Item
--
-- Add_Tree_Navigation
--
-- Get_Next_Child_Ordinal
--
-- Validate_Parent_Menu
-----------------------------------------------------------------------------

PROCEDURE Insert_Navigator_Entries;

PROCEDURE Clean_Navigation_For_Client (
   client_ IN VARCHAR2,
   layer_no_ IN NUMBER DEFAULT 1 );

PROCEDURE Add_Menu (
   client_              IN VARCHAR2,
   item_                IN VARCHAR2,
   projection_          IN VARCHAR2,
   label_               IN VARCHAR2,
   layer_no_            IN NUMBER DEFAULT 1,
   scope_id_            IN VARCHAR2 DEFAULT 'global',
   visibility_          IN VARCHAR2 DEFAULT NULL,
   def_modified_date_   IN DATE DEFAULT NULL);

PROCEDURE Add_Page_Navigation (
   client_              IN VARCHAR2,
   item_                IN VARCHAR2,
   projection_          IN VARCHAR2,
   label_               IN VARCHAR2,
   page_name_           IN VARCHAR2,
   selector_            IN VARCHAR2 DEFAULT NULL,
   filter_              IN VARCHAR2 DEFAULT NULL,
   action_              IN VARCHAR2 DEFAULT NULL,
   layer_no_            IN NUMBER DEFAULT 1,
   home_for_entity_     IN VARCHAR2 DEFAULT NULL,
   scope_id_            IN VARCHAR2 DEFAULT 'global',
   visibility_          IN VARCHAR2 DEFAULT NULL,
   def_modified_date_   IN DATE DEFAULT NULL);

PROCEDURE Add_Lobby_Navigation (
   client_              IN VARCHAR2,
   item_                IN VARCHAR2,
   projection_          IN VARCHAR2,
   label_               IN VARCHAR2,
   lobby_guid_          IN VARCHAR2,
   layer_no_            IN NUMBER DEFAULT 1,
   scope_id_            IN VARCHAR2 DEFAULT 'global',
   visibility_          IN VARCHAR2 DEFAULT NULL,
   def_modified_date_   IN DATE DEFAULT NULL);

PROCEDURE Add_Assistant_Navigation (
   client_              IN VARCHAR2,
   item_                IN VARCHAR2,
   projection_          IN VARCHAR2,
   label_               IN VARCHAR2,
   assistant_name_      IN VARCHAR2,
   action_              IN VARCHAR2 DEFAULT NULL,
   layer_no_            IN NUMBER DEFAULT 1,
   scope_id_            IN VARCHAR2 DEFAULT 'global',
   visibility_          IN VARCHAR2 DEFAULT NULL,
   def_modified_date_   IN DATE DEFAULT NULL);

PROCEDURE Add_External_Navigation (
   client_              IN VARCHAR2,
   item_                IN VARCHAR2,
   projection_          IN VARCHAR2,
   label_               IN VARCHAR2,
   url_                 IN VARCHAR2,
   layer_no_            IN NUMBER DEFAULT 1,
   scope_id_            IN VARCHAR2 DEFAULT 'global',
   visibility_          IN VARCHAR2 DEFAULT NULL,
   def_modified_date_   IN DATE DEFAULT NULL);

PROCEDURE Add_Internal_Navigation (
   client_              IN VARCHAR2,
   item_                IN VARCHAR2,
   projection_          IN VARCHAR2,
   label_               IN VARCHAR2,
   url_                 IN VARCHAR2,
   layer_no_            IN NUMBER DEFAULT 1,
   scope_id_            IN VARCHAR2 DEFAULT 'global',
   visibility_          IN VARCHAR2 DEFAULT NULL,
   def_modified_date_   IN DATE DEFAULT NULL );

PROCEDURE Add_Report_Navigation (
   client_              IN VARCHAR2,
   item_                IN VARCHAR2,
   projection_          IN VARCHAR2,
   label_               IN VARCHAR2,
   report_name_         IN VARCHAR2,
   layer_no_            IN NUMBER DEFAULT 1,
   scope_id_            IN VARCHAR2 DEFAULT 'global',
   visibility_          IN VARCHAR2 DEFAULT NULL,
   def_modified_date_   IN DATE DEFAULT NULL);

PROCEDURE Add_Top_Menu_Item (
   client_              IN VARCHAR2,
   child_               IN VARCHAR2,
   child_item_          IN VARCHAR2,
   ordinal_             IN NUMBER,
   layer_no_            IN NUMBER DEFAULT 1,
   scope_id_            IN VARCHAR2 DEFAULT 'global',
   visibility_          IN VARCHAR2 DEFAULT NULL,
   hidden_              IN VARCHAR2 DEFAULT NULL,
   def_modified_date_   IN DATE DEFAULT NULL);

PROCEDURE Add_Menu_Structure_Item (
   client_              IN VARCHAR2,
   parent_              IN VARCHAR2,
   parent_item_         IN VARCHAR2,
   child_               IN VARCHAR2,
   child_item_          IN VARCHAR2,
   ordinal_             IN NUMBER,
   layer_no_            IN NUMBER DEFAULT 1,
   scope_id_            IN VARCHAR2 DEFAULT 'global',
   visibility_          IN VARCHAR2 DEFAULT NULL,
   hidden_              IN VARCHAR2 DEFAULT NULL,
   def_modified_date_   IN DATE DEFAULT NULL);

PROCEDURE Add_Tree_Navigation (
   client_              IN VARCHAR2,
   item_                IN VARCHAR2,
   projection_          IN VARCHAR2,
   label_               IN VARCHAR2,
   tree_name_           IN VARCHAR2,
   context_             IN VARCHAR2 DEFAULT NULL,
   layer_no_            IN NUMBER DEFAULT 1,
   scope_id_            IN VARCHAR2 DEFAULT 'global',
   visibility_          IN VARCHAR2 DEFAULT NULL,
   def_modified_date_   IN DATE DEFAULT NULL,
   home_for_entity_     IN VARCHAR2 DEFAULT NULL);

FUNCTION Get_Next_Child_Ordinal (
   origin_ IN VARCHAR2,
   name_ IN VARCHAR2,
   layer_no_ IN NUMBER ) RETURN VARCHAR2;

PROCEDURE Validate_Parent_Menu(
   parent_name_ IN VARCHAR2,
   parent_origin_ IN VARCHAR2 );

-----------------------------------------------------------------------------
-------------------- LU SPECIFIC PROTECTED METHODS --------------------------
-----------------------------------------------------------------------------
-- Edit_Navigation_
--
-- Edit_Menu_Structure_Item_
--
-- Get_Navigation_
--
-- Get_Menu_Structure_Item_
--
-- Delete_Navigation_
--
-- Delete_Menu_Structure_Item_
--
-- Remove_Draft_Configurations_
--
-- Load_Navigator_
--
-- Deploy_Navigator_Config_
-----------------------------------------------------------------------------

PROCEDURE Edit_Navigation_ (
   entry_type_ IN VARCHAR2,
   new_rec_ Entry_Rec );

PROCEDURE Edit_Menu_Structure_Item_ (
   new_rec_ Structure_Rec );

FUNCTION Get_Navigation_ (
   entry_name_ IN VARCHAR2,
   scope_id_   IN VARCHAR2,
   layer_no_   IN NUMBER ) RETURN Entry_Rec;

FUNCTION Get_Menu_Structure_Item_ (
   parent_entry_name_ IN VARCHAR2,
   child_entry_name_  IN VARCHAR2,
   scope_id_          IN VARCHAR2,
   layer_no_          IN NUMBER ) RETURN Structure_Rec;

PROCEDURE Delete_Navigation_ (
   rec_ Entry_Rec );

PROCEDURE Delete_Menu_Structure_Item_ (
   rec_ Structure_Rec );

PROCEDURE Remove_Draft_Configurations_ (
   scope_id_        IN VARCHAR2);

FUNCTION Load_Navigator_(navigator_type_ IN VARCHAR2 DEFAULT NULL,
                         scope_id_       IN VARCHAR2 DEFAULT NULL) RETURN Navigator_Rec_Set PIPELINED;

PROCEDURE Deploy_Navigator_Config_ (
   scope_id_    IN VARCHAR2,
   published_   IN VARCHAR2 DEFAULT 'TRUE');

-----------------------------------------------------------------------------
-------------------- FOUNDATION1 METHODS ------------------------------------
-----------------------------------------------------------------------------
-- Init
--   Framework method that initializes this package.
-----------------------------------------------------------------------------

--@PoReadOnly(Init)
PROCEDURE Init;

END NAVIGATOR_SYS;

