CREATE TABLE [dbo].[AccVchDtl] (
    [idVchDtl]          BIGINT         IDENTITY (1, 1) NOT NULL,
    [Dsc]               NVARCHAR (200) NULL,
    [idVchHdr]          BIGINT         NULL,
    [idSubAccountsDate] BIGINT         NULL,
    PRIMARY KEY CLUSTERED ([idVchDtl] ASC),
    CONSTRAINT [FK_AccVchDtl_AccVchHdr] FOREIGN KEY ([idVchHdr]) REFERENCES [dbo].[AccVchHdr] ([idVchHdr]) ON DELETE CASCADE,
    CONSTRAINT [FK_AccVchDtl_SubAccounts] FOREIGN KEY ([idSubAccountsDate]) REFERENCES [dbo].[SubAccountsData] ([idSubAccountsDate]) ON DELETE CASCADE
);


GO

CREATE TRIGGER TR_DeleteUnusedSubAccounts
ON AccVchDtl
AFTER DELETE
AS
BEGIN
    DELETE s
    FROM [dbo].[SubAccountsData] s
    INNER JOIN deleted d ON s.idSubAccountsDate = d.idSubAccountsDate
END

GO

