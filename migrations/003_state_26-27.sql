-- ═══════════════════════════════════════════════════════════════
-- Migration 003 — 2026-27 State Round (West CTA) + R1/R2 fixes
-- Source: WCTA CyberPatriot Scoreboard spreadsheet (Dec 14, 2026)
-- NON-DESTRUCTIVE to other seasons/schools. Paste into the D1 console once.
-- Safe to re-run (State rows are deleted and re-inserted).
-- Needs migration 002 (cum_natl_rank) to have run already.
-- State Round image mapping: Debian -> linux, Mint -> win_desktop, Win Server -> win_server
-- ═══════════════════════════════════════════════════════════════

-- R1 fix: SSS packet quiz was missing
UPDATE scores SET packet_quiz=4.33, packet_total=11.76, total=186.76 WHERE season='26-27' AND round='R1' AND number='19-2584';
-- R2 fixes: Cyber Tygers Win 11 / Server were swapped; SSS national rank
UPDATE scores SET win_desktop=86, win_server=87 WHERE season='26-27' AND round='R2' AND number='19-2428';
UPDATE scores SET natl_rank=1156, natl_pct=0.6444 WHERE season='26-27' AND round='R2' AND number='19-2584';

-- Official R1 + R2 combined national rank (from the Combined sheet)
UPDATE scores SET cum_natl_rank=27 WHERE season='26-27' AND round='R2' AND number='19-1523';
UPDATE scores SET cum_natl_rank=40 WHERE season='26-27' AND round='R2' AND number='19-1524';
UPDATE scores SET cum_natl_rank=52 WHERE season='26-27' AND round='R2' AND number='19-1521';
UPDATE scores SET cum_natl_rank=61 WHERE season='26-27' AND round='R2' AND number='19-1520';
UPDATE scores SET cum_natl_rank=65 WHERE season='26-27' AND round='R2' AND number='19-2580';
UPDATE scores SET cum_natl_rank=72 WHERE season='26-27' AND round='R2' AND number='19-2583';
UPDATE scores SET cum_natl_rank=98 WHERE season='26-27' AND round='R2' AND number='19-2429';
UPDATE scores SET cum_natl_rank=100 WHERE season='26-27' AND round='R2' AND number='19-2431';
UPDATE scores SET cum_natl_rank=269 WHERE season='26-27' AND round='R2' AND number='19-1522';
UPDATE scores SET cum_natl_rank=340 WHERE season='26-27' AND round='R2' AND number='19-2428';
UPDATE scores SET cum_natl_rank=556 WHERE season='26-27' AND round='R2' AND number='19-2430';
UPDATE scores SET cum_natl_rank=557 WHERE season='26-27' AND round='R2' AND number='19-2432';
UPDATE scores SET cum_natl_rank=952 WHERE season='26-27' AND round='R2' AND number='19-2582';
UPDATE scores SET cum_natl_rank=1042 WHERE season='26-27' AND round='R2' AND number='19-2584';
UPDATE scores SET cum_natl_rank=1232 WHERE season='26-27' AND round='R2' AND number='19-2581';

-- State Round
INSERT OR IGNORE INTO rounds_meta (season, round, teams_nationwide, date) VALUES ('26-27','State',NULL,'Dec 2026');
DELETE FROM scores WHERE season='26-27' AND round='State' AND number IN (SELECT number FROM teams WHERE season='26-27' AND site='west-cta');
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-1521','AFR',96.0,91.0,94.0,30.0,61.0,91.0,NULL,372.0,2.0,49.0,0.0888,'Platinum','Adv.',281.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-2580','CyberWarriorHackerDemonGods',96.0,94.0,82.0,27.0,63.0,90.0,NULL,362.0,3.0,88.0,0.1594,'Platinum','Adv.',272.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-1523','Mohammed and Friends',96.0,91.0,76.0,27.0,67.0,94.0,NULL,357.0,4.0,106.0,0.192,'Platinum','Adv.',263.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-2431','Overclocked',92.0,89.0,81.0,30.0,57.0,87.0,NULL,349.0,5.0,140.0,0.2536,'Platinum',NULL,262.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-2583','Spesh Ops',96.0,90.0,68.0,30.0,46.0,76.0,NULL,330.0,6.0,214.0,0.3877,'Platinum',NULL,254.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-1522','Five Guys',90.0,63.0,72.0,27.0,50.0,77.0,NULL,302.0,7.0,305.0,0.5525,'Platinum',NULL,225.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-2429','GGFreakinEZ',88.0,87.0,56.0,0.0,69.0,69.0,NULL,300.0,8.0,313.0,0.567,'Platinum',NULL,231.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-1524','Bird Brains',67.0,69.0,44.0,30.0,65.0,95.0,NULL,275.0,9.0,401.0,0.7264,'Platinum',NULL,180.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-2428','Cyber Tygers',78.0,34.0,62.0,30.0,60.0,90.0,NULL,264.0,11.0,424.0,0.7681,'Platinum',NULL,174.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-1520','Keyboard Krumbs',92.0,49.0,77.0,30.0,0.0,30.0,NULL,248.0,12.0,458.0,0.8297,'Platinum',NULL,218.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-2430','CyberPsychosis',68.0,54.0,53.0,30.0,0.0,30.0,NULL,205.0,4.0,268.0,0.378,'Gold',NULL,175.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-2432','The Nissan Skylines',67.0,47.0,43.0,30.0,0.0,30.0,NULL,187.0,8.0,394.0,0.6491,'Gold',NULL,157.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-2581','Las Gallinas Locas',39.0,36.0,20.0,27.0,59.0,86.0,NULL,181.0,9.0,561.0,0.7913,'Gold',NULL,95.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-2582','Thy Nul Goats',70.0,56.0,22.0,0.0,0.0,0.0,NULL,148.0,12.0,422.0,0.881,'Gold',NULL,148.0);
INSERT INTO scores (season,round,number,name,linux,win_desktop,win_server,packet_quiz,packet_image,packet_total,adjust,total,nv_rank,natl_rank,natl_pct,tier,adv,img_score) VALUES ('26-27','State','19-2584','SSS',75.0,44.0,4.0,12.0,6.0,18.0,NULL,141.0,13.0,537.0,0.7574,'Gold',NULL,123.0);
