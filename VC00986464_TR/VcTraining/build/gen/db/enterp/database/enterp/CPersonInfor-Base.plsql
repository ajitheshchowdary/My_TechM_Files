-----------------------------------------------------------------------------
--
--  Logical unit: CPersonInfor
--  Component:    ENTERP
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
--  (name                           C_PERSON_INFOR_TAB.name%TYPE);

TYPE Public_Rec IS RECORD
  (name                           C_PERSON_INFOR_TAB.name%TYPE,
   "rowid"                        rowid,
   rowversion                     C_PERSON_INFOR_TAB.rowversion%TYPE,
   rowkey                         C_PERSON_INFOR_TAB.rowkey%TYPE,
   person_id                      C_PERSON_INFOR_TAB.person_id%TYPE,
   alter_name                     C_PERSON_INFOR_TAB.alter_name%TYPE,
   default_language               C_PERSON_INFOR_TAB.default_language%TYPE,
   country                        C_PERSON_INFOR_TAB.country%TYPE,
   creation_date                  C_PERSON_INFOR_TAB.creation_date%TYPE,
   user_id                        C_PERSON_INFOR_TAB.user_id%TYPE);




-------------------- PRIVATE DECLARATIONS -----------------------------------

TYPE Indicator_Rec IS RECORD
  (name                           BOOLEAN := FALSE,
   person_id                      BOOLEAN := FALSE,
   alter_name                     BOOLEAN := FALSE,
   default_language               BOOLEAN := FALSE,
   country                        BOOLEAN := FALSE,
   creation_date                  BOOLEAN := FALSE,
   user_id                        BOOLEAN := FALSE);

-------------------- BASE METHODS -------------------------------------------

-- Key_Message___
--    Returns an error message containing the keys.
FUNCTION Key_Message___ (
   name_ IN VARCHAR2 ) RETURN VARCHAR2 
IS
   msg_ VARCHAR2(4000) := Message_SYS.Construct('ERROR_KEY');
BEGIN
   Message_SYS.Add_Attribute(msg_, 'NAME', name_);
   RETURN msg_;
END Key_Message___;

-- Formatted_Key___
--    Returns an error string containing the keys.
FUNCTION Formatted_Key___ (
   name_ IN VARCHAR2 ) RETURN VARCHAR2
IS
   formatted_key_ VARCHAR2(4000) := Language_SYS.Translate_Item_Prompt_(lu_name_, 'NAME', Fnd_Session_API.Get_Language) || ': ' || name_;
BEGIN
   RETURN formatted_key_;
END Formatted_Key___;

-- Raise_Too_Many_Rows___
--    Raises error for: More then one row found for a single key.
PROCEDURE Raise_Too_Many_Rows___ (
   name_ IN VARCHAR2,
   methodname_ IN VARCHAR2 )
IS
BEGIN
   Error_SYS.Set_Key_Values(Key_Message___(name_),
                            Formatted_Key___(name_));
   Error_SYS.Fnd_Too_Many_Rows(C_Person_Infor_API.lu_name_, NULL, methodname_);
END Raise_Too_Many_Rows___;


-- Raise_Record_Not_Exist___
--    Raises error for: No data found for given key.
PROCEDURE Raise_Record_Not_Exist___ (
   name_ IN VARCHAR2 )
IS
BEGIN
   Error_SYS.Set_Key_Values(Key_Message___(name_),
                            Formatted_Key___(name_));
   Error_SYS.Fnd_Record_Not_Exist(C_Person_Infor_API.lu_name_);
END Raise_Record_Not_Exist___;


-- Raise_Record_Exist___
--    Raises error for: Data with given key value already exist.
PROCEDURE Raise_Record_Exist___ (
   rec_ IN c_person_infor_tab%ROWTYPE )
IS
BEGIN
   Error_SYS.Set_Key_Values(Key_Message___(rec_.name),
                            Formatted_Key___(rec_.name));
   Error_SYS.Fnd_Record_Exist(C_Person_Infor_API.lu_name_);
END Raise_Record_Exist___;

-- Raise_Constraint_Violated___
--    Raises error for: Data with given value for constraint that already exist.
--    constraint_ contains the violated constraint to be used when overriding the method.
PROCEDURE Raise_Constraint_Violated___ (
   rec_ IN c_person_infor_tab%ROWTYPE,
   constraint_ IN VARCHAR2 )
IS
BEGIN
   Error_SYS.Fnd_Record_Exist(C_Person_Infor_API.lu_name_);
END Raise_Constraint_Violated___;


