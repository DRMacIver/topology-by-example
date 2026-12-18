/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Resolved.Helpers.WijsmanBaire
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Separation.Regular
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.JonesTContinuous`

Consolidated from 7 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: JonesTContinuous/Basic.lean
section _Consolidated_001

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
      simp only [vinsert, insert_subset_iff, hGU, and_true, ofPred_mem_eq]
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
    simp only [vpair, insert_subset_iff, singleton_subset_iff, mem_ofPred_eq, mem_prod]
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
  simpa only [Function.comp_apply, hτT] using this

/-- Lower semicontinuity: along a continuous family `g` in `2^X`, the set of parameters `y` with
`T(g y) ∩ V ≠ ∅` is open, for open `V`. -/
theorem isOpen_inter (h : JonesTCont X) {Y : Type*} [TopologicalSpace Y]
    {g : Y → VietorisHyperspace X} (hg : Continuous g) {V : Set X} (hV : IsOpen V) :
    IsOpen {y | (jonesT (g y).val ∩ V).Nonempty} := by
  obtain ⟨τ, hτ, hτT⟩ := h
  have := (continuous_vietoris_iff.1 (hτ.comp hg)).2 V hV
  simpa only [Function.comp_apply, hτT] using this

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

end
end _Consolidated_001

-- Source: JonesTContinuous/Localization.lean
section _Consolidated_002

/-!
# A localization lemma for Jones's set function `T`

In a compact Hausdorff connected space `X` we prove (`jonesT_union_inter_subset`): if `U` is open,
`closure U` misses `B`, and the frontier of `U` misses `T(A ∪ B)`, then `T(A ∪ B) ∩ U ⊆ T(A)`.
So the part of `T(A ∪ B)` cut off by `U` does not depend on `B`. The proof glues a continuum
neighbourhood of a point of `U` missing `A` with finitely many continua covering the frontier
of `U` and missing `A ∪ B`; the glued closed set has finitely many components.

Consequences: every nonempty relatively clopen part of `T(A)` meets `A`
(`eq_empty_of_jonesT_eq_union`); `T({x})` is connected (`isConnected_jonesT_singleton`); and a
splitting criterion for `T(A ∪ B) = T(A) ∪ T(B)` (`jonesT_union_subset_of_separated`).

The connectedness of `T({x})` is used in the proof of Theorem 3.4 of J. Camargo and
C. Uzcátegui, *Continuity of the Jones' set function T*, Proc. Amer. Math. Soc. 145 (2017)
893–899 (arXiv:1511.07083, read). The localization lemma and the proofs in this file are our own
arguments; S. Macías's book *Topics on Continua* (2005), where facts of this kind are treated,
was not obtained. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.JonesTContinuous

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] [ConnectedSpace X]

omit [ConnectedSpace X] in
/-- **Localization lemma.** If `U` is open, `closure U` misses `B` and `frontier U` misses
`T(A ∪ B)`, then `T(A ∪ B) ∩ U ⊆ T(A)`. -/
theorem jonesT_union_inter_subset {A B U : Set X} (hU : IsOpen U)
    (hB : Disjoint (closure U) B) (hFr : Disjoint (frontier U) (jonesT (A ∪ B))) :
    jonesT (A ∪ B) ∩ U ⊆ jonesT A := by
  classical
  rintro z ⟨hzT, hzU⟩
  by_contra hzA
  obtain ⟨W, hWc, hWn, hzW, hWA⟩ := notMem_jonesT.1 hzA
  have : Nonempty X := ⟨z⟩
  have hcov : ∀ w ∈ frontier U, ∃ K : Set X,
      IsCompact K ∧ IsConnected K ∧ w ∈ interior K ∧ Disjoint K (A ∪ B) :=
    fun w hw => notMem_jonesT.1 fun h => Set.disjoint_left.1 hFr hw h
  choose! K hKc hKn hwK hKd using hcov
  obtain ⟨t, htF, hFt⟩ := isClosed_frontier.isCompact.elim_nhds_subcover (fun w => interior (K w))
    fun w hw => isOpen_interior.mem_nhds (hwK w hw)
  set G : Set X := (W ∩ closure U) ∪ ⋃ w ∈ t, K w with hGdef
  have hGc : IsClosed G :=
    (hWc.isClosed.inter isClosed_closure).union
      (isClosed_biUnion_finset fun w hw => (hKc w (htF w hw)).isClosed)
  have hKG : ∀ w ∈ t, K w ⊆ G := fun w hw =>
    subset_union_of_subset_right (subset_biUnion_of_mem (u := fun w => K w) hw) _
  have hzG : z ∈ G := Or.inl ⟨interior_subset hzW, subset_closure hzU⟩
  -- every point of `G` lies in the component of `z` or of some `w ∈ t`
  have hrep : ∀ g ∈ G, g ∈ connectedComponentIn G z ∨
      ∃ w ∈ t, g ∈ connectedComponentIn G w := by
    intro g hg
    rcases hg with ⟨hgW, hgU⟩ | hg
    · by_cases hWU : W ⊆ closure U
      · left
        exact hWn.isPreconnected.subset_connectedComponentIn (interior_subset hzW)
          (fun x hx => Or.inl ⟨hx, hWU hx⟩) hgW
      · right
        have hne : (W ∩ (closure U)ᶜ).Nonempty := by
          rcases not_subset.1 hWU with ⟨x, hxW, hxU⟩
          exact ⟨x, hxW, hxU⟩
        have hg' : g ∈ W \ (closure U)ᶜ := ⟨hgW, fun h => h hgU⟩
        obtain ⟨v, hvL, hvcl⟩ := connectedComponentIn_diff_inter_closure_nonempty
          hWn.isPreconnected hWc isClosed_closure.isOpen_compl hne hg'
        have hvW : v ∈ W \ (closure U)ᶜ := connectedComponentIn_subset _ _ hvL
        have hvF : v ∈ frontier U := by
          rw [hU.frontier_eq]
          refine ⟨not_not.1 hvW.2, fun hvU => ?_⟩
          rw [closure_compl] at hvcl
          exact hvcl (interior_mono subset_closure (hU.interior_eq.symm ▸ hvU))
        obtain ⟨w, hwt, hvw⟩ := mem_iUnion₂.1 (hFt hvF)
        refine ⟨w, hwt, ?_⟩
        have hpre : IsPreconnected (connectedComponentIn (W \ (closure U)ᶜ) g ∪ K w) :=
          isPreconnected_connectedComponentIn.union v hvL (interior_subset hvw)
            (hKn w (htF w hwt)).isPreconnected
        have hsub : connectedComponentIn (W \ (closure U)ᶜ) g ∪ K w ⊆ G := by
          refine union_subset (fun x hx => ?_) (hKG w hwt)
          have hx' := connectedComponentIn_subset _ _ hx
          exact Or.inl ⟨hx'.1, not_not.1 hx'.2⟩
        exact hpre.subset_connectedComponentIn
          (Or.inr (interior_subset (hwK w (htF w hwt)))) hsub
          (Or.inl (mem_connectedComponentIn hg'))
    · right
      obtain ⟨w, hwt, hgw⟩ := mem_iUnion₂.1 hg
      exact ⟨w, hwt, (hKn w (htF w hwt)).isPreconnected.subset_connectedComponentIn
        (interior_subset (hwK w (htF w hwt))) (hKG w hwt) hgw⟩
  set Wz := connectedComponentIn G z with hWz
  -- the components of points of `t` that miss `Wz`
  set R : Set X := ⋃ w ∈ t.filter (fun w => Disjoint (connectedComponentIn G w) Wz),
    connectedComponentIn G w
  have hRc : IsClosed R :=
    isClosed_biUnion_finset fun w _ => isClosed_connectedComponentIn_of_isClosed hGc w
  have hzR : z ∉ R := by
    intro hz
    obtain ⟨w, hw, hzw⟩ := mem_iUnion₂.1 hz
    exact Set.disjoint_left.1 (Finset.mem_filter.1 hw).2 hzw (mem_connectedComponentIn hzG)
  have hO : (interior W ∩ U) \ R ⊆ Wz := by
    rintro x ⟨⟨hxW, hxU⟩, hxR⟩
    have hxG : x ∈ G := Or.inl ⟨interior_subset hxW, subset_closure hxU⟩
    rcases hrep x hxG with hx | ⟨w, hwt, hxw⟩
    · exact hx
    · by_cases hdis : Disjoint (connectedComponentIn G w) Wz
      · exact absurd (mem_iUnion₂.2 ⟨w, Finset.mem_filter.2 ⟨hwt, hdis⟩, hxw⟩) hxR
      · obtain ⟨y, hyw, hyz⟩ := not_disjoint_iff.1 hdis
        have e1 : connectedComponentIn G w = connectedComponentIn G y :=
          connectedComponentIn_eq hyw
        have e2 : connectedComponentIn G z = connectedComponentIn G y :=
          connectedComponentIn_eq hyz
        change x ∈ connectedComponentIn G z
        rw [e2, ← e1]
        exact hxw
  have hzint : z ∈ interior Wz :=
    interior_mono hO ((isOpen_interior.inter hU).sdiff hRc |>.interior_eq.symm ▸ ⟨⟨hzW, hzU⟩, hzR⟩)
  have hWzA : Disjoint Wz (A ∪ B) := by
    refine Set.disjoint_left.2 fun x hx hxAB => ?_
    rcases connectedComponentIn_subset G z hx with ⟨hxW, hxU⟩ | hx'
    · rcases hxAB with hxA | hxB
      · exact Set.disjoint_left.1 hWA hxW hxA
      · exact Set.disjoint_left.1 hB hxU hxB
    · obtain ⟨w, hwt, hxw⟩ := mem_iUnion₂.1 hx'
      exact Set.disjoint_left.1 (hKd w (htF w hwt)) hxw hxAB
  obtain ⟨y, hyW, hyAB⟩ := hzT Wz (isClosed_connectedComponentIn_of_isClosed hGc z).isCompact
    (isConnected_connectedComponentIn_iff.2 hzG) hzint
  exact Set.disjoint_left.1 hWzA hyW hyAB

/-- Every relatively clopen part of `T(A)` missing `A` is empty. -/
theorem eq_empty_of_jonesT_eq_union {A P Q : Set X} (hP : IsClosed P) (hQ : IsClosed Q)
    (hPQ : Disjoint P Q) (hcov : jonesT A = P ∪ Q) (hQA : Disjoint Q A) : Q = ∅ := by
  obtain ⟨U, V, hU, hV, hQU, hPV, hUV⟩ := normal_separation hQ hP hPQ.symm
  have hAP : A ⊆ P := fun a ha => by
    have : a ∈ P ∪ Q := hcov ▸ subset_jonesT A ha
    exact this.resolve_right fun haQ => Set.disjoint_left.1 hQA haQ ha
  have hclU : Disjoint (closure U) V := (hUV.symm.closure_right hV).symm
  have hsub := jonesT_union_inter_subset (A := ∅) (B := A) hU
    (hclU.mono_right (hAP.trans hPV)) (by
      rw [empty_union, hcov]
      refine Set.disjoint_left.2 fun x hxF hx => ?_
      rcases hx with hxP | hxQ
      · exact Set.disjoint_left.1 hclU (frontier_subset_closure hxF) (hPV hxP)
      · rw [hU.frontier_eq] at hxF
        exact hxF.2 (hQU hxQ))
  rw [empty_union, jonesT_empty] at hsub
  refine eq_empty_of_subset_empty fun q hq => hsub ⟨?_, hQU hq⟩
  rw [hcov]
  exact Or.inr hq

/-- `T({x})` is connected. -/
theorem isConnected_jonesT_singleton (x : X) : IsConnected (jonesT ({x} : Set X)) := by
  refine ⟨⟨x, subset_jonesT _ rfl⟩, ?_⟩
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro u v hu hv hcov hdis
  set s := jonesT ({x} : Set X)
  have hs : IsClosed s := isClosed_jonesT _
  have hxs : x ∈ s := subset_jonesT _ rfl
  have key : ∀ u v : Set X, IsClosed u → IsClosed v → s ⊆ u ∪ v → s ∩ (u ∩ v) = ∅ → x ∈ u →
      s ⊆ u := by
    intro u v hu hv hcov hdis hxu
    have hQ : s ∩ v = ∅ := by
      refine eq_empty_of_jonesT_eq_union (A := {x}) (hs.inter hu) (hs.inter hv) ?_ ?_ ?_
      · refine Set.disjoint_left.2 fun y hyu hyv => ?_
        have : y ∈ s ∩ (u ∩ v) := ⟨hyu.1, hyu.2, hyv.2⟩
        rwa [hdis] at this
      · ext y
        constructor
        · intro hy
          rcases hcov hy with h | h
          exacts [Or.inl ⟨hy, h⟩, Or.inr ⟨hy, h⟩]
        · rintro (h | h)
          exacts [h.1, h.1]
      · refine Set.disjoint_left.2 fun y hy hyx => ?_
        rw [mem_singleton_iff.1 hyx] at hy
        have : x ∈ s ∩ (u ∩ v) := ⟨hxs, hxu, hy.2⟩
        rwa [hdis] at this
    intro y hy
    rcases hcov hy with h | h
    · exact h
    · have : y ∈ s ∩ v := ⟨hy, h⟩
      rw [hQ] at this
      exact absurd this (notMem_empty y)
  rcases hcov hxs with hxu | hxv
  · exact Or.inl (key u v hu hv hcov hdis hxu)
  · refine Or.inr (key v u hv hu (by rwa [union_comm]) (by rwa [inter_comm v u]) hxv)

omit [ConnectedSpace X] in
/-- **Splitting criterion.** If `T(A ∪ B) ⊆ U ∪ V` for open `U, V` with disjoint closures,
`B` misses `closure U` and `A` misses `closure V`, then `T(A ∪ B) ⊆ T(A) ∪ T(B)`. -/
theorem jonesT_union_subset_of_separated {A B U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : Disjoint (closure U) (closure V)) (hBU : Disjoint B (closure U))
    (hAV : Disjoint A (closure V)) (hT : jonesT (A ∪ B) ⊆ U ∪ V) :
    jonesT (A ∪ B) ⊆ jonesT A ∪ jonesT B := by
  have hfr : ∀ {U V : Set X}, IsOpen U → Disjoint (closure U) (closure V) →
      jonesT (A ∪ B) ⊆ U ∪ V → Disjoint (frontier U) (jonesT (A ∪ B)) := by
    intro U V hU hUV hT
    refine Set.disjoint_left.2 fun x hxF hxT => ?_
    rcases hT hxT with hxU | hxV
    · rw [hU.frontier_eq] at hxF
      exact hxF.2 hxU
    · exact Set.disjoint_left.1 hUV (frontier_subset_closure hxF) (subset_closure hxV)
  have h1 := jonesT_union_inter_subset hU hBU.symm (hfr hU hUV hT)
  have hT' : jonesT (A ∪ B) ⊆ V ∪ U := by rw [union_comm V]; exact hT
  have h2 := jonesT_union_inter_subset (A := B) (B := A) hV hAV.symm
    (by rw [union_comm]; exact hfr hV hUV.symm hT')
  rw [union_comm B A] at h2
  intro x hx
  rcases hT hx with hxU | hxV
  exacts [Or.inl (h1 ⟨hx, hxU⟩), Or.inr (h2 ⟨hx, hxV⟩)]

end TopologyByExample.OpenProblems.Solutions.JonesTContinuous

end
end _Consolidated_002

-- Source: JonesTContinuous/Decomposition.lean
section _Consolidated_003

/-!
# Continuity of Jones's set function `T`: the decomposition into blocks

Let `X` be a compact Hausdorff connected space for which Jones's set function `T` is continuous on
the Vietoris hyperspace `2^X`. We prove:

* `JonesTCont.inter_interior_nonempty`: if `x ∈ T(C)` for a nonempty closed `C`, then `C` meets
  the interior of every compact connected set `W` with `x` in its interior;
* `JonesTCont.jonesT_jonesT`: `T` is idempotent on closed sets;
* `JonesTCont.exists_jonesT_singleton_minimal`: every `T({x})` contains a point `x₀` with
  `T({z}) = T({x₀})` for all `z ∈ T({x₀})` (a Zorn argument);
* `JonesTCont.jonesT_singleton_eq`: the sets `T({x})` partition `X`, that is `T({z}) = T({x})`
  whenever `z ∈ T({x})`; hence the relation `y ∈ T({x})` is symmetric
  (`JonesTCont.mem_jonesT_singleton_comm`) and distinct blocks are disjoint
  (`JonesTCont.disjoint_jonesT_singleton`);
* `JonesTCont.eq_univ_of_interior_nonempty`: a block with nonempty interior is all of `X`;
* `JonesTCont.interior_jonesT_singleton_eq_empty`: if `X` is the union of two proper
  subcontinua, every block has empty interior.

References: J. Camargo and C. Uzcátegui, *Continuity of the Jones' set function T*, Proc. Amer.
Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083), read in full. The partition theorem (their
Theorem 3.4) and the empty-interior theorem (their Theorem 3.12) follow the paper, rewritten with
open sets instead of sequences and for compact Hausdorff rather than metric spaces; the case of
a disconnected set of minimal blocks in Theorem 3.4 is shortened, and the case `T({p}) = X` of
Theorem 3.12 (where the paper cites S. Macías, *Topics on Continua*, 2005, Theorem 3.1.34) is
done by a direct argument. Idempotence (cited in the paper from the same book, Theorem 3.2.8) and
the existence of a minimal block (cited from S. Macías, Colloq. Math. 109 (2007) 163–170,
Theorem 3.7) are proved here by our own arguments; those two sources were not obtained. Not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.JonesTContinuous

variable {X : Type*} [TopologicalSpace X]

/-- The family `x ↦ {x}` as a map into `2^X`. -/
def vsing [T1Space X] (x : X) : VietorisHyperspace X :=
  ⟨{x}, isClosed_singleton, singleton_nonempty x⟩

/-- The underlying set of `vsing x`. -/
theorem vsing_val [T1Space X] (x : X) : (vsing x).val = {x} := rfl

/-- `x ↦ {x}` is continuous into `2^X`. -/
theorem continuous_vsing [T1Space X] : Continuous (vsing (X := X)) := by
  refine continuous_vietoris_iff.2 ⟨fun U hU => ?_, fun U hU => ?_⟩
  · convert hU using 1
    ext x
    simp only [vsing, singleton_subset_iff, ofPred_mem_eq]
  · convert hU using 1
    ext x
    simp only [vsing, singleton_inter_nonempty, ofPred_mem_eq]

namespace JonesTCont

variable [T2Space X]

/-- The set of `x` with `T({x}) ⊆ U` is open, for open `U`. -/
theorem isOpen_singleton_subset (h : JonesTCont X) {U : Set X} (hU : IsOpen U) :
    IsOpen {x : X | jonesT ({x} : Set X) ⊆ U} :=
  h.isOpen_subset continuous_vsing hU

/-- The set of `x` with `T({x})` meeting `V` is open, for open `V`. -/
theorem isOpen_singleton_inter (h : JonesTCont X) {V : Set X} (hV : IsOpen V) :
    IsOpen {x : X | (jonesT ({x} : Set X) ∩ V).Nonempty} :=
  h.isOpen_inter continuous_vsing hV

/-- If `x ∈ T(C)` for a nonempty closed set `C` and `W` is a compact connected set with `x` in
its interior, then `C` meets the interior of `W`. -/
theorem inter_interior_nonempty (h : JonesTCont X) {C : Set X} (hC : IsClosed C)
    (hne : C.Nonempty) {x : X} (hx : x ∈ jonesT C) {W : Set X} (hWc : IsCompact W)
    (hWn : IsConnected W) (hxW : x ∈ interior W) : (C ∩ interior W).Nonempty := by
  by_contra hCW
  rw [not_nonempty_iff_eq_empty, ← disjoint_iff_inter_eq_empty] at hCW
  have hCcl : C ⊆ closure Wᶜ := by
    rw [closure_compl]
    exact fun c hc hcW => Set.disjoint_left.1 hCW hc hcW
  obtain ⟨F, hFf, hFW, hFne, hFT⟩ := exists_finite_mem (h.isOpen_inter_vietoris isOpen_interior)
    (A := ⟨C, hC, hne⟩) ⟨x, hx, hxW⟩ hCcl
  obtain ⟨y, hyT, hyW⟩ := hFT
  obtain ⟨w, hwW, hwF⟩ := hyT W hWc hWn hyW
  exact hFW hwF hwW

variable [CompactSpace X] [ConnectedSpace X]

/-- **Idempotence.** `T(T(A)) = T(A)` for closed `A`. -/
theorem jonesT_jonesT (h : JonesTCont X) {A : Set X} (hA : IsClosed A) :
    jonesT (jonesT A) = jonesT A := by
  refine Subset.antisymm (fun x hx K hKc hKn hxK => ?_) (subset_jonesT _)
  rcases A.eq_empty_or_nonempty with rfl | hAne
  · rw [jonesT_empty, jonesT_empty] at hx
    exact absurd hx (notMem_empty x)
  obtain ⟨y, hyT, hyK⟩ := h.inter_interior_nonempty (isClosed_jonesT A)
    (hAne.mono (subset_jonesT A)) hx hKc hKn hxK
  exact hyT K hKc hKn hyK

/-- `T(A)` is saturated: if `y ∈ T(A)` for closed `A`, then `T({y}) ⊆ T(A)`. -/
theorem jonesT_singleton_subset (h : JonesTCont X) {A : Set X} (hA : IsClosed A) {y : X}
    (hy : y ∈ jonesT A) : jonesT ({y} : Set X) ⊆ jonesT A := by
  rw [← h.jonesT_jonesT hA]
  exact jonesT_mono (singleton_subset_iff.2 hy)

/-- Every `T({x})` contains a point `x₀` whose block `T({x₀})` is minimal: `T({z}) = T({x₀})`
for every `z ∈ T({x₀})`. -/
theorem exists_jonesT_singleton_minimal (h : JonesTCont X) (x : X) :
    ∃ x₀ ∈ jonesT ({x} : Set X), ∀ z ∈ jonesT ({x₀} : Set X),
      jonesT ({z} : Set X) = jonesT {x₀} := by
  set S : Set (Set X) := {s | ∃ z ∈ jonesT ({x} : Set X), s = jonesT ({z} : Set X)}
  have hxS : jonesT ({x} : Set X) ∈ S := ⟨x, subset_jonesT _ rfl, rfl⟩
  obtain ⟨m, -, hmin⟩ := zorn_superset_nonempty S (fun c hcS hc hcne => by
    have : Nonempty c := hcne.to_subtype
    have hI : (⋂₀ c).Nonempty := by
      refine IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
        (fun a ha b hb => ?_) (fun s hs => ?_) (fun s hs => ?_) (fun s hs => ?_)
      · rcases hc.total ha hb with hab | hab
        exacts [⟨a, ha, subset_rfl, hab⟩, ⟨b, hb, hab, subset_rfl⟩]
      · obtain ⟨z, -, rfl⟩ := hcS hs
        exact ⟨z, subset_jonesT _ rfl⟩
      · obtain ⟨z, -, rfl⟩ := hcS hs
        exact (isClosed_jonesT _).isCompact
      · obtain ⟨z, -, rfl⟩ := hcS hs
        exact isClosed_jonesT _
    obtain ⟨w, hw⟩ := hI
    obtain ⟨s₀, hs₀⟩ := hcne
    obtain ⟨z₀, hz₀, rfl⟩ := hcS hs₀
    refine ⟨jonesT {w}, ⟨w, h.jonesT_singleton_subset isClosed_singleton hz₀ (hw _ hs₀), rfl⟩,
      fun s hs => ?_⟩
    obtain ⟨z, -, rfl⟩ := hcS hs
    exact h.jonesT_singleton_subset isClosed_singleton (hw _ hs)) _ hxS
  obtain ⟨x₀, hx₀, rfl⟩ := hmin.prop
  refine ⟨x₀, hx₀, fun z hz => ?_⟩
  have hsub := h.jonesT_singleton_subset isClosed_singleton hz
  exact hmin.eq_of_subset
    ⟨z, h.jonesT_singleton_subset isClosed_singleton hx₀ hz, rfl⟩ hsub

/-- The set of points whose block is minimal, in the sense of
`exists_jonesT_singleton_minimal`. -/
def minimalBlocks (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∀ z ∈ jonesT ({x} : Set X), jonesT ({z} : Set X) = jonesT ({x} : Set X)}

omit [T2Space X] [CompactSpace X] [ConnectedSpace X] in
/-- The block of a point of `minimalBlocks X` lies in `minimalBlocks X`. -/
theorem jonesT_singleton_subset_minimalBlocks {x : X} (hx : x ∈ minimalBlocks X) :
    jonesT ({x} : Set X) ⊆ minimalBlocks X := by
  intro y hy z hz
  rw [hx y hy] at hz ⊢
  exact hx z hz

/-- Every block meets `minimalBlocks X`. -/
theorem jonesT_singleton_inter_minimalBlocks (h : JonesTCont X) (y : X) :
    (jonesT ({y} : Set X) ∩ minimalBlocks X).Nonempty := by
  obtain ⟨x₀, hx₀, hmin⟩ := h.exists_jonesT_singleton_minimal y
  exact ⟨x₀, hx₀, hmin⟩

/-- `minimalBlocks X` is closed. -/
theorem isClosed_minimalBlocks (h : JonesTCont X) : IsClosed (minimalBlocks X) := by
  refine closure_subset_iff_isClosed.1 fun x hx z hz => ?_
  by_contra hne
  have hzx := h.jonesT_singleton_subset isClosed_singleton hz
  obtain ⟨y, hyx, hyz⟩ : ∃ y ∈ jonesT ({x} : Set X), y ∉ jonesT ({z} : Set X) := by
    by_contra hall
    push Not at hall
    exact hne (Subset.antisymm hzx hall)
  obtain ⟨V, O, hV, hO, hyV, hzO, hVO⟩ := normal_separation isClosed_singleton (isClosed_jonesT _)
    (disjoint_singleton_left.2 hyz)
  set Nz := {z' : X | jonesT ({z'} : Set X) ⊆ O}
  have hNz : IsOpen Nz := h.isOpen_singleton_subset hO
  have hN : IsOpen ({x' : X | (jonesT ({x'} : Set X) ∩ Nz).Nonempty} ∩
      {x' : X | (jonesT ({x'} : Set X) ∩ V).Nonempty}) :=
    (h.isOpen_singleton_inter hNz).inter (h.isOpen_singleton_inter hV)
  obtain ⟨x', ⟨⟨z', hz'x', hz'N⟩, ⟨v, hvx', hvV⟩⟩, hx'M⟩ :=
    mem_closure_iff.1 hx _ hN ⟨⟨z, hz, hzO⟩, ⟨y, hyx, hyV (mem_singleton y)⟩⟩
  have hv : v ∈ jonesT ({z'} : Set X) := by rw [hx'M z' hz'x']; exact hvx'
  exact Set.disjoint_left.1 hVO hvV (hz'N hv)

/-- If `minimalBlocks X = N ∪ N'` with `N`, `N'` disjoint and closed, then the set of points whose
block misses `N` is closed. -/
theorem isClosed_setOf_disjoint (h : JonesTCont X) {N N' : Set X} (hN : IsClosed N)
    (hN' : IsClosed N') (hM : minimalBlocks X = N ∪ N') (hNN' : Disjoint N N') :
    IsClosed {x : X | Disjoint (jonesT ({x} : Set X)) N} := by
  obtain ⟨U, U', hU, hU', hNU, hNU', hUU'⟩ := normal_separation hN hN' hNN'
  have hblock : ∀ n ∈ N, jonesT ({n} : Set X) ⊆ U := by
    intro n hn
    have hnM : n ∈ minimalBlocks X := hM ▸ Or.inl hn
    refine (isConnected_jonesT_singleton n).isPreconnected.subset_left_of_subset_union hU hU'
      hUU' ?_ ⟨n, subset_jonesT _ rfl, hNU hn⟩
    refine (jonesT_singleton_subset_minimalBlocks hnM).trans ?_
    rw [hM]
    exact union_subset_union hNU hNU'
  refine closure_subset_iff_isClosed.1 fun x hx => ?_
  change Disjoint _ _
  rw [Set.disjoint_left]
  intro m hmx hmN
  set V := {z : X | jonesT ({z} : Set X) ⊆ U}
  have hV : IsOpen V := h.isOpen_singleton_subset hU
  obtain ⟨x', ⟨z, hzx', hzV⟩, hx'⟩ :=
    mem_closure_iff.1 hx _ (h.isOpen_singleton_inter hV) ⟨m, hmx, hblock m hmN⟩
  obtain ⟨m', hm'z, hm'M⟩ := h.jonesT_singleton_inter_minimalBlocks z
  have hm'N : m' ∈ N := by
    rw [hM] at hm'M
    exact hm'M.resolve_right fun hm'N' => Set.disjoint_left.1 hUU' (hzV hm'z) (hNU' hm'N')
  exact Set.disjoint_left.1 hx'
    (h.jonesT_singleton_subset isClosed_singleton hzx' hm'z) hm'N

/-- `minimalBlocks X` is preconnected. -/
theorem isPreconnected_minimalBlocks (h : JonesTCont X) : IsPreconnected (minimalBlocks X) := by
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro u v hu hv hcov hdis
  by_contra hne
  push Not at hne
  obtain ⟨⟨a, haM, hau⟩, ⟨b, hbM, hbv⟩⟩ : (minimalBlocks X \ u).Nonempty ∧
      (minimalBlocks X \ v).Nonempty := ⟨not_subset.1 hne.1, not_subset.1 hne.2⟩
  have hav : a ∈ v := (hcov haM).resolve_left hau
  have hbu : b ∈ u := (hcov hbM).resolve_right hbv
  set N := minimalBlocks X ∩ u
  set N' := minimalBlocks X ∩ v
  have hM : minimalBlocks X = N ∪ N' := by
    ext y
    constructor
    · intro hy
      rcases hcov hy with h1 | h1
      exacts [Or.inl ⟨hy, h1⟩, Or.inr ⟨hy, h1⟩]
    · rintro (h1 | h1)
      exacts [h1.1, h1.1]
  have hNN' : Disjoint N N' := by
    refine Set.disjoint_left.2 fun y hy hy' => ?_
    have : y ∈ minimalBlocks X ∩ (u ∩ v) := ⟨hy.1, hy.2, hy'.2⟩
    rw [hdis] at this
    exact this
  have hMc := h.isClosed_minimalBlocks
  set R := {x : X | Disjoint (jonesT ({x} : Set X)) N}
  have hRcl : IsClosed R := h.isClosed_setOf_disjoint (hMc.inter hu) (hMc.inter hv) hM hNN'
  have hRo : IsOpen R := by
    convert h.isOpen_singleton_subset (hMc.inter hu).isOpen_compl using 1
    ext x
    exact subset_compl_iff_disjoint_right.symm
  -- `a ∈ N'`, whose block lies in `N'`, is in `R`; `b ∈ N` is not
  have haR : a ∈ R := by
    have hsub := jonesT_singleton_subset_minimalBlocks haM
    refine Set.disjoint_left.2 fun y hy hyN => ?_
    have hpre := (isConnected_jonesT_singleton a).isPreconnected
    have hy' : y ∈ N := hyN
    have hsplit : jonesT ({a} : Set X) ⊆ v := by
      have hcov' : jonesT ({a} : Set X) ⊆ u ∪ v := hsub.trans hcov
      have hdis' : jonesT ({a} : Set X) ∩ (u ∩ v) = ∅ :=
        eq_empty_of_subset_empty fun w ⟨hw, hwuv⟩ => by
          have : w ∈ minimalBlocks X ∩ (u ∩ v) := ⟨hsub hw, hwuv⟩
          rwa [hdis] at this
      rcases isPreconnected_iff_subset_of_disjoint_closed.1 hpre u v hu hv hcov' hdis' with
        h1 | h1
      · exact absurd (h1 (subset_jonesT _ rfl)) fun hau' => by
          have : a ∈ minimalBlocks X ∩ (u ∩ v) := ⟨haM, hau', hav⟩
          rw [hdis] at this
          exact this
      · exact h1
    have : y ∈ minimalBlocks X ∩ (u ∩ v) := ⟨hy'.1, hy'.2, hsplit hy⟩
    rw [hdis] at this
    exact this
  have hbR : b ∉ R := fun hb =>
    Set.disjoint_left.1 hb (subset_jonesT _ (mem_singleton b)) ⟨hbM, hbu⟩
  rcases isClopen_iff.1 ⟨hRcl, hRo⟩ with hR | hR
  · rw [hR] at haR
    exact haR
  · exact hbR (hR ▸ mem_univ b)

/-- Every point lies in `minimalBlocks X`. -/
theorem minimalBlocks_eq_univ (h : JonesTCont X) : minimalBlocks X = univ := by
  refine eq_univ_of_forall fun y => ?_
  by_contra hy
  obtain ⟨x₀, hx₀y, hx₀M⟩ := h.jonesT_singleton_inter_minimalBlocks y
  obtain ⟨U, V, hU, hV, hMU, hyV, hUV⟩ := normal_separation h.isClosed_minimalBlocks
    isClosed_singleton (disjoint_singleton_right.2 hy)
  set W' := {z : X | jonesT ({z} : Set X) ⊆ U}
  have hW' : IsOpen W' := h.isOpen_singleton_subset hU
  set S := minimalBlocks X ∪ ⋃ z ∈ W', jonesT ({z} : Set X)
  have hSpre : IsPreconnected S := by
    refine isPreconnected_of_forall x₀ fun w hw => ?_
    rcases hw with hwM | hw
    · exact ⟨minimalBlocks X, subset_union_left, hx₀M, hwM, h.isPreconnected_minimalBlocks⟩
    · obtain ⟨z, hzW, hwz⟩ := mem_iUnion₂.1 hw
      obtain ⟨m, hmz, hmM⟩ := h.jonesT_singleton_inter_minimalBlocks z
      refine ⟨minimalBlocks X ∪ jonesT {z},
        union_subset_union_right _ (subset_biUnion_of_mem (u := fun z => jonesT {z}) hzW),
        Or.inl hx₀M, Or.inr hwz, ?_⟩
      exact h.isPreconnected_minimalBlocks.union m hmM hmz
        (isConnected_jonesT_singleton z).isPreconnected
  have hSU : S ⊆ U := union_subset hMU (iUnion₂_subset fun z hz => hz)
  set K := closure S
  have hyK : y ∉ K := fun hyK =>
    Set.disjoint_left.1 (hUV.closure_left hV) (closure_mono hSU hyK) (hyV (mem_singleton y))
  have hW'S : W' ⊆ S := fun z hz =>
    Or.inr (mem_iUnion₂.2 ⟨z, hz, subset_jonesT _ (mem_singleton z)⟩)
  have hx₀K : x₀ ∈ interior K :=
    interior_mono (hW'S.trans subset_closure)
      (hW'.interior_eq.symm ▸ (jonesT_singleton_subset_minimalBlocks hx₀M).trans hMU)
  obtain ⟨k, hkK, hky⟩ := hx₀y K isClosed_closure.isCompact
    ⟨⟨x₀, interior_subset hx₀K⟩, hSpre.closure⟩ hx₀K
  rw [mem_singleton_iff.1 hky] at hkK
  exact hyK hkK

/-- **Partition.** If `z ∈ T({x})` then `T({z}) = T({x})`. -/
theorem jonesT_singleton_eq (h : JonesTCont X) {x z : X} (hz : z ∈ jonesT ({x} : Set X)) :
    jonesT ({z} : Set X) = jonesT {x} := by
  have hx : x ∈ minimalBlocks X := h.minimalBlocks_eq_univ ▸ mem_univ x
  exact hx z hz

/-- **Symmetry.** `y ∈ T({x})` iff `x ∈ T({y})`. -/
theorem mem_jonesT_singleton_comm (h : JonesTCont X) {x y : X} :
    y ∈ jonesT ({x} : Set X) ↔ x ∈ jonesT ({y} : Set X) := by
  constructor
  · intro hy
    rw [h.jonesT_singleton_eq hy]
    exact subset_jonesT _ rfl
  · intro hx
    rw [h.jonesT_singleton_eq hx]
    exact subset_jonesT _ rfl

/-- Two blocks that meet are equal. -/
theorem jonesT_singleton_eq_of_inter (h : JonesTCont X) {x y : X}
    (hne : (jonesT ({x} : Set X) ∩ jonesT {y}).Nonempty) :
    jonesT ({x} : Set X) = jonesT {y} := by
  obtain ⟨z, hzx, hzy⟩ := hne
  rw [← h.jonesT_singleton_eq hzx, h.jonesT_singleton_eq hzy]

/-- Distinct blocks are disjoint: if `y ∉ T({x})` then `T({x})` and `T({y})` are disjoint. -/
theorem disjoint_jonesT_singleton (h : JonesTCont X) {x y : X}
    (hxy : y ∉ jonesT ({x} : Set X)) : Disjoint (jonesT ({x} : Set X)) (jonesT {y}) := by
  rw [Set.disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty]
  intro hne
  rw [h.jonesT_singleton_eq_of_inter hne] at hxy
  exact hxy (subset_jonesT _ rfl)

/-- A block with nonempty interior is the whole space. -/
theorem eq_univ_of_interior_nonempty (h : JonesTCont X) {p : X}
    (hp : (interior (jonesT ({p} : Set X))).Nonempty) : jonesT ({p} : Set X) = univ := by
  by_contra hne
  have hnotopen : ¬IsOpen (jonesT ({p} : Set X)) := fun ho =>
    (isClopen_iff.1 ⟨isClosed_jonesT _, ho⟩).elim
      (fun he => (he ▸ subset_jonesT {p} (mem_singleton p) : p ∈ (∅ : Set X))) hne
  obtain ⟨x₀, hx₀, hx₀i⟩ : ∃ x₀ ∈ jonesT ({p} : Set X), x₀ ∉ interior (jonesT {p}) := by
    by_contra hall
    push Not at hall
    exact hnotopen (interior_eq_iff_isOpen.1 (Subset.antisymm interior_subset hall))
  set O := interior (jonesT ({p} : Set X))
  have hN : IsOpen {x' : X | (jonesT ({x'} : Set X) ∩ O).Nonempty} :=
    h.isOpen_singleton_inter isOpen_interior
  have hx₀N : x₀ ∈ {x' : X | (jonesT ({x'} : Set X) ∩ O).Nonempty} := by
    change (jonesT ({x₀} : Set X) ∩ O).Nonempty
    rw [h.jonesT_singleton_eq hx₀]
    exact hp.mono fun w hw => ⟨interior_subset hw, hw⟩
  obtain ⟨x', hx'N, hx'p⟩ : ∃ x' ∈ {x' : X | (jonesT ({x'} : Set X) ∩ O).Nonempty},
      x' ∉ jonesT ({p} : Set X) := by
    by_contra hall
    push Not at hall
    exact hx₀i (interior_mono hall (hN.interior_eq.symm ▸ hx₀N))
  obtain ⟨w, hwx', hwO⟩ := hx'N
  have heq := h.jonesT_singleton_eq_of_inter ⟨w, hwx', interior_subset hwO⟩
  exact hx'p (heq ▸ subset_jonesT _ (mem_singleton x'))

/-- **Empty interior.** If `X` is the union of two proper subcontinua, every block `T({p})` has
empty interior. -/
theorem interior_jonesT_singleton_eq_empty (h : JonesTCont X)
    (hdec : ∃ A B : Set X, IsCompact A ∧ IsConnected A ∧ A ≠ univ ∧ IsCompact B ∧
      IsConnected B ∧ B ≠ univ ∧ A ∪ B = univ) (p : X) :
    interior (jonesT ({p} : Set X)) = ∅ := by
  obtain ⟨A, B, hAc, hAn, hAu, hBc, -, hBu, hAB⟩ := hdec
  rw [← not_nonempty_iff_eq_empty]
  intro hp
  have huniv := h.eq_univ_of_interior_nonempty hp
  obtain ⟨y, hyB⟩ := (ne_univ_iff_exists_notMem B).1 hBu
  obtain ⟨x, hxA⟩ := (ne_univ_iff_exists_notMem A).1 hAu
  have hBcA : Bᶜ ⊆ A := fun z hz => ((hAB ▸ mem_univ z : z ∈ A ∪ B)).resolve_right hz
  have hyA : y ∈ interior A := interior_mono hBcA (hBc.isClosed.isOpen_compl.interior_eq.symm ▸ hyB)
  have hxp : x ∈ jonesT ({p} : Set X) := huniv ▸ mem_univ x
  have hyx : y ∈ jonesT ({x} : Set X) := by
    rw [h.jonesT_singleton_eq hxp, huniv]
    exact mem_univ y
  obtain ⟨z, hzA, hzx⟩ := hyx A hAc hAn hyA
  rw [mem_singleton_iff.1 hzx] at hzA
  exact hxA hzA

end JonesTCont

end TopologyByExample.OpenProblems.Solutions.JonesTContinuous

end
end _Consolidated_003

-- Source: JonesTContinuous/KContinuous.lean
section _Consolidated_004

/-!
# Continuity of Jones's set function `T` implies continuity of `K`

For a continuum `X` and `A ⊆ X`, Jones's set function `K(A)` is the intersection of all
subcontinua `W` of `X` with `A ⊆ int W`. We prove:

* `isOpen_jonesK_subset`: on every compact Hausdorff connected space, `K` is upper
  semicontinuous on the Vietoris hyperspace `2^X`;
* `JonesTCont.isOpen_jonesK_inter`: if `T` is continuous, `K` is lower semicontinuous;
* `JonesTCont.continuous_vjonesK`: hence, if `T` is continuous, so is `K`.

The lower semicontinuity uses only two consequences of the continuity of `T`: the symmetry
`y ∈ T({x}) ↔ x ∈ T({y})` and the openness of `{x | T({x}) ∩ U ≠ ∅}` for open `U` (from
`TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition`). Given
`p ∈ K(A) ∩ U`, either `p` lies in `T({a})` for some `a ∈ A`, and then every `A'` near `A` has a
point `a'` with `T({a'}) ⊆ K(A')` meeting `U`; or no `T({a})` contains `p`, and then by symmetry
finitely many subcontinua `C_j` missing `p` have interiors covering `A`. For every `A'` meeting
each `int C_j`, a subcontinuum `W` with `A' ⊆ int W` and `p ∉ W` would give the subcontinuum
`W ∪ ⋃ C_j` with `A` in its interior and `p` outside it, so `p ∈ K(A')`.

