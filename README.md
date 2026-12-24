# The Birch and Swinnerton-Dyer rank conjecture over ℚ: an exposition

An exposition of OpenAI's December 2026 manuscript claiming the rank part of the Birch and Swinnerton-Dyer conjecture for every elliptic curve over ℚ, of its Lean formalization, and of our Lean proof of MathDB's frozen statement: the problem and its history, the MathDB, manuscript and Lean statements compared, the main line of the proof in both parts of the manuscript, and a map from the manuscript to the Lean declarations.

[Read the article (PDF)](https://github.com/cadamcat/birch-swinnerton-dyer-exposition/releases/latest/download/birch-swinnerton-dyer-exposition-article.pdf) · [MathDB problem #315850](https://mathdb.com/p/315850) · [Our Lean proof](https://github.com/cadamcat/birch-swinnerton-dyer-lean4)

- Author: Yao Xu.
- Version: v1.0.0.
- Date: 24 December 2026.

## Status of each part

- **Paper claim:** *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ* (OpenAI, 19 December 2026) proves that the rank of E(ℚ) equals the order of vanishing of L(E, s) at s = 1 for every elliptic curve E over ℚ. The refined leading-term formula is not claimed. The manuscript has not been refereed.
- **Lean, built by us:** in [cadamcat/birch-swinnerton-dyer-lean4](https://github.com/cadamcat/birch-swinnerton-dyer-lean4) (v1.0.0) we built MathDB's frozen statement for this problem from OpenAI's theorem `WeierstrassCurve.Affine.Rat.weakBSD` (openai/math at commit `25d68c07`, Lean v4.34.1) through a short bridge; `#print axioms` for the final theorem and for `weakBSD` gives only `propext`, `Classical.choice` and `Quot.sound`, and MathDB's statement with `sorry` reports `sorryAx`. MathDB does not run automatic verification for this problem.
- **Not established here:** independent refereeing of the manuscript.

Every paragraph of the article carries one of five labels: **Classical** (established literature, cited), **Paper claim** (asserted in the manuscript, with section and page), **Proved in Lean (built and axiom-checked)** (only the theorems we built and checked), **Stated in the Lean source** (read from the pinned source), and **Interpretation** (our explanation or comparison).

This exposition has not been peer reviewed. Our contribution is the explanation, the comparison of the MathDB, manuscript and Lean statements, the map from the manuscript to the Lean declarations, and the Lean bridge it describes. The mathematics and the main formal proof are OpenAI's. Developed with AI assistance.

## Sources

- The manuscript and the Lean development are in [openai/math](https://github.com/openai/math) at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`.
- Our bridge: [cadamcat/birch-swinnerton-dyer-lean4](https://github.com/cadamcat/birch-swinnerton-dyer-lean4) v1.0.0; MathDB's frozen statement from [mathdb-lean/problems](https://github.com/mathdb-lean/problems) at `a112aa3920fb2ca51721c59b0fb85732c340fe72`, `problems/315850`.
- The Lean excerpts quoted in the article are in `article/generated/`, extracted verbatim; `article/generated/manifest.json` gives the source of each.

## Build

```bash
cd article
latexmk -xelatex main.tex
```

## Licences

- Article text and figures: [CC BY 4.0](LICENSE-CC-BY-4.0.txt).
- Third-party material keeps its rights; see [THIRD_PARTY.md](THIRD_PARTY.md).
