---
name: Two complementary enumerations escaping a bound
kind: general
status: lean
lean: TopologyByExample.ScaleSets.exists_complement_escape
references:
- source: tsaban-2017-selection
  locator: Lemma 5.4
---
## Statement

For every function $s : \mathbb{N} \to \mathbb{N}$, there is an infinite coinfinite subset $a \subseteq \mathbb{N}$ such that neither the increasing enumeration of $a$ nor the increasing enumeration of $\mathbb{N} \setminus a$ is [eventually bounded above by](bounding-dominating-splitting-numbers.md) $s$.

## Proof

Define a strictly increasing sequence $(m_n)_{n \in \mathbb{N}}$ in $\mathbb{N}$ recursively by $m_0 = 0$ and
$$m_{n+1} = \max\{m_n + 1, s(m_n) + 1\}.$$
Because $m_0 = 0$ and $m_{n+1} \ge m_n + 1$, the nonempty intervals $[m_n, m_{n+1})$ partition $\mathbb{N}$ and $m_n \to \infty$. Let
$$a = \bigcup_{n \in \mathbb{N}} [m_{2n}, m_{2n+1}), \qquad \mathbb{N} \setminus a = \bigcup_{n \in \mathbb{N}} [m_{2n+1}, m_{2n+2}).$$
Both $a$ and $\mathbb{N} \setminus a$ are infinite because each interval $[m_k, m_{k+1})$ is nonempty.

If an infinite subset $A \subseteq \mathbb{N}$ misses an interval $[L, R)$ with $L \le R$, then its increasing enumeration $e_A : \mathbb{N} \to \mathbb{N}$ satisfies $e_A(L) \ge R$: every element of $A$ below $R$ is strictly less than $L$, so $A$ has at most $L$ elements below $R$, whereas $e_A(0) < e_A(1) < \dots < e_A(L)$ are $L + 1$ elements of $A$.

The set $a$ misses each odd interval $[m_{2n+1}, m_{2n+2})$, so
$$e_a(m_{2n+1}) \ge m_{2n+2} > s(m_{2n+1})$$
for every $n \in \mathbb{N}$. Because $m_{2n+1} \to \infty$, $e_a$ is not eventually bounded above by $s$. Similarly, $\mathbb{N} \setminus a$ misses each even interval $[m_{2n}, m_{2n+1})$, so
$$e_{\mathbb{N} \setminus a}(m_{2n}) \ge m_{2n+1} > s(m_{2n})$$
for every $n \in \mathbb{N}$, and $e_{\mathbb{N} \setminus a}$ is not eventually bounded above by $s$ either. $\blacksquare$
