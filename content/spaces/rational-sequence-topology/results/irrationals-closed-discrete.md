---
name: The irrationals form a closed discrete set of cardinality $\mathfrak{c}$
status: lean
lean: TopologyByExample.RationalSequence.isClosed_isDiscrete_cardinal_irrationals
order: 5
---
## Statement

The set $P$ of irrationals is closed, it is discrete as a subspace, and
$|P| = \mathfrak{c}$.

## Proof

Its complement $\mathbb{Q}$ is open, since every set of rationals is open. It is
discrete: for $x \in P$ the open set $B(x, 0)$ meets $P$ only in $x$, since its
other points are rational. Finally $\mathbb{R} = \mathbb{Q} \cup P$ has
cardinality $\mathfrak{c}$ and $\mathbb{Q}$ is countable, so $|P| = \mathfrak{c}$:
if $|P|$ were less than $\mathfrak{c}$, then $|\mathbb{R}|$ would be at most the
larger of $|P|$ and $\aleph_0$, which is less than $\mathfrak{c}$.
$\blacksquare$
