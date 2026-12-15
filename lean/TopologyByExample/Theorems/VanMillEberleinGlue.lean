/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.ContinuousOn

/-!
# Gluing homeomorphisms

General tools used for van Mill's homogeneous compactum.

* `nonempty_homeomorph_union`: if `Z ⊕ Z ≃ₜ Z`, `Z` is compact, and two disjoint subsets of a
  Hausdorff space are each homeomorphic to `Z`, so is their union.
* `nonempty_homeomorph_biUnion`: the same for a nonempty finite pairwise disjoint family.
* `nonempty_homeomorph_of_range`: a continuous injection from a compact space into a Hausdorff
  space is a homeomorphism onto its range.
* `exists_homeomorph_of_annuli`: in a compact Hausdorff space, if `x` and `y` have decreasing
  clopen neighbourhood bases starting at the whole space whose successive differences
  ("annuli") are pairwise homeomorphic, then some autohomeomorphism maps `x` to `y`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.VanMillEberlein

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

/-- A continuous injection from a compact space into a Hausdorff space is a homeomorphism onto
any set equal to its range. -/
theorem nonempty_homeomorph_of_range [CompactSpace Z] [T2Space X] {f : Z → X}
    (hf : Continuous f) (hinj : Function.Injective f) {A : Set X} (hA : range f = A) :
    Nonempty (Z ≃ₜ A) :=
  ⟨(hf.isClosedEmbedding hinj).isEmbedding.toHomeomorph.trans (Homeomorph.setCongr hA)⟩

/-- Two disjoint subsets, each homeomorphic to a compact `Z` with `Z ⊕ Z ≃ₜ Z`, have union
homeomorphic to `Z`. -/
theorem nonempty_homeomorph_union [CompactSpace Z] [T2Space X] (hZ : Nonempty (Z ⊕ Z ≃ₜ Z))
    {A B : Set X} (hAB : Disjoint A B) (eA : Nonempty (A ≃ₜ Z)) (eB : Nonempty (B ≃ₜ Z)) :
    Nonempty (↥(A ∪ B) ≃ₜ Z) := by
  obtain ⟨eA⟩ := eA
  obtain ⟨eB⟩ := eB
  obtain ⟨hZ⟩ := hZ
  let F : Z ⊕ Z → X := Sum.elim (fun z => (eA.symm z : X)) (fun z => (eB.symm z : X))
  have hF : Continuous F :=
    (continuous_subtypeVal.comp eA.symm.continuous).sumElim
      (continuous_subtypeVal.comp eB.symm.continuous)
  have hinj : Function.Injective F := by
    rintro (a | a) (b | b) h
    · exact congrArg Sum.inl (eA.symm.injective (Subtype.ext h))
    · simp only [F, Sum.elim_inl, Sum.elim_inr] at h
      have hb := (eB.symm b).property
      rw [← h] at hb
      exact absurd hb (Set.disjoint_left.1 hAB (eA.symm a).property)
    · simp only [F, Sum.elim_inl, Sum.elim_inr] at h
      have hb := (eA.symm b).property
      rw [← h] at hb
      exact absurd (eB.symm a).property (Set.disjoint_left.1 hAB hb)
    · exact congrArg Sum.inr (eB.symm.injective (Subtype.ext h))
  have hrange : range F = A ∪ B := by
    ext w
    constructor
    · rintro ⟨a | a, rfl⟩
      · exact Or.inl (eA.symm a).property
      · exact Or.inr (eB.symm a).property
    · rintro (hw | hw)
      · exact ⟨Sum.inl (eA ⟨w, hw⟩), by simp [F]⟩
      · exact ⟨Sum.inr (eB ⟨w, hw⟩), by simp [F]⟩
  obtain ⟨e⟩ := nonempty_homeomorph_of_range hF hinj hrange
  exact ⟨e.symm.trans hZ⟩

