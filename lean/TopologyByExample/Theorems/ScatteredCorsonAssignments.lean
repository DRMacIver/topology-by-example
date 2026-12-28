/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.DeltaSetSpace
public import TopologyByExample.Theorems.WeaklySigmaDiscrete
import all TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import Mathlib.Data.Set.Card

/-!
# Point-finite assignments on scattered Corson compacta

Alster's refinement lemma gives point-finite neighbourhood assignments by
a local argument on the complement of the good open sets. Such an
assignment witnesses both weak σ-discreteness and the Δ property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal TopologicalSpace

namespace TopologyByExample

universe u
variable {X : Type u} [TopologicalSpace X]

/-- Expanding each set by a point-finite neighbourhood assignment preserves
emptiness of the intersection for a decreasing sequence. -/
theorem DeltaSetSpace.of_pointFinite_assignment {U : X → Set X}
    (ho : ∀ x, IsOpen (U x) ∧ x ∈ U x) (hf : ∀ y, {x | y ∈ U x}.Finite) :
    DeltaSetSpace X := by
  intro H hd he
  refine ⟨fun n ↦ ⋃ x ∈ H n, U x, fun n ↦
    ⟨isOpen_biUnion fun x _ ↦ (ho x).1, fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, (ho x).2⟩⟩,
    eq_empty_of_forall_notMem fun y hy ↦ ?_⟩
  have h : ∀ᶠ n in atTop, ∀ x ∈ {x | y ∈ U x}, x ∉ H n := by
    refine (eventually_all_finite (hf y)).mpr fun x _ ↦ ?_
    have hmiss : x ∉ ⋂ n, H n := by simp [he]
    obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hmiss)
    exact (eventually_ge_atTop n).mono fun m hm hx ↦ hn (hd hm hx)
  obtain ⟨n, hn⟩ := h.exists
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (mem_iInter.mp hy n)
  exact hn x hyx hx

/-- Multiplicity levels of a point-finite neighbourhood assignment are
discrete in a T₁ space, with closed finite initial unions. -/
theorem WeaklySigmaDiscreteSpace.of_pointFinite_assignment [T1Space X] {U : X → Set X}
    (ho : ∀ x, IsOpen (U x) ∧ x ∈ U x) (hf : ∀ y, {x | y ∈ U x}.Finite) :
    WeaklySigmaDiscreteSpace X := by
  let S (y : X) := {x | y ∈ U x}
  let V (y : X) := ⋂ x ∈ S y, U x
  have hv (y : X) : IsOpen (V y) := (hf y).isOpen_biInter fun x _ ↦ (ho x).1
  have hs (y : X) : y ∈ V y := mem_iInter₂.mpr fun _ h ↦ h
  have hsub {y z : X} (hz : z ∈ V y) : S y ⊆ S z :=
    fun x hx ↦ mem_iInter₂.mp hz x hx
  let D (n : ℕ) := {y : X | (S y).ncard = n}
  refine ⟨D, fun n ↦ isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦ ?_,
    fun n ↦ ?_, eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨(S y).ncard, rfl⟩⟩
  · refine ⟨V y \ (S y \ {y}), (hv y).sdiff ((hf y).sdiff).isClosed, ?_⟩
    ext z
    constructor
    · rintro ⟨⟨hz, hne⟩, hzn⟩
      have he : S y = S z := eq_of_subset_of_ncard_le (hsub hz)
        (le_of_eq ((show (S z).ncard = n from hzn).trans hy.symm)) (hf z)
      exact by_contra fun h ↦ hne ⟨he.symm ▸ (show z ∈ S z from (ho z).2), h⟩
    rintro rfl
    exact ⟨⟨hs _, fun h ↦ h.2 rfl⟩, hy⟩
  · rw [← isOpen_compl_iff]
    refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ⟨V y, ?_, hv y, hs y⟩
    intro z hz h
    obtain ⟨m, hm, hzm⟩ := mem_iUnion₂.mp h
    have hl : (S y).ncard < n := (ncard_le_ncard (hsub hz) (hf z)).trans_lt
      ((show (S z).ncard = m from hzm).trans_lt hm)
    exact hy (mem_iUnion₂.mpr ⟨_, hl, rfl⟩)

namespace CompactHausdorff

private def Assigned (A : Set X) : Prop :=
  ∃ U : X → Set X, (∀ x, IsOpen (U x)) ∧ (∀ x ∈ A, x ∈ U x) ∧
    ∀ y, {x | y ∈ U x}.Finite

private theorem Assigned.mono {A B : Set X} (h : Assigned A) (hs : B ⊆ A) : Assigned B := by
  obtain ⟨U, ho, hx, hf⟩ := h
  exact ⟨U, ho, fun x h ↦ hx x (hs h), hf⟩

