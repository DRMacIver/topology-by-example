---
value: true
status: lean
lean: TopologyByExample.DispersionTailOnePointNat.hasDispersionPoint
---
Since $X$ is [strongly connected](strongly-connected.md), it is connected (as [strongly connected spaces are connected](../../theorems/strongly-connected-implies-connected.md)). We show that $X \setminus \{p\}$ is totally disconnected, so $p$ is a dispersion point of $X$.

Let $S \subseteq X \setminus \{p\}$ be connected, and suppose for contradiction that $x, y \in S$ are distinct.

- If $x = (r, n)$ (or symmetrically $y = (r, n)$), then $U = \{(r, n)\}$ and $V = X \setminus \{p, (r, n)\}$ are disjoint open subsets of $X$ whose union is $X \setminus \{p\}$: $V$ is open because condition (1) holds with $V_R = R$ and threshold $m = n + 1$, while $p \notin V$. Since $x \in S \cap U$ and $y \in S \cap V$, this contradicts connectedness of $S$.
- Otherwise $x = \ell(r_1)$ and $y = \ell(r_2)$ with $r_1 \ne r_2$. Because $R$ is totally separated (every singleton $\{n\}$ for $n \in \mathbb{N}$ is clopen in $R$), there exist disjoint open sets $A, B \subseteq R$ with $A \cup B = R$, $r_1 \in A$, and $r_2 \in B$. Their lifts $L(A) = \{\ell(r) : r \in A\} \cup \{(r, n) : r \in A,\ n \in \mathbb{N}\}$ and $L(B)$ are disjoint open subsets of $X$ covering $X \setminus \{p\}$ with $x \in L(A)$ and $y \in L(B)$, again contradicting connectedness of $S$.

Hence every connected subset of $X \setminus \{p\}$ has at most one point, so $p$ is a dispersion point of $X$. $\blacksquare$
