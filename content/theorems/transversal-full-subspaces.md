---
name: 'A subspace test for the full transversal dichotomy'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.CoversConvergence.full
---
## Statement

Let $\mathcal K$ be a family of subspaces of $X$. Say that
$\mathcal K$ *covers convergence on countable sets* if for each
countable $D\subseteq X$ and $x\in D$ there is a sequence of members
$K_n$ of $\mathcal K$ containing $x$ such that each subset of $D$
converging to $x$ is contained in some $K_n$ up to finitely many points.

If $\mathcal K$ covers convergence on countable sets, then $X$ satisfies
the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
if and only if each member of $\mathcal K$ does.

## Proof

*From the subspaces to $X$.* Suppose every thinning of disjoint rows
$S_i$ converging to $x$ admits a full transversal converging to $x$.
Use the hypothesis on $D=\{x\}\cup\bigcup_i S_i$.

Some $K_n$ contains all but finitely many points of $S_i$ for all but
finitely many $i$. Otherwise each complement meets infinitely many rows
in infinite sets. By [simultaneous selection](transversal-simultaneous.md)
there is a subset of $D$ converging to $x$ and meeting every complement
infinitely often, contrary to the choice of the $K_n$.

Keep the rows with $S_i\setminus K_n$ finite and replace them by
$S_i\cap K_n$. Every thinning of these rows extends to a thinning of
the original family by leaving the missing rows unchanged. Restrict
a converging full transversal to the retained indices. This gives a
converging full transversal in $K_n$. The dichotomy there supplies
a converging set containing tails of infinitely many retained rows.
They are tails of the original rows as well.

*From $X$ to each subspace.* A converging full transversal in the
subspace still converges in $X$. Intersect the set given by the
dichotomy in $X$ with the subspace. It still contains the same tails
and converges there. $\blacksquare$
