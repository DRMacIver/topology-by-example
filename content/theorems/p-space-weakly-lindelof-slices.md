---
name: 'Locally constant slices over a weakly Lindelöf space'
kind: general
concerns: {properties: [weakly-lindelof, p-space, urysohn]}
status: lean
lean: TopologyByExample.SigmaStability.of_urysohn
---
## Statement

Let $X$ be weakly Lindelöf, $H$ a P-space and $Z$ a second
countable Urysohn space. For any continuous $f:X\times H\to Z$,
the map $h\mapsto f(-,h)$ is locally constant.

## Proof

Fix $h\in H$ and two members $B,C$ of a countable base of $Z$
with disjoint closures. The set
$$
\{(x,k): f(x,h)\notin\overline B
             \text{ or } f(x,k)\notin\overline C\}
$$
is open and contains $X\times\{h\}$. Choose open rectangles in
this set about each $(x,h)$. The first factors of countably
many of them have dense union. Intersect their second factors
to obtain a neighbourhood of $h$.

For each $k$ in this neighbourhood the open set of $x$ with
$f(x,h)\in B$ and $f(x,k)\in C$ misses that dense union, so is
empty. Intersect these neighbourhoods over all such pairs $B,C$.
This is still a neighbourhood since $H$ is a P-space. Any two
different values in $Z$ are separated by one of the pairs, so
throughout this neighbourhood $f(-,k)=f(-,h)$. $\blacksquare$
