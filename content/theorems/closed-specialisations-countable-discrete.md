---
name: "Continuous variation of closed specialisations along sequential domains"
kind: general
concerns:
  properties: [sequential, collectionwise-hausdorff, pseudonormal]
status: lean
lean: TopologyByExample.CurveTests.Separates.continuous
---
## Statement

Suppose each closed point of $X$ can be separated by disjoint open
sets from each countable closed discrete set missing it. Let
$f:A\to X$ be continuous with $A$ [sequential](../properties/sequential.md).
Suppose each point $x$ in the closure of $f(A)$ has a closed
specialisation, a point $y\in\overline{\{x\}}$ whose singleton is closed.
Choose any such $r(a)$ for $x=f(a)$ at each $a\in A$.
Then $r:A\to X$ is continuous.

## Proof

Take $a_n\to a$ and an open neighbourhood $V$ of $r(a)$. Consider
the countable set
$$
D=\{r(a_n):n\in\mathbb N\}\setminus V.
$$
It lies in the closure of $f(A)$. For $x\in\overline D$ choose a
closed specialisation $y$. If $y=r(a)$ then $x\in V$, which is
impossible. Otherwise use the separation hypothesis on singletons
to obtain disjoint open neighbourhoods $U,W$ of $y,r(a)$.
We have $x\in U$ and $f(a)\in W$. Eventually $f(a_n)\in W$,
so $r(a_n)$ cannot then be in $U$, since that would put $f(a_n)$
in $U$. Remove the finitely many remaining values $r(a_n)$ other
than $x$ from $U$. These points are closed, giving a neighbourhood
of $x$ missing $D\setminus\{x\}$. Thus $D$ is closed discrete.

Separate $D$ from $r(a)$ by disjoint open sets. Eventually $f(a_n)$
lies in the open set around $r(a)$, so $r(a_n)$ cannot belong to
$D$. Hence $r(a_n)\to r(a)$, proving continuity by sequentiality. $\blacksquare$
