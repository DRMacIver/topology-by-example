---
value: true
status: lean
lean: instance
---
## Proof

Let $A$ and $B$ be disjoint closed subsets of $X$. Set $S = \{p \in \mathbb{R} : x_p \in A\}$ and $H = \{y \in X : y(S) \equiv 1 \pmod{2}\}$. The set $H$ is clopen: every point outside $M$ is isolated, while for any $x_p \in M$ the spike $N(p, \{S\}, 0)$ lies in $H$ if $x_p \in H$ and in $X \setminus H$ otherwise.

Define
$$U = (H \setminus B) \cup (A \setminus M), \qquad V = ((X \setminus H) \setminus A) \cup (B \setminus M).$$
Both $U$ and $V$ are open, since $H$ and $X \setminus H$ are open, $A$ and $B$ are closed, and $A \setminus M$ and $B \setminus M$ consist solely of isolated points. They are disjoint because $H \cap (X \setminus H) = \emptyset$ and $A \cap B = \emptyset$. If $x_p \in A$, then $p \in S$, so $x_p(S) = 1$ and $x_p \in H \setminus B \subseteq U$; if $x_p \in B$, then $x_p \notin A$, so $p \notin S$, $x_p(S) = 0$, and $x_p \in (X \setminus H) \setminus A \subseteq V$. Together with $A \setminus M \subseteq U$ and $B \setminus M \subseteq V$, this gives $A \subseteq U$ and $B \subseteq V$, proving that $X$ is normal.

Moreover, every subset of $X$, and in particular every closed subset, is a [$G_\delta$ set](results/every-subset-gdelta.md). Hence $X$ is perfectly normal. $\blacksquare$
