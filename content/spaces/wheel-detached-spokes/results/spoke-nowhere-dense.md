---
name: Each spoke is nowhere dense
status: lean
lean: TopologyByExample.WheelDetachedSpokes.isNowhereDense_spoke
order: 1
---
## Statement

For every $n$, the spoke $A_n$ is a nowhere dense subset of $W$.

## Proof

The spoke $A_n$ is the image of $[2^{-(n + 1)}, 1]$ under the continuous map $t \mapsto t u_n$, so it
is compact, hence closed in the plane and in $W$. So it suffices to show that it has empty interior
in $W$: that every point $t u_n$ of $A_n$ is a limit of points of $W \setminus A_n$.

*Two spokes are disjoint.* If $t u_m = s u_n$ with $s, t > 0$, then $t = s$, comparing distances to
the origin, so $u_m = u_n$ and $m = n$.

*The points $u_m$ approach $u_n$ with $m$ arbitrarily large.* Let $\delta > 0$ and $N \in \mathbb{N}$.
The rationals $q_n + 1/k$, for the integers $k > 2/\delta$, are infinitely many distinct rationals
within $\delta/2$ of $q_n$, so one of them is $q_m$ with $m > N$. For $0 \le t \le 1$ each coordinate
of $t u_m - t u_n$ is then at most $|q_m - q_n|$ in absolute value, since cosine and sine change by at
most the change in their argument; so the distance from $t u_m$ to $t u_n$ is at most
$\sqrt2\,|q_m - q_n| < \delta$.

Now let $t u_n \in A_n$ and $\delta > 0$. Choose $m > n$ as above. Then
$2^{-(m + 1)} \le 2^{-(n + 1)} \le t$, so $t u_m \in A_m$; it lies within $\delta$ of $t u_n$; and it is
not in $A_n$, since $m \ne n$. $\blacksquare$
