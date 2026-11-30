---
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.FranklinRajagopalanInitial.countablyCompactSpace_of_towerNumber_eq
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.FranklinRajagopalanInitial.not_countablyCompactSpace_of_towerNumber_ne
---
The space is countably compact if $\mathfrak{t} = \aleph_1$, and not countably compact
if $\mathfrak{t} \ne \aleph_1$.

## If $\mathfrak{t} = \aleph_1$

Then $X_1 = X$, since [the initial part is the whole space exactly when $\mathfrak{t} = \aleph_1$](results/equals-whole-space-iff.md).
The Franklin–Rajagopalan space is
[sequentially compact](../franklin-rajagopalan-space/sequentially-compact.md), and
[sequentially compact spaces are countably compact](../../theorems/sequentially-compact-implies-countably-compact.md).
$\blacksquare$

## If $\mathfrak{t} \ne \aleph_1$

By the result that
[an infinite set of natural numbers meets each $C_\alpha$, $\alpha < \omega_1$, in a finite set](results/pseudo-intersection.md),
there is an infinite $S \subseteq \mathbb{N}$ with $S \cap C_\alpha$ finite for every
$\alpha < \omega_1$. List $S$ without repetition as $s_0, s_1, s_2, \dots$. We show that
this sequence has no cluster point in $X_1$. A natural number $n$ has the neighbourhood
$\{n\}$, which contains $s_k$ for at most one $k$. A countable index $\alpha$ has the
neighbourhood $D_\alpha$, whose natural numbers are those of $C_\alpha$; it contains
$s_k$ only for the finitely many $k$ with $s_k \in S \cap C_\alpha$. So no point is a
cluster point of the sequence, and $X_1$ is not
[countably compact](../../properties/countably-compact.md), since in a countably compact
space every sequence has a cluster point. $\blacksquare$
