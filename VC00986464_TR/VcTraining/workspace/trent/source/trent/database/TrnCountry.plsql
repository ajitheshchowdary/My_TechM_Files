-----------------------------------------------------------------------------
--
--  Logical unit: TrnCountry
--  Component:    TRENT
--
--  IFS Developer Studio Template Version 3.0
--
--  Date    Sign    History
--  ------  ------  ---------------------------------------------------------
-----------------------------------------------------------------------------

layer Core;

-------------------- PUBLIC DECLARATIONS ------------------------------------


-------------------- PRIVATE DECLARATIONS -----------------------------------


-------------------- LU SPECIFIC IMPLEMENTATION METHODS ---------------------


-------------------- LU SPECIFIC PRIVATE METHODS ----------------------------


-------------------- LU SPECIFIC PROTECTED METHODS --------------------------


-------------------- LU SPECIFIC PUBLIC METHODS -----------------------------

PROCEDURE Validate_Country(Country_Id_ VARCHAR2)
IS 
BEGIN
   IF Country_Id_='IN' THEN
      error_sys.record_general(lu_name_,'Asian Country');
   ELSIF Country_Id_ ='SE' THEN
      error_sys.record_general(lu_name_,'European Country');
   ELSE 
      error_sys.record_general(lu_name_,'Not a Valid Country');
   END IF;
END;