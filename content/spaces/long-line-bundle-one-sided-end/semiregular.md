---
value: true
status: lean
lean: TopologyByExample.LongLineBundleOneSidedEnd.semiregularSpace
---
We show that every neighbourhood $U$ of a point $x$ contains the interior of the closure of an open neighbourhood of $x$. This is an equivalent form of [semiregularity](../../properties/semiregular.md).

Let $x\in H$. Since $H$ is [locally compact and Hausdorff](../long-line-bundle-end/results/compact-sets.md), there is a compact neighbourhood $K\subseteq U$ of $x$ in $H$. It is closed in $X$, because the points at infinity have neighbourhoods that miss it. So the closure of the interior of $K$ is contained in $K$ and hence in $U$.

Now let $x=\infty$. There is a compact set $K\subseteq H$ with $H^+\setminus K\subseteq U$, and there is a compact set $K'$ that contains $K$ in its interior. Let $V=\{\infty\}\cup H^+\setminus K'$. The closure of $V$ contains no point of the interior of $K'$ and hence no point of $K$. A point of $H$ in the interior of the closure of $V$ is in the interior of the closure of $H^+$ in $H$, and this interior is $H^+$. So the interior of the closure of $V$ is contained in $\{\infty\}\cup H^+\setminus K$. $\blacksquare$
