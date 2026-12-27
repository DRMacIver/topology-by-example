---
name: 'Nine cardinal invariants'
order: 9
status: lean
lean: TopologyByExample.WeakProduct.Switch.cardinal_profile
---
## Statement

If $G$ is separable, the density, spread, hereditary density,
hereditary Lindelöf number, character, $\pi$-character, pseudocharacter,
$\pi$-weight and weight of $M(G,I,L)$ all equal $|I|$.

## Proof

*Upper bounds.* The factor $Z$ has a countable base. Cylinders using
its members in finitely many coordinates give a base of size at most
$|I|$, bounding all nine invariants.

*Density and spread.* The supports of a dense set cover $I$ since every
coordinate can change its activity, an open condition. These supports
are finite, so the density is at least $|I|$. Fix $a\in G\setminus\{1\}$.
Changing $b_i$ to $a$ in just one coordinate $i$ gives a discrete
subspace of size $|I|$ as $i$ varies. Indeed the test $x_i\ne b_i$
isolates its $i$th point. This bounds the spread and hence both
hereditary invariants from below.

*Local tests.* In each member of a local $\pi$-base at $b$ choose a
nonempty basic cylinder. Together they must test every coordinate $i$
because one must lie inside $\{x:x_i\ne a\}$. This gives the lower
bound $|I|$ on $\pi$-character, hence on character, $\pi$-weight
and weight. A family of neighbourhoods intersecting in $\{b\}$
likewise requires every coordinate when refined to basic cylinders
about $b$, giving the pseudocharacter bound. $\blacksquare$
