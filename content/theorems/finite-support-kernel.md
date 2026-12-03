---
name: A finite kernel for an uncountable family of finite sets
kind: general
status: lean
lean: TopologyByExample.finiteSupportKernel
---
## Statement

Let $A$ be an uncountable index set and let $F_a$ be a finite set for each $a\in A$.
There is a finite set $R$ such that, for every countable set $B\subseteq A$ and every
countable set $C$ of possible elements, some $a\in A\setminus B$ satisfies
$R\subseteq F_a$ and $F_a\cap C\subseteq R$.

## Proof

Since $A = \bigcup_{n \in \mathbb{N}} \{a \in A : |F_a| \le n\}$ is uncountable
and a countable union of countable sets is countable, some subset
$A_n = \{a \in A : |F_a| \le n\}$ is uncountable. Passing to $A_n$, it suffices
to prove the statement by induction on $n$ under the assumption that
$|F_a| \le n$ for all $a \in A$.

*Base case $n = 0$.* Every $F_a$ is empty, so $R = \emptyset$ works: for any
countable $B \subseteq A$ and countable $C$, uncountability of $A$ supplies
$a \in A \setminus B$, and $R \subseteq F_a$ and $F_a \cap C = \emptyset \subseteq R$.

*Inductive step.* Suppose $n \ge 1$ and the result holds for bound $n - 1$.

*Case 1: some element $x$ belongs to $F_a$ for uncountably many $a \in A$.* Set
$A' = \{a \in A : x \in F_a\}$ and $F'_a = F_a \setminus \{x\}$ for $a \in A'$.
Then $A'$ is uncountable and $|F'_a| \le n - 1$ for all $a \in A'$. By the
induction hypothesis, there is a finite kernel $R'$ for $(F'_a)_{a \in A'}$.
Take $R = R' \cup \{x\}$. Given countable $B \subseteq A$ and countable $C$,
the induction hypothesis gives $a \in A' \setminus B \subseteq A \setminus B$
with $R' \subseteq F'_a$ and $F'_a \cap C \subseteq R'$; then
$R = R' \cup \{x\} \subseteq F'_a \cup \{x\} = F_a$ and
$F_a \cap C \subseteq (F'_a \cap C) \cup \{x\} \subseteq R$.

*Case 2: every element belongs to $F_a$ for only countably many $a \in A$.*
Take $R = \emptyset$. Given countable $B \subseteq A$ and countable $C$, the
set $\{a \in A : F_a \cap C \ne \emptyset\} = \bigcup_{x \in C} \{a \in A : x \in F_a\}$
is a countable union of countable sets and hence countable. Together with $B$,
these exclude only countably many indices from $A$, so some $a \in A \setminus B$
satisfies $F_a \cap C = \emptyset = R$. $\blacksquare$
