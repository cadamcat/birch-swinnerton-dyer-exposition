# The Birch and Swinnerton-Dyer rank conjecture over ℚ: an exposition

An exposition of OpenAI's December 2026 manuscript claiming the rank part of the Birch and Swinnerton-Dyer conjecture for every elliptic curve over ℚ, of its Lean formalization, and of our Lean proof of MathDB's frozen statement: the problem and its history, the MathDB, manuscript and Lean statements compared, the main line of the proof in both parts of the manuscript, and a map from the manuscript to the Lean declarations.

[Read the article (PDF)](https://github.com/cadamcat/birch-swinnerton-dyer-exposition/releases/latest/download/birch-swinnerton-dyer-exposition-article.pdf) · [MathDB problem #315850](https://mathdb.com/p/315850) · [Our Lean proof](https://github.com/cadamcat/birch-swinnerton-dyer-lean4)

- Author: Yao Xu.
- Version: v1.2.0.
- Date: 25 December 2026.

## Status

OpenAI's manuscript, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ* (19 December 2026), claims that for every elliptic curve E over ℚ the rank of E(ℚ) equals the order of vanishing of L(E, s) at s = 1; it does not claim the refined leading-term formula. In [cadamcat/birch-swinnerton-dyer-lean4](https://github.com/cadamcat/birch-swinnerton-dyer-lean4) (v1.0.0) we built OpenAI's Lean theorem `WeierstrassCurve.Affine.Rat.weakBSD` (openai/math at commit `25d68c07`, Lean v4.34.1) and, through a short bridge, MathDB's frozen statement for this problem. For both theorems `#print axioms` gives only `propext`, `Classical.choice` and `Quot.sound`; for MathDB's statement with `sorry` it reports `sorryAx`. This check is ours: MathDB did not check the problem automatically when we released the bridge (23 December 2026). When this version was written, we knew of no completed independent refereeing of the manuscript, and this exposition has not been peer reviewed.

The mathematics and the main formal proof are OpenAI's. Our contribution is the explanation, the comparison of the MathDB, manuscript and Lean statements, the map from the manuscript to the Lean declarations, and the Lean bridge. Developed with AI assistance.

## Changes in v1.2.0

- The label attached to each claim is gone; the text says in the sentence itself where a statement comes from. What is claimed and what was checked is stated once in Section 1, with the details in Section 8.
- The hard steps are introduced in words: Sections 4.3, 5.1–5.4 and 6.1–6.4 each begin with a short account of the idea, taken from the manuscript and cited by section and page.
- The scope of the December 2026 result now follows the history in Section 2, and the note on what else OpenAI's Lean release covers is in Section 8.
- Added credits: OpenAI's preprint on the Selmer converse (October 2026), Weil's use of positivity on C × C, Coates and Wiles for one direction of Tunnell's criterion, and Stein for the stopping rule in the algorithm of Chapter 16.
- The version number skips 1.1 to stay in step with our other expositions.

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
