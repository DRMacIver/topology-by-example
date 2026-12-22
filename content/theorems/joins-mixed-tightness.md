---
name: Tightness of products of joins on one Boolean group
kind: general
concerns:
  operators: [product, countable-power]
  properties: [admits-topological-group-structure, t2, first-countable, countable-tightness]
status: lean
lean: TopologyByExample.MixedPowers.exists_join_spectrum
---
## Statement

Let $I$ be finite and $U\subseteq\mathbb N^I$ be upward closed with
$0\notin U$. One Boolean group admits Hausdorff group topologies $\tau_S$
indexed by the subsets of $I$. The topology $\tau_\varnothing$ is
[first countable](../properties/first-countable.md). We have
$\tau_S\subseteq\tau_T$ exactly when $S\subseteq T$, and the union of any
nonempty family of index sets corresponds to the join of their topologies.

Take a nonempty family $(S_j)_{j\in J}$ of nonempty subsets of $I$.
Put $D=\{(j,i):j\in J,\ i\in S_j\}$. Call a finite subset $F$ of $D$
a witness if the vector counting occurrences of each second coordinate
in $F$ belongs to $U$. The tightness of the product of the $\tau_{S_j}$
spaces is
$$
 \max\{|D|,\mathfrak c^{+++}\}\quad\text{if a witness exists,}
 \qquad
 \max\{|D|,\mathfrak c^{++}\}\quad\text{otherwise.}
$$
For finite $J$ this amounts to testing the single vector
$(|\{j:i\in S_j\}|)_{i\in I}$ for membership in $U$.

## Proof

Take the [groups with prescribed product tightness](mixed-products-tightness.md)
and write $A=\prod_i G_i$. Use the group of eventually constant sequences
in $A$, with addition term by term. Let $\ell(x)$ denote the eventual
value of $x$. For $\tau_S$ observe every term of the sequence in the
discrete topology on $A$, and also $\ell(x)_i$ in $G_i$ for $i\in S$.
These homomorphisms define a Hausdorff group topology.

The term observations alone give a countable neighbourhood base at each
point. The assertion about unions follows by combining the observations.
If $i\notin S$, in every $\tau_S$-neighbourhood of zero one can fix an
initial segment at zero and prescribe the same nonzero value at $i$
thereafter, keeping all other coordinates zero. Thus the $i$th eventual
value is discontinuous for $\tau_S$, proving the order assertion.

The map to $\prod_{i\in S}G_i$ taking the selected eventual values is an
open continuous surjection. Finitely many prescribed terms pose no
restriction on eventual values. The product of these maps is again an
open continuous surjection. Its range has tightness at most that of its
domain, since a point of the closure of a set lifts to a point of the
closure of its preimage.

For finitely many factors, the domain embeds in the product of the range
and a first-countable space recording the terms. Let $(y,z)$ lie in the closure of $A$ in this product.
For each member $V$ of a countable local base at $z$, restrict $A$ to
points with second coordinate in $V$ and project to the range.
The projection has $y$ in its closure. Keep a witness of size at most
the tightness of the range and lift its points within the restriction.
The union of the lifts still has at most this infinite cardinality
and meets every basic neighbourhood of $(y,z)$. This proves the reverse
inequality. For arbitrary products the
[finite subproduct formula](tightness-of-arbitrary-products.md) gives
the same value on both sides, since the finite subproducts have equal
tightness and the index set is $J$ on both sides.
Regrouping the range by $D$ gives the stated values. $\blacksquare$
