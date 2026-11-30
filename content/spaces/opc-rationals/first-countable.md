---
value: false
status: lean
lean: TopologyByExample.OpcRationals.not_firstCountableTopology
---
We show that $\infty$ has no countable neighbourhood base. Suppose that
$N_0, N_1, \dots$ is one. Each $N_n$ contains an open set containing $\infty$,
so $N_n \supseteq \{\infty\} \cup (\mathbb{Q} \setminus K_n)$ for a compact set
$K_n \subseteq \mathbb{Q}$.

Since [every compact subset of $\mathbb{Q}$ has empty interior](../rationals/results/compact-sets-have-empty-interior.md),
the open set $(-1/(n+1), 1/(n+1)) \cap \mathbb{Q}$ does not lie in $K_n$;
choose a rational $x_n$ in it with $x_n \notin K_n$. Then $x_n \to 0$, so
$S = \{0\} \cup \{x_n : n \in \mathbb{N}\}$ is compact: a member of an open
cover of $S$ that contains $0$ contains all but finitely many of the $x_n$.
Hence $W = \{\infty\} \cup (\mathbb{Q} \setminus S)$ is a neighbourhood of
$\infty$, and $N_n \subseteq W$ for some $n$. But
$x_n \in \mathbb{Q} \setminus K_n \subseteq N_n \subseteq W$, whereas
$x_n \in S$, so $x_n \notin W$. This contradiction shows that $X^*$ is not
first countable. $\blacksquare$

Consequently $X^*$ is not second countable, since
[second countable spaces are first countable](../../theorems/second-countable-implies-first-countable.md).
