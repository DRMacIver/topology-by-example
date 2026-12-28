---
name: 'Lower semicontinuity as the marking varies'
status: lean
lean: TopologyByExample.isOpen_setOf_frontier_quadraticSectionLocus_inter_nonempty
order: 12
---
## Statement

Suppose $g_p(c)$ is continuous jointly in $p$ and $c$ and entire
in $c$, with $p$ ranging over any topological space. Put
$L_p=\{c:g_p(c)\in K_c\}$. For every open $V\subseteq\mathbb C$,
the set of $p$ with $\partial L_p\cap V\ne\varnothing$ is open.

## Proof

Suppose the frontier meets $V$. Take a [short landing](short-landings.md)
in $V$ at a parameter $a$, with return equation
$$
 f_c^{n+2}(g_p(c))-f_c^n(g_p(c))=0.
$$
The entire function on the left is not identically zero by the
escape argument in the same proof. Take a small closed disc in
$V$ around $a$ with no zero on its circumference. Choose the disc so
that the derivative of the second iterate at the $n$th image of
the mark has modulus greater than one throughout it and for all nearby
$p$, using joint continuity.

The modulus of the difference at the centre stays smaller than
its minimum on the circumference for nearby $p$. By the minimum
modulus principle the disc contains a zero for each of these $p$.
Repulsion puts that parameter on the required boundary. $\blacksquare$
