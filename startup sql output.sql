CREATE DATABASE indian_startup_db;
USE indian_startup_db;
CREATE TABLE StartupMaster (
    Startup_Name VARCHAR(255) PRIMARY KEY,
    Founding_Year INTEGER,
    Sector VARCHAR(100),
    City VARCHAR(100),
    State VARCHAR(100),
    Founders_Count INTEGER,
    Status VARCHAR(50)
);

CREATE TABLE FundingRounds (
    Startup_Name VARCHAR(255),
    Funding_Date DATE,
    Funding_Round VARCHAR(100),
    Amount_Raised_USD DECIMAL(18, 2),
    Investor_Names TEXT,
    Lead_Investor VARCHAR(255),
    Investment_Type VARCHAR(50),
    FOREIGN KEY (Startup_Name) REFERENCES StartupMaster(Startup_Name)
);

CREATE TABLE StartupExits (
    Startup_Name VARCHAR(255) PRIMARY KEY,
    Founded_Year INTEGER,
    Closed_Year INTEGER,
    Reason_for_Closure_or_Exit TEXT,
    Exit_Type VARCHAR(100),
    Funding_Received_Before_Closure_USD_Mn DECIMAL(10, 2),
    Last_Known_Valuation_USD_Mn DECIMAL(10, 2),
    FOREIGN KEY (Startup_Name) REFERENCES StartupMaster(Startup_Name)
);

CREATE TABLE SectorGrowth (
    Sector_Name VARCHAR(255),
    Year INTEGER,
    Total_Startups_Founded INTEGER,
    Total_Funding_Received_USD_Mn DECIMAL(10, 2),
    Growth_Percentage_YoY DECIMAL(5, 2),
    Market_Share_Percent DECIMAL(5, 2),
    PRIMARY KEY (Sector_Name, Year)
);



SELECT * FROM StartupMaster;
INSERT INTO StartupMaster (Startup_Name, Founding_Year, Sector, City, State, Founders_Count, Status)
VALUES
('ZippyTech', 2017, 'FinTech', 'Bengaluru', 'Karnataka', 3, 'Active'),
('EduNext', 2019, 'EdTech', 'Hyderabad', 'Telangana', 2, 'Active'),
('HealthNova', 2018, 'HealthTech', 'Mumbai', 'Maharashtra', 4, 'Active'),
('AgriGrow', 2016, 'AgriTech', 'Pune', 'Maharashtra', 2, 'Closed'),
('EcoPower', 2020, 'CleanEnergy', 'Chennai', 'Tamil Nadu', 3, 'Active');
SELECT * FROM Startupmaster;
INSERT INTO FundingRounds (Startup_Name, Funding_Date, Funding_Round, Amount_Raised_USD, Investor_Names, Lead_Investor, Investment_Type)
VALUES
('ZippyTech', '2021-05-12', 'Series A', 2500000.00, 'Accel Partners, Sequoia Capital', 'Accel Partners', 'Equity'),
('EduNext', '2022-03-08', 'Seed', 500000.00, 'Blume Ventures', 'Blume Ventures', 'Equity'),
('HealthNova', '2021-11-15', 'Series B', 4000000.00, 'Matrix Partners, Tiger Global', 'Tiger Global', 'Equity'),
('AgriGrow', '2019-09-20', 'Pre-Series A', 700000.00, 'Omnivore Partners', 'Omnivore Partners', 'Debt'),
('EcoPower', '2023-02-10', 'Series A', 1800000.00, 'Athera Capital', 'Athera Capital', 'Equity');
SELECT * FROM FundingRounds;
INSERT INTO StartupExits (Startup_Name, Founded_Year, Closed_Year, Reason_for_Closure_or_Exit, Exit_Type, Funding_Received_Before_Closure_USD_Mn, Last_Known_Valuation_USD_Mn)
VALUES
('AgriGrow', 2016, 2021, 'Market downturn and funding shortage', 'Closure', 0.70, 1.20),
('ZippyTech', 2017, NULL, 'Merged with FinServe', 'Acquisition', 2.50, 6.80),
('EduNext', 2019, NULL, 'Ongoing operations', 'Active', 0.50, 2.30),
('HealthNova', 2018, NULL, 'Public offering on NSE', 'IPO', 4.00, 12.00),
('EcoPower', 2020, NULL, 'Still expanding operations', 'Active', 1.80, 5.10);
SELECT * FROM StartupExits;
INSERT INTO SectorGrowth (Sector_Name, Year, Total_Startups_Founded, Total_Funding_Received_USD_Mn, Growth_Percentage_YoY, Market_Share_Percent)
VALUES
('FinTech', 2021, 350, 580.00, 22.50, 30.00),
('EdTech', 2021, 250, 310.00, 18.75, 20.00),
('HealthTech', 2021, 200, 450.00, 25.40, 25.00),
('AgriTech', 2021, 150, 210.00, 10.25, 15.00),
('CleanEnergy', 2021, 120, 180.00, 14.70, 10.00);
SELECT * FROM SectorGrowth;
