---
name: Indistinguishability classes smaller than the whole space
kind: general
concerns:
  properties: [toronto, indiscrete]
status: lean
lean: TopologyByExample.WeaklyQuasiMinimal.small_class
references:
  - {source: matthews-mcmaster-1994, locator: "pp. 8–9", note: "Weak and strong quasi-minimality"}
---
## Statement

Let $X$ be a space that embeds into every subspace of size $|X|$
and is not [indiscrete](../properties/indiscrete.md). If $p:X\to I$
takes equal values exactly on points belonging to the same open sets,
then $|p^{-1}(\{i\})|<|X|$ for every $i\in I$.

## Proof

Every fibre is indiscrete as a subspace since an open set containing
one of its points contains the entire fibre. If a fibre had size
$|X|$, the space $X$ would embed in it and be indiscrete too. $\blacksquare$
