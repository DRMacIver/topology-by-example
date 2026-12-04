/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SpecializationPairs

/-!
# The scattered double of the unit interval

This file defines the generic construction `TopologyByExample.ScatteredDouble Y` on `Y × Bool`
and instantiates it at the unit interval as `TopologyByExample.ScatteredDoubleInterval`.

A subset `U` of `ScatteredDouble Y` is open iff whenever `(y, true) ∈ U`, there is an open
neighbourhood `V ⊆ Y` of `y` such that `V × {false} ⊆ U`. Every lower point `(y, false)` is
isolated and the upper layer `Y × {true}` is closed and discrete, so `ScatteredDouble Y` is
always scattered. Whenever `Y` is connected, `ScatteredDouble Y` is connected.

For `Y = [0, 1]`, the horizontal projection gives a non-constant continuous real-valued function,
the rational and irrational subsets of the upper layer are disjoint closed sets with no disjoint
open neighbourhoods (so the space is not normal), disjoint vertical specialization pairs rule out
biconnectedness, and a decreasing sequence of dense closed subsets of the upper layer with empty
intersection rules out countable metacompactness via Baire category on `[0, 1]`.

## Main statements

* `TopologyByExample.ScatteredDouble`: the scattered double of a topological space `Y`.
* `TopologyByExample.ScatteredDoubleInterval`: `ScatteredDouble unitInterval`.
* `TopologyByExample.ScatteredDoubleInterval.scatteredSpace`
* `TopologyByExample.ScatteredDoubleInterval.preconnectedSpace`
* `TopologyByExample.ScatteredDoubleInterval.not_normalSpace`
* `TopologyByExample.ScatteredDoubleInterval.not_stronglyConnectedSpace`
* `TopologyByExample.ScatteredDoubleInterval.not_biconnectedSpace`
* `TopologyByExample.ScatteredDoubleInterval.not_countablyMetacompactSpace`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

/-! ### Generic `ScatteredDouble` construction -/

/-- The scattered double of a space `Y`: two copies of `Y`, where the lower copy (`upper = false`)
consists of isolated points and open neighbourhoods of `(y, true)` contain `V × {false}` for some
open neighbourhood `V` of `y` in `Y`. -/
@[ext]
structure ScatteredDouble (Y : Type*) : Type _ where
  /-- The base coordinate in `Y`. -/
  coord : Y
  /-- `false` for the open discrete lower layer, `true` for the closed discrete upper layer. -/
  upper : Bool

namespace ScatteredDouble

variable {Y : Type*} [TopologicalSpace Y]

/-- Topology on `ScatteredDouble Y`: a set `U` is open iff every upper point `(y, true) ∈ U` has
an open neighbourhood `V ⊆ Y` of `y` whose lower copy lies inside `U`. -/
instance instTopologicalSpace : TopologicalSpace (ScatteredDouble Y) where
  IsOpen U :=
    ∀ y : Y, ⟨y, true⟩ ∈ U → ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ ∀ z ∈ V, ⟨z, false⟩ ∈ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _⟩
  isOpen_inter := fun U₁ U₂ h₁ h₂ y hy ↦ by
    obtain ⟨V₁, hV₁, hy₁, hsub₁⟩ := h₁ y hy.1
    obtain ⟨V₂, hV₂, hy₂, hsub₂⟩ := h₂ y hy.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hy₁, hy₂⟩, fun z hz ↦ ⟨hsub₁ z hz.1, hsub₂ z hz.2⟩⟩
  isOpen_sUnion := fun S hS y ⟨U, hUS, hyU⟩ ↦ by
    obtain ⟨V, hV, hyV, hsub⟩ := hS U hUS y hyU
    exact ⟨V, hV, hyV, fun z hz ↦ ⟨U, hUS, hsub z hz⟩⟩

instance instNonempty [Nonempty Y] : Nonempty (ScatteredDouble Y) :=
  ⟨⟨Classical.arbitrary Y, false⟩⟩

instance instNontrivial [Nonempty Y] : Nontrivial (ScatteredDouble Y) :=
  ⟨⟨⟨Classical.arbitrary Y, false⟩, ⟨Classical.arbitrary Y, true⟩, fun h ↦ by
    have hbool := congrArg ScatteredDouble.upper h
    exact Bool.false_ne_true hbool⟩⟩

