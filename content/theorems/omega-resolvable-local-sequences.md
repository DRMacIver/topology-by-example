---
name: "Combining local families of disjoint sets"
kind: general
concerns: {properties: [omega-resolvable]}
status: lean
lean: TopologyByExample.OmegaResolvableSpace.of_local
---
## Statement

Suppose every nonempty open set contains a sequence $(A_n)$
of pairwise disjoint sets with the same nonempty closure.
Then the space is [ω-resolvable](../properties/omega-resolvable.md).

## Proof

Consider all sequences $(D_n)$ of pairwise disjoint sets with
$D_i\subseteq\overline{D_j}$ for all $i,j$, allowing the empty sets.
Order the sequences by inclusion in each coordinate. Taking unions
in each coordinate gives an upper bound of any chain. A point belonging
to two coordinates of the union would belong to both at one stage
of the chain. Each closure inclusion persists since the closure
of a union contains the closure of every term.

Take a maximal sequence by Zorn's lemma. If one $D_n$ is not dense,
there is a nonempty open set missing every $D_i$, since their
closures agree. Choose $(A_i)$ in that open set as in the hypothesis.
Replacing $D_i$ by $D_i\cup A_i$ preserves disjointness and
the closure inclusions while strictly enlarging the sequence.
Hence every $D_n$ is dense. $\blacksquare$