-- Raise_Item_Format___
--    Raises error for: Data value format is incorrect.
PROCEDURE Raise_Item_Format___ (
   name_ IN VARCHAR2,
   value_ IN VARCHAR2 )
IS
BEGIN
   Error_SYS.Fnd_Item_Format(C_Person_Infor_API.lu_name_, name_, value_);
END Raise_Item_Format___;

-- Raise_Record_Modified___
--    Raises error for: The database row is newer then the current.
PROCEDURE Raise_Record_Modified___ (
   rec_ IN c_person_infor_tab%ROWTYPE )
IS
BEGIN
   Error_SYS.Set_Key_Values(Key_Message___(rec_.name),
                            Formatted_Key___(rec_.name));
   Error_SYS.Fnd_Record_Modified(C_Person_Infor_API.lu_name_);
END Raise_Record_Modified___;


-- Raise_Record_Locked___
--    Raises error for: The database row is already locked.
PROCEDURE Raise_Record_Locked___ (
   name_ IN VARCHAR2 )
IS
BEGIN
   Error_SYS.Set_Key_Values(Key_Message___(name_),
                            Formatted_Key___(name_));
   Error_SYS.Fnd_Record_Locked(C_Person_Infor_API.lu_name_);
END Raise_Record_Locked___;


-- Raise_Record_Removed___
--    Raises error for: The database row is no longer present.
PROCEDURE Raise_Record_Removed___ (
   name_ IN VARCHAR2 )
IS
BEGIN
   Error_SYS.Set_Key_Values(Key_Message___(name_),
                            Formatted_Key___(name_));
   Error_SYS.Fnd_Record_Removed(C_Person_Infor_API.lu_name_);
END Raise_Record_Removed___;


-- Lock_By_Id___
--    Locks a database row based on the objid and objversion.
FUNCTION Lock_By_Id___ (
   objid_      IN VARCHAR2,
   objversion_ IN VARCHAR2 ) RETURN c_person_infor_tab%ROWTYPE
IS
   row_locked  EXCEPTION;
   PRAGMA      EXCEPTION_INIT(row_locked, -0054);
   rec_        c_person_infor_tab%ROWTYPE;
BEGIN
   SELECT *
      INTO  rec_
      FROM  c_person_infor_tab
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
            FROM  c_person_infor_tab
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
   name_ IN VARCHAR2) RETURN c_person_infor_tab%ROWTYPE
IS
   rec_        c_person_infor_tab%ROWTYPE;
BEGIN
   BEGIN
      SELECT *
         INTO  rec_
         FROM  c_person_infor_tab
         WHERE name = name_
         FOR UPDATE;
      RETURN rec_;
   EXCEPTION
      WHEN no_data_found THEN
         Raise_Record_Removed___(name_);
      WHEN too_many_rows THEN
         Raise_Too_Many_Rows___(name_, 'Lock_By_Keys___');
   END;
END Lock_By_Keys___;


-- Lock_By_Keys_Nowait___
--    Locks a database row based on the primary key values.
--    Raises exception if row already locked.
FUNCTION Lock_By_Keys_Nowait___ (
   name_ IN VARCHAR2) RETURN c_person_infor_tab%ROWTYPE
IS
   row_locked  EXCEPTION;
   PRAGMA      EXCEPTION_INIT(row_locked, -0054);
   rec_        c_person_infor_tab%ROWTYPE;
BEGIN
   BEGIN
      SELECT *
         INTO  rec_
         FROM  c_person_infor_tab
         WHERE name = name_
         FOR UPDATE NOWAIT;
      RETURN rec_;
   EXCEPTION
      WHEN row_locked THEN
         Raise_Record_Locked___(name_);
      WHEN too_many_rows THEN
         Raise_Too_Many_Rows___(name_, 'Lock_By_Keys___');
      WHEN no_data_found THEN
         Raise_Record_Removed___(name_);
   END;
END Lock_By_Keys_Nowait___;


-- Get_Object_By_Id___
--    Fetched a database row based on given the objid.
FUNCTION Get_Object_By_Id___ (
   objid_ IN VARCHAR2 ) RETURN c_person_infor_tab%ROWTYPE
IS
   lu_rec_ c_person_infor_tab%ROWTYPE;
BEGIN
   SELECT *
      INTO  lu_rec_
      FROM  c_person_infor_tab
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
   name_ IN VARCHAR2 ) RETURN c_person_infor_tab%ROWTYPE
IS
   lu_rec_ c_person_infor_tab%ROWTYPE;
BEGIN
   SELECT *
      INTO  lu_rec_
      FROM  c_person_infor_tab
      WHERE name = name_;
   RETURN lu_rec_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN lu_rec_;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Get_Object_By_Keys___');
