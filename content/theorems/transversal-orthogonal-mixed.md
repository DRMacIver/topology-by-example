---
name: 'Successive refinements on a closed set with two dense colours'
kind: general
concerns:
  spaces: [baire-space, cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Mixed.refinement_of_mixed
---
## Statement

Let $a\mapsto A_a$ map [Baire space](../spaces/baire-space/index.md)
$P=\mathbb N^{\mathbb N}$ onto a
[Fréchet ideal](transversal-orthogonal-ideal.md) $\mathcal I$
on a countable set $D$. Suppose $\{a\in P:d\in A_a\}$ is closed
for each $d\in D$. Let $p\colon D\to 2^{\mathbb N}$ give
$\mathcal I$ and $\mathcal I^\perp$ disjoint
[colours](transversal-separated-colours.md)
$C_p(\mathcal I)$ and $C_p(\mathcal I^\perp)$. Suppose each
colour has dense trace on the same nonempty closed set $F$ in
[Cantor space](../spaces/cantor-set/index.md).

Then there is a nonempty collection of pairs $(U,K)$,
$\emptyset\ne U\subseteq P$ and $K\subseteq D$, satisfying the
[refinement condition for labelling a tree](transversal-orthogonal-labelling.md).
That is, given such a pair, a finite $L\subseteq D$ and a digit
position $n$, we can choose $d\in K\setminus L$, $k\in\mathbb N$
and $K_m\subseteq K$ for $m\in\mathbb N$ with the following properties.

* The pairs $(U',K_m)$ all belong to the collection for the
  same $U'=\{a\in U:a(n)=k,\ d\in A_a\}$.
* If $B_m\subseteq K_m$ and $B_m\in\mathcal I^\perp$ for each
  $m$, then $\{d\}\cup\bigcup_m B_m\in\mathcal I^\perp$.

## Proof

*Keeping a nonmeagre trace.* For an open set $V$ in Cantor
space and $U\subseteq P$ write
$$
 T(U,V)=F\cap V\cap\bigcup_{a\in U}\operatorname{Acc}_p(A_a),
$$
where $\operatorname{Acc}_p(A_a)$ consists of the points each
of whose neighbourhoods has infinitely many preimages in $A_a$.
Use all pairs $(U,p^{-1}[V])$
for which $T(U,V)$ is
[nonmeagre](../glossary/meagre-and-nowhere-dense.md) in $F$.
This forces $U\ne\emptyset$. The pair $(P,D)$ qualifies by
[nonmeagreness of the parametrised colour](transversal-orthogonal-nonmeagre.md),
using $V=2^{\mathbb N}$.

*Choosing a label and a digit.* Take such a pair with
$K=p^{-1}[V]$, and fix $L,n$ as in the statement. The sets
$T(U',V)$ for the countably many choices of $d\in K\setminus L$
and $k\in\mathbb N$ cover $T(U,V)$. Indeed, given $z$ in this
trace, take $a\in U$ with $z\in\operatorname{Acc}_p(A_a)$.
Then $A_a\cap K$ is infinite because $V$ is a neighbourhood
of $z$. We can take $d\in(A_a\cap K)\setminus L$ and $k=a(n)$.
Thus at least one of the traces $T'=T(U',V)$ is nonmeagre in $F$.

*Changing colour at the centre.* We need
$q\in F\cap V\cap C_p(\mathcal I^\perp)$ such that every relative
neighbourhood of $q$ in $F$ meets $T'$ in a nonmeagre subset of $F$.
From $T'$ remove its intersections with all members of a countable
base of $F$ for which the intersection is meagre in $F$. The
remainder $R$ is still nonmeagre. Its closure in $F$ therefore
has nonempty relative interior. This interior meets $R$, hence
meets $V$. Choose $q$ in its intersection with $V$ and the dense
trace of $C_p(\mathcal I^\perp)$. Every basic neighbourhood of
$q$ meets $R$, so its intersection with $T'$ is nonmeagre, as
required.

Take a decreasing clopen neighbourhood base $(V_m)$ at $q$ in
Cantor space with every $V_m\subseteq V$, and set $K_m=p^{-1}[V_m]$.
Each $T(U',V_m)=T'\cap V_m$ is nonmeagre in $F$, giving all
the required pairs. Finally $q\notin C_p(\mathcal I)$ by
disjointness. The [union over shrinking neighbourhoods](transversal-orthogonal-neighbourhoods.md)
therefore belongs to $\mathcal I^\perp$, even with $d$ adjoined.
$\blacksquare$
