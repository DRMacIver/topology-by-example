---
name: 'The five $\alpha$-properties on two covering sets'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.selects_iff_binary
---
## Statement

Let $x\in X$, $y\in Y$ and $z\in Z$. Suppose $f\colon X\to Z$ and
$g\colon Y\to Z$ are injections with $f[X]\cup g[Y]=Z$ and
$$
 f[A]\to z\ \Longleftrightarrow\ A\to x,
 \qquad
 g[B]\to z\ \Longleftrightarrow\ B\to y
$$
for every $A\subseteq X$ and $B\subseteq Y$. Convergence of a set
means that every neighbourhood of the limit contains all but
finitely many of its points.

For each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md), the condition holds at
$z$ if and only if it holds at both $x$ and $y$.

## Proof

*From $x$ and $y$ to $z$.* Let $S_n$ be countably infinite sets
converging to $z$. The sets $P_n=f^{-1}(S_n)$ converge to $x$,
since $f[P_n]\subseteq S_n$. Likewise $Q_n=g^{-1}(S_n)\to y$.
For each $n$ at least one of $P_n,Q_n$ is infinite.

For $\alpha_1$ and $\alpha_2$, apply the given condition at $x$
to the infinite $P_n$, listing their indices in increasing order.
If there are only finitely many, use their union, possibly empty.
This gives a set $A\subseteq\bigcup_n P_n$ converging to $x$.
For $\alpha_1$ it contains almost all points of each $P_n$.
For $\alpha_2$ it meets every infinite $P_n$ in an infinite set.
Do the same for $Q_n$ at $y$ to obtain $B$. Then $f[A]\cup g[B]$
converges to $z$ and lies in $\bigcup_n S_n$. For $\alpha_1$ the
missed points of each $S_n$ come from two finite remainders.
For $\alpha_2$ the infinite trace on at least one side gives an
infinite intersection with $S_n$. Either way the union is countably
infinite.

For $\alpha_3$ and $\alpha_4$, one of the two lists has infinitely
many infinite terms. Apply the condition on that side to those terms.
The image of the selected set gives the required infinite or nonempty
intersections on infinitely many rows.

For $\alpha_{1.5}$ use the local implications
[$\alpha_{1.5}\Rightarrow\alpha_2$](alpha-1-5-implies-alpha-2.md)
and [$\alpha_{1.5}$ implies the full transversal dichotomy](alpha-1-5-implies-full-transversal-dichotomy.md).
Both proofs use only the given point. The case of $\alpha_2$ above
and the [full dichotomy on two covering sets](transversal-full-covering-injections.md)
give both conditions at $z$. On disjoint rows
[these conditions imply $\alpha_{1.5}$](alpha-2-full-transversal-dichotomy-implies-alpha-1-5.md)
at that point.

*From $z$ to $x$ and $y$.* Map the input sets at $x$ forward by $f$.
They remain countably infinite and preserve any required disjointness.
The solution at $z$ lies in their union. Its inverse image converges
to $x$ and has the required intersections or finite remainders by
injectivity. Using $g$ gives the condition at $y$. $\blacksquare$