END Get_Object_By_Keys___;


-- Check_Exist___
--    Checks if a database row is already stored based on the primary key values.
@UncheckedAccess
FUNCTION Check_Exist___ (
   name_ IN VARCHAR2 ) RETURN BOOLEAN
IS
   dummy_ NUMBER;
BEGIN
   IF (name_ IS NULL) THEN
      RETURN FALSE;
   END IF;
   SELECT 1
      INTO  dummy_
      FROM  c_person_infor_tab
      WHERE name = name_;
   RETURN TRUE;
EXCEPTION
   WHEN no_data_found THEN
      RETURN FALSE;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Check_Exist___');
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
      FROM  c_person_infor_tab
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
   name_ IN VARCHAR2 )
IS
BEGIN
   SELECT rowid, to_char(rowversion,'YYYYMMDDHH24MISS')
      INTO  objid_, objversion_
      FROM  c_person_infor_tab
      WHERE name = name_;
EXCEPTION
   WHEN no_data_found THEN
      objid_      := NULL;
      objversion_ := NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Get_Id_Version_By_Keys___');
END Get_Id_Version_By_Keys___;


-- Unpack___
--   Reads an attribute string and unpacks its contents into a record.
PROCEDURE Unpack___ (
   newrec_   IN OUT c_person_infor_tab%ROWTYPE,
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
      WHEN ('NAME') THEN
         newrec_.name := value_;
         indrec_.name := TRUE;
      WHEN ('PERSON_ID') THEN
         newrec_.person_id := value_;
         indrec_.person_id := TRUE;
      WHEN ('ALTER_NAME') THEN
         newrec_.alter_name := value_;
         indrec_.alter_name := TRUE;
      WHEN ('DEFAULT_LANGUAGE') THEN
         newrec_.default_language := Default_Language_API.Encode(value_);
         IF (value_ IS NOT NULL AND newrec_.default_language IS NULL) THEN
            RAISE value_error;
         END IF;
         indrec_.default_language := TRUE;
      WHEN ('DEFAULT_LANGUAGE_DB') THEN
         newrec_.default_language := value_;
         indrec_.default_language := TRUE;
      WHEN ('COUNTRY') THEN
         newrec_.country := Country_API.Encode(value_);
         IF (value_ IS NOT NULL AND newrec_.country IS NULL) THEN
            RAISE value_error;
         END IF;
         indrec_.country := TRUE;
      WHEN ('COUNTRY_DB') THEN
         newrec_.country := value_;
         indrec_.country := TRUE;
      WHEN ('CREATION_DATE') THEN
         newrec_.creation_date := Client_SYS.Attr_Value_To_Date(value_);
         indrec_.creation_date := TRUE;
      WHEN ('USER_ID') THEN
         newrec_.user_id := User_Id_API.Encode(value_);
         IF (value_ IS NOT NULL AND newrec_.user_id IS NULL) THEN
            RAISE value_error;
         END IF;
         indrec_.user_id := TRUE;
      WHEN ('USER_ID_DB') THEN
         newrec_.user_id := value_;
         indrec_.user_id := TRUE;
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
   rec_ IN c_person_infor_tab%ROWTYPE ) RETURN VARCHAR2
IS
   attr_ VARCHAR2(32000);
