-----------------------------------------------------------------------------
--
--  Logical unit: CDefect
--  Component:    CMOD
--
--  Template:     3.0
--  Built by:     IFS Developer Studio 24.1.0093
--
--  NOTE! Do not edit!! This file is completely generated and will be
--        overwritten next time the corresponding model is saved.
-----------------------------------------------------------------------------

layer Base;

-------------------- PUBLIC DECLARATIONS ------------------------------------

--TYPE Primary_Key_Rec IS RECORD
--  (bug_id                         C_DEFECT_TAB.bug_id%TYPE);

TYPE Public_Rec IS RECORD
  (bug_id                         C_DEFECT_TAB.bug_id%TYPE,
   "rowid"                        rowid,
   rowversion                     C_DEFECT_TAB.rowversion%TYPE,
   rowkey                         C_DEFECT_TAB.rowkey%TYPE,
   jira_id                        C_DEFECT_TAB.jira_id%TYPE,
   status                         C_DEFECT_TAB.status%TYPE,
   description                    C_DEFECT_TAB.description%TYPE,
   tested_by                      C_DEFECT_TAB.tested_by%TYPE,
   detected_by                    C_DEFECT_TAB.detected_by%TYPE,
   assigned_to                    C_DEFECT_TAB.assigned_to%TYPE,
   root_cause                     C_DEFECT_TAB.root_cause%TYPE,
   detected_on                    C_DEFECT_TAB.detected_on%TYPE,
   detected_in_env                C_DEFECT_TAB.detected_in_env%TYPE,
   category                       C_DEFECT_TAB.category%TYPE,
   git_pr_no                      C_DEFECT_TAB.git_pr_no%TYPE,
   priority                       C_DEFECT_TAB.priority%TYPE,
   closed_in_release              C_DEFECT_TAB.closed_in_release%TYPE,
   closed_on                      C_DEFECT_TAB.closed_on%TYPE,
   remarks                        C_DEFECT_TAB.remarks%TYPE,
   sub_project_id                 C_DEFECT_TAB.sub_project_id%TYPE,
   fs_id                          C_DEFECT_TAB.fs_id%TYPE,
   dev_status                     C_DEFECT_TAB.dev_status%TYPE,
   created_by                     C_DEFECT_TAB.created_by%TYPE,
   closed_by                      C_DEFECT_TAB.closed_by%TYPE,
   last_updated_on                C_DEFECT_TAB.last_updated_on%TYPE);




-------------------- PRIVATE DECLARATIONS -----------------------------------

TYPE Indicator_Rec IS RECORD
  (bug_id                         BOOLEAN := FALSE,
   jira_id                        BOOLEAN := FALSE,
   status                         BOOLEAN := FALSE,
   description                    BOOLEAN := FALSE,
   tested_by                      BOOLEAN := FALSE,
   detected_by                    BOOLEAN := FALSE,
   assigned_to                    BOOLEAN := FALSE,
   root_cause                     BOOLEAN := FALSE,
   detected_on                    BOOLEAN := FALSE,
   detected_in_env                BOOLEAN := FALSE,
   category                       BOOLEAN := FALSE,
   git_pr_no                      BOOLEAN := FALSE,
   priority                       BOOLEAN := FALSE,
   closed_in_release              BOOLEAN := FALSE,
   closed_on                      BOOLEAN := FALSE,
   remarks                        BOOLEAN := FALSE,
   sub_project_id                 BOOLEAN := FALSE,
   fs_id                          BOOLEAN := FALSE,
   dev_status                     BOOLEAN := FALSE,
   created_by                     BOOLEAN := FALSE,
   closed_by                      BOOLEAN := FALSE,
   last_updated_on                BOOLEAN := FALSE);

-------------------- BASE METHODS -------------------------------------------

-- Key_Message___
--    Returns an error message containing the keys.
FUNCTION Key_Message___ (
   bug_id_ IN NUMBER ) RETURN VARCHAR2 
IS
   msg_ VARCHAR2(4000) := Message_SYS.Construct('ERROR_KEY');
BEGIN
   Message_SYS.Add_Attribute(msg_, 'BUG_ID', bug_id_);
   RETURN msg_;
END Key_Message___;

