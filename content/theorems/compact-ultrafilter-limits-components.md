---
name: 'Isolating a component of an ultrafilter''s limit set'
kind: general
concerns:
  properties: [locally-compact, well-filtered, hereditarily-paracompact, quasi-sober, noetherian]
status: lean
lean: TopologyByExample.Alpha.CapturesLimits.of_components
---
## Statement

Let $X$ be [locally compact](../properties/locally-compact.md)
and [well-filtered](../properties/well-filtered.md). Assume that

* the generic points in each singleton closure form a relative $G_\delta$,
* the set of limits of each ultrafilter has finitely many
  irreducible components.

Let $p$ be an ultrafilter with set of limits $L$. For every $x\in L$
there are decreasing compact sets $K_n\in p$ such that for each
neighbourhood $W$ of $x$ some $K_n\cap L$ is contained in $W$.

## Proof

The limit set $L=\bigcap_{A\in p}\overline A$ is closed.
Choose an irreducible component $C$ of $L$ containing $x$.
This is closed in $X$ and has a generic point $z$ since
[$X$ is quasi-sober](locally-compact-well-filtered-implies-quasi-sober.md).
No other component contains $z$, since it would contain all of
$C=\overline{\{z\}}$. The union of the other components is closed.
Its complement $U$ contains $z$ and satisfies $U\cap L\subseteq C$.

Take open neighbourhoods $V_n$ of $z$ cutting out the generic points
in $C$. Choose compact saturated neighbourhoods $K_n$ of $z$ inside
$U\cap V_n$, each after the first contained in the interior of its
predecessor. This uses local compactness and the fact that saturation
preserves compactness. They belong to $p$.

If $W$ is an open neighbourhood of $x$, it contains every generic
point of $C$. Consequently
$$\bigcap_n K_n\subseteq W\cup(X\setminus L).$$
Well-filteredness puts some $K_n$ inside that open set. Thus
$K_n\cap L\subseteq W$ as required. $\blacksquare$

The second hypothesis holds in every
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space. The [limit set is Noetherian](hereditarily-paracompact-pairwise-nonseparation.md),
so it is a finite union of irreducible closed sets by descending induction.
Each irreducible component is contained in one of these sets and hence
equals it by maximality.