/-- A nonempty finite pairwise disjoint union of sets homeomorphic to a compact `Z` with
`Z ⊕ Z ≃ₜ Z` is homeomorphic to `Z`. -/
theorem nonempty_homeomorph_biUnion {ι : Type*} [CompactSpace Z] [T2Space X]
    (hZ : Nonempty (Z ⊕ Z ≃ₜ Z)) {A : ι → Set X} {I : Finset ι} (hI : I.Nonempty)
    (hd : (I : Set ι).PairwiseDisjoint A) (he : ∀ i ∈ I, Nonempty (A i ≃ₜ Z)) :
    Nonempty (↥(⋃ i ∈ I, A i) ≃ₜ Z) := by
  classical
  induction hI using Finset.Nonempty.cons_induction with
  | singleton a =>
    obtain ⟨e⟩ := he a (Finset.mem_singleton_self a)
    exact ⟨(Homeomorph.setCongr (by simp)).trans e⟩
  | cons a s ha hs ih =>
    have hd' : (s : Set ι).PairwiseDisjoint A :=
      hd.subset (by simp)
    have ih' := ih hd' fun i hi => he i (Finset.mem_cons_of_mem hi)
    have hdisj : Disjoint (A a) (⋃ i ∈ s, A i) := by
      refine Set.disjoint_iUnion₂_right.2 fun i hi => ?_
      exact hd (by simp) (by simp [hi]) (fun h => ha (h ▸ hi))
    obtain ⟨e⟩ := nonempty_homeomorph_union hZ hdisj (he a (Finset.mem_cons_self a s)) ih'
    exact ⟨(Homeomorph.setCongr (by simp [Finset.cons_eq_insert])).trans e⟩

