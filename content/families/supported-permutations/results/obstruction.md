---
name: 'A closed countably compact subspace'
order: 29
status: lean
lean: TopologyByExample.PointwisePerm.Data.restricted_obstruction
---
## Statement

When $I$ is uncountable, $\operatorname{Count}(I)$ contains a
closed countably compact subspace that is not compact.

## Proof

Use the [block retraction](blocks.md) with $|I|$ blocks of size
two. This gives a closed copy of the $\Sigma$-product in $2^I$
based at the constant zero function.

Every countable subset is contained in the compact subcube on
the union of its supports, with all other coordinates fixed at
zero. This gives countable compactness. The $\Sigma$-product
contains all finite supports, hence is dense in $2^I$, but it
misses the constant one function. A compact subspace would
be closed. $\blacksquare$
