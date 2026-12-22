---
name: Shared invariants under finite chain attachments at invariant marks
kind: general
concerns:
  properties: [artinian, t0, connected, path-connected, simply-connected, aspherical,
    weakly-contractible, abelian-fundamental-group, finite-fundamental-group,
    finitely-generated-fundamental-group, torsion-free-fundamental-group, acyclic,
    rationally-acyclic, torsion-free-homology, trivial-first-homology, finitely-generated-homology,
    euler-characteristic-zero, fixed-point-property, h-space, contractible,
    pointed-contractions, compact, countably-compact, lindelof, coherent,
    locally-finite, locally-countable, rigid, homeomorphism-fixed-point-property,
    nontrivial-point-stabilizers, finite-homeomorphism-group, countable-homeomorphism-group,
    abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.ChainAttachment.agreement
---
## Statement

Make [finite chain attachments](artinian-chain-attachments.md) to an
infinite Artinian T₀ space $X$ at distinct, pairwise incomparable
marks. Suppose every homeomorphism of $X$ permutes the marks and
every homeomorphism of the extension $Y$ preserves $X$.

The extension is Artinian and T₀ and has the cardinality of $X$.
The two spaces agree on all the following properties.

* Compactness, countable compactness, the Lindelöf property, coherence,
  local finiteness and local countability.
* Connectedness, path connectedness, the
  [algebraic properties](artinian-finite-algebraic-retract.md),
  contractibility, the existence of an H-space structure and pointed
  contractions at every point.
* The fixed-point property and the homeomorphism fixed-point property.
* Rigidity, nontriviality of all point stabilisers, and finiteness,
  countability, commutativity and torsion of the homeomorphism group.

In fact the groups are isomorphic, and $X$ is a retract of $Y$ by a
homotopy equivalence.

## Proof

The [basic attachment properties](artinian-chain-attachments.md)
give the size, covering and local assertions. The
[contraction argument](chain-attachment-pointed-contractions.md)
gives both the homotopy equivalence and the assertion on pointed
contractions. The equivalence induces a bijection on path components
and isomorphisms on homotopy groups and singular homology. The
existence of an H-space structure is
[homotopy invariant for Artinian spaces](artinian-h-space-homotopy-invariant.md).
The [fixed-point theorem](chain-attachment-fixed-point.md) and
the [description of the action](chain-attachment-actions.md) give
the remaining assertions.