BEGIN
   Client_SYS.Clear_Attr(attr_);
   IF (rec_.name IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('NAME', rec_.name, attr_);
   END IF;
   IF (rec_.person_id IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('PERSON_ID', rec_.person_id, attr_);
   END IF;
   IF (rec_.alter_name IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('ALTER_NAME', rec_.alter_name, attr_);
   END IF;
   IF (rec_.default_language IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('DEFAULT_LANGUAGE', Default_Language_API.Decode(rec_.default_language), attr_);
      Client_SYS.Add_To_Attr('DEFAULT_LANGUAGE_DB', rec_.default_language, attr_);
   END IF;
   IF (rec_.country IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('COUNTRY', Country_API.Decode(rec_.country), attr_);
      Client_SYS.Add_To_Attr('COUNTRY_DB', rec_.country, attr_);
   END IF;
   IF (rec_.creation_date IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('CREATION_DATE', rec_.creation_date, attr_);
   END IF;
   IF (rec_.user_id IS NOT NULL) THEN
      Client_SYS.Add_To_Attr('USER_ID', User_Id_API.Decode(rec_.user_id), attr_);
      Client_SYS.Add_To_Attr('USER_ID_DB', rec_.user_id, attr_);
   END IF;
   RETURN attr_;
END Pack___;


FUNCTION Pack___ (
   rec_ IN c_person_infor_tab%ROWTYPE,
   indrec_ IN Indicator_Rec ) RETURN VARCHAR2
IS
   attr_ VARCHAR2(32000);
BEGIN
   Client_SYS.Clear_Attr(attr_);
   IF (indrec_.name) THEN
      Client_SYS.Add_To_Attr('NAME', rec_.name, attr_);
   END IF;
   IF (indrec_.person_id) THEN
      Client_SYS.Add_To_Attr('PERSON_ID', rec_.person_id, attr_);
   END IF;
   IF (indrec_.alter_name) THEN
      Client_SYS.Add_To_Attr('ALTER_NAME', rec_.alter_name, attr_);
   END IF;
   IF (indrec_.default_language) THEN
      Client_SYS.Add_To_Attr('DEFAULT_LANGUAGE', Default_Language_API.Decode(rec_.default_language), attr_);
      Client_SYS.Add_To_Attr('DEFAULT_LANGUAGE_DB', rec_.default_language, attr_);
   END IF;
   IF (indrec_.country) THEN
      Client_SYS.Add_To_Attr('COUNTRY', Country_API.Decode(rec_.country), attr_);
      Client_SYS.Add_To_Attr('COUNTRY_DB', rec_.country, attr_);
   END IF;
   IF (indrec_.creation_date) THEN
      Client_SYS.Add_To_Attr('CREATION_DATE', rec_.creation_date, attr_);
   END IF;
   IF (indrec_.user_id) THEN
      Client_SYS.Add_To_Attr('USER_ID', User_Id_API.Decode(rec_.user_id), attr_);
      Client_SYS.Add_To_Attr('USER_ID_DB', rec_.user_id, attr_);
   END IF;
   RETURN attr_;
END Pack___;



-- Pack_Table___
--   Reads a record and packs its contents into an attribute string.
--   Similar to Pack___ but just uses table column names and DB values
FUNCTION Pack_Table___ (
   rec_ IN c_person_infor_tab%ROWTYPE ) RETURN VARCHAR2
IS
   attr_ VARCHAR2(32000);
BEGIN
   Client_SYS.Clear_Attr(attr_);
   Client_SYS.Add_To_Attr('NAME', rec_.name, attr_);
   Client_SYS.Add_To_Attr('PERSON_ID', rec_.person_id, attr_);
   Client_SYS.Add_To_Attr('ALTER_NAME', rec_.alter_name, attr_);
   Client_SYS.Add_To_Attr('DEFAULT_LANGUAGE', rec_.default_language, attr_);
   Client_SYS.Add_To_Attr('COUNTRY', rec_.country, attr_);
   Client_SYS.Add_To_Attr('CREATION_DATE', rec_.creation_date, attr_);
   Client_SYS.Add_To_Attr('USER_ID', rec_.user_id, attr_);
   Client_SYS.Add_To_Attr('ROWKEY', rec_.rowkey, attr_);
   RETURN attr_;
END Pack_Table___;



-- Public_To_Table___
--   Reads values in the public_rec record and returns them in a table rowtype record.
FUNCTION Public_To_Table___ (
   public_ IN Public_Rec ) RETURN c_person_infor_tab%ROWTYPE
IS
   rec_ c_person_infor_tab%ROWTYPE;
BEGIN
   rec_.rowversion                     := public_.rowversion;
   rec_.rowkey                         := public_.rowkey;
   rec_.name                           := public_.name;
   rec_.person_id                      := public_.person_id;
   rec_.alter_name                     := public_.alter_name;
   rec_.default_language               := public_.default_language;
   rec_.country                        := public_.country;
   rec_.creation_date                  := public_.creation_date;
   rec_.user_id                        := public_.user_id;
   RETURN rec_;
END Public_To_Table___;



-- Table_To_Public___
--   Reads values in the table rowtype record and returns them in a public_rec record.
FUNCTION Table_To_Public___ (
   rec_ IN c_person_infor_tab%ROWTYPE ) RETURN Public_Rec
IS
   public_ Public_Rec;
BEGIN
   public_.rowversion                     := rec_.rowversion;
   public_.rowkey                         := rec_.rowkey;
   public_.name                           := rec_.name;
   public_.person_id                      := rec_.person_id;
   public_.alter_name                     := rec_.alter_name;
   public_.default_language               := rec_.default_language;
   public_.country                        := rec_.country;
   public_.creation_date                  := rec_.creation_date;
   public_.user_id                        := rec_.user_id;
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
   rec_ IN c_person_infor_tab%ROWTYPE ) RETURN Indicator_Rec
IS
   indrec_ Indicator_Rec;
BEGIN
   indrec_.name := rec_.name IS NOT NULL;
   indrec_.person_id := rec_.person_id IS NOT NULL;
   indrec_.alter_name := rec_.alter_name IS NOT NULL;
   indrec_.default_language := rec_.default_language IS NOT NULL;
   indrec_.country := rec_.country IS NOT NULL;
   indrec_.creation_date := rec_.creation_date IS NOT NULL;
   indrec_.user_id := rec_.user_id IS NOT NULL;
   RETURN indrec_;
END Get_Indicator_Rec___;


-- Get_Indicator_Rec___
--   Returns an Indicator_Rec that reflects the difference between two table records.
FUNCTION Get_Indicator_Rec___ (
   oldrec_ IN c_person_infor_tab%ROWTYPE,
   newrec_ IN c_person_infor_tab%ROWTYPE ) RETURN Indicator_Rec
IS
   indrec_ Indicator_Rec;
BEGIN
   indrec_.name := Validate_SYS.Is_Changed(oldrec_.name, newrec_.name);
   indrec_.person_id := Validate_SYS.Is_Changed(oldrec_.person_id, newrec_.person_id);
   indrec_.alter_name := Validate_SYS.Is_Changed(oldrec_.alter_name, newrec_.alter_name);
   indrec_.default_language := Validate_SYS.Is_Changed(oldrec_.default_language, newrec_.default_language);
   indrec_.country := Validate_SYS.Is_Changed(oldrec_.country, newrec_.country);
   indrec_.creation_date := Validate_SYS.Is_Changed(oldrec_.creation_date, newrec_.creation_date);
   indrec_.user_id := Validate_SYS.Is_Changed(oldrec_.user_id, newrec_.user_id);
   RETURN indrec_;
END Get_Indicator_Rec___;


-- Check_Common___
--   Perform validations on a record, that should be done for both insert and delete.
PROCEDURE Check_Common___ (
   oldrec_ IN     c_person_infor_tab%ROWTYPE,
   newrec_ IN OUT c_person_infor_tab%ROWTYPE,
   indrec_ IN OUT Indicator_Rec,
   attr_   IN OUT VARCHAR2 )
IS
BEGIN
   IF (newrec_.default_language IS NOT NULL)
   AND (indrec_.default_language)
   AND (Validate_SYS.Is_Changed(oldrec_.default_language, newrec_.default_language)) THEN
      Default_Language_API.Exist_Db(newrec_.default_language);
   END IF;
   IF (newrec_.country IS NOT NULL)
   AND (indrec_.country)
   AND (Validate_SYS.Is_Changed(oldrec_.country, newrec_.country)) THEN
      Country_API.Exist_Db(newrec_.country);
   END IF;
   IF (newrec_.user_id IS NOT NULL)
   AND (indrec_.user_id)
   AND (Validate_SYS.Is_Changed(oldrec_.user_id, newrec_.user_id)) THEN
      User_Id_API.Exist_Db(newrec_.user_id);
   END IF;
   Error_SYS.Check_Not_Null(lu_name_, 'NAME', newrec_.name);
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
   newrec_ IN OUT c_person_infor_tab%ROWTYPE,
   indrec_ IN OUT Indicator_Rec,
   attr_   IN OUT VARCHAR2 )
IS
   oldrec_ c_person_infor_tab%ROWTYPE;
BEGIN
   Check_Common___(oldrec_, newrec_, indrec_, attr_);
END Check_Insert___;


-- Insert___
--   Insert a record to the database.
PROCEDURE Insert___ (
   objid_      OUT    VARCHAR2,
   objversion_ OUT    VARCHAR2,
   newrec_     IN OUT c_person_infor_tab%ROWTYPE,
   attr_       IN OUT VARCHAR2 )
IS
   value_too_large  EXCEPTION;
   PRAGMA           EXCEPTION_INIT(value_too_large, -12899);
BEGIN
   newrec_.rowversion := sysdate;
   newrec_.rowkey := sys_guid();
   Client_SYS.Add_To_Attr('OBJKEY', newrec_.rowkey, attr_);
   INSERT
      INTO c_person_infor_tab
      VALUES newrec_
      RETURNING rowid INTO objid_;
   objversion_ := to_char(newrec_.rowversion,'YYYYMMDDHH24MISS');
EXCEPTION
   WHEN dup_val_on_index THEN
      DECLARE
         constraint_ VARCHAR2(4000) := Utility_SYS.Get_Constraint_From_Error_Msg(sqlerrm);
      BEGIN
         IF (constraint_ = 'C_PERSON_INFOR_RK') THEN
            Error_SYS.Fnd_Rowkey_Exist(lu_name_, newrec_.rowkey);
         ELSIF (constraint_ = 'C_PERSON_INFOR_PK') THEN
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
   newrec_ IN OUT c_person_infor_tab%ROWTYPE )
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
   newrec_ IN OUT c_person_infor_tab%ROWTYPE )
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
   oldrec_ IN     c_person_infor_tab%ROWTYPE,
   newrec_ IN OUT c_person_infor_tab%ROWTYPE,
   indrec_ IN OUT Indicator_Rec,
   attr_   IN OUT VARCHAR2 )
IS
BEGIN
   Validate_SYS.Item_Update(lu_name_, 'NAME', indrec_.name);
   Validate_SYS.Item_Update(lu_name_, 'PERSON_ID', indrec_.person_id);
   Validate_SYS.Item_Update(lu_name_, 'CREATION_DATE', indrec_.creation_date);
   Check_Common___(oldrec_, newrec_, indrec_, attr_);
END Check_Update___;


-- Update___
--   Update a record in database with new data.
PROCEDURE Update___ (
   objid_      IN     VARCHAR2,
   oldrec_     IN     c_person_infor_tab%ROWTYPE,
   newrec_     IN OUT c_person_infor_tab%ROWTYPE,
   attr_       IN OUT VARCHAR2,
   objversion_ IN OUT VARCHAR2,
   by_keys_    IN     BOOLEAN DEFAULT FALSE )
IS
   value_too_large  EXCEPTION;
   PRAGMA           EXCEPTION_INIT(value_too_large, -12899);
BEGIN
   newrec_.rowversion := sysdate;
   IF by_keys_ THEN
      UPDATE c_person_infor_tab
         SET ROW = newrec_
         WHERE name = newrec_.name;
   ELSE
      UPDATE c_person_infor_tab
         SET ROW = newrec_
         WHERE rowid = objid_;
   END IF;
   objversion_ := to_char(newrec_.rowversion,'YYYYMMDDHH24MISS');
EXCEPTION
   WHEN dup_val_on_index THEN
      DECLARE
         constraint_ VARCHAR2(4000) := Utility_SYS.Get_Constraint_From_Error_Msg(sqlerrm);
      BEGIN
         IF (constraint_ = 'C_PERSON_INFOR_RK') THEN
            Error_SYS.Fnd_Rowkey_Exist(C_Person_Infor_API.lu_name_, newrec_.rowkey);
         ELSIF (constraint_ = 'C_PERSON_INFOR_PK') THEN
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
   newrec_         IN OUT c_person_infor_tab%ROWTYPE,
   lock_mode_wait_ IN     BOOLEAN DEFAULT TRUE )
