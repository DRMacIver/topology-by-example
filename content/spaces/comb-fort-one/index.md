---
name: First comb Fort space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CombFort TopologyByExample.TallFamily.nat.lift
  module: TopologyByExample.Spaces.CombFort
forms:
  subject: the first comb Fort space
---
## Definition

Put $X_0=\mathbb N$ and let $\mathcal H_0$ consist of all its subsets.
Given $X_n$ and $\mathcal H_n$, well-order $X_n$ and put
$X_{n+1}=\{0,1\}^{X_n}$. Colour each pair of distinct functions by the
first coordinate where they differ. A set of functions belongs to
$\mathcal H_{n+1}$ if the set of colours appearing on its pairs belongs to
$\mathcal H_n$ and any two pairs of the same colour have a common endpoint. Call the members of each family admissible.

Isolate the points of $X_1$. Add a point $p$ whose neighbourhoods are
the complements of finite unions of members of $\mathcal H_1$. Each family
is closed under taking subsets, so these neighbourhoods are upward closed.
