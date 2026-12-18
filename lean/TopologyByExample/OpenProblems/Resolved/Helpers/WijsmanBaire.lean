/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.Thickening
public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Theorems.Consolidated.WijsmanBaire

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.WijsmanBaire`

Consolidated from 4 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: WijsmanBaire/AuxSpace.lean
section _Consolidated_001

/-!
# An auxiliary metric space carrying one point for each nonempty closed set

Given a metric space `X`, the space `AuxSpace X` consists of `X` together with one point `p F`
for each nonempty closed set `F ⊆ X` and one further point `q`. With `ρ = min d 1` on `X`, the
distances are

* `ρ (x, y)` between points of `X`;
* `1 + ρ (x, F) = 1 + min (d (x, F)) 1` between `p F` and `x ∈ X`;
* `2` between `p F` and `p G` for `F ≠ G`, and between `q` and points of `X`;
* `1` between `q` and `p F`.

This is the metric of B. Beyer de Ryke, *On Baireness of the Wijsman topology*, preprint,
arXiv:2610.35921 (2026), Lemma 3.1, read directly. In the type, the points `q` and `p F` are
`Sum.inr none` and `Sum.inr (some F)`.

We prove the metric axioms and the topological facts needed later: the inclusion of `X` is a
continuous open map with closed image, and the added points are isolated.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric Topology

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

open TopologyByExample.OpenProblems

universe u

variable {X : Type u} [MetricSpace X]

/-- The distance from an added point to a point of `X`, less `1`: constantly `1` for `q`
(`none`), and `min (d (x, F)) 1` for `p F` (`some F`). -/
noncomputable def auxG : Option (VietorisHyperspace X) → X → ℝ
  | none, _ => 1
  | some F, x => min (infDist x F.val) 1

/-- The distance between two added points. -/
noncomputable def auxD (p p' : Option (VietorisHyperspace X)) : ℝ := by
  classical
  exact if p = p' then 0 else if p = none ∨ p' = none then 1 else 2

/-- The distance on `X ⊕ Option (VietorisHyperspace X)`. -/
noncomputable def auxDist : X ⊕ Option (VietorisHyperspace X) →
    X ⊕ Option (VietorisHyperspace X) → ℝ
  | .inl x, .inl y => min (dist x y) 1
  | .inl x, .inr p => 1 + auxG p x
  | .inr p, .inl x => 1 + auxG p x
  | .inr p, .inr p' => auxD p p'

theorem auxG_nonneg (p : Option (VietorisHyperspace X)) (x : X) : 0 ≤ auxG p x := by
  cases p <;> simp [auxG, infDist_nonneg]

theorem auxG_le_one (p : Option (VietorisHyperspace X)) (x : X) : auxG p x ≤ 1 := by
  cases p <;> simp [auxG]

theorem auxG_lip (p : Option (VietorisHyperspace X)) (x y : X) :
    auxG p x ≤ auxG p y + min (dist x y) 1 := by
  cases p with
  | none => simp only [auxG]; linarith [le_min (dist_nonneg (x := x) (y := y)) zero_le_one]
  | some F =>
    simp only [auxG]
    have h1 := infDist_le_infDist_add_dist (x := x) (y := y) (s := F.val)
    rcases min_cases (dist x y) 1 with ⟨h, -⟩ | ⟨h, -⟩ <;> rw [h]
    · rcases min_cases (infDist y F.val) 1 with ⟨h', -⟩ | ⟨h', h''⟩ <;> rw [h']
      · exact (min_le_left _ _).trans (by linarith)
      · linarith [min_le_right (infDist x F.val) 1, dist_nonneg (x := x) (y := y)]
    · linarith [min_le_right (infDist x F.val) 1,
        le_min (infDist_nonneg (x := y) (s := F.val)) zero_le_one]

theorem auxD_self (p : Option (VietorisHyperspace X)) : auxD p p = 0 := by
  simp only [auxD, ↓reduceIte]

theorem auxD_comm (p p' : Option (VietorisHyperspace X)) : auxD p p' = auxD p' p := by
  unfold auxD
  by_cases h : p = p'
  · subst h; rfl
  · simp only [h, Ne.symm h, ↓reduceIte, or_comm]

theorem auxD_le_two (p p' : Option (VietorisHyperspace X)) : auxD p p' ≤ 2 := by
  unfold auxD; split_ifs <;> norm_num

theorem one_le_auxD {p p' : Option (VietorisHyperspace X)} (h : p ≠ p') : 1 ≤ auxD p p' := by
  unfold auxD; split_ifs with h1 <;> first | exact absurd h1 h | norm_num

theorem auxD_nonneg (p p' : Option (VietorisHyperspace X)) : 0 ≤ auxD p p' := by
  unfold auxD; split_ifs <;> norm_num

theorem auxD_triangle (p p' p'' : Option (VietorisHyperspace X)) :
    auxD p p'' ≤ auxD p p' + auxD p' p'' := by
  by_cases h1 : p = p''
  · subst h1; rw [auxD_self]; linarith [auxD_nonneg p p', auxD_nonneg p' p]
  by_cases h2 : p = p'
  · subst h2; rw [auxD_self]; simp only [zero_add, Std.le_refl]
  by_cases h3 : p' = p''
  · subst h3; rw [auxD_self]; simp only [add_zero, Std.le_refl]
  linarith [one_le_auxD h2, one_le_auxD h3, auxD_le_two p p'']

theorem min_dist_triangle (x y z : X) :
    min (dist x z) 1 ≤ min (dist x y) 1 + min (dist y z) 1 := by
  have := dist_triangle x y z
  have h0 := dist_nonneg (x := x) (y := y)
  have h0' := dist_nonneg (x := y) (y := z)
  rcases min_cases (dist x y) 1 with ⟨h, -⟩ | ⟨h, -⟩ <;> rw [h] <;>
  rcases min_cases (dist y z) 1 with ⟨h', -⟩ | ⟨h', -⟩ <;> rw [h']
  · exact (min_le_left _ _).trans this
  all_goals linarith [min_le_right (dist x z) 1, le_min (dist_nonneg (x := y) (y := z)) zero_le_one]

/-- De Ryke's auxiliary metric space `X ⊔ D`, `D = {q} ∪ {p F : F ∈ CL(X)}`. -/
def AuxSpace (X : Type u) [MetricSpace X] : Type u := X ⊕ Option (VietorisHyperspace X)

noncomputable instance : MetricSpace (AuxSpace X) where
  dist := auxDist
  dist_self := by
    rintro (x | p)
    · simp only [auxDist, dist_self, zero_le_one, inf_of_le_left]
    · simp only [auxDist, auxD_self]
  dist_comm := by
    rintro (x | p) (y | p')
    · simp only [auxDist, dist_comm]
    · rfl
    · rfl
    · exact auxD_comm p p'
  dist_triangle := by
    rintro (x | p) (y | p') (z | p'') <;> simp only [auxDist]
    · exact min_dist_triangle x y z
    · linarith [auxG_lip p'' x y]
    · linarith [min_le_right (dist x z) 1, auxG_nonneg p' x, auxG_nonneg p' z]
    · by_cases h : p' = p''
      · subst h; rw [auxD_self]; simp only [add_zero, Std.le_refl]
      · linarith [one_le_auxD h, auxG_le_one p'' x, auxG_nonneg p' x]
    · have := auxG_lip p z y
      rw [dist_comm] at this
      linarith
    · linarith [auxD_le_two p p'', auxG_nonneg p y, auxG_nonneg p'' y]
    · by_cases h : p = p'
      · subst h; rw [auxD_self]; simp only [zero_add, Std.le_refl]
      · linarith [one_le_auxD h, auxG_le_one p z, auxG_nonneg p' z]
    · exact auxD_triangle p p' p''
  eq_of_dist_eq_zero := by
    rintro (x | p) (y | p') h <;> simp only [auxDist] at h
    · have := dist_nonneg (x := x) (y := y)
      rcases min_cases (dist x y) 1 with ⟨h', -⟩ | ⟨h', -⟩ <;> rw [h'] at h
      · exact congrArg Sum.inl (dist_eq_zero.1 h)
      · norm_num at h
    · linarith [auxG_nonneg p' x]
    · linarith [auxG_nonneg p y]
    · by_contra hne
      have hne' : p ≠ p' := fun h' => hne (congrArg Sum.inr h')
      linarith [one_le_auxD hne']

/-- The inclusion of `X` into `AuxSpace X`. -/
def auxIncl (x : X) : AuxSpace X := Sum.inl x

/-- The added point `q` (for `none`) or `p F` (for `some F`). -/
def auxPt (p : Option (VietorisHyperspace X)) : AuxSpace X := Sum.inr p

theorem dist_auxIncl (x y : X) : dist (auxIncl x) (auxIncl y) = min (dist x y) 1 := rfl

theorem dist_auxPt_auxIncl (p : Option (VietorisHyperspace X)) (x : X) :
    dist (auxPt p) (auxIncl x) = 1 + auxG p x := rfl

theorem dist_auxPt_auxPt (p p' : Option (VietorisHyperspace X)) :
    dist (auxPt p) (auxPt p') = auxD p p' := rfl

/-- Every point of `AuxSpace X` is in the image of `X` or is an added point. -/
theorem auxSpace_cases (y : AuxSpace X) : (∃ x, y = auxIncl x) ∨ ∃ p, y = auxPt p := by
  rcases y with x | p
  exacts [Or.inl ⟨x, rfl⟩, Or.inr ⟨p, rfl⟩]

theorem auxIncl_injective : Function.Injective (auxIncl (X := X)) :=
  fun _ _ h => Sum.inl_injective h

theorem auxIncl_ne_auxPt (x : X) (p : Option (VietorisHyperspace X)) : auxIncl x ≠ auxPt p :=
  Sum.inl_ne_inr

/-- Every added point lies at distance at least `1` from every other point. -/
theorem one_le_dist_auxPt (p : Option (VietorisHyperspace X)) {y : AuxSpace X}
    (hy : y ≠ auxPt p) : 1 ≤ dist (auxPt p) y := by
  rcases auxSpace_cases y with ⟨x, rfl⟩ | ⟨p', rfl⟩
  · rw [dist_auxPt_auxIncl]; linarith [auxG_nonneg p x]
  · rw [dist_auxPt_auxPt]
    exact one_le_auxD fun h => hy (by rw [h])

/-- The added points are isolated. -/
theorem isOpen_singleton_auxPt (p : Option (VietorisHyperspace X)) :
    IsOpen ({auxPt p} : Set (AuxSpace X)) := by
  rw [Metric.isOpen_iff]
  rintro _ rfl
  refine ⟨1, one_pos, fun y hy => ?_⟩
  by_contra hne
  exact (not_le.2 (by simpa [dist_comm] using mem_ball.1 hy)) (one_le_dist_auxPt p hne)

theorem continuous_auxIncl : Continuous (auxIncl (X := X)) :=
  (LipschitzWith.of_dist_le_mul (K := 1) fun x y => by
    rw [dist_auxIncl, NNReal.coe_one, one_mul]; exact min_le_left _ _).continuous

theorem isOpenMap_auxIncl : IsOpenMap (auxIncl (X := X)) := by
  intro U hU
  rw [Metric.isOpen_iff]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 hU x hx
  refine ⟨min ε 1, lt_min hε one_pos, fun y hy => ?_⟩
  rw [mem_ball] at hy
  rcases auxSpace_cases y with ⟨z, rfl⟩ | ⟨p, rfl⟩
  · rw [dist_comm, dist_auxIncl] at hy
    refine ⟨z, hεU ?_, rfl⟩
    rw [mem_ball, dist_comm]
    rcases min_cases (dist x z) 1 with ⟨h, -⟩ | ⟨h, -⟩ <;> rw [h] at hy
    · exact hy.trans_le (min_le_left _ _)
    · exact absurd (hy.trans_le (min_le_right _ _)) (lt_irrefl _)
  · rw [dist_comm] at hy
    exact absurd ((one_le_dist_auxPt p (auxIncl_ne_auxPt x p)).trans_lt
      (hy.trans_le (min_le_right _ _))) (lt_irrefl _)

/-- The image of a closed subset of `X` is closed in `AuxSpace X`. -/
theorem isClosed_image_auxIncl {F : Set X} (hF : IsClosed F) :
    IsClosed (auxIncl '' F) := by
  have hr : IsClosed (range (auxIncl (X := X))) := by
    have : (range (auxIncl (X := X)))ᶜ = ⋃ p, {auxPt p} := by
      ext y
      rw [mem_compl_iff, mem_iUnion]
      constructor
      · intro hy
        rcases auxSpace_cases y with ⟨x, rfl⟩ | ⟨p, rfl⟩
        · exact absurd (mem_range_self x) hy
        · exact ⟨p, rfl⟩
      · rintro ⟨p, hp⟩ ⟨x, rfl⟩
        exact auxIncl_ne_auxPt x p hp
    exact isOpen_compl_iff.1 (this ▸ isOpen_iUnion fun p => isOpen_singleton_auxPt p)
  have : auxIncl '' F = range auxIncl ∩ (auxIncl '' Fᶜ)ᶜ := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      refine ⟨mem_range_self x, ?_⟩
      rintro ⟨x', hx', h⟩
      exact hx' (auxIncl_injective h ▸ hx)
    · rintro ⟨⟨x, rfl⟩, h⟩
      by_contra hx
      exact h ⟨x, fun h' => hx ⟨x, h', rfl⟩, rfl⟩
  rw [this]
  exact hr.inter (isOpenMap_auxIncl _ hF.isOpen_compl).isClosed_compl

/-- For an open `U ⊆ X` there is an added point `p` with `1 < d (p, x) ↔ x ∈ U` for `x ∈ X`. -/
theorem exists_auxPt_sep {U : Set X} (hU : IsOpen U) :
    ∃ p : Option (VietorisHyperspace X), ∀ x, 1 < dist (auxPt p) (auxIncl x) ↔ x ∈ U := by
  by_cases h : (Uᶜ).Nonempty
  · refine ⟨some ⟨Uᶜ, hU.isClosed_compl, h⟩, fun x => ?_⟩
    rw [dist_auxPt_auxIncl]
    simp only [auxG]
    have key := hU.isClosed_compl.notMem_iff_infDist_pos h (x := x)
    rw [notMem_compl_iff] at key
    rw [key]
    constructor
    · intro hx; exact lt_min_iff.1 (by linarith) |>.1
    · intro hx; linarith [lt_min hx (zero_lt_one' ℝ)]
  · rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    subst h
    exact ⟨none, fun x => by simp [dist_auxPt_auxIncl, auxG]⟩

theorem dist_q_auxIncl (x : X) : dist (auxPt (X := X) none) (auxIncl x) = 2 := by
  rw [dist_auxPt_auxIncl]; simp [auxG]; norm_num

theorem dist_q_auxPt_le (p : Option (VietorisHyperspace X)) :
    dist (auxPt (X := X) none) (auxPt p) ≤ 1 := by
  rw [dist_auxPt_auxPt]
  unfold auxD; split_ifs with h1 h2 <;> first | exact absurd (Or.inl rfl) h2 | norm_num

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire

end
end _Consolidated_001

-- Source: WijsmanBaire/Vietoris.lean
section _Consolidated_002

/-!
# Two facts about the Vietoris topology on `VietorisHyperspace X`

* `exists_basic_nhd`: every Vietoris-open set containing `A` contains a basic neighbourhood
  `{B | B ⊆ U₀ ∧ ∀ V ∈ 𝒱, B ∩ V ≠ ∅}` of `A`, where `U₀ ⊇ A` is open and `𝒱` is a finite family
  of open sets each meeting `A`.
* `continuous_sInf_image`: for a continuous `g : X → ℝ` with `g ≥ 0`, the map
  `A ↦ inf (g '' A)` is continuous on the Vietoris hyperspace.

Both are standard; they are proved here directly from the definition of the Vietoris topology as
the topology generated by the sets `{F | F ⊆ U}` and `{F | F ∩ U ≠ ∅}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

