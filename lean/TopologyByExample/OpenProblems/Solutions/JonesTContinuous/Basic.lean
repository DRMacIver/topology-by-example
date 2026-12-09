/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.Vietoris
public import TopologyByExample.Theorems.SierpinskiContinuum

/-!
# Jones's set function `T`: basic facts

For a topological space `X` and `A ⊆ X`, Jones's set function is
`T(A) = {x | every compact connected K with x ∈ interior K meets A}`. This file records the
elementary facts used in the study of continua for which `T` is continuous as a self-map of the
Vietoris hyperspace `2^X` of nonempty closed sets:

* `isClosed_jonesT`, `subset_jonesT`, `jonesT_mono`, `jonesT_empty`;
* `JonesTCont X`, the continuity hypothesis (the same shape as the catalogue's
  `IsJonesTContinuous`), and its two consequences `JonesTCont.isOpen_subset` and
  `JonesTCont.isOpen_inter` for continuous families of closed sets;
* the continuous families `vinsert G` (`z ↦ insert z G`) and `vpair` (`(x, y) ↦ {x, y}`);
* `exists_finite_mem`: a Vietoris neighbourhood of `A` contains a finite subset of any set whose
  closure contains `A`;
* `closure_connectedComponentIn_diff_inter_nonempty`: a boundary bumping variant for closed sets.

These facts are standard; the proofs here are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.JonesTContinuous

variable {X : Type*} [TopologicalSpace X]

/-- Jones's set function `T(A)`: the points `x` such that every compact connected set `K` with
`x ∈ interior K` meets `A`. -/
def jonesT (A : Set X) : Set X :=
  {x | ∀ K : Set X, IsCompact K → IsConnected K → x ∈ interior K → (K ∩ A).Nonempty}

