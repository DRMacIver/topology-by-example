---
name: Leaving out one new point gives the Fort space
status: lean
lean: TopologyByExample.ModifiedFort.exists_homeomorph_onePoint
order: 3
---
## Statement

Let $N$ be a set, and let $\{i, j\} = \{1, 2\}$. The subspace $N \cup \{\infty_i\}$ of the modified
Fort space on $N \cup \{\infty_1, \infty_2\}$ is homeomorphic to the Fort space on $N \cup \{\infty\}$,
by a homeomorphism that is the identity on $N$ and sends $\infty$ to $\infty_i$.

## Proof

Let $h$ be the bijection from the Fort space onto $N \cup \{\infty_i\}$ that is the identity on $N$
and sends $\infty$ to $\infty_i$. We show that a subset $S$ of the Fort space is open if and only if
$h(S)$ is open in the modified Fort space; since $N \cup \{\infty_i\}$ is open there (it contains
all of $N$), the open sets of the subspace are exactly the open sets of the modified Fort space
lying in it, and so $h$ is a homeomorphism.

If $S$ does not contain $\infty$, then $S$ and $h(S) = S$ are subsets of $N$, open in both spaces.
If $S$ contains $\infty$, then $S$ is open exactly when it contains all but finitely many points of
$N$, and $h(S)$, which contains $\infty_i$ and the same points of $N$, is open exactly when the
same holds. $\blacksquare$

For $N = \mathbb{R}$ both subspaces $\mathbb{R} \cup \{\infty_1\}$ and $\mathbb{R} \cup \{\infty_2\}$
are the [uncountable Fort space](../../fort-uncountable/index.md).
