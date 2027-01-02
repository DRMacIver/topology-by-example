---
name: 'Full selection on every thinning forces cofinite capture on every row'
kind: general
concerns:
  properties: [alpha-1, alpha-3, alpha-4, full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Sparse.Fourth.hasFull_iff
---
## Statement

Take the [family $\mathcal F$ and matrix space of the cofinite
intersection criterion](transversal-sparse-cofinite.md), with all
the hypotheses there. Let $(S_n)$ be any sequence of countably
infinite sets converging to the corner $o$. The rows may overlap.

Some set converging to $o$ contains all but finitely many points
of every $S_n$ if and only if every thinning to infinite
$T_n\subseteq S_n$ admits a set converging to $o$ and meeting
every $T_n$.

## Proof

*From cofinite intersections to every thinning.* A set missing only
finitely many points of each $S_n$ meets every infinite subset of
each $S_n$.

*From every thinning to cofinite intersections.* For each $n$ put
$$
 \mathcal G(S_n)=\{B\in\mathcal F\mid S_n\cap B\text{ is infinite}\}.
$$
Each of these families is finite by the
[finite cover argument](transversal-sparse-cofinite.md). By the
same criterion it suffices to prove that their union is finite.

Suppose the union is infinite. Choose distinct indices $n_k$ and
distinct generators $B_k\in\mathcal G(S_{n_k})$ recursively.
At each step the previously chosen indices account for only finitely
many generators. Choose a generator outside those finite families
and then an index at which it occurs. Both choices are new.

Apply condition 4 on $\mathcal F$ to the infinite sets
$S_{n_k}\cap B_k$. It supplies infinite subsets $W_k$ such that
every finite union of generators misses some $W_k$ entirely.
Use $W_k$ at index $n_k$ and keep all other rows unchanged.
The hypothesis gives a set converging to $o$ that meets every
$W_k$. By the bounding ideal requirement it is covered by finitely
many generators. Their union meets every $W_k$, a contradiction.
$\blacksquare$