IS
   objid_      VARCHAR2(20);
   objversion_ VARCHAR2(100);
   attr_       VARCHAR2(32000);
   indrec_     Indicator_rec;
   oldrec_     c_person_infor_tab%ROWTYPE;
BEGIN
   IF (lock_mode_wait_) THEN
      oldrec_ := Lock_By_Keys___(newrec_.name);
   ELSE
      oldrec_ := Lock_By_Keys_Nowait___(newrec_.name);
   END IF;
   indrec_ := Get_Indicator_Rec___(oldrec_, newrec_);
   Check_Update___(oldrec_, newrec_, indrec_, attr_);
   Update___(objid_, oldrec_, newrec_, attr_, objversion_, TRUE);
END Modify___;


-- Check_Delete___
--   Perform validations on a new record before it is deleted.
PROCEDURE Check_Delete___ (
   remrec_ IN c_person_infor_tab%ROWTYPE )
IS
   key_ VARCHAR2(2000);
BEGIN
   key_ := remrec_.name||'^';
   Reference_SYS.Check_Restricted_Delete(lu_name_, key_);
END Check_Delete___;


-- Delete___
--   Delete a record from the database.
PROCEDURE Delete___ (
   objid_  IN VARCHAR2,
   remrec_ IN c_person_infor_tab%ROWTYPE )
