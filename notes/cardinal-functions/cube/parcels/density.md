# Density

Read the proposed proof in ../research.md and the shared Wip/BranchCube.lean.
Own Wip/BranchCubeDensity.lean only. Import Wip.BranchCube and work in
TopologyByExample.Cardinals.BranchCube.  Use the ZFC strengthening. Prove
theorem density_eq (K I : Type) [LinearOrder I] [NoMaxOrder I] [Nonempty I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K)
    (hs : ∀ i : I, #(Node K (i : WithTop I)) ≤ #K) :
    density (carrier K I) = #K
by the argument in the strengthening. Own density of proper levels,
and use private lemmas as necessary. No shared lemmas needed.

Follow worker conditions. No content or generator edits. Build the module with
--wfail and return evidence. The coordinator integrates the full vector.

This brief was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
