---
name: A fixed-point-free shift on ordered spokes
kind: general
status: lean
lean: TopologyByExample.PilotSpokes.not_fixedPointProperty
concerns:
  properties: [fixed-point-property]
---
## Statement

Take a point $v$ and disjoint copies $S_n=\{n\}\times(0,1]$ of the half-open
interval for $n\in\mathbb N$, starting at zero. For $x$ equal to $v$ or lying
on a spoke $S_j$ with $j<n$, let $a_{n,x}\colon[0,1]\to X$ send $0$ to
$x$ and $t>0$ to $(n,t)$, where $X=\{v\}\cup\bigcup_n S_n$.

Declare a subset $U$ of $X$ open if every $a_{n,x}^{-1}(U)$ is open in
$[0,1]$ and, whenever $U$ is nonempty, $S_n\subseteq U$ for all sufficiently
large $n$. Then $X$ fails the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Put $f(v)=(0,1)$ and $f(n,t)=(n+1,t)$. For each allowed pair $(n,x)$,
the pair $(n+1,f(x))$ is also allowed and
$$f\circ a_{n,x}=a_{n+1,f(x)}.$$
Thus $f^{-1}(U)$ passes the first test for openness whenever $U$ is open.
If $f^{-1}(U)$ is nonempty, then $U$ contains all sufficiently late spokes.
Their inverse images contain all sufficiently late spokes as well.
Hence $f$ is continuous. It moves the vertex and every point of every
spoke. $\blacksquare$
