---
name: Butterfly wings in the Stone–Čech remainder under CH
kind: general
concerns: {properties: [normal]}
status: lean
lean: TopologyByExample.StoneCechRemainder.exists_butterfly_of_ch
axioms: [ch]
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). For every point $p$ of the [Stone–Čech remainder](../spaces/stone-cech-remainder/index.md) $\mathbb{N}^* = \beta\mathbb{N} \setminus \mathbb{N}$, there exist disjoint open sets $U, V \subseteq \mathbb{N}^*$ such that
$$U \cup V = \mathbb{N}^* \setminus \{p\} \qquad\text{and}\qquad p \in \overline{U} \cap \overline{V}.$$

## Proof

For each $A \subseteq \mathbb{N}$, write $A^*$ for the basic clopen set of free ultrafilters containing $A$. Then $A^*$ is nonempty if and only if $A$ is infinite, $A^* \cap B^* = \emptyset$ if and only if $A \cap B$ is finite, and $A \subseteq^* B$ (meaning $A \setminus B$ is finite) implies $A^* \subseteq B^*$.

*Countable intersections.* Suppose $A_n \in p$ for every $n \in \mathbb{N}$. Each finite intersection $\bigcap_{k \le n} A_k$ belongs to the free ultrafilter $p$ and is therefore infinite, so we may choose $a_n \in \bigcap_{k \le n} A_k$ with $a_n > n$. The infinite set $S = \{a_n : n \in \mathbb{N}\}$ satisfies $S \setminus A_n \subseteq \{a_0, \dots, a_{n-1}\}$, so $S \subseteq^* A_n$ for every $n$. Partition $S$ into two infinite pieces; at least one piece does not belong to $p$. Partition that piece into two disjoint infinite sets $E$ and $F$. Then $E^*$ and $F^*$ are nonempty, disjoint, omit $p$, and are contained in $A_n^*$ for every $n$.

*Countable separation.* Suppose $(A_n)_{n \in \mathbb{N}}$ and $(B_n)_{n \in \mathbb{N}}$ are sequences of subsets of $\mathbb{N}$ such that $A_n \cap B_m$ is finite for all $n, m \in \mathbb{N}$. Set
$$C = \bigcup_{n \in \mathbb{N}} \left(A_n \setminus \bigcup_{k \le n} B_k\right).$$
For each $n$, we have $A_n \setminus C \subseteq \bigcup_{k \le n} (A_n \cap B_k)$, which is finite, so $A_n^* \subseteq C^*$. For each $m$, we have $B_m \cap C \subseteq \bigcup_{n < m} (A_n \cap B_m)$, which is also finite, so $B_m^* \cap C^* = \emptyset$.

*Construction of the wings.* Because $|\mathcal{P}(\mathbb{N})| = \mathfrak{c} = \aleph_1$ under the continuum hypothesis, we may enumerate the nonempty collection $\{A \subseteq \mathbb{N} : A \in p\}$ as $(N_\alpha)_{\alpha < \omega_1}$ (repeating entries if needed), so that $(N_\alpha^*)_{\alpha < \omega_1}$ lists all basic clopen neighbourhoods of $p$.

By transfinite recursion on $\alpha < \omega_1$, we construct pairs of subsets $L_\alpha, R_\alpha \subseteq \mathbb{N}$ such that $p \notin L_\alpha^* \cup R_\alpha^*$, $L_\alpha^* \cap R_\beta^* = \emptyset$ and $L_\beta^* \cap R_\alpha^* = \emptyset$ for all $\beta \le \alpha$, $\mathbb{N}^* \setminus N_\alpha^* \subseteq L_\alpha^* \cup R_\alpha^*$, and both $L_\alpha^*$ and $R_\alpha^*$ meet $N_\alpha^*$.

At stage $\alpha$, there are only countably many earlier indices $\beta < \alpha$; pad the families $\{L_\beta : \beta < \alpha\}$ and $\{R_\beta : \beta < \alpha\}$ with $\emptyset$ if they are empty or finite to obtain sequences $(A_n)$ and $(B_n)$. Since $p \notin L_\beta^* \cup R_\beta^*$, each set $\mathbb{N} \setminus L_\beta$ and $\mathbb{N} \setminus R_\beta$ belongs to $p$, together with $N_\alpha$. The countable-intersection step yields disjoint infinite sets $E, F \subseteq \mathbb{N}$ such that $E^*$ and $F^*$ are nonempty, omit $p$, lie in $N_\alpha^*$, and miss every $L_\beta^*$ and $R_\beta^*$ ($\beta < \alpha$). The countable-separation step gives $C \subseteq \mathbb{N}$ such that $C^*$ contains every $L_\beta^*$ and misses every $R_\beta^*$ ($\beta < \alpha$).

Put
$$L_\alpha = (C \setminus N_\alpha) \cup E \qquad\text{and}\qquad R_\alpha = ((\mathbb{N} \setminus C) \setminus N_\alpha) \cup F.$$
Then $L_\alpha^* = (C^* \setminus N_\alpha^*) \cup E^*$ and $R_\alpha^* = ((\mathbb{N}^* \setminus C^*) \setminus N_\alpha^*) \cup F^*$. Neither contains $p$, they are disjoint from each other and from all earlier pieces of the opposite wing, their union covers $\mathbb{N}^* \setminus N_\alpha^*$, and they meet $N_\alpha^*$ in $E^*$ and $F^*$, respectively.

Set $U = \bigcup_{\alpha < \omega_1} L_\alpha^*$ and $V = \bigcup_{\alpha < \omega_1} R_\alpha^*$. Both are open, disjoint, and omit $p$. Every point $q \in \mathbb{N}^* \setminus \{p\}$ is separated from $p$ by some basic neighbourhood $N_\alpha^*$ of $p$, whence $q \in \mathbb{N}^* \setminus N_\alpha^* \subseteq L_\alpha^* \cup R_\alpha^* \subseteq U \cup V$. Finally, every basic neighbourhood $N_\alpha^*$ of $p$ meets $U$ in $E^*$ and $V$ in $F^*$, so $p \in \overline{U} \cap \overline{V}$. $\blacksquare$
