/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.Resolved.SetTheoreticFlagship
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# A linearly Lindelöf deleted square has small diagonal

Take a family of distinct pairs indexed by ω₁. If it has no complete cluster
point off the diagonal, the complements of its closed tails form a chain
covering the deleted square. But any countable subchain omits a tail.

For compact Hausdorff spaces this reduces TBE-OP-1295 to TBE-OP-0041.
The known result under CH for the latter gives a positive consistency direction.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LinearDiagonal

open SetTheoreticFlagship

/-- An ω₁-sequence in a linearly Lindelöf subspace has a point of that subspace
in the closure of each tail. -/
private theorem cluster {Y : Type} [TopologicalSpace Y] {D : Set Y}
    (h : LinearlyLindelofSpace D) (f : OmegaOne → Y) (hf : ∀ a, f a ∈ D) :
    ∃ y ∈ D, ∀ a, y ∈ closure (f '' Ici a) := by
  classical
  let U (a : OmegaOne) := (Subtype.val ⁻¹' (closure (f '' Ici a))ᶜ : Set D)
  have hm : Monotone U := by
    intro a b hab
    exact preimage_mono (compl_subset_compl.mpr
      (closure_mono (image_mono (Ici_subset_Ici.mpr hab))))
  by_contra! hn
  have he : ⋃₀ range U = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨a, ha⟩ := hn y.val y.property
    exact mem_sUnion.mpr ⟨_, mem_range_self a, ha⟩
  have ho : ∀ V ∈ range U, IsOpen V := by
    rintro _ ⟨a, rfl⟩
    exact isClosed_closure.isOpen_compl.preimage continuous_subtypeVal
  have hl : ∀ V ∈ range U, ∀ W ∈ range U, V ⊆ W ∨ W ⊆ V := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    exact (le_total a b).imp (fun hab ↦ hm hab) (fun hba ↦ hm hba)
  obtain ⟨C, hs, hc, hcov⟩ := h _ ho he hl
  have : Countable C := hc.to_subtype
  choose g hg using fun V : C ↦ (show ∃ a, U a = V.val from hs V.property)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range g)
  let y : D := ⟨f b, hf b⟩
  obtain ⟨V, hv, hy⟩ := mem_sUnion.mp (show y ∈ ⋃₀ C from hcov.symm ▸ mem_univ y)
  have hy' : y ∈ U (g ⟨V, hv⟩) := (hg ⟨V, hv⟩).symm ▸ hy
  have hyb : y ∈ U b := hm (hb (mem_range_self _)) hy'
  exact hyb (subset_closure (mem_image_of_mem f (self_mem_Ici)))

/-- In a regular Hausdorff space a linearly Lindelöf deleted square gives
an uncountable part of any uncountable family of pairs bounded away from the diagonal. -/
public theorem small {X : Type} [TopologicalSpace X] [RegularSpace X] [T2Space X]
    (h : LinearlyLindelofSpace {p : X × X // p.1 ≠ p.2}) :
    HasSmallDiagonal X := by
  intro S hu hs
  have hc : #OmegaOne ≤ #S := by
    rw [OrdinalCardinalities.omegaOne, Cardinal.aleph_one_le_iff, lt_iff_not_ge]
    exact fun hle ↦ hu (Cardinal.le_aleph0_iff_set_countable.mp hle)
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hc
  let f (a : OmegaOne) := (e a).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  obtain ⟨p, hp, hm⟩ := cluster (D := (diagonal X)ᶜ) h f (fun a ↦ hs _ (e a).property)
  obtain ⟨K, hk, hkc, hkd⟩ :=
    exists_mem_nhds_isClosed_subset (isClosed_diagonal.isOpen_compl.mem_nhds hp)
  refine ⟨S ∩ K, inter_subset_left, ?_, fun _ hq ↦ hkd (closure_minimal inter_subset_right hkc hq)⟩
  intro hct
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hct.preimage hf)
  obtain ⟨a, hba⟩ := exists_gt b
  obtain ⟨_, hy, c, hc', rfl⟩ := mem_closure_iff.mp (hm a) (interior K) isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hk)
  exact hba.not_ge (le_trans hc' (hb (show c ∈ f ⁻¹' (S ∩ K) from
    ⟨(e c).property, interior_subset hy⟩)))

/-- The small diagonal metrizability assertion implies the corresponding
assertion for the linearly Lindelöf deleted square. -/
public theorem reduction (h : HusekSmallDiagonalMetrizable) :
    LinearlyLindelofCodiagonalCompactum := by
  intro X t hc ht hl
  exact h X hc ht (small hl)

/-- TBE-OP-1295 follows under CH by the Juhász–Szentmiklóssy theorem. -/
public theorem op1295 (h : Cardinal.continuum.{0} = ℵ₁) :
    LinearlyLindelofCodiagonalCompactum :=
  reduction (Solutions.AgySetTheoryFlagship2.husekSmallDiagonalMetrizable_of_ch h)

end TopologyByExample.OpenProblems.Resolved.LinearDiagonal
