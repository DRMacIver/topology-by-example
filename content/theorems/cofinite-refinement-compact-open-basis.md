---
name: Compact open bases and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: compact-open-basis
status: lean
lean: TopologyByExample.CofiniteRefinement.prespectralSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ has [a basis of
compact open sets](../properties/compact-open-basis.md) if and only if $X$ does.

## Proof

If $X$ has such a basis, the construction in the proof for [local
compactness](cofinite-refinement-locally-compact.md) allows us to choose $K$ compact
and open. The resulting $K\setminus F$ is then compact and open in $R(X)$.

Conversely, let $x\in U$ with $U$ open in $X$. Choose a compact open neighbourhood $K$
of $x$ in $R(X)$ inside $U$. Cover $K$ by finitely many basic sets $V_i\setminus F_i$
inside $K$, taking $V_i\subseteq U$ by intersection with $U$. Their enlarged union
$\bigcup_i V_i$ differs from $K$ by only finitely many points. It is therefore
[compact](cofinite-refinement-compact.md) in $X$ and gives the required open
neighbourhood. $\blacksquare$
