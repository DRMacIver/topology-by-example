---
name: Countable ordinals with two sources of convergence
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrdinalPair.Space
  module: TopologyByExample.Spaces.OrdinalPair
forms:
  subject: the ordinal pair space
---
## Definition

Write $\Omega=[0,\omega_1)$ with the order topology. Choose an
injection $j:\Omega\to 2^{\mathbb N}$ and give $j[\Omega]$ the
subspace topology of Cantor space. On $X=\Omega\cup\{\infty\}$
use the final topology for the following maps.

* The map $j[\Omega]\to X$ takes $j(a)$ to $a$.
* For each $p\in X$ take the map $f_p:[0,\omega_1]\to X$ which
  fixes the countable ordinals and sends $\omega_1$ to $p$.

Thus a proper subset $F$ is closed exactly when $F\cap\Omega$ is
compact in the order topology and $j[F\cap\Omega]$ is closed in
$j[\Omega]$. Indeed, use $p\notin F$ to obtain compactness.
Conversely, the inverse image under any $f_p$ of a set satisfying
these conditions is its compact ordinal part, possibly with the
endpoint added.

## Description

Deklan Webster's construction uses only $f_\infty$ and labels in
the real line. Allowing every endpoint image here
makes the space [hyperconnected](hyperconnected.md) and
[Baire](baire.md). Both versions with these Cantor labels satisfy
[$\alpha_1$](alpha-1.md).

This is a [compactly generated](k2-space.md) space with a
[countable network](countable-network.md). It is
[nonsequential](sequential.md) even though every sequence has
[at most two limits](results/two-limits.md). Some sequence has
[exactly two limits](unique-sequential-limits.md).
Compare the [Noetherian grid](../ordinal-grid/index.md), which
[fails $\alpha_4$](../ordinal-grid/alpha-4.md).
