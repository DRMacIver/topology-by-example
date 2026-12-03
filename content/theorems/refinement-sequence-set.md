---
name: A convergent countable set with dense complement
kind: general
status: lean
lean: TopologyByExample.exists_refinement_sequence_set
concerns:
  properties: [first-countable, baire, t2]
---
## Statement

Let $X$ be a [first-countable](../properties/first-countable.md)
[Hausdorff](../properties/t2.md) [Baire](../properties/baire.md) space without
isolated points. For every $p \in X$, there is a countable subset
$K \subseteq X$ such that $p \notin K$, $p \in \overline{K}$, $K \cup \{p\}$
is closed, and $X \setminus K$ is dense in $X$.

## Proof

Because $p$ is not isolated, $p \in \overline{X \setminus \{p\}}$. Since $X$ is
first countable, there is a sequence $(x_n)_{n \in \mathbb{N}}$ in
$X \setminus \{p\}$ converging to $p$. Set $K = \{x_n : n \in \mathbb{N}\}$;
then $K$ is countable, $p \notin K$, and $p \in \overline{K}$.

Every open cover of $K \cup \{p\}$ has a member containing $p$, which contains
$x_n$ for all sufficiently large $n$ and leaves only finitely many points
uncovered; hence $K \cup \{p\}$ is compact, and therefore closed in the
Hausdorff space $X$.

For each $n \in \mathbb{N}$, the complement $X \setminus \{x_n\}$ is open
because $X$ is Hausdorff (hence T₁) and dense because $x_n$ is not isolated.
Because $X$ is a Baire space, the countable intersection
$X \setminus K = \bigcap_{n \in \mathbb{N}} (X \setminus \{x_n\})$ is dense in
$X$. $\blacksquare$