This answers Bellamy's Problem 149 in the continuum-theory list of W. Lewis, *Problems from
Topology Proceedings* (2003). The deduction of the continuity of `K` from the symmetry above is
our own argument; no published source recording the answer was found. S. Macías, *A note on the
set functions T and K*, Topology Proc. 46 (2015) 55–65, and his book *Set Function T* (Springer,
2021) were not obtained and may treat the question. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.JonesTContinuous

variable {X : Type*} [TopologicalSpace X]

/-- Jones's set function `K(A)`: the intersection of all compact connected sets `W` with
`A ⊆ interior W`. -/
def jonesK (A : Set X) : Set X :=
  ⋂₀ {W : Set X | IsCompact W ∧ IsConnected W ∧ A ⊆ interior W}

/-- Membership in `K(A)`, unfolded. -/
theorem mem_jonesK {A : Set X} {x : X} :
    x ∈ jonesK A ↔ ∀ W : Set X, IsCompact W → IsConnected W → A ⊆ interior W → x ∈ W :=
  ⟨fun h W hc hn hA => h W ⟨hc, hn, hA⟩, fun h W ⟨hc, hn, hA⟩ => h W hc hn hA⟩

/-- `A ⊆ K(A)`. -/
theorem subset_jonesK (A : Set X) : A ⊆ jonesK A :=
  fun _ ha => mem_jonesK.2 fun _ _ _ hA => interior_subset (hA ha)

