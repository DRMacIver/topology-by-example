---
value: true
status: lean
lean: TopologyByExample.KhalimskyOmegaOne.countablyCompactSpace
---
We show that every sequence $(u_n)_{n \in \mathbb{N}}$ in $X$ has a cluster point.

- *Case $\{n \in \mathbb{N} : u_n = \omega_1\}$ is infinite.* Then $\omega_1$ lies in every neighbourhood of $\omega_1$, so $u_n$ visits every neighbourhood of $\omega_1$ infinitely often, making $\omega_1$ a cluster point.
- *Case $\{n \in \mathbb{N} : u_n = \omega_1\}$ is finite.* Choose $N \in \mathbb{N}$ such that $u_n \in \omega_1$ for all $n \ge N$. Because every countable subset of $\omega_1$ is bounded above, the set
  $$A = \{\alpha \in \omega_1 : \{n \in \mathbb{N} : u_n \in \omega_1 \text{ and } u_n \le \alpha\} \text{ is infinite}\}$$
  is nonempty (any upper bound $M \in \omega_1$ of $\{u_n : n \ge N\}$ belongs to $A$). Let $\alpha_0$ be the least element of $A$.
  - If $\{n \in \mathbb{N} : u_n = \alpha_0\}$ is infinite, then $\alpha_0$ is a cluster point of $(u_n)$.
  - Otherwise, $\{n \in \mathbb{N} : u_n < \alpha_0\}$ is infinite. This forces $\alpha_0$ to be a nonzero limit ordinal: $\alpha_0$ cannot be $0$ (no ordinal lies below $0$), and $\alpha_0$ cannot be a successor $\beta + 1$ (since $u_n < \beta + 1$ is equivalent to $u_n \le \beta$, which would place $\beta \in A$ below $\alpha_0$). Now let $O \subseteq X$ be an open neighbourhood of $\alpha_0$. Since $\alpha_0$ is a nonzero limit ordinal (hence even), there is $\beta < \alpha_0$ such that $\{\gamma \in \omega_1 : \beta < \gamma < \alpha_0\} \subseteq O$. By minimality of $\alpha_0$, $\beta \notin A$, so $\{n \in \mathbb{N} : u_n \le \beta\}$ is finite. Since $\{n \in \mathbb{N} : u_n < \alpha_0\}$ is infinite, $\{n \in \mathbb{N} : \beta < u_n < \alpha_0\}$ is infinite, and every such $n$ satisfies $u_n \in O$. Hence $\alpha_0$ is a cluster point of $(u_n)$.

Every sequence in $X$ has a cluster point, so $X$ is countably compact. $\blacksquare$

Since [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md) and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md), $X$ is countably paracompact and countably metacompact.
