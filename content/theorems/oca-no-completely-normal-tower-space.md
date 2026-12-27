---
name: 'Under $\mathsf{OCA}$, no increasing $\omega_1$-tower gives a completely normal space'
kind: general
status: lean
axioms: [oca]
lean: TopologyByExample.CompactHausdorff.oca_not_completelyNormal_gammaN
concerns:
  properties: [completely-normal]
references:
  - source: nyikos-soukup-velickovic-1995
    locator: Theorem 1.1, p. 13
    note: open colouring on triples from a tower
---
## Statement

Write $A\subseteq^* B$ if $A\setminus B$ is finite. An *increasing
$\omega_1$-tower* is a family $(A_\alpha)_{\alpha<\omega_1}$ of infinite
subsets of $\mathbb N$ with $A_\xi\subseteq^* A_\eta$ and
$A_\eta\setminus A_\xi$ infinite whenever $\xi<\eta$.

The space $\gamma(A)$ has underlying set $\mathbb N\sqcup\omega_1$. The
natural numbers are isolated, and the basic neighbourhoods of $\alpha$ are
$$
B(\xi,\alpha,F)=(\xi,\alpha]\ \cup\
  \big((A_\alpha\setminus A_\xi)\setminus F\big)
$$
for $\xi<\alpha$ and finite $F\subseteq\mathbb N$. We allow $\xi=-1$,
with $A_{-1}=\varnothing$ and $(-1,\alpha]=[0,\alpha]$.

Under the [Open Coloring Axiom](../axioms/oca.md), $\gamma(A)$ is never
[completely normal](../properties/completely-normal.md).

## Proof

*The base.* Suppose an ordinal $\delta$ belongs to two displayed sets
with lower endpoints $\xi_1,\xi_2$ and upper endpoints $\alpha_1,\alpha_2$.
Take $\xi=\max(\xi_1,\xi_2)$ and use $B(\xi,\delta,F)$. Its ordinal part
lies in both sets. Include in $F$ both finite exceptional sets, together
with the finite sets $A_\delta\setminus A_{\alpha_i}$ and
$A_{\xi_i}\setminus A_\xi$ for $i=1,2$. This also puts its natural-number
part inside both sets. At a natural number the singleton suffices.

*The graph.* For each triple $t=(\xi,\eta,\mu)$ of ordinals
$\xi<\eta<\mu<\omega_1$ put
$$
U_t=A_\xi\cap A_\eta\cap A_\mu,\qquad
V_t=A_\eta\cap A_\mu,\qquad W_t=A_\mu.
$$
These sets are nested and differ only finitely from $A_\xi,A_\eta,A_\mu$
respectively. Their characteristic functions therefore determine $t$,
since distinct tower members differ infinitely. The triples form a
separable metric space by this identification with a subspace of
$(\{0,1\}^3)^{\mathbb N}$.

Write $L_t=V_t\setminus U_t$ and $R_t=W_t\setminus V_t$. Join $s,t$ if
in one of the two orders we have
$$
L_s\cap R_t\ne\varnothing\qquad\text{and}\qquad
U_t\setminus W_s\ne\varnothing.
$$
This symmetric relation is open since two natural numbers witnessing the
conditions suffice to verify them.

*Countably many independent sets cannot cover the triples.* Suppose that
$C_k$, $k\in\mathbb N$, form such a cover. Put
$L_k'=\bigcup_{s\in C_k}L_s$. For every $k$ and $n\in L_k'$ choose one
$s\in C_k$ witnessing $n\in L_s$. Choose a countable ordinal $\alpha$
strictly above all coordinates of the countably many chosen triples.

If $t=(\xi,\eta,\mu)\in C_k$ and $\xi\geq\alpha$, then
$R_t\cap L_k'=\varnothing$. Otherwise take $n$ in this intersection and its
chosen witness $s$. Since the last coordinate of $s$ is below $\xi$,
$U_t\setminus W_s$ is infinite. Thus $s,t$ are adjacent, a contradiction.

For $\eta>\alpha$ let
$$
I_\eta=\{k:A_\eta\setminus A_\alpha\subseteq^*L_k'\}.
$$
These subsets of $\mathbb N$ decrease as $\eta$ increases. If
$\alpha<\eta<\mu$, take $k$ with $t=(\alpha,\eta,\mu)\in C_k$. Then
$L_t\subseteq L_k'$ contains all but finitely many points of
$A_\eta\setminus A_\alpha$, so $k\in I_\eta$. But
$R_t=A_\mu\setminus A_\eta$ misses $L_k'$ and has only finitely many
points in $A_\alpha$. Thus $k\notin I_\mu$. The decrease is strict, which
is impossible since each successor step would remove a different natural
number.

*An uncountable clique.* The axiom now gives an uncountable family of
pairwise adjacent triples. For any fixed first coordinate $\xi$ there
are only countably many triples of the family starting with $\xi$.
Indeed, two of these triples $s,t$ with the same finite set
$A_\xi\setminus W_s=A_\xi\setminus W_t$ would satisfy
$U_s\subseteq W_t$ and $U_t\subseteq W_s$, precluding adjacency.
Thus the first coordinates are unbounded. Recursively choose
$\omega_1$ triples from the family with the first coordinate of each
strictly above the last coordinates of all its predecessors.

*Failure of separation.* For the chosen triples take the unions $E$ of
all intervals $(\xi,\eta]$ and $F$ of all intervals $(\eta,\mu]$ in the
ordinal summand. These sets are separated, since they are disjoint and
relatively open in the ordinal summand. Suppose disjoint open sets $G,H$
contain $E,F$ respectively.

Whenever an open set $G$ contains $(\xi,\eta]$, it contains all but
finitely many points of $A_\eta\setminus A_\xi$. To see this, induct on
$\eta$ for fixed $\xi$. A basic neighbourhood of $\eta$ in $G$ contains
almost all of $A_\eta\setminus A_\rho$ for some $\rho<\eta$. If
$\rho\leq\xi$, use $A_\rho\subseteq^* A_\xi$. If $\rho>\xi$, apply the
induction hypothesis to $(\xi,\rho]$ to deal with the remaining points.

It follows that $L_t\setminus G$ and $R_t\setminus H$ are finite for every
chosen triple. Pass to an uncountable subfamily for which both finite
sets are fixed, say $D$ and $D'$ respectively. Then for any $s,t$ in the
subfamily a point of $L_s\cap R_t$ would lie in $D\cup D'$, since $G,H$
are disjoint. But $D\subseteq L_t$ and $D'\subseteq R_s$, and the two
sets belonging to any one triple are disjoint. Hence $L_s\cap R_t$ is
empty in either order, contradicting adjacency. $\blacksquare$
