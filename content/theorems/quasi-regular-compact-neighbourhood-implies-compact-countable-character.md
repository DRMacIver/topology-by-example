---
name: Compact sets of countable character in quasi-regular spaces with a compact neighbourhood
kind: implication
hypotheses: [quasi-regular, ~nowhere-locally-compact]
conclusion: has-compact-set-of-countable-character
status: lean
lean: TopologyByExample.QuasiRegularSpace.compactCountableCharacter
---
## Statement

Every [quasi-regular](../properties/quasi-regular.md) space in which
[some point has a compact neighbourhood](../properties/nowhere-locally-compact.md)
has a [nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md).

## Proof

Take a compact set $K$ with nonempty interior $U_0$. By quasi-regularity,
choose nonempty open sets $U_{n+1}$ successively so that
$\overline{U_{n+1}}\subseteq U_n$. The sets
$F_n=\overline{U_{n+1}}$ are decreasing nonempty closed subsets of $K$.
Their intersection $F$ is therefore nonempty and compact.

Each $U_n$ contains $F$. If an open set $W$ contains $F$, then the
decreasing closed subsets $F_n\setminus W$ of $K$ have empty
intersection. Compactness forces one of them to be empty, giving
$U_{n+1}\subseteq F_n\subseteq W$. Thus the $U_n$ form a countable
neighbourhood base of $F$. $\blacksquare$
