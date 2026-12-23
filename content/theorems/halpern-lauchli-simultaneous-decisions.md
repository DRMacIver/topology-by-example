---
name: 'An ultrafilter limit of decisions on boxes'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ParameterizedHL.ultrafilter_jointLimit
---
## Statement

Use the [boxes and refinements](halpern-lauchli-grids.md) in $d$
coordinates and a finite nonempty set $D$. A *decision* is a relation
between boxes and colours in $D$. Every box must have an extension
certifying some colour, and every extension of a box must retain
each colour it certifies. Let $\mathcal C$ be the set of decisions.

Given an [ultrafilter](../glossary/filter-and-ultrafilter.md) $E$ on
a set $I$, there exists a map $L\colon\mathcal C^I\to\mathcal C$
with the following property. For any finite list of pairs $(f,u)$ of
families $f\in\mathcal C^I$ and boxes $u$, the set of $i\in I$ for
which a single refinement $\phi$ satisfies
$$
L(f)\text{ certifies }e\text{ at }u\quad\Longrightarrow\quad
f_i\text{ certifies }e\text{ at }\phi u
$$
for every listed pair and every $e\in D$ belongs to $E$.

## Proof

Give $D$ the discrete topology. By [Tychonoff's theorem](tychonoff.md)
the product $D^{\mathcal C^I\times T^d}$ is compact. Consider the
tables $H$ such that for every finite list and every $V\in E$, some
$i\in V$ and one refinement $\phi$ realise the specified entries.
This means that $f_i$ certifies $H(f,u)$ at $\phi u$ on the whole list.
For a fixed list and $V$ the constraint concerns finitely many entries
and so is closed.

These constraints have the finite intersection property. Choose $i$
in the intersection of finitely many prescribed $V$ and combine their
lists. Starting with the identity, refine one box at a time until its
current image certifies a colour for the corresponding $f_i$.
When extending a string use that extension in every occurrence in its
coordinate. Previously certified colours persist. Record one such colour
at each entry and fill the remaining entries arbitrarily.

The space of admissible tables is therefore nonempty and closed.
It is invariant under $H(f,u)\mapsto H(f,\psi u)$ by composition.
Take a minimal nonempty closed invariant subspace by compactness and
Zorn's lemma. As in the [grid argument](halpern-lauchli-grids.md),
for fixed $f$ and initial box $p$ there are $q\succeq p$ and $e$ such
that every table in this subspace takes value $e$ at $(f,u)$ for all
$u\succeq q$. Indeed the grid theorem realises constancy on any finite
list of such extensions, compactness gives it simultaneously, and
minimality gives it on the whole subspace.

Fix one table $H$ there. Let $L(f)$ certify $e$ at $u$ when
$H(f,v)=e$ for all $v\succeq u$. This is a decision by the preceding
paragraph. Every certified colour equals $H(f,u)$, so the required
indices meet every $V\in E$ by admissibility. Their set belongs to $E$
since $E$ is an ultrafilter. $\blacksquare$
