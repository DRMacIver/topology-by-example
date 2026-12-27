---
name: An open surjection without local sections
kind: general
concerns:
  properties: [compact, t2, totally-disconnected, extremally-disconnected]
status: lean
lean: TopologyByExample.WeakCover.exists_open_surjection
---
## Statement

Let $Q$ be a [compact](../properties/compact.md),
[totally disconnected](../properties/totally-disconnected.md)
[Hausdorff](../properties/t2.md) space. Suppose every nonempty clopen
$A\subseteq Q$ contains disjoint open sets $U,V$ for which no clopen
set contains $U$ and misses $V$.

There is a continuous open surjection $\pi:F\to Q$ from a compact
totally disconnected Hausdorff space such that no nonempty clopen
$A\subseteq Q$ admits a continuous section, that is, a continuous
$s:A\to F$ with $\pi(s(q))=q$ for all $q\in A$.

## Proof

We construct $F$ using two families of binary coordinates. A section
would give a clopen set for each coordinate in the first family.
Whenever we guess these clopens correctly, a coordinate in the second
family will have to separate two prescribed open sets.

*The coordinates.* Well-order the family $\mathcal B$ of clopen subsets
of $Q$. A branch is a function $b:\mathcal B\to\mathcal B$. Its node
$b|j$ at stage $j\in\mathcal B$ is its restriction to the strict
initial segment below $j$. Write $T$ for the set of all such nodes and
$D$ for the set of triples $(b,U,V)$ with $b$ a branch and $U,V$
disjoint subsets of $Q$.

Take the subspace $F$ of $Q\times\{0,1\}^T\times\{0,1\}^D$ consisting
of triples $(q,p,z)$ satisfying the following rule for each
$d=(b,U,V)\in D$ and $j\in\mathcal B$. If
$$
q\in j\qquad\text{and}\qquad p(b|j)=\mathbf 1_{b(j)}(q),
$$
then $z(d)=1$ if $j\subseteq U$ and $z(d)=0$ if $j\subseteq V$.
Each rule is a clopen condition. Thus $F$ is closed in the product,
so it is compact, totally disconnected and Hausdorff. Projection onto
$Q$ is continuous and onto, since for any $q,p$ we may put
$z(b,U,V)=\mathbf 1_U(q)$.

*Openness.* At a point of $F$ prescribe a neighbourhood of $q$ and
the values of finitely many coordinates of $p$ and $z$. For each
pair of distinct branches among the prescribed $z$-coordinates add
to the prescribed $p$-coordinates their common node at the first
stage where their values differ. Keep the values at these extra nodes
fixed at those of the given point.

All rules involving both a prescribed node and a prescribed triple
still hold when $q$ varies in a sufficiently small neighbourhood,
since there are only finitely many such rules. At every remaining
node the branches from the prescribed triples passing through that
node all guess the same clopen at that stage. Indeed, a disagreement
would be their first and the node would have been added. Take the
bit opposite to the indicator of this clopen at the new point of $Q$,
or either bit if there is no guess. This prevents any further rule
from constraining the prescribed $z$-coordinates. The other
$z$-coordinates can be filled in as for surjectivity. Thus the image
of the original neighbourhood is a neighbourhood of $q$.

*Sections.* Suppose a section over $A$ gives $(q,p_q,z_q)$ for $q\in A$.
For each node $t$ the set $C_t=\{q\in A:p_q(t)=1\}$ is clopen in $Q$.
By transfinite recursion choose $b(j)=C_{b|j}$. Every guess along
this branch is correct throughout $A$.

Choose $U,V$ in $A$ as in the hypothesis and set $d=(b,U,V)$. For
$q\in U$ choose a clopen $j$ with $q\in j\subseteq U$, using the
[clopen base](t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md)
of $Q$. The rule at $j$ gives $z_q(d)=1$. Likewise $z_q(d)=0$ for
$q\in V$. The clopen set $\{q\in A:z_q(d)=1\}$ therefore separates
$U$ from $V$, a contradiction. $\blacksquare$
