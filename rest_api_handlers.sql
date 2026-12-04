/* post api */
BEGIN
    owa_util.mime_header('application/json', FALSE);
    owa_util.http_header_close;

    APEX_JSON.open_object;
    APEX_JSON.write('message', 'Hello ' || :name);
    APEX_JSON.close_object;
END;

/* Get */
DECLARE
    l_cursor SYS_REFCURSOR;
BEGIN
    owa_util.mime_header('application/json', FALSE);
    owa_util.http_header_close;

    OPEN l_cursor FOR
        SELECT
            member_id AS "id",
            member_name AS "name",
            gender AS "gender"
        FROM member
        ORDER BY member_id;

    APEX_JSON.open_object;
    APEX_JSON.write('member', l_cursor);
    APEX_JSON.close_object;

END;

/* Put */
BEGIN
    UPDATE member
    SET nic = :nic,
       email = :email 
    WHERE member_id = :member_id;

    COMMIT;

    owa_util.mime_header('application/json', FALSE);
    owa_util.http_header_close;

    APEX_JSON.open_object;
    APEX_JSON.write('message', 'Student updated successfully');
    APEX_JSON.close_object;
END;

/* Delete */
BEGIN
    DELETE FROM MEMBER
    WHERE member_id = :member_id;

    COMMIT;

    owa_util.mime_header('application/json', FALSE);
    owa_util.http_header_close;

    APEX_JSON.open_object;
    APEX_JSON.write('message', 'Student deleted successfully');
    APEX_JSON.close_object;
END;