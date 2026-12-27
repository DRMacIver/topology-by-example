/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Uniform path families from compact parameters

A jointly continuous family of paths with compact parameter set has a common
subdivision controlling the oscillation of all its members. If it covers the space
and starts at a common point, we can arrange any prescribed pair of endpoints
without losing this uniformity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.UniformPaths

open scoped unitInterval

variable {P Y : Type*}

/-- One subdivision length suffices for all paths at each scale. -/
def UniformFamily [MetricSpace Y] (A : Set C(I, Y)) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ n : ℕ, 0 < n ∧ ∀ p ∈ A,
    ∃ t : Fin (n + 1) → I,
      t ⟨0, Nat.zero_lt_succ n⟩ = 0 ∧ t ⟨n, Nat.lt_succ_self n⟩ = 1 ∧ StrictMono t ∧
      ∀ i : Fin n, ∀ s₁ s₂ : I,
        t i.castSucc ≤ s₁ → s₁ ≤ t i.succ → t i.castSucc ≤ s₂ → s₂ ≤ t i.succ →
        dist (p s₁) (p s₂) < ε

/-- Every pair of endpoints admits a uniform family of paths covering the space. -/
def UniformCover (Y : Type*) [MetricSpace Y] : Prop :=
  ∀ x y : Y, ∃ A : Set C(I, Y), UniformFamily A ∧
    (∀ p ∈ A, p 0 = x ∧ p 1 = y) ∧ ∀ z : Y, ∃ p ∈ A, z ∈ range p

section Glue

variable {Y : Type*}

/-- Concatenate two families at the same speed. -/
def glue (f g : P × I → Y) (x : P × I) : Y :=
  if x.2.val ≤ 1/2 then f (x.1, projIcc 0 1 zero_le_one (2 * x.2.val))
  else g (x.1, projIcc 0 1 zero_le_one (2 * x.2.val - 1))

variable {f g : P × I → Y}

@[simp] lemma glue_zero (p : P) : glue f g (p, 0) = f (p, 0) := by
  simp [glue]

@[simp] lemma glue_one (p : P) : glue f g (p, 1) = g (p, 1) := by
  norm_num [glue]

lemma continuous_glue [TopologicalSpace P] [TopologicalSpace Y]
    (hf : Continuous f) (hg : Continuous g)
    (e : ∀ p, f (p, 1) = g (p, 0)) : Continuous (glue f g) := by
  refine Continuous.if_le (hf.comp ?_) (hg.comp ?_) continuous_snd.subtypeVal continuous_const ?_
  · fun_prop
  · fun_prop
  intro p hp
  simp only [hp]
  norm_num [e]

lemma glue_left (f g : P × I → Y) (p : P) (t : I) : ∃ u : I, glue f g (p, u) = f (p, t) := by
  have h := t.property
  refine ⟨⟨t.val / 2, by constructor <;> linarith [h.1, h.2]⟩, ?_⟩
  simp only [glue, show t.val / 2 ≤ 1/2 by linarith [h.2], ite_true,
    show 2 * (t.val / 2) = t.val by ring,
    projIcc_val]

