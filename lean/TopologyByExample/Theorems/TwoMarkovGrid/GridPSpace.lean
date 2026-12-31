/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoMarkovGrid.GridGame
public import TopologyByExample.Theorems.PSpaces
public import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# Disjoint uncountable closed sets in 2-Markov Menger P-spaces

In a P-space every countable family of pairwise disjoint closed
sets is locally finite. Use a family of uncountable closed sets
as rows and individual points for the second thinning.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PSpace

open CoverGames
open Cardinal hiding univ

universe u

variable {X : Type u} [TopologicalSpace X] [PSpace X] {ι : Type*}

/-- A countable disjoint selection of closed sets is locally finite
in a P-space. The selected rows may lie inside those sets. -/
theorem thin_disjoint {S T : ι → Set X} (hs : ∀ i, S i ⊆ T i) (hc : ∀ i, IsClosed (T i))
    (hd : Pairwise fun i j ↦ Disjoint (T i) (T j)) : HasLocallyFiniteThinnings S := by
  intro I hi
  obtain ⟨J,hj,hn,hh⟩ := hi.exists_subset_countable_infinite
  refine ⟨J,hj,hh,fun x ↦ ?_⟩
  let K := {i ∈ J | x ∉ T i}
  let U := ⋂ i ∈ K, (T i)ᶜ
  have ho : IsOpen U := isOpen_of_isGδ _ (IsGδ.biInter_of_isOpen
    (hn.mono (show K ⊆ J from sep_subset _ _)) fun i _ ↦ (hc i).isOpen_compl)
  have hx : x ∈ U := mem_iInter₂.mpr fun _ h ↦ h.2
  have hm : {i | x ∈ T i}.Subsingleton := fun _ ha _ hb ↦
    by_contra fun he ↦ disjoint_left.mp (hd he) ha hb
  refine ⟨U,ho,hx,hm.finite.subset ?_⟩
  rintro i ⟨hi,y,hy,hs'⟩
  exact by_contra fun hh ↦ mem_iInter₂.mp hy i ⟨hi,hh⟩ (hs i hs')

/-- Every disjoint family of uncountable closed sets in a T₁
2-Markov Menger P-space is countable. -/
theorem countable_large_closed [T1Space X] (hw : Wins .point .fin .two X)
    (T : ι → Set X) (hc : ∀ i, IsClosed (T i)) (hu : ∀ i, ¬ (T i).Countable)
    (hd : Pairwise fun i j ↦ Disjoint (T i) (T j)) : Countable ι := by
  by_contra hn
  have : Uncountable ι := ⟨hn⟩
  let κ := (ℵ₁ : Cardinal.{u}).out
  have : Uncountable κ := aleph0_lt_mk_iff.mp
    ((mk_out _).symm ▸ aleph0_lt_aleph_one)
  have he (i) : #κ ≤ #(T i) := by
    rw [show #κ = ℵ₁ from mk_out _,aleph_one_le_iff,aleph0_lt_mk_iff]
    exact ⟨fun h ↦ hu i (countable_coe_iff.mp h)⟩
  let e (i) : κ ↪ T i := (he i).some
  let x (i) (j : κ) := (e i j).val
  apply ThinGrid.not_two_markov (x := x) _ hw
  constructor
  · refine thin_disjoint ?_ hc hd
    rintro i _ ⟨j,rfl⟩
    exact (e i j).property
  intro i
  refine thin_disjoint (fun _ ↦ Subset.rfl) (fun _ ↦ isClosed_singleton) ?_
  intro j k hjk
  exact disjoint_singleton.mpr fun h ↦ hjk ((e i).injective (Subtype.ext h))

end TopologyByExample.PSpace
