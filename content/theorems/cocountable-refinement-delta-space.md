---
name: Countable deletions preserve the Gerlits–Nagy δ property
kind: transfer
operator: cocountable-refinement
rule: iff-all
property: delta-space
status: lean
lean: TopologyByExample.CocountableRefinement.delta_iff
---
## Statement

A space $X$ has the [Gerlits–Nagy $\delta$ property](../properties/delta-space.md)
if and only if its [cocountable refinement](../operators/cocountable-refinement.md)
$X^*$ does.

## Proof

The continuous identity $X^*\to X$ gives the
[reverse implication](gerlits-nagy-delta-image.md).
Suppose $X$ has the $\delta$ property. Let $\mathcal U$ be an
$\omega$-cover of $X^*$ and let $\mathcal L$ contain $\mathcal U$
and be closed under lower limits of sequences.

Each finite set lies in some $A\setminus C\subseteq U\in\mathcal U$,
with $A$ open in $X$ and $C$ countable. Indeed, take a basic
neighbourhood inside $U$ at each point of the finite set and for $A$
take the union of the corresponding ordinary open sets. Then
$C=A\setminus U$ is countable. The $\delta$ property makes $X$
[$\omega$-Lindelöf](gerlits-nagy-delta-omega-lindelof.md), and
[this passes to $X^*$](cocountable-refinement-omega-lindelof.md).
Hence countably many $A_i\setminus C_i\subseteq U_i$ suffice to
cover all finite sets in this way.

Exhaust $D=\bigcup_i C_i$ by increasing finite sets $D_n$ and put
$B_n=(X\setminus D)\cup D_n$. Fix $n$. Consider the sets $A$ for which
$A\cap B_n\subseteq V$ for some $V\in\mathcal L$. This family is
closed under lower limits, since one can take the lower limit of
the corresponding witnesses $V$. It contains every $A_i$ with
$D_n\subseteq A_i\setminus C_i$, witnessed by $U_i$. These $A_i$
cover every finite set, as we can first adjoin $D_n$. Either one
equals $X$, or they form an $\omega$-cover of $X$ and we apply
the $\delta$ property. In both cases we obtain $V_n\in\mathcal L$
containing $B_n$. The lower limit of the $V_n$ is $X$, so
$X\in\mathcal L$. $\blacksquare$
