---
name: 'Tightness and local bases'
order: 1
status: lean
lean: TopologyByExample.WideDiscrete.local_eq
---
## Statement

Tightness, character, $\pi$-character, pseudocharacter, $\pi$-weight
and weight of $X^I$ all equal $|I|$.

## Proof

Finite cylinders from a countable base of $X$ give the common
upper bound. Fix different points $a,b\in X$. The constant $a$
lies in the closure of the functions equal to $b$ off a finite set.
Fewer than $|I|$ of these functions together leave some coordinate
fixed at $b$, so their closure misses the constant $a$. This proves
the lower bound for tightness and hence for character and weight.

A family of fewer than $|I|$ nonempty open sets contains a choice
of basic cylinders that together leave a coordinate unrestricted.
None of the sets can then refine the neighbourhood of the constant
$a$ excluding $b$ in that coordinate. This gives the lower bounds for
$\pi$-character and $\pi$-weight. Likewise, fewer than $|I|$
neighbourhoods of the constant $a$ still have another point in
their intersection, giving the pseudocharacter bound.
$\blacksquare$
