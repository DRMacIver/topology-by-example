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

For every function $s:\mathbb N\to\mathbb N$, there is an infinite coinfinite set $a\subseteq\mathbb N$ such that neither the increasing enumeration of $a$ nor the increasing enumeration of $\mathbb N\setminus a$ is [eventually below](bounding-dominating-splitting-numbers.md) $s$.

## Proof

Define $m_0=0$ and
$$m_{n+1}=\max\{m_n+1,s(m_n)+1\}.$$
Let $a$ be the union of the intervals $[m_{2n},m_{2n+1})$.
Both $a$ and its complement are infinite, because every interval $[m_n,m_{n+1})$ is nonempty.

If an infinite set $A$ misses $[L,R)$, its increasing enumeration has $A(L)\geq R$: there are at most $L$ elements below $L$, and none from $L$ through $R-1$.
Apply this to the odd intervals missed by $a$.
At index $m_{2n+1}$, its enumeration is at least $m_{2n+2}>s(m_{2n+1})$.
These indices are unbounded, so the enumeration is not eventually below $s$.
The complement misses the even intervals, and at index $m_{2n}$ its enumeration is at least $m_{2n+1}>s(m_{2n})$.
Its enumeration also escapes $s$. $\blacksquare$