lemma glue_right (f g : P × I → Y) (e : ∀ p, f (p, 1) = g (p, 0)) (p : P) (t : I) :
    ∃ u : I, glue f g (p, u) = g (p, t) := by
  obtain ⟨hl, hu⟩ := t.property
  by_cases ht : t.val = 0
  · have ht' : t = 0 := Subtype.ext ht
    rw [ht', ← e]
    exact glue_left _ _ _ _
  refine ⟨⟨(t.val + 1)/2, by constructor <;> linarith⟩, ?_⟩
  simp only [glue, show ¬(t.val + 1)/2 ≤ 1/2 by linarith [hl.lt_of_ne (Ne.symm ht)], ite_false,
    show 2 * ((t.val + 1)/2) - 1 = t.val by ring, projIcc_val]

end Glue

variable [MetricSpace Y]

private lemma subdivision {δ : ℝ} (hδ : 0 < δ) :
    ∃ n : ℕ, 0 < n ∧ ∃ t : Fin (n + 1) → I,
      t ⟨0, Nat.zero_lt_succ n⟩ = 0 ∧ t ⟨n, Nat.lt_succ_self n⟩ = 1 ∧ StrictMono t ∧
      ∀ i : Fin n, ∀ s₁ s₂ : I,
        t i.castSucc ≤ s₁ → s₁ ≤ t i.succ → t i.castSucc ≤ s₂ → s₂ ≤ t i.succ →
        dist s₁ s₂ < δ := by
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
  let n := m + 1
  have hn : 0 < (n : ℝ) := by positivity
  have hmesh : 1 / (n : ℝ) < δ := by simpa [n] using hm
  let t : Fin (n + 1) → I := fun i =>
    ⟨i.val / (n : ℝ), div_nonneg (Nat.cast_nonneg _) hn.le,
      (div_le_one hn).2 (Nat.cast_le.mpr (Nat.le_of_lt_succ i.isLt))⟩
  refine ⟨n, Nat.succ_pos _, t, Subtype.ext ?_, Subtype.ext ?_, ?_, ?_⟩
  · simp [t]
  · simp [t, hn.ne']
  · intro i j h
    exact (div_lt_div_iff_of_pos_right hn).2 (Nat.cast_lt.mpr (Fin.mk_lt_mk.mp h))
  intro i a b h1 h2 h3 h4
  change (i.val : ℝ) / n ≤ a.val at h1
  change (i.val : ℝ) / n ≤ b.val at h3
  change a.val ≤ ((i.val + 1 : ℕ) : ℝ) / n at h2
  change b.val ≤ ((i.val + 1 : ℕ) : ℝ) / n at h4
  rw [Nat.cast_add, Nat.cast_one, add_div] at h2 h4
  change dist a.val b.val < δ
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith

/-- The time sections of a compact family are uniformly equicontinuous. -/
theorem uniformFamily [TopologicalSpace P] [CompactSpace P] {f : P × I → Y} (hf : Continuous f) :
    UniformFamily (range fun p : P =>
      (⟨fun t => f (p, t), hf.comp (continuous_const.prodMk continuous_id)⟩ : C(I, Y))) := by
  let F : C(I, C(P, Y)) := ContinuousMap.curry
    (⟨fun x : I × P => f x.swap, hf.comp continuous_swap⟩ : C(I × P, Y))
  intro ε hε
  obtain ⟨δ, hδ, h⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous F.continuous) ε hε
  obtain ⟨n, hn, t, h0, h1, hm, ht⟩ := subdivision hδ
  refine ⟨n, hn, ?_⟩
  rintro _ ⟨p, rfl⟩
  refine ⟨t, h0, h1, hm, fun i a b ha hb hc hd => ?_⟩
  exact (ContinuousMap.dist_apply_le_dist p).trans_lt (h (ht i a b ha hb hc hd))

/-- Replace the free endpoints of a compact covering family by any prescribed pair. -/
theorem uniformCover_of_compact [TopologicalSpace P] [CompactSpace P] {f : P × I → Y}
    (hf : Continuous f) (honto : Surjective f) (o : Y) (h0 : ∀ p, f (p, 0) = o) :
    UniformCover Y := by
  intro x y
  obtain ⟨⟨p, a⟩, rfl⟩ := honto x
  obtain ⟨⟨q, b⟩, rfl⟩ := honto y
  let u : P × I → Y := fun z => f (p, a * σ z.2)
  let v : P × I → Y := fun z => f (q, b * z.2)
  let r : P × I → Y := fun z => f (z.1, σ z.2)
  have hu : Continuous u := by unfold u; fun_prop
  have hv : Continuous v := by unfold v; fun_prop
  have hr : Continuous r := by unfold r; fun_prop
  have e₁ : ∀ i, f (i, 1) = r (i, 0) := by simp [r]
  have e₂ : ∀ i, glue f r (i, 1) = v (i, 0) := by simp [v, r, h0]
  have e₃ : ∀ i, u (i, 1) = glue (glue f r) v (i, 0) := by simp [u, h0]
  have h := continuous_glue hu (continuous_glue (continuous_glue hf hr e₁) hv e₂) e₃
  refine ⟨_, uniformFamily h, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    simp [u, v]
  intro z
  obtain ⟨⟨i, t⟩, rfl⟩ := honto z
  obtain ⟨s, hs⟩ := glue_left f r i t
  obtain ⟨s', hs'⟩ := glue_left (glue f r) v i s
  obtain ⟨s'', hs''⟩ := glue_right u (glue (glue f r) v) e₃ i s'
  exact ⟨_, ⟨i, rfl⟩, s'', hs''.trans (hs'.trans hs)⟩

theorem UniformCover.pathConnectedSpace [Nonempty Y] (h : UniformCover Y) :
    PathConnectedSpace Y := by
  refine ⟨inferInstance, fun x y => ?_⟩
  obtain ⟨_, _, he, hc⟩ := h x y
  obtain ⟨p, hp, _⟩ := hc x
  exact ⟨⟨p, (he p hp).1, (he p hp).2⟩⟩

end TopologyByExample.UniformPaths
