CREATE TABLE [dbo].[CustomerDemographics] (
    [CustomerTypeID] NCHAR (10)      NOT NULL,
    [CustomerDesc]   NVARCHAR (1000) NULL,
    CONSTRAINT [PK_CustomerDemographics] PRIMARY KEY NONCLUSTERED ([CustomerTypeID] ASC)
);


GO

