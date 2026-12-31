---
name: 'A countable filter base from compact sets of limits'
kind: general
concerns:
  properties: [compact, hereditarily-lindelof]
status: lean
lean: TopologyByExample.Alpha.CapturesLimits.countableBasis
---
## Statement

Suppose that whenever an [ultrafilter](../glossary/filter-and-ultrafilter.md)
$p$ converges to $x$, there are decreasing compact sets $K_n\in p$
with the following property. Writing $L$ for the set of all limits
of $p$, for every open neighbourhood $W$ of $x$ there is an $n$ with
$$
K_n\cap L\subseteq W. \tag{*}
$$

For such $p$ and $x$, suppose $p$ contains a closed set $D$ such
that $K\cap D$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
for every compact $K$. Then there are decreasing sets $B_j\in p$
such that every neighbourhood of $x$ contains some $B_j$.

## Proof

Every point outside $L$ has an open neighbourhood outside $p$.
Take countably many such open sets covering $(K_0\cap D)\setminus L$.
Use their complements, $D$ and all the $K_n$ as generators. Each
belongs to $p$.

Given $W$, choose $n$ by $(*)$. The compact set
$(K_n\cap D)\setminus W$ is covered by the chosen open sets, so
finitely many cover it. Intersecting their complements with $D$ and
$K_n$ gives a subset of $W$. Thus successive finite intersections
of the generators, in any enumeration, work as the $B_j$.
$\blacksquare$
