---
name: Clopen sets along convergent heights
order: 11
status: lean
lean: TopologyByExample.LabelledCylinders.eventually_same
---
## Statement

For $t\in[0,1]$ and $j\in\mathbb N$ put
$w(t,j)=(o,a(t,j),b,b,\ldots)$. If the pairs $(t_n,j_n)$ are distinct
and $t_n$ converges, then for any clopen set $C$ the words $w(t_n,j_n)$
are eventually all in $C$ or eventually all outside $C$.

## Proof

For each $n$ choose a length $m_n\ge 2$ for which membership in $C$
is constant throughout the cylinder about $w(t_n,j_n)$ of that length.
Use these centres and lengths to form a row $r$ splitting at $1$.
The second letters are distinct by injectivity of $a$. All words in
the $n$-th cell have height $t_n$, so $r$ is admissible. The fixed
suffix makes $r$ a [prescribed row](prescribed.md).

Since $C$ is clopen, some tail of $r$ is contained in $C$ or in its
complement, according as $p_r\in C$ or $p_r\notin C$. Each cell
in that tail is nonempty and lies in the cylinder chosen at its
centre, which gives the assertion. $\blacksquare$
