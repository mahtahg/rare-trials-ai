| model | condition | n | accuracy (95% CI) | mean score | abstain | invalid IDs | ungrounded IDs | ECE | API-equiv $/q (not billed) | median s | tool calls |
|---|---|---|---|---|---|---|---|---|---|---|---|
| gemma-4-e4b-it-qat-q4_0 | biomcp | 60 | 0.617 (0.490–0.729) | 0.617 | 0.183 | None | 0.0652 | 0.193 | 0.0000 | 273.46 | 2.48 |
| gemma-4-e4b-it-qat-q4_0 | biomcp_go | 60 | 0.183 (0.106–0.299) | 0.183 | 0.683 | None | 0.0 | 0.0987 | 0.0000 | 193.26 | 2.65 |
| gemma-4-e4b-it-qat-q4_0 | no_tools | 60 | 0.167 (0.093–0.280) | 0.167 | 0.750 | None | None | 0.0707 | 0.0000 | 93.65 | 0.0 |
| gemma-4-e4b-it-qat-q4_0 | web_search | 60 | 0.233 (0.144–0.354) | 0.241 | 0.533 | None | None | 0.2316 | 0.0000 | 204.79 | 2.63 |

| comparison | n | biomcp-only correct | other-only correct | McNemar p | Δacc (95% CI) |
|---|---|---|---|---|---|
| gemma-4-e4b-it-qat-q4_0|biomcp_vs_no_tools | 60 | 29 | 2 | 0.0 | +0.450 (+0.300, +0.583) |
| gemma-4-e4b-it-qat-q4_0|biomcp_vs_web_search | 60 | 25 | 2 | 6e-06 | +0.383 (+0.250, +0.517) |
| gemma-4-e4b-it-qat-q4_0|biomcp_vs_biomcp_go | 60 | 26 | 0 | 0.0 | +0.433 (+0.300, +0.550) |

| template | gemma-4-e4b-it-qat-q4_0|biomcp | gemma-4-e4b-it-qat-q4_0|biomcp_go | gemma-4-e4b-it-qat-q4_0|no_tools | gemma-4-e4b-it-qat-q4_0|web_search |
|---|---|---|---|---|
| h_eligibility_check | 1.00 | 0.92 | 0.17 | 0.75 |
| h_late_generic_boxed | 0.92 | 0.00 | 0.25 | 0.00 |
| h_recruitment_footprint | 0.50 | 0.00 | 0.00 | 0.17 |
| h_source_conflict | 0.67 | 0.00 | 0.42 | 0.25 |
| h_untested_target_drugs | 0.00 | 0.00 | 0.00 | 0.04 |
