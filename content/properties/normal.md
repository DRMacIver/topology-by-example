---
name: Normal
aliases: [T₄]
cross_ids:
  steen-seebach: t4
  pi-base: P000013
  mathlib: NormalSpace
lean: NormalSpace X
lean_invariant: TopologyByExample.Homeomorph.normalSpace_iff
references:
  - {source: willard, locator: "15.1", note: "normal unbundled; a T₄ space is a normal T₁ space"}
  - {source: steen-seebach-2e, locator: "p. 12", note: "calls this property T₄ and uses \"normal\" for normal T₁ spaces"}
forms:
  adjective: normal
  predicate: is normal
  negation: is not normal
  plural: are normal
  plural_negation: are not normal
---
## Definition

A space $X$ is **normal** if for any two disjoint closed sets $A, B \subseteq X$
there are disjoint open sets $U \supseteq A$ and $V \supseteq B$.

Equivalently, for every closed set $A$ and every open set $W \supseteq A$ there
is an open set $U$ with $A \subseteq U \subseteq \overline{U} \subseteq W$.
Given $A \subseteq W$, the closed sets $A$ and $X \setminus W$ are disjoint, so
there are disjoint open sets $U \supseteq A$ and $V \supseteq X \setminus W$;
then $\overline{U} \subseteq X \setminus V \subseteq W$. Conversely, given
disjoint closed sets $A$ and $B$, apply the condition to $A$ and
$W = X \setminus B$; then $U$ and $X \setminus \overline{U}$ are disjoint open
sets containing $A$ and $B$.

## Motivation

In a normal space disjoint closed sets have disjoint neighbourhoods, and as a consequence they can be separated by continuous real-valued functions. Every [compact Hausdorff](../theorems/compact-t2-implies-normal.md) space is normal, and so are every [paracompact Hausdorff](../theorems/paracompact-t2-implies-normal.md) space and every [regular Lindelöf](../theorems/regular-lindelof-implies-normal.md) space. Normality behaves badly under the usual constructions. The [Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md) is a product of two normal spaces that is not normal, and the [Tychonoff plank](../spaces/tychonoff-plank/index.md) is a normal space with a subspace that is not normal.

## Conventions

- Some authors call this property T₄ and use "normal" for normal T₁ spaces.
  Others use "normal" for this property and T₄ for normal T₁ spaces.
