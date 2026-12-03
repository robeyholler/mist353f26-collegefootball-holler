/*go

create or alter procedure procGetAllTeamsInAConference
(
    @ConferenceName nvarchar(50)
)
as
begin
    select ConferenceName, UniversityName, TeamName
    from Conference C inner join Team T 
        on T.ConferenceID = C.ConferenceID
    where C.ConferenceName = @ConferenceName;
end;
*/
--execute procGetAllTeamsInAConference @ConferenceName = 'Big 12';
go

--optionality for user input
create or alter procedure procGetAllTeamsInAConference
(
    @ConferenceName nvarchar(50) = null
)
as
begin
    select ConferenceName, UniversityName, TeamName
    from Conference C inner join Team T 
        on T.ConferenceID = C.ConferenceID
    --where @ConferenceName is null or C.ConferenceName = @ConferenceName;
    where C.ConferenceName = IsNull(@ConferenceName, C.ConferenceName);
end;

/*
execute procGetAllTeamsInAConference @ConferenceName = 'Big 12';
execute procGetAllTeamsInAConference;
*/
GO

create or alter procedure procScheduleGames
(
    @homeTeamID int,
    @awayTeamID int,
    @gameDate date,
    @gameTime time,
    @stadiumID int, 
    @gameID int output,
    @message varchar(1000) output
)
as
begin
    begin try
     insert into Game (homeTeamID, awayTeamID, gameDate, gameTime, stadiumID)
     values (@homeTeamID, @awayTeamID, @gameDate, @gameTime, @stadiumID);

     set @gameID = scope_identity();
    end try

    begin catch
        if error_message() like '%UQ[_]Game%'
        begin
            set @message = 'Game already scheduled for this time.';
            set @gameID = -1;
        end
    end catch

end;
/*
declare @gameID int, @message nvarchar(1000);
execute procScheduleGames @homeTeamID = 1, @awayTeamID = 2, @gameDate = '2026-12-14', @gameStartTime = '19:00:00', @stadiumID = 1, @gameID = @gameID output, @message = @message output;
print @gameID;
print @message;
*/

select * from Team;
select * from Game;

go

--UpdateGameScores
create or alter procedure procUpdateGameScores
(
    @gameID int, @homeTeamScore int, @awayTeamScore int

)
as
begin
    UPDATE Game
    SET homeScore = @homeTeamScore, awayScore = @awayTeamScore
    WHERE gameID = @gameID;
end;

go

--Delete
create or alter procedure procRemoveFavoriteTeam
(
    @appuser int, @teamID int
)
as
begin
delete from AppUserTeam where appuserID = @appuser and teamID = @teamID;
end;

go
