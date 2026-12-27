---
name: 'Cardinality, local bases and covering invariants'
order: 14
status: lean
lean: TopologyByExample.FiniteTests.Data.invariants
---
## Statement

The cardinality, density, cellularity, spread, extent, hereditary
density, Lindelöf degree, hereditary Lindelöf degree, weight,
$\pi$-weight and network weight are all $\kappa$.
The character and tightness are both $\max(\aleph_0,|I|)$.
Cardinal invariants here are rounded up to infinite cardinals.

## Proof

A record is coded by a finite subset of $I\times K$ and a natural
number. Each tip injects into the records by using an identifying
prescription at height zero. Thus the space has size at most
$\kappa$. There are infinitely many heights. The one-entry records
at height zero form a closed discrete set of size $|I|\cdot |K|$.
Their singletons are open, so both cellularity and extent are at
least $\kappa$.

These bounds give the asserted spread, density, hereditary density
and Lindelöf degrees, all bounded above by the cardinality.
The same applies to network weight. The displayed neighbourhood
bases have size at most $\max(\aleph_0,|I|)$, so the union of the
local bases has size at most $\kappa$. This gives the upper bound
for weight. Density bounds both weight and $\pi$-weight from below.

Fix a tip. It lies in the closure of the records. Any set of records
whose closure contains it must use every test, since that test can
be required in a neighbourhood. Each record uses finitely many
tests, so tightness reaches the upper bound for character. $\blacksquare$
