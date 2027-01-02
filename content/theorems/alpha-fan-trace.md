---
name: 'Failure of $\alpha_4$ and the convergent sets on a grid'
kind: general
concerns:
  properties: [alpha-4]
status: lean
lean: TopologyByExample.Alpha.not_four_iff_fan
---
## Statement

Let $X$ be a space, $x\in X$ and $D\subseteq X$. Say that a set
*converges* to $x$ if every neighbourhood of $x$ contains all but
finitely many of its points. This includes finite sets.

The selection condition for [$\alpha_4$](../properties/alpha-4.md)
fails at $x$ for rows contained in $D$ if and only if there is
an injection $t:\mathbb N\times\mathbb N\to D$ such that for
every $A\subseteq\mathbb N\times\mathbb N$,
$$
 t[A]\text{ converges to }x
 \quad\Longleftrightarrow\quad
 \{n:\exists j,\ (n,j)\in A\}\text{ is finite}.
$$

## Proof

*A grid gives a failure.* Take $S_n=\{t(n,j):j\in\mathbb N\}$.
Each row is countably infinite and converges to $x$ by the
criterion. Every subset of their union has the form $t[A]$.
By injectivity it meets precisely the rows indexed by the first
coordinates in $A$. Thus no subset of the union converging to
$x$ can meet infinitely many rows.

*A failure gives a grid.* Let $(S_n)$ be a sequence of countably
infinite subsets of $D$ converging individually to $x$ and
witnessing failure. Enumerate $\mathbb N\times\mathbb N$ without
repetition. At the turn of $(n,j)$ choose $t(n,j)$ in $S_n$
distinct from all earlier choices. Only finitely many points
have been used, so this works even if the rows overlap.

If $A$ has only finitely many first coordinates, then $t[A]$
lies in a finite union of the corresponding $S_n$. It converges
to $x$ since a finite union of finite exceptions is finite.
Otherwise $t[A]$ is countably infinite by injectivity and meets
infinitely many $S_n$. Its convergence would contradict the
choice of the rows. $\blacksquare$