/-- A function continuous on a clopen set and on its complement is continuous. -/
theorem continuous_of_continuousOn_isClopen {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    {s : Set X} (hs : IsClopen s) (h₁ : ContinuousOn f s) (h₂ : ContinuousOn f sᶜ) :
    Continuous f :=
  continuous_iff_continuousAt.2 fun x => by
    by_cases hx : x ∈ s
    · exact h₁.continuousAt (hs.isOpen.mem_nhds hx)
    · exact h₂.continuousAt (hs.isClosed.isOpen_compl.mem_nhds hx)

/-! ### Gluing along annuli -/

section Annuli

/-- The index of the annulus `V k \ V (k + 1)` containing `z`. -/
noncomputable def annulusIndex (V : ℕ → Set X) (z : X) : ℕ := by
  classical
  exact if h : ∃ k, z ∉ V (k + 1) then Nat.find h else 0

omit [TopologicalSpace X] in
theorem annulusIndex_eq {V : ℕ → Set X} (hV : Antitone V) {z : X} {k : ℕ} (hz : z ∈ V k)
    (hz' : z ∉ V (k + 1)) : annulusIndex V z = k := by
  classical
  have h : ∃ k, z ∉ V (k + 1) := ⟨k, hz'⟩
  unfold annulusIndex
  rw [dite_eq_left h, Nat.find_eq_iff]
  refine ⟨hz', fun m hm hzm => hzm (hV (by omega : m + 1 ≤ k) hz)⟩

omit [TopologicalSpace X] in
theorem exists_mem_annulus {V : ℕ → Set X} (hV0 : V 0 = univ) {z : X} (h : ∃ m, z ∉ V m) :
    ∃ k, z ∈ V k ∧ z ∉ V (k + 1) := by
  classical
  have hpos : Nat.find h ≠ 0 := fun h0 => (Nat.find_spec h) (h0 ▸ hV0 ▸ mem_univ z)
  refine ⟨Nat.find h - 1, ?_, ?_⟩
  · by_contra hz
    exact Nat.find_min h (by omega) hz
  · rw [Nat.sub_add_cancel (Nat.pos_of_ne_zero hpos)]
    exact Nat.find_spec h

/-- Gluing homeomorphisms between corresponding annuli of two clopen neighbourhood bases. -/
theorem exists_homeomorph_of_annuli [CompactSpace X] [T2Space X] {x y : X} {V W : ℕ → Set X}
    (hV0 : V 0 = univ) (hW0 : W 0 = univ) (hV : Antitone V) (hW : Antitone W)
    (hVc : ∀ k, IsClopen (V k))
    (hxV : ∀ k, x ∈ V k) (hyW : ∀ k, y ∈ W k)
    (hVb : ∀ U ∈ 𝓝 x, ∃ k, V k ⊆ U) (hWb : ∀ U ∈ 𝓝 y, ∃ k, W k ⊆ U)
    (f : ∀ k, ↥(V k \ V (k + 1)) ≃ₜ ↥(W k \ W (k + 1))) : ∃ h : X ≃ₜ X, h x = y := by
  classical
  -- every point other than `x` lies in a unique annulus
  have hVann : ∀ z, z ≠ x → z ∈ V (annulusIndex V z) ∧ z ∉ V (annulusIndex V z + 1) := by
    intro z hz
    obtain ⟨m, hm⟩ := hVb {z}ᶜ (isOpen_compl_singleton.mem_nhds (Ne.symm hz))
    obtain ⟨k, hk, hk'⟩ := exists_mem_annulus hV0 ⟨m, fun h => hm h rfl⟩
    rw [annulusIndex_eq hV hk hk']
    exact ⟨hk, hk'⟩
  have hWann : ∀ w, w ≠ y → w ∈ W (annulusIndex W w) ∧ w ∉ W (annulusIndex W w + 1) := by
    intro w hw
    obtain ⟨m, hm⟩ := hWb {w}ᶜ (isOpen_compl_singleton.mem_nhds (Ne.symm hw))
    obtain ⟨k, hk, hk'⟩ := exists_mem_annulus hW0 ⟨m, fun h => hm h rfl⟩
    rw [annulusIndex_eq hW hk hk']
    exact ⟨hk, hk'⟩
  let F : ℕ → X → X := fun k z =>
    if hz : z ∈ V k \ V (k + 1) then (f k ⟨z, hz⟩ : X) else z
  let G : ℕ → X → X := fun k w =>
    if hw : w ∈ W k \ W (k + 1) then ((f k).symm ⟨w, hw⟩ : X) else w
  let H : X → X := fun z => if z = x then y else F (annulusIndex V z) z
  let K : X → X := fun w => if w = y then x else G (annulusIndex W w) w
  -- `H` on an annulus
  have hH : ∀ k z (hz : z ∈ V k \ V (k + 1)), H z = (f k ⟨z, hz⟩ : X) := by
    intro k z hz
    have hzx : z ≠ x := fun h => hz.2 (h ▸ hxV (k + 1))
    have hk : annulusIndex V z = k := annulusIndex_eq hV hz.1 hz.2
    subst hk
    simp only [H, ite_eq_right hzx, F, dite_eq_left hz]
  have hK : ∀ k w (hw : w ∈ W k \ W (k + 1)), K w = ((f k).symm ⟨w, hw⟩ : X) := by
    intro k w hw
    have hwy : w ≠ y := fun h => hw.2 (h ▸ hyW (k + 1))
    have hk : annulusIndex W w = k := annulusIndex_eq hW hw.1 hw.2
    subst hk
    simp only [K, ite_eq_right hwy, G, dite_eq_left hw]
  have hKH : ∀ z, K (H z) = z := by
    intro z
    by_cases hzx : z = x
    · subst hzx
      simp [H, K]
    · have hz := hVann z hzx
      rw [hH _ z hz]
      rw [hK _ _ (f _ ⟨z, hz⟩).property]
      simp
  have hHK : ∀ w, H (K w) = w := by
    intro w
    by_cases hwy : w = y
    · subst hwy
      simp [H, K]
    · have hw := hWann w hwy
      rw [hK _ w hw]
      rw [hH _ _ ((f _).symm ⟨w, hw⟩).property]
      simp
  have hcont : Continuous H := by
    refine continuous_iff_continuousAt.2 fun z => ?_
    by_cases hzx : z = x
    · rw [hzx]
      refine tendsto_def.2 fun U hU => ?_
      have hU' : U ∈ 𝓝 y := by simpa [H] using hU
      obtain ⟨k, hk⟩ := hWb U hU'
      refine mem_of_superset ((hVc k).isOpen.mem_nhds (hxV k)) fun w hw => hk ?_
      by_cases hw' : w = x
      · rw [hw']
        simpa [H] using hyW k
      · obtain ⟨hw1, hw2⟩ := hVann w hw'
        set j := annulusIndex V w
        have hjk : k ≤ j := by
          by_contra hjk
          exact hw2 (hV (by omega : j + 1 ≤ k) hw)
        rw [hH j w ⟨hw1, hw2⟩]
        exact hW hjk (f j ⟨w, hw1, hw2⟩).property.1
    · obtain ⟨hz1, hz2⟩ := hVann z hzx
      set k := annulusIndex V z
      have hopen : IsOpen (V k \ V (k + 1)) := (hVc k).isOpen.sdiff (hVc (k + 1)).isClosed
      have hon : ContinuousOn H (V k \ V (k + 1)) := by
        rw [continuousOn_iff_continuous_domRestrict]
        have : (V k \ V (k + 1)).domRestrict H = fun w => (f k w : X) := by
          funext w
          exact hH k w w.property
        rw [this]
        exact continuous_subtypeVal.comp (f k).continuous
      exact hon.continuousAt (hopen.mem_nhds ⟨hz1, hz2⟩)
  let e : X ≃ X := ⟨H, K, hKH, hHK⟩
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := e) hcont, show H x = y by simp [H]⟩

end Annuli

end TopologyByExample.VanMillEberlein
