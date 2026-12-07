CREATE OR REPLACE PACKAGE DATABASE_SYS IS

module_                   CONSTANT VARCHAR2(6)      := 'FNDBAS';
service_                  CONSTANT VARCHAR2(30)     := 'Database';
lu_name_                  CONSTANT VARCHAR2(30)     := 'Database';
lu_type_                  CONSTANT VARCHAR2(30)     := 'SystemService';

-----------------------------------------------------------------------------
-------------------- PUBLIC DECLARATIONS ------------------------------------
-----------------------------------------------------------------------------

SUBTYPE ColRec         IS Installation_SYS.ColRec;

SUBTYPE ColumnTabType  IS Installation_SYS.ColumnTabType;

SUBTYPE ColViewRec     IS Installation_SYS.ColViewRec;

SUBTYPE ColumnViewType IS Installation_SYS.ColumnViewType;

string_null_         CONSTANT VARCHAR2(15)   := 'STRING_NULL';

update_rowkey_job_   CONSTANT VARCHAR2(20)   := 'UPDATE_ROWKEY_JOB';

ORA_MAX_NAME_LEN            CONSTANT NUMBER :=  dbms_standard.ORA_MAX_NAME_LEN;


-----------------------------------------------------------------------------
-------------------- LU SPECIFIC PROTECTED METHODS --------------------------
-----------------------------------------------------------------------------
-- Feed_Rowkey_Worktable
--
-- Count_Rowkey_Records
--
-- Init_All_Packages_
--   Run all package initializations for packages including the
--   method named "Init". This routine is primary meant to be used
--   for performance purposes and to be able to keep the packaged
--   objects in shared pool.
--
-- First_Calendar_Date_
--
-- Last_Calendar_Date_
--
-- Read_Projection_Snapshot_
--
-- Read_User_Objects_Snapshot_
--
-- Revalidate_Schema_
--
-- Compile_Schema_
--
-- Rowkey_Update_
--
-- Rowkey_Update_
--
-- Rowkey_Stop_Update_
-----------------------------------------------------------------------------

PROCEDURE Feed_Rowkey_Worktable (
   table_name_   IN VARCHAR2,
   active_where_clause_ IN VARCHAR2,
   passive_where_clause_ IN VARCHAR2 DEFAULT NULL,
   priority_     IN NUMBER DEFAULT NULL  );

PROCEDURE Count_Rowkey_Records (
   table_name_ VARCHAR2 DEFAULT NULL );

PROCEDURE Init_All_Packages_ (
   dummy_ IN NUMBER );

--@PoReadOnly(First_Calendar_Date_)
FUNCTION First_Calendar_Date_ RETURN DATE DETERMINISTIC;

--@PoReadOnly(Last_Calendar_Date_)
FUNCTION Last_Calendar_Date_ RETURN DATE DETERMINISTIC;

PROCEDURE Read_Projection_Snapshot_;

PROCEDURE Read_User_Objects_Snapshot_ (
   list_new_invalids_ VARCHAR2 );

PROCEDURE Revalidate_Schema_ (
   schema_       IN VARCHAR2 );

PROCEDURE Compile_Schema_ (
   schema_       IN VARCHAR2,
   do_compile_   IN VARCHAR2 DEFAULT 'Y',
   whole_schema_ IN BOOLEAN DEFAULT FALSE );

PROCEDURE Rowkey_Update_ (
   chunk_size_       IN NUMBER,
   parallel_         IN VARCHAR2,
   exec_time_hrs_    IN NUMBER,
   alter_tables_     IN VARCHAR2,
   only_prio_tables_ IN VARCHAR2 );

PROCEDURE Rowkey_Update_ (
   attr_  IN VARCHAR2 );

PROCEDURE Rowkey_Stop_Update_;

