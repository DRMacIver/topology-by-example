---
name: Partial rows of a Cantor cube
parameters: 'a nonempty well-ordered set $L$ with no greatest element and a set $D\subseteq 2^L$ of full rows'
conditions:
  - id: dense
    statement: '$D$ is dense in $2^L$'
    lean: '(Dense D)'
  - id: hereditary
    statement: '$D$ is hereditarily Lindelöf'
    lean: 'HereditarilyLindelofSpace D'
  - id: countable
    statement: '$D$ is countable'
    lean: '(D.Countable)'
    implies: [hereditary]
    implies_proof: 'TopologyByExample.InitialRows.hereditary_of_countable h_countable'
  - id: full
    statement: '$D=2^L$'
    lean: 'D = Set.univ'
    implies: [dense]
    implies_proof: 'by rw [h_full]; exact dense_univ'
  - id: few
    statement: '$|D|<\operatorname{cf} L$'
    lean: 'Cardinal.mk (↥D) < Order.cof L'
  - id: uncountable-cofinality
    statement: '$L$ has uncountable cofinality'
    lean: 'Cardinal.aleph0 < Order.cof L'
  - id: short-levels
    statement: 'every proper initial segment of $L$ is countable'
    lean: '∀ i : L, (Set.Iio i).Countable'
  - id: long-levels
    statement: '$L$ has an uncountable proper initial segment'
    lean: '∃ i : L, ¬ (Set.Iio i).Countable'
  - id: omega-one
    statement: '$L$ has order type $\omega_1$'
    lean: '(Cardinal.mk L = Cardinal.aleph 1 ∧ Order.cof L = Cardinal.aleph 1 ∧ ∀ i : L, (Set.Iio i).Countable)'
    implies: [uncountable-cofinality, short-levels]
    implies_proof: 'by first | exact h_omega_one.2.2 | exact Cardinal.aleph0_lt_aleph_one.trans_eq h_omega_one.2.1.symm'
  - id: long
    statement: '$|L|=2^{\mathfrak c}$ and $\operatorname{cf} L>\mathfrak c$'
    lean: '(Cardinal.mk L = 2 ^ Cardinal.continuum ∧ Cardinal.continuum < Order.cof L)'
    implies: [uncountable-cofinality, long-levels]
    implies_proof: 'by first | exact Cardinal.aleph0_lt_continuum.trans h_long.2 | exact TopologyByExample.InitialRows.some_uncountable h_long.2'
lean:
  binders: '(L : Type) [LinearOrder L] [Nonempty L] [NoMaxOrder L] [WellFoundedLT L] (D : Set (L → Bool))'
  space: TopologyByExample.InitialRows.Point D
  module: TopologyByExample.Spaces.InitialRowsProfiles
forms:
  subject: a space of partial rows
---
## Definition

Let $L$ be a nonempty well-ordered set without a greatest element. Give
$2^L=\{0,1\}^L$ the product topology. Choose a set $D\subseteq 2^L$
of *full rows* and give $D$ its subspace topology.

For $a\in L$ put $L_{<a}=\{i\in L:i<a\}$. The *partial rows* are
the restrictions $y\mathbin{\upharpoonright}L_{<a}$ of rows $y\in D$.
The *length* of such a prefix $p$ is $\ell(p)=a$. Prefixes of the same
length are equal whenever they agree at every position of their domain.

Give this set $X(L,D)$ the topology with basic open sets
$$
W(F,u)=\{p\in X(L,D): F\subseteq L_{<\ell(p)},\ p|_F=u\}
$$
for $F\subseteq L$ finite and $u:F\to\{0,1\}$. A prefix in this
*window* must reach every position tested by $F$.

## Description

The [specialisation order](results/specialisation.md) is the prefix
order. For dense $D$ the empty prefix is a
[focal point](values/has-focal-point.md), so the space is
[compact](../../theorems/has-focal-point-implies-compact.md) and
[contractible](../../theorems/has-focal-point-implies-contractible.md).

For dense $D$ the windows are [regular open](results/regular-windows.md)
and a dense set of prefixes needs
[cofinally many lengths](results/density.md).
[Countable spread](../../theorems/hereditarily-lindelof-implies-countable-spread.md) follows
from [hereditary Lindelöfness](values/hereditarily-lindelof.md) of $D$ alone. Under the
[continuum hypothesis](../../axioms/ch.md) a
[choice of full rows](../../spaces/partial-rows-long/index.md) gives
both countable spread and [density above the continuum](values/not-density-at-most-c.md).

On $\omega_1$, choosing [countably many dense rows](../../spaces/partial-rows-countable/index.md)
or [all rows](../../spaces/partial-rows-full/index.md) changes the
spread, [injective path connectedness](values/injectively-path-connected.md),
[core-compactness](values/not-core-compact.md) and the
[fixed-point property](values/fixed-point-property.md).
