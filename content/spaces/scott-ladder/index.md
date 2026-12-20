---
name: Scott space of a diamond ladder system
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ScottLadder.Space required_pos_diamond
  module: TopologyByExample.Spaces.ScottLadder
forms:
  subject: the Scott space of a diamond ladder system
---
## Definition

Assume [diamond](../../axioms/diamond.md). At some countable limit
ordinals $\alpha$ fix sequences $(B_{\alpha,j})_{j\in\mathbb N}$ of
nonempty subsets of $\alpha$. Call each such sequence a row and its
terms blocks. Every point of a block precedes every point of the next
block, and the minima tend to $\alpha$. Require two further properties.

* Every family of nonempty countable subsets of $\omega_1$ containing a
  member wholly above each prescribed countable ordinal contains every
  block of some row.
* For each $f:\omega_1\to\omega_1$ there is a nonzero limit
  $\alpha<\omega_1$ with $f[\alpha]\subseteq\alpha$ and no row at $\alpha$.

[Such rows exist](results/rows.md). Let $K_0$ consist of the finite
subsets of $\omega_1$. Given $K_n$, take every row whose blocks all
belong to $K_n$ and form all its tail unions
$$
\bigcup_{j\ge k} B_{\alpha,j}\qquad(k\in\mathbb N).
$$
Let $K_{n+1}$ consist of finite unions of these sets and members of
$K_n$. Give $P=\bigcup_n K_n$ the [Scott topology](scott.md) for
reverse inclusion. We call its points supports.

## Description

Every [relatively compact family has bounded union](sigma-relatively-compact.md), so even
countably many relatively compact families cannot cover the singletons. Yet $P$
has the [Rothberger property](rothberger.md). The key is that a Scott
open set containing a support $R$ must contain $R$ enlarged by a
sufficiently late tail union of any row used in the construction.
The [first guessing property](results/rows.md) lets such a single
open set cover points from an uncountable family.

The [stronger selection for $\omega$-covers](omega-rothberger.md) also
holds, since a finite family of supports always has a common lower bound.
