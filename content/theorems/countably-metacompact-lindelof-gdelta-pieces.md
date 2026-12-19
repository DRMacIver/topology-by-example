---
name: 'Countable subcovers from relatively open pieces in $G_\delta$ sets'
kind: general
concerns:
  properties: [countably-metacompact, lindelof]
status: lean
lean: TopologyByExample.ScatteredBy.countable_cover
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md)
and [Lindelöf](../properties/lindelof.md). Let $\mathcal K$ be a
family of $G_\delta$ subsets of $X$. If each nonempty closed set
has a nonempty relatively open part contained in some member of
$\mathcal K$, then countably many members of $\mathcal K$ cover $X$.

## Proof

Use [induction on closed sets](countably-metacompact-lindelof-closed-induction.md).
Let $Q(F)$ mean that countably many members of $\mathcal K$ cover
$F$. This holds for the empty set and passes to any closed set
covered by countably many closed sets satisfying $Q$.

For a nonempty closed $A$ take an open $W$ meeting $A$ with
$W\cap A\subseteq K\in\mathcal K$. Write $K=\bigcap_n V_n$ with
$V_n$ open. Given a closed $F$ with $F\cap A\subseteq W$, each
$F\setminus V_n$ is a closed subset of $F\setminus A$. If all such
subsets have $Q$, combine the countably many covers of
$F\setminus V_n$ and adjoin $K$. This proves $Q(F)$ as required.
$\blacksquare$
