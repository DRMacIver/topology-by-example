/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.Refinements

/-!
# `TopologyByExample.Theorems.SparseTwin063`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
section _Consolidated_001

/-!
# Regular Lindelöf spaces are strongly paracompact; connected ultraparacompact spaces

A regular Lindelöf space is strongly paracompact: from countably many continuous functions
`fₙ : X → [0, 1]` with supports inside members of a given cover and `fₙ = 1` on open sets
covering `X`, the open sets `{n + 1 < (j + 2) fₙ} ∖ ⋃_{m < j} {m + 1 ≤ j fₘ}` form a star-finite
refinement. A connected `T₁` ultraparacompact space has at most one point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SatV1

variable {X : Type*} [TopologicalSpace X]

/-- The closed sets `{ψ ≤ c}` of the proof: some `fₙ` is at least `(n + 1) / c`. -/
def levelSet (f : ℕ → X → ℝ) (c : ℕ) : Set X :=
  ⋃ (n : ℕ) (_ : n ∈ Finset.range c), {x | ((n : ℝ) + 1) ≤ c * f n x}

/-- The members of the star-finite cover. -/
def starCell (f : ℕ → X → ℝ) (j n : ℕ) : Set X :=
  {x | ((n : ℝ) + 1) < ((j : ℝ) + 2) * f n x} \ levelSet f j

theorem isClosed_levelSet {f : ℕ → X → ℝ} (hf : ∀ n, Continuous (f n)) (c : ℕ) :
    IsClosed (levelSet f c) :=
  isClosed_biUnion_finset fun n _ => isClosed_le continuous_const (continuous_const.mul (hf n))

omit [TopologicalSpace X] in
theorem mem_levelSet_iff {f : ℕ → X → ℝ} (h1 : ∀ n x, f n x ≤ 1) {c : ℕ} {x : X} :
    x ∈ levelSet f c ↔ ∃ n : ℕ, ((n : ℝ) + 1) ≤ c * f n x := by
  constructor
  · intro h
    simp only [levelSet, mem_iUnion, Finset.mem_range, mem_ofPred_eq] at h
    obtain ⟨n, -, hn⟩ := h
    exact ⟨n, hn⟩
  · rintro ⟨n, hn⟩
    simp only [levelSet, mem_iUnion, Finset.mem_range, mem_ofPred_eq]
    refine ⟨n, ?_, hn⟩
    have hc : (0 : ℝ) ≤ c := Nat.cast_nonneg c
    have : ((n : ℝ) + 1) ≤ c := hn.trans (by nlinarith [h1 n x])
    exact_mod_cast (show (n : ℝ) < c by linarith)

omit [TopologicalSpace X] in
theorem levelSet_mono {f : ℕ → X → ℝ} (h0 : ∀ n x, 0 ≤ f n x) (h1 : ∀ n x, f n x ≤ 1)
    {c d : ℕ} (h : c ≤ d) : levelSet f c ⊆ levelSet f d := by
  intro x hx
  rw [mem_levelSet_iff h1] at hx ⊢
  obtain ⟨n, hn⟩ := hx
  refine ⟨n, hn.trans ?_⟩
  have : (c : ℝ) ≤ d := Nat.cast_le.2 h
  nlinarith [h0 n x]

theorem isOpen_starCell {f : ℕ → X → ℝ} (hf : ∀ n, Continuous (f n)) (j n : ℕ) :
    IsOpen (starCell f j n) :=
  (isOpen_lt continuous_const (continuous_const.mul (hf n))).sdiff (isClosed_levelSet hf j)

omit [TopologicalSpace X] in
theorem starCell_subset {f : ℕ → X → ℝ} (h0 : ∀ n x, 0 ≤ f n x) (j n : ℕ) :
    starCell f j n ⊆ {x | 0 < f n x} := by
  intro x hx
  have h := hx.1
  by_contra hle
  have : f n x = 0 := le_antisymm (not_lt.1 hle) (h0 n x)
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  simp only [mem_ofPred_eq, this, mul_zero] at h
  linarith

