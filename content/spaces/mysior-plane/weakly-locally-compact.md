---
value: false
status: lean
lean: TopologyByExample.MysiorPlane.not_weaklyLocallyCompactSpace
---
## Proof

Any neighbourhood of the origin $(0, 0)$ contains a basic neighbourhood $U_\varepsilon(0)$ for some $\varepsilon > 0$, and hence contains the infinite set $S = \{(0, y) : \varepsilon/2 < y < \varepsilon\}$. Every point of $S$ lies off the horizontal axis and is therefore isolated, so $S$ is discrete. Moreover, $S$ is closed in the plane: off-axis points outside $S$ have open singleton neighbourhoods missing $S$, and for every $x \in \mathbb{R}$ the basic neighbourhood $U_{\varepsilon/2}(x)$ consists of points with vertical coordinate of absolute value less than $\varepsilon/2$ and hence misses $S$. If the neighbourhood of $(0, 0)$ were compact, its closed discrete subset $S$ would be finite, a contradiction. $\blacksquare$
