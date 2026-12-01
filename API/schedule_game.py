import pymssql

from get_db_connection import get_db_connection

def schedule_game(home_team_id: int, away_team_id: int, game_date: str,
                  game_time: str, stadium_id: int):
    connection = get_db_connection()
    cursor = connection.cursor(as_dict=True)

    cursor.execute("execute procScheduleGame @homeTeamID = %s, @awayTeamID = %s, @gameDate = %s, @gameTime = %s, @stadiumID = %s, @gameID = @gameID output, @message = @message output; select @gameID as gameID, @message as message;",
                   (home_team_id, away_team_id, game_date, game_time,
                    stadium_id, game_id, message))

    result = cursor.fetchone()  # Fetch the first row of the result set
    connection.commit()  # Commit the transaction
    cursor.close()
    connection.close()
    return{"gameID": result["gameID"], "message": result["message"]}