/-- Projection to the base space `Y` is continuous. -/
theorem continuous_coord : Continuous (ScatteredDouble.coord (Y := Y)) := by
  rw [continuous_def]
  intro W hW y hy
  exact ⟨W, hW, hy, fun _ hz ↦ hz⟩

/-- Every subset of the upper layer is closed in `ScatteredDouble Y`. -/
theorem isClosed_upper (A : Set Y) :
    IsClosed {p : ScatteredDouble Y | p.upper = true ∧ p.coord ∈ A} := by
  rw [← isOpen_compl_iff]
  intro y _
  exact ⟨univ, isOpen_univ, mem_univ y, fun z _ hz ↦ Bool.false_ne_true hz.1⟩

/-- Every lower point `(y, false)` specializes to the corresponding upper point `(y, true)`. -/
theorem specializes_false_true (y : Y) :
    (⟨y, false⟩ : ScatteredDouble Y) ⤳ ⟨y, true⟩ := by
  rw [specializes_iff_forall_open]
  intro U hU hyU
  obtain ⟨V, -, hyV, hsub⟩ := hU y hyU
  exact hsub y hyV

/-- `ScatteredDouble Y` is scattered for every topological space `Y`: lower points are open
singletons, and upper points are isolated within the upper layer. -/
theorem scatteredSpace : ScatteredSpace (ScatteredDouble Y) := by
  rw [scatteredSpace_iff_exists_isolated]
  intro S hS
  by_cases hlow : ∃ y : Y, ⟨y, false⟩ ∈ S
  · obtain ⟨y, hyS⟩ := hlow
    have hopen : IsOpen ({⟨y, false⟩} : Set (ScatteredDouble Y)) := fun z hz ↦ by
      have hbool := congrArg ScatteredDouble.upper (mem_singleton_iff.mp hz)
      exact (Bool.false_ne_true hbool.symm).elim
    refine ⟨⟨y, false⟩, hyS, {⟨y, false⟩}, hopen.mem_nhds rfl, ?_⟩
    rintro p ⟨hp, -⟩
    exact hp
  · push Not at hlow
    obtain ⟨p, hpS⟩ := hS
    cases hb : p.upper with
    | false => exact (hlow p.coord (by rwa [← hb])).elim
    | true =>
      let U : Set (ScatteredDouble Y) := {p} ∪ {q | q.upper = false}
      have hopen : IsOpen U := fun z _ ↦
        ⟨univ, isOpen_univ, mem_univ z, fun w _ ↦ Or.inr rfl⟩
      refine ⟨p, hpS, U, hopen.mem_nhds (Or.inl rfl), ?_⟩
      rintro q ⟨hqU, hqS⟩
      rcases hqU with hq | hqfalse
      · exact hq
      · exact (hlow q.coord (by rwa [← hqfalse])).elim

