/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KCSquare
public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Sequences
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.TietzeExtension

/-!
# Levels of Σ-products

Let `c 0 = 0` and `c (n + 1) = 1 / (n + 1)`. In the cube `[0, 1] ^ ℝ`, let the level `n` consist of
the points with all but countably many coordinates equal to `c n`. On the union of the levels, let
a neighbourhood of a point of level `n` contain the nearby points of level at least `n`.

* A sequence has a subsequence of constant level or of levels tending to infinity. A further
  subsequence converges in countably many coordinates, and in the others it is `c m` or tends
  to `c 0`. The space is sequentially compact.
* Every level is dense in the cube, and its intersection with a box is convex. The space is
  connected and locally connected, and it has the countable chain condition.
* The sets of points of level at least `n` are dense open sets with empty intersection.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SigmaLevels

/-- The common value of most coordinates at a given level. -/
def val : ℕ → ℝ
  | 0 => 0
  | n + 1 => 1 / (n + 1)

theorem val_mem (n : ℕ) : val n ∈ Icc (0 : ℝ) 1 := by
  cases n with
  | zero => simp [val]
  | succ n =>
    refine ⟨by simp only [val]; positivity, ?_⟩
    simp only [val]
    exact (div_le_one (by positivity)).mpr (by linarith [n.cast_nonneg (α := ℝ)])

