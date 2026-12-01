# Misra's spaces: construction parcel

This parcel begins S25 (E₀ and its indicated Urysohn subspace), which is also infrastructure for S04 (the connected Hausdorff P-space Eω). Neither entry is complete. Misra, Example 3.1, printed p. 352, was checked against the page image because the text extraction lost several subscripts.

## Source construction

There are two apex points a and b, two sheets of isolated points indexed by pairs (α, β) of countable ordinals, and one row point cα for each α. At cα, a neighbourhood contains cocountable parts of row α in both sheets. At a, a neighbourhood contains a cocountable part of each row α above some δ in the a-sheet; at b the condition is the same in the b-sheet. The countable set omitted may vary with the row. It is not a single countable set of cells omitted from the whole sheet.

`Wip/MisraE0.lean` uses separate constructors for apex, row and cell points, and a Boolean sheet index. It uses the existing small type of countable ordinals `OmegaOne`. Its open-set condition expresses exactly the preceding rules. Independent countable exceptions in the two sheets at a row point are equivalent to a common countable exception set, by taking their union.

## Proved in the standalone module

- The open-set conditions form a topology; unions use monotonicity of cocountable row largeness and finite intersections use union of the exceptional sets and maximum of the two apex thresholds.
- Countable intersections of open sets are open. Countable unions of countable exceptional sets remain countable, and the countable set of apex thresholds has an upper bound below ω₁. This proves the P-space instance, including empty indexing families.
- Cells are isolated and every singleton is closed. Removing any singleton leaves every cell row cocountable; removal of a row point or apex point imposes no cell exception.
- Whole-row neighbourhoods and single-sheet apex tails are open. Distinct rows are separated by their whole-row neighbourhoods; an apex is separated from a row using a tail above that row; the two apex points use different sheets. Cells use their open singleton and its open complement. Thus E₀ is Hausdorff.
- Any row-large subset accumulates at the corresponding row point. Every neighbourhood of that row point contains a cocountable portion of the same sheet, and two cocountable subsets of an uncountable row meet.
- Every open neighbourhood of either apex has all sufficiently high row points in its closure. Consequently E₀ is not Urysohn: putative neighbourhoods of the two apex points with disjoint closures would both contain a row point above their two thresholds.

The proof and a separate mathematical check distinguish uncountability of each row from boundedness of countable sets of row indices. The former gives intersections of cocountable sets; the latter is used only for the countable-intersection topology argument. The source's Hausdorff and non-Urysohn claims are now backed by proofs, not imported as axioms.

## Remaining requirements

1. Prove semiregularity. Row-point neighbourhoods can be chosen clopen. At an apex, take its part of an arbitrary open neighbourhood lying on its own sheet, together with that apex. Its closure can add row points, but those points cannot enter the interior because the opposite-sheet cells are absent. This is a proposed route to regular-open apex neighbourhoods, not an implemented result.
2. Define the indicated subspace by deleting b and the b-sheet, and prove that it is Urysohn but not semiregular. Preserve the source's precise deletion, rather than changing the topology on the retained points.
3. Resolve all main-property and cardinality cells for both representatives and compare their full signatures with the current database. The source description does not automatically settle those properties.
4. Write and independently audit the space/result pages, run the real generated checks on a scratch copy, promote the complete entries and pass every integration gate. No database entry or public deployment is claimed by this proof parcel.
5. Continue to Eω using the source's iterated construction; S04 remains pending until that construction is implemented and proved connected.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
