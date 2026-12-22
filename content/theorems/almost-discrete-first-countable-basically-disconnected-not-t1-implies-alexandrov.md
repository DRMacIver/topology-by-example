---
name: 'Basically disconnected almost discrete spaces that are not T₁'
kind: implication
hypotheses: [almost-discrete, first-countable, basically-disconnected, ~t1]
conclusion: alexandrov
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.alexandrovDiscrete_of_basicallyDisconnected
---
## Statement

A [first countable](../properties/first-countable.md) [basically disconnected](../properties/basically-disconnected.md) [almost discrete](../properties/almost-discrete.md) space that is not [T₁](../properties/t1.md) is an [Alexandrov](../properties/alexandrov.md) space.

## Proof

Let $X$ be such a space, and let $p$ be its only point that is not isolated. Every set that does not contain $p$ is open, so every neighbourhood of $p$ is open and
closed. Let $M$ be the intersection of all neighbourhoods of $p$. The space $X$ is [Alexandrov if and only if $M$ is a neighbourhood of $p$](almost-discrete-least-neighbourhood.md).

Choose a decreasing sequence $U_0 \supseteq U_1 \supseteq \cdots$ of neighbourhoods of $p$ that form a neighbourhood base.
Then $X \setminus M = \bigcup_n (X \setminus U_n)$ is a countable union of open and closed sets, so it is a [cozero set](../glossary/zero-and-cozero-sets.md). Since $X$ is basically disconnected, its closure $F$ is open. If $x \notin M$, then $X \setminus \{x\}$ contains a neighbourhood of $p$, so it is open and $\{x\}$ is closed. The set $\{p\}$ is closed because its complement is
open. So if $M = \{p\}$, then $X$ would be T₁. Hence $M$ contains a point $q \neq p$. The point $q$ is isolated and not in $X \setminus M$, so $q \notin F$. If $p \in F$, then $F$ is a neighbourhood of $p$ and contains $M$, which is false because $q \in M$. So $p \notin F$, and $X \setminus F$ is an open neighbourhood of $p$ that is contained in $M$. $\blacksquare$
