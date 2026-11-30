| model | condition | n | accuracy (95% CI) | mean score | abstain | invalid IDs | ungrounded IDs | ECE | API-equiv $/q (not billed) | median s | tool calls |
|---|---|---|---|---|---|---|---|---|---|---|---|
| gpt-oss-20b-mxfp4 | biomcp | 254 | 0.921 (0.881–0.949) | 0.918 | 0.075 | None | 0.0 | 0.0766 | 0.0000 | 120.84 | 1.67 |
| gpt-oss-20b-mxfp4 | biomcp_go | 254 | 0.551 (0.490–0.611) | 0.554 | 0.087 | None | 0.0286 | 0.1617 | 0.0000 | 379.58 | 7.96 |
| gpt-oss-20b-mxfp4 | no_tools | 254 | 0.370 (0.313–0.431) | 0.359 | 0.445 | None | None | 0.1888 | 0.0000 | 63.63 | 0.0 |
| gpt-oss-20b-mxfp4 | web_search | 254 | 0.472 (0.412–0.534) | 0.458 | 0.098 | None | None | 0.1508 | 0.0000 | 786.77 | 11.35 |

| comparison | n | biomcp-only correct | other-only correct | McNemar p | Δacc (95% CI) |
|---|---|---|---|---|---|
| gpt-oss-20b-mxfp4|biomcp_vs_biomcp_go | 254 | 102 | 8 | 0.0 | +0.370 (+0.303, +0.437) |
| gpt-oss-20b-mxfp4|biomcp_vs_web_search | 254 | 119 | 5 | 0.0 | +0.449 (+0.382, +0.512) |
| gpt-oss-20b-mxfp4|biomcp_vs_no_tools | 254 | 142 | 2 | 0.0 | +0.551 (+0.488, +0.614) |

| template | gpt-oss-20b-mxfp4|biomcp | gpt-oss-20b-mxfp4|biomcp_go | gpt-oss-20b-mxfp4|no_tools | gpt-oss-20b-mxfp4|web_search |
|---|---|---|---|---|
| disease_late_stage_drugs | 0.95 | 0.24 | 0.36 | 0.28 |
| disease_rarity | 1.00 | 0.10 | 0.40 | 0.50 |
| disease_top_targets | 1.00 | 0.26 | 0.07 | 0.00 |
| drug_first_approval | 1.00 | 0.35 | 0.35 | 0.80 |
| drug_generic_us | 0.95 | 0.80 | 0.80 | 0.60 |
| drug_targets | 1.00 | 0.93 | 0.90 | 0.73 |
| multihop_generic_late_stage | 0.95 | 0.51 | 0.40 | 0.33 |
| not_found | 0.95 | 0.60 | 1.00 | 0.70 |
| trial_count | 0.30 | 0.40 | 0.05 | 0.10 |
| trial_enrollment | 0.95 | 0.85 | 0.00 | 0.45 |
| trial_has_sap | 1.00 | 0.20 | 0.30 | 0.60 |
| trial_n_sites | 1.00 | 1.00 | 0.00 | 0.10 |
| trial_why_stopped | 0.90 | 0.95 | 0.05 | 0.73 |
