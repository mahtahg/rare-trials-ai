| model | condition | n | accuracy (95% CI) | mean score | abstain | invalid IDs | ungrounded IDs | ECE | API-equiv $/q (not billed) | median s | tool calls |
|---|---|---|---|---|---|---|---|---|---|---|---|
| gpt-oss-20b-mxfp4 | biomcp | 60 | 0.633 (0.507–0.744) | 0.625 | 0.017 | None | 0.0135 | 0.136 | 0.0000 | 453.97 | 4.2 |
| gpt-oss-20b-mxfp4 | biomcp_go | 60 | 0.467 (0.346–0.591) | 0.453 | 0.017 | None | 0.0833 | 0.1197 | 0.0000 | 637.51 | 9.1 |
| gpt-oss-20b-mxfp4 | no_tools | 60 | 0.350 (0.242–0.476) | 0.353 | 0.250 | None | None | 0.2581 | 0.0000 | 91.22 | 0.0 |
| gpt-oss-20b-mxfp4 | web_search | 60 | 0.367 (0.256–0.493) | 0.353 | 0.017 | None | None | 0.2227 | 0.0000 | 930.86 | 10.2 |

| comparison | n | biomcp-only correct | other-only correct | McNemar p | Δacc (95% CI) |
|---|---|---|---|---|---|
| gpt-oss-20b-mxfp4|biomcp_vs_no_tools | 60 | 21 | 4 | 0.000911 | +0.283 (+0.133, +0.433) |
| gpt-oss-20b-mxfp4|biomcp_vs_web_search | 60 | 19 | 3 | 0.000855 | +0.267 (+0.133, +0.400) |
| gpt-oss-20b-mxfp4|biomcp_vs_biomcp_go | 60 | 14 | 4 | 0.030884 | +0.167 (+0.033, +0.300) |

| template | gpt-oss-20b-mxfp4|biomcp | gpt-oss-20b-mxfp4|biomcp_go | gpt-oss-20b-mxfp4|no_tools | gpt-oss-20b-mxfp4|web_search |
|---|---|---|---|---|
| h_eligibility_check | 1.00 | 1.00 | 0.42 | 0.83 |
| h_late_generic_boxed | 0.92 | 0.25 | 0.25 | 0.33 |
| h_recruitment_footprint | 0.25 | 0.17 | 0.00 | 0.00 |
| h_source_conflict | 0.67 | 0.67 | 1.00 | 0.42 |
| h_untested_target_drugs | 0.29 | 0.18 | 0.10 | 0.18 |
