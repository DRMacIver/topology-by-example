---
name: 'Characters, weight and π-weight'
order: 16
status: lean
lean: TopologyByExample.OrdinalTail.weight_profile
---
## Statement

Character, $\pi$-character, weight and $\pi$-weight of $G$ all
equal the inclusion cofinality of $[I]^{\le\omega}$. This
cofinality equals $|I|$ for $|I|=\aleph_1$ or $|I|=\aleph_2$.

## Proof

Add $\infty$ to the members of a cofinal family of countable
sets. The pattern classes for the resulting tests form a base,
with [countably many patterns](tests.md) per test.

Conversely, inside each member of a local $\pi$-base fix a
nonempty basic open set. The tests of these basic open sets
must include every countable set of nonmaximal coordinates in
the sense of cofinality. Indeed, use the local $\pi$-base to
refine a neighbourhood prescribing all those coordinates.
Any omitted one could be flipped inside the chosen basic open
set by adding its [singleton](size.md). Adjoin the maximum
if there is one. This lower bound on $\pi$-character and the
upper bound on weight give all four equalities.

Every cofinal family covers $I$, so its size is at least $|I|$.
For $|I|=\aleph_1$, enumerate $I$ in type $\omega_1$ and use
the countable initial segments. For $|I|=\aleph_2$ enumerate it
in type $\omega_2$. Each proper initial segment of this enumeration
has a cofinal family of at most $\aleph_1$ countable subsets by
the preceding case or by countability. Taking all these families
suffices, by regularity of $\aleph_2$. $\blacksquare$
