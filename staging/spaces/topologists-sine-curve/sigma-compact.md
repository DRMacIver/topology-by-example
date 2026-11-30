---
value: true
status: lean
lean: TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
---
For $n \ge 0$ let
$$K_n = \{p\} \cup \bigl\{(x, \sin(1/x)) : 1/(n + 1) \le x \le 1\bigr\}.$$
The second set is the image of the compact interval $[1/(n + 1), 1]$ under the map
$x \mapsto (x, \sin(1/x))$, which is continuous there, so it is compact, and $K_n$ is compact.
Every point $(x, \sin(1/x))$ of $G$ lies in $K_n$ once $1/(n + 1) \le x$, and $p$ lies in
$K_0$, so $S = \bigcup_n K_n$ is a countable union of compact sets. $\blacksquare$