omit [TopologicalSpace X] in
theorem starCell_index_le {f : ℕ → X → ℝ} (h1 : ∀ n x, f n x ≤ 1)
    {j n : ℕ} {x : X} (hx : x ∈ starCell f j n) : n ≤ j := by
  have h := hx.1
  simp only [mem_ofPred_eq] at h
  have : ((n : ℝ) + 1) < (j : ℝ) + 2 := by
    nlinarith [h1 n x, (Nat.cast_nonneg j : (0 : ℝ) ≤ j)]
  have : (n : ℝ) < j + 1 := by linarith
  exact Nat.lt_succ_iff.1 (by exact_mod_cast this)

omit [TopologicalSpace X] in
theorem disjoint_starCell {f : ℕ → X → ℝ} (h0 : ∀ n x, 0 ≤ f n x) (h1 : ∀ n x, f n x ≤ 1)
    {j k : ℕ} (hjk : j + 2 ≤ k) (n n' : ℕ) : Disjoint (starCell f j n) (starCell f k n') := by
  rw [Set.disjoint_left]
  intro x hx hx'
  apply hx'.2
  apply levelSet_mono h0 h1 hjk
  rw [mem_levelSet_iff h1]
  refine ⟨n, ?_⟩
  have := hx.1
  simp only [mem_ofPred_eq] at this
  push_cast
  linarith

omit [TopologicalSpace X] in
theorem iUnion_starCell {f : ℕ → X → ℝ} (h0 : ∀ n x, 0 ≤ f n x) (h1 : ∀ n x, f n x ≤ 1)
    (V : ℕ → Set X) (hV : ∀ n, ∀ x ∈ V n, f n x = 1) (hcover : ⋃ n, V n = univ) :
    ⋃ j, ⋃ n, starCell f j n = univ := by
  refine eq_univ_of_forall fun x => ?_
  have hex : ∃ c, x ∈ levelSet f c := by
    have hx : x ∈ ⋃ n, V n := hcover ▸ mem_univ x
    obtain ⟨m, hm⟩ := mem_iUnion.1 hx
    refine ⟨m + 1, ?_⟩
    rw [mem_levelSet_iff h1]
    exact ⟨m, by rw [hV m x hm]; push_cast; linarith⟩
  classical
  let c0 := Nat.find hex
  have hc0 : x ∈ levelSet f c0 := Nat.find_spec hex
  have hc0pos : c0 ≠ 0 := by
    intro h
    have : x ∈ levelSet f 0 := h ▸ hc0
    simp [levelSet] at this
  obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero hc0pos
  have hnot : x ∉ levelSet f j := Nat.find_min hex (by omega)
  have hc0' : x ∈ levelSet f (j + 1) := by rw [hj] at hc0; exact hc0
  rw [mem_levelSet_iff h1] at hc0'
  obtain ⟨n, hn⟩ := hc0'
  have hfpos : 0 < f n x := by
    by_contra hle
    have : f n x = 0 := le_antisymm (not_lt.1 hle) (h0 n x)
    rw [this] at hn
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    push_cast at hn
    linarith
  refine mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨n, ⟨?_, hnot⟩⟩⟩
  simp only [mem_ofPred_eq]
  push_cast at hn
  nlinarith

