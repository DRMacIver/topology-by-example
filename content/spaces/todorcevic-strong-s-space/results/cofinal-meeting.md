---
name: Cofinal tuples meet the defining sets
status: lean
lean: TopologyByExample.TodorcevicStrongS.exists_meeting_of_cofinal_closure
order: 6
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

Let $r\geq1$ be finite, and let $D,F\subseteq\omega_1^r$. Suppose that every ordinal is strictly below all coordinates of some member of $F$, and that every tuple $(f_{y_i})_{i<r}$ with $y\in F$ belongs to the closure of $\{(f_{d_i})_{i<r}:d\in D\}$ in the ordinary finite power of Baire space. For every $n$ there are $d\in D$ and $y\in F$ such that
$$d_i\in H_{y_i}\quad\text{and}\quad
f_{d_i}\mathbin{\upharpoonright}n=f_{y_i}\mathbin{\upharpoonright}n
\qquad(i<r).$$

## Proof

Second countability of the ambient product permits replacement of $D$ by a countable subset with the same ambient closure. Choose a countable ordinal $c$ strictly above all its coordinates. A countable partition of a cofinal tuple family has a cofinal part: otherwise countably many bounds, one for each part, would have a common countable bound.

Apply this fact successively to retain a cofinal subfamily on which all coordinates exceed $c$, the inequalities $f_c(k)<f_{y_i}(k)$ hold beyond one fixed coordinate, and all restrictions $q_{y_i}\mathbin{\upharpoonright}c$ are fixed. The last partition is countable by [the ordinal-code result](ordinal-codes.md). The least ordinal coordinate of each tuple determines an eventual least scale function. Thin again to fix its position and a common starting coordinate for these inequalities. Finally fix every prefix up to a depth $M$ beyond these starting coordinates and beyond $n$.

*Simultaneous escape.* The least-coordinate functions on this cofinal subfamily are unbounded: an eventual bound would bound the entire scale, since their indices are cofinal. Some evaluation coordinate is unbounded, and it is at least $M$ because the earlier prefixes are fixed. Choose tuples whose values there tend to infinity. Along a free ultrafilter on this sequence, each coordinate function has a least evaluation coordinate $m_i$ whose values tend to infinity. Such a coordinate exists because its values at the already chosen evaluation dominate the least-coordinate values. At each earlier evaluation, the ultrafilter chooses a single natural value: failure to tend to infinity gives a finite range on an ultrafilter member, and one of its finitely many fibres belongs to the ultrafilter. The earlier values therefore specify a prefix $t_i$ of length $m_i$. Finite intersections in the ultrafilter show that, for arbitrarily large $R$, some retained tuple has prefixes $t_i$ and values greater than $R$ at all coordinates $m_i$. The fixed depth-$M$ prefixes ensure $m_i\geq M$.

The ambient closure assumption now supplies $d\in D$ with prefixes $t_i$. Choose $N$ beyond which every $f_{d_i}$ is below $f_c$, and then choose an escaping tuple $y$ with its values at $m_i$ larger than $f_c(N)$ and every fixed code $q_{y_i}(d_i)$. If $m_i<N$, monotonicity gives $f_{d_i}(m_i)\leq f_{d_i}(N)<f_c(N)<f_{y_i}(m_i)$. If $m_i\geq N$, the uniform eventual inequalities give $f_{d_i}(m_i)<f_c(m_i)<f_{y_i}(m_i)$. Thus $\Delta(f_{d_i},f_{y_i})=m_i$. The chosen code bound proves $d_i\in H_{y_i}$, and agreement through depth $M\geq n$ proves the prefix assertion. $\blacksquare$
