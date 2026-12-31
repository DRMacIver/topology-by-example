---
name: The countable modification preserves countable local π-bases
kind: general
concerns: {properties: [countable-pi-character, countable-tightness]}
status: lean
lean: TopologyByExample.SpreadClosure.preserves_piBases
---
## Statement

The *countable modification* of $X$ declares $F$ closed when
$\overline C\subseteq F$ for every countable $C\subseteq F$, with
closure computed in $X$. Every countable [local $\pi$-base](../properties/countable-pi-character.md)
at a point $x$ of $X$ remains one in the modification. In particular
the modification has countable $\pi$-character if $X$ does.

## Proof

The old open sets stay open. Suppose an open neighbourhood $U$ of
$x$ in the modification contains no member of the given family.
Choose a point outside $U$ in each member. This countable set
meets every old neighbourhood of $x$. Its old closure is contained
in the complement of $U$, contradicting $x\in U$. $\blacksquare$
