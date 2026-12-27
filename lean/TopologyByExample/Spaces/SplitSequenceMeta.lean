/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceTrace
public import TopologyByExample.Spaces.SplitSequenceBinary

/-!
# Separable fibres obstruct meta-Lindelöfness

On countably many rows, countably many fibre points suffice to
approximate the limits of continuum many directions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Space Set TopologicalSpace Cardinal

variable {X F : Type} [TopologicalSpace F] (M : Data X F)

/-- Use countably many rows and a fixed subset in each of their cells. -/
def sample (x : ℕ ↪ X) (S : Set F) :=
  ⋃ i : ℕ, ⋃ n : ℕ, site (M := M) (x i, n) '' S

theorem sample_countable (x : ℕ ↪ X) {S : Set F} (hs : S.Countable) :
    (M.sample x S).Countable :=
  countable_iUnion fun _ ↦ countable_iUnion fun _ ↦ hs.image _

theorem sample_closure (x : ℕ ↪ X) {S : Set F} (hs : Dense S) (b : Bits) :
    limit (binary x b) ∈ closure (M.sample x S) := by
  refine mem_closure_iff.mpr fun U ho hp ↦ ?_
  obtain ⟨k, hk⟩ := ray_of_open ho hp
  let n := k + (b k).toNat
  obtain ⟨a, ha, has⟩ := hs.inter_open_nonempty _ (M.clopen (binary x b) n).2
    (M.inhabited (binary x b) n)
  exact ⟨site (x k, n) a, hk (site_ray.mpr ⟨binary_cell x b k, Nat.le_add_right _ _, ha⟩),
    mem_iUnion₂.mpr ⟨k, n, mem_image_of_mem _ has⟩⟩

theorem not_metaLindelof [Infinite X] [SeparableSpace F] :
    ¬ MetaLindelofSpace M.Space := by
  intro hm
  let x := Infinite.natEmbedding X
  obtain ⟨S, hc, hs⟩ := exists_countable_dense F
  have ht := discrete_trace M.special_closed M.special_discrete (M.sample_countable x hc)
  let f (b : Bits) : {p // p ∈ M.special ∩ closure (M.sample x S)} :=
    ⟨limit (binary x b), M.limit_special _, M.sample_closure x hs b⟩
  have hf : Function.Injective f := fun _ _ he ↦
    binary_injective x (M.limit_injective (congrArg Subtype.val he))
  exact aleph0_lt_continuum.not_ge
    ((bits_size.ge.trans (mk_le_of_injective hf)).trans (le_aleph0_iff_set_countable.mpr ht))

end TopologyByExample.SplitSequences.Data
