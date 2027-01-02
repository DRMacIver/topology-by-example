---
property: compact-open-homeo-group
value: false
when: [ultrafilter]
status: lean
lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.not_compactOpenHomeoGroup
---
We show that inversion is not continuous at the identity in the [compact-open topology](../../../glossary/compact-open-topology.md).

Every infinite subset of $E$ contains an infinite thin set, as shown in the proof that the space is [not compact](not-compact.md). Together with assertion 1 about [compact sets and homeomorphisms](../results/compact-sets-and-homeomorphisms.md) this shows that $K\cap E$ is finite for every compact $K$. Fix an infinite thin set
$T\subseteq E$. By the same assertion $X\setminus E$ is compact, and $X\setminus T$ is an open set that contains it. So the homeomorphisms $f$ with $f^{-1}(X\setminus E)\subseteq X\setminus T$ would form a neighbourhood of the identity if inversion were continuous. We show that every neighbourhood of the identity contains a homeomorphism
$f$ that does not have this property.

Such a neighbourhood contains all homeomorphisms $f$ with $f(K_i)\subseteq U_i$ for $i=1,\dots,l$, where the $K_i$ are compact, the $U_i$ are open and $K_i\subseteq U_i$. We may assume that the $K_i$ are not empty. Then no $U_i$ is empty, and there are a small set $C$ and a thin set $L$ with
$X\setminus U_i\subseteq C\cup L$ for all $i$. Enlarge $C$ by the finite sets $K_i\cap E$.

*Three points.* By the properties of [the system and the reserved set](../results/system.md) the set $C\cap E$ is finite. So there is $y\in T\setminus C$. The set $T\cup L$ is thin and does not belong to $u$, and $u$ is free and contains $E$. So $E\setminus(C\cup T\cup L)\in u$, and there is a point $w$ in this set. Finally choose $z\in X\setminus(C\cup E)$.

*The homeomorphism.* By property 3 of the same theorem there is $g\in G$ with $gw=y$ that fixes all points of $C$ and of $E\setminus\{w,y\}$. We have $gy\notin C$, as $y\notin C$, and $gy\ne y$, as $w\ne y$. There is $k\in G$ with $kgy=z$ that fixes all points of $C$ and of $E\setminus\{gy,z\}$. Let $f$ be the homeomorphism given by $kg$. Then
$f(y)=z\notin E$ and $y\in T$, so $f$ does not have the property above. Moreover $f(w)=ky=y$, since $y\in E$ is different from $gy$ and $z$.

*$f$ fixes all points $x\ne y$ of $C\cup L$.* This is clear for $x\in C$. Let $x\in L$. Then $x\in E$ and $x\notin\{w,y\}$, so $gx=x$. Since $x\ne y$, we have $x=gx\ne gy$, and $x\ne z$ because $z\notin E$. So $kx=x$.

*$f(K_i)\subseteq U_i$.* Let $x\in K_i$ and suppose $f(x)\notin U_i$. Then $f(x)\in C\cup L$. If $f(x)\ne y$, then $f(f(x))=f(x)$, so $f(x)=x\in K_i\subseteq U_i$, a contradiction. If $f(x)=y$, then $x=w$, so $w\in K_i\cap E\subseteq C$, a contradiction. $\blacksquare$
