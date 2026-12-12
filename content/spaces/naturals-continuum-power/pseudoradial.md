---
value: false
status: lean
lean: TopologyByExample.RadialMore.power
---
Let $D$ be the [Arens–Fort space](../arens-fort-space/index.md)
with special point $p$. The point $p$ is nonisolated, but
[no sequence avoiding it converges to it](../arens-fort-space/sequential.md).
Choose an injection $c:D\to\mathbb N$. Since $D$ is countable,
we can index all its subsets by $U_t$ for $t\in I$. Define
$f:D\to\mathbb N^I$ by
$$
f(x)(t)=
\begin{cases}
c(x)+1 & \text{if } U_t \text{ is a neighbourhood of } p
                   \text{ and } x\notin U_t,\\
0 & \text{otherwise}.
\end{cases}
$$
Every coordinate vanishes on some neighbourhood of $p$, so $f$ is
continuous at $p$. Hence the zero function $f(p)$ belongs to the
closure of $A=f(D\setminus\{p\})$. It does not belong to $A$, since
for each $x\ne p$ the neighbourhood $D\setminus\{x\}$ gives a nonzero
coordinate of $f(x)$.

If $f(x_n)$ in $A$ converges, its limit cannot be zero, since this
would force $x_n$ eventually into every neighbourhood of $p$. At any
nonzero coordinate of the limit the values eventually agree, so the
injectivity of $c$ makes $x_n$ eventually constant. Thus $A$ contains
all its sequential limits.

Finally, a convergent transfinite sequence in a countable set has
the same limit as some ordinary sequence in that set. Indeed, if
the index order has a countable cofinal subset, take a nondecreasing
cofinal sequence of indices. Otherwise some value occurs cofinally,
since countably many bounded sets cannot cover the index order.
The constant sequence at that value then converges to the same limit.
Thus $A$ is radially closed but not closed. $\blacksquare$
