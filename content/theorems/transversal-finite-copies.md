---
name: 'Detecting $\alpha_1$ by finite sets of indistinguishable copies'
kind: general
concerns:
  properties: [alpha-1, alpha-2, full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.one_iff_full_finite_inducing
---
## Statement

Let $Y$ have [$\alpha_2$](../properties/alpha-2.md). Then $Y$ has
[$\alpha_1$](../properties/alpha-1.md) if and only if every space $X$
admitting a finite-to-one surjection $f:X\to Y$ that
[induces the topology](transversal-row-lift.md) of $X$ satisfies
the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).

## Proof

*From $\alpha_1$ to the dichotomy.* Fix such a map and a point
$x\in X$. The [fibre multiplicity test](transversal-full-fibres.md)
at $f(x)$ holds since $\alpha_1$ gives a converging set containing
all but finitely many points of every row, even for overlapping
rows. This proves the dichotomy at $x$.

*From failure of $\alpha_1$ to failure of the dichotomy.* Take a
point $y$ and countably infinite sets $S_i$ converging to $y$ that
witness failure of $\alpha_1$. Put $D=\bigcup_i S_i$. Choose an
injection $p:D\to\mathbb N$ and set
$$
 m(z)=
 \begin{cases}
 p(z)+1 & z\in D,\\
 1 & z\notin D.
 \end{cases}
$$
Take $X=\{(z,k)\in Y\times\mathbb N:k<m(z)\}$ with the topology
induced by $f(z,k)=z$. Thus the open sets of $X$ are the preimages
of open sets of $Y$. Each fibre is nonempty and finite, and only
countably many have more than one point.

On $D$ the sizes of the fibres tend to infinity, since there are
only finitely many codes below each bound. The property $\alpha_2$
at $y$ applies in particular to rows in $D$. If the full dichotomy
held at $(y,0)$, the
[argument for growing fibres](transversal-full-growth.md) would give
$\alpha_1$ at $y$ on $D$. That direction uses no dichotomy at $y$.
This contradicts the choice of the $S_i$. $\blacksquare$
