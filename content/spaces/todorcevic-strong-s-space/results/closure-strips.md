---
name: Comparing the two finite-power closures
status: lean
lean: TopologyByExample.TodorcevicStrongS.Space.closure_difference_bounded_strips
order: 7
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

For finite $r\geq1$ and $D\subseteq\omega_1^r$, let $\operatorname{cl}_0D$ denote the inverse image of the closure of its coded image in ordinary Baire space, and let $\operatorname{cl}D$ denote closure in the constructed product topology. There is $a<\omega_1$ such that
$$\operatorname{cl}_0D\setminus\operatorname{cl}D
\subseteq\bigcup_{i<r}\{x:x_i\leq a\}.$$

## Proof

Suppose the difference were cofinal in all coordinates. Each of its points has a product neighbourhood $\prod_{i<r}B(x_i,n)$ disjoint from $D$, using a common depth $n$. Partition by one such depth. A countable cover of a cofinal tuple set has a cofinal member, so some fixed $n$ works on a cofinal family $F$ in the difference. The [cofinal meeting theorem](cofinal-meeting.md) gives $d\in D$ and $y\in F$ with $d_i\in H_{y_i}\subseteq C_{y_i}$ and matching prefixes of length $n$. Then $d\in\prod_{i<r}B(y_i,n)$, a contradiction. Noncofinality is exactly the stated finite union of bounded coordinate strips. $\blacksquare$
