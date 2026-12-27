---
name: Acyclic lower ideals and homology of order complexes
kind: general
concerns: {properties: [acyclic, rationally-acyclic, cw-complex]}
status: lean
lean: TopologyByExample.McCord.Realization.homologyIso_of_lower
---
## Statement

Let $q:T\to P$ be a monotone map of finite partially ordered sets.
Suppose that for every $p\in P$ the inverse image of
$P_{\le p}=\{x:x\le p\}$ is [acyclic](../properties/acyclic.md) in
the upper-set topology. Then the induced map of order complexes
$|q|:|T|\to |P|$ gives isomorphisms on singular homology in every
degree over every commutative ring.

Here $|T|$ is the geometric realization of the simplicial complex
whose nonempty simplices are the nonempty chains of $T$. The map
$|q|$ adds the barycentric weights of all vertices with the same image.

## Proof

For a finite order $A$, McCord's comparison $|A|\to A$ sends a point
to the greatest vertex with positive weight. It induces isomorphisms on
homology. Its naturality follows directly from the formula for $|q|$,
since $q$ preserves the greatest vertex of a chain.

Reversing an order preserves its order complex by the identity on
weights. This homeomorphism commutes with the maps on realizations.
In particular the opposite of an acyclic finite order is acyclic
when given its own upper-set topology. Indeed each order has the
homology of the common order complex, and degree-zero integral
homology detects nonempty path connectedness.

For $q:T^{\mathrm{op}}\to P^{\mathrm{op}}$ the principal upper sets
of the target are the original principal lower sets. Their inverse
images are acyclic by the preceding observation. Apply the
[homological fibre criterion](acyclic-fibres-finite-orders.md) to
this map, use naturality of McCord's comparison, and reverse the
orders again. $\blacksquare$
