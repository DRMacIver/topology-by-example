/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Selection.Transition
public import TopologyByExample.Theorems.Banach.Selection.Series
import Mathlib.Analysis.Convex.PartitionOfUnity
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Avoiding one closed set while selecting continuously

Closed-set control near an anchor in a convex Gδ allows the
construction of a selection avoiding a prescribed closed set
disjoint from the target. A varying continuous tolerance lets
one keep previously achieved avoidance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {Y A : Set E} {S : Set X} {G F : X → Set E} {y g : X → E}

/-- Successive transfers of weight build a series avoiding a given
closed obstacle at every finite stage. -/
theorem HasClosedSelectionControl.exists_series (hctl : HasClosedSelectionControl G y S)
    (hy : Continuous y) (ht : ∀ x, y x ∈ Y) (hsub : ∀ x, x ∉ S → G x ⊆ Y)
    (hY : Convex ℝ Y) (hG : IsGδ Y) (ha : IsClosed A) (hd : Disjoint Y A)
    (hg : Continuous g) (hm : ∀ x, g x ∈ G x) : Nonempty (SelectionSeries G y Y A) := by
  obtain ⟨U, ho, hu⟩ := hG.eq_iInter_nat
  have hs (n : ℕ) : Y ⊆ U n := hu ▸ iInter_subset U n
  choose step hhist hle hp hc hstop using fun n (s : SelectionState G y S Y A) ↦
    s.exists_next hctl hy ht hsub hY ha hd ho hs n (ε := (1 / 2 : ℝ) ^ n) (by positivity)
  let t : ℕ → SelectionState G y S Y A :=
    Nat.rec (SelectionState.initial hy ht hd hg hm) step
  have he (i n : ℕ) (hi : i ≤ n) : (t n).v i = (t i).v i := by
    induction n, hi using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact (hhist n (t n) i hn).trans ih
  refine ⟨{
    v := fun i ↦ (t i).v i
    a := fun i x ↦ (t i).r x - (t (i + 1)).r x
    r := fun i ↦ (t i).r
    p := fun i ↦ (t i).p
    continuous := fun i ↦ (t i).continuous_p
    mem := fun i ↦ (t i).mem i
    weight := fun i x ↦ ⟨sub_nonneg.mpr (hle i (t i) x),
      sub_le_self _ ((t (i + 1)).mass x).1⟩
    mass_zero := fun _ ↦ rfl
    mass_step := fun i x ↦ (sub_sub_cancel _ _).symm
    start := fun _ ↦ rfl
    step := fun i ↦ hp i (t i)
    control := fun i ↦ hc i (t i)
    avoids := fun i ↦ (t i).avoids
    stops := ?_ }⟩
  intro x i hi
  have hi' : ¬∀ j, (t i).v i x ∈ U j := fun h ↦ hi (hu.ge (mem_iInter.mpr h))
  obtain ⟨j, hj⟩ := not_forall.mp hi'
  filter_upwards [eventually_ge_atTop i, eventually_ge_atTop j] with n hin hjn
  exact sub_eq_zero.mpr (hstop n (t n) x i hin j hjn (by rwa [he i n hin])).symm