/-- If `Y` is connected, then `ScatteredDouble Y` is connected. -/
theorem preconnectedSpace [PreconnectedSpace Y] : PreconnectedSpace (ScatteredDouble Y) := by
  rw [preconnectedSpace_iff_univ]
  rintro U V hU hV hcov ⟨⟨py, pb⟩, -, hpU⟩ ⟨⟨qy, qb⟩, -, hqV⟩
  let U₀ : Set Y := {y | ⟨y, false⟩ ∈ U}
  let V₀ : Set Y := {y | ⟨y, false⟩ ∈ V}
  have hU₀ : U₀.Nonempty := by
    cases pb with
    | false => exact ⟨py, hpU⟩
    | true =>
      obtain ⟨W, -, hpW, hsub⟩ := hU py hpU
      exact ⟨py, hsub py hpW⟩
  have hV₀ : V₀.Nonempty := by
    cases qb with
    | false => exact ⟨qy, hqV⟩
    | true =>
      obtain ⟨W, -, hqW, hsub⟩ := hV qy hqV
      exact ⟨qy, hsub qy hqW⟩
  have hcl_cov : (univ : Set Y) ⊆ closure U₀ ∪ closure V₀ := by
    intro y _
    rcases hcov (mem_univ ⟨y, false⟩) with hyU | hyV
    · exact Or.inl (subset_closure hyU)
    · exact Or.inr (subset_closure hyV)
  have hcl_meet : (closure U₀ ∩ closure V₀).Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty] at hempty
    have hdisj : Disjoint (closure U₀) (closure V₀) := disjoint_iff_inter_eq_empty.mpr hempty
    have hcompl : (closure U₀)ᶜ = closure V₀ := by
      ext y
      constructor
      · intro hy
        exact (hcl_cov (mem_univ y)).resolve_left hy
      · intro hy hyU
        exact hdisj.le_bot ⟨hyU, hy⟩
    have hclopen : IsClopen (closure U₀) :=
      ⟨isClosed_closure, isClosed_compl_iff.mp (hcompl ▸ isClosed_closure)⟩
    rcases isClopen_iff.mp hclopen with h0 | h1
    · obtain ⟨y, hy⟩ := hU₀
      exact (h0 ▸ subset_closure hy : y ∈ (∅ : Set Y))
    · obtain ⟨y, hy⟩ := hV₀
      exact hdisj.le_bot ⟨h1.symm ▸ mem_univ y, subset_closure hy⟩
  obtain ⟨y, hyU₀, hyV₀⟩ := hcl_meet
  rcases hcov (mem_univ ⟨y, true⟩) with hU1 | hV1
  · obtain ⟨W, hW, hyW, hsub⟩ := hU y hU1
    obtain ⟨z, hzW, hzV⟩ := mem_closure_iff.mp hyV₀ W hW hyW
    exact ⟨⟨z, false⟩, mem_univ _, hsub z hzW, hzV⟩
  · obtain ⟨W, hW, hyW, hsub⟩ := hV y hV1
    obtain ⟨z, hzW, hzU⟩ := mem_closure_iff.mp hyU₀ W hW hyW
    exact ⟨⟨z, false⟩, mem_univ _, hzU, hsub z hzW⟩

end ScatteredDouble

/-! ### `ScatteredDoubleInterval` -/

/-- The scattered double of the unit interval `[0, 1]`. -/
abbrev ScatteredDoubleInterval : Type := ScatteredDouble unitInterval

namespace ScatteredDoubleInterval

/-- `ScatteredDoubleInterval` is scattered. -/
theorem scatteredSpace : ScatteredSpace ScatteredDoubleInterval :=
  ScatteredDouble.scatteredSpace

/-- `ScatteredDoubleInterval` is connected. -/
theorem preconnectedSpace : PreconnectedSpace ScatteredDoubleInterval :=
  ScatteredDouble.preconnectedSpace

/-- The projection to `[0, 1]` yields a non-constant continuous real-valued function. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace ScatteredDoubleInterval := by
  intro h
  let f : C(ScatteredDoubleInterval, ℝ) :=
    ⟨fun p ↦ (p.coord : ℝ), continuous_subtypeVal.comp ScatteredDouble.continuous_coord⟩
  have heq := h.apply_eq_apply f ⟨0, false⟩ ⟨1, false⟩
  change ((0 : unitInterval) : ℝ) = ((1 : unitInterval) : ℝ) at heq
  norm_num at heq

/-- Disjoint specialization pairs over `0` and `1` obstruct biconnectedness. -/
theorem not_biconnectedSpace : ¬ BiconnectedSpace ScatteredDoubleInterval := by
  have h01 : (0 : unitInterval) ≠ 1 := zero_ne_one
  apply not_biconnected_of_specialization_pairs
    (ScatteredDouble.specializes_false_true (0 : unitInterval))
    (ScatteredDouble.specializes_false_true (1 : unitInterval))
  simp [ScatteredDouble.ext_iff, h01]