IS
   key_ VARCHAR2(2000);
BEGIN
   key_ := remrec_.name||'^';
   Reference_SYS.Do_Cascade_Delete(lu_name_, key_);
   IF (objid_ IS NOT NULL) THEN
      DELETE
         FROM  c_person_infor_tab
         WHERE rowid = objid_;
   ELSE
      DELETE
         FROM  c_person_infor_tab
         WHERE name = remrec_.name;
   END IF;
END Delete___;


-- Delete___
--   Delete a record from the database.
@Deprecated
PROCEDURE Delete___ (
   remrec_ IN c_person_infor_tab%ROWTYPE )
IS
BEGIN
   Delete___(NULL, remrec_);
END Delete___;


-- Remove___
--    Removes an existing instance of the logical unit.
PROCEDURE Remove___ (
   remrec_         IN OUT c_person_infor_tab%ROWTYPE,
   lock_mode_wait_ IN     BOOLEAN DEFAULT TRUE )
IS
   oldrec_     c_person_infor_tab%ROWTYPE;
BEGIN
   IF (lock_mode_wait_) THEN
      oldrec_ := Lock_By_Keys___(remrec_.name);
   ELSE
      oldrec_ := Lock_By_Keys_Nowait___(remrec_.name);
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
   dummy_ c_person_infor_tab%ROWTYPE;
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
   newrec_   c_person_infor_tab%ROWTYPE;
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
   oldrec_   c_person_infor_tab%ROWTYPE;
   newrec_   c_person_infor_tab%ROWTYPE;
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
   remrec_ c_person_infor_tab%ROWTYPE;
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
   rowkey_ IN VARCHAR2 ) RETURN c_person_infor_tab%ROWTYPE
