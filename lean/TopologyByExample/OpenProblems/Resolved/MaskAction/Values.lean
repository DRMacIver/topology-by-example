/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.MaskAction.Extension
import Mathlib.Tactic

/-!
# Real-valued functions at uncertified states

A continuous function on the certified states has a canonical value at
any valid state. One gets this value on every certified state agreeing
on sufficiently many coordinates, where countably many always suffice.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MaskAction

open TopologicalSpace

@[expose] public section

variable {G : Type} [Group G] [TopologicalSpace G]


/-- Near a given board, fixing a finite tree of masks suffices for an open condition. -/
theorem control {f : Board G → ℝ} (hf : Continuous f) (x : Board G)
    {U : Set ℝ} (hu : U ∈ 𝓝 (f x)) :
    ∃ C : Set (Node G), C.Finite ∧ Tree C ∧ ∀ y : Board G, EqOn y.val x.val C → f y ∈ U := by
  have h := hf.continuousAt.preimage_mem_nhds hu
  rw [show 𝓝 x = comap (fun x : Board G => x.val) (𝓝 x.val) from nhds_induced _ _] at h
  obtain ⟨W, hw, hs⟩ := mem_comap.mp h
  rw [nhds_pi] at hw
  obtain ⟨F, V, hv, hsub⟩ := mem_pi'.mp hw
  refine ⟨_, finite_ancestors F.finite_toSet, tree_ancestors _, fun y hy => hs (hsub ?_)⟩
  intro i hi
  change y.val i ∈ V i
  rw [hy (sub_ancestors _ hi)]
  exact mem_of_mem_nhds (hv _)

variable [IsTopologicalGroup G] [ZeroDimensionalSpace G]

private theorem join_boards {C D : Set (Node G)}
    (hc : C.Finite) (ht : Tree C) (hd : D.Finite) (hu : Tree D)
    (x y : Board G) (he : EqOn x.val y.val (C ∩ D)) :
    ∃ z : Board G, EqOn z.val x.val C ∧ EqOn z.val y.val D := by
  classical
  let p : State G := fun i => if i ∈ C then x.val i else y.val i
  have h₁ : EqOn p x.val C := fun i hi => ite_eq_left hi
  have h₂ : EqOn p y.val D := by
    intro i hi
    by_cases h : i ∈ C
    · exact (h₁ h).trans (he ⟨h, hi⟩)
    · exact ite_eq_right h
  have tree : Tree (C ∪ D) := fun i j h => h.imp (ht i j) (hu i j)
  have hp : ValidOn (C ∪ D) p := by
    constructor
    · rintro i (hi | hi)
      · rw [h₁ hi]
        exact x.property.1.1 _ (mem_univ _)
      · rw [h₂ hi]
        exact y.property.1.1 _ (mem_univ _)
    · rintro i j (hi | hi)
      · rw [h₁ hi, h₁ (ht i j hi)]
        exact x.property.1.2 _ _ (mem_univ _)
      · rw [h₂ hi, h₂ (hu i j hi)]
        exact y.property.1.2 _ _ (mem_univ _)
  obtain ⟨z, hz⟩ := lift_state (hc.union hd).countable tree hp
  exact ⟨z, (hz.mono subset_union_left).trans h₁, (hz.mono subset_union_right).trans h₂⟩

