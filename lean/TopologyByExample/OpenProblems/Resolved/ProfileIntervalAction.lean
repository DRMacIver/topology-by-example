/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Opit2Ch38To55
import Mathlib.Tactic

/-!
# Compact actions with chains of discrete orbits

For each positive integer m insert a bi-infinite discrete orbit joining
each consecutive pair of points in the subdivision of the interval into
m equal parts. A single coordinate in the acting group controls all m
orbits. A continuous function invariant under this one coordinate has
the same value at both endpoints.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CompactActions

open Opit2Ch38To55 TopologicalSpace

noncomputable section

private abbrev Label := Σ n : ℕ, Fin (n + 1) × ℤ

private inductive Test
  | fixed : unitInterval → Test
  | node : Label → Test

open Test

private def pos (n j : ℕ) (h : j ≤ n + 1) : unitInterval :=
  ⟨(j : ℝ) / (n + 1), by
    refine ⟨by positivity, (div_le_one (by positivity)).mpr ?_⟩
    exact_mod_cast h⟩

private def tag (l : Label) : unitInterval :=
  if l.2.2 < 0 then pos l.1 l.2.1.val (by omega)
  else pos l.1 (l.2.1.val + 1) (by omega)

private def loc : Test → unitInterval
  | .fixed r => r
  | .node l => tag l

private def bit (t : Label) : Test → Bool
  | .fixed _ => false
  | .node l => decide (t = l)

private def code (y : Test) : unitInterval × (Label → Bool) :=
  (loc y, fun t ↦ bit t y)

private instance : TopologicalSpace Test := induced code inferInstance

private lemma bit_iff (t : Label) (y : Test) : bit t y = true ↔ y = node t := by
  cases y <;> simp [bit, eq_comm]

private lemma inducing : IsEmbedding code := by
  refine ⟨⟨rfl⟩, fun x y h ↦ ?_⟩
  have he (t : Label) : bit t x = bit t y := congrArg (fun z ↦ z.2 t) h
  cases x with
  | node t => exact ((bit_iff _ _).mp ((he t).symm.trans ((bit_iff _ _).mpr rfl))).symm
  | fixed r =>
    cases y with
    | fixed s => exact congrArg fixed (congrArg Prod.fst h)
    | node t => simp [bit] at he

private lemma cLoc : Continuous loc := continuous_fst.comp inducing.continuous

private lemma cBit (t : Label) : Continuous (bit t) :=
  (continuous_apply t).comp (continuous_snd.comp inducing.continuous)

private instance : T2Space Test := inducing.t2Space

private instance : SecondCountableTopology Test := inducing.secondCountableTopology

private instance : CompactSpace Test := by
  refine ⟨inducing.isInducing.isCompact_iff.mpr ?_⟩
  rw [image_univ]
  apply IsClosed.isCompact
  have he : range code =
      ⋂ t : Label, {z : unitInterval × (Label → Bool) | z.2 t = false} ∪ {code (node t)} := by
    ext z
    rw [mem_iInter]
    constructor
    · rintro ⟨y, rfl⟩ t
      by_cases h : y = node t
      · right
        exact congrArg code h
      left
      exact Bool.eq_false_iff.mpr (mt (bit_iff _ _).mp h)
    intro h
    by_cases hz : ∀ t, z.2 t = false
    · exact ⟨fixed z.1, Prod.ext rfl (funext fun t ↦ (hz t).symm)⟩
    push Not at hz
    obtain ⟨t, ht⟩ := hz
    exact ⟨node t, ((h t).resolve_left ht).symm⟩
  rw [he]
  exact isClosed_iInter fun t ↦ (isClosed_eq ((continuous_apply t).comp continuous_snd)
    continuous_const).union isClosed_singleton

variable {I : Type} (σ : ℕ → I)

private def act (g : I → Multiplicative ℤ) : Test → Test
  | .fixed r => fixed r
  | .node l => node ⟨l.1, l.2.1, l.2.2 + (g (σ l.1)).toAdd⟩

private lemma fixCoord (g : I → Multiplicative ℤ) (y : Test) (n : ℕ) :
    ∀ᶠ p : (I → Multiplicative ℤ) × Test in 𝓝 (g, y), p.1 (σ n) = g (σ n) :=
  ((continuous_apply (σ n)).comp continuous_fst).continuousAt.preimage_mem_nhds
    (isOpen_discrete _ |>.mem_nhds (mem_singleton _))

private lemma avoid (g : I → Multiplicative ℤ) (r : unitInterval) (t : Label) :
    ∀ᶠ p : (I → Multiplicative ℤ) × Test in 𝓝 (g, fixed r), p.2 ≠ node t := by
  have h : ∀ᶠ p : (I → Multiplicative ℤ) × Test in 𝓝 (g, fixed r),
      p.2 ∈ ({node t} : Set Test)ᶜ :=
    continuous_snd.continuousAt.preimage_mem_nhds
      (isClosed_singleton.isOpen_compl.mem_nhds (by simp))
  exact h