IS
   rec_ c_person_infor_tab%ROWTYPE;
BEGIN
   IF (rowkey_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT name
      INTO  rec_.name
      FROM  c_person_infor_tab
      WHERE rowkey = rowkey_;
   RETURN rec_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN rec_;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(rec_.name, 'Get_Key_By_Rowkey');
END Get_Key_By_Rowkey;


-- Exist
--   Checks if given pointer (e.g. primary key) to an instance of this
--   logical unit exists. If not an exception will be raised.
@UncheckedAccess
PROCEDURE Exist (
   name_ IN VARCHAR2 )
IS
BEGIN
   IF (NOT Check_Exist___(name_)) THEN
      Raise_Record_Not_Exist___(name_);
   END IF;
END Exist;


-- Exists
--   Same check as Exist, but returns a BOOLEAN value instead of exception.
@UncheckedAccess
FUNCTION Exists (
   name_ IN VARCHAR2 ) RETURN BOOLEAN
IS
BEGIN
   RETURN Check_Exist___(name_);
END Exists;

-- Rowkey_Exist
--   Checks whether the rowkey exists
--   If not an exception will be raised.
@UncheckedAccess
PROCEDURE Rowkey_Exist (
   rowkey_ IN VARCHAR2 )
IS
   name_ c_person_infor_tab.name%TYPE;
BEGIN
   IF (rowkey_ IS NULL) THEN
      RAISE no_data_found;
   END IF;
   SELECT name
   INTO  name_
   FROM  c_person_infor_tab
   WHERE rowkey = rowkey_;
EXCEPTION
   WHEN no_data_found THEN
      Raise_Record_Not_Exist___(name_);
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Rowkey_Exist___');
END Rowkey_Exist;


-- Get_Person_Id
--   Fetches the PersonId attribute for a record.
@UncheckedAccess
FUNCTION Get_Person_Id (
   name_ IN VARCHAR2 ) RETURN VARCHAR2
IS
   temp_ c_person_infor_tab.person_id%TYPE;
BEGIN
   IF (name_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT person_id
      INTO  temp_
      FROM  c_person_infor_tab
      WHERE name = name_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Get_Person_Id');
END Get_Person_Id;


-- Get_Alter_Name
--   Fetches the AlterName attribute for a record.
@UncheckedAccess
FUNCTION Get_Alter_Name (
   name_ IN VARCHAR2 ) RETURN VARCHAR2
IS
   temp_ c_person_infor_tab.alter_name%TYPE;
BEGIN
   IF (name_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT alter_name
      INTO  temp_
      FROM  c_person_infor_tab
      WHERE name = name_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Get_Alter_Name');
END Get_Alter_Name;


-- Get_Default_Language
--   Fetches the DefaultLanguage attribute for a record.
@UncheckedAccess
FUNCTION Get_Default_Language (
   name_ IN VARCHAR2 ) RETURN VARCHAR2
IS
   temp_ c_person_infor_tab.default_language%TYPE;
BEGIN
   IF (name_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT default_language
      INTO  temp_
      FROM  c_person_infor_tab
      WHERE name = name_;
   RETURN Default_Language_API.Decode(temp_);
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Get_Default_Language');
END Get_Default_Language;


-- Get_Default_Language_Db
--   Fetches the DB value of DefaultLanguage attribute for a record.
@UncheckedAccess
FUNCTION Get_Default_Language_Db (
   name_ IN VARCHAR2 ) RETURN c_person_infor_tab.default_language%TYPE
IS
   temp_ c_person_infor_tab.default_language%TYPE;
BEGIN
   IF (name_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT default_language
      INTO  temp_
      FROM  c_person_infor_tab
      WHERE name = name_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Get_Default_Language_Db');
END Get_Default_Language_Db;


-- Get_Country
--   Fetches the Country attribute for a record.
@UncheckedAccess
FUNCTION Get_Country (
   name_ IN VARCHAR2 ) RETURN VARCHAR2
IS
   temp_ c_person_infor_tab.country%TYPE;
BEGIN
   IF (name_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT country
      INTO  temp_
      FROM  c_person_infor_tab
      WHERE name = name_;
   RETURN Country_API.Decode(temp_);
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Get_Country');
END Get_Country;


-- Get_Country_Db
--   Fetches the DB value of Country attribute for a record.
@UncheckedAccess
FUNCTION Get_Country_Db (
   name_ IN VARCHAR2 ) RETURN c_person_infor_tab.country%TYPE
IS
   temp_ c_person_infor_tab.country%TYPE;
BEGIN
   IF (name_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT country
      INTO  temp_
      FROM  c_person_infor_tab
      WHERE name = name_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Get_Country_Db');
END Get_Country_Db;


-- Get_Creation_Date
--   Fetches the CreationDate attribute for a record.
@UncheckedAccess
FUNCTION Get_Creation_Date (
   name_ IN VARCHAR2 ) RETURN DATE
IS
   temp_ c_person_infor_tab.creation_date%TYPE;
BEGIN
   IF (name_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT creation_date
      INTO  temp_
      FROM  c_person_infor_tab
      WHERE name = name_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Get_Creation_Date');
END Get_Creation_Date;


-- Get_User_Id
--   Fetches the UserId attribute for a record.
@UncheckedAccess
FUNCTION Get_User_Id (
   name_ IN VARCHAR2 ) RETURN VARCHAR2
IS
   temp_ c_person_infor_tab.user_id%TYPE;
BEGIN
   IF (name_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT user_id
      INTO  temp_
      FROM  c_person_infor_tab
      WHERE name = name_;
   RETURN User_Id_API.Decode(temp_);
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Get_User_Id');
END Get_User_Id;


-- Get_User_Id_Db
--   Fetches the DB value of UserId attribute for a record.
@UncheckedAccess
FUNCTION Get_User_Id_Db (
   name_ IN VARCHAR2 ) RETURN c_person_infor_tab.user_id%TYPE
IS
   temp_ c_person_infor_tab.user_id%TYPE;
BEGIN
   IF (name_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT user_id
      INTO  temp_
      FROM  c_person_infor_tab
      WHERE name = name_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Get_User_Id_Db');
END Get_User_Id_Db;

-- Get_By_Rowkey
--   Fetches a record containing the public attributes by rowkey inparameter.
@UncheckedAccess
FUNCTION Get_By_Rowkey (
   rowkey_ IN VARCHAR2 ) RETURN Public_Rec
IS
   rowrec_ c_person_infor_tab%ROWTYPE;
BEGIN
   rowrec_ := Get_Key_By_Rowkey(rowkey_);
   RETURN Get(rowrec_.name);
END Get_By_Rowkey;

-- Get
--   Fetches a record containing the public attributes.
@UncheckedAccess
FUNCTION Get (
   name_ IN VARCHAR2 ) RETURN Public_Rec
IS
   temp_ Public_Rec;
BEGIN
   IF (name_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT name, rowid, rowversion, rowkey,
          person_id, 
          alter_name, 
          default_language, 
          country, 
          creation_date, 
          user_id
      INTO  temp_
      FROM  c_person_infor_tab
      WHERE name = name_;
   RETURN temp_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Get');
END Get;


-- Get_Objkey
--   Fetches the objkey attribute for a record.
@UncheckedAccess
FUNCTION Get_Objkey (
   name_ IN VARCHAR2 ) RETURN VARCHAR2
IS
   rowkey_ c_person_infor_tab.rowkey%TYPE;
BEGIN
   IF (name_ IS NULL) THEN
      RETURN NULL;
   END IF;
   SELECT rowkey
      INTO  rowkey_
      FROM  c_person_infor_tab
      WHERE name = name_;
   RETURN rowkey_;
EXCEPTION
   WHEN no_data_found THEN
      RETURN NULL;
   WHEN too_many_rows THEN
      Raise_Too_Many_Rows___(name_, 'Get_Objkey');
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