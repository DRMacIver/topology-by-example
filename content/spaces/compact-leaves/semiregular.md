---
value: true
status: lean
lean: TopologyByExample.FiniteLeafExtension.semiregular_onePoint
lean_proof: 'TopologyByExample.FiniteLeafExtension.semiregular_onePoint'
---
The argument works for the [private sequence extension](../../operators/finite-leaf-extension.md)
$Y=L(X)$ of any Hausdorff space $X$. Write $\pi:Y\to X$ for the
projection. The space $Y$ is [Hausdorff](../../theorems/finite-leaf-extension-t2.md)
and [semiregular](../../theorems/finite-leaf-extension-basis.md).

*At infinity.* Given a closed compact set $K\subseteq Y$, enlarge it
to $C=\pi^{-1}(\pi(K))$. This is
[compact](../../theorems/finite-leaf-extension-compact.md) and closed
in $Y$, hence closed in $Y^*$. Each original point of $C$ is a limit
of the sequence of isolated points over it, all of which belong to $C$.
Thus $C$ is the closure of its interior in $Y^*$. Its complement is
a regular open neighbourhood of $\infty$ missing $K$.

*At a point $y\in Y$.* If $Y$ is compact it is clopen in $Y^*$,
so its regular open sets remain regular open. Otherwise choose an open
neighbourhood $W$ of $y$ in $Y$ with noncompact complement. Such a
$W$ is given by any member containing $y$ of an open cover of $Y$
with no finite subcover.

Inside $W$ and the prescribed neighbourhood choose a regular open
neighbourhood $B$ of $y$ in $Y$. Since $Y$ is open, the interior
in $Y^*$ of the closure of $B$ meets $Y$ in exactly $B$. If it
contained $\infty$, its complement $Y\setminus B$ would be compact.
This is impossible since $Y\setminus W$ is closed in $Y\setminus B$.
Thus $B$ remains regular open in $Y^*$. $\blacksquare$