/-- `ScatteredDoubleInterval` is not normal: the rational and irrational subsets of the upper
layer are disjoint closed sets with no disjoint open neighbourhoods. -/
theorem not_normalSpace : ¬ NormalSpace ScatteredDoubleInterval := by
  intro h
  let Q : Set unitInterval := {t | ∃ q : ℚ, (q : ℝ) = t.val}
  let F₁ : Set ScatteredDoubleInterval := {p | p.upper = true ∧ p.coord ∈ Q}
  let F₂ : Set ScatteredDoubleInterval := {p | p.upper = true ∧ p.coord ∈ Qᶜ}
  have hF₁ : IsClosed F₁ := ScatteredDouble.isClosed_upper Q
  have hF₂ : IsClosed F₂ := ScatteredDouble.isClosed_upper Qᶜ
  have hdisj : Disjoint F₁ F₂ := by
    rw [Set.disjoint_left]
    intro p hp₁ hp₂
    exact hp₂.2 hp₁.2
  obtain ⟨U, V, hU, hV, hsubU, hsubV, hUV⟩ := normal_separation hF₁ hF₂ hdisj
  let OU : Set unitInterval := interior {t | ⟨t, false⟩ ∈ U}
  let OV : Set unitInterval := interior {t | ⟨t, false⟩ ∈ V}
  have hcov : (univ : Set unitInterval) ⊆ OU ∪ OV := by
    intro t _
    by_cases ht : t ∈ Q
    · obtain ⟨W, hW, htW, hsub⟩ := hU t (hsubU ⟨rfl, ht⟩)
      exact Or.inl (mem_interior.mpr ⟨W, hsub, hW, htW⟩)
    · obtain ⟨W, hW, htW, hsub⟩ := hV t (hsubV ⟨rfl, ht⟩)
      exact Or.inr (mem_interior.mpr ⟨W, hsub, hW, htW⟩)
  have hOU_ne : OU.Nonempty := by
    have h0Q : (0 : unitInterval) ∈ Q := ⟨0, by simp⟩
    obtain ⟨W, hW, h0W, hsub⟩ := hU 0 (hsubU ⟨rfl, h0Q⟩)
    exact ⟨0, mem_interior.mpr ⟨W, hsub, hW, h0W⟩⟩
  have hOV_ne : OV.Nonempty := by
    have hmem : Real.sqrt 2 / 2 ∈ Icc (0 : ℝ) 1 := by
      constructor
      · positivity
      · have hsq : Real.sqrt 2 ≤ 2 := by
          rw [Real.sqrt_le_left (by positivity)]
          norm_num
        linarith
    let t₁ : unitInterval := ⟨Real.sqrt 2 / 2, hmem⟩
    have ht₁Q : t₁ ∉ Q := by
      rintro ⟨q, hq⟩
      apply irrational_sqrt_two
      refine ⟨2 * q, ?_⟩
      have hq' : (q : ℝ) = Real.sqrt 2 / 2 := hq
      push_cast
      linarith
    obtain ⟨W, hW, htW, hsub⟩ := hV t₁ (hsubV ⟨rfl, ht₁Q⟩)
    exact ⟨t₁, mem_interior.mpr ⟨W, hsub, hW, htW⟩⟩
  obtain ⟨s, -, hsU, hsV⟩ :=
    isPreconnected_univ OU OV isOpen_interior isOpen_interior hcov
      (by simpa using hOU_ne) (by simpa using hOV_ne)
  exact hUV.le_bot ⟨interior_subset (s := {t | ⟨t, false⟩ ∈ U}) hsU,
    interior_subset (s := {t | ⟨t, false⟩ ∈ V}) hsV⟩

/-- For any real shift `c`, the shifted rationals `{t ∈ [0, 1] | ∃ q : ℚ, t = q + c}` are dense
in `[0, 1]`. -/
private theorem dense_shifted_rat (c : ℝ) :
    Dense {t : unitInterval | ∃ q : ℚ, t.val = (q : ℝ) + c} := by
  rw [dense_iff_inter_open]
  intro W hW hWne
  obtain ⟨t₀, ht₀W⟩ := hWne
  obtain ⟨W', hW'open, rfl⟩ := isOpen_induced_iff.mp hW
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hW'open t₀.val ht₀W
  have hstep : ∃ a b : ℝ, a < b ∧ Ioo a b ⊆ Icc (0 : ℝ) 1 ∩ Metric.ball t₀.val ε := by
    by_cases hlt : t₀.val < 1
    · refine ⟨t₀.val, min 1 (t₀.val + ε), lt_min hlt (by linarith), fun r hr ↦ ?_⟩
      refine ⟨⟨t₀.property.1.trans hr.1.le, hr.2.le.trans (min_le_left _ _)⟩, ?_⟩
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [hr.1, hr.2, min_le_right (1 : ℝ) (t₀.val + ε)]
    · have ht1 : t₀.val = 1 := le_antisymm t₀.property.2 (not_lt.mp hlt)
      refine ⟨max 0 (1 - ε), 1, max_lt zero_lt_one (by linarith), fun r hr ↦ ?_⟩
      refine ⟨⟨(le_max_left _ _).trans hr.1.le, hr.2.le⟩, ?_⟩
      rw [Metric.mem_ball, Real.dist_eq, ht1, abs_lt]
      constructor <;> linarith [hr.1, hr.2, le_max_right (0 : ℝ) (1 - ε)]
  obtain ⟨a, b, hab, hIoo⟩ := hstep
  obtain ⟨q, hqa, hqb⟩ := exists_rat_btwn (show a - c < b - c by linarith)
  have hmem : (q : ℝ) + c ∈ Ioo a b := ⟨by linarith, by linarith⟩
  have hIcc : (q : ℝ) + c ∈ Icc (0 : ℝ) 1 := (hIoo hmem).1
  refine ⟨⟨(q : ℝ) + c, hIcc⟩, hball (hIoo hmem).2, ⟨q, rfl⟩⟩

