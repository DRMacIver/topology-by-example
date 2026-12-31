---
value: true
status: lean
lean: TopologyByExample.RudinDiagonal.countably_paracompact
---
## Proof

Use the [criterion for decreasing projected closed sets](../../theorems/decreasing-projected-closed-sets.md)
with the continuous collapse $p:M\to J\times\mathbb R$. The domain is
[regular](normal-hausdorff.md) and the target is metrizable. Let $(F_n)$
be a decreasing sequence of closed sets with empty intersection.
Write $L_n=D(F_n\cap B)$ and $U_n=D(F_n\cap A)$.

*The common lower trace.* Suppose $T=\bigcap_n L_n$ is uncountable.
Enumerate a countable base of $J$ as $(V_n)$. Choose $d_n\in F_n\cap B$
with abscissa in $V_n$ whenever $V_n$ meets $T$. This is possible by
the definition of $L_n$. If $V_n$ misses $T$, take any $d_n\in F_n\cap B$,
which is nonempty since $T\ne\varnothing$. Thus $D(\{d_n:n\in\mathbb N\})$
contains $T$.

Use $(d_n)$ twice as a lower requirement. Its selected points have
distinct abscissae and converge in the chart to a lower point. For
each $m$, only finitely many selected points can belong to
$\{d_0,\ldots,d_{m-1}\}$. All the others lie in $F_m$. The limit
therefore belongs to every $F_m$, a contradiction.

*The projected closures.* A lower point of
$p^{-1}(\bigcap_n\overline{p(F_n)})$ has abscissa in
$$
T\cup\bigcup_n(U_n\setminus L_n).
$$
This set is countable by the preceding argument and the
[upper trace estimate](normal-hausdorff.md). The inverse image is
closed and lies in the upper chart together with countably many charts
over these abscissae. It is Lindelöf. The criterion now gives countable
metacompactness, and
[normality upgrades this to countable paracompactness](../../theorems/normal-countably-metacompact-implies-countably-paracompact.md). $\blacksquare$
