------------------------------------------------------------
-- Deeds (Digital Electronics Education and Design Suite)
-- VHDL Code generated on (6/1/2026, 11:19:43 PM)
--      by Deeds (Digital Circuit Simulator)(Deeds-DcS)
--      Ver. 3.02.349 (Oct 1, 2025)
-- Copyright (c) 2002-2025 University of Genoa, Italy
--      Web Site:  https://www.digitalelectronicsdeeds.com
------------------------------------------------------------

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.numeric_std.all;


ENTITY Lab_3 IS
  PORT( 
    --------------------------------------> Inputs:
    iPRE:         IN  std_logic;
    iSwitch_7:    IN  std_logic;
    iCLR:         IN  std_logic;
    iPulser_A:    IN  std_logic;
    --------------------------------------> Outputs:
    oQ1:          OUT std_logic;
    oQ0:          OUT std_logic 
    ------------------------------------------------------
    );
END Lab_3;


ARCHITECTURE structural OF Lab_3 IS 

  ----------------------------------------> Components:
  COMPONENT NOT_gate IS
    PORT( I: IN std_logic;
          O: OUT std_logic );
  END COMPONENT;
  --
  COMPONENT AND2_gate IS
    PORT( I0,I1: IN std_logic;
          O: OUT std_logic );
  END COMPONENT;
  --
  COMPONENT OR2_gate IS
    PORT( I0,I1: IN std_logic;
          O: OUT std_logic );
  END COMPONENT;
  --
  COMPONENT JKnetFF IS
    PORT( J, K, Ck: IN std_logic;
          nCL, nPR: IN std_logic;
          Q, nQ   : OUT std_logic );
  END COMPONENT;

  ----------------------------------------> Signals:
  SIGNAL S001: std_logic;
  SIGNAL S002: std_logic;
  SIGNAL S003: std_logic;
  SIGNAL S004: std_logic;
  SIGNAL S005: std_logic;
  SIGNAL S006: std_logic;
  SIGNAL S007: std_logic;
  SIGNAL S008: std_logic;
  SIGNAL S009: std_logic;
  SIGNAL S010: std_logic;
  SIGNAL S011: std_logic;
  SIGNAL S012: std_logic;
  SIGNAL S013: std_logic;


BEGIN -- structural

  ----------------------------------------> Input:
  S001 <= iPRE;
  S004 <= iSwitch_7;
  S002 <= iCLR;
  S006 <= iPulser_A;

  ----------------------------------------> Output:
  oQ1 <= S013;
  oQ0 <= S010;

  ----------------------------------------> Component Mapping:
  C012: NOT_gate PORT MAP ( S004, S003 );
  C016: JKnetFF PORT MAP ( S005, S007, S006, S002, S001, S013, 
                           S012 );
  C017: JKnetFF PORT MAP ( S008, S009, S006, S002, S001, S010, 
                           S011 );
  C021: OR2_gate PORT MAP ( S003, S013, S008 );
  C022: OR2_gate PORT MAP ( S012, S004, S009 );
  C023: AND2_gate PORT MAP ( S003, S010, S005 );
  C025: AND2_gate PORT MAP ( S004, S011, S007 );
END structural;