-----------------------------------------------------------------------------
-------------------- LU SPECIFIC PUBLIC METHODS -----------------------------
-----------------------------------------------------------------------------
-- Get_SQL_Trace_Dir
--
-- List_Sd_To_Enable
--
-- List_Lobs_To_Convert
--
-- List_Rowkeys_To_Enable
--
-- Enable_Rowkey_Table
--
-- Enable_Rowkey
--
-- Is_Rowkey_Enabled
--
-- Is_Rowmovement_Enabled
--
-- Is_Table_Temporary
--
-- Log_Detail_Time_Stamp
--
-- Get_Installation_Mode
--
-- Add_Lob_Column
--
-- Alter_Lob_Column
--
-- Alter_Long_Column_To_Lob
--
-- Alter_Table
--
-- Alter_Table_Rowmovement
--
-- Alter_Table_Column
--
-- Analyze_Object
--
-- Check_System_Privilege
--
-- Column_Exist
--
-- Component_Exist
--
-- Get_Component_Version
--
-- Constraint_Exist
--
-- Context_Exist
--
-- Create_Constraint
--
-- Create_Context
--
-- Create_Directory
--
-- Create_Index
--
-- Create_Sequence
--
-- Create_Table
--
-- Create_Table_Iot
--
-- Create_Or_Replace_Table
--
-- Create_Or_Replace_Type
--
-- Create_Or_Replace_Type
--
-- Create_Type
--
-- Create_Type
--
-- Create_Or_Replace_Empty_View
--
-- Create_Temporary_Table
--
-- Create_Trigger
--
-- Format_Column
--
-- Format_Columns
--
-- Functionality_Exist
--
-- Get_Bind_Length
--
-- Get_First_Calendar_Date
--
-- Get_Last_Calendar_Date
--
-- Get_First_Character
--
-- Get_Last_Character
--
-- Get_Column_Nullable
--
-- Get_Column_Type
--
-- Get_Object_Type
--
-- Get_Index_Columns
--
-- Get_Index_Columns
--
-- Get_Index_Uniqueness
--
-- Get_Constraint_Columns
--
-- Get_Constraint_Columns
--
-- Get_Time_Offset
--
-- Index_Exist
--
-- Object_Exist
--
-- Rebuild_Index
--
-- Remove_All_Cons_And_Idx
--
-- Remove_Constraints
--
-- Remove_Indexes
--
-- Remove_Lob_Column
--
-- Remove_Materialized_View
--
-- Remove_Materialized_View_Log
--
-- Remove_Package
--
-- Remove_Sequence
--
-- Remove_Search_Domain
--
-- Remove_Table
--
-- Remove_Trigger
--
-- Remove_Type
--
-- Remove_View
--
-- Remove_Context
--
-- Remove_Projection
--
-- Remove_Client
--
-- Rename_Column
--
-- Rename_Table
--
-- Rename_Sequence
--
-- Rename_Constraint
--
-- Rename_Index
--
-- Reset_Column
--
-- Reset_Column_Table
--
-- Set_Column_Values
--
-- Set_Table_Column
--
-- Set_Table_Column
--
-- Set_View_Column_Values
--
-- Set_View_Column
--
-- Set_View_Column
--
-- Table_Exist
--
-- Trigger_Exist
--
-- View_Exist
--
-- Package_Exist
--
-- Primary_Key_Constraint_Exist
--
-- Mtrl_View_Exist
--
-- Mtrl_View_Log_Exist
--
-- Method_Exist
--
-- Register_Db_Patch
--
-- Is_Db_Patch_Registered
--
-- Clear_Db_Patch_Registration
--
-- Disable_Trigger
--
-- Enable_Trigger
--
-- Get_Database_Calendar
--
-- Get_Database_Host
--
-- Get_Database_Sid
--
-- Get_Database_Charset
--
-- Get_Database_Name
--
-- Get_Database_Version
--
-- Get_Database_Properties
--
-- Get_Formatted_Date
--
-- Get_Formatted_Datetime
--
-- Get_Formatted_Time
--
-- Get_Formatted_Timestamp
--
-- Asciistr
--
-- Asciistr_Xml
--
-- Unistr
--
-- Unistr_Xml
--
-- Db_To_File_Encoding
--
-- File_To_Db_Encoding
--
-- Get_Db_Encoding
--
-- Get_Default_File_Encoding
--
-- Get_File_Encoding
--
-- Set_Default_File_Encoding
--
-- Set_File_Encoding
--
-- Validate_File_Encoding
--
-- Comp_Patch_Registration
--
-- Comp_Patch_Is_Registered
--
-- Comp_Patch_Clear_Registration
--
-- Comp_Patch_Cps_Overwrite
--
-- Is_Clustered
--
-- Get_Compile_Error
--
-- Compile_Invalid_Object
--
-- Compile_All_Invalid_Objects
--
-- Compile_This_Object_Type
--
-- Count_Nodes
--
-- Get_Platform_Id
--
-- Get_Platform_Name
--
-- Get_Db_Os
--
-- Get_Db_Hardware
--
-- Get_Init_Ora_Parameter
--
-- Is_Unicode_Character_Set
--
-- Get_Tablespace_Name
--
-- Get_Lob_Freepools
--
-- Get_Chunk_Lob_Size
--
-- Get_Physical_Lob_Size
--
-- Get_Allocated_Lob_Size
--
-- Change_All_Clob_Row_Movement
--
-- Change_Lob_Row_Movement
--
-- Move_Lob_Segment
--
-- Move_Lob_Tablespace
--
-- Shrink_Lob_Segments
--
-- Move_Object
--
-- Grant_All_Objects_Ial
--
-- Grant_All
--
-- Validate_Password
--
-- Register_Cleanup_Table
--
-- Installation_Summary
--
-- Is_Rowkey_Enabled_Table
--
-- Handle_Lu_Modification
--   Use this method to update functionalities when ever an LU is modified (Key Rename, Lu Rename or both)
--   This should be called from a script in PostInstallation section of the installation.
--
-- Is_Valid_Oracle_Directory
--
-- Alter_Tablespace_
-----------------------------------------------------------------------------

--@PoReadOnly(Get_SQL_Trace_Dir)
FUNCTION Get_SQL_Trace_Dir  RETURN VARCHAR2;

PROCEDURE List_Sd_To_Enable (
   enable_sd_ IN VARCHAR2 );

PROCEDURE List_Lobs_To_Convert (
   convert_lobs_ IN VARCHAR2 );

PROCEDURE List_Rowkeys_To_Enable (
   enable_rowkey_ IN VARCHAR2,
   run_hours_     IN VARCHAR2 );

PROCEDURE Enable_Rowkey_Table (
   table_name_ IN VARCHAR2 );

PROCEDURE Enable_Rowkey (
   lu_               IN VARCHAR2,
   online_           IN VARCHAR2 DEFAULT 'TRUE',
   execution_date_   IN DATE DEFAULT NULL,
   compile_          IN VARCHAR2 DEFAULT 'TRUE' );

--@PoReadOnly(Is_Rowkey_Enabled)
FUNCTION Is_Rowkey_Enabled (
   lu_   IN VARCHAR2 ) RETURN VARCHAR2;

--@PoReadOnly(Is_Rowmovement_Enabled)
FUNCTION Is_Rowmovement_Enabled (
   table_name_   IN VARCHAR2 ) RETURN BOOLEAN;

