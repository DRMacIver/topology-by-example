---
value: true
status: lean
lean: instance
---
By the proof that $X$ is [metacompact](metacompact.md), the points $x$ of $X$ have open neighbourhoods $N(x)$ such that each point is in only finitely many of these sets. Let $\gamma:[0,1]\to X$ be a path, and let $Q$ be the set of rational numbers in $[0,1]$. For each $t$ the open set $\gamma^{-1}(N(\gamma(t)))$ contains a point of $Q$. So every point of the image of $\gamma$ is one of the finitely many $x$ with $\gamma(q)\in N(x)$, for some $q\in Q$. Thus the image is countable. It is a countable [Hausdorff](t2.md) space, and such a space is [totally path disconnected](../../theorems/countable-t1-implies-totally-path-disconnected.md). Hence $\gamma$ is constant. $\blacksquare$
