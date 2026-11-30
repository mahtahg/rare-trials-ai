| model | condition | n | accuracy (95% CI) | mean score | abstain | invalid IDs | ungrounded IDs | ECE | API-equiv $/q (not billed) | median s | tool calls |
|---|---|---|---|---|---|---|---|---|---|---|---|
| gemma-4-e4b-it-qat-q4_0 | biomcp | 254 | 0.795 (0.741–0.840) | 0.795 | 0.173 | None | 0.0 | 0.0991 | 0.0000 | 114.12 | 1.6 |
| gemma-4-e4b-it-qat-q4_0 | biomcp_go | 254 | 0.287 (0.235–0.346) | 0.288 | 0.634 | None | 0.0 | 0.162 | 0.0000 | 177.17 | 2.46 |
| gemma-4-e4b-it-qat-q4_0 | no_tools | 254 | 0.213 (0.167–0.267) | 0.202 | 0.669 | None | None | 0.189 | 0.0000 | 63.16 | 0.0 |
| gemma-4-e4b-it-qat-q4_0 | web_search | 254 | 0.303 (0.250–0.362) | 0.293 | 0.575 | None | None | 0.1306 | 0.0000 | 208.0 | 3.15 |

| comparison | n | biomcp-only correct | other-only correct | McNemar p | Δacc (95% CI) |
|---|---|---|---|---|---|
| gemma-4-e4b-it-qat-q4_0|biomcp_vs_web_search | 254 | 142 | 17 | 0.0 | +0.492 (+0.413, +0.563) |
| gemma-4-e4b-it-qat-q4_0|biomcp_vs_biomcp_go | 254 | 138 | 9 | 0.0 | +0.508 (+0.437, +0.575) |
| gemma-4-e4b-it-qat-q4_0|biomcp_vs_no_tools | 254 | 156 | 8 | 0.0 | +0.583 (+0.516, +0.650) |

| template | gemma-4-e4b-it-qat-q4_0|biomcp | gemma-4-e4b-it-qat-q4_0|biomcp_go | gemma-4-e4b-it-qat-q4_0|no_tools | gemma-4-e4b-it-qat-q4_0|web_search |
|---|---|---|---|---|
| disease_late_stage_drugs | 1.00 | 0.00 | 0.01 | 0.08 |
| disease_rarity | 1.00 | 0.00 | 0.25 | 0.10 |
| disease_top_targets | 0.70 | 0.05 | 0.00 | 0.00 |
| drug_first_approval | 0.60 | 0.15 | 0.15 | 0.55 |
| drug_generic_us | 0.90 | 0.00 | 0.65 | 0.70 |
| drug_targets | 0.55 | 0.46 | 0.55 | 0.68 |
| multihop_generic_late_stage | 1.00 | 0.00 | 0.28 | 0.28 |
| not_found | 0.90 | 0.90 | 0.75 | 0.80 |
| trial_count | 0.75 | 0.00 | 0.00 | 0.10 |
| trial_enrollment | 0.10 | 0.05 | 0.00 | 0.05 |
| trial_has_sap | 1.00 | 0.30 | 0.00 | 0.10 |
| trial_n_sites | 1.00 | 0.90 | 0.00 | 0.30 |
| trial_why_stopped | 0.90 | 0.85 | 0.00 | 0.06 |