/-- Continuity of Jones's set function as a self-map of the Vietoris hyperspace `2^X`. -/
def JonesTCont (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ τ : VietorisHyperspace X → VietorisHyperspace X,
    Continuous τ ∧ ∀ A : VietorisHyperspace X, (τ A).val = jonesT A.val

/-- Membership in `T(A)`, unfolded. -/
theorem mem_jonesT {A : Set X} {x : X} :
    x ∈ jonesT A ↔
      ∀ K : Set X, IsCompact K → IsConnected K → x ∈ interior K → (K ∩ A).Nonempty :=
  Iff.rfl

/-- A point is outside `T(A)` iff some compact connected neighbourhood of it misses `A`. -/
theorem notMem_jonesT {A : Set X} {x : X} :
    x ∉ jonesT A ↔
      ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ x ∈ interior K ∧ Disjoint K A := by
  simp only [mem_jonesT, not_forall, exists_prop, not_nonempty_iff_eq_empty,
    disjoint_iff_inter_eq_empty]

/-- If `K` is a compact connected set missing `A`, its interior misses `T(A)`. -/
theorem interior_disjoint_jonesT {A K : Set X} (hKc : IsCompact K) (hKn : IsConnected K)
    (hKA : Disjoint K A) : Disjoint (interior K) (jonesT A) := by
  rw [Set.disjoint_left]
  intro x hx hxT
  obtain ⟨y, hyK, hyA⟩ := hxT K hKc hKn hx
  exact Set.disjoint_left.1 hKA hyK hyA

/-- `T(A)` is closed. -/
theorem isClosed_jonesT (A : Set X) : IsClosed (jonesT A) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨K, hKc, hKn, hxK, hKA⟩ := notMem_jonesT.1 hx
  exact ⟨interior K, fun y hy hyT => Set.disjoint_left.1
    (interior_disjoint_jonesT hKc hKn hKA) hy hyT, isOpen_interior, hxK⟩

/-- `A ⊆ T(A)`. -/
theorem subset_jonesT (A : Set X) : A ⊆ jonesT A :=
  fun x hx _ _ _ hxK => ⟨x, interior_subset hxK, hx⟩

/-- `T` is monotone. -/
theorem jonesT_mono {A B : Set X} (h : A ⊆ B) : jonesT A ⊆ jonesT B :=
  fun _ hx K hKc hKn hxK => (hx K hKc hKn hxK).mono (inter_subset_inter_right _ h)

/-- `T(∅) = ∅` in a compact connected space. -/
theorem jonesT_empty [CompactSpace X] [ConnectedSpace X] : jonesT (∅ : Set X) = ∅ := by
  ext x
  simp only [mem_empty_iff_false, iff_false]
  intro hx
  obtain ⟨y, -, hy⟩ := hx univ isCompact_univ isConnected_univ (by simp)
  exact hy

/-! ### Continuous families in the Vietoris hyperspace -/

/-- A map into `2^X` is continuous iff the preimages of the subbasic sets `{F | F ⊆ U}` and
`{F | F ∩ U ≠ ∅}` (`U` open) are open. -/
theorem continuous_vietoris_iff {Y : Type*} [TopologicalSpace Y] {g : Y → VietorisHyperspace X} :
    Continuous g ↔ (∀ U : Set X, IsOpen U → IsOpen {y | (g y).val ⊆ U}) ∧
      (∀ U : Set X, IsOpen U → IsOpen {y | ((g y).val ∩ U).Nonempty}) := by
  refine ⟨fun hg => ⟨fun U hU => (OpenProblems.Solutions.WijsmanBaire.isOpen_upper hU).preimage hg,
    fun U hU => (OpenProblems.Solutions.WijsmanBaire.isOpen_lower hU).preimage hg⟩, ?_⟩
  rintro ⟨h1, h2⟩
  refine continuous_generateFrom_iff.2 ?_
  rintro s (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  exacts [h1 U hU, h2 U hU]

/-- The family `z ↦ insert z G` for a closed set `G`, as a map into `2^X`. -/
def vinsert [T1Space X] (G : Set X) (hG : IsClosed G) (z : X) : VietorisHyperspace X :=
  ⟨insert z G, by rw [Set.insert_eq]; exact isClosed_singleton.union hG, insert_nonempty z G⟩

/-- The underlying set of `vinsert G hG z`. -/
theorem vinsert_val [T1Space X] (G : Set X) (hG : IsClosed G) (z : X) :
    (vinsert G hG z).val = insert z G := rfl

/-- `z ↦ insert z G` is continuous into `2^X`. -/
theorem continuous_vinsert [T1Space X] (G : Set X) (hG : IsClosed G) :
    Continuous (vinsert G hG) := by
  refine continuous_vietoris_iff.2 ⟨fun U hU => ?_, fun U hU => ?_⟩
  · by_cases hGU : G ⊆ U
    · convert hU using 1
      ext z
      simp [vinsert, insert_subset_iff, hGU]
    · convert isOpen_empty (X := X) using 1
      ext z
      simp only [vinsert, insert_subset_iff, mem_empty_iff_false, iff_false]
      exact fun h => hGU h.2
  · by_cases hGU : (G ∩ U).Nonempty
    · convert isOpen_univ (X := X) using 1
      ext z
      simp only [mem_univ, iff_true]
      exact hGU.mono (inter_subset_inter_left _ (subset_insert _ _))
    · convert hU using 1
      ext z
      constructor
      · rintro ⟨w, hw, hwU⟩
        rcases hw with rfl | hwG
        · exact hwU
        · exact absurd ⟨w, hwG, hwU⟩ hGU
      · intro hz
        exact ⟨z, mem_insert z G, hz⟩

/-- The family `(x, y) ↦ {x, y}` as a map into `2^X`. -/
def vpair [T1Space X] (p : X × X) : VietorisHyperspace X :=
  ⟨{p.1, p.2}, ((Set.finite_singleton p.2).insert p.1).isClosed, insert_nonempty _ _⟩

/-- The underlying set of `vpair p`. -/
theorem vpair_val [T1Space X] (p : X × X) : (vpair p).val = {p.1, p.2} := rfl

/-- `(x, y) ↦ {x, y}` is continuous into `2^X`. -/
theorem continuous_vpair [T1Space X] : Continuous (vpair (X := X)) := by
  refine continuous_vietoris_iff.2 ⟨fun U hU => ?_, fun U hU => ?_⟩
  · convert hU.prod hU using 1
    ext p
    simp [vpair, insert_subset_iff]
  · convert (hU.prod isOpen_univ).union (isOpen_univ.prod hU) using 1
    ext p
    constructor
    · rintro ⟨w, hw, hwU⟩
      rcases hw with rfl | rfl
      exacts [Or.inl ⟨hwU, trivial⟩, Or.inr ⟨trivial, hwU⟩]
    · rintro (h | h)
      exacts [⟨p.1, mem_insert _ _, h.1⟩, ⟨p.2, mem_insert_of_mem _ rfl, h.2⟩]

namespace JonesTCont

/-- Upper semicontinuity: along a continuous family `g` in `2^X`, the set of parameters `y` with
`T(g y) ⊆ U` is open, for open `U`. -/
theorem isOpen_subset (h : JonesTCont X) {Y : Type*} [TopologicalSpace Y]
    {g : Y → VietorisHyperspace X} (hg : Continuous g) {U : Set X} (hU : IsOpen U) :
    IsOpen {y | jonesT (g y).val ⊆ U} := by
  obtain ⟨τ, hτ, hτT⟩ := h
  have := (continuous_vietoris_iff.1 (hτ.comp hg)).1 U hU
  simpa [hτT] using this

/-- Lower semicontinuity: along a continuous family `g` in `2^X`, the set of parameters `y` with
`T(g y) ∩ V ≠ ∅` is open, for open `V`. -/
theorem isOpen_inter (h : JonesTCont X) {Y : Type*} [TopologicalSpace Y]
    {g : Y → VietorisHyperspace X} (hg : Continuous g) {V : Set X} (hV : IsOpen V) :
    IsOpen {y | (jonesT (g y).val ∩ V).Nonempty} := by
  obtain ⟨τ, hτ, hτT⟩ := h
  have := (continuous_vietoris_iff.1 (hτ.comp hg)).2 V hV
  simpa [hτT] using this

/-- Lower semicontinuity at a closed set: if `T(A)` meets the open set `V`, then so does `T(B)`
for every closed `B` in some Vietoris neighbourhood of `A`. -/
theorem isOpen_inter_vietoris (h : JonesTCont X) {V : Set X} (hV : IsOpen V) :
    IsOpen {B : VietorisHyperspace X | (jonesT B.val ∩ V).Nonempty} :=
  h.isOpen_inter continuous_id hV

end JonesTCont

/-- A Vietoris-open set containing `A` contains a finite nonempty subset of any set `S` whose
closure contains `A`. -/
theorem exists_finite_mem [T1Space X] {𝒰 : Set (VietorisHyperspace X)} (h𝒰 : IsOpen 𝒰)
    {A : VietorisHyperspace X} (hA : A ∈ 𝒰) {S : Set X} (hAS : A.val ⊆ closure S) :
    ∃ F : Set X, ∃ hFf : F.Finite, F ⊆ S ∧ ∃ hF : F.Nonempty,
      (⟨F, hFf.isClosed, hF⟩ : VietorisHyperspace X) ∈ 𝒰 := by
  obtain ⟨U₀, 𝒱, hU₀, hAU₀, h𝒱f, h𝒱, hB⟩ :=
    OpenProblems.Solutions.WijsmanBaire.exists_basic_nhd h𝒰 hA
  -- every open set meeting `A` inside `U₀` contains a point of `S`
  have pick : ∀ V : Set X, IsOpen V → (A.val ∩ V).Nonempty → ∃ s ∈ S, s ∈ U₀ ∩ V := by
    intro V hV ⟨a, haA, haV⟩
    obtain ⟨s, hs, hsS⟩ := mem_closure_iff.1 (hAS haA) (U₀ ∩ V) (hU₀.inter hV) ⟨hAU₀ haA, haV⟩
    exact ⟨s, hsS, hs⟩
  obtain ⟨a, haA⟩ := A.property.2
  obtain ⟨s₀, hs₀S, hs₀U⟩ := pick univ isOpen_univ ⟨a, haA, trivial⟩
  have : Nonempty X := ⟨a⟩
  choose! f hfS hfU using pick
  set F : Set X := insert s₀ (f '' 𝒱) with hFdef
  have hFf : F.Finite := (h𝒱f.image f).insert s₀
  have hFS : F ⊆ S := by
    rintro x (rfl | ⟨V, hV, rfl⟩)
    exacts [hs₀S, hfS V (h𝒱 V hV).1 (h𝒱 V hV).2]
  refine ⟨F, hFf, hFS, insert_nonempty _ _, hB _ ?_ ?_⟩
  · rintro x (rfl | ⟨V, hV, rfl⟩)
    exacts [hs₀U.1, (hfU V (h𝒱 V hV).1 (h𝒱 V hV).2).1]
  · intro V hV
    exact ⟨f V, Or.inr ⟨V, hV, rfl⟩, (hfU V (h𝒱 V hV).1 (h𝒱 V hV).2).2⟩

/-- Boundary bumping for a closed set: in a compact preconnected subset `C` of a compact
Hausdorff space, the closure of the component in `C \ F` of a point `y ∈ C \ F` meets `F`, for a
closed set `F` meeting `C`. -/
theorem closure_connectedComponentIn_diff_inter_nonempty [T2Space X] [CompactSpace X]
    {C F : Set X} (hCc : IsPreconnected C) (hC : IsCompact C) (hF : IsClosed F)
    (hCF : (C ∩ F).Nonempty) {y : X} (hy : y ∈ C \ F) :
    (closure (connectedComponentIn (C \ F) y) ∩ F).Nonempty := by
  by_contra hne
  rw [not_nonempty_iff_eq_empty, ← disjoint_iff_inter_eq_empty] at hne
  -- separate `F` from the closure of the component by an open set `U`
  obtain ⟨U, V, hU, hV, hFU, hLV, hUV⟩ :=
    normal_separation hF isClosed_closure hne.symm
  have hy' : y ∈ C \ U := ⟨hy.1, fun hyU => Set.disjoint_left.1 hUV hyU
    (hLV (subset_closure (mem_connectedComponentIn hy)))⟩
  obtain ⟨w, hwL, hwU⟩ := connectedComponentIn_diff_inter_closure_nonempty hCc hC hU
    (hCF.mono (inter_subset_inter_right _ hFU)) hy'
  have hsub : connectedComponentIn (C \ U) y ⊆ connectedComponentIn (C \ F) y :=
    connectedComponentIn_mono y (sdiff_subset_sdiff_right hFU)
  have hwV : w ∈ V := hLV (subset_closure (hsub hwL))
  exact Set.disjoint_left.1 (hUV.closure_left hV) hwU hwV

end TopologyByExample.OpenProblems.Solutions.JonesTContinuous
