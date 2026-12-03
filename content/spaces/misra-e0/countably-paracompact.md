---
value: false
status: lean
lean: TopologyByExample.MisraE0.not_countablyParacompactSpace
---
## Proof

Partition $\omega_1$ into countably many uncountable sets $A_n$ ($n \in \mathbb{N}$), and for each $n$ let
$$F_n = \left\{c_\alpha : \alpha \in \bigcup_{k \ge n} A_k\right\}.$$
Then $F_0 \supseteq F_1 \supseteq \cdots$ and $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$. Each $F_n$ is closed: a point outside $F_n$ has an open neighbourhood disjoint from $F_n$, namely its own singleton if it is a cell, the row $R_\gamma$ if it is a row point $c_\gamma \notin F_n$, and $A(0)$ or $B(0)$ if it is the apex $a$ or $b$.

Let $G_n \supseteq F_n$ ($n \in \mathbb{N}$) be open sets. Fix $n \in \mathbb{N}$ and an open neighbourhood $U$ of $a$, with threshold $\delta < \omega_1$. Since $A_n$ is uncountable and $\{\alpha : \alpha \le \delta\}$ is countable, there is $\alpha \in A_n$ with $\alpha > \delta$. Then $c_\alpha \in F_n \subseteq G_n$, so both $U$ and $G_n$ contain all but countably many cells $a_{\alpha\beta}$ ($\beta < \omega_1$). Because $\omega_1$ is uncountable, $U$ and $G_n$ share a cell $a_{\alpha\beta}$. Hence $a \in \overline{G_n}$ for every $n$, so $a \in \bigcap_{n \in \mathbb{N}} \overline{G_n}$. This contradicts the [decreasing-closed-set condition for countable paracompactness](../../theorems/countably-paracompact-decreasing-closed-sets.md). $\blacksquare$
