# B1 handback

The compactification/product parcel is ready for integration and independent
exposition review. Six Lean modules and seven theorem/result pages are
complete. No canonical file, generated library file, shared interface or Git
state was changed. No new space carrier was introduced for the auxiliary
second factor of the Novák–Terasaka pair.

## Declarations and assumptions

| Module in `lean/TopologyByExample/Wip/` | Main declarations | Assumptions |
| --- | --- | --- |
| `B1CompactCountablyCompact` | `TopologyByExample.isCountablyCompact_preimage_of_isProperMap`; `countablyCompactSpace_prod_of_compact_left`; `countablyCompactSpace_prod_of_compact_right` | Proper map for the inverse-image theorem; one compact and one countably compact factor for products. No separation hypotheses. |
| `B1NovakProducts` | `TopologyByExample.NovakSpace.infinite_graph`; `isOpen_singleton_of_mem_graph`; `not_pseudocompactSpace_square` | The existing canonical Novák construction; no extra axiom. |
| `B1NovakPair` | `conjugate`; `conjugateHomeomorph`; `isCountablyCompact_conjugate`; `underlying_inter_conjugate`; `pairHomeomorph`; `not_pseudocompactSpace_pair`; `not_countablyCompactSpace_pair`; `exists_countablyCompact_pair`, all in `TopologyByExample.NovakSpace` | Same construction and ambient involution; both factors are countably compact Tychonoff subspaces. |
| `B1StoneCechCube` | `Cube`; `evaluation`; `EvaluationClosure`; `evaluationClosureHomeomorph`; `evaluationClosureHomeomorph_unit`; `evaluation_compactification`; `existsUnique_extension`, in `TopologyByExample.StoneCechConstruction` | Arbitrary topological input for the comparison and extension. Tychonoff input for the dense embedding. Compact Hausdorff extension target. |
| `B1StoneCechUniversal` | `extension_inverse`; `homeomorphOfExtension`; `homeomorphOfExtension_unit`; `comparison_unique`; `existsUnique_homeomorph`, in the same namespace | Compact Hausdorff target; continuous dense map from the original space; a continuous extension back to its Stone–Čech space. The full universal property supplies this extension. |
| `B1StoneCechRemainder` | `not_mem_range_pure_iff_le_cofinite`; `cofiniteHomeomorph`; `cofiniteHomeomorph_val`; `preimage_cofiniteHomeomorph_basic`, in `TopologyByExample.StoneCechRemainder` | No extra hypothesis or axiom. Existing carriers and basic sets are preserved. |

## Staged pages

Copy `theorems/*.md` to `content/theorems/` and
`spaces/novak-space/results/*.md` to the corresponding existing space:

- Proper inverse images preserve countable compactness.
- Compact-factor countable-compactness transfer, both factor orders.
- Evaluation compactification, universal extension, and uniqueness (three pages).
- The square of the existing Novák space is not pseudocompact.
- The exact intersection and bad-product theorem for the Novák–Terasaka pair.

The pair's second factor is homeomorphic to the existing Novák space, so there
is no second profile or space page to promote. `sources.yaml` proposes the
Vaughan bibliography entry needed by its result page.

## Source reconciliation

The detailed [source audit](b1-source-audit.md) distinguishes the following:

- Gillman–Jerison 9.15 matches the canonical involution construction and
  requires the stronger non-pseudocompact square result now proved.
- Vaughan's stated pair theorem requires intersection exactly the natural
  numbers and a non-countably-compact product. It does not require the factors
  to cover the entire compactification; no such covering claim is made.
- π-Base S000109 specifies a partition construction. No equality or
  homeomorphism with that specified construction has been proved. The canonical
  space currently has no π-Base cross-id, and this parcel adds none.
- Book #110's general evaluation closure, dense embedding, universal extension
  and uniqueness are covered, with a comparison homeomorphism preserving the
  original space. Its secondary zero-set-ultrafilter presentation in items
  4–6 remains unformalized and is explicitly recorded as such.

## Integration instructions

Move the six modules to appropriate canonical locations and update their two
Wip imports. Suggested destinations are `Theorems/CompactCountablyCompact`,
`Spaces/NovakProducts`, `Spaces/NovakPair`, `Theorems/StoneCechConstruction`,
`Theorems/StoneCechUniversal` and `Theorems/StoneCechRemainderInterface`.
Register the new canonical modules in the root library and promote the seven
pages. Add the proposed bibliography entry. Add Gillman–Jerison 9.15 to the
existing Novák index references and update its description to link the stronger
square result. Preserve the older countable-compactness result and its links.
Update the scope and construction ledgers with the exact source distinctions
above, and remove the promoted staging/Wip copies.

## Validation

All six endpoints built with `--wfail` and passed targeted lint. The real
content generator ran once on a scratch copy of all canonical content plus
the complete parcel, with the proposed bibliography entry in the scratch
reference context. Validation and generation passed in 5.35 seconds. Its
generated Lean endpoint compiled successfully in 12 seconds of compilation.
The generated scratch module was removed after the check. A later prose-only
expansion of the proper-map proof did not change front matter or Lean inputs.

Commands, input fingerprints and logs are recorded under the ignored
`work/unified-execution/b1/` notebook. No full pytest, standalone site build,
clean/root build, global lint or study enumeration was run. The coordinator
owns the independent exposition check and one integrated finishing gate.

This handback was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
