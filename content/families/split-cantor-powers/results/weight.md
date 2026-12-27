---
name: 'Exact weight of a power'
status: lean
lean: TopologyByExample.SplitPower.SplitSet.weight_eq
order: 3
---
## Statement

The weight of $X^I$ is $\max(|I|,|Y|)$.

## Proof

*Upper bound.* The [binary representation](../values/compact.md)
uses $|I|\cdot(\aleph_0+|Y|)$ bits. Specifying finitely many
of them gives a base of the indicated size, since $Y$ is
uncountable and $I$ nonempty.

*The split points.* Fix a coordinate $i$. For each $y\in Y$ choose
a member of an arbitrary base containing the constant $y^-$
tuple and forcing $s_y=0$ in coordinate $i$. If $y<z$, the member
chosen for $y$ omits the constant $z^-$ tuple. This gives $|Y|$
distinct members.

*The coordinates.* Fix $y\in Y$. For each $i\in I$ take the tuple
equal to $y^+$ at $i$ and to $y^-$ elsewhere. Choose a basic
neighbourhood of it forcing $s_y=1$ at $i$. This excludes every
other tuple in the list, giving $|I|$ distinct base members. $\blacksquare$
