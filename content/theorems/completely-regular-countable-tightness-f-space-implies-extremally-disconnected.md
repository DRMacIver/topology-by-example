---
name: Completely regular countably tight F-spaces are extremally disconnected
kind: implication
hypotheses:
  - completely-regular
  - countable-tightness
  - f-space
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.extremallyDisconnected_of_completelyRegular_countablyTight_fSpace
---
## Statement

Every [completely regular](../properties/completely-regular.md), [countably tight](../properties/countable-tightness.md) [F-space](../properties/f-space.md) is [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

We first show that any two separated subsets $A, B \subseteq X$ (meaning $A \cap \overline{B} = \emptyset$ and $\overline{A} \cap B = \emptyset$) have disjoint closures. Suppose towards a contradiction that $x \in \overline{A} \cap \overline{B}$. By countable tightness, choose countable subsets $C \subseteq A$ and $D \subseteq B$ with $x \in \overline{C} \cap \overline{D}$. Both $C$ and $D$ are nonempty, so enumerate them (with repetitions if finite) as $(a_n)_{n \in \mathbb{N}}$ and $(b_n)_{n \in \mathbb{N}}$.

Since $A \cap \overline{B} = \emptyset$ and $D \subseteq B$, we have $a_n \notin \overline{D}$ for every $n$. By complete regularity, choose continuous functions $\varphi_n : X \to [0, 1]$ with $\varphi_n(a_n) = 0$ and $\varphi_n = 1$ on $\overline{D}$. Similarly, since $b_n \notin \overline{C}$, choose continuous functions $\psi_n : X \to [0, 1]$ with $\psi_n(b_n) = 0$ and $\psi_n = 1$ on $\overline{C}$.

For each $n \in \mathbb{N}$, define continuous nonnegative functions $u_n, v_n : X \to \mathbb{R}$ by
$$u_n(y) = \min\!\Bigl(\max\bigl(\tfrac{1}{2} - \varphi_n(y), 0\bigr),\ \min_{j \le n} \max\bigl(\psi_j(y) - \tfrac{1}{2}, 0\bigr)\Bigr),$$
$$v_n(y) = \min\!\Bigl(\max\bigl(\tfrac{1}{2} - \psi_n(y), 0\bigr),\ \min_{i \le n} \max\bigl(\varphi_i(y) - \tfrac{1}{2}, 0\bigr)\Bigr).$$
Then $u_n(y) \ne 0$ if and only if $\varphi_n(y) < \tfrac{1}{2}$ and $\psi_j(y) > \tfrac{1}{2}$ for all $j \le n$, while $v_n(y) \ne 0$ if and only if $\psi_n(y) < \tfrac{1}{2}$ and $\varphi_i(y) > \tfrac{1}{2}$ for all $i \le n$. Put $U = \bigcup_{n \in \mathbb{N}} \{y : u_n(y) \ne 0\}$ and $V = \bigcup_{n \in \mathbb{N}} \{y : v_n(y) \ne 0\}$. Each countable union of cozero sets is a cozero set (for instance, $\sum_n 2^{-n} \min(u_n, 1)$ has cozero set $U$). Moreover, $U$ and $V$ are disjoint: if $u_m(y) \ne 0$ and $v_n(y) \ne 0$, then $m \le n$ gives $\varphi_m(y) < \tfrac{1}{2} < \varphi_m(y)$ while $n \le m$ gives $\psi_n(y) < \tfrac{1}{2} < \psi_n(y)$. Since $\varphi_n(a_n) = 0$ and $\psi_j(a_n) = 1$ for all $j$, we have $C \subseteq U$, and similarly $D \subseteq V$. Because $X$ is an F-space, $\overline{U} \cap \overline{V} = \emptyset$, contradicting $x \in \overline{C} \cap \overline{D} \subseteq \overline{U} \cap \overline{V}$.

Now let $U \subseteq X$ be open, and set $V = X \setminus \overline{U}$. Then $\overline{U} \cap V = \emptyset$, and $U \cap \overline{V} = \emptyset$ because $U$ is an open set disjoint from $V$. By the claim above, $\overline{U} \cap \overline{V} = \emptyset$. Since $X \setminus \overline{U} = V \subseteq \overline{V}$, it follows that $\overline{U} = X \setminus \overline{V}$, which is open. Hence $X$ is extremally disconnected. $\blacksquare$
