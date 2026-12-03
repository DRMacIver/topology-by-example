---
name: Infinitely many bounded finite binary specifications have a common extension
kind: general
status: lean
lean: TopologyByExample.BingExampleG.compatible_of_bounded
---
## Statement

Let $J$ be an infinite set of indices and $A$ a set of coordinates. For each
$j \in J$, prescribe a value in $\{0, 1\}$ on a finite subset
$F_j \subseteq A$. If the sizes $|F_j|$ have a common finite upper bound,
there is a function $A \to \{0, 1\}$ satisfying the prescriptions for
infinitely many indices in $J$.

## Proof

We induct on the upper bound $n \in \mathbb{N}$.

*Base case $n = 0$.* Every $F_j$ is empty, so any function $A \to \{0, 1\}$
satisfies all specifications.

*Inductive step.* Suppose the result holds for bound $n$ and $|F_j| \le n + 1$
for all $j \in J$.

*Case 1: some coordinate $a \in A$ belongs to $F_j$ for infinitely many
$j \in J$.* Since only the two values $0$ and $1$ can be prescribed at $a$, an
infinite subset $J' \subseteq J$ prescribes the same value $v \in \{0, 1\}$ at
$a$. Removing $a$ from each $F_j$ ($j \in J'$) leaves finite sets of size at
most $n$. By the induction hypothesis, there is a function $g : A \to \{0, 1\}$
satisfying these reduced prescriptions for infinitely many $j \in J'$. Setting
$g(a) = v$ preserves those reduced prescriptions (as $a$ is absent from the
reduced domains) and satisfies the prescription at $a$, yielding a function
that satisfies infinitely many of the original specifications.

*Case 2: every coordinate belongs to $F_j$ for only finitely many $j \in J$.*
Recursively select distinct indices $j_0, j_1, \dots \in J$ whose domains
$F_{j_k}$ are pairwise disjoint: at stage $k$, the union $\bigcup_{m < k} F_{j_m}$
is finite, so only finitely many indices in $J$ have domains meeting it; since
$J$ is infinite, an unused index $j_k \in J$ disjoint from the previous domains
exists. Define $g : A \to \{0, 1\}$ to match the prescribed value on each
$F_{j_k}$ (consistent by disjointness) and equal $0$ outside
$\bigcup_{k \in \mathbb{N}} F_{j_k}$. Then $g$ satisfies the specification for
every $j_k$. $\blacksquare$