private theorem threshold {f : Board G → ℝ} (hf : Continuous f) (p : State G) (r : ℝ) :
    ∃ C : Set (Node G), C.Countable ∧
      ∀ x y : Board G, EqOn x.val p C → EqOn y.val p C → f x < r → f y ≤ r := by
  classical
  by_contra! bad
  let Small := {C : Set (Node G) // C.Countable}
  have step (S : Small) : ∃ (x : Board G) (D : Set (Node G)),
      EqOn x.val p S.val ∧ D.Finite ∧ Tree D ∧ ∀ z : Board G, EqOn z.val x.val D → f z < r := by
    obtain ⟨x, -, hx, -, h, -⟩ := bad S.val S.property
    obtain ⟨D, hd, ht, he⟩ := control hf x (Iio_mem_nhds h)
    exact ⟨x, D, hx, hd, ht, he⟩
  choose x D hx hd ht he using step
  let step' (S : Small) : Small :=
    ⟨S.val ∪ D S, S.property.union (hd S).countable⟩
  let S : ℕ → Small := Nat.rec ⟨∅, countable_empty⟩ fun _ => step'
  have hmono : Monotone (fun n => (S n).val) :=
    monotone_nat_of_le_succ fun _ => subset_union_left
  let C := ⋃ n, (S n).val
  have hc : C.Countable := countable_iUnion fun n => (S n).property
  obtain ⟨-, y, -, hy, -, h⟩ := bad C hc
  obtain ⟨B, hb, hu, hv⟩ := control hf y (Ioi_mem_nhds h)
  have hlarge : ∀ᶠ n : ℕ in atTop, ∀ i ∈ B ∩ C, i ∈ (S n).val := by
    rw [(hb.inter_of_left _).eventually_all]
    intro i hi
    obtain ⟨m, hm⟩ := mem_iUnion.mp hi.2
    filter_upwards [eventually_ge_atTop m] with n hn
    exact hmono hn hm
  obtain ⟨n, hn⟩ := hlarge.exists
  have heq : EqOn (x (S n)).val y.val (D (S n) ∩ B) := by
    intro i hi
    have hiC : i ∈ C := mem_iUnion.mpr ⟨n + 1, Or.inr hi.1⟩
    exact (hx _ (hn i ⟨hi.2, hiC⟩)).trans (hy hiC).symm
  obtain ⟨z, hz, hz'⟩ := join_boards (hd _) (ht _) hb hu _ _ heq
  exact (he _ z hz).not_ge (show r < f z from hv z hz').le

/-- The value on all certified states realizing a countable restriction. -/
def Readout (f : Board G → ℝ) (p : State G) (r : ℝ) : Prop :=
  ∃ C : Set (Node G), C.Countable ∧ ∀ x : Board G, EqOn x.val p C → f x = r

theorem readout_exists {f : Board G → ℝ} (hf : Continuous f) (p : State G)
    (hp : Valid p) : ∃ r, Readout f p r := by
  choose D hd ht using fun r : ℚ => threshold hf p (r : ℝ)
  let C := ⋃ r, D r
  have hc : C.Countable := countable_iUnion hd
  obtain ⟨x, hx⟩ := agree hp hc
  have hle (y z : Board G) (hy : EqOn y.val p C) (hz : EqOn z.val p C) : f z ≤ f y := by
    by_contra! h
    obtain ⟨r, hy', hz'⟩ := exists_rat_btwn h
    exact hz'.not_ge (ht r y z (hy.mono (subset_iUnion D r)) (hz.mono (subset_iUnion D r)) hy')
  exact ⟨f x, C, hc, fun y hy => le_antisymm (hle x y hx hy) (hle y x hy hx)⟩

open Classical in
/-- Extend a continuous real function to all valid states. -/
noncomputable def readValue {f : Board G → ℝ} (hf : Continuous f) (p : State G) : ℝ :=
  if h : Valid p then (readout_exists hf p h).choose else 0

theorem readValue_spec {f : Board G → ℝ} (hf : Continuous f) {p : State G} (hp : Valid p) :
    Readout f p (readValue hf p) := by
  rw [readValue, dite_eq_left hp]
  exact (readout_exists hf p hp).choose_spec

/-- A simultaneous bound along the action passes to all valid states. -/
theorem shift_bound {f : Board G → ℝ} (hf : Continuous f) (g : G) (ε : ℝ)
    (h : ∀ x : Board G, dist (f (act g x)) (f x) < ε)
    {p : State G} (hp : Valid p) : dist (readValue hf (shift g p)) (readValue hf p) < ε := by
  obtain ⟨C, hc, hx⟩ := readValue_spec hf hp
  obtain ⟨D, hd, hy⟩ := readValue_spec hf (shift_valid g hp)
  obtain ⟨x, he⟩ := agree hp (hc.union hd)
  have hshift : EqOn (act g x).val (shift g p) D :=
    fun _ hi => funext fun _ => congrFun (he (Or.inr hi)) _
  rw [← hx x (he.mono subset_union_left), ← hy (act g x) hshift]
  exact h x

/-- Continuity for a convergent sequence whose bits vary jointly continuously
in the group element and the sequence parameter. -/
theorem readValue_continuous {f : Board G → ℝ} (hf : Continuous f)
    {p : Z → State G} (hp : ∀ z, Valid (p z))
    (h : ∀ i, Continuous (fun a : G × Z => p a.2 i a.1)) :
    Continuous (fun z => readValue hf (p z)) := by
  choose D hd he using fun z => readValue_spec hf (hp z)
  let C := ancestors (⋃ z, D z)
  have : Countable Z := inferInstanceAs (Countable (Option ℕ))
  have hc : C.Countable := countable_ancestors (countable_iUnion hd)
  have hv (z) : ValidOn C (p z) :=
    ⟨fun i _ => (hp z).1 i (mem_univ _), fun i j _ => (hp z).2 i j (mem_univ _)⟩
  obtain ⟨x, hx, hx'⟩ := lift_family hc (tree_ancestors _) hv (fun i _ => h i)
  exact (hf.comp hx).congr fun z => he z _ ((hx' z).mono
    ((subset_iUnion D z).trans (sub_ancestors _)))

end

end TopologyByExample.OpenProblems.Resolved.MaskAction
