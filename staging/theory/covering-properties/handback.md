# Covering properties: first theory parcel

Source checked: Steen–Seebach, second edition, Part I, printed pp. 22–23 (PDF text layer).
Both metacompactness and countable metacompactness are unbundled: every (respectively,
countable) open cover has an open point-finite refinement. Countability is required of the
input cover, not the refinement. The definitions in `Wip/Metacompactness.lean` use sets of
sets, like the existing countable-paracompactness definition, and count distinct members.

The module defines `TopologyByExample.MetacompactSpace` and
`TopologyByExample.CountablyMetacompactSpace`. Proven implications:

- paracompact implies metacompact;
- metacompact implies countably metacompact;
- countably paracompact implies countably metacompact;
- Lindelöf and countably metacompact imply metacompact.

Consequently compact, pseudometrizable and countably compact spaces have the expected
positive consequences through existing instances. This parcel does not yet include negative
values, hereditary results, homeomorphism invariance or operator transfers. It adds no canonical
content records and changes no shared files. Integration should move the module into Theorems,
add its library import, property records and implication records, and regenerate content checks.
The two properties must remain staged until the enlarged grid is accounted for.

Useful next results from the same source page: countably compact plus metacompact implies
compact; separable plus metacompact implies Lindelöf. The first uses an irreducible subcover
of a point-finite cover and needs more than the locally-finite argument in Paracompactness.
These are candidates, not formalised results in this parcel.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.

## Second delivery

The same module now additionally proves:

- `countable_nonempty_of_pointFinite`: in a separable space every point-finite family
  of nonempty open sets is countable;
- `lindelofSpace_of_separableSpace_of_metacompactSpace`;
- `Homeomorph.metacompactSpace_iff` and `Homeomorph.countablyMetacompactSpace_iff`.

The module passes `lake build TopologyByExample.Wip.Metacompactness` without warnings.
Two secondary property records and five implication records are staged under this directory.
Their prose needs independent review and the records need a scratch generator check before
integration; no shared canonical files were edited. There are still no operator transfers.

This addition was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.

## Third delivery

Added and compiled, without warnings:

- `Topology.IsClosedEmbedding.metacompactSpace`;
- `Topology.IsClosedEmbedding.countablyMetacompactSpace`;
- `finite_subcover_of_pointFinite` for countably compact spaces;
- `compactSpace_of_metacompactSpace_of_countablyCompactSpace`.

The compactness proof avoids minimal subcovers: without a finite subcover one
recursively chooses a point outside all members containing earlier points.
Point finiteness makes each exclusion finite. Each cover member then meets the
sequence in at most one term, contradicting countable compactness and openness.
A sixth implication record is staged for this compactness criterion. The two
closed-embedding theorems have no staged records yet. Sum and product transfers
are not implemented.

This addition was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
