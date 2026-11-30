---
name: A space ordered so that every nonempty set has a minimal element and closed initial rays are open is scattered
kind: general
status: lean
lean: TopologyByExample.scatteredSpace_of_wellFoundedLT_of_isOpen_Iic
concerns:
  properties: [scattered]
---
## Statement

Let $X$ be a space whose underlying set carries a partial order $\le$ in which every nonempty
subset has a minimal element, such that the set $\{x : x \le a\}$ is open in $X$ for every
$a \in X$. Then $X$ is [scattered](../properties/scattered.md).

## Proof

Let $S \subseteq X$ be nonempty, and let $a$ be a minimal element of $S$: no $x \in S$
satisfies $x < a$. The open set $\{x : x \le a\}$ contains $a$, and a point $x$ of $S$ in it
satisfies $x \le a$ and not $x < a$, so $x = a$. So $a$ is isolated in $S$. $\blacksquare$

The topology of $X$ need not be related to the order in any other way; the proof uses only the
openness of the sets $\{x : x \le a\}$. Applied to the reversed order, the statement says that
$X$ is scattered when every nonempty subset has a maximal element and every set
$\{x : x \ge a\}$ is open.