theorem val_injective : Function.Injective val := by
  have hp (n : ℕ) : 0 < val (n + 1) := by simp only [val]; positivity
  intro m n h
  cases m with
  | zero => cases n with
    | zero => rfl
    | succ n => exact ((hp n).ne h).elim
  | succ m => cases n with
    | zero => exact ((hp m).ne' h).elim
    | succ n =>
      simp only [val, one_div, inv_inj, add_left_inj, Nat.cast_inj] at h
      rw [h]

theorem tendsto_val : Tendsto val atTop (𝓝 (val 0)) :=
  (tendsto_add_atTop_iff_nat 1).mp tendsto_one_div_add_atTop_nhds_zero_nat

/-- The points of the cube with almost all coordinates equal to one of the values. -/
@[ext]
structure Space where
  /-- The coordinates. -/
  coord : ℝ → ℝ
  /-- The coordinates lie in the unit interval. -/
  mem_Icc : ∀ a, coord a ∈ Icc (0 : ℝ) 1
  /-- All but countably many coordinates agree with the value of some level. -/
  exists_level : ∃ n, {a | coord a ≠ val n}.Countable

/-- The level of a point. -/
def level (x : Space) : ℕ := x.exists_level.choose

theorem countable_level (x : Space) : {a | x.coord a ≠ val (level x)}.Countable :=
  x.exists_level.choose_spec

theorem level_eq {x : Space} {n : ℕ} (h : {a | x.coord a ≠ val n}.Countable) : level x = n := by
  by_contra hne
  refine not_countable_univ (α := ℝ) (((countable_level x).union h).mono fun a _ ↦ ?_)
  by_contra ha
  simp only [mem_union, mem_ofPred_eq, not_or, not_not] at ha
  exact hne (val_injective (ha.1.symm.trans ha.2))

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (ℝ → ℝ), IsOpen V ∧ x.coord ∈ V ∧
    ∀ y : Space, y.coord ∈ V → level x ≤ level y → y ∈ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter := by
    rintro U W hU hW x ⟨hxU, hxW⟩
    obtain ⟨V, hV, hxV, h⟩ := hU x hxU
    obtain ⟨V', hV', hxV', h'⟩ := hW x hxW
    exact ⟨V ∩ V', hV.inter hV', ⟨hxV, hxV'⟩, fun y hy hl ↦ ⟨h y hy.1 hl, h' y hy.2 hl⟩⟩
  isOpen_sUnion := by
    rintro S hS x ⟨U, hU, hx⟩
    obtain ⟨V, hV, hxV, h⟩ := hS U hU x hx
    exact ⟨V, hV, hxV, fun y hy hl ↦ ⟨U, hU, h y hy hl⟩⟩

theorem isOpen_iff {U : Set Space} : IsOpen U ↔ ∀ x ∈ U, ∃ V : Set (ℝ → ℝ),
    IsOpen V ∧ x.coord ∈ V ∧ ∀ y : Space, y.coord ∈ V → level x ≤ level y → y ∈ U := Iff.rfl

theorem continuous_coord : Continuous Space.coord :=
  continuous_def.mpr fun V hV ↦ isOpen_iff.mpr fun _ hx ↦ ⟨V, hV, hx, fun _ hy _ ↦ hy⟩

instance : T2Space Space :=
  T2Space.of_injective_continuous (fun _ _ h ↦ Space.ext h) continuous_coord

/-- A map converges if its coordinates do and the levels are eventually high enough. -/
theorem tendsto_of_coord {ι : Type*} {l : Filter ι} {f : ι → Space} {x : Space}
    (h : Tendsto (fun i ↦ (f i).coord) l (𝓝 x.coord)) (hl : ∀ᶠ i in l, level x ≤ level (f i)) :
    Tendsto f l (𝓝 x) := by
  refine tendsto_nhds.mpr fun U hU hx ↦ ?_
  obtain ⟨V, hV, hxV, hVU⟩ := isOpen_iff.mp hU x hx
  filter_upwards [h.eventually (hV.mem_nhds hxV), hl] with i h₁ h₂ using hVU _ h₁ h₂

/-- A sequence of levels has a subsequence that is constant or tends to infinity. -/
theorem exists_level_subseq (l : ℕ → ℕ) : ∃ m, ∃ φ : ℕ → ℕ, StrictMono φ ∧
    (∀ i, m ≤ l (φ i)) ∧ Tendsto (fun i ↦ val (l (φ i))) atTop (𝓝 (val m)) := by
  by_cases h : ∃ m, ∃ᶠ i in atTop, l i = m
  · obtain ⟨m, hm⟩ := h
    obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop hm
    refine ⟨m, φ, hφ, fun i ↦ (h i).ge, tendsto_const_nhds.congr fun i ↦ ?_⟩
    rw [h i]
  · push Not at h
    have hl : Tendsto l atTop atTop := by
      refine tendsto_atTop.mpr fun m ↦ ?_
      have hm : ∀ᶠ i in atTop, ∀ k ∈ Finset.range m, l i ≠ k :=
        (Finset.eventually_all _).mpr fun k _ ↦ h k
      filter_upwards [hm] with i hi
      by_contra hlt
      exact hi _ (Finset.mem_range.mpr (not_le.mp hlt)) rfl
    exact ⟨0, id, strictMono_id, fun _ ↦ Nat.zero_le _, tendsto_val.comp hl⟩

instance : SeqCompactSpace Space where
  isSeqCompact_univ := by
    intro x _
    obtain ⟨m, φ, hφ, hm, hv⟩ := exists_level_subseq fun i ↦ level (x i)
    let S : Set ℝ := ⋃ i, {a | (x i).coord a ≠ val (level (x i))}
    have hS : S.Countable := countable_iUnion fun i ↦ countable_level _
    have := hS.to_subtype
    obtain ⟨y, ψ, hψ, hy⟩ := SeqCompactSpace.tendsto_subseq fun i (a : S) ↦
      (⟨(x (φ i)).coord a, (x (φ i)).mem_Icc a⟩ : Icc (0 : ℝ) 1)
    classical
    let z : Space := ⟨fun a ↦ if h : a ∈ S then y ⟨a, h⟩ else val m, fun a ↦ by
      by_cases h : a ∈ S
      · rw [dite_eq_left h]; exact (y ⟨a, h⟩).property
      · rw [dite_eq_right h]; exact val_mem m, m, hS.mono fun a ha ↦ by
      by_contra h
      exact ha (dite_eq_right h)⟩
    have hz : level z = m := level_eq (hS.mono fun a ha ↦ by
      by_contra h
      exact ha (dite_eq_right h))
    refine ⟨z, mem_univ _, φ ∘ ψ, hφ.comp hψ, tendsto_of_coord (tendsto_pi_nhds.mpr fun a ↦ ?_)
      (Eventually.of_forall fun i ↦ hz ▸ hm _)⟩
    by_cases h : a ∈ S
    · have h₁ := (continuous_subtypeVal.tendsto _).comp ((tendsto_pi_nhds.mp hy) ⟨a, h⟩)
      have h₂ : z.coord a = y ⟨a, h⟩ := dite_eq_left h
      rw [h₂]
      exact h₁
    · have h₂ : z.coord a = val m := dite_eq_right h
      rw [h₂]
      refine (hv.comp hψ.tendsto_atTop).congr fun i ↦ ?_
      by_contra hne
      exact h (mem_iUnion.mpr ⟨φ (ψ i), Ne.symm hne⟩)

/-- The points of level at least `n`. -/
def tail (n : ℕ) : Set Space := {x | n ≤ level x}

theorem isOpen_tail (n : ℕ) : IsOpen (tail n) :=
  isOpen_iff.mpr fun _ hx ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ hl ↦ le_trans hx hl⟩

/-- Every level is dense: change finitely many coordinates of a constant point. -/
theorem exists_mem_level {V : Set (ℝ → ℝ)} (hV : IsOpen V) {x : ℝ → ℝ}
    (hx : ∀ a, x a ∈ Icc (0 : ℝ) 1) (hxV : x ∈ V) (n : ℕ) :
    ∃ y : Space, y.coord ∈ V ∧ level y = n := by
  classical
  obtain ⟨F, u, hu, hFV⟩ := isOpen_pi_iff.mp hV x hxV
  have hc : {a | (if a ∈ F then x a else val n) ≠ val n}.Countable :=
    F.countable_toSet.mono fun a ha ↦ by
      by_contra h
      exact ha (ite_eq_right h)
  refine ⟨⟨fun a ↦ if a ∈ F then x a else val n, fun a ↦ ?_, n, hc⟩, hFV fun a ha ↦ ?_,
    level_eq hc⟩
  · by_cases h : a ∈ F
    · rw [ite_eq_left h]; exact hx a
    · rw [ite_eq_right h]; exact val_mem n
  · change (if a ∈ F then x a else val n) ∈ u a
    rw [ite_eq_left (Finset.mem_coe.mp ha)]
    exact (hu a ha).2

instance : Nonempty Space := ⟨fun _ ↦ 0, fun _ ↦ by simp, 0, by simp [val]⟩

theorem not_baireSpace : ¬ BaireSpace Space := by
  intro _
  have hd := dense_iInter_of_isOpen_nat isOpen_tail fun n ↦ by
    refine dense_iff_inter_open.mpr ?_
    rintro U hU ⟨x, hx⟩
    obtain ⟨V, hV, hxV, h⟩ := isOpen_iff.mp hU x hx
    obtain ⟨y, hyV, hy⟩ := exists_mem_level hV x.mem_Icc hxV (max n (level x))
    exact ⟨y, h y hyV (hy ▸ le_max_right _ _), (hy ▸ le_max_left _ _ : n ≤ level y)⟩
  obtain ⟨x, hx⟩ := hd.nonempty
  exact (level x).not_succ_le_self (mem_iInter.mp hx _)

/-- The points of level at least `n` in a convex open set form a preconnected set. -/
theorem isPreconnected {V : Set (ℝ → ℝ)} (hV : IsOpen V) (hc : Convex ℝ V) (n : ℕ) :
    IsPreconnected {x : Space | x.coord ∈ V ∧ n ≤ level x} := by
  have h₁ (n : ℕ) : IsPreconnected {x : Space | x.coord ∈ V ∧ level x = n} := by
    refine isPreconnected_of_forall_pair fun x hx y hy ↦ ?_
    have hcount : ({a | x.coord a ≠ val n} ∪ {a | y.coord a ≠ val n}).Countable :=
      (hx.2 ▸ countable_level x).union (hy.2 ▸ countable_level y)
    have hsub (t : unitInterval) : {a | (1 - t.val) * x.coord a + t.val * y.coord a ≠ val n} ⊆
        {a | x.coord a ≠ val n} ∪ {a | y.coord a ≠ val n} := by
      intro a ha
      by_contra h
      simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
      refine ha ?_
      rw [h.1, h.2]
      ring
    let γ (t : unitInterval) : Space :=
      ⟨fun a ↦ (1 - t.val) * x.coord a + t.val * y.coord a, fun a ↦
        convex_Icc (0 : ℝ) 1 (x.mem_Icc a) (y.mem_Icc a) (sub_nonneg.mpr t.property.2)
          t.property.1 (sub_add_cancel _ _), n, hcount.mono (hsub t)⟩
    have hl (t : unitInterval) : level (γ t) = n := level_eq (hcount.mono (hsub t))
    have hγ : Continuous γ := by
      refine continuous_iff_continuousAt.mpr fun t ↦ tendsto_of_coord ?_
        (Eventually.of_forall fun s ↦ ((hl t).trans (hl s).symm).le)
      refine Continuous.tendsto (f := fun s ↦ (γ s).coord) (continuous_pi fun a ↦ ?_) t
      change Continuous fun s : unitInterval ↦ (1 - s.val) * x.coord a + s.val * y.coord a
      fun_prop
    refine ⟨range γ, ?_, ⟨0, Space.ext (funext fun a ↦ by simp [γ])⟩,
      ⟨1, Space.ext (funext fun a ↦ by simp [γ])⟩, isPreconnected_range hγ⟩
    rintro _ ⟨t, rfl⟩
    exact ⟨hc hx.1 hy.1 (sub_nonneg.mpr t.property.2) t.property.1 (sub_add_cancel _ _), hl t⟩
  -- A point of level `m` is in the closure of each level `k ≥ m`.
  have hcl {x : Space} (hx : x.coord ∈ V) {k : ℕ} (hk : level x ≤ k) :
      x ∈ closure {x : Space | x.coord ∈ V ∧ level x = k} := by
    refine mem_closure_iff.mpr fun U hU hxU ↦ ?_
    obtain ⟨W, hW, hxW, h⟩ := isOpen_iff.mp hU x hxU
    obtain ⟨y, hy, hyk⟩ := exists_mem_level (hW.inter hV) x.mem_Icc ⟨hxW, hx⟩ k
    exact ⟨y, h y hy.1 (hyk ▸ hk), hy.2, hyk⟩
  refine isPreconnected_of_forall_pair fun x hx y hy ↦ ?_
  let k := max (level x) (level y)
  refine ⟨insert x (insert y {z : Space | z.coord ∈ V ∧ level z = k}), ?_, mem_insert _ _,
    mem_insert_of_mem _ (mem_insert _ _), ?_⟩
  · refine insert_subset hx (insert_subset hy fun z hz ↦ ⟨hz.1, ?_⟩)
    exact hx.2.trans ((le_max_left _ _).trans hz.2.ge)
  · refine (h₁ k).subset_closure
      ((subset_insert _ _).trans (subset_insert _ _)) ?_
    exact insert_subset (hcl hx.1 (le_max_left _ _))
      (insert_subset (hcl hy.1 (le_max_right _ _)) subset_closure)

instance : LocallyConnectedSpace Space := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hU ↦ ?_
  obtain ⟨W, hWU, hW, hxW⟩ := mem_nhds_iff.mp hU
  obtain ⟨V, hV, hxV, h⟩ := isOpen_iff.mp hW x hxW
  obtain ⟨F, u, hu, hFV⟩ := isOpen_pi_iff.mp hV _ hxV
  choose! ε hε hball using fun a ha ↦ Metric.isOpen_iff.mp (hu a ha).1 _ (hu a ha).2
  let B : Set (ℝ → ℝ) := (F : Set ℝ).pi fun a ↦ Metric.ball (x.coord a) (ε a)
  have hBo : IsOpen B := isOpen_set_pi F.finite_toSet fun _ _ ↦ Metric.isOpen_ball
  have hBc : Convex ℝ B := convex_pi fun _ _ ↦ convex_ball _ _
  have hxB : x.coord ∈ B := fun a ha ↦ Metric.mem_ball_self (hε a ha)
  refine ⟨{y | y.coord ∈ B ∧ level x ≤ level y}, fun y hy ↦ hWU (h y ?_ hy.2),
    (hBo.preimage continuous_coord).inter (isOpen_tail _), ⟨hxB, le_rfl⟩, ⟨x, hxB, le_rfl⟩,
    isPreconnected hBo hBc _⟩
  exact hFV fun a ha ↦ hball a ha (hy.1 a ha)

instance : PreconnectedSpace Space := by
  refine ⟨?_⟩
  have h := isPreconnected isOpen_univ convex_univ 0
  simpa using h

/-- The retraction of the power of the line to the cube. -/
def clamp (x : ℝ → ℝ) (a : ℝ) : ℝ := projIcc (0 : ℝ) 1 zero_le_one (x a)

theorem continuous_clamp : Continuous clamp := continuous_pi fun a ↦
  continuous_subtypeVal.comp (continuous_projIcc.comp (continuous_apply a))

theorem clamp_coord (x : Space) : clamp x.coord = x.coord := funext fun a ↦ by
  rw [clamp, projIcc_of_mem _ (x.mem_Icc a)]

/-- The continuous functions are dense among all functions on the line. -/
instance : SeparableSpace (ℝ → ℝ) := by
  have hj : DenseRange fun f : C(ℝ, ℝ) ↦ (f : ℝ → ℝ) := by
    refine dense_iff_inter_open.mpr fun U hU ⟨f, hf⟩ ↦ ?_
    obtain ⟨s, V, hV, hVU⟩ := isOpen_pi_iff.mp hU f hf
    have : Finite (s : Set ℝ) := s.finite_toSet.to_subtype
    let v : C((s : Set ℝ), ℝ) := ⟨fun x ↦ f x.val, continuous_of_discreteTopology⟩
    obtain ⟨F, hF⟩ := v.exists_restrict_eq s.finite_toSet.isClosed
    refine ⟨F, hVU fun x hx ↦ ?_, F, rfl⟩
    have he : F x = f x := congrArg (fun c : C((s : Set ℝ), ℝ) ↦ c ⟨x, hx⟩) hF
    exact he ▸ (hV x hx).2
  exact hj.separableSpace (continuous_pi fun x ↦ continuous_eval_const x)

/-- Pairwise disjoint families of nonempty open sets are countable. -/
theorem ccc (S : Set (Set Space)) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  have hV (s : S) : ∃ (x : Space) (V : Set (ℝ → ℝ)), IsOpen V ∧ x.coord ∈ V ∧
      ∀ y : Space, y.coord ∈ V → level x ≤ level y → y ∈ s.val := by
    obtain ⟨x, hx⟩ := (hS s s.property).2
    exact ⟨x, isOpen_iff.mp (hS s s.property).1 x hx⟩
  choose x V hVo hxV h using hV
  have hdV : Pairwise fun s t ↦ Disjoint (clamp ⁻¹' V s) (clamp ⁻¹' V t) := by
    intro s t hst
    refine disjoint_left.mpr fun z hs ht ↦ ?_
    obtain ⟨y, hy, hl⟩ := exists_mem_level ((hVo s).inter (hVo t))
      (fun a ↦ (projIcc (0 : ℝ) 1 zero_le_one (z a)).property) ⟨hs, ht⟩
      (max (level (x s)) (level (x t)))
    exact disjoint_left.mp (hd s.property t.property (Subtype.val_injective.ne hst))
      (h s y hy.1 (hl ▸ le_max_left _ _)) (h t y hy.2 (hl ▸ le_max_right _ _))
  exact countable_coe_iff.mp (hdV.countable_of_isOpen_disjoint
    (fun s ↦ (hVo s).preimage continuous_clamp)
    fun s ↦ ⟨(x s).coord, by rw [mem_preimage, clamp_coord]; exact hxV s⟩)

/-- A sequentially compact, connected, locally connected Hausdorff space with the countable chain
condition need not be a Baire space. -/
theorem exists_locallyConnected_countablyCompact_ccc_t2_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), SeqCompactSpace X ∧ CountablyCompactSpace X ∧
      PreconnectedSpace X ∧ LocallyConnectedSpace X ∧ T2Space X ∧ KCSquare X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable) ∧ ¬ BaireSpace X :=
  ⟨Space, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, kcSquare_of_t2Space, ccc, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.SigmaLevels