/-- `K(A)` is closed in a Hausdorff space. -/
theorem isClosed_jonesK [T2Space X] (A : Set X) : IsClosed (jonesK A) :=
  isClosed_sInter fun _ hW => hW.1.isClosed

/-- `K` as a self-map of `2^X`. -/
def vjonesK [T2Space X] (A : VietorisHyperspace X) : VietorisHyperspace X :=
  ⟨jonesK A.val, isClosed_jonesK _, A.property.2.mono (subset_jonesK _)⟩

/-- The underlying set of `vjonesK A`. -/
theorem vjonesK_val [T2Space X] (A : VietorisHyperspace X) : (vjonesK A).val = jonesK A.val :=
  rfl

/-- **Upper semicontinuity of `K`.** On a compact Hausdorff space, the set of `A ∈ 2^X` with
`K(A) ⊆ U` is open, for open `U`. -/
theorem isOpen_jonesK_subset [T2Space X] [CompactSpace X] {U : Set X} (hU : IsOpen U) :
    IsOpen {A : VietorisHyperspace X | jonesK A.val ⊆ U} := by
  refine isOpen_iff_forall_mem_open.2 fun A hA => ?_
  set 𝒲 := {W : Set X | IsCompact W ∧ IsConnected W ∧ A.val ⊆ interior W}
  have hst : Disjoint Uᶜ (⋂ W : 𝒲, (W : Set X)) := by
    rw [← sInter_eq_iInter]
    exact Set.disjoint_left.2 fun x hxU hxK => hxU (hA hxK)
  obtain ⟨u, hu⟩ := hU.isClosed_compl.isCompact.elim_finite_subfamily_closed
    (fun W : 𝒲 => (W : Set X)) (fun W => W.property.1.isClosed) hst
  refine ⟨{B | B.val ⊆ ⋂ W ∈ u, interior (W : Set X)}, fun B hB x hx => ?_,
    OpenProblems.Solutions.WijsmanBaire.isOpen_upper
      (isOpen_biInter_finset fun _ _ => isOpen_interior),
    subset_iInter₂ fun W _ => W.property.2.2⟩
  by_contra hxU
  refine Set.disjoint_left.1 hu hxU (mem_iInter₂.2 fun W hW => ?_)
  exact mem_jonesK.1 hx W W.property.1 W.property.2.1 (hB.trans (iInter₂_subset W hW))

