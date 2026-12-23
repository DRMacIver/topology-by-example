---
value: false
status: lean
lean: TopologyByExample.MadCofinite.not_closedRetracts
---
Let $A,B\in\mathcal A$ be distinct. Define $r:X\to X$ by $r(x)=p_B$ for $x\in A\cup\{p_A\}$ and $r(x)=x$ for all other
points. The image of $r$ is $R=X\setminus(A\cup\{p_A\})$, and $r$ fixes the points of $R$.

*The map is continuous.* Let $U$ be open and $p_C\in r^{-1}(U)$. Then $U$ contains the point $r(p_C)$ of $P$, so it
contains $p_D$ for all but finitely many $D$, and so does $r^{-1}(U)$, since $r(p_D)=p_D$ for $D\ne A$. If $C=A$, then
$p_B\in U$ and $A\subseteq r^{-1}(U)$. If $C\ne A$, then $p_C\in U$, and all but finitely many elements of $C$ lie in
$U\setminus A$, which is contained in $r^{-1}(U)$. So $r^{-1}(U)$ is open.

*The image is not closed.* It contains all points of $P$ except $p_A$, so every open set containing $p_A$ meets it.
$\blacksquare$
