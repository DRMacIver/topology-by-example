---
name: Naturality of even cup powers on the dual of homology
kind: general
concerns: {properties: [acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.CupPower.power_natural
---
## Statement

Let $K$ be a field, $n\ge0$ even and $k\ge0$. For a linear functional
$a:H_n(Y;K)\to K$ let $a^k$ denote its cup power, evaluated as a
functional on $H_{nk}(Y;K)$. For every continuous $f:X\to Y$ between
nonempty spaces and every $x\in H_{nk}(X;K)$,
$$
a^k(f_*x)=(a\circ f_*)^k(x),
$$
where the right-hand side uses $f_*$ in degree $n$.

## Proof

Represent $a$ by a scalar cocycle $\alpha$ on singular chains. This
amounts to extending the functional on $n$-cycles linearly to all
$n$-chains and setting it to zero in other degrees. One can evaluate
the cup power by iterating an
[even cap operation](cup-power-comparison.md) for $\alpha$ and taking
the augmentation. In particular the zeroth power is the augmentation.

To construct such an operation, define the value of a simplex on its
own standard simplex and transport it by the simplex map. In dimensions
less than $n$ take zero. In dimension $n$ use the value of $\alpha$
times a vertex. Thereafter fill the value already assigned to the
boundary inside the standard simplex, choosing the filling in degree
$n$ less than the input degree. The boundary to be filled is a cycle,
and in degree zero it has augmentation zero by the cocycle identity.
This gives a natural operation commuting with the boundary and, since
$n$ is even, with parity.

On a cycle $z$ representing $x$, naturality gives
$\epsilon D_{\mathrm{id}_Y}^k(f_*z)=\epsilon D_f^k z$.
Any cocycle chosen to represent $a\circ f_*$ evaluates on cycles
exactly as $\alpha f_*$. The
[comparison of iterated cap operations](cup-power-comparison.md)
with scalar one gives the asserted equality, independently of the
operators and representatives. $\blacksquare$
