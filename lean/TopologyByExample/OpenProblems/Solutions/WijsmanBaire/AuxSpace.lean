/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions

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
  simp [auxD]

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
  · subst h2; rw [auxD_self]; simp
  by_cases h3 : p' = p''
  · subst h3; rw [auxD_self]; simp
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
    · simp [auxDist]
    · simp [auxDist, auxD_self]
  dist_comm := by
    rintro (x | p) (y | p')
    · simp [auxDist, dist_comm]
    · rfl
    · rfl
    · exact auxD_comm p p'
  dist_triangle := by
    rintro (x | p) (y | p') (z | p'') <;> simp only [auxDist]
    · exact min_dist_triangle x y z
    · linarith [auxG_lip p'' x y]
    · linarith [min_le_right (dist x z) 1, auxG_nonneg p' x, auxG_nonneg p' z]
    · by_cases h : p' = p''
      · subst h; rw [auxD_self]; simp
      · linarith [one_le_auxD h, auxG_le_one p'' x, auxG_nonneg p' x]
    · have := auxG_lip p z y
      rw [dist_comm] at this
      linarith
    · linarith [auxD_le_two p p'', auxG_nonneg p y, auxG_nonneg p'' y]
    · by_cases h : p = p'
      · subst h; rw [auxD_self]; simp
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
