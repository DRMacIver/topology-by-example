---
name: 'Distinguishable loops in every neighbourhood of the origin'
status: lean
lean: TopologyByExample.HawaiianEarring.small_separated_loops
order: 35
---
## Statement

Each neighbourhood of $o$ contains loops at $o$ indexed by all binary
sequences such that any two different sequences give classes distinguished
by a homomorphism $\pi_1(E,o)^{\mathrm{ab}}\to\mathbb Z$.

## Proof

Start far enough down the [sequence of circles](circles-converge.md) that
all subsequent circles lie in the neighbourhood. Use successive time
intervals of lengths $1/2,1/4,1/8,\ldots$. In each interval go around
the corresponding circle once or stay at $o$ according to the next bit.
These loops are continuous at time $1$ with value $o$ because the circles
shrink to $o$.

For a coordinate where two sequences differ, collapse all circles except
the corresponding one to $o$. This is continuous by the closed pasting
lemma, since the union of the other circles is closed by convergence to
$o$. The winding number of the resulting loop reads off that bit and
defines a homomorphism on the abelianised fundamental group. $\blacksquare$