/-- `ScatteredDoubleInterval` is not countably metacompact: the sets
`F n = {⟨t, true⟩ | ∃ m ≥ n, ∃ q : ℚ, t = q + m √2}` form a decreasing sequence of closed sets
with empty intersection, while any open superset of `F n` has dense interior on the lower layer,
contradicting Baire category on `[0, 1]`. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace ScatteredDoubleInterval := by
  let D : ℕ → Set unitInterval :=
    fun n ↦ {t | ∃ m ≥ n, ∃ q : ℚ, t.val = (q : ℝ) + (m : ℝ) * Real.sqrt 2}
  let F : ℕ → Set ScatteredDoubleInterval := fun n ↦ {p | p.upper = true ∧ p.coord ∈ D n}
  refine not_countablyMetacompactSpace_of_dense_interiors
    (fun t : unitInterval ↦ (⟨t, false⟩ : ScatteredDoubleInterval)) F
    (fun n ↦ ScatteredDouble.isClosed_upper (D n))
    (fun n₁ n₂ hle p hp ↦ ⟨hp.1, let ⟨m, hm, q, hq⟩ := hp.2; ⟨m, hle.trans hm, q, hq⟩⟩)
    ?_ ?_
  · apply eq_empty_iff_forall_notMem.mpr
    intro p hp
    obtain ⟨-, m₀, -, q₀, hq₀⟩ := mem_iInter.mp hp 0
    obtain ⟨-, m₁, hm₁, q₁, hq₁⟩ := mem_iInter.mp hp (m₀ + 1)
    have hdiff_pos : (0 : ℝ) < ((m₁ : ℝ) - (m₀ : ℝ)) := by
      have hlt : (m₀ : ℝ) < (m₁ : ℝ) := by exact_mod_cast Nat.lt_of_succ_le hm₁
      linarith
    have hdiff_ne : ((m₁ : ℝ) - (m₀ : ℝ)) ≠ 0 := ne_of_gt hdiff_pos
    apply irrational_sqrt_two
    refine ⟨(q₀ - q₁) / ((m₁ : ℚ) - (m₀ : ℚ)), ?_⟩
    have hq_eq : (q₀ : ℝ) + (m₀ : ℝ) * Real.sqrt 2 = (q₁ : ℝ) + (m₁ : ℝ) * Real.sqrt 2 :=
      hq₀.symm.trans hq₁
    push_cast
    rw [div_eq_iff hdiff_ne]
    linarith
  · intro n U hU hFU
    have hsub : {t : unitInterval | ∃ q : ℚ, t.val = (q : ℝ) + (n : ℝ) * Real.sqrt 2} ⊆
        interior ((fun t : unitInterval ↦ (⟨t, false⟩ : ScatteredDoubleInterval)) ⁻¹' U) := by
      intro t ⟨q, hq⟩
      have htU : (⟨t, true⟩ : ScatteredDoubleInterval) ∈ U := hFU ⟨rfl, n, le_rfl, q, hq⟩
      obtain ⟨V, hV, htV, hVsub⟩ := hU t htU
      exact mem_interior.mpr ⟨V, hVsub, hV, htV⟩
    exact (dense_shifted_rat ((n : ℝ) * Real.sqrt 2)).mono hsub

end ScatteredDoubleInterval

end TopologyByExample
