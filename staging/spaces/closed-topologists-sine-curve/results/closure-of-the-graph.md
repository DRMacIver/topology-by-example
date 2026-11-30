---
name: The closed sine curve is the closure of the graph
status: lean
lean: TopologyByExample.SineCurves.closure_graph
order: 1
---
## Statement

The closure of $G$ in the plane is $\overline{S} = G \cup L$.

## Proof

We show that every point of $L$ is a limit of points of $G$, and that every limit of points of
$G$ lies in $G \cup L$.

*$L$ lies in the closure of $G$.* Let $(0, c) \in L$, so $-1 \le c \le 1$, and let
$\varepsilon > 0$. Choose an integer $n$ with $n > 1/\varepsilon$ and $n \ge 1$, and let
$x = 1/(\arcsin c + 2n\pi)$. Since $\arcsin c \ge -\pi/2$, the denominator is at least
$2n\pi - \pi/2 > n$, so $0 < x < 1/n < \varepsilon$ and $x \le 1$. By periodicity
$\sin(1/x) = \sin(\arcsin c) = c$, so $(x, c)$ is a point of $G$ at distance $x < \varepsilon$
from $(0, c)$.

*The closure of $G$ lies in $G \cup L$.* Let $(a, b)$ be the limit of a sequence
$(x_k, \sin(1/x_k))$ of points of $G$. Then $x_k \in (0, 1]$ and $\sin(1/x_k) \in [-1, 1]$, so
$a \in [0, 1]$ and $b \in [-1, 1]$. If $a = 0$, then $(a, b) \in L$. If $a > 0$, then
$x_k \to a$ and the function $x \mapsto \sin(1/x)$ is continuous at $a$, so
$\sin(1/x_k) \to \sin(1/a)$; hence $b = \sin(1/a)$ and $(a, b) \in G$. $\blacksquare$
