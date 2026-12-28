---
name: 'The complement is connected'
status: lean
lean: TopologyByExample.isConnected_compl_markedMandelbrotSet
order: 2
---
## Statement

The complement of every marked Mandelbrot set is connected.

## Proof

On the [compact set](../values/compact.md) $M_z$ all iterates of $z$
are bounded by a single constant, since $|f_c^n(z)|\le\max(2,|c|)$.
Each iterate is a polynomial in $c$. On any bounded component of
the complement the maximum modulus principle would give the same
bound for each iterate, because the frontier of that component lies
in $M_z$. This would put the whole component in $M_z$. All unbounded
components meet the connected exterior of a large disc containing
$M_z$, so there is just one component. $\blacksquare$
