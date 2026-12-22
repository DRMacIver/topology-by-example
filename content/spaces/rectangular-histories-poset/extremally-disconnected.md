---
value: false
status: lean
lean: TopologyByExample.Rectangles.not_extremallyDisconnected_X
---
## Proof

Let $a = (0, 0)$, and for $c \in \{0, 1\}$ let $U_c = \{(h, f, r) : h \ge a,\ f(a) = c\}$. If $(h, f, r) \in U_c$ and $(h, f, r) \le (h', f', r')$, then $h' \ge h \ge a$ and $f'(a) = f(a) = c$. So $U_c$ is open. It contains $(a, f, 0)$, where $f(a) = c$ and $f$ is $0$ elsewhere. The sets $U_0$ and $U_1$ are disjoint, while their closures meet because $X$ is [ultraconnected](ultraconnected.md).

Suppose that $X$ is extremally disconnected. Then $\overline{U_0}$ is open. The open set $U_1$ is disjoint from $U_0$, hence from $\overline{U_0}$. So the open set $\overline{U_0}$ is disjoint from $\overline{U_1}$, a contradiction. $\blacksquare$