private lemma tag_dist (n : ℕ) (j : Fin (n + 1)) (k l : ℤ) :
    dist (tag ⟨n, j, k⟩) (tag ⟨n, j, l⟩) ≤ 1 / ((n : ℝ) + 1) := by
  have h : dist (pos n j.val j.isLt.le) (pos n (j.val + 1) j.isLt) =
      1 / ((n : ℝ) + 1) := by
    rw [Subtype.dist_eq, Real.dist_eq]
    simp only [pos, Nat.cast_add, Nat.cast_one]
    rw [← sub_div, show (j.val : ℝ) - (j.val + 1) = -1 by ring, neg_div, abs_neg,
      abs_of_nonneg (by positivity)]
  simp only [tag]
  split <;> split
  · rw [dist_self]; positivity
  · exact h.le
  · exact (dist_comm _ _).trans_le h.le
  · rw [dist_self]; positivity

private lemma at_level (g : I → Multiplicative ℤ) (r : unitInterval) (n : ℕ) :
    ∀ᶠ p : (I → Multiplicative ℤ) × Test in 𝓝 (g, fixed r),
      ∀ (j : Fin (n + 1)) (k : ℤ), p.2 = node ⟨n, j, k⟩ →
        loc (act σ p.1 p.2) = loc p.2 := by
  let d := (g (σ n)).toAdd
  let S := Icc (min 0 (-d)) (max 0 (-d))
  refine eventually_all.mpr fun j ↦ ?_
  have h : ∀ᶠ p : (I → Multiplicative ℤ) × Test in 𝓝 (g, fixed r),
      ∀ k ∈ S, p.2 ≠ node ⟨n, j, k⟩ :=
    (finite_Icc _ _).eventually_all.mpr fun k _ ↦ avoid g r _
  filter_upwards [h, fixCoord σ g (fixed r) n] with p hp he k hk
  have hn : ¬ (min 0 (-d) ≤ k ∧ k ≤ max 0 (-d)) := fun h' ↦ hp k h' hk
  rw [hk]
  change tag ⟨n, j, k + (p.1 (σ n)).toAdd⟩ = tag ⟨n, j, k⟩
  rw [he]
  have hiff : k + d < 0 ↔ k < 0 := by omega
  simp only [tag, show (g (σ n)).toAdd = d from rfl, hiff]

