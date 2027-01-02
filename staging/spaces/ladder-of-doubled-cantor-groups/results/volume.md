---
name: Homeomorphisms do not shrink compact open sets
order: 3
status: lean
lean: TopologyByExample.RigidLadder.volume
---
## Statement

For a subset $E$ of $S$ let $|E|$ be the [measure](../../cantor-group-with-rigid-subgroup-doubled/results/measure.md) of its projection. For an open and closed set $C\subseteq Z$ put
$$
\operatorname{vol}(C)=\sum_{\alpha<\omega_1}|C\cap S_\alpha|\in[0,\infty],
$$
where $S_\alpha$ is identified with $S$.

1. If $C$ is compact and open, then $\operatorname{vol}(C)<\infty$.
2. If $C$ is open and closed and $h$ is a homeomorphism of $Z$, then $\operatorname{vol}(h(C))=\operatorname{vol}(C)$.
3. If $C$ is compact and open and $h$ is a homeomorphism with $h(C)\subseteq C$, then $h(C)=C$.

Consequently $Z$ has a [compact-open topological homeomorphism group](../compact-open-homeo-group.md).

## Proof

We use the sets $E_{\delta,m}$ and the facts in the theorem on the [topology](topology.md). The measure is additive in the following sense: if $D\subseteq S$ is open and closed and $E$ is disjoint from $D$, then $|D\cup E|=|D|+|E|$. It is also subadditive, and it is positive on nonempty open sets.

*Statement 1.* The set $C$ is covered by finitely many sets $S_\alpha$ and $E_{\delta,0}$. We have $\operatorname{vol}(S_\alpha)=1$. The sections of $E_{\delta,0}$ are copies of the disjoint sets $A_n$, so $\operatorname{vol}(E_{\delta,0})=\sum_n|A_n|\le1$. Since $\operatorname{vol}$ is monotone and subadditive, $\operatorname{vol}(C)$ is finite.

*Statement 2.* For countable ordinals $\alpha$ and $\beta$ let $C_{\alpha\beta}=C\cap S_\alpha\cap h^{-1}(S_\beta)$. This set is open and closed. We show first that
$$
|C\cap S_\alpha|=\sum_{\beta<\omega_1}|C_{\alpha\beta}| . \tag{1}
$$
The sets $C_{\alpha\beta}$ with $\beta<\omega_1$ are disjoint subsets of $C\cap S_\alpha$. By additivity the sum of finitely many of the numbers $|C_{\alpha\beta}|$ is at most $|C\cap S_\alpha|$. Conversely, let $R$ be the set of the points of $C\cap S_\alpha$ that belong to none of the sets $C_{\alpha\beta}$. The homeomorphism $h$ maps $R$ into the set of the points $z_\delta$ in the compact set $h(C\cap S_\alpha)$. So $R$ is
finite. Let $\varepsilon>0$. The cylinders of length $k$ are open and closed and have measure $2^{-k}$. So each point has open and closed neighbourhoods in $S_\alpha$ of arbitrarily small measure. Hence there is an open and closed set $V\subseteq S_\alpha$ with $R\subseteq V$ and $|V|<\varepsilon$. The compact set $(C\cap S_\alpha)\setminus V$ is covered by finitely many sets $C_{\alpha\beta}$. Therefore $|C\cap S_\alpha|\le\sum_\beta|C_{\alpha\beta}|+\varepsilon$. This proves (1).

The map $h$ restricts to a continuous injection from the open and closed subset $C_{\alpha\beta}$ of $S_\alpha$ into $S_\beta$. By the theorem on the [measure](../../cantor-group-with-rigid-subgroup-doubled/results/measure.md) we have $|C_{\alpha\beta}|\le|h(C_{\alpha\beta})|$. The same argument for $h^{-1}$ gives equality. Moreover $h(C_{\alpha\beta})=h(C)\cap S_\beta\cap h(S_\alpha)$. So (1) for $h(C)$ and $h^{-1}$ gives
$$
\operatorname{vol}(C)=\sum_\alpha\sum_\beta|C_{\alpha\beta}|=\sum_\beta\sum_\alpha|h(C_{\alpha\beta})|=\sum_\beta|h(C)\cap S_\beta|=\operatorname{vol}(h(C)).
$$

*Statement 3.* The set $D=C\setminus h(C)$ is open and closed. By additivity $\operatorname{vol}(C)=\operatorname{vol}(h(C))+\operatorname{vol}(D)$. By statements 1 and 2 we get $\operatorname{vol}(D)=0$. So $D\cap S_\alpha=\varnothing$ for all $\alpha$. If $D$ contained a point $z_\delta$, then it would contain some $E_{\delta,m}$, and this set meets a copy of $S$. So $D=\varnothing$.

*The consequence.* The space $Z$ is [locally compact](../locally-compact.md), [zero-dimensional](../zero-dimensional.md) and [Hausdorff](../t2.md). So the claim follows from statement 3 and the theorem on [homeomorphisms that do not shrink compact open sets](../../../theorems/compact-open-sets-not-shrunk.md). $\blacksquare$
