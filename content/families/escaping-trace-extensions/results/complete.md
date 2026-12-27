---
name: 'Complete developments on the original space'
order: 32
when: [regular]
status: lean
lean: TopologyByExample.EscapingTraces.Data.complete_iff
---
## Statement

The extension $Y$ is [developable](../../../properties/developable.md)
if and only if $X$ admits a [complete development](../../../theorems/escaping-trace-ultrafilter.md).

## Proof

*Sufficiency.* A complete development gives a development of $X$
and [avoidance](complete-avoidance.md). Apply the
[developability criterion](development.md).

*Necessity.* By [that criterion](development.md) take a development
$V_n(x)$ of $X$ and avoiding neighbourhoods $W_n(x)$.
By regularity choose basic neighbourhoods $B_n(x)$ with
$$
 B_n(x)\subseteq W_n(x),\qquad
 \overline{B_n(x)}\subseteq\bigcap_{m\le n}V_m(x).
$$
The families of $B_n(x)$ form a development by refinement.
Suppose $C_n$ are decreasing nonempty closed sets with
$C_n\subseteq B_n(x_n)$. The $B_n(x_n)$ have the finite
intersection property. There is a
[common point $z$ of their closures](centred.md).

Given $k$ and an open neighbourhood $U$ of $z$, choose $m$ so
that the level $m$ star of $z$ for $V$ lies in $U$.
For $n\ge\max(k,m)$ both $z$ and $C_n$ lie in $V_m(x_n)$.
Thus $U$ meets $C_k$. As $C_k$ is closed, $z\in C_k$ for all $k$,
proving completeness. $\blacksquare$