--@PoReadOnly(Is_Table_Temporary)
FUNCTION Is_Table_Temporary (
   table_name_   IN VARCHAR2 ) RETURN BOOLEAN;

PROCEDURE Log_Detail_Time_Stamp (
   module_ IN VARCHAR2,
   type_   IN VARCHAR2,
   what_   IN VARCHAR2 );

--@PoReadOnly(Get_Installation_Mode)
FUNCTION Get_Installation_Mode RETURN BOOLEAN;

PROCEDURE Add_Lob_Column (
   table_name_  IN VARCHAR2,
   column_      IN ColRec,
   show_info_   IN BOOLEAN DEFAULT FALSE );

PROCEDURE Alter_Lob_Column (
   table_name_  IN VARCHAR2,
   column_      IN ColRec,
   show_info_   IN BOOLEAN DEFAULT FALSE );

PROCEDURE Alter_Long_Column_To_Lob (
   table_name_       IN VARCHAR2,
   column_name_      IN VARCHAR2,
   tablespace_       IN VARCHAR2,
   logging_          IN BOOLEAN DEFAULT TRUE,
   show_info_        IN BOOLEAN DEFAULT FALSE );

PROCEDURE Alter_Table (
   table_name_    IN VARCHAR2,
   columns_       IN ColumnTabType,
   show_info_     IN BOOLEAN DEFAULT FALSE );

PROCEDURE Alter_Table_Rowmovement (
   table_name_    IN VARCHAR2,
   enable_        IN BOOLEAN,
   show_info_     IN BOOLEAN DEFAULT FALSE );

PROCEDURE Alter_Table_Column (
   table_name_  IN VARCHAR2,
   alter_type_  IN VARCHAR2,
   column_      IN ColRec,
   show_info_   IN BOOLEAN DEFAULT FALSE );

PROCEDURE Analyze_Object (
   type_             IN VARCHAR2 DEFAULT 'TABLE',
   schema_           IN VARCHAR2 DEFAULT USER,
   object_name_      IN VARCHAR2,
   method_           IN VARCHAR2 DEFAULT 'AUTOMATIC',
   estimate_percent_ IN NUMBER   DEFAULT NULL,
   cascade_          IN VARCHAR2 DEFAULT 'FALSE' );

FUNCTION Check_System_Privilege (
   privilege_  IN VARCHAR2 ) RETURN BOOLEAN;

--@PoReadOnly(Column_Exist)
FUNCTION Column_Exist (
   table_name_  IN VARCHAR2,
   column_name_ IN VARCHAR2 ) RETURN BOOLEAN;

--@PoReadOnly(Component_Exist)
FUNCTION Component_Exist (
   module_ IN VARCHAR2 ) RETURN BOOLEAN;

--@PoReadOnly(Get_Component_Version)
FUNCTION Get_Component_Version (
   module_ IN VARCHAR2 ) RETURN VARCHAR2;

--@PoReadOnly(Constraint_Exist)
FUNCTION Constraint_Exist (
   constraint_name_  IN VARCHAR2 ) RETURN BOOLEAN;

--@PoReadOnly(Context_Exist)
FUNCTION Context_Exist (
   context_name_  IN VARCHAR2 ) RETURN BOOLEAN;

PROCEDURE Create_Constraint (
   table_name_      IN VARCHAR2,
   constraint_name_ IN VARCHAR2,
   columns_         IN ColumnTabType,
   type_            IN VARCHAR2 DEFAULT 'P',
   tablespace_      IN VARCHAR2 DEFAULT NULL,
   storage_         IN VARCHAR2 DEFAULT NULL,
   replace_         IN BOOLEAN  DEFAULT TRUE,
   show_info_       IN BOOLEAN  DEFAULT FALSE,
   use_index_        IN BOOLEAN  DEFAULT TRUE,
   reference_clause_ IN VARCHAR2 DEFAULT NULL,
   on_delete_clause_ IN VARCHAR2 DEFAULT NULL);

