# Parcel T-H: theorems of `H-homotopy`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `H` (`staging/theory/sat-H/`,
`lean/TopologyByExample/Wip/SatH*.lean`). Results file: `notes/sat-sampling/results/H-homotopy.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [0] Rationally acyclic (and acyclic) spaces are path connected; with the recorded path-connected => sigma-connected and => open path components this kills rationally-acyclic + not-sigma-connected and + not-open-path-components.
  - forbidden: not path-connected, rationally-acyclic
- [7] Finitely generated H_0 gives finitely many path components, hence finitely many (clopen) components: open components.
  - forbidden: finitely-generated-homology, not open-components
- [8] Finitely many components are clopen, so quasicomponents equal components.
  - forbidden: not connected-quasicomponents, finitely-generated-homology
- [11] A connected basically disconnected space is strongly connected (hence pseudocompact).
  - forbidden: basically-disconnected, connected, not strongly-connected
- [12] In an F-space every real function is constant on path components; so a path-connected F-space is strongly connected (hence pseudocompact).
  - forbidden: f-space, path-connected, not strongly-connected
- [20] A k2-Hausdorff space with a nonconstant path contains a continuous injective image of a nondegenerate Peano continuum, so has at least c points.
  - forbidden: cardinality-less-than-c, k2-hausdorff, not totally-path-disconnected
- [21] In a US space the coincidence relation of a path is closed, so a nonconstant path forces at least c points.
  - forbidden: cardinality-less-than-c, not totally-path-disconnected, unique-sequential-limits
- [22] In a weak Hausdorff space path images are compact Hausdorff, so a nonconstant path forces at least c points.
  - forbidden: cardinality-less-than-c, not totally-path-disconnected, weak-hausdorff

The homology statements depend on how the library defines the homology properties: read `content/properties/rationally-acyclic.md`, `acyclic.md`, `finitely-generated-homology.md` and their Lean first; if a statement is infeasible with the present definitions, say exactly why.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
