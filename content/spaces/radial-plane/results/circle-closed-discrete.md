---
name: The unit circle is closed, discrete, of cardinality at least continuum
status: lean
lean: TopologyByExample.RadialPlane.isClosed_isDiscrete_mk_circle
order: 4
---
## Statement

The unit circle $\{(x, y) : x^2 + y^2 = 1\}$ is closed and discrete, and has cardinality at least
$\mathfrak{c}$.

## Proof

For $v \neq 0$, the parameters $t$ with $p + tv$ on the circle are the roots of the quadratic
$(v_1^2 + v_2^2)t^2 + 2(p_1 v_1 + p_2 v_2)t + p_1^2 + p_2^2 - 1$, whose leading coefficient is not
zero, so there are finitely many. So the circle is closed and discrete, as
[a set meeting every line in finitely many points](finite-on-lines-closed-discrete.md). The map
$x \mapsto (x, \sqrt{1 - x^2})$ is an injection of $(-1, 1)$ into it. $\blacksquare$