-- Formatted_Key___
--    Returns an error string containing the keys.
FUNCTION Formatted_Key___ (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   formatted_key_ VARCHAR2(4000) := Language_SYS.Translate_Item_Prompt_(lu_name_, 'BUG_ID', Fnd_Session_API.Get_Language) || ': ' || bug_id_;
BEGIN
   RETURN formatted_key_;
END Formatted_Key___;

-- Raise_Too_Many_Rows___
--    Raises error for: More then one row found for a single key.
PROCEDURE Raise_Too_Many_Rows___ (
   bug_id_ IN NUMBER,
   methodname_ IN VARCHAR2 )
IS
BEGIN
   Error_SYS.Set_Key_Values(Key_Message___(bug_id_),
                            Formatted_Key___(bug_id_));
   Error_SYS.Fnd_Too_Many_Rows(C_Defect_API.lu_name_, NULL, methodname_);
END Raise_Too_Many_Rows___;


-- Raise_Record_Not_Exist___
--    Raises error for: No data found for given key.
PROCEDURE Raise_Record_Not_Exist___ (
   bug_id_ IN NUMBER )
IS
BEGIN
   Error_SYS.Set_Key_Values(Key_Message___(bug_id_),
                            Formatted_Key___(bug_id_));
   Error_SYS.Fnd_Record_Not_Exist(C_Defect_API.lu_name_);
END Raise_Record_Not_Exist___;


-- Raise_Record_Exist___
--    Raises error for: Data with given key value already exist.
PROCEDURE Raise_Record_Exist___ (
   rec_ IN c_defect_tab%ROWTYPE )
IS
BEGIN
   Error_SYS.Set_Key_Values(Key_Message___(rec_.bug_id),
                            Formatted_Key___(rec_.bug_id));
   Error_SYS.Fnd_Record_Exist(C_Defect_API.lu_name_);
END Raise_Record_Exist___;

-- Raise_Constraint_Violated___
--    Raises error for: Data with given value for constraint that already exist.
--    constraint_ contains the violated constraint to be used when overriding the method.
PROCEDURE Raise_Constraint_Violated___ (
   rec_ IN c_defect_tab%ROWTYPE,
   constraint_ IN VARCHAR2 )
IS
BEGIN
   Error_SYS.Fnd_Record_Exist(C_Defect_API.lu_name_);
END Raise_Constraint_Violated___;


-- Raise_Item_Format___
--    Raises error for: Data value format is incorrect.
PROCEDURE Raise_Item_Format___ (
   name_ IN VARCHAR2,
   value_ IN VARCHAR2 )
IS
BEGIN
   Error_SYS.Fnd_Item_Format(C_Defect_API.lu_name_, name_, value_);
END Raise_Item_Format___;

-- Raise_Record_Modified___
--    Raises error for: The database row is newer then the current.
PROCEDURE Raise_Record_Modified___ (
   rec_ IN c_defect_tab%ROWTYPE )
IS
BEGIN
   Error_SYS.Set_Key_Values(Key_Message___(rec_.bug_id),
                            Formatted_Key___(rec_.bug_id));
   Error_SYS.Fnd_Record_Modified(C_Defect_API.lu_name_);
END Raise_Record_Modified___;


-- Raise_Record_Locked___
--    Raises error for: The database row is already locked.
PROCEDURE Raise_Record_Locked___ (
   bug_id_ IN NUMBER )
IS
BEGIN
   Error_SYS.Set_Key_Values(Key_Message___(bug_id_),
                            Formatted_Key___(bug_id_));
   Error_SYS.Fnd_Record_Locked(C_Defect_API.lu_name_);
END Raise_Record_Locked___;


-- Raise_Record_Removed___
--    Raises error for: The database row is no longer present.
PROCEDURE Raise_Record_Removed___ (
   bug_id_ IN NUMBER )
IS
BEGIN
   Error_SYS.Set_Key_Values(Key_Message___(bug_id_),
                            Formatted_Key___(bug_id_));
   Error_SYS.Fnd_Record_Removed(C_Defect_API.lu_name_);
END Raise_Record_Removed___;


-- Lock_By_Id___
--    Locks a database row based on the objid and objversion.
FUNCTION Lock_By_Id___ (
   objid_      IN VARCHAR2,
   objversion_ IN VARCHAR2 ) RETURN c_defect_tab%ROWTYPE
IS
   row_locked  EXCEPTION;
   PRAGMA      EXCEPTION_INIT(row_locked, -0054);
   rec_        c_defect_tab%ROWTYPE;
BEGIN
   SELECT *
      INTO  rec_
      FROM  c_defect_tab
      WHERE rowid = objid_
      AND    to_char(rowversion,'YYYYMMDDHH24MISS') = objversion_
      FOR UPDATE NOWAIT;
   RETURN rec_;
EXCEPTION
   WHEN row_locked THEN
      Error_SYS.Fnd_Record_Locked(lu_name_);
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(NULL, 'Lock_By_Id___');
   WHEN no_data_found THEN
      BEGIN
         SELECT *
            INTO  rec_
            FROM  c_defect_tab
            WHERE rowid = objid_;
         Raise_Record_Modified___(rec_);
      EXCEPTION
         WHEN no_data_found THEN
            Error_SYS.Fnd_Record_Removed(lu_name_);
         WHEN too_many_rows THEN
            Raise_Too_Many_Rows___(NULL, 'Lock_By_Id___');
      END;
END Lock_By_Id___;


-- Lock_By_Keys___
--    Locks a database row based on the primary key values.
--    Waits until record released if locked by another session.
FUNCTION Lock_By_Keys___ (
   bug_id_ IN NUMBER) RETURN c_defect_tab%ROWTYPE
IS
   rec_        c_defect_tab%ROWTYPE;
BEGIN
   BEGIN
      SELECT *
         INTO  rec_
         FROM  c_defect_tab
         WHERE bug_id = bug_id_
         FOR UPDATE;
      RETURN rec_;
   EXCEPTION
      WHEN no_data_found THEN
         Raise_Record_Removed___(bug_id_);
      WHEN too_many_rows THEN
         Raise_Too_Many_Rows___(bug_id_, 'Lock_By_Keys___');
   END;
END Lock_By_Keys___;


-- Lock_By_Keys_Nowait___
--    Locks a database row based on the primary key values.
--    Raises exception if row already locked.
FUNCTION Lock_By_Keys_Nowait___ (
   bug_id_ IN NUMBER) RETURN c_defect_tab%ROWTYPE
IS
   row_locked  EXCEPTION;
   PRAGMA      EXCEPTION_INIT(row_locked, -0054);
   rec_        c_defect_tab%ROWTYPE;
BEGIN
   BEGIN
      SELECT *
         INTO  rec_
         FROM  c_defect_tab
         WHERE bug_id = bug_id_
         FOR UPDATE NOWAIT;
      RETURN rec_;
   EXCEPTION
      WHEN row_locked THEN
         Raise_Record_Locked___(bug_id_);
      WHEN too_many_rows THEN
         Raise_Too_Many_Rows___(bug_id_, 'Lock_By_Keys___');
      WHEN no_data_found THEN
         Raise_Record_Removed___(bug_id_);
   END;
END Lock_By_Keys_Nowait___;


-- Get_Object_By_Id___
--    Fetched a database row based on given the objid.
FUNCTION Get_Object_By_Id___ (
   objid_ IN VARCHAR2 ) RETURN c_defect_tab%ROWTYPE
IS
   lu_rec_ c_defect_tab%ROWTYPE;
BEGIN
   SELECT *
      INTO  lu_rec_
      FROM  c_defect_tab
      WHERE rowid = objid_;
   RETURN lu_rec_;
EXCEPTION
   WHEN no_data_found THEN
      Error_SYS.Fnd_Record_Removed(lu_name_);
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(NULL, 'Get_Object_By_Id___');
END Get_Object_By_Id___;


-- Get_Object_By_Keys___
--    Fetched a database row based on given the primary key values.
@UncheckedAccess
FUNCTION Get_Object_By_Keys___ (
   bug_id_ IN NUMBER ) RETURN c_defect_tab%ROWTYPE
IS
   lu_rec_ c_defect_tab%ROWTYPE;
BEGIN
   SELECT *
      INTO  lu_rec_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN lu_rec_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN lu_rec_;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Object_By_Keys___');
END Get_Object_By_Keys___;


-- Check_Exist___
--    Checks if a database row is already stored based on the primary key values.
@UncheckedAccess
FUNCTION Check_Exist___ (
   bug_id_ IN NUMBER ) RETURN BOOLEAN
IS
   dummy_ NUMBER;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN FALSE;
   END IF;
   SELECT 1
      INTO  dummy_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN TRUE;
EXCEPTION
   WHEN no_data_found THEN
      RETURN FALSE;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Check_Exist___');
END Check_Exist___;





-- Get_Version_By_Id___
--    Fetched the objversion for a database row based on the objid.
PROCEDURE Get_Version_By_Id___ (
   objid_      IN     VARCHAR2,
   objversion_ IN OUT VARCHAR2 )
IS
BEGIN
   SELECT to_char(rowversion,'YYYYMMDDHH24MISS')
      INTO  objversion_
      FROM  c_defect_tab
      WHERE rowid = objid_;
EXCEPTION
   WHEN no_data_found THEN
      objversion_ := NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(NULL, 'Get_Version_By_Id___');
END Get_Version_By_Id___;


-- Get_Version_By_Keys___
--    Fetched the objversion for a database row based on the primary key.
PROCEDURE Get_Id_Version_By_Keys___ (
   objid_      IN OUT VARCHAR2,
   objversion_ IN OUT VARCHAR2,
   bug_id_ IN NUMBER )
IS
BEGIN
   SELECT rowid, to_char(rowversion,'YYYYMMDDHH24MISS')
      INTO  objid_, objversion_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
EXCEPTION
   WHEN no_data_found THEN
      objid_      := NULL;
      objversion_ := NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Id_Version_By_Keys___');
END Get_Id_Version_By_Keys___;


-- Unpack___
--   Reads an attribute string and unpacks its contents into a record.
PROCEDURE Unpack___ (
   newrec_   IN OUT c_defect_tab%ROWTYPE,
   indrec_   IN OUT Indicator_Rec,
   attr_     IN OUT VARCHAR2 )
IS
   ptr_   NUMBER;
   name_  VARCHAR2(30);
   value_ VARCHAR2(32000);
   msg_   VARCHAR2(32000);
BEGIN
   Reset_Indicator_Rec___(indrec_);
   Client_SYS.Clear_Attr(msg_);
   ptr_ := NULL;
   WHILE (Client_SYS.Get_Next_From_Attr(attr_, ptr_, name_, value_)) LOOP
      CASE name_
      WHEN ('BUG_ID') THEN
         newrec_.bug_id := Client_SYS.Attr_Value_To_Number(value_);
         indrec_.bug_id := TRUE;
      WHEN ('JIRA_ID') THEN
         newrec_.jira_id := value_;
         indrec_.jira_id := TRUE;
      WHEN ('STATUS') THEN
         newrec_.status := Status_API.Encode(value_);
         IF (value_ IS NOT NULL AND newrec_.status IS NULL) THEN
            RAISE value_error;
         END IF;
         indrec_.status := TRUE;
      WHEN ('STATUS_DB') THEN
         newrec_.status := value_;
         indrec_.status := TRUE;
      WHEN ('DESCRIPTION') THEN
         newrec_.description := value_;
         indrec_.description := TRUE;
      WHEN ('TESTED_BY') THEN
         newrec_.tested_by := value_;
         indrec_.tested_by := TRUE;
      WHEN ('DETECTED_BY') THEN
         newrec_.detected_by := value_;
         indrec_.detected_by := TRUE;
      WHEN ('ASSIGNED_TO') THEN
         newrec_.assigned_to := value_;
         indrec_.assigned_to := TRUE;
      WHEN ('ROOT_CAUSE') THEN
         newrec_.root_cause := Root_Cause_API.Encode(value_);
         IF (value_ IS NOT NULL AND newrec_.root_cause IS NULL) THEN
            RAISE value_error;
         END IF;
         indrec_.root_cause := TRUE;
      WHEN ('ROOT_CAUSE_DB') THEN
         newrec_.root_cause := value_;
         indrec_.root_cause := TRUE;
      WHEN ('DETECTED_ON') THEN
         newrec_.detected_on := Client_SYS.Attr_Value_To_Date(value_);
         indrec_.detected_on := TRUE;
      WHEN ('DETECTED_IN_ENV') THEN
         newrec_.detected_in_env := value_;
         indrec_.detected_in_env := TRUE;
      WHEN ('CATEGORY') THEN
         newrec_.category := value_;
         indrec_.category := TRUE;
      WHEN ('GIT_PR_NO') THEN
         newrec_.git_pr_no := Client_SYS.Attr_Value_To_Number(value_);
         indrec_.git_pr_no := TRUE;
      WHEN ('PRIORITY') THEN
         newrec_.priority := value_;
         indrec_.priority := TRUE;
      WHEN ('CLOSED_IN_RELEASE') THEN
         newrec_.closed_in_release := value_;
         indrec_.closed_in_release := TRUE;
      WHEN ('CLOSED_ON') THEN
         newrec_.closed_on := Client_SYS.Attr_Value_To_Date(value_);
         indrec_.closed_on := TRUE;
      WHEN ('REMARKS') THEN
         newrec_.remarks := value_;
         indrec_.remarks := TRUE;
      WHEN ('SUB_PROJECT_ID') THEN
         newrec_.sub_project_id := value_;
         indrec_.sub_project_id := TRUE;
      WHEN ('FS_ID') THEN
         newrec_.fs_id := value_;
         indrec_.fs_id := TRUE;
      WHEN ('DEV_STATUS') THEN
         newrec_.dev_status := value_;
         indrec_.dev_status := TRUE;
      WHEN ('CREATED_BY') THEN
         newrec_.created_by := value_;
         indrec_.created_by := TRUE;
      WHEN ('CLOSED_BY') THEN
         newrec_.closed_by := value_;
         indrec_.closed_by := TRUE;
      WHEN ('LAST_UPDATED_ON') THEN
         newrec_.last_updated_on := Client_SYS.Attr_Value_To_Date(value_);
         indrec_.last_updated_on := TRUE;
      ELSE
         Client_SYS.Add_To_Attr(name_, value_, msg_);
      END CASE;
   END LOOP;
   attr_ := msg_;
EXCEPTION
   WHEN value_error THEN
      Raise_Item_Format___(name_, value_);
END Unpack___;


-- Pack___
--   Reads a record and packs its contents into an attribute string.
--   This is intended to be the reverse of Unpack___
FUNCTION Pack___ (
   rec_ IN c_defect_tab%ROWTYPE ) RETURN VARCHAR2
IS
   attr_ VARCHAR2(32000);
BEGIN
   Client_SYS.Clear_Attr(attr_);
   IF (rec_.bug_id IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('BUG_ID', rec_.bug_id, attr_);
   END IF;
   IF (rec_.jira_id IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('JIRA_ID', rec_.jira_id, attr_);
   END IF;
   IF (rec_.status IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('STATUS', Status_API.Decode(rec_.status), attr_);
      Client_SYS.Add_To_Attr('STATUS_DB', rec_.status, attr_);
   END IF;
   IF (rec_.description IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('DESCRIPTION', rec_.description, attr_);
   END IF;
   IF (rec_.tested_by IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('TESTED_BY', rec_.tested_by, attr_);
   END IF;
   IF (rec_.detected_by IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('DETECTED_BY', rec_.detected_by, attr_);
   END IF;
   IF (rec_.assigned_to IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('ASSIGNED_TO', rec_.assigned_to, attr_);
   END IF;
   IF (rec_.root_cause IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('ROOT_CAUSE', Root_Cause_API.Decode(rec_.root_cause), attr_);
      Client_SYS.Add_To_Attr('ROOT_CAUSE_DB', rec_.root_cause, attr_);
   END IF;
   IF (rec_.detected_on IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('DETECTED_ON', rec_.detected_on, attr_);
   END IF;
   IF (rec_.detected_in_env IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('DETECTED_IN_ENV', rec_.detected_in_env, attr_);
   END IF;
   IF (rec_.category IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('CATEGORY', rec_.category, attr_);
   END IF;
   IF (rec_.git_pr_no IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('GIT_PR_NO', rec_.git_pr_no, attr_);
   END IF;
   IF (rec_.priority IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('PRIORITY', rec_.priority, attr_);
   END IF;
   IF (rec_.closed_in_release IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('CLOSED_IN_RELEASE', rec_.closed_in_release, attr_);
   END IF;
   IF (rec_.closed_on IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('CLOSED_ON', rec_.closed_on, attr_);
   END IF;
   IF (rec_.remarks IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('REMARKS', rec_.remarks, attr_);
   END IF;
   IF (rec_.sub_project_id IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('SUB_PROJECT_ID', rec_.sub_project_id, attr_);
   END IF;
   IF (rec_.fs_id IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('FS_ID', rec_.fs_id, attr_);
   END IF;
   IF (rec_.dev_status IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('DEV_STATUS', rec_.dev_status, attr_);
   END IF;
   IF (rec_.created_by IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('CREATED_BY', rec_.created_by, attr_);
   END IF;
   IF (rec_.closed_by IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('CLOSED_BY', rec_.closed_by, attr_);
   END IF;
   IF (rec_.last_updated_on IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('LAST_UPDATED_ON', rec_.last_updated_on, attr_);
   END IF;
   RETURN attr_;
END Pack___;


FUNCTION Pack___ (
   rec_ IN c_defect_tab%ROWTYPE,
   indrec_ IN Indicator_Rec ) RETURN VARCHAR2
IS
   attr_ VARCHAR2(32000);
BEGIN
   Client_SYS.Clear_Attr(attr_);
   IF (indrec_.bug_id) THEN
      Client_SYS.Add_To_Attr('BUG_ID', rec_.bug_id, attr_);
   END IF;
   IF (indrec_.jira_id) THEN
      Client_SYS.Add_To_Attr('JIRA_ID', rec_.jira_id, attr_);
   END IF;
   IF (indrec_.status) THEN
      Client_SYS.Add_To_Attr('STATUS', Status_API.Decode(rec_.status), attr_);
      Client_SYS.Add_To_Attr('STATUS_DB', rec_.status, attr_);
   END IF;
   IF (indrec_.description) THEN
      Client_SYS.Add_To_Attr('DESCRIPTION', rec_.description, attr_);
   END IF;
   IF (indrec_.tested_by) THEN
      Client_SYS.Add_To_Attr('TESTED_BY', rec_.tested_by, attr_);
   END IF;
   IF (indrec_.detected_by) THEN
      Client_SYS.Add_To_Attr('DETECTED_BY', rec_.detected_by, attr_);
   END IF;
   IF (indrec_.assigned_to) THEN
      Client_SYS.Add_To_Attr('ASSIGNED_TO', rec_.assigned_to, attr_);
   END IF;
   IF (indrec_.root_cause) THEN
      Client_SYS.Add_To_Attr('ROOT_CAUSE', Root_Cause_API.Decode(rec_.root_cause), attr_);
      Client_SYS.Add_To_Attr('ROOT_CAUSE_DB', rec_.root_cause, attr_);
   END IF;
   IF (indrec_.detected_on) THEN
      Client_SYS.Add_To_Attr('DETECTED_ON', rec_.detected_on, attr_);
   END IF;
   IF (indrec_.detected_in_env) THEN
      Client_SYS.Add_To_Attr('DETECTED_IN_ENV', rec_.detected_in_env, attr_);
   END IF;
   IF (indrec_.category) THEN
      Client_SYS.Add_To_Attr('CATEGORY', rec_.category, attr_);
   END IF;
   IF (indrec_.git_pr_no) THEN
      Client_SYS.Add_To_Attr('GIT_PR_NO', rec_.git_pr_no, attr_);
   END IF;
   IF (indrec_.priority) THEN
      Client_SYS.Add_To_Attr('PRIORITY', rec_.priority, attr_);
   END IF;
   IF (indrec_.closed_in_release) THEN
      Client_SYS.Add_To_Attr('CLOSED_IN_RELEASE', rec_.closed_in_release, attr_);
   END IF;
   IF (indrec_.closed_on) THEN
      Client_SYS.Add_To_Attr('CLOSED_ON', rec_.closed_on, attr_);
   END IF;
   IF (indrec_.remarks) THEN
      Client_SYS.Add_To_Attr('REMARKS', rec_.remarks, attr_);
   END IF;
   IF (indrec_.sub_project_id) THEN
      Client_SYS.Add_To_Attr('SUB_PROJECT_ID', rec_.sub_project_id, attr_);
   END IF;
   IF (indrec_.fs_id) THEN
      Client_SYS.Add_To_Attr('FS_ID', rec_.fs_id, attr_);
   END IF;
   IF (indrec_.dev_status) THEN
      Client_SYS.Add_To_Attr('DEV_STATUS', rec_.dev_status, attr_);
   END IF;
   IF (indrec_.created_by) THEN
      Client_SYS.Add_To_Attr('CREATED_BY', rec_.created_by, attr_);
   END IF;
   IF (indrec_.closed_by) THEN
      Client_SYS.Add_To_Attr('CLOSED_BY', rec_.closed_by, attr_);
   END IF;
   IF (indrec_.last_updated_on) THEN
      Client_SYS.Add_To_Attr('LAST_UPDATED_ON', rec_.last_updated_on, attr_);
   END IF;
   RETURN attr_;
END Pack___;



-- Pack_Table___
--   Reads a record and packs its contents into an attribute string.
--   Similar to Pack___ but just uses table column names and DB values
FUNCTION Pack_Table___ (
   rec_ IN c_defect_tab%ROWTYPE ) RETURN VARCHAR2
IS
   attr_ VARCHAR2(32000);
BEGIN
   Client_SYS.Clear_Attr(attr_);
   Client_SYS.Add_To_Attr('BUG_ID', rec_.bug_id, attr_);
   Client_SYS.Add_To_Attr('JIRA_ID', rec_.jira_id, attr_);
   Client_SYS.Add_To_Attr('STATUS', rec_.status, attr_);
   Client_SYS.Add_To_Attr('DESCRIPTION', rec_.description, attr_);
   Client_SYS.Add_To_Attr('TESTED_BY', rec_.tested_by, attr_);
   Client_SYS.Add_To_Attr('DETECTED_BY', rec_.detected_by, attr_);
   Client_SYS.Add_To_Attr('ASSIGNED_TO', rec_.assigned_to, attr_);
   Client_SYS.Add_To_Attr('ROOT_CAUSE', rec_.root_cause, attr_);
   Client_SYS.Add_To_Attr('DETECTED_ON', rec_.detected_on, attr_);
   Client_SYS.Add_To_Attr('DETECTED_IN_ENV', rec_.detected_in_env, attr_);
   Client_SYS.Add_To_Attr('CATEGORY', rec_.category, attr_);
   Client_SYS.Add_To_Attr('GIT_PR_NO', rec_.git_pr_no, attr_);
   Client_SYS.Add_To_Attr('PRIORITY', rec_.priority, attr_);
   Client_SYS.Add_To_Attr('CLOSED_IN_RELEASE', rec_.closed_in_release, attr_);
   Client_SYS.Add_To_Attr('CLOSED_ON', rec_.closed_on, attr_);
   Client_SYS.Add_To_Attr('REMARKS', rec_.remarks, attr_);
   Client_SYS.Add_To_Attr('SUB_PROJECT_ID', rec_.sub_project_id, attr_);
   Client_SYS.Add_To_Attr('FS_ID', rec_.fs_id, attr_);
   Client_SYS.Add_To_Attr('DEV_STATUS', rec_.dev_status, attr_);
   Client_SYS.Add_To_Attr('CREATED_BY', rec_.created_by, attr_);
   Client_SYS.Add_To_Attr('CLOSED_BY', rec_.closed_by, attr_);
   Client_SYS.Add_To_Attr('LAST_UPDATED_ON', rec_.last_updated_on, attr_);
   Client_SYS.Add_To_Attr('ROWKEY', rec_.rowkey, attr_);
   RETURN attr_;
END Pack_Table___;



-- Public_To_Table___
--   Reads values in the public_rec record and returns them in a table rowtype record.
FUNCTION Public_To_Table___ (
   public_ IN Public_Rec ) RETURN c_defect_tab%ROWTYPE
IS
   rec_ c_defect_tab%ROWTYPE;
BEGIN
   rec_.rowversion                     := public_.rowversion;
   rec_.rowkey                         := public_.rowkey;
   rec_.bug_id                         := public_.bug_id;
   rec_.jira_id                        := public_.jira_id;
   rec_.status                         := public_.status;
   rec_.description                    := public_.description;
   rec_.tested_by                      := public_.tested_by;
   rec_.detected_by                    := public_.detected_by;
   rec_.assigned_to                    := public_.assigned_to;
   rec_.root_cause                     := public_.root_cause;
   rec_.detected_on                    := public_.detected_on;
   rec_.detected_in_env                := public_.detected_in_env;
   rec_.category                       := public_.category;
   rec_.git_pr_no                      := public_.git_pr_no;
   rec_.priority                       := public_.priority;
   rec_.closed_in_release              := public_.closed_in_release;
   rec_.closed_on                      := public_.closed_on;
   rec_.remarks                        := public_.remarks;
   rec_.sub_project_id                 := public_.sub_project_id;
   rec_.fs_id                          := public_.fs_id;
   rec_.dev_status                     := public_.dev_status;
   rec_.created_by                     := public_.created_by;
   rec_.closed_by                      := public_.closed_by;
   rec_.last_updated_on                := public_.last_updated_on;
   RETURN rec_;
END Public_To_Table___;



-- Table_To_Public___
--   Reads values in the table rowtype record and returns them in a public_rec record.
FUNCTION Table_To_Public___ (
   rec_ IN c_defect_tab%ROWTYPE ) RETURN Public_Rec
IS
   public_ Public_Rec;
BEGIN
   public_.rowversion                     := rec_.rowversion;
   public_.rowkey                         := rec_.rowkey;
   public_.bug_id                         := rec_.bug_id;
   public_.jira_id                        := rec_.jira_id;
   public_.status                         := rec_.status;
   public_.description                    := rec_.description;
   public_.tested_by                      := rec_.tested_by;
   public_.detected_by                    := rec_.detected_by;
   public_.assigned_to                    := rec_.assigned_to;
   public_.root_cause                     := rec_.root_cause;
   public_.detected_on                    := rec_.detected_on;
   public_.detected_in_env                := rec_.detected_in_env;
   public_.category                       := rec_.category;
   public_.git_pr_no                      := rec_.git_pr_no;
   public_.priority                       := rec_.priority;
   public_.closed_in_release              := rec_.closed_in_release;
   public_.closed_on                      := rec_.closed_on;
   public_.remarks                        := rec_.remarks;
   public_.sub_project_id                 := rec_.sub_project_id;
   public_.fs_id                          := rec_.fs_id;
   public_.dev_status                     := rec_.dev_status;
   public_.created_by                     := rec_.created_by;
   public_.closed_by                      := rec_.closed_by;
   public_.last_updated_on                := rec_.last_updated_on;
   RETURN public_;
END Table_To_Public___;


-- Reset_Indicator_Rec___
--   Resets all elements of given Indicator_Rec to FALSE.
PROCEDURE Reset_Indicator_Rec___ (
   indrec_ IN OUT Indicator_Rec )
IS
   empty_indrec_ Indicator_Rec;
BEGIN
   indrec_ := empty_indrec_;
END Reset_Indicator_Rec___;


-- Get_Indicator_Rec___
--   Returns an Indicator_Rec that reflects the content of a table record.
FUNCTION Get_Indicator_Rec___ (
   rec_ IN c_defect_tab%ROWTYPE ) RETURN Indicator_Rec
IS
   indrec_ Indicator_Rec;
BEGIN
   indrec_.bug_id := rec_.bug_id IS NOT NULL;
   indrec_.jira_id := rec_.jira_id IS NOT NULL;
   indrec_.status := rec_.status IS NOT NULL;
   indrec_.description := rec_.description IS NOT NULL;
   indrec_.tested_by := rec_.tested_by IS NOT NULL;
   indrec_.detected_by := rec_.detected_by IS NOT NULL;
   indrec_.assigned_to := rec_.assigned_to IS NOT NULL;
   indrec_.root_cause := rec_.root_cause IS NOT NULL;
   indrec_.detected_on := rec_.detected_on IS NOT NULL;
   indrec_.detected_in_env := rec_.detected_in_env IS NOT NULL;
   indrec_.category := rec_.category IS NOT NULL;
   indrec_.git_pr_no := rec_.git_pr_no IS NOT NULL;
   indrec_.priority := rec_.priority IS NOT NULL;
   indrec_.closed_in_release := rec_.closed_in_release IS NOT NULL;
   indrec_.closed_on := rec_.closed_on IS NOT NULL;
   indrec_.remarks := rec_.remarks IS NOT NULL;
   indrec_.sub_project_id := rec_.sub_project_id IS NOT NULL;
   indrec_.fs_id := rec_.fs_id IS NOT NULL;
   indrec_.dev_status := rec_.dev_status IS NOT NULL;
   indrec_.created_by := rec_.created_by IS NOT NULL;
   indrec_.closed_by := rec_.closed_by IS NOT NULL;
   indrec_.last_updated_on := rec_.last_updated_on IS NOT NULL;
   RETURN indrec_;
END Get_Indicator_Rec___;


-- Get_Indicator_Rec___
--   Returns an Indicator_Rec that reflects the difference between two table records.
FUNCTION Get_Indicator_Rec___ (
   oldrec_ IN c_defect_tab%ROWTYPE,
   newrec_ IN c_defect_tab%ROWTYPE ) RETURN Indicator_Rec
IS
   indrec_ Indicator_Rec;
BEGIN
   indrec_.bug_id := Validate_SYS.Is_Changed(oldrec_.bug_id, newrec_.bug_id);
   indrec_.jira_id := Validate_SYS.Is_Changed(oldrec_.jira_id, newrec_.jira_id);
   indrec_.status := Validate_SYS.Is_Changed(oldrec_.status, newrec_.status);
   indrec_.description := Validate_SYS.Is_Changed(oldrec_.description, newrec_.description);
   indrec_.tested_by := Validate_SYS.Is_Changed(oldrec_.tested_by, newrec_.tested_by);
   indrec_.detected_by := Validate_SYS.Is_Changed(oldrec_.detected_by, newrec_.detected_by);
   indrec_.assigned_to := Validate_SYS.Is_Changed(oldrec_.assigned_to, newrec_.assigned_to);
   indrec_.root_cause := Validate_SYS.Is_Changed(oldrec_.root_cause, newrec_.root_cause);
   indrec_.detected_on := Validate_SYS.Is_Changed(oldrec_.detected_on, newrec_.detected_on);
   indrec_.detected_in_env := Validate_SYS.Is_Changed(oldrec_.detected_in_env, newrec_.detected_in_env);
   indrec_.category := Validate_SYS.Is_Changed(oldrec_.category, newrec_.category);
   indrec_.git_pr_no := Validate_SYS.Is_Changed(oldrec_.git_pr_no, newrec_.git_pr_no);
   indrec_.priority := Validate_SYS.Is_Changed(oldrec_.priority, newrec_.priority);
   indrec_.closed_in_release := Validate_SYS.Is_Changed(oldrec_.closed_in_release, newrec_.closed_in_release);
   indrec_.closed_on := Validate_SYS.Is_Changed(oldrec_.closed_on, newrec_.closed_on);
   indrec_.remarks := Validate_SYS.Is_Changed(oldrec_.remarks, newrec_.remarks);
   indrec_.sub_project_id := Validate_SYS.Is_Changed(oldrec_.sub_project_id, newrec_.sub_project_id);
   indrec_.fs_id := Validate_SYS.Is_Changed(oldrec_.fs_id, newrec_.fs_id);
   indrec_.dev_status := Validate_SYS.Is_Changed(oldrec_.dev_status, newrec_.dev_status);
   indrec_.created_by := Validate_SYS.Is_Changed(oldrec_.created_by, newrec_.created_by);
   indrec_.closed_by := Validate_SYS.Is_Changed(oldrec_.closed_by, newrec_.closed_by);
   indrec_.last_updated_on := Validate_SYS.Is_Changed(oldrec_.last_updated_on, newrec_.last_updated_on);
   RETURN indrec_;
END Get_Indicator_Rec___;


-- Check_Common___
--   Perform validations on a record, that should be done for both insert and delete.
PROCEDURE Check_Common___ (
   oldrec_ IN     c_defect_tab%ROWTYPE,
   newrec_ IN OUT c_defect_tab%ROWTYPE,
   indrec_ IN OUT Indicator_Rec,
   attr_   IN OUT VARCHAR2 )
IS
BEGIN
   IF (newrec_.status IS NOT NULL)
   AND (indrec_.status)
   AND (Validate_SYS.Is_Changed(oldrec_.status, newrec_.status)) THEN
      Status_API.Exist_Db(newrec_.status);
   END IF;
   IF (newrec_.root_cause IS NOT NULL)
   AND (indrec_.root_cause)
   AND (Validate_SYS.Is_Changed(oldrec_.root_cause, newrec_.root_cause)) THEN
      Root_Cause_API.Exist_Db(newrec_.root_cause);
   END IF;
   Error_SYS.Check_Not_Null(lu_name_, 'BUG_ID', newrec_.bug_id);
   Error_SYS.Check_Not_Null(lu_name_, 'JIRA_ID', newrec_.jira_id);
   Error_SYS.Check_Not_Null(lu_name_, 'STATUS', newrec_.status);
   Error_SYS.Check_Not_Null(lu_name_, 'TESTED_BY', newrec_.tested_by);
   Error_SYS.Check_Not_Null(lu_name_, 'DETECTED_BY', newrec_.detected_by);
   Error_SYS.Check_Not_Null(lu_name_, 'ASSIGNED_TO', newrec_.assigned_to);
   Error_SYS.Check_Not_Null(lu_name_, 'ROOT_CAUSE', newrec_.root_cause);
   Error_SYS.Check_Not_Null(lu_name_, 'DETECTED_ON', newrec_.detected_on);
   Error_SYS.Check_Not_Null(lu_name_, 'PRIORITY', newrec_.priority);
END Check_Common___;


-- Prepare_Insert___
--   Set client default values into an attribute string.
PROCEDURE Prepare_Insert___ (
   attr_ IN OUT VARCHAR2 )
IS
BEGIN
   Client_SYS.Clear_Attr(attr_);
END Prepare_Insert___;


-- Check_Insert___
--   Perform validations on a new record before it is insert.
PROCEDURE Check_Insert___ (
   newrec_ IN OUT c_defect_tab%ROWTYPE,
   indrec_ IN OUT Indicator_Rec,
   attr_   IN OUT VARCHAR2 )
IS
   oldrec_ c_defect_tab%ROWTYPE;
BEGIN
   Check_Common___(oldrec_, newrec_, indrec_, attr_);
END Check_Insert___;


-- Insert___
--   Insert a record to the database.
PROCEDURE Insert___ (
   objid_      OUT    VARCHAR2,
   objversion_ OUT    VARCHAR2,
   newrec_     IN OUT c_defect_tab%ROWTYPE,
   attr_       IN OUT VARCHAR2 )
IS
   value_too_large  EXCEPTION;
   PRAGMA           EXCEPTION_INIT(value_too_large, -12899);
BEGIN
   newrec_.rowversion := sysdate;
   newrec_.rowkey := sys_guid();
   Client_SYS.Add_To_Attr('OBJKEY', newrec_.rowkey, attr_);
   INSERT
      INTO c_defect_tab
      VALUES newrec_
      RETURNING rowid INTO objid_;
   objversion_ := to_char(newrec_.rowversion,'YYYYMMDDHH24MISS');
EXCEPTION
   WHEN dup_val_on_index THEN
      DECLARE
         constraint_ VARCHAR2(4000) := Utility_SYS.Get_Constraint_From_Error_Msg(sqlerrm);
      BEGIN
         IF (constraint_ = 'C_DEFECT_RK') THEN
            Error_SYS.Fnd_Rowkey_Exist(lu_name_, newrec_.rowkey);
         ELSIF (constraint_ = 'C_DEFECT_PK') THEN
            Raise_Record_Exist___(newrec_);
         ELSE
            Raise_Constraint_Violated___(newrec_, constraint_);
         END IF;
      END;
   WHEN value_too_large THEN
      Error_SYS.Fnd_Item_Length(lu_name_, sqlerrm);
END Insert___;


-- Prepare_New___
--    Set default values for a table record.
PROCEDURE Prepare_New___ (
   newrec_ IN OUT c_defect_tab%ROWTYPE )
IS
   attr_    VARCHAR2(32000);
   indrec_  Indicator_Rec;
BEGIN
   attr_ := Pack___(newrec_);
   Prepare_Insert___(attr_);
   Unpack___(newrec_, indrec_, attr_);
END Prepare_New___;


-- New___
--    Checks and creates a new record.
PROCEDURE New___ (
   newrec_ IN OUT c_defect_tab%ROWTYPE )
IS
   objid_         VARCHAR2(20);
   objversion_    VARCHAR2(100);
   attr_          VARCHAR2(32000);
   indrec_        Indicator_Rec;
BEGIN
   indrec_ := Get_Indicator_Rec___(newrec_);
   Check_Insert___(newrec_, indrec_, attr_);
   Insert___(objid_, objversion_, newrec_, attr_);
END New___;


-- Check_Update___
--   Perform validations on a new record before it is updated.
PROCEDURE Check_Update___ (
   oldrec_ IN     c_defect_tab%ROWTYPE,
   newrec_ IN OUT c_defect_tab%ROWTYPE,
   indrec_ IN OUT Indicator_Rec,
   attr_   IN OUT VARCHAR2 )
IS
BEGIN
   Validate_SYS.Item_Update(lu_name_, 'BUG_ID', indrec_.bug_id);
   Validate_SYS.Item_Update(lu_name_, 'JIRA_ID', indrec_.jira_id);
   Validate_SYS.Item_Update(lu_name_, 'TESTED_BY', indrec_.tested_by);
   Validate_SYS.Item_Update(lu_name_, 'FS_ID', indrec_.fs_id);
   Validate_SYS.Item_Update(lu_name_, 'CREATED_BY', indrec_.created_by);
   Validate_SYS.Item_Update(lu_name_, 'CLOSED_BY', indrec_.closed_by);
   Validate_SYS.Item_Update(lu_name_, 'LAST_UPDATED_ON', indrec_.last_updated_on);
   Check_Common___(oldrec_, newrec_, indrec_, attr_);
END Check_Update___;


-- Update___
--   Update a record in database with new data.
PROCEDURE Update___ (
   objid_      IN     VARCHAR2,
   oldrec_     IN     c_defect_tab%ROWTYPE,
   newrec_     IN OUT c_defect_tab%ROWTYPE,
   attr_       IN OUT VARCHAR2,
   objversion_ IN OUT VARCHAR2,
   by_keys_    IN     BOOLEAN DEFAULT FALSE )
IS
   value_too_large  EXCEPTION;
   PRAGMA           EXCEPTION_INIT(value_too_large, -12899);
BEGIN
   newrec_.rowversion := sysdate;
   IF by_keys_ THEN
      UPDATE c_defect_tab
         SET ROW = newrec_
         WHERE bug_id = newrec_.bug_id;
   ELSE
      UPDATE c_defect_tab
         SET ROW = newrec_
         WHERE rowid = objid_;
   END IF;
   objversion_ := to_char(newrec_.rowversion,'YYYYMMDDHH24MISS');
EXCEPTION
   WHEN dup_val_on_index THEN
      DECLARE
         constraint_ VARCHAR2(4000) := Utility_SYS.Get_Constraint_From_Error_Msg(sqlerrm);
      BEGIN
         IF (constraint_ = 'C_DEFECT_RK') THEN
            Error_SYS.Fnd_Rowkey_Exist(C_Defect_API.lu_name_, newrec_.rowkey);
         ELSIF (constraint_ = 'C_DEFECT_PK') THEN
            Raise_Record_Exist___(newrec_);
         ELSE
            Raise_Constraint_Violated___(newrec_, constraint_);
         END IF;
      END;
   WHEN value_too_large THEN
      Error_SYS.Fnd_Item_Length(lu_name_, sqlerrm);
END Update___;


-- Modify___
--    Modifies an existing instance of the logical unit.
PROCEDURE Modify___ (
   newrec_         IN OUT c_defect_tab%ROWTYPE,
   lock_mode_wait_ IN     BOOLEAN DEFAULT TRUE )
IS
   objid_      VARCHAR2(20);
   objversion_ VARCHAR2(100);
   attr_       VARCHAR2(32000);
   indrec_     Indicator_rec;
   oldrec_     c_defect_tab%ROWTYPE;
BEGIN
   IF (lock_mode_wait_) THEN
      oldrec_ := Lock_By_Keys___(newrec_.bug_id);
   ELSE
      oldrec_ := Lock_By_Keys_Nowait___(newrec_.bug_id);
   END IF;
   indrec_ := Get_Indicator_Rec___(oldrec_, newrec_);
   Check_Update___(oldrec_, newrec_, indrec_, attr_);
   Update___(objid_, oldrec_, newrec_, attr_, objversion_, TRUE);
END Modify___;


-- Check_Delete___
--   Perform validations on a new record before it is deleted.
PROCEDURE Check_Delete___ (
   remrec_ IN c_defect_tab%ROWTYPE )
IS
   key_ VARCHAR2(2000);
BEGIN
   key_ := remrec_.bug_id||'^';
   Reference_SYS.Check_Restricted_Delete(lu_name_, key_);
END Check_Delete___;


-- Delete___
--   Delete a record from the database.
PROCEDURE Delete___ (
   objid_  IN VARCHAR2,
   remrec_ IN c_defect_tab%ROWTYPE )
IS
   key_ VARCHAR2(2000);
BEGIN
   key_ := remrec_.bug_id||'^';
   Reference_SYS.Do_Cascade_Delete(lu_name_, key_);
   IF (objid_ IS NOT NULL) THEN
      DELETE
         FROM  c_defect_tab
         WHERE rowid = objid_;
   ELSE
      DELETE
         FROM  c_defect_tab
         WHERE bug_id = remrec_.bug_id;
   END IF;
END Delete___;


-- Delete___
--   Delete a record from the database.
@Deprecated
PROCEDURE Delete___ (
   remrec_ IN c_defect_tab%ROWTYPE )
IS
BEGIN
   Delete___(NULL, remrec_);
END Delete___;


-- Remove___
--    Removes an existing instance of the logical unit.
PROCEDURE Remove___ (
   remrec_         IN OUT c_defect_tab%ROWTYPE,
   lock_mode_wait_ IN     BOOLEAN DEFAULT TRUE )
IS
   oldrec_     c_defect_tab%ROWTYPE;
BEGIN
   IF (lock_mode_wait_) THEN
      oldrec_ := Lock_By_Keys___(remrec_.bug_id);
   ELSE
      oldrec_ := Lock_By_Keys_Nowait___(remrec_.bug_id);
   END IF;
   Check_Delete___(oldrec_);
   Delete___(NULL, oldrec_);
END Remove___;


-- Lock__
--    Client-support to lock a specific instance of the logical unit.
@UncheckedAccess
PROCEDURE Lock__ (
   info_       OUT VARCHAR2,
   objid_      IN  VARCHAR2,
   objversion_ IN  VARCHAR2 )
IS
   dummy_ c_defect_tab%ROWTYPE;
BEGIN
   dummy_ := Lock_By_Id___(objid_, objversion_);
   info_ := Client_SYS.Get_All_Info;
END Lock__;


-- New__
--    Client-support interface to create LU instances.
--       action_ = 'PREPARE'
--          Default values and handle of information to client.
--          The default values are set in procedure Prepare_Insert___.
--       action_ = 'CHECK'
--          Check all attributes before creating new object and handle of
--          information to client. The attribute list is unpacked, checked
--          and prepared (defaults) in procedures Unpack___ and Check_Insert___.
--       action_ = 'DO'
--          Creation of new instances of the logical unit and handle of
--          information to client. The attribute list is unpacked, checked
--          and prepared (defaults) in procedures Unpack___ and Check_Insert___
--          before calling procedure Insert___.
PROCEDURE New__ (
   info_       OUT    VARCHAR2,
   objid_      OUT    VARCHAR2,
   objversion_ OUT    VARCHAR2,
   attr_       IN OUT VARCHAR2,
   action_     IN     VARCHAR2 )
IS
   newrec_   c_defect_tab%ROWTYPE;
   indrec_   Indicator_Rec;
BEGIN
   IF (action_ = 'PREPARE') THEN
      Prepare_Insert___(attr_);
   ELSIF (action_ = 'CHECK') THEN
      Unpack___(newrec_, indrec_, attr_);
      Check_Insert___(newrec_, indrec_, attr_);
   ELSIF (action_ = 'DO') THEN
      Unpack___(newrec_, indrec_, attr_);
      Check_Insert___(newrec_, indrec_, attr_);
      Insert___(objid_, objversion_, newrec_, attr_);
   END IF;
   info_ := Client_SYS.Get_All_Info;
END New__;


-- Modify__
--    Client-support interface to modify attributes for LU instances.
--       action_ = 'CHECK'
--          Check all attributes before modifying an existing object and
--          handle of information to client. The attribute list is unpacked,
--          checked and prepared(defaults) in procedures Unpack___ and Check_Update___.
--       action_ = 'DO'
--          Modification of an existing instance of the logical unit. The
--          procedure unpacks the attributes, checks all values before
--          procedure Update___ is called.
PROCEDURE Modify__ (
   info_       OUT    VARCHAR2,
   objid_      IN     VARCHAR2,
   objversion_ IN OUT VARCHAR2,
   attr_       IN OUT VARCHAR2,
   action_     IN     VARCHAR2 )
IS
   oldrec_   c_defect_tab%ROWTYPE;
   newrec_   c_defect_tab%ROWTYPE;
   indrec_   Indicator_Rec;
BEGIN
   IF (action_ = 'CHECK') THEN
      oldrec_ := Get_Object_By_Id___(objid_);
      newrec_ := oldrec_;
      Unpack___(newrec_, indrec_, attr_);
      Check_Update___(oldrec_, newrec_, indrec_, attr_);
   ELSIF (action_ = 'DO') THEN
      oldrec_ := Lock_By_Id___(objid_, objversion_);
      newrec_ := oldrec_;
      Unpack___(newrec_, indrec_, attr_);
      Check_Update___(oldrec_, newrec_, indrec_, attr_);
      Update___(objid_, oldrec_, newrec_, attr_, objversion_);
   END IF;
   info_ := Client_SYS.Get_All_Info;
END Modify__;


-- Remove__
--    Client-support interface to remove LU instances.
--       action_ = 'CHECK'
--          Check whether a specific LU-instance may be removed or not.
--          The procedure fetches the complete record by calling procedure
--          Get_Object_By_Id___. Then the check is made by calling procedure
--          Check_Delete___.
--       action_ = 'DO'
--          Remove an existing instance of the logical unit. The procedure
--          fetches the complete LU-record, checks for a delete and then
--          deletes the record by calling procedure Delete___.
PROCEDURE Remove__ (
   info_       OUT VARCHAR2,
   objid_      IN  VARCHAR2,
   objversion_ IN  VARCHAR2,
   action_     IN  VARCHAR2 )
IS
   remrec_ c_defect_tab%ROWTYPE;
BEGIN
   IF (action_ = 'CHECK') THEN
      remrec_ := Get_Object_By_Id___(objid_);
      Check_Delete___(remrec_);
   ELSIF (action_ = 'DO') THEN
      remrec_ := Lock_By_Id___(objid_, objversion_);
      Check_Delete___(remrec_);
      Delete___(objid_, remrec_);
   END IF;
   info_ := Client_SYS.Get_All_Info;
END Remove__;


-- Get_Key_By_Rowkey
--   Returns a table record with only keys (other attributes are NULL) based on a rowkey.
@UncheckedAccess
FUNCTION Get_Key_By_Rowkey (
   rowkey_ IN VARCHAR2 ) RETURN c_defect_tab%ROWTYPE
IS
   rec_ c_defect_tab%ROWTYPE;
BEGIN
   IF (rowkey_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT bug_id
      INTO  rec_.bug_id
      FROM  c_defect_tab
      WHERE rowkey = rowkey_;
   RETURN rec_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN rec_;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(rec_.bug_id, 'Get_Key_By_Rowkey');
END Get_Key_By_Rowkey;


-- Exist
--   Checks if given pointer (e.g. primary key) to an instance of this
--   logical unit exists. If not an exception will be raised.
@UncheckedAccess
PROCEDURE Exist (
   bug_id_ IN NUMBER )
IS
BEGIN
   IF (NOT Check_Exist___(bug_id_)) THEN
      Raise_Record_Not_Exist___(bug_id_);
   END IF;
END Exist;


-- Exists
--   Same check as Exist, but returns a BOOLEAN value instead of exception.
@UncheckedAccess
FUNCTION Exists (
   bug_id_ IN NUMBER ) RETURN BOOLEAN
IS
BEGIN
   RETURN Check_Exist___(bug_id_);
END Exists;

-- Rowkey_Exist
--   Checks whether the rowkey exists
--   If not an exception will be raised.
@UncheckedAccess
PROCEDURE Rowkey_Exist (
   rowkey_ IN VARCHAR2 )
IS
   bug_id_ c_defect_tab.bug_id%TYPE;
BEGIN
   IF (rowkey_ IS NULL) THEN
      RAISE no_data_found;
   END IF;
   SELECT bug_id
   INTO  bug_id_
   FROM  c_defect_tab
   WHERE rowkey = rowkey_;
EXCEPTION
   WHEN no_data_found THEN
      Raise_Record_Not_Exist___(bug_id_);
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Rowkey_Exist___');
END Rowkey_Exist;


-- Get_Jira_Id
--   Fetches the JiraId attribute for a record.
@UncheckedAccess
FUNCTION Get_Jira_Id (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.jira_id%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT jira_id
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Jira_Id');
END Get_Jira_Id;


-- Get_Status
--   Fetches the Status attribute for a record.
@UncheckedAccess
FUNCTION Get_Status (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.status%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT status
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN Status_API.Decode(temp_);
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Status');
END Get_Status;


-- Get_Status_Db
--   Fetches the DB value of Status attribute for a record.
@UncheckedAccess
FUNCTION Get_Status_Db (
   bug_id_ IN NUMBER ) RETURN c_defect_tab.status%TYPE
IS
   temp_ c_defect_tab.status%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT status
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Status_Db');
END Get_Status_Db;


-- Get_Description
--   Fetches the Description attribute for a record.
@UncheckedAccess
FUNCTION Get_Description (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.description%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT description
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Description');
END Get_Description;


-- Get_Tested_By
--   Fetches the TestedBy attribute for a record.
@UncheckedAccess
FUNCTION Get_Tested_By (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.tested_by%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT tested_by
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Tested_By');
END Get_Tested_By;


-- Get_Detected_By
--   Fetches the DetectedBy attribute for a record.
@UncheckedAccess
FUNCTION Get_Detected_By (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.detected_by%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT detected_by
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Detected_By');
END Get_Detected_By;


-- Get_Assigned_To
--   Fetches the AssignedTo attribute for a record.
@UncheckedAccess
FUNCTION Get_Assigned_To (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.assigned_to%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT assigned_to
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Assigned_To');
END Get_Assigned_To;


-- Get_Root_Cause
--   Fetches the RootCause attribute for a record.
@UncheckedAccess
FUNCTION Get_Root_Cause (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.root_cause%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT root_cause
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN Root_Cause_API.Decode(temp_);
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Root_Cause');
END Get_Root_Cause;


-- Get_Root_Cause_Db
--   Fetches the DB value of RootCause attribute for a record.
@UncheckedAccess
FUNCTION Get_Root_Cause_Db (
   bug_id_ IN NUMBER ) RETURN c_defect_tab.root_cause%TYPE
IS
   temp_ c_defect_tab.root_cause%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT root_cause
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Root_Cause_Db');
END Get_Root_Cause_Db;


-- Get_Detected_On
--   Fetches the DetectedOn attribute for a record.
@UncheckedAccess
FUNCTION Get_Detected_On (
   bug_id_ IN NUMBER ) RETURN DATE
IS
   temp_ c_defect_tab.detected_on%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT detected_on
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Detected_On');
END Get_Detected_On;


-- Get_Detected_In_Env
--   Fetches the DetectedInEnv attribute for a record.
@UncheckedAccess
FUNCTION Get_Detected_In_Env (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.detected_in_env%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT detected_in_env
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Detected_In_Env');
END Get_Detected_In_Env;


-- Get_Category
--   Fetches the Category attribute for a record.
@UncheckedAccess
FUNCTION Get_Category (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.category%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT category
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Category');
END Get_Category;


-- Get_Git_Pr_No
--   Fetches the GitPrNo attribute for a record.
@UncheckedAccess
FUNCTION Get_Git_Pr_No (
   bug_id_ IN NUMBER ) RETURN NUMBER
IS
   temp_ c_defect_tab.git_pr_no%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT git_pr_no
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Git_Pr_No');
END Get_Git_Pr_No;


-- Get_Priority
--   Fetches the Priority attribute for a record.
@UncheckedAccess
FUNCTION Get_Priority (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.priority%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT priority
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Priority');
END Get_Priority;


-- Get_Closed_In_Release
--   Fetches the ClosedInRelease attribute for a record.
@UncheckedAccess
FUNCTION Get_Closed_In_Release (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.closed_in_release%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT closed_in_release
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Closed_In_Release');
END Get_Closed_In_Release;


-- Get_Closed_On
--   Fetches the ClosedOn attribute for a record.
@UncheckedAccess
FUNCTION Get_Closed_On (
   bug_id_ IN NUMBER ) RETURN DATE
IS
   temp_ c_defect_tab.closed_on%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT closed_on
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Closed_On');
END Get_Closed_On;


-- Get_Remarks
--   Fetches the Remarks attribute for a record.
@UncheckedAccess
FUNCTION Get_Remarks (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.remarks%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT remarks
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Remarks');
END Get_Remarks;


-- Get_Sub_Project_Id
--   Fetches the SubProjectId attribute for a record.
@UncheckedAccess
FUNCTION Get_Sub_Project_Id (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.sub_project_id%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT sub_project_id
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Sub_Project_Id');
END Get_Sub_Project_Id;


-- Get_Fs_Id
--   Fetches the FsId attribute for a record.
@UncheckedAccess
FUNCTION Get_Fs_Id (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.fs_id%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT fs_id
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Fs_Id');
END Get_Fs_Id;


-- Get_Dev_Status
--   Fetches the DevStatus attribute for a record.
@UncheckedAccess
FUNCTION Get_Dev_Status (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.dev_status%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT dev_status
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Dev_Status');
END Get_Dev_Status;


-- Get_Created_By
--   Fetches the CreatedBy attribute for a record.
@UncheckedAccess
FUNCTION Get_Created_By (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.created_by%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT created_by
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Created_By');
END Get_Created_By;


-- Get_Closed_By
--   Fetches the ClosedBy attribute for a record.
@UncheckedAccess
FUNCTION Get_Closed_By (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   temp_ c_defect_tab.closed_by%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT closed_by
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Closed_By');
END Get_Closed_By;


-- Get_Last_Updated_On
--   Fetches the LastUpdatedOn attribute for a record.
@UncheckedAccess
FUNCTION Get_Last_Updated_On (
   bug_id_ IN NUMBER ) RETURN DATE
IS
   temp_ c_defect_tab.last_updated_on%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT last_updated_on
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Last_Updated_On');
END Get_Last_Updated_On;

-- Get_By_Rowkey
--   Fetches a record containing the public attributes by rowkey inparameter.
@UncheckedAccess
FUNCTION Get_By_Rowkey (
   rowkey_ IN VARCHAR2 ) RETURN Public_Rec
IS
   rowrec_ c_defect_tab%ROWTYPE;
BEGIN
   rowrec_ := Get_Key_By_Rowkey(rowkey_);
   RETURN Get(rowrec_.bug_id);
END Get_By_Rowkey;

-- Get
--   Fetches a record containing the public attributes.
@UncheckedAccess
FUNCTION Get (
   bug_id_ IN NUMBER ) RETURN Public_Rec
IS
   temp_ Public_Rec;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT bug_id, rowid, rowversion, rowkey,
          jira_id, 
          status, 
          description, 
          tested_by, 
          detected_by, 
          assigned_to, 
          root_cause, 
          detected_on, 
          detected_in_env, 
          category, 
          git_pr_no, 
          priority, 
          closed_in_release, 
          closed_on, 
          remarks, 
          sub_project_id, 
          fs_id, 
          dev_status, 
          created_by, 
          closed_by, 
          last_updated_on
      INTO  temp_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get');
END Get;


-- Get_Objkey
--   Fetches the objkey attribute for a record.
@UncheckedAccess
FUNCTION Get_Objkey (
   bug_id_ IN NUMBER ) RETURN VARCHAR2
IS
   rowkey_ c_defect_tab.rowkey%TYPE;
BEGIN
   IF (bug_id_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT rowkey
      INTO  rowkey_
      FROM  c_defect_tab
      WHERE bug_id = bug_id_;
   RETURN rowkey_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(bug_id_, 'Get_Objkey');
END Get_Objkey;



-------------------- COMPLEX STRUCTURE METHODS ------------------------------------




-------------------- FOUNDATION1 METHODS ------------------------------------


-- Init
--   Framework method that initializes this package.
@UncheckedAccess
PROCEDURE Init
IS
BEGIN
   NULL;
END Init;