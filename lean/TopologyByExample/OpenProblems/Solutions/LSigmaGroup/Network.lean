/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.LSigmaGroup.GdeltaPoint

/-!
# Lindelöfness and networks for images of upper semicontinuous finite-valued maps

Let `Φ : M → Set X` be an upper semicontinuous map from a second-countable space `M` whose values
are finite and cover `X`.

* Every cover of `X` by open neighbourhoods `U x ∋ x` has a countable subcover
  (`exists_countable_cover`); in particular `X` is Lindelöf.
* If a countable family `𝒲` of subsets of `X` separates points in the sense that for `x ≠ y` some
  `W ∈ 𝒲` contains `x` and has `y` outside its closure, then `X` has a countable network
  (`exists_countable_network`): the finite intersections of members of `𝒲`, each intersected with
  the union of the values of `Φ` over a basic open set of `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.LSigmaGroup

universe u v

variable {X : Type u} [TopologicalSpace X] {M : Type v} [TopologicalSpace M]
  [SecondCountableTopology M] {Φ : M → Set X}

/-- **Lindelöfness.** A cover of `X` by open neighbourhoods `U x ∋ x` has a countable
subcover. -/
theorem exists_countable_cover (hcover : ⋃ m, Φ m = univ) (hfin : ∀ m, (Φ m).Finite)
    (husc : ∀ U : Set X, IsOpen U → IsOpen {m | Φ m ⊆ U}) (U : X → Set X)
    (hUo : ∀ x, IsOpen (U x)) (hxU : ∀ x, x ∈ U x) :
    ∃ S : Set X, S.Countable ∧ ⋃ s ∈ S, U s = univ := by
  let V : M → Set X := fun m => ⋃ y ∈ Φ m, U y
  have hVo : ∀ m, IsOpen (V m) := fun m => isOpen_biUnion fun y _ => hUo y
  obtain ⟨r, hr, hrcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun m => {m' | Φ m' ⊆ V m}) (fun m => husc _ (hVo m))
    (fun m _ => mem_iUnion.2 ⟨m, fun y hy => mem_biUnion hy (hxU y)⟩)
  refine ⟨⋃ m ∈ r, Φ m, hr.biUnion fun m _ => (hfin m).countable, eq_univ_of_forall fun x => ?_⟩
  have hx : x ∈ ⋃ m, Φ m := hcover ▸ mem_univ x
  obtain ⟨m', hm'⟩ := mem_iUnion.1 hx
  obtain ⟨m, hmr, hm⟩ := mem_iUnion₂.1 (hrcov (mem_univ m'))
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hm hm')
  exact mem_biUnion (mem_biUnion hmr hy) hxy

/-- **Network from a separating family.** If a countable family `𝒲` of subsets of `X` is such
that for all `x ≠ y` some `W ∈ 𝒲` contains `x` and has `y` outside its closure, then `X` has a
countable network. -/
theorem exists_countable_network (hcover : ⋃ m, Φ m = univ) (hfin : ∀ m, (Φ m).Finite)
    (husc : ∀ U : Set X, IsOpen U → IsOpen {m | Φ m ⊆ U}) {𝒲 : Set (Set X)}
    (h𝒲 : 𝒲.Countable) (hsep : ∀ x y, x ≠ y → ∃ W ∈ 𝒲, x ∈ W ∧ y ∉ closure W) :
    ∃ 𝒩 : Set (Set X), 𝒩.Countable ∧ IsNetwork 𝒩 := by
  refine ⟨image2 (fun s B => ⋂₀ s ∩ ⋃ m ∈ B, Φ m) {s | s.Finite ∧ s ⊆ 𝒲} (countableBasis M),
    (countable_ofPred_finite_subset h𝒲).image2 (countable_countableBasis M) _, ?_⟩
  intro O hO x hxO
  have hx : x ∈ ⋃ m, Φ m := hcover ▸ mem_univ x
  obtain ⟨m, hxm⟩ := mem_iUnion.1 hx
  choose! Wf hWf using (fun y hy => hsep x y hy : ∀ y, x ≠ y → ∃ W ∈ 𝒲, x ∈ W ∧ y ∉ closure W)
  set s : Set (Set X) := Wf '' (Φ m \ {x}) with hs
  have hs𝒲 : s ⊆ 𝒲 := by
    rintro _ ⟨y, hy, rfl⟩
    exact (hWf y fun h => hy.2 h.symm).1
  have hsfin : s.Finite := ((hfin m).sdiff).image _
  have hxW : x ∈ ⋂₀ s := by
    rintro _ ⟨y, hy, rfl⟩
    exact (hWf y fun h => hy.2 h.symm).2.1
  have hV : IsOpen (O ∪ (closure (⋂₀ s))ᶜ) := hO.union isClosed_closure.isOpen_compl
  obtain ⟨B, hB, hmB, hBU⟩ := exists_basis_of_usc husc hV (m := m) fun y hy => by
    by_cases hyx : y = x
    · exact Or.inl (hyx ▸ hxO)
    · refine Or.inr fun hcl => (hWf y (Ne.symm hyx)).2.2 ?_
      have hsub : ⋂₀ s ⊆ Wf y :=
        sInter_subset_of_mem (mem_image_of_mem Wf (show y ∈ Φ m \ {x} from ⟨hy, hyx⟩))
      exact closure_mono hsub hcl
  refine ⟨_, mem_image2_of_mem ⟨hsfin, hs𝒲⟩ hB, ⟨hxW, mem_biUnion hmB hxm⟩, ?_⟩
  rintro z ⟨hzW, hz⟩
  obtain ⟨m', hm'B, hzm'⟩ := mem_iUnion₂.1 hz
  rcases hBU m' hm'B hzm' with h | h
  · exact h
  · exact absurd (subset_closure hzW) h

end TopologyByExample.OpenProblems.Solutions.LSigmaGroup
