---
value: true
status: lean
lean: TopologyByExample.DescendingCircles.lc
---
At each point other than $p$, the smallest open neighbourhood has a
least point. It contracts to that point by leaving each point fixed
until the final instant.

At $p$, use the [basic neighbourhoods](index.md) $N_n$. For each $n$,
define two maps $s,t:N_{n+1}\to N_n$ by
$$
s(r_k)=r_{k-1},\qquad t(r_k)=c_k,
$$
fixing all other points. Both maps preserve the order. They are
continuous away from $p$ since the other points have open principal
upper sets. At $p$, the shift $s$ sends sufficiently late tails into
any prescribed neighbourhood, while $t$ sends the entire domain into
the upper set of $p$.

If $j$ is the inclusion, then $s\le j$, $s\le t$ and
$\operatorname{const}_p\le t$ pointwise in the
[specialisation order](t0.md). Each such pair is homotopic by
keeping the larger map until the final instant and then taking the
smaller one. Concatenating these homotopies, reversing the middle
one, contracts $N_{n+1}$ inside $N_n$. $\blacksquare$