private theorem Assigned.insert {A : Set X} (h : Assigned A) (p : X) :
    Assigned (insert p A) := by
  classical
  obtain ⟨U, ho, hx, hf⟩ := h
  refine ⟨fun x ↦ if x = p then univ else U x, fun x ↦ ?_, fun x h ↦ ?_, fun y ↦ ?_⟩
  · dsimp only
    split <;> [exact isOpen_univ; exact ho x]
  · dsimp only
    split
    · exact mem_univ _
    · exact hx _ (h.resolve_left ‹x ≠ p›)
  apply ((hf y).insert p).subset
  intro x h
  by_cases he : x = p
  · exact Or.inl he
  exact Or.inr (by simpa only [mem_ofPred_eq, ite_eq_right he] using h)

private theorem assigned_sUnion {𝒱 : Set (Set X)}
    (ho : ∀ V ∈ 𝒱, IsOpen V) (ha : ∀ V ∈ 𝒱, Assigned V)
    (hf : ∀ y : X, {V ∈ 𝒱 | y ∈ V}.Finite) : Assigned (⋃₀ 𝒱) := by
  choose! U hu hx hp using ha
  refine ⟨fun x ↦ ⋃ V ∈ 𝒱, V ∩ U V x,
    fun x ↦ isOpen_biUnion fun V hV ↦ (ho V hV).inter (hu V hV x), ?_, ?_⟩
  · intro x h
    obtain ⟨V, hV, hv⟩ := mem_sUnion.mp h
    exact mem_iUnion₂.mpr ⟨V, hV, hv, hx V hV x hv⟩
  intro y
  apply ((hf y).biUnion (t := fun V ↦ {x | y ∈ U V x}) fun V hV ↦ hp V hV.1 y).subset
  intro x h
  obtain ⟨V, hV, hv, hy⟩ := mem_iUnion₂.mp h
  exact mem_iUnion₂.mpr ⟨V, ⟨hV, hv⟩, hy⟩

private theorem assigned_compact {K : Set X} (hk : IsCompact K)
    (h : ∀ x ∈ K, ∃ U, IsOpen U ∧ x ∈ U ∧ Assigned U) : Assigned K := by
  choose! U ho hx ha using h
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover (fun x : K ↦ U x)
    (fun x ↦ ho _ x.property) (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx x h⟩)
  let 𝒱 := (fun x : K ↦ U x) '' (s : Set K)
  refine (assigned_sUnion (𝒱 := 𝒱) ?_ ?_ ?_).mono ?_
  · rintro _ ⟨x, -, rfl⟩
    exact ho _ x.property
  · rintro _ ⟨x, -, rfl⟩
    exact ha _ x.property
  · exact fun _ ↦ (s.finite_toSet.image _).subset fun _ h ↦ h.1
  intro x h
  obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp (hs h)
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hy, hyx⟩

private theorem clopen_between [ZeroDimensionalSpace X] {C O : Set X}
    (hc : IsCompact C) (ho : IsOpen O) (h : C ⊆ O) :
    ∃ W : Set X, IsClopen W ∧ C ⊆ W ∧ W ⊆ O := by
  choose V hv hx hs using fun x : C ↦ exists_isClopen_mem_of_isOpen ho (h x.property)
  obtain ⟨s, ht⟩ := hc.elim_finite_subcover V (fun x ↦ (hv x).isOpen)
    (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx _⟩)
  exact ⟨_, ⟨isClosed_biUnion_finset fun x _ ↦ (hv x).isClosed,
    isOpen_biUnion fun x _ ↦ (hv x).isOpen⟩, ht, iUnion₂_subset fun x _ ↦ hs x⟩

