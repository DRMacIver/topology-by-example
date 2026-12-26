---
name: Two directions of neighbourhood membership in finite powers of either factor
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Side.incidences
concerns:
  spaces: [todorcevic-left, todorcevic-right]
  properties: [hereditarily-separable, hereditarily-lindelof]
---
## Statement

Let $Z$ be the [left](../spaces/todorcevic-left/index.md) or [right](../spaces/todorcevic-right/index.md) factor of Todorčević’s pair and $I$ a finite set. For each $\alpha<\omega_1$ take $x_\alpha\in Z^I$ and a neighbourhood $U_\alpha$ of $x_\alpha$ in the product. Then both of the following hold.

- There are $\alpha<\beta<\omega_1$ with $x_\alpha\in U_\beta$.
- There are $\gamma<\delta<\omega_1$ with $x_\delta\in U_\gamma$.

## Proof

Let $d=L$ or $R$ according to the chosen side, and let $c:\omega_1\to\{0,1\}^{\mathbb N}$ be the common injection. For each $\alpha$ choose a basic box around $x_\alpha$ contained in $U_\alpha$. It can be taken to consist of all tuples $y$ such that in each coordinate $i\in I$,
$$
 c(y_i)\in N_{\alpha,i}
 \quad\text{and}\quad
 y_i\preccurlyeq_d (x_\alpha)_i,
$$
where $N_{\alpha,i}$ is a [cylinder](../spaces/cantor-set/index.md) specifying finitely many initial bits of $c((x_\alpha)_i)$.

There are countably many cylinders and only finitely many coordinates. Thus on some unbounded set $S\subseteq\omega_1$ the tuple of cylinders is fixed. Any $x_\alpha$ with $\alpha\in S$ satisfies the cylinder conditions of every box with index in $S$.

By [simultaneous comparison](todorcevic-pair-tuples.md) choose $\alpha<\beta$ in $S$ with $(x_\alpha)_i\preccurlyeq_d(x_\beta)_i$ for all $i$. Then $x_\alpha$ lies in the box at $\beta$, so $x_\alpha\in U_\beta$. Apply the same theorem with the reverse order to get $\gamma<\delta$ in $S$ with $(x_\delta)_i\preccurlyeq_d(x_\gamma)_i$ for all $i$. This gives $x_\delta\in U_\gamma$. $\blacksquare$
