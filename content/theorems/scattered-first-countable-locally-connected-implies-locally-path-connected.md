---
name: Scattered first-countable locally connected spaces are locally path connected
kind: implication
hypotheses: [scattered, first-countable, locally-connected]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_scattered_firstCountable_locallyConnected
---
## Statement

Every [scattered](../properties/scattered.md),
[first-countable](../properties/first-countable.md),
[locally connected](../properties/locally-connected.md) space is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Let $B$ be the set of points at which the path connected neighbourhoods
fail to form a neighbourhood basis. If $B$ is nonempty, scatteredness
gives a point $x$ isolated in $B$. Choose an open neighbourhood $U$ of
$x$ meeting $B$ only in $x$ and containing no path connected neighbourhood
of $x$. By first countability and local connectedness, $x$ has a decreasing
neighbourhood basis $V_0,V_1,\ldots$ of connected open sets inside $U$.

Consider a path component $C$ of $V_n$ missing $x$. Every point of
$V_n$ other than $x$ has a path connected neighbourhood inside $V_n$,
which lies in that point's path component. Hence $C$ is open in $V_n$,
and every point of $V_n$ outside $C\cup\{x\}$ has a neighbourhood
disjoint from $C$. Since $V_n$ is connected, $C$ cannot also be closed
in $V_n$. Thus $x\in\overline C$.

The path component of $x$ in $U$ cannot contain $V_0$, so choose
$a_0\in V_0$ outside it. Given $a_n\in V_n$ outside that component,
the path component of $a_n$ in $V_n$ misses $x$ and therefore meets
$V_{n+1}$. Choose $a_{n+1}$ in this intersection. It too lies outside
the path component of $x$ in $U$.

Join $a_n$ to $a_{n+1}$ by a path in $V_n$ on the time interval
$[n,n+1]$. These paths fit together to give a continuous map
$\gamma:[0,\infty)\to U$. Its tail from time $n$ lies in $V_n$, so
$\gamma(t)\to x$ as $t\to\infty$. Consequently $t\mapsto\gamma(1/t)$
on $(0,1]$ extends at zero by $x$ to a path in $U$ from $x$ to $a_1$.
This contradicts the choice of $a_1$, so $B$ is empty. $\blacksquare$
