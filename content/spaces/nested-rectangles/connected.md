---
value: false
status: lean
lean: TopologyByExample.NestedRectangles.not_preconnectedSpace
---
We show that $R_1$ is open and closed in $N$. Since $R_1$ contains $(1/2, 0)$ and $N$ contains
$(1, 0) \notin R_1$, it follows that $N$ is not connected.

Let $(x, y) \in N$ with $|x| < 2/3$ and $|y| < 2$. It does not lie on $L_1$ or $L_2$. If it lies
on a vertical side of $R_k$, then $|x| = k/(k + 1) < 2/3$, so $k = 1$, and $|x| = 1/2$,
$|y| \le 1$. If it lies on a horizontal side of $R_k$, then $|y| = k < 2$, so $k = 1$, and
$|y| = 1$, $|x| \le 1/2$. In either case it lies on $R_1$. Every point of $R_1$ satisfies
$|x| \le 1/2$ and $|y| \le 1$. Hence
$$R_1 = \{(x, y) \in N : |x| < 2/3,\ |y| < 2\} = \{(x, y) \in N : |x| \le 1/2,\ |y| \le 1\},$$
which is open in $N$ by the first description and closed by the second. $\blacksquare$
