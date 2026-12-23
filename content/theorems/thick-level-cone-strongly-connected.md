---
name: Thick level cones are strongly connected
kind: transfer
operator: thick-level-cone
clauses:
  - [result.strongly-connected]
status: lean
lean: TopologyByExample.LevelCone.stronglyConnectedSpace
lean_proof: "inferInstance"
---
## Statement

The [thick level cone](../operators/thick-level-cone.md) over any space is [strongly connected](../properties/strongly-connected.md).

## Proof

Let $f:\Lambda^+(X)\to\mathbb R$ be continuous, let $x\in X$, and put $c=f(\infty)$. Let $\varepsilon>0$. By continuity at the apex there is an $n$ such that $|f(x,y)-c|\le\varepsilon$ for all $y$ of level at least $2n$. We show that whenever this inequality holds for all $y$ of level at least $m+1$, it also holds for all $y$ of level $m$.

If $m$ is odd, then each point of level $m$ is in the closure of $S^+_{\ge m+1}$, and the inequality extends to it by continuity. If $m$ is even, let $\delta>\varepsilon$. The set of all $y$ with $|f(x,y)-c|<\delta$ is open and contains $S^+_{\ge m+1}$. So every point of level $m$ is in its closure, by the third fact in the [description of the cone](../operators/thick-level-cone.md). Hence $|f(x,y)-c|\le\delta$ for all $y$ of level $m$. This holds for every $\delta>\varepsilon$.

After finitely many steps the inequality holds for all $y\in S^+$. Since $\varepsilon$ was arbitrary, $f(x,y)=c$. So $f$ is constant. $\blacksquare$
