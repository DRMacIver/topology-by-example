---
name: "A finite bound for generating sets with the Baire property from leaf tests"
kind: general
concerns:
  properties: [baire, second-countable]
status: lean
lean: TopologyByExample.Miller.upper
---
## Statement

Let $P=\omega^\omega$ be [Baire space](../spaces/baire-space/index.md)
and $T=\{0,1\}\times P$ with the first factor discrete. Write
$M=\{1\}\times P$ and $U=\{0\}\times P$. A tree is represented by
a point of $T$, its root *marked* on $M$ and *unmarked* on $U$.

Use the bijection $\pi:\omega^2\to\omega$ given by $\pi(i,j)=j^2+i$
if $i<j$ and $\pi(i,j)=i^2+i+j$ otherwise. The pairs of maximum
$m$ occupy exactly the integers from $m^2$ to $(m+1)^2-1$.
This yields a rearrangement $s:P\to P^\omega$ with
$s_i(t)(j)=t(\pi(i,j))$. Write $k^\frown t$ for
the sequence with first entry $k$ and tail $t$. The $i$th child map
$c_i:T\to T$ is given by
$$c_i(0,t)=(1,s_i(t)),\qquad
c_i(1,k^\frown t)=
\begin{cases}
(0,s_i(t))&i=k,\\
(1,s_i(t))&i\ne k.
\end{cases}$$

Let $C_0$ be the field of clopen sets of $T$, and $C_{h+1}$ the field
of finite Boolean combinations of $c_i^{-1}(E)$ with $E\in C_h$.
A set is [meagre](../properties/baire.md) if it is a countable union
of nowhere dense sets. Write $E\equiv F$ if their symmetric difference is
meagre. Let $R_h$ consist of all sets equivalent to a member of $C_h$.
A set has the *Baire property* if it is equivalent to an open set.

The [additive level](alternating-additive-levels.md) $L_{h+1}(R_h)$
consists of all sets with the Baire property.

## Proof

*Closure rules.* Each $c_i$ is continuous on the clopen pieces
distinguished by the root and, for marked roots, the first entry.
Hence every exact test is clopen. Meagre sets are closed under
subsets and countable unions, so $\equiv$ respects countable unions
and complements. Thus $R_h$ is a field. Sets with the Baire property
are closed under countable unions and complements since a closed set
differs from its interior by a nowhere dense set. This proves one
inclusion at every level.

Over a field the additive levels increase, first by complementation
in the field and then by induction. Each level permits complements
at the next level by constant sequences. Positive levels are closed
under countable unions by pairing indices. All levels are closed
under finite intersections by induction, distributing a pair of
unions of complements and using $E^c\cap F^c=(E\cup F)^c$.
For finite unions the corresponding induction uses
$E^c\cup F^c=(E\cap F)^c$ on terms with matching indices.
Inverse images under $c_i$ take $L_r(C_h)$ into $L_r(C_{h+1})$
by induction since they preserve unions and complements.

*Open sets.* We have $M\in L_h(C_h)$ by induction from clopenness
at zero and $M=\bigcup_i(c_i^{-1}(M))^c$. Thus
$U\in L_{h+1}(C_h)$. Every open set belongs to $L_1(C_0)$ since
there is a countable clopen base.

Suppose every open set belongs to $L_{h+1}(C_h)$. Partition $T$
into $U$ and the sets $c_k^{-1}(U)$ indexed by $k$. Each piece
is open and lies in $L_{h+2}(C_{h+1})$ by the root bound and
pullback. On each piece the parent can be recovered continuously
from the sequence $v$ of the children's $P$-coordinates. The
formula is $(0,s^{-1}(v))$ on $U$ and $(1,k^\frown s^{-1}(v))$
on $c_k^{-1}(U)$. Thus inside an open set each point has a
neighbourhood obtained by intersecting its piece with finitely
many conditions $c_i^{-1}(\{0,1\}\times V_i)$ for open $V_i\subseteq P$.
These conditions are at level $h+1$ over $C_{h+1}$ by induction.
The neighbourhood is at level $h+2$. Choose a countable subcover by
selecting one neighbourhood for each basic open set lying in some
neighbourhood. The empty set is in the initial field. This proves
the open set assertion at the next depth.

*Meagre changes.* Since $C_h\subseteq R_h$, all open sets belong
to $L_{h+1}(R_h)$. If $E\equiv G$ with $G$ open, the two differences
are meagre and belong to $R_h$. Then
$E=(E\setminus G)\cup(G\cap(G\setminus E)^c)$ belongs to the
same level as required. $\blacksquare$