/-- A regular Lindelöf space is strongly paracompact. -/
theorem stronglyParacompactSpace_of_regular_lindelof [RegularSpace X] [LindelofSpace X] :
    StronglyParacompactSpace X := by
  constructor
  intro U ho hc
  rcases isEmpty_or_nonempty X with hX | hX
  · refine ⟨fun _ => ∅, fun n => ⟨by simp, ?_, by simp⟩, by simp⟩
    simp [eq_empty_of_isEmpty (univ : Set X)]
  -- local data: functions equal to one near a point and supported in a member
  have key : ∀ x : X, ∃ (g : X → ℝ) (W u : Set X), u ∈ U ∧ Continuous g ∧
      (∀ y, 0 ≤ g y ∧ g y ≤ 1) ∧ IsOpen W ∧ x ∈ W ∧ (∀ y ∈ W, g y = 1) ∧
      ∀ y, 0 < g y → y ∈ u := by
    intro x
    obtain ⟨u, hu, hxu⟩ := Refinements.member hc x
    obtain ⟨N, ⟨hNx, hNc⟩, hNu⟩ := (closed_nhds_basis x).mem_iff.1 ((ho u hu).mem_nhds hxu)
    have hd : Disjoint uᶜ N := disjoint_compl_left_iff.2 hNu
    obtain ⟨g, hg0, hg1, hg01⟩ := exists_continuous_zero_one_of_isClosed
      (ho u hu).isClosed_compl hNc hd
    refine ⟨g, interior N, u, hu, g.continuous, fun y => ⟨(hg01 y).1, (hg01 y).2⟩,
      isOpen_interior, mem_interior_iff_mem_nhds.2 hNx, fun y hy => hg1 (interior_subset hy), ?_⟩
    intro y hy
    by_contra hyu
    have := hg0 (show y ∈ uᶜ from hyu)
    simp only [Pi.zero_apply] at this
    linarith
  choose g W u hu hg hg01 hW hxW hgW hgu using key
  obtain ⟨r, hrc, hrcov⟩ := isLindelof_univ.elim_countable_subcover W hW
    (fun x _ => mem_iUnion.2 ⟨x, hxW x⟩)
  have hrne : r.Nonempty := by
    obtain ⟨x⟩ := hX
    have := hrcov (mem_univ x)
    simp only [mem_iUnion] at this
    obtain ⟨i, hi, -⟩ := this
    exact ⟨i, hi⟩
  obtain ⟨s, hs⟩ := hrc.exists_eq_range hrne
  set f : ℕ → X → ℝ := fun n => g (s n) with hfdef
  have hf : ∀ n, Continuous (f n) := fun n => hg (s n)
  have h0 : ∀ n x, 0 ≤ f n x := fun n x => (hg01 (s n) x).1
  have h1 : ∀ n x, f n x ≤ 1 := fun n x => (hg01 (s n) x).2
  have hcov : ⋃ n, W (s n) = univ := by
    refine eq_univ_of_forall fun x => ?_
    have := hrcov (mem_univ x)
    simp only [mem_iUnion] at this
    obtain ⟨i, hi, hxi⟩ := this
    rw [hs] at hi
    obtain ⟨n, rfl⟩ := hi
    exact mem_iUnion.2 ⟨n, hxi⟩
  have hunion := iUnion_starCell h0 h1 (fun n => W (s n)) (fun n x hx => hgW (s n) x hx) hcov
  refine ⟨fun _ => range (fun p : ℕ × ℕ => starCell f p.1 p.2), fun _ => ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpen_starCell hf p.1 p.2
  · refine eq_univ_of_forall fun x => ?_
    have : x ∈ ⋃ j, ⋃ n, starCell f j n := hunion ▸ mem_univ x
    obtain ⟨j, hj⟩ := mem_iUnion.1 this
    obtain ⟨n, hn⟩ := mem_iUnion.1 hj
    exact ⟨_, ⟨(j, n), rfl⟩, hn⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨u (s p.2), hu (s p.2), fun x hx => hgu (s p.2) x (starCell_subset h0 p.1 p.2 hx)⟩
  · rintro t ⟨⟨j, n⟩, rfl⟩
    refine ((Set.finite_Iic (j + 1)).prod (Set.finite_Iic (j + 1))).image
      (fun p : ℕ × ℕ => starCell f p.1 p.2) |>.subset ?_
    rintro v ⟨⟨⟨k, m⟩, rfl⟩, x, hxk, hxj⟩
    have hk : k ≤ j + 1 := by
      by_contra hk
      have hk' : j + 2 ≤ k := by omega
      exact (disjoint_starCell h0 h1 hk' n m).le_bot ⟨hxj, hxk⟩
    exact ⟨(k, m), ⟨hk, (starCell_index_le h1 hxk).trans hk⟩, rfl⟩

/-- A connected `T₁` ultraparacompact space has at most one point: a disjoint open refinement of
the cover by the complements of two distinct points would consist of clopen sets. -/
theorem subsingleton_of_ultraparacompact_preconnected [hU : UltraparacompactSpace X]
    [PreconnectedSpace X] [T1Space X] : Subsingleton X := by
  refine subsingleton_iff.2 fun x y => ?_
  by_contra hxy
  obtain ⟨V, hV, hdisj⟩ := hU.refineCover ({ {x}ᶜ, {y}ᶜ } : Set (Set X))
    (by
      rintro u (rfl | rfl)
      · exact isOpen_compl_singleton
      · exact isOpen_compl_singleton)
    (by
      refine eq_univ_of_forall fun z => ?_
      by_cases hz : z = x
      · exact ⟨{y}ᶜ, Or.inr rfl, by rw [hz]; exact hxy⟩
      · exact ⟨{x}ᶜ, Or.inl rfl, hz⟩)
  have h := hV 0
  obtain ⟨v, hv, hxv⟩ := Refinements.member h.cover x
  -- the member containing `x` is clopen
  have hopen : IsOpen v := h.isOpen v hv
  have hclosed : IsClosed v := by
    rw [← isOpen_compl_iff]
    have : vᶜ = ⋃ w ∈ {w ∈ V 0 | w ≠ v}, w := by
      ext z
      constructor
      · intro hz
        obtain ⟨w, hw, hzw⟩ := Refinements.member h.cover z
        refine mem_biUnion ⟨hw, ?_⟩ hzw
        rintro rfl
        exact hz hzw
      · intro hz
        obtain ⟨w, ⟨hw, hwv⟩, hzw⟩ := mem_iUnion₂.1 hz
        intro hzv
        exact hwv (hdisj z ⟨hw, hzw⟩ ⟨hv, hzv⟩)
    rw [this]
    exact isOpen_biUnion fun w hw => h.isOpen w hw.1
  have huniv : v = univ := by
    rcases isClopen_iff.1 ⟨hclosed, hopen⟩ with h' | h'
    · exact absurd (h' ▸ hxv) (notMem_empty x)
    · exact h'
  obtain ⟨u, hu, hvu⟩ := h.refines v hv
  rcases hu with rfl | rfl
  · exact hvu (huniv ▸ mem_univ x) rfl
  · exact hvu (huniv ▸ mem_univ y) rfl

end TopologyByExample.SatV1

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.Orthocompactness
section _Consolidated_002

/-!
# Orthocompactness

A space is *orthocompact* if every open cover has an interior-preserving open refinement: the
intersection of any subfamily is open. A point-finite open family is interior-preserving, since a
nonempty intersection of its members involves only finitely many of them; so every metacompact
space is orthocompact (`TopologyByExample.orthocompact_of_metacompactSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

universe u

/-- A space `X` is *orthocompact* if every open cover has an open interior-preserving
refinement. -/
def Orthocompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : Set (Set X), (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = univ ∧
      ∀ 𝒲 ⊆ 𝒱, IsOpen (⋂₀ 𝒲)

/-- A point-finite family of open sets is interior-preserving. -/
theorem isOpen_sInter_of_pointFinite {X : Type u} [TopologicalSpace X] {𝒱 : Set (Set X)}
    (hopen : ∀ V ∈ 𝒱, IsOpen V) (hfin : ∀ x, {V ∈ 𝒱 | x ∈ V}.Finite) {𝒲 : Set (Set X)}
    (h𝒲 : 𝒲 ⊆ 𝒱) : IsOpen (⋂₀ 𝒲) := by
  rcases (⋂₀ 𝒲).eq_empty_or_nonempty with he | ⟨z, hz⟩
  · rw [he]; exact isOpen_empty
  exact ((hfin z).subset fun W hW ↦ ⟨h𝒲 hW, mem_sInter.1 hz W hW⟩).isOpen_sInter
    fun W hW ↦ hopen W (h𝒲 hW)

/-- Every metacompact space is orthocompact. -/
theorem orthocompact_of_metacompactSpace {X : Type u} [TopologicalSpace X]
    [MetacompactSpace X] : Orthocompact X := by
  intro 𝒰 h𝒰 hcov
  obtain ⟨𝒱, h𝒱, hfin⟩ := finite_refinement h𝒰 hcov
  exact ⟨𝒱, fun V hV ↦ ⟨h𝒱.isOpen V hV, h𝒱.refines V hV⟩, h𝒱.cover,
    fun 𝒲 h ↦ isOpen_sInter_of_pointFinite h𝒱.isOpen hfin h⟩

end TopologyByExample

end
end _Consolidated_002