private theorem assigned_punctured [CompactSpace X]
    [ZeroDimensionalSpace X] [ScatteredSpace X] [hC : CorsonCompactSpace X]
    (p : X) {K : Set X} (hk : IsClopen K)
    (hgood : ∀ y ∈ K, y ≠ p → ∃ U, IsOpen U ∧ y ∈ U ∧ Assigned U) : Assigned K := by
  obtain ⟨-, -, Γ, e, he, hs⟩ := hC.out
  let g (γ : Γ) (y : X) := e y γ - e p γ
  have hg (γ : Γ) : Continuous (g γ) :=
    ((continuous_apply γ).comp he.continuous).sub continuous_const
  let C (q : Γ × ℕ) := K ∩ {y | 1 / ((q.2 : ℝ) + 1) ≤ |g q.1 y|}
  let O (γ : Γ) := K ∩ {y | g γ y ≠ 0}
  have hex (q : Γ × ℕ) : ∃ W : Set X, IsClopen W ∧ C q ⊆ W ∧ W ⊆ O q.1 := by
    refine clopen_between
      (hk.isClosed.inter (isClosed_le continuous_const (hg q.1).abs)).isCompact
      (hk.isOpen.inter (isOpen_ne_fun (hg q.1) continuous_const)) ?_
    intro y hy
    exact ⟨hy.1, abs_pos.mp ((one_div_pos.mpr (Nat.cast_add_one_pos q.2)).trans_le hy.2)⟩
  choose W hw hc ho using hex
  have hpc (y : X) : {U ∈ range W | y ∈ U}.Countable := by
    apply ((((hs y).union (hs p)).prod (countable_univ (α := ℕ))).image W).mono
    rintro _ ⟨⟨q, rfl⟩, h⟩
    refine ⟨q, ⟨?_, trivial⟩, rfl⟩
    by_contra hnot
    have hy : e y q.1 = 0 := by_contra fun hn ↦ hnot (Or.inl hn)
    have hp : e p q.1 = 0 := by_contra fun hn ↦ hnot (Or.inr hn)
    exact (ho q h).2 (by simp [g, hy, hp])
  obtain ⟨𝒱, hr, hf, heq⟩ := alster_pointFinite_refinement #(range W) (range W) le_rfl
    (forall_mem_range.mpr hw) hpc
  have ha : Assigned (⋃₀ 𝒱) := by
    refine assigned_sUnion (fun V hV ↦ (hr V hV).1.isOpen) ?_ hf
    intro V hV
    obtain ⟨hv, _, ⟨q, rfl⟩, hsub⟩ := hr V hV
    refine assigned_compact hv.isClosed.isCompact fun y hy ↦ ?_
    obtain ⟨hyK, hne⟩ := ho q (hsub hy)
    exact hgood y hyK (by rintro rfl; exact hne (sub_self _))
  apply (ha.insert p).mono
  intro y hy
  by_cases h : y = p
  · exact Or.inl h
  obtain ⟨γ, hγ⟩ := Function.ne_iff.mp (he.injective.ne h)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr hγ))
  right
  rw [heq]
  exact mem_sUnion.mpr ⟨_, mem_range_self (γ, n), hc (γ, n) ⟨hy, hn.le⟩⟩

/-- Scattered Corson compacta admit open neighbourhoods indexed by the
points so that each point lies in only finitely many of them. -/
theorem scattered_corson_pointFinite [hC : CorsonCompactSpace X] [hS : ScatteredSpace X] :
    ∃ U : X → Set X, (∀ x, IsOpen (U x) ∧ x ∈ U x) ∧ ∀ y, {x | y ∈ U x}.Finite := by
  have : CompactSpace X := hC.out.1
  have : T2Space X := hC.out.2.1
  have : TotallyDisconnectedSpace X := ScatteredSpace.totallyDisconnectedSpace
  have : ZeroDimensionalSpace X := SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace
  let E := {x : X | ∃ U, IsOpen U ∧ x ∈ U ∧ Assigned U}
  have hu : Assigned (univ : Set X) := by
    refine assigned_compact isCompact_univ fun x _ ↦ ?_
    by_contra hx
    obtain ⟨p, hp, O, ho, hsub⟩ := (scatteredSpace_iff_exists_isolated.mp hS)
      Eᶜ ⟨x, hx⟩
    obtain ⟨V, hv, hvO, hpV⟩ := mem_nhds_iff.mp ho
    obtain ⟨K, hk, hpK, hkv⟩ := exists_isClopen_mem_of_isOpen hvO hpV
    refine hp ⟨K, hk.isOpen, hpK, assigned_punctured p hk fun y hy hne ↦ ?_⟩
    exact by_contra fun h ↦ hne (hsub ⟨hv (hkv hy), h⟩)
  obtain ⟨U, ho, hx, hf⟩ := hu
  exact ⟨U, fun x ↦ ⟨ho x, hx x (mem_univ _)⟩, hf⟩

/-- Every scattered Corson compactum is a Δ-space. -/
theorem scattered_corson_delta [CorsonCompactSpace X] [ScatteredSpace X] :
    DeltaSetSpace X := by
  obtain ⟨U, ho, hf⟩ := scattered_corson_pointFinite (X := X)
  exact DeltaSetSpace.of_pointFinite_assignment ho hf

/-- Every scattered Corson compactum is weakly σ-discrete. -/
theorem scattered_corson_weaklySigmaDiscrete [hC : CorsonCompactSpace X] [ScatteredSpace X] :
    WeaklySigmaDiscreteSpace X := by
  have : T2Space X := hC.out.2.1
  obtain ⟨U, ho, hf⟩ := scattered_corson_pointFinite (X := X)
  exact WeaklySigmaDiscreteSpace.of_pointFinite_assignment ho hf

end CompactHausdorff

end TopologyByExample
