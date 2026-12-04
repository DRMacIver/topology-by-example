---
name: KC spaces have unique sequential limits
kind: implication
hypotheses: [kc-space]
conclusion: unique-sequential-limits
status: lean
lean: TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace
---
## Statement

Every [KC](../properties/kc-space.md) space has
[unique sequential limits](../properties/unique-sequential-limits.md).

## Proof

Let $(x_n)_{n \in \mathbb{N}}$ be a sequence in a KC space $X$ converging to both
$x$ and $y$, and suppose for contradiction that $x \neq y$. Since $\{y\}$ is
compact and hence closed, its complement $X \setminus \{y\}$ is an open
neighbourhood of $x$, so there exists $N$ such that $x_n \neq y$ for all
$n \ge N$. The set $K = \{x\} \cup \{x_n : n \ge N\}$ is compact: any open cover
has a member containing $x$, which contains all but finitely many terms of the
tail $\{x_n : n \ge N\}$. Because $X$ is KC, $K$ is closed, so $X \setminus K$ is
an open neighbourhood of $y$ containing no term $x_n$ with $n \ge N$, contradicting
that $x_n \to y$. $\blacksquare$
