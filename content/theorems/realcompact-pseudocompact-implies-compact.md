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

Every pseudocompact realcompact space is compact.

## Proof

Use the closed evaluation embedding $e:X\to\mathbb R^{C(X,\mathbb R)}$. Pseudocompactness gives bounds $a_f\le f(x)\le b_f$ for each continuous real function $f$. Hence $e[X]$ lies in the compact product $\prod_f[a_f,b_f]$. It is closed there, so it is compact, and the embedding identifies $X$ with this compact subspace. $\blacksquare$
