---
name: '$\omega$-Rothberger spaces are Rothberger'
kind: implication
hypotheses: [omega-rothberger]
conclusion: rothberger
status: lean
lean: TopologyByExample.CoverGames.rothberger_of_omega
---
## Statement

Every [$\omega$-Rothberger](../properties/omega-rothberger.md) space
is [Rothberger](../properties/rothberger.md).

## Proof

Let $(\mathcal U_n)$ be a sequence of open covers. On the empty
space arbitrary selections suffice. Otherwise split the indices into
countably many infinite blocks. For each block consider the family of
all unions obtained by choosing one member from each cover in the block.

If any such union is the whole space, keep those choices and fill the
other blocks arbitrarily. Otherwise each family is an $\omega$-cover.
Indeed, assign each point of a given finite set to a different index of
the block, choose a member containing it at that index and make arbitrary
choices elsewhere in the block. The resulting union contains the finite set.

Now select one union per block so that these unions form an $\omega$-cover.
The choices realising those unions give one member per original cover and
cover the whole space. $\blacksquare$
