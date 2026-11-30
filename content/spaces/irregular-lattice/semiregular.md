---
value: false
status: lean
lean: TopologyByExample.IrregularLattice.not_semiregularSpace
---
We show that no regular open set $W$ satisfies $(0, 0) \in W \subseteq V_1$; then the regular open
sets do not form a base, and the space is not
[semiregular](../../properties/semiregular.md).

Let $W$ be open with $(0, 0) \in W$. Then $W \supseteq V_N$ for some $N$. We show that the point
$(N, 0)$ lies in the interior of $\overline{W}$, by showing $U_{N,N} \subseteq \overline{W}$. Each
point $(N, k)$ with $k \ge N$ lies in $V_N \subseteq W$. The point $(N, 0)$ lies in $\overline{W}$,
since each of its basic neighbourhoods $U_{N,M}$ contains the point $(N, k)$ with
$k = \max(M, N)$, which lies in $W$. So the open set $U_{N,N}$ lies in $\overline{W}$, and
$(N, 0) \in \operatorname{int} \overline{W}$.

If $W$ were regular open, then $(N, 0) \in \operatorname{int} \overline{W} = W \subseteq V_1$,
but $V_1$ contains no point of the axis other than the corner. $\blacksquare$
