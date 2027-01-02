---
name: 'Which persistence profiles occur for hereditary families'
kind: general
status: lean
lean: TopologyByExample.Alpha.Overlap.levels_range
---
## Statement

Put $\Gamma=\{\omega^\xi:0<\xi<\omega_1\}\cup\{\omega_1\}$.
For a hereditary family $\mathcal R$ of finite subsets of
$\mathbb N$ containing $\varnothing$, take its profile to be the
set of $\kappa\in\Gamma$ at which it is
[persistent](alpha-incidence-family-test.md).

The possible profiles are precisely the initial segments of
$\Gamma$ bounded by a countable ordinal, together with $\Gamma$
itself.

## Proof

*Necessary restrictions.* Persistence passes to smaller ordinals.
If some infinite set of labels has every finite subset in
$\mathcal R$, no infinite subset of it admits any ranking, since
it has an infinite strictly increasing chain of faces. The profile
then equals $\Gamma$.

Otherwise the incidence array whose points are the members of
$\mathcal R$ and whose rows record membership of individual labels
has compact incidence. Indeed, if an ultrafilter contains infinitely
many rows, all finite intersections of those rows are nonempty.
Their indices would give just such an infinite set of labels.
The array has [countable rank](alpha-incidence-compact-rank.md)
and its [nerve](alpha-incidence-nerve.md) is $\mathcal R$. Thus
a countable ordinal bounds the rank on every restriction and hence
bounds the profile.

*Realisation.* All finite sets give the full profile. Now take an
initial segment $A$ bounded by a countable ordinal. Then $A$ itself
is countable. Assign pairwise disjoint infinite blocks of natural
numbers to its elements. In the block for $\alpha$ allow a copy
of a [universal family of rank $\alpha$](alpha-incidence-universal.md).
Keep the empty set in every case. These faces form a hereditary
family $\mathcal R$, even if $A$ is empty. The block for $\alpha$
witnesses persistence at $\alpha$.

Conversely suppose $\mathcal R$ is persistent at $\kappa\in\Gamma$
on an infinite set $M$. The family of sets of size at most two
has rank at most two by the assignment $F\mapsto 2-|F|$. Since
$\kappa$ is infinite, the
[embedding lemma](alpha-incidence-embedding.md) gives an infinite
subset of $M$ on which every pair is allowed. Fixing one label
of this subset and pairing it with each other shows that the
entire subset lies in a single block. The rank there is at most
the corresponding $\alpha$. Hence $\kappa\le\alpha$, and
$\kappa\in A$ by downward closure. $\blacksquare$
