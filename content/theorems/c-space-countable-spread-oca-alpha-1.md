---
name: 'Under the Open Coloring Axiom every $C$-space of countable spread has $\alpha_1$'
kind: implication
axioms: [oca]
hypotheses: [c-space, countable-spread]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_cSpace_countableSpread
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md).
Every [$C$-space](../properties/c-space.md) of
[countable spread](../properties/countable-spread.md) has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Fix a point $x$ and a countable set $D$. We show that the
neighbourhoods of $x$ have a countable base of traces on $D$, which
[suffices for $\alpha_1$](alpha-one-neighbourhood-traces.md).

*Pairs of traces.* Take all points $p$ for which the
[principal upper set](../glossary/specialisation-preorder.md)
$\uparrow p$ is a neighbourhood of $x$.
For each such $p$, apply the $C$-space property inside
$\operatorname{int}(\uparrow p)$ to choose
$z_p\in\operatorname{int}(\uparrow p)$ with $\uparrow z_p$ still
a neighbourhood of $x$. Put
$$
R_p=D\cap\uparrow z_p,\qquad T_p=D\cap\uparrow p.
$$
Thus $R_p\subseteq T_p$. The $T_p$ form a base of traces.

*An open colouring.* Identify each pair $(R_p,T_p)$ with a point
of $(\{0,1\}^D)^2$ using characteristic functions.
The space of these pairs is separable and metrizable as a subspace
of a countable product of finite discrete spaces.
Join two pairs by an edge when
$$
R_p\not\subseteq T_q\quad\text{and}\quad R_q\not\subseteq T_p.
$$
This relation is symmetric and open because two coordinates suffice
to witness the failures of containment.

There cannot be an uncountable set of pairwise adjacent pairs.
Otherwise choose one representative $p$ for each pair in the set.
For distinct representatives $p,q$ the open set
$\operatorname{int}(\uparrow p)$ contains $z_p$ and misses $z_q$,
since $z_q\in\uparrow p$ would imply $R_q\subseteq T_p$.
Thus the $z_p$ form an uncountable discrete subspace.

*Countable refinements.* The Open Coloring Axiom therefore gives
a countable cover by classes with no edges. In each class choose
countably many pairs such that the intersection of their larger
traces $T_p$ equals the intersection of all the larger traces in
that class. This takes at most one choice for each point of $D$
omitted by some larger trace.

If every larger trace in the class contains a chosen smaller one,
these choices suffice. Otherwise take a pair $(R_q,T_q)$ in the
class with $T_q$ containing no chosen smaller trace.
For every chosen pair $(R_p,T_p)$ the absence of an edge forces
$R_q\subseteq T_p$. Hence $R_q$ lies in every larger trace of the class
and suffices on its own.

Combining the countable refinements gives a countable collection of
neighbourhood traces refining every $T_p$, as required. $\blacksquare$
