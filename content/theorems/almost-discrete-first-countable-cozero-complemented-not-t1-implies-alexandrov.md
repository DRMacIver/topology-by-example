---
name: 'Cozero complemented almost discrete spaces that are not T₁'
kind: implication
hypotheses: [almost-discrete, first-countable, cozero-complemented, ~t1]
conclusion: alexandrov
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.alexandrovDiscrete_of_cozeroComplemented
---
## Statement

A [first countable](../properties/first-countable.md) [cozero complemented](../properties/cozero-complemented.md) [almost discrete](../properties/almost-discrete.md) space that is not [T₁](../properties/t1.md) is an [Alexandrov](../properties/alexandrov.md) space.

## Proof

Let $X$ be such a space, and let $p$ be its only point that is not isolated. Every set that does not contain $p$ is open, so every neighbourhood of $p$ is open and
closed. Let $M$ be the intersection of all neighbourhoods of $p$. The space $X$ is [Alexandrov if and only if $M$ is a neighbourhood of $p$](almost-discrete-least-neighbourhood.md).

Choose a decreasing sequence $U_0 \supseteq U_1 \supseteq \cdots$ of neighbourhoods of $p$ that form a neighbourhood base.
Then $X \setminus M = \bigcup_n (X \setminus U_n)$ is a countable union of open and closed sets, so it is a [cozero set](../glossary/zero-and-cozero-sets.md). Since $X$ is cozero complemented, there is a cozero set $V$ that is disjoint from $X \setminus M$ and such that $(X \setminus M) \cup V$ is dense. If $x \notin M$, then $X \setminus \{x\}$ contains a neighbourhood of $p$, so it is open and $\{x\}$ is closed. The set $\{p\}$ is closed because its complement is
open. So if $M = \{p\}$, then $X$ would be T₁. Hence $M$ contains a point $q \neq p$. The point $q$ is isolated, so $q \in V$. Let $f : X \to \mathbb R$ be continuous with $V = \{x : f(x) \neq 0\}$. Since $q$ lies in every neighbourhood of $p$, we have $f(p) = f(q) \neq 0$. So $V$ is an open neighbourhood of $p$, and $V \subseteq M$. $\blacksquare$
