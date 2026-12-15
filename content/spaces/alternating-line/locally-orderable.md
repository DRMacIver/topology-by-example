---
value: false
status: lean
lean: TopologyByExample.AlternatingLine.not_locallyOrderable
references:
  - {source: pikul-2020-locally-ordered, locator: "Example 2.5, pp. 117–118"}
---
Suppose a neighbourhood $Y$ of $0$ carries a linear order $\prec$
inducing its topology. Choose $\delta>0$ with
$X\cap(-\delta,\delta)\subseteq Y$ and a point $a\in(-\delta,0)$.
Reversing the order if necessary, assume $a\prec 0$. The ordinary
interval $[a,0]$ is connected, hence order convex in $Y$.
Choose an order-convex open neighbourhood $W$ of $0$ in $Y$ lying
in $(-\delta,\delta)$ and above $a$ in the new order. Every positive
real number in $W$ must then lie above $0$ in that order.

Each $a_n$ is isolated, since $(7a_n/8,3a_n/2)$ meets $X$ only at
$a_n$. Choose such a point $s\in W$. Since the midpoints of the
positive intervals converge to $0$, one of them, say $z$, belongs
to $W$ with $0\prec z\prec s$. Only finitely many isolated points
$a_n$ lie between $z$ and $s$ inclusive in the new order, again by
convergence to $0$. Let $t$ be the first of these. Being isolated
with a point below it, $t$ has an immediate predecessor $p$. Then
$z\preceq p\prec t$, so $p\in W$ and $p$ is neither $0$ nor one of
the $a_n$.

Thus $p$ is interior to an ordinary real interval in $Y$. The
open ray below $t$ contains an ordinary interval around $p$,
yet has $p$ as its greatest element. Take two points of that
interval, one on either side of $p$ in the usual order. Both lie
below $p$ in the new order. The greater of them in the new order
must belong to the ordinary closed interval joining the other to
$p$, by connectedness. This contradicts their positions on opposite
sides of $p$. $\blacksquare$
