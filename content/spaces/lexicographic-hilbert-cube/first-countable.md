---
value: true
status: lean
lean: TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
---
Fix $a \in K$, and let $D = \mathbb{Q} \cap [0, 1]$ be a countable dense subset of $[0, 1]$. For each $n \in \mathbb{N}$ and $t \in D$, let $z^{(n, t)} \in K$ be the sequence that agrees with $a$ on indices $k < n$, equals $t$ at index $n$, and equals $0$ for all $k > n$. The set $C = \{z^{(n, t)} : n \in \mathbb{N},\ t \in D\}$ is countable.

Given any $y < a$, let $n$ be their first differing coordinate, so $y_n < a_n$. Choosing $t \in D$ with $y_n < t < a_n$ gives $z^{(n, t)} \in C$ with $y < z^{(n, t)} < a$. Thus $C \cap \{s \in K : s < a\}$ is a countable cofinal subset of $\{s \in K : s < a\}$. By the same construction, given any $y > a$ with first differing coordinate $n$, choosing $t \in D$ with $a_n < t < y_n$ gives $z^{(n, t)} \in C$ with $a < z^{(n, t)} < y$, so $C \cap \{s \in K : s > a\}$ is a countable coinitial subset of $\{s \in K : s > a\}$.

By the [criterion for first countability of linearly ordered spaces](../../theorems/first-countable-linear-order-criterion.md), $K$ is first countable. $\blacksquare$
