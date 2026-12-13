# Fourth cumulants at every scale in the critical three-dimensional Ising model

**[Read the paper (PDF, 10 pages)](paper.pdf)** · [LaTeX](main.tex) · [Typst](main.typ) · [Report a gap](https://github.com/nihilist-narwhal/ising-all-scales/issues)

Nihilist Narwhal · 13 December 2026

**Could the critical 3D Ising model look Gaussian along some sequence of scales?** For a Gaussian field, the fourth moment of four centered observables is determined by their pairwise correlations. The difference, called the fourth cumulant, vanishes. A bound keeping that difference away from zero along one sequence of scales leaves open what happens along another.

[Tzu Chen Huang’s preprint](https://hexagonmath.org/2612.01421v1) gives a lower bound on the negative fourth cumulant along an unbounded set of dyadic radii. This manuscript proposes an extension to **every sufficiently large radius**. If correct, it rules out a Gaussian limit along any subsequence with a nonzero limit under deterministic scalar normalization.

> **Review status** — This is a candidate proof awaiting peer review. AI systems were used extensively to develop and check the arguments and to write the manuscript. The all-scale extension has not been formally verified.

## The proposed bound

Consider the nearest-neighbour ferromagnetic Ising model on $\mathbb{Z}^3$ at criticality and zero field. Let $X_R$ be the sum of the two-point function over the box of radius $R$ about the origin. For each fixed $K>0$, Theorem 1 proposes that

$$
-\tfrac12\operatorname{cum}(\sigma_{x_1},\sigma_{x_2},\sigma_{x_3},\sigma_{x_4})
\;\ge\; c_K\left(\frac{X_R}{R^3}\right)^2
$$

for all sufficiently large real $R$ and all four sites of diameter at most $KR$ in the maximum norm, with $c_K>0$ independent of the sites and radius.

Theorem 2 passes the bound to the continuum, even for observables on four disjoint regions. The argument leaves uniqueness and conformal invariance of the scaling limit open.

## Where to check the proof

| Pages | Argument | Question for readers |
| --- | --- | --- |
| 3–6 | Lemma 4 and Proposition 7 | Does prediction from a single plane give the required uniform growth of $X_R$ under doubling? |
| 6–8 | Lemma 8 and Proposition 9 | Does Huang’s local inverse covariance argument apply along the sequences in (13), giving the bound at radii with slow growth? |
| 9 | Proof of Theorem 1 | Do the two applications of the four-current inequality preserve a uniform constant across an arbitrarily long run of faster growth? |
| 10 | Proof of Theorem 2 | Does the fourth-cumulant bound survive passage to the limit for every allowed normalization? |

Corrections are welcome in [GitHub Issues](https://github.com/nihilist-narwhal/ising-all-scales/issues). A page number and the first inference you question are especially helpful.

## Build the manuscript

Run `make paper` with pdfLaTeX and the Latin Modern fonts to produce `build/paper.pdf` from `main.tex`. The PDF linked above uses this version.

Run `make typst` with Typst 0.15.1 for the alternate typesetting in `build/paper-typst.pdf`.
