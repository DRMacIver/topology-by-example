---
name: Finite Borel ω-selection gives single selection from γ-covers
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.SFinite.sOne_gamma_omega_of_borelOmega
---
## Statement

If $X$ satisfies
[finite selection for countable Borel $\omega$-covers](borel-omega-menger-images.md),
then it satisfies [$S_1(\Gamma,\Omega)$](selection-principles.md). That is, from each member of a
sequence of open $\gamma$-covers one can select one set so that the
selected family is an $\omega$-cover.

## Proof

Choose a sequence $(U_{n,i})_{i\in\mathbb N}$ of distinct members of
each $\gamma$-cover. For each $n$ the tail intersections
$$
 V_{n,k}=\bigcap_{i\ge k}U_{n,i}
$$
form an increasing family of proper Borel sets. Each point belongs to
all sufficiently late members. Thus each finite subset lies inside
some $V_{n,k}$, so these sets form a countable $\omega$-cover.

Apply finite Borel selection to these new covers. In row $n$ choose
$k_n$ large enough that $V_{n,k_n}$ contains all the selected sets
from that row. Then the single original member $U_{n,k_n}$ also
contains them all. These choices give the required $\omega$-cover.
$\blacksquare$
