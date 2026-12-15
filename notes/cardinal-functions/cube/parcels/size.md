# Size

Read the proposed proof in ../research.md and the shared Wip/BranchCube.lean.
Own Wip/BranchCubeSize.lean only. Import Wip.BranchCube and work in
TopologyByExample.Cardinals.BranchCube.  Use the ZFC strengthening. Prove
theorem card_eq (K I : Type) [LinearOrder I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K) (hbig : #K < 2 ^ #I) :
    card (carrier K I) = 2 ^ #I
and noncomputable def discreteWitness (K I : Type) [LinearOrder I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K) (hbig : #K < 2 ^ #I) :
    DiscreteWitness (carrier K I).
Also prove theorem cellularity_eq (K I : Type) [LinearOrder I]
    (hk : ℵ₀ ≤ #K) : cellularity (carrier K I) = ℵ₀
via finSupp_subset and density of finite supports. All assumptions
can be reused for the last result if needed, tell me.

Follow worker conditions. No content or generator edits. Build the module with
--wfail and return evidence. The coordinator integrates the full vector.

This brief was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