private lemma tendsto_loc (g : I → Multiplicative ℤ) (r : unitInterval) :
    Tendsto (fun p : (I → Multiplicative ℤ) × Test ↦ loc (act σ p.1 p.2))
      (𝓝 (g, fixed r)) (𝓝 r) := by
  rw [Metric.tendsto_nhds]
  intro ε he
  obtain ⟨N, hN⟩ := eventually_atTop.1
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually
      (gt_mem_nhds (half_pos he)))
  have h₁ : ∀ᶠ p : (I → Multiplicative ℤ) × Test in 𝓝 (g, fixed r),
      ∀ n ∈ Iio N, ∀ (j : Fin (n + 1)) (k : ℤ), p.2 = node ⟨n, j, k⟩ →
        loc (act σ p.1 p.2) = loc p.2 :=
    (finite_Iio N).eventually_all.mpr fun n _ ↦ at_level σ g r n
  have h₂ : Tendsto (fun p : (I → Multiplicative ℤ) × Test ↦ loc p.2)
      (𝓝 (g, fixed r)) (𝓝 r) := (cLoc.comp continuous_snd).tendsto _
  filter_upwards [h₁, Metric.tendsto_nhds.mp h₂ _ (half_pos he)] with p hp hd
  have h₃ : dist (loc (act σ p.1 p.2)) (loc p.2) < ε / 2 := by
    by_cases h : loc (act σ p.1 p.2) = loc p.2
    · rw [h, dist_self]
      exact half_pos he
    cases h' : p.2 with
    | fixed t => exact (h (by rw [h']; rfl)).elim
    | node l =>
      have hl : N ≤ l.1 := le_of_not_gt fun ht ↦ h (hp l.1 ht l.2.1 l.2.2 h')
      exact (tag_dist l.1 l.2.1 _ _).trans_lt (hN l.1 hl)
  exact lt_of_le_of_lt (dist_triangle _ (loc p.2) _) (add_halves ε ▸ add_lt_add h₃ hd)

private lemma act_one (y : Test) : act σ 1 y = y := by
  cases y <;> simp [act]

private lemma act_mul (g h : I → Multiplicative ℤ) (y : Test) :
    act σ (g * h) y = act σ g (act σ h y) := by
  cases y <;> simp [act]
  ac_rfl

private lemma action : IsGAction (act σ) := by
  refine ⟨continuous_iff_continuousAt.mpr ?_, act_one σ, act_mul σ⟩
  rintro ⟨g, r | t⟩
  · refine inducing.isInducing.tendsto_nhds_iff.mpr
      (Tendsto.prodMk_nhds (tendsto_loc σ g r) (tendsto_pi_nhds.mpr fun t ↦ ?_))
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [fixCoord σ g (fixed r) t.1,
      avoid g r ⟨t.1, t.2.1, t.2.2 + (g⁻¹ (σ t.1)).toAdd⟩] with p hp ha
    change bit t (act σ p.1 p.2) = false
    rw [Bool.eq_false_iff, ne_eq, bit_iff]
    intro he
    apply ha
    calc
      p.2 = act σ p.1⁻¹ (act σ p.1 p.2) := by rw [← act_mul, inv_mul_cancel, act_one]
      _ = _ := by rw [he]; simp [act, hp]
  · apply tendsto_nhds_of_eventually_eq
    have h : ∀ᶠ p : (I → Multiplicative ℤ) × Test in 𝓝 (g, node t), bit t p.2 = true :=
      ((cBit t).comp continuous_snd).continuousAt.preimage_mem_nhds
        ((isOpen_discrete {true}).mem_nhds ((bit_iff _ _).mpr rfl))
    filter_upwards [h, fixCoord σ g (node t) t.1] with p hp he
    simp only [(bit_iff t _).mp hp, act, he]

private lemma approach (n : ℕ) (j : Fin (n + 1)) (l : Filter ℤ) (r : unitInterval)
    (h : ∀ᶠ k in l, tag ⟨n, j, k⟩ = r) (ha : ∀ k, ∀ᶠ i in l, k ≠ i) :
    Tendsto (fun k ↦ node ⟨n, j, k⟩) l (𝓝 (fixed r)) := by
  refine inducing.isInducing.tendsto_nhds_iff.mpr
    ((tendsto_nhds_of_eventually_eq h).prodMk_nhds (tendsto_pi_nhds.mpr fun t ↦ ?_))
  apply tendsto_nhds_of_eventually_eq
  filter_upwards [ha t.2.2] with k hk
  change decide (t = (⟨n, j, k⟩ : Label)) = false
  exact decide_eq_false (fun e ↦ hk (congrArg (fun u : Label ↦ u.2.2) e))

private lemma ends (n : ℕ) (f : Test → ℝ) (hc : Continuous f)
    (hf : ∀ g : I → Multiplicative ℤ, (∀ i, i ≠ σ n → g i = 1) →
      ∀ y, f (act σ g y) = f y) : f (fixed 0) = f (fixed 1) := by
  classical
  have ha (j : Fin (n + 1)) (k : ℤ) :
      f (node ⟨n, j, k⟩) = f (node ⟨n, j, 0⟩) := by
    let g := update (1 : I → Multiplicative ℤ) (σ n) (Multiplicative.ofAdd k)
    simpa [g, act] using hf g (fun i hi ↦ by simp [g, hi]) (node ⟨n, j, 0⟩)
  have hb (j : Fin (n + 1)) :
      f (fixed (pos n j.val j.isLt.le)) = f (fixed (pos n (j.val + 1) j.isLt)) := by
    have h₁ := approach n j atBot (pos n j.val j.isLt.le)
      (by filter_upwards [eventually_lt_atBot 0] with k hk using by simp [tag, hk])
      (fun k ↦ (eventually_lt_atBot k).mono fun _ h ↦ h.ne')
    have h₂ := approach n j atTop (pos n (j.val + 1) j.isLt)
      (by filter_upwards [eventually_ge_atTop 0] with k hk using by simp [tag, hk.not_gt])
      (fun k ↦ (eventually_gt_atTop k).mono fun _ h ↦ h.ne)
    exact (tendsto_nhds_unique (hc.continuousAt.tendsto.comp h₁)
      (tendsto_nhds_of_eventually_eq (Eventually.of_forall (ha j)))).trans
      (tendsto_nhds_unique (hc.continuousAt.tendsto.comp h₂)
        (tendsto_nhds_of_eventually_eq (Eventually.of_forall (ha j)))).symm
  have step (j : ℕ) (hj : j ≤ n + 1) : f (fixed 0) = f (fixed (pos n j hj)) := by
    induction j with
    | zero => rw [show pos n 0 hj = 0 from Subtype.ext (by simp [pos])]
    | succ j ih => exact (ih (by omega)).trans (hb ⟨j, hj⟩)
  simpa [show pos n (n + 1) le_rfl = 1 from Subtype.ext (by
    simp [pos, div_self (show (n : ℝ) + 1 ≠ 0 by positivity)])] using step (n + 1) le_rfl

/-- A compact metrizable action with distinct endpoints which cannot be
separated by any continuous real function invariant under even one
of the specified coordinates. -/
public theorem intervalAction :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (a : (I → Multiplicative ℤ) → Y → Y),
      CompactSpace Y ∧ T2Space Y ∧ SecondCountableTopology Y ∧ IsGAction a ∧
        ∃ u v : Y, u ≠ v ∧ ∀ (n : ℕ) (f : Y → ℝ), Continuous f →
          (∀ g : I → Multiplicative ℤ, (∀ i, i ≠ σ n → g i = 1) →
            ∀ y, f (a g y) = f y) → f u = f v :=
  ⟨Test, inferInstance, act σ, inferInstance, inferInstance, inferInstance, action σ,
    fixed 0, fixed 1, by simp, ends σ⟩

end

end TopologyByExample.OpenProblems.Resolved.CompactActions
