---
value: true
status: lean
lean: TopologyByExample.FranklinRajagopalanInitial.instNormalSpace
---
## Proof

Let $A$ and $B$ be disjoint closed subsets of $X_1$. By the result that
[of two disjoint closed sets, one has bounded indices](results/disjoint-closed-sets-one-bounded.md),
and exchanging the roles of $A$ and $B$ if necessary, there is a countable ordinal $b$
such that every index in $A$ is at most $b$. We show that $A$ is the union of a compact set
and an open and closed set of natural numbers, both disjoint from $B$.

*The decomposition of $A$.* The set $D_b$ lies in $X_1$ and is compact, open and closed in
$X$, since
[the basic sets are compact, open and closed](../franklin-rajagopalan-space/results/basic-sets-compact-clopen.md),
so it is compact, open and closed in $X_1$. Let $K = A \cap D_b$ and $N = A \setminus D_b$.
Then $K$ is compact, being a closed subset of $D_b$. The set $N$ is closed, being $A$ minus
an open set, and it consists of natural numbers, since every index of $A$ is at most $b$ and
so lies in $D_b$. Every set of natural numbers is open, so $N$ is open and closed. Moreover
$A = K \cup N$, and $K$ and $N$ miss $B$.

*Separation.* The space $X_1$ is regular, since it is [Hausdorff](t2.md) and
[weakly locally compact](weakly-locally-compact.md), and
[weakly locally compact Hausdorff spaces are regular](../../theorems/t2-weakly-locally-compact-implies-regular.md).
By the theorem that
[in a regular space the union of a compact set and a clopen set can be separated from a disjoint closed set](../../theorems/compact-clopen-union-separated.md),
there are disjoint open sets containing $A$ and $B$. $\blacksquare$

Unlike in the Franklin–Rajagopalan space itself, the set $A$ need not be compact: if
$\mathfrak{t} \ne \aleph_1$, the set of natural numbers given by the result that
[an infinite set of natural numbers meets each $C_\alpha$ in a finite set](results/pseudo-intersection.md)
is closed, has no indices and is infinite and discrete.
