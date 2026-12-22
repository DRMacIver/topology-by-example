---
name: Countable homeomorphism groups with finite point orbits in Alexandrov spaces
kind: general
concerns:
  properties: [alexandrov, countable-homeomorphism-group, finite-homeomorphism-group]
status: lean
lean: TopologyByExample.finite_homeomorphism_group_of_finite_orbits
---
## Statement

Let $X$ be an [Alexandrov space](../properties/alexandrov.md) with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md).
If each point has a finite orbit under this group, then the
[group is finite](../properties/finite-homeomorphism-group.md).

## Proof

Suppose the group is countably infinite, and list its members as
$d_0,d_1,\ldots$. We construct a homeomorphism missing from the list.

*Avoiding the listed maps.* For any finite $F \subseteq X$, there are
only finitely many possible restrictions of homeomorphisms to $F$, since
each point has a finite orbit. Hence some distinct $a,b$ agree on $F$.
For each homeomorphism $h$, the maps $h$ and $h \circ b^{-1} \circ a$
are distinct and agree on $F$.

Start with $F_0 = \emptyset$ and $h_0$ the identity. Given $F_n,h_n$,
choose $h_{n+1}$ agreeing with $h_n$ on $F_n$ and distinct from $d_n$.
Choose $x_n$ with $h_{n+1}(x_n) \ne d_n(x_n)$, and put
$F_{n+1} = F_n \cup \{x_n\}$. All subsequent maps retain this value
at $x_n$.

*Taking a limit.* Fix a
[free ultrafilter](../spaces/free-ultrafilter-topology/index.md)
$\mathcal U$ on $\mathbb N$. At each $x$, the sequence $h_n(x)$
has only finitely many possible values. Exactly one value $f(x)$
occurs on a set in $\mathcal U$, since the cells of a finite partition
cannot all have complements in $\mathcal U$, and two disjoint cells
cannot both belong to it. Define $g(x)$ in the same way using $h_n^{-1}$.

For any $x$ we can choose a common $n$ with $h_n(x)=f(x)$ and
$h_n^{-1}(f(x))=g(f(x))$, by intersecting the two sets of indices
in $\mathcal U$. Thus $g(f(x))=x$. Taking $h_n^{-1}(x)=g(x)$ and
$h_n(g(x))=f(g(x))$ gives $f(g(x))=x$.

To see continuity, write $V_x$ for the least open neighbourhood of $x$.
For $y \in V_x$ choose $n$ with $h_n(x)=f(x)$ and $h_n(y)=f(y)$.
Then $f(y) \in V_{f(x)}$ since $h_n(V_x)=V_{h_n(x)}$.
Consequently the inverse image of any open set contains $V_x$
whenever it contains $x$. The same argument with $h_n^{-1}$ gives
continuity of $g$, so $f$ is a homeomorphism.

Every cofinite set belongs to $\mathcal U$. Hence for each $n$ we have
$f(x_n)=h_{n+1}(x_n) \ne d_n(x_n)$, contradicting the enumeration.
$\blacksquare$
