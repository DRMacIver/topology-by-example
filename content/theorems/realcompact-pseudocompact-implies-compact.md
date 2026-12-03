---
name: Pseudocompact realcompact spaces are compact
kind: implication
status: lean
lean: TopologyByExample.RealcompactSpace.compactSpace
references:
- source: gillman-jerison
  locator: Section 5.9
hypotheses:
- realcompact
- pseudocompact
conclusion: compact
---
## Statement

Every [pseudocompact](../properties/pseudocompact.md)
[realcompact](../properties/realcompact.md) space is compact.

## Proof

By the
[evaluation criterion for realcompactness](realcompact-evaluation-criterion.md),
the evaluation map $e : X \to \mathbb{R}^{C(X, \mathbb{R})}$,
$e(x)(f) = f(x)$, is a closed embedding. Because $X$ is pseudocompact, every
continuous function $f : X \to \mathbb{R}$ is bounded, so there exist
$a_f \le b_f$ in $\mathbb{R}$ with $a_f \le f(x) \le b_f$ for all $x \in X$.
Hence $e(X)$ lies in the product $\prod_{f \in C(X, \mathbb{R})} [a_f, b_f]$,
which is compact by Tychonoff's theorem. Because $e(X)$ is closed in
$\mathbb{R}^{C(X, \mathbb{R})}$, it is closed in this compact product and
therefore compact. Since $e$ is a homeomorphism from $X$ onto $e(X)$, $X$ is
compact. $\blacksquare$