open TopologyByExample.OpenProblems

variable {X : Type*} [TopologicalSpace X]

/-- The upper Vietoris set `{F | F ⊆ U}` of an open set `U` is open. -/
theorem isOpen_upper {U : Set X} (hU : IsOpen U) :
    IsOpen {F : VietorisHyperspace X | F.val ⊆ U} :=
  TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨U, hU, rfl⟩)

/-- The lower Vietoris set `{F | F ∩ U ≠ ∅}` of an open set `U` is open. -/
theorem isOpen_lower {U : Set X} (hU : IsOpen U) :
    IsOpen {F : VietorisHyperspace X | (F.val ∩ U).Nonempty} :=
  TopologicalSpace.GenerateOpen.basic _ (Or.inr ⟨U, hU, rfl⟩)

/-- Every Vietoris-open set containing `A` contains a basic neighbourhood of `A`. -/
theorem exists_basic_nhd {U : Set (VietorisHyperspace X)} (hU : IsOpen U)
    {A : VietorisHyperspace X} (hA : A ∈ U) :
    ∃ (U₀ : Set X) (𝒱 : Set (Set X)), IsOpen U₀ ∧ A.val ⊆ U₀ ∧ 𝒱.Finite ∧
      (∀ V ∈ 𝒱, IsOpen V ∧ (A.val ∩ V).Nonempty) ∧
      ∀ B : VietorisHyperspace X, B.val ⊆ U₀ → (∀ V ∈ 𝒱, (B.val ∩ V).Nonempty) → B ∈ U := by
  induction hU generalizing A with
  | basic s hs =>
    rcases hs with ⟨U', hU', rfl⟩ | ⟨U', hU', rfl⟩
    · exact ⟨U', ∅, hU', hA, finite_empty, by simp, fun B hB _ => hB⟩
    · refine ⟨univ, {U'}, isOpen_univ, subset_univ _, finite_singleton _, ?_, ?_⟩
      · simpa using ⟨hU', hA⟩
      · intro B _ hB
        simpa only [mem_ofPred_eq] using hB U' rfl
  | univ =>
    exact ⟨univ, ∅, isOpen_univ, subset_univ _, finite_empty, by simp, fun _ _ _ => trivial⟩
  | inter s t _ _ ihs iht =>
    obtain ⟨U₁, 𝒱₁, hU₁, hA₁, hf₁, hV₁, hB₁⟩ := ihs hA.1
    obtain ⟨U₂, 𝒱₂, hU₂, hA₂, hf₂, hV₂, hB₂⟩ := iht hA.2
    refine ⟨U₁ ∩ U₂, 𝒱₁ ∪ 𝒱₂, hU₁.inter hU₂, subset_inter hA₁ hA₂, hf₁.union hf₂, ?_, ?_⟩
    · rintro V (hV | hV)
      exacts [hV₁ V hV, hV₂ V hV]
    · intro B hB hBV
      exact ⟨hB₁ B (hB.trans inter_subset_left) fun V hV => hBV V (Or.inl hV),
        hB₂ B (hB.trans inter_subset_right) fun V hV => hBV V (Or.inr hV)⟩
  | sUnion S _ ih =>
    obtain ⟨s, hs, hAs⟩ := mem_sUnion.1 hA
    obtain ⟨U₀, 𝒱, hU₀, hA₀, hf, hV, hB⟩ := ih s hs hAs
    exact ⟨U₀, 𝒱, hU₀, hA₀, hf, hV, fun B h1 h2 => mem_sUnion.2 ⟨s, hs, hB B h1 h2⟩⟩

/-- If `g ≥ 0` and `c < inf (g '' S)`, then `c < g s` for every `s ∈ S`. -/
theorem lt_of_lt_sInf_image {α : Type*} {g : α → ℝ} (hg : ∀ a, 0 ≤ g a) {S : Set α} {c : ℝ}
    (h : c < sInf (g '' S)) {s : α} (hs : s ∈ S) : c < g s :=
  h.trans_le (csInf_le ⟨0, by rintro _ ⟨a, -, rfl⟩; exact hg a⟩ (mem_image_of_mem g hs))

/-- If `g ≥ 0` and `s ∈ S`, then `inf (g '' S) ≤ g s`. -/
theorem sInf_image_le {α : Type*} {g : α → ℝ} (hg : ∀ a, 0 ≤ g a) {S : Set α} {s : α}
    (hs : s ∈ S) : sInf (g '' S) ≤ g s :=
  csInf_le ⟨0, by rintro _ ⟨a, -, rfl⟩; exact hg a⟩ (mem_image_of_mem g hs)

/-- If `S` is nonempty and `inf (g '' S) < c`, then `g s < c` for some `s ∈ S`. -/
theorem exists_lt_of_sInf_image_lt {α : Type*} {g : α → ℝ} {S : Set α} (hS : S.Nonempty)
    {c : ℝ} (h : sInf (g '' S) < c) : ∃ s ∈ S, g s < c := by
  obtain ⟨_, ⟨s, hs, rfl⟩, h⟩ := exists_lt_of_csInf_lt (hS.image g) h
  exact ⟨s, hs, h⟩

/-- For a continuous `g : X → ℝ` with `g ≥ 0`, the map `A ↦ inf (g '' A)` is continuous on the
Vietoris hyperspace. -/
theorem continuous_sInf_image {g : X → ℝ} (hg : Continuous g) (h0 : ∀ x, 0 ≤ g x) :
    Continuous fun A : VietorisHyperspace X => sInf (g '' A.val) := by
  refine continuous_iff_continuousAt.2 fun A => tendsto_order.2 ⟨fun a ha => ?_, fun a ha => ?_⟩
  · obtain ⟨b, hab, hb⟩ := exists_between ha
    have hU : IsOpen {F : VietorisHyperspace X | F.val ⊆ g ⁻¹' Ioi b} :=
      isOpen_upper (isOpen_Ioi.preimage hg)
    refine Filter.mem_of_superset (hU.mem_nhds fun x hx => lt_of_lt_sInf_image h0 hb hx) ?_
    intro F hF
    refine hab.trans_le (le_csInf (F.property.2.image g) ?_)
    rintro _ ⟨x, hx, rfl⟩
    exact (hF hx).le
  · obtain ⟨x, hx, hxa⟩ := exists_lt_of_sInf_image_lt A.property.2 ha
    have hU : IsOpen {F : VietorisHyperspace X | (F.val ∩ g ⁻¹' Iio a).Nonempty} :=
      isOpen_lower (isOpen_Iio.preimage hg)
    refine Filter.mem_of_superset (hU.mem_nhds ⟨x, hx, hxa⟩) ?_
    rintro F ⟨y, hy, hya⟩
    exact (sInf_image_le h0 hy).trans_lt hya

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire

end
end _Consolidated_002

-- Source: WijsmanBaire/CTHyper.lean
section _Consolidated_003

/-!
# The Vietoris hyperspace of the Cao–Tomita space is not Baire

Let `X = ctSet A` be the Cao–Tomita space (see `CTDefs.lean`), where the sets `A z` are
pairwise disjoint, cofinal, and consist of elements of the form `γ*`. We show that the Vietoris
hyperspace of nonempty closed subsets of `X` is not a Baire space
(`not_baireSpace_vietoris_ctSet`).

This is Claim 3.3.2 of J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris
topology*, Proc. Amer. Math. Soc. 135 (2007), Example 3.3 (read directly). The paper describes a
winning strategy for the first player of the Choquet game and appeals to the game
characterization of Baire spaces. We instead write down countably many dense open sets with
empty intersection, which avoids the game characterization; the combinatorics is the paper's.

For a finite set `S` of points of the ambient space and `ℓ : ℕ`, let `⟨S, ℓ⟩` be the set of
closed sets contained in the union of the length-`ℓ` cylinders around the points of `S` and
meeting each of them. Call `S` *good at level `m`* if all points of `S` have the same `K`-entry
`δ` at `m`, every earlier `K`-entry of a point of `S` is below `δ`, and changing the `ℕ`-entry
at `m` of a point of `S` to any `k < m` gives (up to level `m`) another point of `S`. The set
`G n` is the union of the `⟨S, m + 1⟩` with `n ≤ m` and `S` good at level `m`. Each `G n` is open
and dense. If `F` belonged to every `G n`, all points of `F` would have the same `f*`, hence the
same label `z`; at a level `m` beyond which `z k < k`, goodness produces a point `(x, g)` of `F`
with `x m = z m`, contradicting `z ∈ I_x`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology PiNat Function

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

open TopologyByExample.OpenProblems

variable {K : Type*} [LinearOrder K] {A : (ℕ → ℕ) → Set K}

/-- The basic Vietoris set `⟨S, ℓ⟩`. -/
def basicSet (A : (ℕ → ℕ) → Set K) (S : Set (Amb K)) (ℓ : ℕ) :
    Set (VietorisHyperspace (ctSet A)) :=
  {F | (∀ x ∈ F.val, ∃ s ∈ S, x.val ∈ cylinder s ℓ) ∧ ∀ s ∈ S, ∃ x ∈ F.val, x.val ∈ cylinder s ℓ}

/-- `S` is good at level `m`. -/
def GoodAt (S : Set (Amb K)) (m : ℕ) : Prop :=
  (∃ δ, ∀ s ∈ S, (s m).fv = δ ∧ ∀ i < m, (s i).fv < δ) ∧
    ∀ s ∈ S, ∀ k < m, ∃ s' ∈ S, (∀ i < m, s' i = s i) ∧ (s' m).yv = k

/-- The open sets `G n`. -/
def goodOpen (A : (ℕ → ℕ) → Set K) (n : ℕ) : Set (VietorisHyperspace (ctSet A)) :=
  {F | ∃ m, n ≤ m ∧ ∃ S : Set (Amb K), S.Finite ∧ GoodAt S m ∧ F ∈ basicSet A S (m + 1)}

theorem isOpen_basicSet {S : Set (Amb K)} (hS : S.Finite) (ℓ : ℕ) :
    IsOpen (basicSet A S ℓ) := by
  have : basicSet A S ℓ = {F | F.val ⊆ {x : ctSet A | ∃ s ∈ S, x.val ∈ cylinder s ℓ}} ∩
      ⋂ s ∈ S, {F | (F.val ∩ {x : ctSet A | x.val ∈ cylinder s ℓ}).Nonempty} := by
    ext F
    simp only [basicSet, mem_inter_iff, mem_ofPred_eq, mem_iInter]
    exact ⟨fun h => ⟨h.1, fun s hs => (h.2 s hs).elim fun x hx => ⟨x, hx⟩⟩,
      fun h => ⟨h.1, fun s hs => (h.2 s hs).elim fun x hx => ⟨x, hx⟩⟩⟩
  rw [this]
  refine (isOpen_upper ?_).inter (hS.isOpen_biInter fun s _ => isOpen_lower ?_)
  · have : {x : ctSet A | ∃ s ∈ S, x.val ∈ cylinder s ℓ} =
        ⋃ s ∈ S, Subtype.val ⁻¹' cylinder s ℓ := by
      ext; simp only [mem_cylinder_iff, mem_ofPred_eq, mem_iUnion, mem_preimage, exists_prop]
    rw [this]
    exact isOpen_biUnion fun s _ => (isOpen_cylinder _ s ℓ).preimage continuous_subtypeVal
  · exact (isOpen_cylinder _ s ℓ).preimage continuous_subtypeVal

theorem isOpen_goodOpen (n : ℕ) : IsOpen (goodOpen A n) := by
  have : goodOpen A n = ⋃ m, ⋃ (_ : n ≤ m), ⋃ S : Set (Amb K),
      ⋃ (_ : S.Finite ∧ GoodAt S m), basicSet A S (m + 1) := by
    ext F
    simp only [goodOpen, mem_ofPred_eq, mem_iUnion, exists_prop, and_assoc]
  rw [this]
  exact isOpen_iUnion fun m => isOpen_iUnion fun _ => isOpen_iUnion fun S =>
    isOpen_iUnion fun h => isOpen_basicSet h.1 _

/-- Every open neighbourhood of a point of `X` contains the trace of a cylinder around it. -/
theorem exists_cylinder_subset {W : Set (ctSet A)} (hW : IsOpen W) {x : ctSet A} (hx : x ∈ W) :
    ∃ ℓ, ∀ x' : ctSet A, x'.val ∈ cylinder x.val ℓ → x' ∈ W := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hW
  obtain ⟨_, ⟨c, ℓ, rfl⟩, hxc, hcO⟩ :=
    (isTopologicalBasis_cylinders _).exists_subset_of_mem_open hx hO
  refine ⟨ℓ, fun x' hx' => hcO ?_⟩
  rw [mem_cylinder_iff_eq.1 hxc] at hx'
  exact hx'

/-- If, for every `n`, the sequences `f` and `f'` both take a common value at some level
`m ≥ n` that exceeds all their earlier values, then they have the same `f*`. -/
theorem isStar_of_levels {f f' : ℕ → K} {α : K} (h : IsStar f α)
    (hlev : ∀ n, ∃ m, n ≤ m ∧ f m = f' m ∧ (∀ i < m, f i < f m) ∧ ∀ i < m, f' i < f' m) :
    IsStar f' α := by
  refine ⟨fun i => ?_, fun β hβ => ?_⟩
  · obtain ⟨m, hm, heq, -, h'⟩ := hlev (i + 1)
    exact (h' i (by omega)).trans (heq ▸ h.1 m)
  · obtain ⟨j, hj⟩ := h.2 β hβ
    obtain ⟨m, hm, heq, hf, -⟩ := hlev (j + 1)
    exact ⟨m, hj.trans ((hf j (by omega)).le.trans heq.le)⟩

variable [NoMaxOrder K] [Nonempty K]

/-- Each `G n` is dense. -/
theorem dense_goodOpen (hcof : ∀ z, IsCofinal (A z)) (hstar : ∀ z, A z ⊆ StarSet K) (n : ℕ) :
    Dense (goodOpen A n) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨A₀, hA₀⟩
  obtain ⟨U₀, 𝒱, hU₀, hAU₀, hfin, h𝒱, hbasic⟩ := exists_basic_nhd hU hA₀
  have : Fintype 𝒱 := hfin.fintype
  choose a haA haV using fun V : 𝒱 => (h𝒱 V.val V.property).2
  obtain ⟨a₀, ha₀⟩ := A₀.property.2
  choose L hL using fun V : 𝒱 =>
    exists_cylinder_subset ((h𝒱 V.val V.property).1.inter hU₀) (⟨haV V, hAU₀ (haA V)⟩ :
      a V ∈ V.val ∩ U₀)
  obtain ⟨L₀, hL₀⟩ := exists_cylinder_subset hU₀ (hAU₀ ha₀)
  let m := max n (max L₀ (Finset.univ.sup L)) + 1
  have hnm : n ≤ m := by omega
  have hL₀m : L₀ ≤ m := by omega
  have hLm : ∀ V, L V ≤ m := fun V =>
    (Finset.le_sup (f := L) (Finset.mem_univ V)).trans (by omega)
  let T : Set (ctSet A) := insert a₀ (range a)
  have hTfin : T.Finite := (finite_range a).insert a₀
  have hTU₀ : ∀ t ∈ T, ∀ x' : ctSet A, x'.val ∈ cylinder t.val m → x' ∈ U₀ := by
    rintro t (rfl | ⟨V, rfl⟩) x' hx'
    · exact hL₀ x' (cylinder_anti _ hL₀m hx')
    · exact (hL V x' (cylinder_anti _ (hLm V) hx')).2
  obtain ⟨δ, hδ⟩ := exists_gt_of_finite (s := (fun q : ctSet A × ℕ => (q.1.val q.2).fv) ''
    (T ×ˢ Iio m)) ((hTfin.prod (finite_Iio m)).image _)
  let S : Set (Amb K) :=
    (fun q : ctSet A × ℕ => Function.update q.1.val m ⟨q.2, δ⟩) '' (T ×ˢ Iio m)
  have hSfin : S.Finite := (hTfin.prod (finite_Iio m)).image _
  choose xs hxs hxc using fun s => exists_mem_cylinder hcof hstar s (m + 1)
  let pt : Amb K → ctSet A := fun s => ⟨xs s, hxs s⟩
  have hFfin : (pt '' S).Finite := hSfin.image _
  have h0m : 0 < m := by omega
  let F : VietorisHyperspace (ctSet A) :=
    ⟨pt '' S, hFfin.isClosed, ⟨_, mem_image_of_mem pt (mem_image_of_mem _
      (show (a₀, 0) ∈ T ×ˢ Iio m from ⟨mem_insert _ _, h0m⟩))⟩⟩
  -- points of `F` near `update t m _` are in the length-`m` cylinder around `t`
  have hnear : ∀ t : ctSet A, ∀ k : ℕ,
      (pt (Function.update t.val m ⟨k, δ⟩)).val ∈ cylinder t.val m := by
    intro t k i hi
    change xs _ i = _
    rw [hxc (Function.update t.val m ⟨k, δ⟩) i (by omega), Function.update_of_ne hi.ne]
  refine ⟨F, hbasic F ?_ fun V hV => ?_, n.le_refl.trans hnm |> fun _ => ⟨m, hnm, S, hSfin, ?_, ?_⟩⟩
  · rintro _ ⟨_, ⟨⟨t, k⟩, ⟨ht, -⟩, rfl⟩, rfl⟩
    exact hTU₀ t ht _ (hnear t k)
  · refine ⟨pt (Function.update (a ⟨V, hV⟩).val m ⟨0, δ⟩), ⟨_, ⟨(a ⟨V, hV⟩, 0),
      ⟨mem_insert_of_mem _ ⟨_, rfl⟩, h0m⟩, rfl⟩, rfl⟩, ?_⟩
    exact (hL ⟨V, hV⟩ _ (cylinder_anti _ (hLm _) (hnear _ 0))).1
  · refine ⟨⟨δ, ?_⟩, ?_⟩
    · rintro _ ⟨⟨t, k⟩, ⟨ht, -⟩, rfl⟩
      refine ⟨by simp, fun i hi => ?_⟩
      dsimp only
      rw [Function.update_of_ne hi.ne]
      exact hδ _ ⟨(t, i), ⟨ht, hi⟩, rfl⟩
    · rintro _ ⟨⟨t, k⟩, ⟨ht, -⟩, rfl⟩ k' hk'
      refine ⟨_, ⟨(t, k'), ⟨ht, hk'⟩, rfl⟩, fun i hi => ?_, by simp⟩
      simp only [Function.update_of_ne hi.ne]
  · refine ⟨?_, fun s hs => ⟨pt s, mem_image_of_mem _ hs, hxc s⟩⟩
    rintro _ ⟨s, hs, rfl⟩
    exact ⟨s, hs, hxc s⟩

omit [NoMaxOrder K] [Nonempty K] in
/-- The sets `G n` have empty intersection, provided the `A z` are pairwise disjoint. -/
theorem iInter_goodOpen_eq_empty (hdisj : Pairwise (Disjoint on A)) :
    ⋂ n, goodOpen A n = ∅ := by
  refine eq_empty_of_forall_notMem fun F hF => ?_
  simp only [mem_iInter, goodOpen, mem_ofPred_eq] at hF
  choose m hm S _ hgood hFS using hF
  choose δ hδ using fun n => (hgood n).1
  -- every point of `F` sits at level `m n` with the value `δ n`
  have hlev : ∀ x ∈ F.val, ∀ n, fOf x.val (m n) = δ n ∧ ∀ i < m n, fOf x.val i < δ n := by
    intro x hx n
    obtain ⟨s, hs, hxs⟩ := (hFS n).1 x hx
    have hxs' : ∀ i ≤ m n, x.val i = s i := fun i hi => hxs i (by omega)
    refine ⟨?_, fun i hi => ?_⟩
    · simp only [fOf, hxs' _ le_rfl, (hδ n s hs).1]
    · simp only [fOf, hxs' i hi.le]
      exact (hδ n s hs).2 i hi
  have hsame : ∀ x ∈ F.val, ∀ x' ∈ F.val, ∀ α, IsStar (fOf x.val) α →
      IsStar (fOf x'.val) α := by
    intro x hx x' hx' α hα
    refine isStar_of_levels hα fun n => ⟨m n, hm n, ?_, ?_, ?_⟩
    · rw [(hlev x hx n).1, (hlev x' hx' n).1]
    · intro i hi; rw [(hlev x hx n).1]; exact (hlev x hx n).2 i hi
    · intro i hi; rw [(hlev x' hx' n).1]; exact (hlev x' hx' n).2 i hi
  obtain ⟨x, hx⟩ := F.property.2
  obtain ⟨z, hz, α, hαz, hα⟩ := x.property
  obtain ⟨N, hN⟩ := hz.1
  obtain ⟨s, hs, hxs⟩ := (hFS N).1 x hx
  have hzm : z (m N) < m N := hN _ (hm N)
  obtain ⟨s', hs', -, hs'y⟩ := (hgood N).2 s hs (z (m N)) hzm
  obtain ⟨x', hx', hx's'⟩ := (hFS N).2 s' hs'
  obtain ⟨z', hz', α', hαz', hα'⟩ := x'.property
  have hαα' : α = α' := (hsame x hx x' hx' α hα).unique hα'
  have hzz' : z = z' := by
    by_contra hne
    exact Set.disjoint_left.1 (hdisj hne) hαz (hαα' ▸ hαz')
  subst hzz'
  have hagree : yOf x'.val (m N) = z (m N) := by
    simp only [yOf, hx's' (m N) (by omega), hs'y]
  obtain ⟨k, hk, hkz⟩ := hz'.2 (m N) hagree
  exact absurd (hN k ((hm N).trans hk)) (not_lt.2 hkz)

/-- **Cao–Tomita, Claim 3.3.2.** If the sets `A z` are pairwise disjoint, cofinal, and consist
of elements of the form `γ*`, the Vietoris hyperspace of `X = ctSet A` is not Baire. -/
theorem not_baireSpace_vietoris_ctSet (hdisj : Pairwise (Disjoint on A))
    (hcof : ∀ z, IsCofinal (A z)) (hstar : ∀ z, A z ⊆ StarSet K) :
    ¬ BaireSpace (VietorisHyperspace (ctSet A)) := by
  intro hB
  obtain ⟨x, hx, -⟩ := exists_mem_cylinder hcof hstar (fun _ => ⟨0, Classical.arbitrary K⟩) 0
  have hne : Nonempty (VietorisHyperspace (ctSet A)) :=
    ⟨⟨{⟨x, hx⟩}, isClosed_singleton, singleton_nonempty _⟩⟩
  have hd := dense_iInter_of_isOpen_nat (fun n => isOpen_goodOpen (A := A) n)
    (fun n => dense_goodOpen hcof hstar n)
  rw [iInter_goodOpen_eq_empty hdisj] at hd
  exact not_nonempty_iff_eq_empty.2 rfl (hd.nonempty)

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire

end
end _Consolidated_003

-- Source: WijsmanBaire/VietorisMetric.lean
section _Consolidated_004

/-!
# Vietoris hyperspaces of metric spaces, and induced maps of subcontinuum hyperspaces

For a metric space `α` and the Vietoris topology on `VietorisHyperspace α` (the topology generated
by the sets `{F | F ⊆ U}` and `{F | F ∩ U ≠ ∅}`, `U` open):

* `CloseTo ε L K`: each of `L`, `K` lies in the open `ε`-thickening of the other (Hausdorff
  distance less than `ε`, up to the boundary case);
* `exists_closeTo_mem`: a Vietoris-open set containing a compact `K` contains every closed set
  that is `ε`-close to `K`, for some `ε > 0`;
* `tendsto_of_closeTo`: subcontinua eventually `ε`-close to a compact `M`, for every `ε`, converge
  to `M`;
* `eventually_subset_of_tendsto`, `eventually_inter_nonempty_of_tendsto`: the defining
  neighbourhoods, along a convergent sequence of subcontinua;
* `subset_of_tendsto_of_subset`: limits are monotone under termwise inclusion;
* `hyperMap`: the map of subcontinuum hyperspaces induced by a homeomorphism, continuous
  (`continuous_hyperMap`).

All are standard facts (one direction of the comparison between the Vietoris topology and the
Hausdorff metric); they are proved here directly from the definitions.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

/-- `L` is `ε`-close to `K`: each lies in the open `ε`-thickening of the other. -/
def CloseTo {α : Type*} [PseudoMetricSpace α] (ε : ℝ) (L K : Set α) : Prop :=
  L ⊆ thickening ε K ∧ K ⊆ thickening ε L

section Metric

variable {α : Type*} [MetricSpace α]

/-- A Vietoris-open set containing a compact `K` contains every closed set `ε`-close to `K`, for
some `ε > 0`. -/
theorem exists_closeTo_mem {𝒰 : Set (VietorisHyperspace α)} (h𝒰 : IsOpen 𝒰)
    {K : VietorisHyperspace α} (hK : IsCompact K.val) (hK𝒰 : K ∈ 𝒰) :
    ∃ ε > 0, ∀ L : VietorisHyperspace α, CloseTo ε L.val K.val → L ∈ 𝒰 := by
  obtain ⟨U₀, 𝒱, hU₀, hKU₀, hf, hV, hB⟩ := exists_basic_nhd h𝒰 hK𝒰
  obtain ⟨ε₀, hε₀, hε₀U⟩ := hK.exists_thickening_subset_open hU₀ hKU₀
  have hev : ∀ V ∈ 𝒱, ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∃ k ∈ K.val, ball k ε ⊆ V := by
    intro V hV𝒱
    obtain ⟨hVo, k, hkK, hkV⟩ := hV V hV𝒱
    obtain ⟨r, hr, hrV⟩ := Metric.isOpen_iff.1 hVo k hkV
    filter_upwards [Ioo_mem_nhdsGT hr] with ε hε
    exact ⟨k, hkK, (ball_subset_ball hε.2.le).trans hrV⟩
  have hall := (hf.eventually_all).2 hev
  obtain ⟨ε, ⟨hεV, hεε₀⟩, hεpos⟩ :=
    ((hall.and (Ioo_mem_nhdsGT hε₀)).and self_mem_nhdsWithin).exists
  refine ⟨ε, hεpos, fun L hL => hB L ?_ ?_⟩
  · exact hL.1.trans ((thickening_mono hεε₀.2.le _).trans hε₀U)
  · intro V hV𝒱
    obtain ⟨k, hkK, hkV⟩ := hεV V hV𝒱
    obtain ⟨l, hlL, hkl⟩ := mem_thickening_iff.1 (hL.2 hkK)
    exact ⟨l, hlL, hkV (by rw [mem_ball, dist_comm]; exact hkl)⟩

/-- Subcontinua eventually `ε`-close to a compact `M`, for every `ε > 0`, converge to `M`. -/
theorem tendsto_of_closeTo {s : ℕ → SubcontinuumHyperspace α} {M : SubcontinuumHyperspace α}
    (hM : IsCompact M.val.val)
    (h : ∀ ε > 0, ∀ᶠ n in atTop, CloseTo ε (s n).val.val M.val.val) :
    Tendsto s atTop (𝓝 M) := by
  have hI : Topology.IsInducing
      (Subtype.val : SubcontinuumHyperspace α → VietorisHyperspace α) := ⟨rfl⟩
  refine hI.tendsto_nhds_iff.2 ?_
  apply TopologicalSpace.tendsto_nhds_generateFrom_iff.2
  rintro S (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩) hMS
  · obtain ⟨ε, hε, hεU⟩ := hM.exists_thickening_subset_open hU hMS
    filter_upwards [h ε hε] with n hn
    exact hn.1.trans hεU
  · obtain ⟨m, hmM, hmU⟩ := hMS
    obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 hU m hmU
    filter_upwards [h ε hε] with n hn
    obtain ⟨l, hl, hml⟩ := mem_thickening_iff.1 (hn.2 hmM)
    exact ⟨l, hl, hεU (by rw [mem_ball, dist_comm]; exact hml)⟩

end Metric

section Top

variable {α : Type*} [TopologicalSpace α]

/-- Along a convergent sequence of subcontinua, the terms eventually lie in any open set
containing the limit. -/
theorem eventually_subset_of_tendsto {s : ℕ → SubcontinuumHyperspace α}
    {M : SubcontinuumHyperspace α} (hs : Tendsto s atTop (𝓝 M)) {O : Set α} (hO : IsOpen O)
    (hMO : M.val.val ⊆ O) : ∀ᶠ n in atTop, (s n).val.val ⊆ O := by
  have h1 : IsOpen ((Subtype.val : SubcontinuumHyperspace α → VietorisHyperspace α) ⁻¹'
      {F : VietorisHyperspace α | F.val ⊆ O}) :=
    continuous_subtypeVal.isOpen_preimage _ (isOpen_upper hO)
  exact hs (h1.mem_nhds hMO)

/-- Along a convergent sequence of subcontinua, the terms eventually meet any open set meeting
the limit. -/
theorem eventually_inter_nonempty_of_tendsto {s : ℕ → SubcontinuumHyperspace α}
    {M : SubcontinuumHyperspace α} (hs : Tendsto s atTop (𝓝 M)) {O : Set α} (hO : IsOpen O)
    (hMO : (M.val.val ∩ O).Nonempty) : ∀ᶠ n in atTop, ((s n).val.val ∩ O).Nonempty := by
  have h1 : IsOpen ((Subtype.val : SubcontinuumHyperspace α → VietorisHyperspace α) ⁻¹'
      {F : VietorisHyperspace α | (F.val ∩ O).Nonempty}) :=
    continuous_subtypeVal.isOpen_preimage _ (isOpen_lower hO)
  exact hs (h1.mem_nhds hMO)

end Top

/-- Limits of subcontinua are monotone under termwise inclusion. -/
theorem subset_of_tendsto_of_subset {α : Type*} [MetricSpace α]
    {s s' : ℕ → SubcontinuumHyperspace α} {M M' : SubcontinuumHyperspace α}
    (hs : Tendsto s atTop (𝓝 M)) (hs' : Tendsto s' atTop (𝓝 M'))
    (h : ∀ n, (s n).val.val ⊆ (s' n).val.val) : M.val.val ⊆ M'.val.val := by
  intro z hzM
  by_contra hz
  have hpos : 0 < infDist z M'.val.val :=
    (M'.val.property.1.notMem_iff_infDist_pos M'.val.property.2).1 hz
  set r := infDist z M'.val.val
  have hW := eventually_subset_of_tendsto hs' (isOpen_thickening (δ := r / 2))
    (self_subset_thickening (half_pos hpos) _)
  have hU := eventually_inter_nonempty_of_tendsto hs (isOpen_ball (x := z) (ε := r / 2))
    ⟨z, hzM, mem_ball_self (half_pos hpos)⟩
  obtain ⟨n, hnW, w, hws, hwU⟩ := (hW.and hU).exists
  obtain ⟨m, hm, hwm⟩ := mem_thickening_iff.1 (hnW (h n hws))
  have h1 : r ≤ dist z m := infDist_le_dist_of_mem hm
  have h2 : dist z w < r / 2 := by rw [dist_comm]; exact hwU
  have := dist_triangle z w m
  linarith

section Map

variable {α β : Type*} [TopologicalSpace α] [TopologicalSpace β]

/-- The map of subcontinuum hyperspaces induced by a homeomorphism. -/
def hyperMap (h : α ≃ₜ β) (K : SubcontinuumHyperspace α) : SubcontinuumHyperspace β :=
  ⟨⟨h '' K.val.val, (h.isClosed_image).2 K.val.property.1, K.val.property.2.image _⟩,
    K.property.image _ h.continuous.continuousOn⟩

@[simp] theorem hyperMap_val (h : α ≃ₜ β) (K : SubcontinuumHyperspace α) :
    (hyperMap h K).val.val = h '' K.val.val := rfl

/-- The induced map of subcontinuum hyperspaces is continuous. -/
theorem continuous_hyperMap (h : α ≃ₜ β) : Continuous (hyperMap h) := by
  apply Continuous.subtype_mk
  apply continuous_generateFrom_iff.2
  rintro S (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have : IsOpen ((Subtype.val : SubcontinuumHyperspace α → VietorisHyperspace α) ⁻¹'
        {F : VietorisHyperspace α | F.val ⊆ h ⁻¹' U}) :=
      continuous_subtypeVal.isOpen_preimage _ (isOpen_upper (hU.preimage h.continuous))
    refine Eq.subst (motive := fun T => IsOpen T) ?_ this
    ext K
    exact image_subset_iff.symm
  · have : IsOpen ((Subtype.val : SubcontinuumHyperspace α → VietorisHyperspace α) ⁻¹'
        {F : VietorisHyperspace α | (F.val ∩ h ⁻¹' U).Nonempty}) :=
      continuous_subtypeVal.isOpen_preimage _ (isOpen_lower (hU.preimage h.continuous))
    refine Eq.subst (motive := fun T => IsOpen T) ?_ this
    ext K
    constructor
    · rintro ⟨a, ha, hu⟩
      exact ⟨h a, ⟨a, ha, rfl⟩, hu⟩
    · rintro ⟨_, ⟨a, ha, rfl⟩, hu⟩
      exact ⟨a, ha, hu⟩

/-- Convergent sequences of subcontinua are carried to convergent sequences by a
homeomorphism. -/
theorem tendsto_hyperMap (h : α ≃ₜ β) {s : ℕ → SubcontinuumHyperspace α}
    {M : SubcontinuumHyperspace α} (hs : Tendsto s atTop (𝓝 M)) :
    Tendsto (fun n => hyperMap h (s n)) atTop (𝓝 (hyperMap h M)) :=
  ((continuous_hyperMap h).tendsto M).comp hs

end Map


end TopologyByExample.OpenProblems.Solutions.WijsmanBaire

end
end _Consolidated_004