PROCEDURE Create_Context (
   context_name_     IN VARCHAR2,
   context_package_  IN VARCHAR2,
   initialized_      IN VARCHAR2 DEFAULT NULL,
   accessed_         IN VARCHAR2 DEFAULT NULL,
   show_info_        IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Create_Directory (
   directory_name_  IN VARCHAR2,
   path_            IN VARCHAR2,
   read_grant_      IN BOOLEAN  DEFAULT TRUE,
   write_grant_     IN BOOLEAN  DEFAULT TRUE,
   show_info_       IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Create_Index (
   table_name_      IN VARCHAR2,
   index_name_      IN VARCHAR2,
   columns_         IN ColumnTabType,
   type_            IN VARCHAR2 DEFAULT 'N',
   tablespace_      IN VARCHAR2 DEFAULT NULL,
   storage_         IN VARCHAR2 DEFAULT NULL,
   replace_         IN BOOLEAN  DEFAULT TRUE,
   show_info_       IN BOOLEAN  DEFAULT FALSE,
   exception_       IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Create_Sequence (
   sequence_     IN VARCHAR2,
   parameters_   IN VARCHAR2,
   show_info_    IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Create_Table (
   table_name_    IN VARCHAR2,
   columns_       IN ColumnTabType,
   tablespace_    IN VARCHAR2 DEFAULT NULL,
   storage_       IN VARCHAR2 DEFAULT NULL,
   show_info_     IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Create_Table_Iot (
   table_name_    IN VARCHAR2,
   columns_       IN ColumnTabType,
   primary_key_   IN ColumnTabType,
   tablespace_    IN VARCHAR2 DEFAULT NULL,
   storage_       IN VARCHAR2 DEFAULT NULL,
   show_info_     IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Create_Or_Replace_Table (
   table_name_    IN VARCHAR2,
   columns_       IN ColumnTabType,
   tablespace_    IN VARCHAR2 DEFAULT NULL,
   storage_       IN VARCHAR2 DEFAULT NULL,
   show_info_     IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Create_Or_Replace_Type (
   type_name_     IN VARCHAR2,
   columns_       IN ColumnTabType,
   show_info_     IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Create_Or_Replace_Type (
   type_name_     IN VARCHAR2,
   type_table_    IN VARCHAR2,
   show_info_     IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Create_Type (
   type_name_     IN VARCHAR2,
   columns_       IN ColumnTabType,
   show_info_     IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Create_Type (
type_name_     IN VARCHAR2,
type_table_    IN VARCHAR2,
show_info_     IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Create_Or_Replace_Empty_View (
   view_name_    IN VARCHAR2,
   columns_      IN ColumnViewType,
   lu_           IN VARCHAR2 DEFAULT NULL,
   module_       IN VARCHAR2 DEFAULT NULL,
   server_only_  IN VARCHAR2 DEFAULT NULL,
   show_info_    IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Create_Temporary_Table (
   table_name_    IN VARCHAR2,
   columns_       IN ColumnTabType,
   show_info_     IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Create_Trigger (
   trigger_name_  IN VARCHAR2,
   trigger_type_  IN VARCHAR2,
   dml_event_     IN VARCHAR2,
   columns_       IN ColumnTabType,
   table_name_    IN VARCHAR2,
   condition_     IN VARCHAR2,
   plsql_block_   IN VARCHAR2,
   show_info_     IN BOOLEAN  DEFAULT FALSE,
   disabled_      IN BOOLEAN  DEFAULT FALSE );

FUNCTION Format_Column (
   column_ IN ColRec,
   type_ IN VARCHAR2 DEFAULT 'TABLE' ) RETURN VARCHAR2;

FUNCTION Format_Columns (
   columns_ IN ColumnTabType,
   type_    IN VARCHAR2 DEFAULT 'TABLE' ) RETURN VARCHAR2;

--@PoReadOnly(Functionality_Exist)
FUNCTION Functionality_Exist (
   functionality_ IN VARCHAR2 ) RETURN VARCHAR2;

FUNCTION Get_Bind_Length (
   table_name_  IN VARCHAR2,
   column_name_ IN VARCHAR2 ) RETURN NUMBER;

--@PoReadOnly(Get_First_Calendar_Date)
FUNCTION Get_First_Calendar_Date RETURN DATE DETERMINISTIC;

--@PoReadOnly(Get_Last_Calendar_Date)
FUNCTION Get_Last_Calendar_Date RETURN DATE DETERMINISTIC;

--@PoReadOnly(Get_First_Character)
FUNCTION Get_First_Character RETURN VARCHAR2;

--@PoReadOnly(Get_Last_Character)
FUNCTION Get_Last_Character RETURN VARCHAR2;

FUNCTION Get_Column_Nullable (
   table_name_  IN VARCHAR2,
   column_name_ IN VARCHAR2 ) RETURN VARCHAR2;

FUNCTION Get_Column_Type (
   table_name_  IN VARCHAR2,
   column_name_ IN VARCHAR2 ) RETURN VARCHAR2;

FUNCTION Get_Object_Type (
   object_name_  IN VARCHAR2 ) RETURN VARCHAR2;

FUNCTION Get_Index_Columns (
   index_name_  IN VARCHAR2 ) RETURN VARCHAR2;

FUNCTION Get_Index_Columns (
   table_name_  IN VARCHAR2,
   index_name_  IN VARCHAR2 ) RETURN VARCHAR2;

FUNCTION Get_Index_Uniqueness (
   table_name_  IN VARCHAR2,
   index_name_  IN VARCHAR2 ) RETURN VARCHAR2;

--@PoReadOnly(Get_Constraint_Columns)
FUNCTION Get_Constraint_Columns (
   constraint_name_ IN VARCHAR2 ) RETURN VARCHAR2;

--@PoReadOnly(Get_Constraint_Columns)
FUNCTION Get_Constraint_Columns (
   table_name_      IN VARCHAR2,
   constraint_name_ IN VARCHAR2 ) RETURN VARCHAR2;

--@PoReadOnly(Get_Time_Offset)
FUNCTION Get_Time_Offset RETURN NUMBER;

--@PoReadOnly(Index_Exist)
FUNCTION Index_Exist (
   index_name_  IN VARCHAR2 ) RETURN BOOLEAN;

--@PoReadOnly(Object_Exist)
FUNCTION Object_Exist (
   object_name_  IN VARCHAR2,
   object_type_  IN VARCHAR2,
   status_       IN VARCHAR2 DEFAULT NULL ) RETURN BOOLEAN;

PROCEDURE Rebuild_Index (
   index_name_ IN VARCHAR2,
   show_info_  IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Remove_All_Cons_And_Idx (
   table_name_ IN VARCHAR2,
   show_info_  IN BOOLEAN DEFAULT FALSE );

PROCEDURE Remove_Constraints(
   table_name_      IN VARCHAR2,
   constraint_name_ IN VARCHAR2 DEFAULT '%',
   show_info_       IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Remove_Indexes (
   table_name_ IN VARCHAR2,
   index_name_ IN VARCHAR2 DEFAULT '%',
   show_info_  IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Remove_Lob_Column (
   table_name_  IN VARCHAR2,
   column_      IN ColRec,
   show_info_   IN BOOLEAN DEFAULT FALSE );

PROCEDURE Remove_Materialized_View (
   view_name_ IN VARCHAR2,
   show_info_ IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Remove_Materialized_View_Log (
   table_name_ IN VARCHAR2,
   show_info_  IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Remove_Package (
   package_name_   IN VARCHAR2,
   show_info_      IN BOOLEAN DEFAULT FALSE,
   remove_context_ IN BOOLEAN DEFAULT TRUE );

PROCEDURE Remove_Sequence (
   sequence_name_ IN VARCHAR2,
   show_info_     IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Remove_Search_Domain (
   search_domain_ IN VARCHAR2,
   show_info_ IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Remove_Table (
   table_name_ IN VARCHAR2,
   show_info_  IN BOOLEAN DEFAULT FALSE,
   purge_      IN BOOLEAN DEFAULT FALSE );

PROCEDURE Remove_Trigger (
   trigger_name_       IN VARCHAR2,
   show_info_          IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Remove_Type (
   type_name_       IN VARCHAR2,
   show_info_       IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Remove_View (
   view_name_ IN VARCHAR2,
   show_info_ IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Remove_Context (
   context_name_ IN VARCHAR2,
   show_info_    IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Remove_Projection (
   projection_name_ IN VARCHAR2,
   show_info_       IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Remove_Client (
   client_name_ IN VARCHAR2,
   show_info_   IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Rename_Column (
   table_name_       IN VARCHAR2,
   new_column_name_  IN VARCHAR2,
   old_column_name_  IN VARCHAR2,
   show_info_        IN BOOLEAN  DEFAULT FALSE,
   exception_        IN BOOLEAN  DEFAULT TRUE );

PROCEDURE Rename_Table (
   source_table_       IN VARCHAR2,
   target_table_       IN VARCHAR2,
   show_info_          IN BOOLEAN DEFAULT FALSE,
   exception_          IN BOOLEAN DEFAULT TRUE,
   remove_indexes_     IN BOOLEAN DEFAULT TRUE,
   remove_constraints_ IN BOOLEAN DEFAULT TRUE,
   remove_triggers_    IN BOOLEAN DEFAULT TRUE );

PROCEDURE Rename_Sequence (
   source_sequence_  IN VARCHAR2,
   target_sequence_  IN VARCHAR2,
   show_info_        IN BOOLEAN  DEFAULT FALSE,
   exception_        IN BOOLEAN DEFAULT TRUE );

PROCEDURE Rename_Constraint (
   table_name_         IN VARCHAR2,
   source_constraint_  IN VARCHAR2,
   target_constraint_  IN VARCHAR2,
   show_info_          IN BOOLEAN  DEFAULT FALSE,
   exception_          IN BOOLEAN  DEFAULT TRUE );

PROCEDURE Rename_Index (
   source_index_       IN VARCHAR2,
   target_index_       IN VARCHAR2,
   show_info_          IN BOOLEAN  DEFAULT FALSE,
   exception_          IN BOOLEAN  DEFAULT TRUE );

PROCEDURE Reset_Column (
   column_ IN OUT NOCOPY ColRec );

PROCEDURE Reset_Column_Table (
   columns_ IN OUT NOCOPY ColumnTabType );

FUNCTION Set_Column_Values (
   column_name_   IN     VARCHAR2,
   data_type_     IN     VARCHAR2 DEFAULT NULL,
   nullable_      IN     VARCHAR2 DEFAULT NULL,
   default_value_ IN     VARCHAR2 DEFAULT NULL,
   lob_parameter_ IN     VARCHAR2 DEFAULT NULL,
   keep_default_  IN     VARCHAR2 DEFAULT NULL ) RETURN ColRec;

PROCEDURE Set_Table_Column (
   columns_ IN OUT NOCOPY ColumnTabType,
   column_  IN     ColRec );

PROCEDURE Set_Table_Column (
   columns_       IN OUT NOCOPY ColumnTabType,
   column_name_   IN     VARCHAR2,
   data_type_     IN     VARCHAR2 DEFAULT NULL,
   nullable_      IN     VARCHAR2 DEFAULT NULL,
   default_value_ IN     VARCHAR2 DEFAULT NULL,
   lob_parameter_ IN     VARCHAR2 DEFAULT NULL,
   keep_default_  IN     VARCHAR2 DEFAULT NULL );

FUNCTION Set_View_Column_Values (
   column_name_    IN     VARCHAR2,
   column_source_  IN     VARCHAR2,
   column_comment_ IN     VARCHAR2 DEFAULT NULL ) RETURN ColViewRec;

PROCEDURE Set_View_Column (
   columns_ IN OUT NOCOPY ColumnViewType,
   column_  IN     ColViewRec );

PROCEDURE Set_View_Column (
   columns_        IN OUT NOCOPY ColumnViewType,
   column_name_    IN     VARCHAR2,
   column_source_  IN     VARCHAR2,
   column_comment_ IN     VARCHAR2 DEFAULT NULL);

--@PoReadOnly(Table_Exist)
FUNCTION Table_Exist (
   table_name_  IN VARCHAR2 ) RETURN BOOLEAN;

--@PoReadOnly(Trigger_Exist)
FUNCTION Trigger_Exist (
   trigger_name_  IN VARCHAR2 ) RETURN BOOLEAN;

--@PoReadOnly(View_Exist)
FUNCTION View_Exist (
   view_name_ IN VARCHAR2 ) RETURN BOOLEAN;

--@PoReadOnly(Package_Exist)
FUNCTION Package_Exist (
   package_name_ IN VARCHAR2 ) RETURN BOOLEAN;

--@PoReadOnly(Primary_Key_Constraint_Exist)
FUNCTION Primary_Key_Constraint_Exist (
   table_name_ IN VARCHAR2 ) RETURN BOOLEAN;

--@PoReadOnly(Mtrl_View_Exist)
FUNCTION Mtrl_View_Exist (
   mtrl_view_ IN VARCHAR2) RETURN BOOLEAN;

--@PoReadOnly(Mtrl_View_Log_Exist)
FUNCTION Mtrl_View_Log_Exist (
   mtrl_view_log_tbl_ IN VARCHAR2) RETURN BOOLEAN;

--@PoReadOnly(Method_Exist)
FUNCTION Method_Exist (
   package_name_ IN VARCHAR2,
   method_name_  IN VARCHAR2 ) RETURN BOOLEAN;

PROCEDURE Register_Db_Patch (
   module_       IN VARCHAR2,
   patch_number_ IN NUMBER,
   description_  IN VARCHAR2 DEFAULT NULL );

--@PoReadOnly(Is_Db_Patch_Registered)
FUNCTION Is_Db_Patch_Registered (
   module_       IN VARCHAR2,
   patch_number_ IN NUMBER ) RETURN BOOLEAN;

PROCEDURE Clear_Db_Patch_Registration (
   module_       IN VARCHAR2,
   patch_number_ IN NUMBER DEFAULT NULL );

PROCEDURE Disable_Trigger (
   trigger_name_ IN VARCHAR2,
   show_info_    IN BOOLEAN  DEFAULT FALSE );

PROCEDURE Enable_Trigger (
   trigger_name_ IN VARCHAR2,
   show_info_    IN BOOLEAN  DEFAULT FALSE );

--@PoReadOnly(Get_Database_Calendar)
FUNCTION Get_Database_Calendar RETURN VARCHAR2 DETERMINISTIC;

--@PoReadOnly(Get_Database_Host)
FUNCTION Get_Database_Host RETURN VARCHAR2;

--@PoReadOnly(Get_Database_Sid)
FUNCTION Get_Database_Sid RETURN VARCHAR2;

--@PoReadOnly(Get_Database_Charset)
FUNCTION Get_Database_Charset RETURN VARCHAR2;

--@PoReadOnly(Get_Database_Name)
FUNCTION Get_Database_Name RETURN VARCHAR2;

--@PoReadOnly(Get_Database_Version)
FUNCTION Get_Database_Version RETURN VARCHAR2;

PROCEDURE Get_Database_Properties (
   name_    OUT VARCHAR2,
   version_ OUT VARCHAR2,
   charset_ OUT VARCHAR2 );

--@PoReadOnly(Get_Formatted_Date)
FUNCTION Get_Formatted_Date (
   date_ IN DATE DEFAULT Sysdate ) RETURN VARCHAR2;

--@PoReadOnly(Get_Formatted_Datetime)
FUNCTION Get_Formatted_Datetime (
   date_ IN DATE DEFAULT Sysdate ) RETURN VARCHAR2;

--@PoReadOnly(Get_Formatted_Time)
FUNCTION Get_Formatted_Time (
   date_ IN DATE DEFAULT Sysdate ) RETURN VARCHAR2;

--@PoReadOnly(Get_Formatted_Timestamp)
FUNCTION Get_Formatted_Timestamp (
   date_ IN TIMESTAMP_UNCONSTRAINED DEFAULT SYSTIMESTAMP ) RETURN VARCHAR2;

--@PoReadOnly(Asciistr)
FUNCTION Asciistr (
   value_ IN VARCHAR2 ) RETURN VARCHAR2;

--@PoReadOnly(Asciistr_Xml)
FUNCTION Asciistr_Xml (
   value_ IN VARCHAR2 ) RETURN VARCHAR2;

--@PoReadOnly(Unistr)
FUNCTION Unistr (
   value_ IN VARCHAR2 ) RETURN VARCHAR2;

--@PoReadOnly(Unistr_Xml)
FUNCTION Unistr_Xml (
   value_ IN VARCHAR2 ) RETURN VARCHAR2;

FUNCTION Db_To_File_Encoding (
   string_ IN VARCHAR2 ) RETURN VARCHAR2;

FUNCTION File_To_Db_Encoding (
   string_ IN VARCHAR2 ) RETURN VARCHAR2;

FUNCTION Get_Db_Encoding RETURN VARCHAR2;

FUNCTION Get_Default_File_Encoding RETURN VARCHAR2;

FUNCTION Get_File_Encoding RETURN VARCHAR2;

PROCEDURE Set_Default_File_Encoding;

PROCEDURE Set_File_Encoding (
   character_set_ IN VARCHAR2 );

PROCEDURE Validate_File_Encoding (
   character_set_ IN VARCHAR2 );

PROCEDURE Comp_Patch_Registration (
   patch_id_     IN NUMBER,
   component_    IN VARCHAR2,
   version_    IN VARCHAR2,
   file_name_    IN VARCHAR2,
   download_    IN DATE,
   description_  IN VARCHAR2 DEFAULT NULL );

--@PoReadOnly(Comp_Patch_Is_Registered)
FUNCTION Comp_Patch_Is_Registered (
   patch_id_     IN NUMBER,
   component_    IN VARCHAR2,
   version_      IN VARCHAR2,
   file_name_    IN VARCHAR2 DEFAULT NULL ) RETURN BOOLEAN;

PROCEDURE Comp_Patch_Clear_Registration (
   patch_id_     IN NUMBER,
   component_    IN VARCHAR2 DEFAULT '%',
   version_      IN VARCHAR2 DEFAULT '%',
   file_name_    IN VARCHAR2 DEFAULT '%' );

PROCEDURE Comp_Patch_Cps_Overwrite (
   component_    IN VARCHAR2,
   version_      IN VARCHAR2,
   patch_id_     IN NUMBER DEFAULT 0 );

--@PoReadOnly(Is_Clustered)
FUNCTION Is_Clustered RETURN BOOLEAN;

FUNCTION Get_Compile_Error (
   object_name_  IN VARCHAR2,
   object_type_  IN VARCHAR2 ) RETURN VARCHAR2;

PROCEDURE Compile_Invalid_Object (
   object_name_  IN VARCHAR2,
   object_type_  IN VARCHAR2,
   chk_invalid_  IN BOOLEAN DEFAULT FALSE );

PROCEDURE Compile_All_Invalid_Objects (
   object_type_ IN VARCHAR2 DEFAULT NULL,
   section_     IN NUMBER DEFAULT NULL,
   sections_    IN NUMBER DEFAULT NULL );

--@PoReadOnly(Compile_This_Object_Type)
FUNCTION Compile_This_Object_Type (
   object_type_  IN VARCHAR2 ) RETURN VARCHAR2;

--@PoReadOnly(Count_Nodes)
FUNCTION Count_Nodes RETURN NUMBER;

--@PoReadOnly(Get_Platform_Id)
FUNCTION Get_Platform_Id RETURN NUMBER;

--@PoReadOnly(Get_Platform_Name)
FUNCTION Get_Platform_Name RETURN VARCHAR2;

--@PoReadOnly(Get_Db_Os)
FUNCTION Get_Db_Os RETURN VARCHAR2;

--@PoReadOnly(Get_Db_Hardware)
FUNCTION Get_Db_Hardware RETURN VARCHAR2;

--@PoReadOnly(Get_Init_Ora_Parameter)
FUNCTION Get_Init_Ora_Parameter (
   parameter_  IN VARCHAR2 ) RETURN VARCHAR2;

--@PoReadOnly(Is_Unicode_Character_Set)
FUNCTION Is_Unicode_Character_Set RETURN BOOLEAN;

--@PoReadOnly(Get_Tablespace_Name)
FUNCTION Get_Tablespace_Name(
   object_ IN VARCHAR2 ) RETURN VARCHAR2;

FUNCTION Get_Lob_Freepools (
   table_name_  IN VARCHAR2,
   column_name_ IN VARCHAR2 ) RETURN NUMBER;

FUNCTION Get_Chunk_Lob_Size (
   table_name_   IN VARCHAR2,
   column_name_  IN VARCHAR2 ) RETURN NUMBER;

FUNCTION Get_Physical_Lob_Size (
   table_name_  IN VARCHAR2,
   column_name_ IN VARCHAR2 ) RETURN NUMBER;

FUNCTION Get_Allocated_Lob_Size (
   table_name_  IN VARCHAR2,
   column_name_ IN VARCHAR2 ) RETURN NUMBER;

PROCEDURE Change_All_Clob_Row_Movement (
   table_name_  IN VARCHAR2,
   column_name_ IN VARCHAR2, 
   tablespace_  IN VARCHAR2 DEFAULT 'IFSAPP_LOB',
   show_info_   IN BOOLEAN  DEFAULT TRUE );

PROCEDURE Change_Lob_Row_Movement (
   table_name_  IN VARCHAR2,
   column_name_ IN VARCHAR2, 
   tablespace_  IN VARCHAR2 DEFAULT 'IFSAPP_LOB',
   show_info_   IN BOOLEAN  DEFAULT TRUE );

PROCEDURE Move_Lob_Segment (
   table_name_  IN VARCHAR2,
   column_name_ IN VARCHAR2, 
   tablespace_  IN VARCHAR2 DEFAULT 'IFSAPP_LOB',
   show_info_   IN BOOLEAN  DEFAULT TRUE );

PROCEDURE Move_Lob_Tablespace(
   temp_tablespace_ IN VARCHAR2 );

PROCEDURE Shrink_Lob_Segments(
   allocated_lob_size_ IN NUMBER DEFAULT 1000,
   reclaimed_size_     IN NUMBER DEFAULT 100);

PROCEDURE Move_Object (
   object_name_      IN VARCHAR2,    
   tablespace_       IN VARCHAR2 DEFAULT NULL,
   show_info_        IN BOOLEAN  DEFAULT FALSE,
   forced_offline_   IN BOOLEAN  DEFAULT FALSE);

PROCEDURE Grant_All_Objects_Ial (
   ial_owner_  IN VARCHAR2 );

PROCEDURE Grant_All (
   role_  IN VARCHAR2 );

--@PoReadOnly(Validate_Password)
PROCEDURE Validate_Password (
   password_ IN VARCHAR2 );

PROCEDURE Register_Cleanup_Table (
   table_name_ IN VARCHAR2,
   column_name_  IN VARCHAR2,
   age_ IN NUMBER );

PROCEDURE Installation_Summary;

--@PoReadOnly(Is_Rowkey_Enabled_Table)
FUNCTION Is_Rowkey_Enabled_Table (
   table_name_   IN VARCHAR2 ) RETURN VARCHAR2;

--@PoReadOnly(Handle_Lu_Modification)
PROCEDURE Handle_Lu_Modification (
   module_name_           IN VARCHAR2,
   old_lu_name_           IN VARCHAR2,
   in_new_lu_name_        IN VARCHAR2 DEFAULT NULL,
   in_old_table_name_     IN VARCHAR2 DEFAULT NULL,
   in_new_table_name_     IN VARCHAR2 DEFAULT NULL,   
   in_regenerate_key_ref_ IN BOOLEAN  DEFAULT TRUE,
   key_ref_map_           IN VARCHAR2 DEFAULT NULL,
   options_               IN VARCHAR2 DEFAULT NULL );

FUNCTION Is_Valid_Oracle_Directory (
   directory_name_ IN VARCHAR2 ) RETURN VARCHAR2;

PROCEDURE Alter_Tablespace_ (
   text_        OUT CLOB,
   show_info_   IN BOOLEAN  DEFAULT TRUE );

-----------------------------------------------------------------------------
-------------------- LU SPECIFIC PRIVATE METHODS ----------------------------
-----------------------------------------------------------------------------
-- Change_Index_Buffer_Pool__
--
-- Change_Table_Buffer_Pool__
--
-- Coalesce_Index__
--
-- Get_Buffer_Pool__
--
-- Get_Extents__
--
-- Get_Initialization_Parameter__
--
-- Get_Last_Analyzed__
--
-- Is_Rowkey_Enabled__
--
-- Rebuild_Index__
--
-- Rebuild_Indexes__
--
-- Validate_Index__
--
-- Validate_Indexes__
--
-- Execute_Analyze_Schema__
--
-- Execute_Analyze_Others__
--
-- Analyze_Fixed_Objects__
--
-- Start_SQL_Trace__
--
-- Set_Sql_Trace__
--
-- Set_Commit_In_Procedure__
--
-- Cleanup_Temporary_Data__
-----------------------------------------------------------------------------

PROCEDURE Change_Index_Buffer_Pool__ (
   index_name_  IN VARCHAR2,
   buffer_pool_ IN VARCHAR2 DEFAULT 'DEFAULT' );

PROCEDURE Change_Table_Buffer_Pool__ (
   table_name_  IN VARCHAR2,
   buffer_pool_ IN VARCHAR2 DEFAULT 'DEFAULT' );

PROCEDURE Coalesce_Index__ (
   attr_       OUT VARCHAR2,
   index_name_ IN  VARCHAR2 );

--@PoReadOnly(Get_Buffer_Pool__)
FUNCTION Get_Buffer_Pool__ (
   object_name_ IN  VARCHAR2,
   object_type_ IN  VARCHAR2 ) RETURN VARCHAR2;

--@PoReadOnly(Get_Extents__)
FUNCTION Get_Extents__ (
   segment_name_ IN  VARCHAR2,
   segment_type_ IN VARCHAR2 ) RETURN NUMBER;

--@PoReadOnly(Get_Initialization_Parameter__)
FUNCTION Get_Initialization_Parameter__ (
   parameter_  IN VARCHAR2 ) RETURN VARCHAR2;

--@PoReadOnly(Get_Last_Analyzed__)
FUNCTION Get_Last_Analyzed__ (
   object_name_ IN  VARCHAR2,
   object_type_ IN  VARCHAR2 ) RETURN DATE;

--@PoReadOnly(Is_Rowkey_Enabled__)
FUNCTION Is_Rowkey_Enabled__ (
   lu_   IN VARCHAR2 ) RETURN BOOLEAN;

PROCEDURE Rebuild_Index__ (
   attr_       OUT VARCHAR2,
   index_name_ IN  VARCHAR2 );

PROCEDURE Rebuild_Indexes__ (
   percent_deleted_ IN NUMBER DEFAULT 20 );

PROCEDURE Validate_Index__ (
   attr_            OUT VARCHAR2,
   index_name_      IN  VARCHAR2,
   validation_date_ IN  DATE DEFAULT SYSDATE );

PROCEDURE Validate_Indexes__ (
   max_attempts_ IN NUMBER DEFAULT 5,
   sleep_before_retry_seconds_ IN NUMBER DEFAULT 10 );

PROCEDURE Execute_Analyze_Schema__ (
   attr_ IN VARCHAR2 );

PROCEDURE Execute_Analyze_Others__ (
   system_   IN VARCHAR2 DEFAULT 'TRUE',
   static_   IN VARCHAR2 DEFAULT 'TRUE',
   interval_ IN NUMBER   DEFAULT 60 );

--@Deprecated
PROCEDURE Analyze_Fixed_Objects__ (
   method_  IN VARCHAR2 DEFAULT 'AUTOMATIC' );

FUNCTION Start_SQL_Trace__ (
   enable_ IN VARCHAR2,
   identifier_ IN VARCHAR2 DEFAULT NULL) RETURN VARCHAR2;

PROCEDURE Set_Sql_Trace__ (
   enable_ IN VARCHAR2,
   identifier_ IN VARCHAR2 DEFAULT NULL);

PROCEDURE Set_Commit_In_Procedure__ (
   enable_ IN VARCHAR2 );

PROCEDURE Cleanup_Temporary_Data__;

-----------------------------------------------------------------------------
-------------------- FOUNDATION1 METHODS ------------------------------------
-----------------------------------------------------------------------------
-- Init
--   Framework method that initializes this package.
-----------------------------------------------------------------------------

--@PoReadOnly(Init)
PROCEDURE Init;

END DATABASE_SYS;

