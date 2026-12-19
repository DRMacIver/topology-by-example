---
name: The open embedding of remainders induced by an injection
kind: general
concerns:
  operators: [discrete-remainder]
  properties: [compact, zero-dimensional, t2]
status: lean
lean: TopologyByExample.DiscreteRemainder.injectionHomeomorph
---
## Statement

For an injection $i:X\to Y$, the [discrete remainder](../operators/discrete-remainder.md)
$X^*$ is homeomorphic to the clopen
$(i[X])^*=\{q\in Y^*:i[X]\in q\}$.

## Proof

Send each free ultrafilter $p$ on $X$ to the ultrafilter consisting of
the sets $B\subseteq Y$ with $i^{-1}(B)\in p$. This contains $i[X]$.
It is free because inverse images of finite sets are finite.
Conversely, for a free ultrafilter $q$ containing $i[X]$, take
the $A\subseteq X$ with $i[A]\in q$. These form a free ultrafilter.
Indeed $i$ preserves intersections and takes complements to
complements relative to $i[X]$, and $q$ contains no finite set.

The maps are inverse since $i^{-1}(i[A])=A$ and
$i[i^{-1}(B)]=B\cap i[X]$, which belongs to $q$ precisely when
$B$ does. Both are continuous since the defining membership tests
give basic clopens as inverse images of basic clopens. $\blacksquare$
