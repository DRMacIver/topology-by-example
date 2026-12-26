---
name: Well-filteredness of crossed extensions
kind: transfer
operator: crossed-extension
rule: all-implies
property: well-filtered
status: lean
lean: TopologyByExample.CrossedExtension.wellFiltered
---
## Statement

If $X$ is [well-filtered](../properties/well-filtered.md), so is its
[crossed extension](../operators/crossed-extension.md).

## Proof

The [proof of well-filteredness for crossed columns](../spaces/crossed-columns/well-filtered.md)
applies to $Z$ with any set of roots. The finiteness argument there
uses the parent relations and the countable ordinals assigned to
labels. Each root has no parents and is assigned zero.

Suppose every member of a nonempty filtered family of compact
saturated sets meets the closed set $F$. If they all meet $F\cap X$,
their traces on the closed subspace $X$ are compact saturated and
have a common point in $F\cap X$ by well-filteredness of $X$.

Otherwise take a member $K$ missing $F\cap X$. For each member $L$
contained in $K$, the intersection $L\cap F$ is a nonempty compact
subset of $Z$. Its saturation in $Z$ is compact and contained in $L$.
These saturations form a filtered family, each meeting $F$, so have
a common point in $F$ by well-filteredness of $Z$. Every original
member contains such an $L$ by filteredness, so this point suffices.
$\blacksquare$
