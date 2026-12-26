---
property: homogeneous
value: true
status: lean
lean: TopologyByExample.OrbitRepetition.homogeneous
lean_proof: 'TopologyByExample.OrbitRepetition.homogeneous X'
---
Given $x,y\in R(X)$, for each orbit $Q$ match the indices $i$ with
$y_i\in Q$ bijectively to those $j$ with $x_j\in Q$. Both sets are
countably infinite. Together the bijections give a permutation
$\sigma$ of $\mathbb N$. For each $i$ choose a homeomorphism $e_i$ of
$X$ carrying $x_{\sigma(i)}$ to $y_i$. The map
$$
 z\longmapsto \bigl(e_i(z_{\sigma(i)})\bigr)_i
$$
is a homeomorphism of the product, with inverse given by undoing the
$e_i$ and then the permutation. Both maps preserve the number of
visits to each orbit. Restriction gives a homeomorphism of $R(X)$
taking $x$ to $y$. $\blacksquare$
