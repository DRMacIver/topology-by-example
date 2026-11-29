---
value: true
status: proved
---
## Proof

We show that the K-topology and the Euclidean topology induce the same
subspace topology on $Y = \mathbb{R} \setminus \{0\}$. The K-topology is finer,
so it suffices to show that every set $(U \setminus B) \cap Y$, with $U$
Euclidean open and $B \subseteq K$, is Euclidean open. Let
$y \in (U \setminus B) \cap Y$. The set $K$ has no accumulation point other
than $0$ in the Euclidean topology, so some Euclidean open interval $J \ni y$
with $J \subseteq U \cap Y$ meets $K$ at most in $y$. Since $y \notin B$, we have
$J \subseteq (U \setminus B) \cap Y$.

For $n \ge 1$ the sets $C_n = [-n, -1/n] \cup [1/n, n]$ are compact in the
Euclidean topology, hence compact in $Y$ with the common subspace topology, and
hence compact in the K-topology, since compactness of a subset depends only on
its subspace topology. So
$$\mathbb{R} = \{0\} \cup \bigcup_{n \ge 1} C_n$$
is a countable union of compact sets. $\blacksquare$

The K-topology is Hausdorff and second countable but not regular, so it is not
weakly locally compact, since
[weakly locally compact Hausdorff spaces are regular](../../theorems/t2-weakly-locally-compact-implies-regular.md);
hence it is not compact either, since
[compact spaces are weakly locally compact](../../theorems/compact-implies-weakly-locally-compact.md).
