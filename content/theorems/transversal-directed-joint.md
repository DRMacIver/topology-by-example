---
name: 'A common grid witnessing failure of both transversal dichotomies'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.DirectedIdeals.obstruction
---
## Statement

Let $(\mathcal J_i)_{i\in I}$ be [groupwise dense ideals directed
modulo finite sets for families of size below $\mathfrak b$](transversal-directed-bounds.md).
Suppose that every set belonging to all the $\mathcal J_i$ is finite.
For each $i$ fix a sequence $(L_{i,\xi})_{\xi<\mathfrak b}$ in
$\mathcal J_i$ with $E\subseteq^*L_{i,\xi}$ for each
$E\in\mathcal J_i$ and all sufficiently large $\xi$ depending on $E$.

Use the same [strips $B_\xi$ and test indices $T$](transversal-directed-strips.md)
to form all the [grid spaces $Y_i$](transversal-directed-grid.md)
on $D=\mathbb N^2$, using $L_{i,\xi}$ in the $i$th space.
Let $x$ be a point of a space $X$. Suppose an injection $p:D\to X$
satisfies, for every $A\subseteq D$,
$$
 p[A]\to x
 \quad\Longleftrightarrow\quad
 A\to (0,0)\text{ in }Y_i\text{ for every }i\in I .
$$
Then the [full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md) transversal
dichotomies both fail at $x$.

## Proof

Take $S_n=p[C_n]$ for the columns $C_n=\{n\}\times\mathbb N$.
These are pairwise disjoint countably infinite sets by injectivity.
They converge to $x$ since the columns converge in every $Y_i$.

*One choice for all the spaces.* Given a thinning, pull its sets
back to infinite $V_n\subseteq C_n$. Let $f(n,k)$ be the least
$m\ge k$ with $(n,m)\in V_n$. By the third strip condition and
cofinality of the complement of $T$, choose $\xi\notin T$ with
$$
 f(n,\ell_\xi(n))\le u_\xi(n)
 \quad\text{for all sufficiently large }n.
$$
Thus $B_\xi$ meets all but finitely many $V_n$. Every test in
every $Y_i$ is contained in a strip with index in $T$. Distinct
strips have finite intersection, so $B_\xi$ converges in all
the spaces. Take one point of $V_n\cap B_\xi$ whenever possible
and one point of $V_n$ in each exceptional column. The set of
choices still converges in every $Y_i$, so its image is a full
transversal converging to $x$.

*No infinite capture.* If $A\to x$, then $A\cap p[D]\to x$,
so $p^{-1}(A)$ converges in every $Y_i$. The indices $n$ with
$A\cap S_n$ infinite are exactly those where $p^{-1}(A)$ meets
$C_n$ infinitely. This index set belongs to
[every $\mathcal J_i$](transversal-directed-columns.md) and is
therefore finite.

Consequently no converging set meets infinitely many rows in
infinite sets, let alone contains almost all of infinitely many
rows. Every thinning admits a converging full transversal, which
also serves as an infinite partial transversal. This proves both
failures. $\blacksquare$
