---
name: Perfect normality of every finite power
status: lean
lean: TopologyByExample.TodorcevicStrongSSpace.perfectlyNormalSpace_finite_power
order: 9
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

Every finite power $X^r$ is perfectly normal.

## Proof

Inductively prove the stronger assertion that every open subset is a countable union of clopen sets. It holds for $r=0$. If $K=X^r\setminus U$ is closed, the [closure comparison](closure-strips.md) puts $U\cap\operatorname{cl}_0K$ inside finitely many bounded coordinate strips. The remaining part $X^r\setminus\operatorname{cl}_0K$ is the inverse image of an open subset of a second-countable zero-dimensional space, and hence is a countable clopen union.

For each bounded coordinate value $\alpha$, enlarge its fibre to the clopen strip $x_i\in C_\alpha$. The space $C_\alpha$ is countable and first countable, so it is second countable; it also has a clopen basis. Every open subset of $X^{r-1}\times C_\alpha$ is a countable union of clopen sets: group its open rectangles by the second factor's countable clopen basis, and apply the inductive assertion to the corresponding open unions in the first factor. The strip is clopen in $X^r$, so these sets remain clopen in the whole power. There are countably many strips, and their open intersections with $U$, together with the ambient open part, cover $U$. This proves the stronger assertion.

Every closed set is now a countable intersection of open sets. To check normality, let $A,B$ be disjoint closed sets. Write their complements as increasing clopen unions $X^r\setminus B=\bigcup_n C_n$ and $X^r\setminus A=\bigcup_n D_n$. The open sets
$$\bigcup_n\left(C_n\setminus\bigcup_{k\leq n}D_k\right)
\quad\text{and}\quad
\bigcup_n\left(D_n\setminus\bigcup_{k\leq n}C_k\right)$$
contain $A$ and $B$, respectively, and are disjoint: membership in terms with indices $n,m$ contradicts one of the exclusions according as $n\leq m$ or $m\leq n$. Thus the power is normal and every closed set is a $G_\delta$. $\blacksquare$