/-- A continuous map into the closure of a convex set admits
arbitrarily fine continuous approximations into the set itself.
No covering hypothesis is needed on the domain. -/
theorem exists_approximation_into_convex (hY : Convex ℝ Y) (hg : Continuous g)
    (hm : ∀ x, g x ∈ closure Y) {d : X → ℝ} (hd : Continuous d) (hp : ∀ x, 0 < d x) :
    ∃ y : X → E, Continuous y ∧ (∀ x, y x ∈ Y) ∧ ∀ x, dist (g x) (y x) < d x := by
  let D := {z : E × ℝ | z.1 ∈ closure Y ∧ 0 < z.2}
  let T (z : D) := Y ∩ ball z.val.1 z.val.2
  have ht (z : D) : Convex ℝ (T z) := hY.inter (convex_ball _ _)
  have hloc (z : D) : ∃ w : E, ∀ᶠ u in 𝓝 z, w ∈ T u := by
    obtain ⟨w, hw, hl⟩ := Metric.mem_closure_iff.mp z.property.1 _ z.property.2
    refine ⟨w, ?_⟩
    have ho : IsOpen {u : D | dist u.val.1 w < u.val.2} := isOpen_lt
      (continuous_subtypeVal.fst.dist continuous_const) continuous_subtypeVal.snd
    filter_upwards [ho.mem_nhds hl] with u hu
    exact ⟨hw, mem_ball.mpr ((dist_comm _ _).trans_lt hu)⟩
  obtain ⟨f, hf⟩ := exists_continuous_forall_mem_convex_of_local_const ht hloc
  let p (x : X) : D := ⟨(g x, d x), hm x, hp x⟩
  have hc : Continuous p := (hg.prodMk hd).subtype_mk _
  refine ⟨f ∘ p, f.continuous.comp hc, fun x ↦ (hf (p x)).1, fun x ↦ ?_⟩
  exact (dist_comm _ _).trans_lt (mem_ball.mp (hf (p x)).2)

variable [CollectionwiseNormalSpace X] [CompleteSpace E]

/-- Avoid a closed obstacle disjoint from the convex Gδ while
remaining within a prescribed continuous tolerance of a given selection.
Every value is either contained in the target or contains all of it. -/
theorem exists_near_selection_avoiding (hF : LowerHemicontinuous F)
    (hcv : ∀ x, Convex ℝ (F x)) (hcl : ∀ x, IsClosed (F x))
    (hu : ∀ x, ¬ IsCompact (F x) → UpperHemicontinuousAt F x)
    (hY : Convex ℝ Y) (hG : IsGδ Y) (hsub : ∀ x, F x ⊆ closure Y)
    (hbig : ∀ x, ¬ F x ⊆ Y → Y ⊆ F x) (ha : IsClosed A) (had : Disjoint Y A)
    (hg : Continuous g) (hm : ∀ x, g x ∈ F x)
    {d : X → ℝ} (hd : Continuous d) (hp : ∀ x, 0 < d x) :
    ∃ z : X → E, Continuous z ∧ (∀ x, z x ∈ F x) ∧
      (∀ x, dist (z x) (g x) ≤ d x) ∧ ∀ x, z x ∉ A := by
  obtain ⟨y, hy, ht, hyg⟩ := exists_approximation_into_convex hY hg
    (fun x ↦ hsub x (hm x)) (hd.div_const 2) (fun x ↦ half_pos (hp x))
  let G (x : X) := F x ∩ closedBall (g x) (d x)
  let S := {x | ¬ F x ⊆ Y}
  have hc : HasClosedSelectionControl G y S :=
    hasClosedSelectionControl_of_upper_at_noncompact hF hcv (fun x ↦ ⟨g x, hm x⟩)
      hcl hu hg hm hd hp hy (fun x ↦ (hyg x).le) (fun x hx ↦ hbig x hx (ht x))
  have hsmall (x : X) (hx : x ∉ S) : G x ⊆ Y := inter_subset_left.trans (not_not.mp hx)
  have hgm (x : X) : g x ∈ G x := ⟨hm x, mem_closedBall_self (hp x).le⟩
  obtain ⟨s⟩ := hc.exists_series hy ht hsmall hY hG ha had hg hgm
  have hz := s.limit_mem (fun x ↦ (hcv x).inter (convex_closedBall _ _))
    (fun x ↦ (hcl x).inter isClosed_closedBall)
  refine ⟨s.limit, s.continuous_limit, fun x ↦ (hz x).1, fun x ↦ (hz x).2,
    s.limit_avoids hY hG ht had ?_⟩
  intro x
  refine ⟨d x + ‖g x‖, fun v hv ↦ ?_⟩
  exact (norm_le_norm_sub_add v (g x)).trans (add_le_add_left
    (by rw [← dist_eq_norm]; exact mem_closedBall.mp hv.2) _)

end TopologyByExample.Banach
