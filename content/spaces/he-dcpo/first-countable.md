---
value: false
status: lean
lean: TopologyByExample.HeDcpo.not_firstCountableTopology
---
Suppose a point $x$ has a countable neighbourhood base. Refine each
member to a [basic open neighbourhood](locally-compact.md).
Choose a rank above that of $x$ and all the countably many ranks of
the generators of the excluded ideals, using the
[bound on countable sets of ranks](index.md).
A maximal point $y$ of this rank at height $h(x)$ lies in every one
of these neighbourhoods. But $x\not\le y$ since ranks decrease
weakly up the order, so the open complement of $\downarrow y$
is a neighbourhood of $x$ missing $y$. $\blacksquare$
