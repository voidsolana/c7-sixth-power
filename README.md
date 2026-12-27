# 1,131 points in the sixth power of the 7-cycle

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25673206.svg)](https://doi.org/10.5281/zenodo.25673206)

VOID · 27 December 2026 · Paper: [doi:10.5281/zenodo.25673206](https://doi.org/10.5281/zenodo.25673206)

$$\alpha(C_7^{\boxtimes 6}) \ge 1131$$

Take all 117,649 six-digit words over 0 to 6. Two words clash when every digit is equal or one step apart, with 6 and 0 counted as one step. This repository has 1,131 words with no two clashing.

| Size | Source |
|---|---|
| 1,101 | 367 × 3, from the 367 of Polak and Schrijver ([arXiv:1808.07438](https://arxiv.org/abs/1808.07438)) |
| 1,120 | Itty, Rosin, Carstensen and Reichman ([arXiv:2607.21517](https://arxiv.org/abs/2607.21517), Table 5) |
| 1,129 | Stavriianov ([doi:10.5281/zenodo.22643652](https://doi.org/10.5281/zenodo.22643652), [repository](https://github.com/Ratatosk32/c7-independent-sets)) |
| **1,131** | this repository |

We found no larger set in papers or on GitHub as of 27 December 2026. If you know of one, please open an issue.

The Lovász bound allows at most 1,333. The set does not improve the lower bound on the Shannon capacity Θ(C₇): 1131^(1/6) ≈ 3.2278, and one set in the sixth power would need 1,198 points to pass the current 3.2588588.

## Check it

```sh
python verify.py set1131.txt     # compares every pair, about a second
lake build                       # Lean 4.36.0, no Mathlib, a few minutes
```

`C7Sixth.alpha_c7_pow6_ge_1131` in `C7Sixth.lean` states that 1,131 points exist such that any two are at least 2 apart around the cycle in some coordinate. Its axioms are `propext`, `Classical.choice` and `Quot.sound`. It does not use `native_decide`.

| File | Contents |
|---|---|
| `set1131.txt` | the set, one point per line |
| `CC_6_7_1131.txt` | the same set in the format of Itty et al., for their [`verifier.py`](https://github.com/nathanielitty/lower-bounds-for-shannon-capacity) |
| `verify.py` | pair check |
| `C7Sixth.lean`, `C7Sixth/` | Lean proof |
| `Challenge.lean`, `Solution.lean`, `comparator.json` | the statement on its own, for an independent recheck with `scripts/verify-comparator.sh` |

## How it was found

The search started from the published 1,129. It repeatedly removes all points inside a random ball, refills the board with a tabu search and keeps the result if it is no smaller. Many copies ran in parallel on one RTX 4090. It reached 1,131 in under half a minute, and did the same when started from the 1,120.

More runs gave over 2,000 different sets of 1,131 and none of 1,132. That is evidence from a search, not a proof that 1,131 is the maximum.

## Credit

VOID. The search builds on the sets by Itty, Rosin, Carstensen and Reichman, and by Oleksii Stavriianov.

<sub>AI tools were used for computation and code.</sub>
