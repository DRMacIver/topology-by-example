---
name: 'Cardinality, density, weight and local π-character'
order: 13
status: lean
lean: TopologyByExample.RankedSigma.profile_eq
---
## Statement

Put $\mu=\max(2,|A|)^{\mathfrak c}$. For any of the four spaces
$X$ and any point $x\in X$,
$$
|X|=d(X)=w(X)=\pi\chi(x,X)=\mu.
$$

## Proof

*Counting labels.* At each finite sequence of real numbers record
the rank and tag at that address in the tree, or that the address
is absent. These records determine the tree. There are $\mathfrak c$
addresses and at most $\mu$ choices at each, since
$\mathfrak c^+\le 2^{\mathfrak c}\le\mu$. Thus there are at most
$\mu^{\mathfrak c}=\mu$ labels.

Write $I$ for either set of available labels, $\Gamma$ or
$\Gamma_\sigma$. For a lower bound on $|I|$ take a countably infinite set $K$
of admitted leaves, using distinct ranks. Given any
$f:\mathcal P(K)\to A$, take for each $S\subseteq K$ an admitted
label $d_S$ with children $S$ and tag $f(S)$, of rank above the
ranks in $K$. The set $T_f=\{d_S:S\subseteq K\}$ is sparse at
every label. Indeed testing on $K$ leaves at most one matching
$d_S$, which we can add to the test. Thus $T_f$ occurs as the
support of an admitted label by taking a rank above the ranks
of its elements. In the case of $\Gamma_\sigma$ use $T_f$
itself as one [piece](pieces.md) with this cutoff.

The children and tags of the elements of $T_f$ determine $f$.
This gives at least $|A|^{\mathfrak c}$ admitted labels. Also,
every subset of a fixed $T_f$ is an admitted support by
[truncation](admission.md) or the [rule for pieces](pieces.md), giving at least $2^{\mathfrak c}$
labels. Hence $|I|=\mu$.

*Counting points and open sets.* All singletons of $I$ are
points and every point has size at most $\mathfrak c$. This gives
$|X|=\mu$. There are at most $\mu$ countable tests with prescribed
answers, so $w(X)\le\mu$. A dense family must include each label
in some support, since requiring that label gives a nonempty open
set. As $\mu>\mathfrak c$, this requires at least $\mu$ points.
Thus $\mu\le d(X)\le w(X)\le\mu$.

*Local π-character.* Refine each member of a local π-base at $x$
to a nonempty basic open set, with its own countable test. Every
label in $I$ must occur in some test. Otherwise each of the
chosen open sets contains points giving both answers on the omitted
label. Take just the countably many required positives, with or
without that label. No chosen open set could then refine the
neighbourhood prescribing the answer at $x$. Consequently the
local π-base has size at least $\mu$. A base of the space gives
the reverse bound. $\blacksquare$
