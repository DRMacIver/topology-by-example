---
name: 'Independent winding numbers'
status: lean
lean: TopologyByExample.escapeWinding_surjective
order: 60
---
## Statement

At each base point $\pi_1(\mathcal E)$ maps onto
$\bigoplus_{n\ge0}\mathbb Z$.

## Proof

For each sum $p_n=z_n+z_{n+1}$ take the phase $w_n$ of
$1+1/p_n$. On any compact set of escaping pairs the orbits
enter the region $|w|>4$, $|w|^2>2|c|$ by a common time.
Indeed the sets entering by each time form an increasing open cover.
After entry, moduli more than double and $|p_n|>1$, so $w_n$
is in the right semicircle. The winding numbers of a loop thus
have finite support.

For $\xi\in S^1$ set $p=(2\xi-1)^{-1}$ in the
[chord section](chords.md) at time $n$, keeping the direction
fixed. Then $w_n=\xi$, and [every other sum](independence.md)
has modulus greater than one. This gives a loop with just the
$n$th winding equal to one. Paths to the base point and back cancel
in every winding coordinate. $\blacksquare$
