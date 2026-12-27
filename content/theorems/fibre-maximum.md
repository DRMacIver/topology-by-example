---
name: 'Continuity of the maximum over a fibre'
kind: general
concerns: {properties: [linearly-orderable]}
status: lean
lean: TopologyByExample.continuous_of_fibre_maximum
---
## Statement

Let $f:X\to Y$ be an open and closed surjection. Let $u:X\to L$ be
continuous, where $L$ has the order topology of a linear order.
If each fibre has a point at which $u$ attains its maximum on that fibre,
then $v(y)=\max_{f(x)=y}u(x)$ is continuous.

## Proof

For $a\in L$ we have
$$
\{y:v(y)>a\}=f(\{x:u(x)>a\}),\qquad
\{y:v(y)\ge a\}=f(\{x:u(x)\ge a\}).
$$
The first set is open and the second closed. Taking the complement
of the second gives openness of $\{y:v(y)<a\}$. These two kinds of
strict inequalities suffice for continuity in the order topology. $\blacksquare$
