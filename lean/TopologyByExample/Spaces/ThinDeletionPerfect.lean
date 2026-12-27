/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionFibre
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Spaces.CantorSetPerfect
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Logic.Equiv.Nat

/-!
# A large nowhere dense set in every uncountable Polish space

The perfect set theorem gives a copy of the Cantor square.
A coordinate fibre in it is nowhere dense even in the ambient
space and has full cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal

/-- The Cantor space of binary sequences. -/
abbrev Cantor := ℕ → Bool

theorem cantor_size : #Cantor = 𝔠 := by
  unfold Cantor
  rw [mk_arrow, mk_nat, mk_bool, lift_id, lift_id, two_power_aleph0]

/-- Interleave two binary sequences along complementary sets of coordinates. -/
noncomputable def interleave : Cantor × Cantor ≃ₜ Cantor :=
  Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
    (Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) Equiv.natSumNatEquivNat)

variable (X : Type) [TopologicalSpace X] [PolishSpace X] [Uncountable X]

theorem large_set :
    ∃ N : Set X, IsNowhereDense N ∧ #N = 𝔠 ∧ IsClosed N := by
  obtain ⟨f, -, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (not_countable_univ (α := X))
  let g := f ∘ interleave
  have hg : IsClosedEmbedding g := (hf.comp interleave.continuous).isClosedEmbedding
    (hi.comp interleave.injective)
  let p : Cantor := fun _ ↦ false
  let F := {z : Cantor × Cantor | z.1 = p}
  have hc : IsClosed F := isClosed_singleton.preimage continuous_fst
  refine ⟨g '' F, hg.isEmbedding.isInducing.isNowhereDense_image (fibre p), ?_,
    hg.isClosedMap F hc⟩
  let e : Cantor ≃ F :=
    ⟨fun t ↦ ⟨(p, t), rfl⟩, fun z ↦ z.val.2, fun _ ↦ rfl,
      fun z ↦ Subtype.ext (Prod.ext (Eq.symm z.property) rfl)⟩
  exact (mk_image_eq hg.injective).trans ((Cardinal.mk_congr e.symm).trans cantor_size)

theorem polish_size : #X = 𝔠 := by
  obtain ⟨N, -, he, -⟩ := large_set X
  exact cardinal_mk_le_continuum_of_secondCountable_t0.antisymm (he.ge.trans (mk_set_le N))

end TopologyByExample.ThinDeletion
