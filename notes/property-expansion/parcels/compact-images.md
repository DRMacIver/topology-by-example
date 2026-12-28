# Compact sets carrying whole images

The ordinal-space gaps suggest first looking at compact-bounded spaces.
For a continuous map with dense range in a space with a countable π-base,
apply compact-boundedness to the inverse images of the basic open sets.
The image of the resulting compact subset is dense, so it fills the target
if compact sets are closed. Apply this to the range of a real-valued
continuous function. Consequently, if each compact subset is functionally
countable then so is the space. Scattered spaces and spaces with countable
compact sets each supply the latter hypothesis. The first case applies to
ordinals of uncountable cofinality. In the Lindelöf case use a countable
subcover by compact initial segments.

The same argument works when a countable family of compact-bounded
subspaces covers the space. This also suggests testing preservation under
sums, powers, and compact-valued maps by lifting one compact set at a time.

See the [dense image lemma](../../../lean/TopologyByExample/Theorems/CompactBoundedImages.lean),
the [cover argument](../../../lean/TopologyByExample/Theorems/CompactBoundedImageCovers.lean),
the results on [images and sums](../../../lean/TopologyByExample/Theorems/CompactBoundedMaps.lean)
and the [product theorems](../../../lean/TopologyByExample/Theorems/CompactBoundedProducts.lean).

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
