/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricCharts
import all TopologyByExample.OpenProblems.Resolved.SymmetricCharts
import TopologyByExample.OpenProblems.Resolved.Invariance
import Mathlib.Tactic

/-!
# Points of symmetric products with Euclidean coordinates

A point `p` of a space is `n`-good if a neighbourhood of `p` has an injective continuous map to
`ℝⁿ`. By invariance of domain, an injective continuous map from `ℝⁿ` through such a point covers a
neighbourhood of it. The elements of the sets in an open set of `n`-good points of a symmetric
product are ordinary (`ordinary_of_good`). Near a set with `n` elements, the elements are continuous
functions of the set (`exists_coords`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {E F X : Type} [TopologicalSpace E] [TopologicalSpace F] [TopologicalSpace X] {n : ℕ}

/-- A neighbourhood of the point has an injective continuous map to `ℝⁿ`. -/
@[expose] public def Good (n : ℕ) (p : E) : Prop :=
  ∃ N ∈ 𝓝 p, ∃ ψ : E → (Fin n → ℝ), ContinuousOn ψ N ∧ InjOn ψ N

public theorem Good.map {p : E} (hp : Good n p) (h : E ≃ₜ F) : Good n (h p) := by
  obtain ⟨N, hN, ψ, h1, h2⟩ := hp
  refine ⟨h.symm ⁻¹' N, h.symm.continuous.continuousAt.preimage_mem_nhds
    (by rwa [h.symm_apply_apply]), ψ ∘ h.symm, h1.comp h.symm.continuous.continuousOn
    fun _ hx ↦ hx, h2.comp h.symm.injective.injOn fun _ hx ↦ hx⟩

/-- An injective continuous map from `ℝⁿ` through a good point covers a neighbourhood. -/
public theorem Good.range_mem_nhds {p : E} (hp : Good n p) {g : (Fin n → ℝ) → E}
    (hg : Continuous g) (hi : Function.Injective g) (x : Fin n → ℝ) (hx : g x = p) :
    range g ∈ 𝓝 p := by
  obtain ⟨N, hN, ψ, hψ, hψi⟩ := hp
  obtain ⟨g', hg', hi', h0, h1⟩ := exists_shrink hg hi x (hx ▸ hN)
  have h2 : ∀ v, g' v ∈ N := fun v ↦ (h1 (mem_range_self v)).2
  have h3 : IsOpen (range (ψ ∘ g')) := (Invariance.isOpenMap_of_injective
    (hψ.comp_continuous hg' h2) fun v w h ↦ hi' (hψi (h2 v) (h2 w) h)).isOpen_range
  have h4 : ψ ⁻¹' range (ψ ∘ g') ∈ 𝓝 p := (hψ.continuousAt hN).preimage_mem_nhds
    (h3.mem_nhds ⟨0, by rw [Function.comp_apply, h0, hx]⟩)
  filter_upwards [h4, hN] with q ⟨v, hv⟩ hqN
  rw [← hψi (h2 v) hqN hv]
  exact (h1 (mem_range_self v)).1

/-- The sets which lie in the union of the sets `U i` and meet each `U i`. -/
@[expose] public def family (U : Fin n → Set X) : Set (SymmetricProductSpace X n) :=
  {A | pts A ⊆ ⋃ i, U i ∧ ∀ i, (pts A ∩ U i).Nonempty}

public theorem isOpen_family' {U : Fin n → Set X} (hU : ∀ i, IsOpen (U i)) :
    IsOpen (family U) := by
  convert isOpen_family (n := n) (finite_range U) (by
    rintro _ ⟨i, rfl⟩
    exact hU i) using 1
  ext A
  simp [family, sUnion_range]

public theorem tuple_mem_family [T1Space X] [NeZero n] {U : Fin n → Set X} {u : Fin n → X}
    (hu : ∀ i, u i ∈ U i) : tuple u ∈ family U :=
  ⟨by rintro _ ⟨i, rfl⟩; exact mem_iUnion.2 ⟨i, hu i⟩, fun i ↦ ⟨u i, ⟨i, rfl⟩, hu i⟩⟩

/-- The elements of a set in the family of `n` disjoint open sets are continuous functions of the
set. -/
public theorem exists_coords [T1Space X] [NeZero n] {U : Fin n → Set X} (hU : ∀ i, IsOpen (U i))
    (hd : ∀ i j, i ≠ j → Disjoint (U i) (U j)) :
    ∃ q : Fin n → SymmetricProductSpace X n → X, (∀ i, ContinuousOn (q i) (family U)) ∧
      (∀ A ∈ family U, ∀ i, q i A ∈ U i) ∧ (∀ A ∈ family U, pts A = range fun i ↦ q i A) ∧
      ∀ u : Fin n → X, (∀ i, u i ∈ U i) → ∀ i, q i (tuple u) = u i := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · refine ⟨fun _ A ↦ (hX.false (pts_nonempty A).some).elim, fun i A ↦ ?_, fun A ↦ ?_, fun A ↦ ?_,
      fun u ↦ (hX.false (u 0)).elim⟩ <;> exact (hX.false (pts_nonempty A).some).elim
  let q : Fin n → SymmetricProductSpace X n → X := fun i A ↦
    if h : (pts A ∩ U i).Nonempty then h.some else Classical.arbitrary X
  have hq : ∀ A ∈ family U, ∀ i, q i A ∈ pts A ∩ U i := fun A hA i ↦ by
    have h : (pts A ∩ U i).Nonempty := hA.2 i
    dsimp only [q]
    rw [dite_eq_left h]
    exact h.some_mem
  have hr : ∀ A ∈ family U, pts A = range fun i ↦ q i A := by
    intro A hA
    have hinj : Function.Injective fun i ↦ q i A := fun i j h ↦ by
      by_contra hij
      exact disjoint_left.1 (hd i j hij) (hq A hA i).2 (by
        rw [show q i A = q j A from h]
        exact (hq A hA j).2)
    have h2 : (range fun i ↦ q i A).ncard = n := by
      rw [← Nat.card_coe_set_eq, Nat.card_range_of_injective hinj, Nat.card_fin]
    exact (eq_of_subset_of_ncard_le (range_subset_iff.2 fun i ↦ (hq A hA i).1)
      ((pts_ncard A).trans h2.ge) (pts_finite A)).symm
  have huniq : ∀ A ∈ family U, ∀ i, ∀ x ∈ pts A, x ∈ U i → q i A = x := by
    intro A hA i x hx hxU
    rw [hr A hA] at hx
    obtain ⟨j, rfl⟩ := hx
    by_cases hij : i = j
    · rw [hij]
    · exact (disjoint_left.1 (hd i j hij) hxU (hq A hA j).2).elim
  refine ⟨q, fun i ↦ ?_, fun A hA i ↦ (hq A hA i).2, hr, fun u hu i ↦
    huniq _ (tuple_mem_family hu) i _ ⟨i, rfl⟩ (hu i)⟩
  rw [continuousOn_iff_continuous_domRestrict]
  refine continuous_def.2 fun V hV ↦ ?_
  have h2 : (family U).domRestrict (q i) ⁻¹' V =
      Subtype.val ⁻¹' {A | (pts A ∩ (V ∩ U i)).Nonempty} := by
    ext A
    constructor
    · exact fun h ↦ ⟨q i A, (hq A A.property i).1, h, (hq A A.property i).2⟩
    · rintro ⟨x, hx, hxV, hxU⟩
      change q i A ∈ V
      rwa [huniq A A.property i x hx hxU]
  rw [h2]
  exact (isOpen_meets (hV.inter (hU i))).preimage continuous_subtypeVal

/-- Disjoint neighbourhoods of the entries of an injective tuple. -/
public theorem exists_box [T2Space X] [NeZero n] {y : Fin n → X} (hy : Function.Injective y)
    {𝒪 : Set (SymmetricProductSpace X n)} (hO : 𝒪 ∈ 𝓝 (tuple y)) :
    ∃ W : Fin n → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, y i ∈ W i) ∧
      (∀ i j, i ≠ j → Disjoint (W i) (W j)) ∧
      ∀ u : Fin n → X, (∀ i, u i ∈ W i) → tuple u ∈ 𝒪 := by
  obtain ⟨U, hU, hUd⟩ := (finite_range y).t2_separation
  obtain ⟨V, hV, hVO⟩ := isOpen_pi_iff'.1
    (isOpen_interior.preimage (continuous_tuple (X := X) (n := n))) y
    (mem_interior_iff_mem_nhds.2 hO)
  refine ⟨fun i ↦ V i ∩ U (y i), fun i ↦ (hV i).1.inter (hU _).2, fun i ↦ ⟨(hV i).2, (hU _).1⟩,
    fun i j hij ↦ (hUd (mem_range_self i) (mem_range_self j) (hy.ne hij)).mono inter_subset_right
      inter_subset_right, fun u hu ↦ interior_subset (hVO fun i _ ↦ (hu i).1)⟩

/-- An element of a set in an open set `𝒪` belongs to a set with `n` elements in `𝒪`. -/
public theorem exists_distinct [T2Space X] [NeZero n]
    (hinf : ∀ U : Set X, IsOpen U → U.Nonempty → U.Infinite)
    {𝒪 : Set (SymmetricProductSpace X n)} (hO : IsOpen 𝒪) {A : SymmetricProductSpace X n}
    (hA : A ∈ 𝒪) {b : X} (hb : b ∈ pts A) :
    ∃ y : Fin n → X, ∃ i₀, Function.Injective y ∧ y i₀ = b ∧ tuple y ∈ 𝒪 := by
  classical
  obtain ⟨t, rfl⟩ := surjective_tuple A
  obtain ⟨i₀, rfl⟩ : b ∈ range t := hb
  obtain ⟨W, hW, hWO⟩ := isOpen_pi_iff'.1 (hO.preimage (continuous_tuple (X := X) (n := n))) t hA
  obtain ⟨z, hz, hzW⟩ := exists_injective_mem (ι := {i // i ≠ i₀})
    (W := fun i ↦ W i \ {t i₀}) fun i ↦ (hinf _ (hW i).1 ⟨_, (hW i).2⟩).sdiff (finite_singleton _)
  refine ⟨fun i ↦ if h : i ≠ i₀ then z ⟨i, h⟩ else t i₀, i₀, fun i j h ↦ ?_, by simp,
    hWO fun i _ ↦ ?_⟩
  · dsimp only at h
    split_ifs at h with h1 h2 h2
    · exact congrArg Subtype.val (hz h)
    · exact ((hzW ⟨i, h1⟩).2 h).elim
    · exact ((hzW ⟨j, h2⟩).2 h.symm).elim
    · rw [not_ne_iff.1 h1, not_ne_iff.1 h2]
  · dsimp only
    split_ifs with h1
    · exact (hzW ⟨i, h1⟩).1
    · rw [not_ne_iff.1 h1]
      exact (hW i₀).2

public theorem infinite_of_hasArcs (hX : HasArcs X) (U : Set X) (hU : IsOpen U)
    (hne : U.Nonempty) : U.Infinite := by
  obtain ⟨J, -, hJ, hJU⟩ := hX U hU hne
  exact (infinite_range_of_injective hJ).mono hJU

/-- The elements of the sets in an open set of good points are ordinary. -/
public theorem ordinary_of_good [T2Space X] [NeZero n] (hX : HasArcs X)
    {𝒪 : Set (SymmetricProductSpace X n)} (hO : IsOpen 𝒪) (hgood : ∀ A ∈ 𝒪, Good n A)
    {A : SymmetricProductSpace X n} (hA : A ∈ 𝒪) {b : X} (hb : b ∈ pts A) : Ordinary b := by
  classical
  intro J hJ hJi hJb
  obtain ⟨y, i₀, hy, rfl, hyO⟩ := exists_distinct (infinite_of_hasArcs hX) hO hA hb
  obtain ⟨W, hW, hyW, hWd, hWO⟩ := exists_box hy (hO.mem_nhds hyO)
  have harc : ∀ i, ∃ K : ℝ → X, Continuous K ∧ Function.Injective K ∧
      range K ⊆ W i ∧ (i = i₀ → K 0 = y i₀ ∧ range K ⊆ range J) := by
    intro i
    by_cases hi : i = i₀
    · subst hi
      obtain ⟨K, h1, h2, h3, h4⟩ := exists_shrink hJ hJi 0
        (by rw [hJb]; exact (hW i).mem_nhds (hyW i))
      exact ⟨K, h1, h2, h4.trans inter_subset_right,
        fun _ ↦ ⟨h3.trans hJb, h4.trans inter_subset_left⟩⟩
    · obtain ⟨K, h1, h2, h3⟩ := hX _ (hW i) ⟨y i, hyW i⟩
      exact ⟨K, h1, h2, h3, fun h ↦ (hi h).elim⟩
  choose K hKc hKi hKW hK0 using harc
  have hd : Pairwise fun i j ↦ Disjoint (range (K i)) (range (K j)) := fun i j hij ↦
    (hWd i j hij).mono (hKW i) (hKW j)
  have h1 := (hgood _ (hWO _ fun i ↦ hKW i (mem_range_self 0))).range_mem_nhds
    (g := fun v : Fin n → ℝ ↦ tuple fun i ↦ K i (v i))
    (continuous_tuple.comp (continuous_pi fun i ↦ (hKc i).comp (continuous_apply i)))
    (injective_tuple hKi hd) 0 rfl
  have h2 : Continuous fun z ↦ tuple (Function.update (fun i ↦ K i 0) i₀ z) :=
    continuous_tuple.comp (continuous_const.update i₀ continuous_id)
  have h3 : tuple (Function.update (fun i ↦ K i 0) i₀ (y i₀)) = tuple fun i ↦ K i 0 := by
    rw [← (hK0 i₀ rfl).1, Function.update_eq_self]
  filter_upwards [h2.continuousAt.preimage_mem_nhds (by rw [h3]; exact h1),
    (hW i₀).mem_nhds (hyW i₀)] with z hz hzW
  obtain ⟨v, hv⟩ := hz
  have h4 : z ∈ pts (tuple fun i ↦ K i (v i)) := by
    rw [show tuple (fun i ↦ K i (v i)) = _ from hv]
    exact ⟨i₀, Function.update_self ..⟩
  obtain ⟨i, rfl⟩ := h4
  by_cases hi : i = i₀
  · subst hi
    exact (hK0 i rfl).2 (mem_range_self _)
  · exact (disjoint_left.1 (hWd i i₀ hi) (hKW i (mem_range_self _)) hzW).elim

/-- An open, dense and connected set of good points which have small connected neighbourhoods. -/
public structure IsPiece (n : ℕ) (𝒱 : Set E) : Prop where
  isOpen : IsOpen 𝒱
  dense : Dense 𝒱
  preconnected : IsPreconnected 𝒱
  good : ∀ A ∈ 𝒱, Good n A
  small : ∀ A ∈ 𝒱, ∀ 𝒪 ∈ 𝓝 A, ∃ 𝒞 ∈ 𝓝 A, IsPreconnected 𝒞 ∧ 𝒞 ⊆ 𝒪

public theorem IsPiece.map {𝒱 : Set E} (hV : IsPiece n 𝒱) (h : E ≃ₜ F) : IsPiece n (h '' 𝒱) where
  isOpen := h.isOpenMap _ hV.isOpen
  dense := h.surjective.denseRange.dense_image h.continuous hV.dense
  preconnected := hV.preconnected.image _ h.continuous.continuousOn
  good := by
    rintro _ ⟨A, hA, rfl⟩
    exact (hV.good A hA).map h
  small := by
    rintro _ ⟨A, hA, rfl⟩ 𝒪 hO
    obtain ⟨𝒞, hC, hCc, hCO⟩ := hV.small A hA (h ⁻¹' 𝒪)
      (h.continuous.continuousAt.preimage_mem_nhds hO)
    exact ⟨h '' 𝒞, h.isOpenMap.image_mem_nhds hC, hCc.image _ h.continuous.continuousOn,
      image_subset_iff.2 hCO⟩

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
