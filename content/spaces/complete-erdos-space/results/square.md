---
name: A homeomorphism with the square
status: lean
lean: TopologyByExample.CompleteErdos.squareHomeomorph
references:
- source: erdos-1940
  locator: p. 734
---
## Statement

The map
$$x \longmapsto \bigl((x_{2i})_{i \in \mathbb{N}}, (x_{2i+1})_{i \in \mathbb{N}}\bigr)$$
is a homeomorphism $E_c \to E_c \times E_c$.

## Proof

The inverse map interleaves the coordinates of a pair $(u, v) \in E_c \times E_c$ into the sequence $w = (u_0, v_0, u_1, v_1, \dots)$. Both operations preserve membership in $A$ at each coordinate and preserve square summability, since $\lVert w \rVert_2^2 = \lVert u \rVert_2^2 + \lVert v \rVert_2^2$. Restricting to even or odd coordinates does not increase the $\ell^2$ norm, so the forward map is continuous in both components and hence continuous into $E_c \times E_c$. Conversely, if $w$ interleaves $(u, v)$ and $w'$ interleaves $(u', v')$, then $w - w'$ interleaves $(u - u', v - v')$, giving
$$\lVert w - w' \rVert_2^2 = \lVert u - u' \rVert_2^2 + \lVert v - v' \rVert_2^2,$$
which proves continuity of the inverse. $\blacksquare$
