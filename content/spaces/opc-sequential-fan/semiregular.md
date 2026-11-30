---
value: true
status: lean
lean: TopologyByExample.OpcSequentialFan.semiregularSpace
---
We show that every open set $U$ contains, around each of its points, a regular open set,
that is, an open set equal to the interior of its closure. We use one observation
throughout: if $R$ is open, $C$ is closed, $R \subseteq C$ and the interior of $C$ lies
in $R$, then $R$ is regular open, since $R \subseteq \operatorname{int} \overline{R}
\subseteq \operatorname{int} C \subseteq R$. A set of the form $X^* \setminus T$, with
$T \subseteq X$ open in $X$, is closed in $X^*$, since $T$ is then open in $X^*$; and a
subset of $X$ not containing $v$ is open in $X$.

*A point $(m, n) \in U$.* The set $\{(m, n)\}$ is open, and closed since $X^*$ is
T₁, so it is regular open.

*The point $\infty \in U$.* The set $X \setminus U$ is compact, so it lies in
$\{v\} \cup S_0 \cup \dots \cup S_{N-1}$ for some $N \ge 1$, since
[a compact subset of $X$ meets only finitely many spines](../sequential-fan/results/compact-sets.md).
Let $I = \{v\} \cup S_0 \cup \dots \cup S_{N-1}$ and $R = X^* \setminus I$, which
contains $\infty$ and lies in $U$. It is open: its trace on $X$ does not contain $v$, and
its complement $I$ in $X$ is compact, since a neighbourhood of $v$ contains all but
finitely many points of each of the finitely many spines in $I$. Let
$C = X^* \setminus (I \setminus \{v\}) = R \cup \{v\}$, which is closed. Its interior
does not contain $v$: an open set containing $v$ contains points of $S_0$, which lie
outside $C$. So the interior of $C$ lies in $R$, and $R$ is regular open.

*The vertex $v \in U$.* The trace $U \cap X$ contains $v$ and all but finitely many
points of every spine. Let $R$ be $U \cap X$ with the points $(m, 0)$, $m \in \mathbb{N}$,
removed. It contains $v$, lies in $U$, and is open in $X$, hence in $X^*$, since it still
contains all but finitely many points of every spine. Let $C = X^* \setminus (X \setminus R)$,
which is closed, since $X \setminus R$ does not contain $v$; it is $R \cup \{\infty\}$.
Its interior does not contain $\infty$: an open set containing $\infty$ contains every
point of the spines $S_m$ with $m$ beyond some $N$, by the first paragraph of the
previous case, so it contains $(N, 0)$, which lies outside $C$. So the interior of $C$
lies in $R$, and $R$ is regular open. $\blacksquare$