namespace JonesTCont

variable [T2Space X] [CompactSpace X] [ConnectedSpace X]

/-- If `T` is continuous, `a ∈ A` and `z ∈ T({a})`, then `z ∈ K(A)`. -/
theorem mem_jonesK_of_mem_jonesT (h : JonesTCont X) {A : Set X} {a z : X} (ha : a ∈ A)
    (hz : z ∈ jonesT ({a} : Set X)) : z ∈ jonesK A := by
  refine mem_jonesK.2 fun W hWc hWn hAW => ?_
  obtain ⟨w, hwW, hw⟩ := (h.mem_jonesT_singleton_comm.1 hz) W hWc hWn (hAW ha)
  exact (mem_singleton_iff.1 hw) ▸ hwW

/-- **Lower semicontinuity of `K`.** If `T` is continuous, the set of `A ∈ 2^X` with `K(A)`
meeting `U` is open, for open `U`. -/
theorem isOpen_jonesK_inter (h : JonesTCont X) {U : Set X} (hU : IsOpen U) :
    IsOpen {A : VietorisHyperspace X | (jonesK A.val ∩ U).Nonempty} := by
  refine isOpen_iff_forall_mem_open.2 fun A ⟨p, hpK, hpU⟩ => ?_
  by_cases hT : ∃ a ∈ A.val, p ∈ jonesT ({a} : Set X)
  · -- `p` lies in the block of a point of `A`.
    obtain ⟨a, ha, hpa⟩ := hT
    refine ⟨{B | (B.val ∩ {x | (jonesT ({x} : Set X) ∩ U).Nonempty}).Nonempty},
      fun B ⟨b, hb, z, hz, hzU⟩ => ⟨z, mem_jonesK_of_mem_jonesT h hb hz, hzU⟩,
      OpenProblems.Solutions.WijsmanBaire.isOpen_lower (h.isOpen_singleton_inter hU),
      ⟨a, ha, p, hpa, hpU⟩⟩
  · -- Otherwise every point of `A` has a subcontinuum neighbourhood missing `p`.
    push Not at hT
    have hC : ∀ a ∈ A.val, ∃ C : Set X,
        IsCompact C ∧ IsConnected C ∧ a ∈ interior C ∧ p ∉ C := by
      intro a ha
      have hap : a ∉ jonesT ({p} : Set X) := fun hap => hT a ha (h.mem_jonesT_singleton_comm.1 hap)
      obtain ⟨C, hCc, hCn, haC, hCp⟩ := notMem_jonesT.1 hap
      exact ⟨C, hCc, hCn, haC, fun hpC => Set.disjoint_left.1 hCp hpC rfl⟩
    choose! C hCc hCn hCa hCp using hC
    obtain ⟨t, htA, hcov⟩ := A.property.1.isCompact.elim_nhds_subcover (fun a => interior (C a))
      fun a ha => isOpen_interior.mem_nhds (hCa a ha)
    refine ⟨⋂ a ∈ t, {B | (B.val ∩ interior (C a)).Nonempty}, fun B hB => ⟨p, ?_, hpU⟩,
      isOpen_biInter_finset fun a _ =>
        OpenProblems.Solutions.WijsmanBaire.isOpen_lower isOpen_interior,
      mem_iInter₂.2 fun a ha => ⟨a, htA a ha, hCa a (htA a ha)⟩⟩
    have hB' : ∀ a ∈ t, (B.val ∩ interior (C a)).Nonempty := fun a ha => mem_iInter₂.1 hB a ha
    refine mem_jonesK.2 fun W hWc hWn hBW => ?_
    by_contra hpW
    set W' := W ∪ ⋃ a ∈ t, C a
    have hW'c : IsCompact W' :=
      hWc.union (t.isCompact_biUnion fun a ha => hCc a (htA a ha))
    obtain ⟨w₀, hw₀⟩ := hWn.nonempty
    have hW'n : IsConnected W' := by
      refine ⟨⟨w₀, Or.inl hw₀⟩, isPreconnected_of_forall w₀ fun y hy => ?_⟩
      rcases hy with hyW | hy
      · exact ⟨W, subset_union_left, hw₀, hyW, hWn.isPreconnected⟩
      · obtain ⟨a, ha, hya⟩ := mem_iUnion₂.1 hy
        obtain ⟨b, hbB, hbC⟩ := hB' a ha
        refine ⟨W ∪ C a, union_subset_union_right _ (subset_biUnion_of_mem (u := C) ha),
          Or.inl hw₀, Or.inr hya, ?_⟩
        exact hWn.isPreconnected.union b (interior_subset (hBW hbB)) (interior_subset hbC)
          (hCn a (htA a ha)).isPreconnected
    have hAW' : A.val ⊆ interior W' := fun x hx => by
      obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.1 (hcov hx)
      exact interior_mono (subset_union_right.trans' (subset_biUnion_of_mem (u := C) ha)) hxa
    rcases mem_jonesK.1 hpK W' hW'c hW'n hAW' with hp | hp
    · exact hpW hp
    · obtain ⟨a, ha, hpa⟩ := mem_iUnion₂.1 hp
      exact hCp a (htA a ha) hpa

/-- **Continuity of `K`.** If Jones's set function `T` is continuous on a compact Hausdorff
connected space, so is `K`, as a self-map of the Vietoris hyperspace `2^X`. -/
theorem continuous_vjonesK (h : JonesTCont X) : Continuous (vjonesK (X := X)) :=
  continuous_vietoris_iff.2 ⟨fun _ hU => isOpen_jonesK_subset hU,
    fun _ hU => isOpen_jonesK_inter h hU⟩

end JonesTCont

end TopologyByExample.OpenProblems.Solutions.JonesTContinuous

end
end _Consolidated_004

-- Source: JonesTContinuous/Pairs.lean
section _Consolidated_005

/-!
# Additivity of Jones's set function `T` on pairs

Let `X` be a compact Hausdorff connected space for which `T` is continuous on the Vietoris
hyperspace `2^X`. We prove `T({a, b}) = T({a}) ∪ T({b})` for all `a, b`
(`JonesTCont.jonesT_pair`). Call a pair `(a, b)` *bad* if this fails. The argument:

* the bad pairs form an open subset of `X × X` (`JonesTCont.isOpen_badPairs`), and a pair with
  `T({a}) ∩ T({b}) = ∅` that is not bad has a neighbourhood of pairs that are not bad
  (by the splitting criterion `jonesT_union_subset_of_separated`); so for fixed `a`, a
  preconnected set missing `T({a})` that contains one `b` with `(a, b)` bad consists of such
  points (`JonesTCont.bad_of_isPreconnected`);
* `T({a, b})` is connected for a bad pair (`JonesTCont.isPreconnected_jonesT_pair_of_bad`);
* if `(a, b)` is bad, `X` is connected im kleinen at the block `T({a})`
  (`JonesTCont.isCikAt_of_bad`): every open set containing `T({a})` contains a continuum whose
  interior contains `T({a})`;
* finally a point `y ∈ T({a, b}) \ (T({a}) ∪ T({b}))` would give a contradiction, by boundary
  bumping in the continuum `T({a, b})`.

We also introduce the saturation `jonesSat A = ⋃ a ∈ A, T({a})` and its basic properties.

Additivity under continuity of `T` is Corollary 3.8 of J. Camargo and C. Uzcátegui, *Continuity of
the Jones' set function T*, Proc. Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083, read),
derived there from their Theorem 3.7 and from results of S. Macías (Colloq. Math. 109 (2007)
163–170, Theorem 3.4; *Topics on Continua*, 2005, Corollary 3.2.15), which were not obtained. The
argument here is our own and does not follow that route. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.JonesTContinuous

variable {X : Type*} [TopologicalSpace X]

/-- The saturation of `A` by the sets `T({y})`: the points `y` with `T({y})` meeting `A`. When
`T` is continuous this is `⋃ a ∈ A, T({a})` (`JonesTCont.jonesSat_eq_biUnion`). -/
def jonesSat (A : Set X) : Set X :=
  {y | (jonesT ({y} : Set X) ∩ A).Nonempty}

/-- Membership in `jonesSat A`, unfolded. -/
theorem mem_jonesSat {A : Set X} {y : X} :
    y ∈ jonesSat A ↔ (jonesT ({y} : Set X) ∩ A).Nonempty :=
  Iff.rfl

/-- `A ⊆ jonesSat A`. -/
theorem subset_jonesSat (A : Set X) : A ⊆ jonesSat A :=
  fun a ha => ⟨a, subset_jonesT _ rfl, ha⟩

/-- `jonesSat` is monotone. -/
theorem jonesSat_mono {A B : Set X} (h : A ⊆ B) : jonesSat A ⊆ jonesSat B :=
  fun _ hy => hy.mono (inter_subset_inter_right _ h)

/-- `jonesSat` commutes with binary unions. -/
theorem jonesSat_union (A B : Set X) : jonesSat (A ∪ B) = jonesSat A ∪ jonesSat B := by
  ext y
  simp only [jonesSat, mem_ofPred_eq, mem_union, inter_union_distrib_left, union_nonempty]

/-- If a preconnected set `S` meets the open set `B`, and every point of `S` outside `B` is an
interior point of the complement of `B`, then `S ⊆ B`. -/
theorem mem_of_isPreconnected {S B : Set X} (hS : IsPreconnected S) (hB : IsOpen B)
    (hgood : ∀ z ∈ S, z ∉ B → z ∈ interior Bᶜ) {b z : X} (hbS : b ∈ S) (hbB : b ∈ B)
    (hzS : z ∈ S) : z ∈ B := by
  by_contra hzB
  obtain ⟨w, -, hwB, hwB'⟩ := hS B (interior Bᶜ) hB isOpen_interior
    (fun w hw => (em (w ∈ B)).elim Or.inl fun h => Or.inr (hgood w hw h))
    ⟨b, hbS, hbB⟩ ⟨z, hzS, hgood z hzS hzB⟩
  exact interior_subset hwB' hwB

/-- Two disjoint closed sets of a normal space lie in open sets with disjoint closures. -/
theorem exists_open_closure_disjoint [NormalSpace X] {P Q : Set X} (hP : IsClosed P)
    (hQ : IsClosed Q) (hPQ : Disjoint P Q) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ P ⊆ U ∧ Q ⊆ V ∧ Disjoint (closure U) (closure V) := by
  obtain ⟨U₀, V₀, hU₀, hV₀, hPU, hQV, hUV⟩ := normal_separation hP hQ hPQ
  obtain ⟨U, hU, hPU', hUU⟩ := normal_exists_closure_subset hP hU₀ hPU
  obtain ⟨V, hV, hQV', hVV⟩ := normal_exists_closure_subset hQ hV₀ hQV
  exact ⟨U, V, hU, hV, hPU', hQV', hUV.mono hUU hVV⟩

section CompactT2

variable [CompactSpace X] [T2Space X]

/-- The splitting criterion in the form used below: if `A ⊆ U`, `B ⊆ V` and `T(A ∪ B) ⊆ U ∪ V`
for open sets `U`, `V` with disjoint closures, then `T(A ∪ B) ⊆ T(A) ∪ T(B)`. -/
theorem jonesT_union_subset_of_subset_open {A B U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : Disjoint (closure U) (closure V)) (hAU : A ⊆ U) (hBV : B ⊆ V)
    (hT : jonesT (A ∪ B) ⊆ U ∪ V) : jonesT (A ∪ B) ⊆ jonesT A ∪ jonesT B :=
  jonesT_union_subset_of_separated hU hV hUV (hUV.symm.mono_left (hBV.trans subset_closure))
    (hUV.mono_left (hAU.trans subset_closure)) hT

/-- If `T({x, y})` is covered by disjoint closed sets `P ∋ x` and `Q ∋ y`, then
`T({x, y}) ⊆ T({x}) ∪ T({y})`. -/
theorem jonesT_pair_subset_of_split {x y : X} {P Q : Set X} (hP : IsClosed P) (hQ : IsClosed Q)
    (hPQ : Disjoint P Q) (hcov : jonesT ({x, y} : Set X) ⊆ P ∪ Q) (hx : x ∈ P) (hy : y ∈ Q) :
    jonesT ({x, y} : Set X) ⊆ jonesT {x} ∪ jonesT {y} := by
  obtain ⟨U, V, hU, hV, hPU, hQV, hUV⟩ := exists_open_closure_disjoint hP hQ hPQ
  rw [insert_eq] at hcov ⊢
  exact jonesT_union_subset_of_subset_open hU hV hUV (singleton_subset_iff.2 (hPU hx))
    (singleton_subset_iff.2 (hQV hy)) (hcov.trans (union_subset_union hPU hQV))

/-- Along a continuous family `g` in `2^X`, the parameters `y` with `T(g y) ⊄ k y` form an open
set, when the sets `k y` are closed and depend upper semicontinuously on `y`. -/
theorem JonesTCont.isOpen_setOf_not_subset (h : JonesTCont X) {Y : Type*} [TopologicalSpace Y]
    {g : Y → VietorisHyperspace X} (hg : Continuous g) {k : Y → Set X}
    (hkc : ∀ y, IsClosed (k y)) (hk : ∀ U : Set X, IsOpen U → IsOpen {y | k y ⊆ U}) :
    IsOpen {y | ¬ jonesT (g y).val ⊆ k y} := by
  rw [isOpen_iff_forall_mem_open]
  intro y₀ hy₀
  obtain ⟨x, hxT, hxk⟩ := not_subset.1 hy₀
  obtain ⟨V, U, hV, hU, hxV, hkU, hVU⟩ :=
    normal_separation isClosed_singleton (hkc y₀) (disjoint_singleton_left.2 hxk)
  refine ⟨{y | k y ⊆ U} ∩ {y | (jonesT (g y).val ∩ V).Nonempty}, ?_,
    (hk U hU).inter (h.isOpen_inter hg hV), hkU, x, hxT, hxV rfl⟩
  rintro y ⟨hyU, w, hwT, hwV⟩ hsub
  exact disjoint_left.1 hVU hwV (hyU (hsub hwT))

end CompactT2

variable (X) in
/-- The pairs `(a, b)` for which `T({a, b}) ⊄ T({a}) ∪ T({b})`. -/
def badPairs : Set (X × X) :=
  {p | ¬ jonesT ({p.1, p.2} : Set X) ⊆ jonesT {p.1} ∪ jonesT ({p.2} : Set X)}

/-- Being a bad pair is symmetric. -/
theorem badPairs_swap {a b : X} (hab : (a, b) ∈ badPairs X) : (b, a) ∈ badPairs X := by
  intro h
  apply hab
  rw [pair_comm, union_comm]
  exact h

/-- `X` is *connected im kleinen at* `K` if every open set containing `K` contains a continuum
whose interior contains `K`. -/
def IsCikAt (K : Set X) : Prop :=
  ∀ O : Set X, IsOpen O → K ⊆ O →
    ∃ W : Set X, IsCompact W ∧ IsConnected W ∧ K ⊆ interior W ∧ W ⊆ O

/-- If `X` is connected im kleinen at `T({y})`, `A` is closed and `y ∈ T(A)`, then `T({y})`
meets `A`. -/
theorem IsCikAt.inter_nonempty {y : X} (hcik : IsCikAt (jonesT ({y} : Set X))) {A : Set X}
    (hA : IsClosed A) (hy : y ∈ jonesT A) : (jonesT ({y} : Set X) ∩ A).Nonempty := by
  by_contra hne
  obtain ⟨W, hWc, hWn, hTW, hWO⟩ := hcik Aᶜ hA.isOpen_compl
    fun w hw hwA => hne ⟨w, hw, hwA⟩
  obtain ⟨w, hwW, hwA⟩ := hy W hWc hWn (hTW (subset_jonesT _ rfl))
  exact hWO hwW hwA

variable [CompactSpace X] [T2Space X] [ConnectedSpace X]

namespace JonesTCont

/-- `y ∈ jonesSat A` iff `y ∈ T({a})` for some `a ∈ A`. -/
theorem mem_jonesSat_iff (h : JonesTCont X) {A : Set X} {y : X} :
    y ∈ jonesSat A ↔ ∃ a ∈ A, y ∈ jonesT ({a} : Set X) := by
  constructor
  · rintro ⟨a, hay, haA⟩
    exact ⟨a, haA, h.mem_jonesT_singleton_comm.1 hay⟩
  · rintro ⟨a, haA, hya⟩
    exact ⟨a, h.mem_jonesT_singleton_comm.1 hya, haA⟩

/-- `jonesSat A = ⋃ a ∈ A, T({a})`. -/
theorem jonesSat_eq_biUnion (h : JonesTCont X) (A : Set X) :
    jonesSat A = ⋃ a ∈ A, jonesT ({a} : Set X) := by
  ext y
  simp only [h.mem_jonesSat_iff, mem_iUnion₂, exists_prop]

/-- `T({a}) ⊆ jonesSat A` for `a ∈ A`. -/
theorem jonesT_singleton_subset_jonesSat (h : JonesTCont X) {A : Set X} {a : X} (ha : a ∈ A) :
    jonesT ({a} : Set X) ⊆ jonesSat A :=
  fun _ hy => h.mem_jonesSat_iff.2 ⟨a, ha, hy⟩

/-- `jonesSat A ⊆ T(A)`. -/
theorem jonesSat_subset_jonesT (h : JonesTCont X) (A : Set X) : jonesSat A ⊆ jonesT A := by
  rintro y ⟨a, hay, haA⟩
  have hy : y ∈ jonesT ({a} : Set X) := by
    rw [h.jonesT_singleton_eq hay]
    exact subset_jonesT _ rfl
  exact jonesT_mono (singleton_subset_iff.2 haA) hy

omit [CompactSpace X] [ConnectedSpace X] in
/-- `jonesSat A` is closed for closed `A`. -/
theorem isClosed_jonesSat (h : JonesTCont X) {A : Set X} (hA : IsClosed A) :
    IsClosed (jonesSat A) := by
  rw [← isOpen_compl_iff]
  convert h.isOpen_subset continuous_vsing hA.isOpen_compl using 1
  ext y
  change ¬ (jonesT ({y} : Set X) ∩ A).Nonempty ↔ jonesT ({y} : Set X) ⊆ Aᶜ
  rw [subset_compl_iff_disjoint_right, disjoint_iff_inter_eq_empty, not_nonempty_iff_eq_empty]

/-- If `T({a})` and `T({b})` meet, the pair `(a, b)` is not bad. -/
theorem jonesT_pair_subset_of_inter (h : JonesTCont X) {a b : X}
    (hab : (jonesT ({a} : Set X) ∩ jonesT {b}).Nonempty) :
    jonesT ({a, b} : Set X) ⊆ jonesT {a} ∪ jonesT {b} := by
  obtain ⟨c, hca, hcb⟩ := hab
  have hba : jonesT ({b} : Set X) = jonesT {a} :=
    (h.jonesT_singleton_eq hcb).symm.trans (h.jonesT_singleton_eq hca)
  have hsub : ({a, b} : Set X) ⊆ jonesT {a} :=
    insert_subset_iff.2 ⟨subset_jonesT _ rfl, singleton_subset_iff.2 (hba ▸ subset_jonesT _ rfl)⟩
  exact ((jonesT_mono hsub).trans (h.jonesT_jonesT isClosed_singleton |>.le)).trans
    subset_union_left

omit [ConnectedSpace X] in
/-- The bad pairs form an open set. -/
theorem isOpen_badPairs (h : JonesTCont X) : IsOpen (badPairs X) := by
  refine h.isOpen_setOf_not_subset continuous_vpair (fun p => (isClosed_jonesT _).union
    (isClosed_jonesT _)) fun U hU => ?_
  simp only [union_subset_iff, ofPred_and]
  exact (h.isOpen_subset (continuous_vsing.comp continuous_fst) hU).inter
    (h.isOpen_subset (continuous_vsing.comp continuous_snd) hU)

omit [ConnectedSpace X] in
/-- A pair `(a, b)` that is not bad, with `T({a}) ∩ T({b}) = ∅`, has a neighbourhood of pairs
that are not bad. -/
theorem mem_interior_compl_badPairs (h : JonesTCont X) {a b : X} (hab : (a, b) ∉ badPairs X)
    (hdis : Disjoint (jonesT ({a} : Set X)) (jonesT {b})) :
    (a, b) ∈ interior (badPairs X)ᶜ := by
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ :=
    exists_open_closure_disjoint (isClosed_jonesT _) (isClosed_jonesT _) hdis
  have hgood : jonesT ({a, b} : Set X) ⊆ U ∪ V :=
    (not_not.1 hab).trans (union_subset_union haU hbV)
  refine mem_interior.2 ⟨{p | jonesT (vpair p).val ⊆ U ∪ V} ∩
    ({p | jonesT ((vsing ∘ Prod.fst) p).val ⊆ U} ∩ {p | jonesT ((vsing ∘ Prod.snd) p).val ⊆ V}),
    ?_, (h.isOpen_subset continuous_vpair (hU.union hV)).inter
      ((h.isOpen_subset (continuous_vsing.comp continuous_fst) hU).inter
        (h.isOpen_subset (continuous_vsing.comp continuous_snd) hV)), hgood, haU, hbV⟩
  rintro p ⟨h1, h2, h3⟩ hbad
  apply hbad
  have h2' : ({p.1} : Set X) ⊆ U := singleton_subset_iff.2 (h2 (subset_jonesT _ rfl))
  have h3' : ({p.2} : Set X) ⊆ V := singleton_subset_iff.2 (h3 (subset_jonesT _ rfl))
  have h1' : jonesT ({p.1} ∪ {p.2} : Set X) ⊆ U ∪ V := by rw [← insert_eq]; exact h1
  have := jonesT_union_subset_of_subset_open hU hV hUV h2' h3' h1'
  rwa [← insert_eq] at this

/-- For fixed `a`, a preconnected set `S` missing `T({a})` and containing a point `b` with
`(a, b)` bad consists of points `z` with `(a, z)` bad. -/
theorem bad_of_isPreconnected (h : JonesTCont X) {a : X} {S : Set X} (hS : IsPreconnected S)
    (hSa : Disjoint S (jonesT ({a} : Set X))) {b z : X} (hb : b ∈ S)
    (hbad : (a, b) ∈ badPairs X) (hz : z ∈ S) : (a, z) ∈ badPairs X := by
  have hcont : Continuous (Prod.mk a : X → X × X) := continuous_const.prodMk continuous_id
  refine mem_of_isPreconnected (B := Prod.mk a ⁻¹' badPairs X) hS
    (h.isOpen_badPairs.preimage hcont) (fun w hw hwB => ?_) hb hbad hz
  rw [← preimage_compl]
  refine preimage_interior_subset_interior_preimage hcont ?_
  exact h.mem_interior_compl_badPairs hwB (h.disjoint_jonesT_singleton
    fun hwa => disjoint_left.1 hSa hw hwa)

/-- For a bad pair, `T({a})` and `T({b})` are disjoint. -/
theorem disjoint_of_bad (h : JonesTCont X) {a b : X} (hab : (a, b) ∈ badPairs X) :
    Disjoint (jonesT ({a} : Set X)) (jonesT {b}) := by
  rw [disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty]
  exact fun hne => hab (h.jonesT_pair_subset_of_inter hne)

/-- For a bad pair `(a, b)`, `T({a, b})` is preconnected. -/
theorem isPreconnected_jonesT_pair_of_bad {a b : X}
    (hab : (a, b) ∈ badPairs X) : IsPreconnected (jonesT ({a, b} : Set X)) := by
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro u v hu hv hcov hdis
  set s := jonesT ({a, b} : Set X) with hs_def
  have hs : IsClosed s := isClosed_jonesT _
  have hPQ : Disjoint (s ∩ u) (s ∩ v) := disjoint_left.2 fun y hyu hyv => by
    have : y ∈ s ∩ (u ∩ v) := ⟨hyu.1, hyu.2, hyv.2⟩
    rw [hdis] at this
    exact this
  have hseq : s = (s ∩ u) ∪ (s ∩ v) := by
    rw [← inter_union_distrib_left]
    exact (inter_eq_left.2 hcov).symm
  by_cases hQ : Disjoint (s ∩ v) ({a, b} : Set X)
  · left
    have hQe := eq_empty_of_jonesT_eq_union (hs.inter hu) (hs.inter hv) hPQ hseq hQ
    intro y hy
    refine (hcov hy).resolve_right fun hyv => ?_
    have : y ∈ s ∩ v := ⟨hy, hyv⟩
    rw [hQe] at this
    exact this
  by_cases hP : Disjoint (s ∩ u) ({a, b} : Set X)
  · right
    have hPe := eq_empty_of_jonesT_eq_union (hs.inter hv) (hs.inter hu) hPQ.symm
      (hseq.trans (union_comm _ _)) hP
    intro y hy
    refine (hcov hy).resolve_left fun hyu => ?_
    have : y ∈ s ∩ u := ⟨hy, hyu⟩
    rw [hPe] at this
    exact this
  exfalso
  obtain ⟨x, hxQ, hx⟩ := not_disjoint_iff.1 hQ
  obtain ⟨x', hxP, hx'⟩ := not_disjoint_iff.1 hP
  apply hab
  have hcov' : s ⊆ (s ∩ u) ∪ (s ∩ v) := hseq.le
  simp only [mem_insert_iff, mem_singleton_iff] at hx hx'
  rcases hx with rfl | rfl <;> rcases hx' with rfl | rfl
  · exact absurd hxQ (disjoint_left.1 hPQ hxP)
  · exact jonesT_pair_subset_of_split (hs.inter hv) (hs.inter hu) hPQ.symm
      (hcov'.trans (union_comm _ _).le) hxQ hxP
  · exact jonesT_pair_subset_of_split (hs.inter hu) (hs.inter hv) hPQ hcov' hxP hxQ
  · exact absurd hxQ (disjoint_left.1 hPQ hxP)

/-- If `(a, b)` is a bad pair, `X` is connected im kleinen at `T({a})`. -/
theorem isCikAt_of_bad (h : JonesTCont X) {a b : X} (hab : (a, b) ∈ badPairs X) :
    IsCikAt (jonesT ({a} : Set X)) := by
  intro O hO haO
  have hdis := h.disjoint_of_bad hab
  obtain ⟨U, hU, haU, hUO⟩ := normal_exists_closure_subset (isClosed_jonesT _) hO haO
  have hC : IsPreconnected (jonesT ({a, b} : Set X)) := isPreconnected_jonesT_pair_of_bad hab
  have hM : IsOpen {z | jonesT (vpair (a, z)).val ⊆ U} :=
    h.isOpen_subset (continuous_vpair.comp (continuous_const.prodMk continuous_id)) hU
  have haM : jonesT ({a} : Set X) ⊆ {z | jonesT (vpair (a, z)).val ⊆ U} := fun c hc => by
    have hsub : ({a, c} : Set X) ⊆ jonesT {a} :=
      insert_subset_iff.2 ⟨subset_jonesT _ rfl, singleton_subset_iff.2 hc⟩
    exact (jonesT_mono hsub).trans ((h.jonesT_jonesT isClosed_singleton).le.trans haU)
  have hbC : b ∈ jonesT ({a, b} : Set X) \ jonesT {a} :=
    ⟨subset_jonesT _ (Or.inr rfl), fun hb => disjoint_left.1 hdis hb (subset_jonesT _ rfl)⟩
  obtain ⟨c, hcL, hca⟩ := closure_connectedComponentIn_diff_inter_nonempty hC
    (isClosed_jonesT _).isCompact (isClosed_jonesT _)
    ⟨a, subset_jonesT _ (Or.inl rfl), subset_jonesT _ rfl⟩ hbC
  obtain ⟨z, hzM, hzL⟩ := mem_closure_iff.1 hcL _ hM (haM hca)
  have hzbad : (a, z) ∈ badPairs X :=
    h.bad_of_isPreconnected isPreconnected_connectedComponentIn
      (disjoint_left.2 fun w hw =>
        (connectedComponentIn_subset (jonesT ({a, b} : Set X) \ jonesT {a}) b hw).2)
      (mem_connectedComponentIn hbC) hab hzL
  set N : Set X := {a' | jonesT (vpair (a', z)).val ⊆ U} ∩ {a' | (a', z) ∈ badPairs X}
  have hcz : Continuous (fun a' : X => (a', z)) := continuous_id.prodMk continuous_const
  have hN : IsOpen N := (h.isOpen_subset (continuous_vpair.comp hcz) hU).inter
    (h.isOpen_badPairs.preimage hcz)
  have haN : a ∈ N := ⟨hzM, hzbad⟩
  set S : Set X := ⋃₀ ((fun a' => jonesT ({a', z} : Set X)) '' N)
  have hS : IsPreconnected S := isPreconnected_sUnion z _
    (by rintro _ ⟨a', -, rfl⟩; exact subset_jonesT _ (Or.inr rfl))
    (by rintro _ ⟨a', ha', rfl⟩; exact isPreconnected_jonesT_pair_of_bad ha'.2)
  have hSU : S ⊆ U := sUnion_subset (by rintro _ ⟨a', ha', rfl⟩; exact ha'.1)
  have haS : a ∈ S := ⟨_, ⟨a, haN, rfl⟩, subset_jonesT _ (Or.inl rfl)⟩
  have hO' : IsOpen {y | (jonesT (vsing y).val ∩ N).Nonempty} := h.isOpen_inter continuous_vsing hN
  have hsatS : {y | (jonesT (vsing y).val ∩ N).Nonempty} ⊆ S := by
    rintro y ⟨a', hay, ha'N⟩
    exact ⟨_, ⟨a', ha'N, rfl⟩, jonesT_mono (singleton_subset_iff.2 (mem_insert _ _))
      (h.mem_jonesT_singleton_comm.1 hay)⟩
  have hasat : jonesT ({a} : Set X) ⊆ {y | (jonesT (vsing y).val ∩ N).Nonempty} :=
    fun c hc => ⟨a, h.mem_jonesT_singleton_comm.1 hc, haN⟩
  exact ⟨closure S, isClosed_closure.isCompact, ⟨⟨a, subset_closure haS⟩, hS.closure⟩,
    hasat.trans (interior_maximal (hsatS.trans subset_closure) hO'),
    (closure_mono hSU).trans hUO⟩

/-- No pair is bad: `T({a, b}) ⊆ T({a}) ∪ T({b})`. -/
theorem jonesT_pair_subset (h : JonesTCont X) (a b : X) :
    jonesT ({a, b} : Set X) ⊆ jonesT {a} ∪ jonesT {b} := by
  by_contra hab
  change (a, b) ∈ badPairs X at hab
  obtain ⟨y, hyT, hyab⟩ := not_subset.1 hab
  simp only [mem_union, not_or] at hyab
  obtain ⟨hya, hyb⟩ := hyab
  have good_y : ∀ x ∈ ({a, b} : Set X), (y, x) ∉ badPairs X := by
    intro x _ hbad
    obtain ⟨w, hwy, hw⟩ := (h.isCikAt_of_bad hbad).inter_nonempty
      ((Set.finite_singleton b).insert a).isClosed hyT
    rcases hw with rfl | rfl
    · exact hya (h.mem_jonesT_singleton_comm.1 hwy)
    · exact hyb (h.mem_jonesT_singleton_comm.1 hwy)
  have hdis := h.disjoint_of_bad hab
  have hC : IsPreconnected (jonesT ({a, b} : Set X)) := isPreconnected_jonesT_pair_of_bad hab
  have hyL : y ∈ jonesT ({a, b} : Set X) \ jonesT {b} := ⟨hyT, hyb⟩
  set L := connectedComponentIn (jonesT ({a, b} : Set X) \ jonesT {b}) y
  have hLsub : L ⊆ jonesT ({a, b} : Set X) \ jonesT {b} := connectedComponentIn_subset _ _
  have hyL' : y ∈ L := mem_connectedComponentIn hyL
  by_cases hLa : (L ∩ jonesT {a}).Nonempty
  · obtain ⟨c, hcL, hca⟩ := hLa
    have hpre : IsPreconnected (L ∪ jonesT {a}) := IsPreconnected.union c hcL hca
      isPreconnected_connectedComponentIn (isConnected_jonesT_singleton a).isPreconnected
    have hdisj : Disjoint (L ∪ jonesT {a}) (jonesT ({b} : Set X)) :=
      disjoint_union_left.2 ⟨disjoint_left.2 fun w hw => (hLsub hw).2, hdis⟩
    exact good_y b (Or.inr rfl) (badPairs_swap (h.bad_of_isPreconnected hpre hdisj
      (Or.inr (subset_jonesT _ rfl)) (badPairs_swap hab) (Or.inl hyL')))
  · obtain ⟨c, hcL, hcb⟩ := closure_connectedComponentIn_diff_inter_nonempty hC
      (isClosed_jonesT _).isCompact (isClosed_jonesT _)
      ⟨b, subset_jonesT _ (Or.inr rfl), subset_jonesT _ rfl⟩ hyL
    have hpre1 : IsPreconnected (L ∪ {c}) := isPreconnected_connectedComponentIn.subset_closure
      subset_union_left (union_subset subset_closure (singleton_subset_iff.2 hcL))
    have hpre : IsPreconnected ((L ∪ {c}) ∪ jonesT {b}) := IsPreconnected.union c (Or.inr rfl)
      hcb hpre1 (isConnected_jonesT_singleton b).isPreconnected
    have hdisj : Disjoint ((L ∪ {c}) ∪ jonesT {b}) (jonesT ({a} : Set X)) := by
      refine disjoint_union_left.2 ⟨disjoint_union_left.2 ⟨?_, ?_⟩, hdis.symm⟩
      · rw [disjoint_iff_inter_eq_empty]
        exact not_nonempty_iff_eq_empty.1 hLa
      · exact disjoint_singleton_left.2 fun hca => disjoint_left.1 hdis hca hcb
    exact good_y a (Or.inl rfl) (badPairs_swap (h.bad_of_isPreconnected hpre hdisj
      (Or.inr (subset_jonesT _ rfl)) hab (Or.inl (Or.inl hyL'))))

/-- **Additivity on pairs.** `T({a, b}) = T({a}) ∪ T({b})`. -/
theorem jonesT_pair (h : JonesTCont X) (a b : X) :
    jonesT ({a, b} : Set X) = jonesT {a} ∪ jonesT {b} :=
  subset_antisymm (h.jonesT_pair_subset a b)
    (union_subset (jonesT_mono (by simp)) (jonesT_mono (by simp)))

end JonesTCont

end TopologyByExample.OpenProblems.Solutions.JonesTContinuous

end
end _Consolidated_005

-- Source: JonesTContinuous/Additive.lean
section _Consolidated_006

/-!
# Continuity of Jones's set function `T` implies additivity

Let `X` be a compact Hausdorff connected space for which `T` is continuous on the Vietoris
hyperspace `2^X`. We prove `T(A ∪ B) = T(A) ∪ T(B)` for closed `A`, `B`
(`JonesTCont.jonesT_union`). The steps:

* for finite `G`, `T(G) = ⋃ g ∈ G, T({g})` (`JonesTCont.jonesT_eq_jonesSat_of_finite`,
  `JonesTCont.jonesT_finset`), by induction on `G`. In the inductive step, with
  `T(G) = jonesSat G`, the points `b` for which `T(G ∪ {b}) ⊄ jonesSat G ∪ T({b})` form an
  open set, relatively closed in the complement of `jonesSat G`; boundary bumping brings such a
  point close to a block `T({g})`, `g ∈ G`, where one application of the splitting criterion
  together with additivity on pairs (`JonesTCont.jonesT_pair`) shows it is not bad;
* for closed `C`, `T(C) ⊆ ⋃ c ∈ C, T({c})` (`JonesTCont.jonesT_subset_biUnion`), by
  approximating `C` in `2^X` by its finite subsets and using the lower semicontinuity of `T`;
* additivity follows, since `⋃ c ∈ C, T({c}) ⊆ T(C)`.

Additivity under continuity of `T` is Corollary 3.8 of J. Camargo and C. Uzcátegui, *Continuity of
the Jones' set function T*, Proc. Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083, read),
derived there from their Theorem 3.7 and from results of S. Macías (Colloq. Math. 109 (2007)
163–170, Theorem 3.4; *Topics on Continua*, 2005, Corollary 3.2.15), which were not obtained. The
argument here is our own and does not follow that route. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.JonesTContinuous

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] [ConnectedSpace X]

namespace JonesTCont

/-- If `G` is closed and `z ∈ jonesSat G`, then `T(G ∪ {z}) ⊆ T(G)`. -/
theorem jonesT_insert_subset_of_mem (h : JonesTCont X) {G : Set X} (hGc : IsClosed G) {z : X}
    (hz : z ∈ jonesSat G) : jonesT (insert z G) ⊆ jonesT G := by
  have hsub : insert z G ⊆ jonesT G :=
    insert_subset_iff.2 ⟨h.jonesSat_subset_jonesT G hz, subset_jonesT G⟩
  exact (jonesT_mono hsub).trans (h.jonesT_jonesT hGc).le

/-- The inductive step: if `G` is finite and nonempty with `T(G) = jonesSat G`, then
`T(G ∪ {b}) ⊆ jonesSat G ∪ T({b})` for every `b`. -/
theorem jonesT_insert_subset (h : JonesTCont X) {G : Set X} (hGf : G.Finite) (hGn : G.Nonempty)
    (hG : jonesT G = jonesSat G) (b : X) :
    jonesT (insert b G) ⊆ jonesSat G ∪ jonesT {b} := by
  have hGc : IsClosed G := hGf.isClosed
  have hSc : IsClosed (jonesSat G) := h.isClosed_jonesSat hGc
  set Bad : Set X :=
    {z | ¬ jonesT (vinsert G hGc z).val ⊆ jonesSat G ∪ jonesT (vsing z).val} with hBad_def
  have hBad : IsOpen Bad := h.isOpen_setOf_not_subset (continuous_vinsert G hGc)
    (fun z => hSc.union (isClosed_jonesT _)) fun U hU => by
      simp only [union_subset_iff, ofPred_and]
      exact isOpen_const.inter (h.isOpen_subset continuous_vsing hU)
  have hins : ∀ z ∈ jonesSat G, jonesT (insert z G) ⊆ jonesSat G := fun z hz =>
    (h.jonesT_insert_subset_of_mem hGc hz).trans hG.le
  -- points of `jonesSat G` are not bad
  have hsat_good : ∀ z ∈ jonesSat G, z ∉ Bad := fun z hz hbad =>
    hbad ((hins z hz).trans subset_union_left)
  -- outside `jonesSat G`, a point that is not bad has a neighbourhood of such points
  have hopen_good : ∀ z, z ∉ jonesSat G → z ∉ Bad → z ∈ interior Badᶜ := by
    intro z hzS hzB
    have hdis : Disjoint (jonesSat G) (jonesT {z}) := disjoint_left.2 fun w hwS hwz =>
      hzS (by rw [mem_jonesSat, ← h.jonesT_singleton_eq hwz]; exact hwS)
    obtain ⟨U, V, hU, hV, hSU, hzV, hUV⟩ :=
      exists_open_closure_disjoint hSc (isClosed_jonesT _) hdis
    refine mem_interior.2 ⟨{z' | jonesT (vinsert G hGc z').val ⊆ U ∪ V} ∩
      {z' | jonesT (vsing z').val ⊆ V}, ?_,
      (h.isOpen_subset (continuous_vinsert G hGc) (hU.union hV)).inter
        (h.isOpen_subset continuous_vsing hV),
      (not_not.1 hzB).trans (union_subset_union hSU hzV), hzV⟩
    rintro z' ⟨h1, h2⟩ hbad
    apply hbad
    have h2' : ({z'} : Set X) ⊆ V := singleton_subset_iff.2 (h2 (subset_jonesT _ rfl))
    have h1' : jonesT (G ∪ {z'}) ⊆ U ∪ V := by
      rw [union_comm G, ← insert_eq]
      exact h1
    have key := jonesT_union_subset_of_subset_open hU hV hUV ((subset_jonesSat G).trans hSU)
      h2' h1'
    change jonesT (insert z' G) ⊆ jonesSat G ∪ jonesT {z'}
    rw [insert_eq, union_comm {z'} G, ← hG]
    exact key
  by_contra hb
  change b ∈ Bad at hb
  have hbS : b ∉ jonesSat G := fun hbS => hsat_good b hbS hb
  obtain ⟨g₀, hg₀⟩ := hGn
  have hbL : b ∈ univ \ jonesSat G := ⟨trivial, hbS⟩
  obtain ⟨s, hsL, hsS⟩ := closure_connectedComponentIn_diff_inter_nonempty isPreconnected_univ
    isCompact_univ hSc ⟨g₀, trivial, subset_jonesSat G hg₀⟩ hbL
  obtain ⟨g, hgs, hgG⟩ := hsS
  have hs_g : s ∈ jonesT ({g} : Set X) := h.mem_jonesT_singleton_comm.1 hgs
  -- the points of `G` outside the block `T({g})`
  set G' : Set X := {x ∈ G | x ∉ jonesT ({g} : Set X)} with hG'_def
  set G₁ : Set X := {x ∈ G | x ∈ jonesT ({g} : Set X)} with hG₁_def
  have hG'c : IsClosed G' := (hGf.subset (sep_subset _ _)).isClosed
  have hG'dis : Disjoint (jonesSat G') (jonesT ({g} : Set X)) := disjoint_left.2 fun w hw hwg => by
    obtain ⟨x, hxw, hxG'⟩ := hw
    rw [h.jonesT_singleton_eq hwg] at hxw
    exact hxG'.2 hxw
  obtain ⟨U, V, hU, hV, hSU, hgV, hUV⟩ :=
    exists_open_closure_disjoint (h.isClosed_jonesSat hG'c) (isClosed_jonesT _) hG'dis
  have hSsplit : jonesSat G ⊆ U ∪ V := by
    rintro w ⟨x, hxw, hxG⟩
    by_cases hxg : x ∈ jonesT ({g} : Set X)
    · right
      apply hgV
      rw [← h.jonesT_singleton_eq hxg]
      exact h.mem_jonesT_singleton_comm.1 hxw
    · left
      exact hSU ⟨x, hxw, hxG, hxg⟩
  set M : Set X := {z | jonesT (vinsert G hGc z).val ⊆ U ∪ V} ∩ {z | jonesT (vsing z).val ⊆ V}
  have hM : IsOpen M := (h.isOpen_subset (continuous_vinsert G hGc) (hU.union hV)).inter
    (h.isOpen_subset continuous_vsing hV)
  have hsM : s ∈ M :=
    ⟨(hins s ⟨g, hgs, hgG⟩).trans hSsplit, (h.jonesT_singleton_eq hs_g).le.trans hgV⟩
  obtain ⟨z, hzM, hzL⟩ := mem_closure_iff.1 hsL M hM hsM
  have hzB : z ∈ Bad := mem_of_isPreconnected isPreconnected_connectedComponentIn hBad
    (fun w hw hwB => hopen_good w (connectedComponentIn_subset (univ \ jonesSat G) b hw).2 hwB)
    (mem_connectedComponentIn hbL) hb hzL
  apply hzB
  change jonesT (insert z G) ⊆ jonesSat G ∪ jonesT {z}
  have hGsplit : insert z G = insert z G₁ ∪ G' := by
    ext x
    simp only [hG₁_def, hG'_def, mem_insert_iff, mem_union, mem_sep_iff]
    tauto
  have hA : insert z G₁ ⊆ V :=
    insert_subset_iff.2 ⟨hzM.2 (subset_jonesT _ rfl), fun x hx => hgV hx.2⟩
  have hB : G' ⊆ U := (subset_jonesSat G').trans hSU
  have hT : jonesT (insert z G₁ ∪ G') ⊆ V ∪ U := by
    rw [← hGsplit, union_comm]
    exact hzM.1
  have key := jonesT_union_subset_of_subset_open hV hU hUV.symm hA hB hT
  rw [← hGsplit] at key
  refine key.trans (union_subset ?_ ?_)
  · have hsub : insert z G₁ ⊆ jonesT ({z, g} : Set X) := by
      rw [h.jonesT_pair]
      exact insert_subset_iff.2 ⟨Or.inl (subset_jonesT _ rfl), fun x hx => Or.inr hx.2⟩
    refine (jonesT_mono hsub).trans ?_
    rw [h.jonesT_jonesT ((Set.finite_singleton g).insert z).isClosed, h.jonesT_pair]
    exact union_subset subset_union_right
      ((h.jonesT_singleton_subset_jonesSat hgG).trans subset_union_left)
  · exact (jonesT_mono (sep_subset _ _)).trans (hG.le.trans subset_union_left)

/-- **Finite sets.** For finite `G`, `T(G) = jonesSat G`. -/
theorem jonesT_eq_jonesSat_of_finite (h : JonesTCont X) {G : Set X} (hG : G.Finite) :
    jonesT G = jonesSat G := by
  refine Set.Finite.induction_on (motive := fun s _ => jonesT s = jonesSat s) G hG ?_ ?_
  · rw [jonesT_empty]
    ext y
    simp only [mem_empty_iff_false, jonesSat, empty_subset, inf_of_le_right,
        Set.not_nonempty_empty, ofPred_false]
  · intro a s _ hs ih
    refine subset_antisymm ?_ (h.jonesSat_subset_jonesT _)
    rcases s.eq_empty_or_nonempty with rfl | hsn
    · have he : (insert a ∅ : Set X) = {a} := by ext; simp only [insert_empty_eq, mem_singleton_iff]
      rw [he]
      exact h.jonesT_singleton_subset_jonesSat rfl
    · exact (h.jonesT_insert_subset hs hsn ih a).trans (union_subset
        (jonesSat_mono (subset_insert a s)) (h.jonesT_singleton_subset_jonesSat (mem_insert a s)))

/-- **Finite sets.** `T(G) = ⋃ g ∈ G, T({g})` for a finite set `G`. -/
theorem jonesT_finset (h : JonesTCont X) (G : Finset X) :
    jonesT (G : Set X) = ⋃ g ∈ G, jonesT ({g} : Set X) := by
  rw [h.jonesT_eq_jonesSat_of_finite G.finite_toSet, h.jonesSat_eq_biUnion,
    Finset.set_biUnion_coe]

/-- For closed `C`, `T(C) ⊆ jonesSat C`. -/
theorem jonesT_subset_jonesSat (h : JonesTCont X) {C : Set X} (hC : IsClosed C) :
    jonesT C ⊆ jonesSat C := by
  rcases C.eq_empty_or_nonempty with rfl | hCn
  · rw [jonesT_empty]
    exact empty_subset _
  intro x hx
  by_contra hxS
  have hV : IsOpen (jonesSat C)ᶜ := (h.isClosed_jonesSat hC).isOpen_compl
  obtain ⟨F, hFf, hFC, hFn, hF⟩ := exists_finite_mem (h.isOpen_inter_vietoris hV)
    (A := ⟨C, hC, hCn⟩) ⟨x, hx, hxS⟩ subset_closure
  obtain ⟨w, hwT, hwV⟩ := hF
  change w ∈ jonesT F at hwT
  rw [h.jonesT_eq_jonesSat_of_finite hFf] at hwT
  exact hwV (jonesSat_mono hFC hwT)

/-- For closed `C`, `T(C) ⊆ ⋃ c ∈ C, T({c})`. -/
theorem jonesT_subset_biUnion (h : JonesTCont X) {C : Set X} (hC : IsClosed C) :
    jonesT C ⊆ ⋃ c ∈ C, jonesT ({c} : Set X) :=
  h.jonesSat_eq_biUnion C ▸ h.jonesT_subset_jonesSat hC

/-- For closed `C`, `T(C) = jonesSat C = ⋃ c ∈ C, T({c})`. -/
theorem jonesT_eq_jonesSat (h : JonesTCont X) {C : Set X} (hC : IsClosed C) :
    jonesT C = jonesSat C :=
  subset_antisymm (h.jonesT_subset_jonesSat hC) (h.jonesSat_subset_jonesT C)

/-- **Additivity.** If `T` is continuous, then `T(A ∪ B) = T(A) ∪ T(B)` for closed `A`, `B`. -/
theorem jonesT_union (h : JonesTCont X) {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) :
    jonesT (A ∪ B) = jonesT A ∪ jonesT B := by
  rw [h.jonesT_eq_jonesSat (hA.union hB), h.jonesT_eq_jonesSat hA, h.jonesT_eq_jonesSat hB,
    jonesSat_union]

end JonesTCont

end TopologyByExample.OpenProblems.Solutions.JonesTContinuous

end
end _Consolidated_006

-- Source: JonesTContinuous/Quotient.lean
section _Consolidated_007

/-!
# The quotient of a continuum by the blocks `T({x})` of a continuous Jones function

Let `X` be a compact Hausdorff continuum for which Jones's set function `T` is continuous on the
Vietoris hyperspace `2^X`. The sets `T({x})` then partition `X` (`JonesTCont.jonesT_singleton_eq`
and `JonesTCont.mem_jonesT_singleton_comm`). Let `q : X → Q` be a quotient map whose fibres are
these blocks, i.e. `q x = q y ↔ y ∈ T({x})`. This file proves:

* `JonesTCont.isOpenMap_of_isQuotientMap` and `JonesTCont.isClosedMap_of_isQuotientMap`: `q` is
  open and closed (the decomposition is continuous);
* `JonesTCont.t2Space_of_isQuotientMap`: `Q` is Hausdorff;
* `JonesTCont.locallyConnectedSpace_of_isQuotientMap`: `Q` is locally connected;
* `jonesSetoid`: the equivalence relation `y ∈ T({x})`, used to build such a quotient.

For metric continua this is Theorem 3.7 of J. Camargo and C. Uzcátegui, *Continuity of the Jones'
set function T*, Proc. Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083), which was read in
full. The paper works with metric continua; nothing here uses metrizability. The paper states
without further argument that continuity of `T` on singletons makes the decomposition continuous;
here openness and closedness of `q` are derived from the openness of the saturation of an open set
(`JonesTCont.isOpen_singleton_inter`) and the closedness of the saturation of a closed set
(`JonesTCont.isClosed_jonesSat`). The Hausdorff property of the quotient is proved here from the
normality of `X`. The paper takes local connectedness of the quotient from S. Macías, *A
decomposition theorem for a class of continua for which the set function T is continuous*,
Colloq. Math. 109 (2007) 163–170, Theorem 3.4, which was not obtained. The argument here is our
own: for a closed saturated set `C` missing `p`, the inclusion `T(C) ⊆ ⋃ c ∈ C, T({c})` gives a
subcontinuum `K` with `p` in its interior and `K` missing `C`; the image of `K` is a connected set
containing the open set `q(interior K)`, so components of open subsets of `Q` are open. That
inclusion is `JonesTCont.jonesT_subset_jonesSat`, proved by our own argument in
`TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Additive`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.JonesTContinuous

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] [ConnectedSpace X]

/-- The equivalence relation `x ~ y ↔ y ∈ T({x})` on a continuum with continuous `T`. -/
def jonesSetoid (h : JonesTCont X) : Setoid X where
  r x y := y ∈ jonesT ({x} : Set X)
  iseqv :=
    { refl := fun x => subset_jonesT _ rfl
      symm := fun hxy => h.mem_jonesT_singleton_comm.1 hxy
      trans := fun {x y z} hxy hyz => by
        rwa [← h.jonesT_singleton_eq hxy] }

namespace JonesTCont

variable {Q : Type*} [TopologicalSpace Q] {q : X → Q}

omit [TopologicalSpace Q] in
/-- The preimage of the image of `A` under a quotient map with fibres `T({x})` is the saturation
`jonesSat A`. -/
theorem preimage_image_eq_jonesSat (h : JonesTCont X)
    (hfib : ∀ x y : X, q x = q y ↔ y ∈ jonesT ({x} : Set X)) (A : Set X) :
    q ⁻¹' (q '' A) = jonesSat A := by
  ext y
  rw [h.mem_jonesSat_iff]
  constructor
  · rintro ⟨a, haA, hay⟩
    exact ⟨a, haA, (hfib a y).1 hay⟩
  · rintro ⟨a, haA, hya⟩
    exact ⟨a, haA, (hfib a y).2 hya⟩

/-- A quotient map with fibres `T({x})` is open. -/
theorem isOpenMap_of_isQuotientMap (h : JonesTCont X) (hq : IsQuotientMap q)
    (hfib : ∀ x y : X, q x = q y ↔ y ∈ jonesT ({x} : Set X)) : IsOpenMap q := by
  intro U hU
  rw [← hq.isCoinducing.isOpen_preimage, preimage_image_eq_jonesSat h hfib]
  exact h.isOpen_singleton_inter hU

/-- A quotient map with fibres `T({x})` is closed. -/
theorem isClosedMap_of_isQuotientMap (h : JonesTCont X) (hq : IsQuotientMap q)
    (hfib : ∀ x y : X, q x = q y ↔ y ∈ jonesT ({x} : Set X)) : IsClosedMap q := by
  intro C hC
  rw [← hq.isCoinducing.isClosed_preimage, preimage_image_eq_jonesSat h hfib]
  exact h.isClosed_jonesSat hC

/-- The quotient by the blocks `T({x})` is Hausdorff. -/
theorem t2Space_of_isQuotientMap (h : JonesTCont X) (hq : IsQuotientMap q)
    (hfib : ∀ x y : X, q x = q y ↔ y ∈ jonesT ({x} : Set X)) : T2Space Q := by
  have hcl := isClosedMap_of_isQuotientMap h hq hfib
  refine ⟨fun u v huv => ?_⟩
  obtain ⟨a, rfl⟩ := hq.surjective u
  obtain ⟨b, rfl⟩ := hq.surjective v
  have hab : b ∉ jonesT ({a} : Set X) := fun hb => huv ((hfib a b).2 hb)
  obtain ⟨U₁, U₂, hU₁, hU₂, hT₁, hT₂, hU⟩ := normal_separation (isClosed_jonesT _)
    (isClosed_jonesT _) (h.disjoint_jonesT_singleton hab)
  -- a point of `X` whose image lies in `(q '' U₁ᶜ)ᶜ` lies in `U₁`
  have key : ∀ {U : Set X} {x : X}, q x ∈ (q '' Uᶜ)ᶜ → x ∈ U := fun {U x} hx => by
    by_contra hxU
    exact hx ⟨x, hxU, rfl⟩
  have mem : ∀ {U : Set X} {x : X}, jonesT ({x} : Set X) ⊆ U → q x ∈ (q '' Uᶜ)ᶜ :=
    fun {U x} hxU ⟨y, hyU, hyx⟩ => hyU (hxU ((hfib x y).1 hyx.symm))
  refine ⟨(q '' U₁ᶜ)ᶜ, (q '' U₂ᶜ)ᶜ, (hcl _ hU₁.isClosed_compl).isOpen_compl,
    (hcl _ hU₂.isClosed_compl).isOpen_compl, mem hT₁, mem hT₂, ?_⟩
  rw [Set.disjoint_left]
  intro z hz₁ hz₂
  obtain ⟨x, rfl⟩ := hq.surjective z
  exact Set.disjoint_left.1 hU (key hz₁) (key hz₂)

/-- The quotient by the blocks `T({x})` is locally connected. -/
theorem locallyConnectedSpace_of_isQuotientMap (h : JonesTCont X) (hq : IsQuotientMap q)
    (hfib : ∀ x y : X, q x = q y ↔ y ∈ jonesT ({x} : Set X)) : LocallyConnectedSpace Q := by
  have hop := isOpenMap_of_isQuotientMap h hq hfib
  rw [locallyConnectedSpace_iff_connectedComponentIn_open]
  intro F hF z₀ _
  rw [isOpen_iff_mem_nhds]
  intro z hz
  rw [connectedComponentIn_eq hz]
  have hzF : z ∈ F := connectedComponentIn_subset F z₀ hz
  obtain ⟨p, rfl⟩ := hq.surjective z
  -- the closed saturated set `C = X \ q⁻¹ F` misses `T({p})`, hence `p ∉ T(C)`
  have hC : IsClosed (q ⁻¹' F)ᶜ := (hF.preimage hq.continuous).isClosed_compl
  have hpC : p ∉ jonesT (q ⁻¹' F)ᶜ := by
    intro hp
    obtain ⟨c, hcC, hpc⟩ := h.mem_jonesSat_iff.1 (h.jonesT_subset_jonesSat hC hp)
    exact hcC (show q c ∈ F from ((hfib c p).2 hpc).symm ▸ hzF)
  obtain ⟨K, hKc, hKn, hpK, hKC⟩ := notMem_jonesT.1 hpC
  have hKF : K ⊆ q ⁻¹' F := fun k hk => by_contra fun hkF => Set.disjoint_left.1 hKC hk hkF
  have hqK : q '' K ⊆ connectedComponentIn F (q p) :=
    (hKn.isPreconnected.image q hq.continuous.continuousOn).subset_connectedComponentIn
      ⟨p, interior_subset hpK, rfl⟩ (image_subset_iff.2 hKF)
  exact Filter.mem_of_superset (hop.image_mem_nhds (isOpen_interior.mem_nhds hpK))
    ((image_mono interior_subset).trans hqK)

end JonesTCont

end TopologyByExample.OpenProblems.Solutions.JonesTContinuous

end
end _Consolidated_007
