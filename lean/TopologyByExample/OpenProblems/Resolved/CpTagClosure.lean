/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpTagFamilies
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.UrysohnsLemma

/-!
# Placing the bumps in a discrete closure

For every bump, add the corresponding distinguishing function on a
disjoint region and add a constant. Scale both additions by 1/(n+1).
The bump is recovered as n tends to infinity. A spare point records n,
and two pairs of evaluations recover the index of the bump.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpTag

variable {X : Type} [TopologicalSpace X] {I : Type}

private noncomputable def level (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem level_pos (n : ℕ) : 0 < level n := by
  unfold level
  positivity

private theorem window (n : ℕ) :
    ∃ W : Set ℝ, IsOpen W ∧ level n ∈ W ∧ ∀ m, level m ∈ W → m = n := by
  have ha : StrictAnti level := by
    intro i j hij
    apply one_div_lt_one_div_of_lt (by positivity)
    exact add_lt_add_left (Nat.cast_lt.mpr hij) _
  cases n with
  | zero =>
    refine ⟨Ioi (level 1), isOpen_Ioi, ha Nat.zero_lt_one, fun m hm ↦ ?_⟩
    have := ha.lt_iff_gt.mp (show level 1 < level m from hm)
    omega
  | succ n =>
    refine ⟨Ioo (level (n + 2)) (level n), isOpen_Ioo,
      ⟨ha (Nat.lt_succ_self _), ha (Nat.lt_succ_self _)⟩, fun m hm ↦ ?_⟩
    have := ha.lt_iff_gt.mp hm.1
    have := ha.lt_iff_gt.mp hm.2
    omega

private theorem coded {V : Set X} (p : X) (hp : p ∉ V) (h : Double V I)
    (f : I → CpSpace X) (hf : ∀ i, (f i).val p = 0)
    (hv : ∀ i, ∀ x ∈ V, (f i).val x = 0) :
    ∃ D : Set (CpSpace X), IsDiscrete D ∧ ∀ i, f i ∈ closure D := by
  obtain ⟨t, ht, hpair⟩ := h
  let g (a : I × ℕ) : CpSpace X :=
    ⟨fun x ↦ (f a.1).val x + level a.2 * (t a.1 x + 1),
      (f _).property.add (continuous_const.mul ((t _).continuous.add continuous_const))⟩
  have hlev (i : I) (n : ℕ) : (g (i, n)).val p = level n := by
    simp [g, hf, ht _ _ hp]
  have he (i : I) (n : ℕ) (x y : X) (hx : x ∈ V) (hy : y ∈ V) :
      (g (i, n)).val x = (g (i, n)).val y ↔ t i x = t i y := by
    change (f i).val x + level n * (t i x + 1) = (f i).val y + level n * (t i y + 1) ↔ _
    rw [hv _ x hx, hv _ y hy, zero_add, zero_add]
    exact ⟨fun h ↦ add_right_cancel (mul_left_cancel₀ (level_pos n).ne' h),
      fun h ↦ by rw [h]⟩
  have ev (x : X) : Continuous (fun u : CpSpace X ↦ u.val x) :=
    (continuous_apply x).comp continuous_subtypeVal
  refine ⟨range g, isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_, fun i ↦ ?_⟩
  · rintro _ ⟨⟨i, n⟩, rfl⟩
    obtain ⟨x, hx, y, hy, z, hz, w, hw, hxy, hzw, hother⟩ := hpair i
    obtain ⟨W, hW, hn, huniq⟩ := window n
    refine ⟨{u | u.val p ∈ W} ∩ {u | u.val x ≠ u.val y} ∩ {u | u.val z ≠ u.val w},
      ((hW.preimage (ev p)).inter (isOpen_ne_fun (ev x) (ev y))).inter
        (isOpen_ne_fun (ev z) (ev w)), subset_antisymm ?_ (singleton_subset_iff.mpr
        ⟨⟨⟨by change (g (i, n)).val p ∈ W; rwa [hlev], mt (he i n x y hx hy).mp hxy⟩,
          mt (he i n z w hz hw).mp hzw⟩, (i, n), rfl⟩)⟩
    rintro _ ⟨⟨⟨hm, ha⟩, hb⟩, ⟨j, m⟩, rfl⟩
    have hm' : m = n := huniq m ((hlev j m) ▸ (show (g (j, m)).val p ∈ W from hm))
    have hj : j = i := by
      by_contra hji
      rcases hother j hji with heq | heq
      · exact ha ((he j m x y hx hy).mpr heq)
      · exact hb ((he j m z w hz hw).mpr heq)
    subst j m
    rfl
  · refine mem_closure_of_tendsto (f := fun n : ℕ ↦ g (i, n)) (b := atTop)
      ?_ (Eventually.of_forall fun n ↦ mem_range_self (i, n))
    apply tendsto_subtype_rng.mpr
    apply tendsto_pi_nhds.mpr
    intro x
    have hl : Tendsto level atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    simpa only [zero_mul, add_zero] using
      ((hl.mul_const (t i x + 1)).const_add ((f i).val x))

private theorem zero_closure {D : Set (CpSpace X)}
    (h : ∀ s : Set X, s.Countable → ∃ g ∈ closure D, (∀ x ∈ s, g.val x = 0) ∧ ∃ x, g.val x ≠ 0) :
    (⟨fun _ ↦ 0, continuous_const⟩ : CpSpace X) ∈ closure D := by
  rw [← closure_closure (s := D)]
  refine mem_closure_iff.mpr fun O hO ho ↦ ?_
  obtain ⟨B, hB, rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨s, A, ha, hsub⟩ := isOpen_pi_iff.mp hB (fun _ ↦ 0) ho
  obtain ⟨g, hg, he, -⟩ := h s s.countable_toSet
  refine ⟨g, hsub fun x hx ↦ ?_, hg⟩
  rw [he x hx]
  exact (ha x hx).2

/-- A nonseparable ccc compactum yields a discrete closure in which
zero cannot be distinguished using countably many coordinates. -/
public theorem bad_ccc [CompactSpace X] [T2Space X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    (hs : ¬ SeparableSpace X) :
    ∃ D : Set (CpSpace X), IsDiscrete D ∧
      (⟨fun _ ↦ 0, continuous_const⟩ : CpSpace X) ∈ closure D ∧
      ∀ s : Set X, s.Countable → ∃ g ∈ closure D, (∀ x ∈ s, g.val x = 0) ∧ ∃ x, g.val x ≠ 0 := by
  obtain ⟨p, G, P, hp, ho, hn, hr, hb, hl⟩ := regions hccc hs
  obtain ⟨U, V, Q, hu, hun, hug, hvg, hd, hq, ht⟩ := families ho hn hr hb hl
  have bump (i : Q) : ∃ f : CpSpace X, (∀ x ∉ i.val, f.val x = 0) ∧ ∃ x, f.val x ≠ 0 := by
    obtain ⟨hi, ⟨x, hx⟩, -⟩ := hq.1 _ i.property
    obtain ⟨g, hg, hg', -⟩ := exists_continuous_zero_one_of_isClosed hi.isClosed_compl
      isClosed_singleton (disjoint_singleton_right.mpr (not_not.mpr hx))
    exact ⟨⟨g, g.continuous⟩, fun _ h ↦ hg h, x,
      (show g x = 1 from hg' rfl).trans_ne one_ne_zero⟩
  choose f hf hne using bump
  have hU (i : Q) := (hq.1 _ i.property).2.2
  obtain ⟨D, hD, hcl⟩ := coded p (fun h ↦ hp (hvg h)) ht f
    (fun i ↦ hf _ _ fun h ↦ hp (hug (hU i h)))
    (fun i x hx ↦ hf _ _ fun h ↦ disjoint_left.mp hd (hU i h) hx)
  suffices h : ∀ s : Set X, s.Countable →
      ∃ g ∈ closure D, (∀ x ∈ s, g.val x = 0) ∧ ∃ x, g.val x ≠ 0 from
    ⟨D, hD, zero_closure h, h⟩
  intro s hc
  obtain ⟨x, hx, hxn⟩ := not_subset.mp (hr U hu hun hug s hc)
  obtain ⟨W, hw, hwu⟩ := hq.2 (U ∩ (closure s)ᶜ) (hu.inter isClosed_closure.isOpen_compl)
    ⟨x, hx, hxn⟩ inter_subset_left
  exact ⟨f ⟨W, hw⟩, hcl _, fun y hy ↦ hf _ _ fun h ↦ (hwu h).2 (subset_closure hy), hne _⟩

end TopologyByExample.OpenProblems.Resolved.CpTag
