---
value: true
status: lean
lean: TopologyByExample.DoubleOriginPlane.sigmaCompactSpace
---
Let $C^+ = \{(x, y) : |x| \le y\}$ and $C^- = \{(x, y) : |x| \le -y\}$, closed cones in the plane. The
map from $C^+$ to $X$ that is the identity is continuous: a point of $C^+$ other than $0$ lies in
$H^+$, so the points of $C^+$ near $0$ lie in the basic neighbourhoods $V_r$. Likewise the map from
$C^-$ sending $0$ to $0^*$ and fixing the other points is continuous. For $n \ge 1$ let $K_n$ be the
union of the images of $C^+ \cap \overline{B}(n)$ and $C^- \cap \overline{B}(n)$ under these maps and
of the annulus $\{z : 1/(n + 1) \le |z| \le n\}$ under the inclusion of the punctured plane. Each is
compact, as a union of continuous images of compact sets. Every point of $X$ lies in some $K_n$: the
origins lie in the images of the cones, and a point $z \ne 0$ in the annulus for $n$ large. So $X$ is
σ-compact. $\blacksquare$
