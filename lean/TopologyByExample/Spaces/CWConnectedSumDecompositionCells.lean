/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumCylinder

/-!
# Finite CW structures on connected sums

Use all cells on the two given skeleta, one segment between the two
marked vertices and one top-dimensional cell for the rest of the
cylinder interior. The only compatibility condition on the two
characteristic disks is a common direction mapping to vertices on
both ends.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.CWConnectedSum

open CWComplexes

variable {d : ℕ} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {A : Set X} {B : Set Y}
  (a : CellAttach X A (d + 1)) (b : CellAttach Y B (d + 1))
  {ι κ : Type} (f : Decomposition A ι) (g : Decomposition B κ) (p : Boundary (d + 1))

private abbrev dimensions (d : ℕ) : ι ⊕ κ ⊕ Bool → ℕ
  | .inl i => f.dim i
  | .inr (.inl j) => g.dim j
  | .inr (.inr false) => 1
  | .inr (.inr true) => d + 1

open Classical in
private def label (z : Space a b) : ι ⊕ κ ⊕ Bool :=
  if h : z.val.1 ∈ A then .inl (f.label ⟨_, h⟩)
  else if h : z.val.2 ∈ B then .inr (.inl (g.label ⟨_, h⟩))
  else .inr (.inr (if ∃ t, cylinder a b (p, t) = z then false else true))

private theorem label_left (x : A) :
    label a b f g p (leftEnd a b x) = .inl (f.label x) := by
  rw [label, dite_eq_left (show (leftEnd a b x).val.1 ∈ A from x.property)]
  rfl

private theorem label_right (y : B) :
    label a b f g p (rightEnd a b y) = .inr (.inl (g.label y)) := by
  rw [label, dite_eq_right (show (rightEnd a b y).val.1 ∉ A from a.center_mem_compl),
    dite_eq_left (show (rightEnd a b y).val.2 ∈ B from y.property)]
  rfl

open Classical in
private theorem label_middle (u : Boundary (d + 1)) {t : I} (h₀ : t ≠ 0) (h₁ : t ≠ 1) :
    label a b f g p (cylinder a b (u, t)) = .inr (.inr (if u = p then false else true)) := by
  have hx : (cylinder a b (u, t)).val.1 ∉ A := (ray_mem_iff a u t).not.mpr h₁
  have hy : (cylinder a b (u, t)).val.2 ∉ B := by
    apply (ray_mem_iff b u (unitInterval.symm t)).not.mpr
    exact fun h ↦ h₀ (unitInterval.symm_inj.mp (h.trans unitInterval.symm_zero.symm))
  rw [label, dite_eq_right hx, dite_eq_right hy]
  by_cases hu : u = p
  · subst u
    have he : ∃ r, cylinder a b (p, r) = cylinder a b (p, t) := ⟨t, rfl⟩
    rw [ite_eq_left he, ite_eq_left rfl]
  · have hn : ¬∃ r, cylinder a b (p, r) = cylinder a b (u, t) := by
      rintro ⟨r, hr⟩
      exact hu (congrArg Prod.fst (cylinder_inj a b h₀ h₁ hr.symm))
    rw [ite_eq_right hn, ite_eq_right hu]

private def param : (i : ι ⊕ κ ⊕ Bool) → (Fin (dimensions f g d i) → ℝ) → Space a b
  | .inl i => (leftEnd a b) ∘ f.param i
  | .inr (.inl j) => (rightEnd a b) ∘ g.param j
  | .inr (.inr false) => fun v ↦ cylinder a b (p, time v)
  | .inr (.inr true) => (cylinder a b) ∘ cylinderMap p

private theorem param_cont (i : ι ⊕ κ ⊕ Bool) :
    ContinuousOn (param a b f g p i) (closedBall 0 1) := by
  rcases i with i | j | (_ | _)
  · exact (leftEnd a b).continuous.comp_continuousOn (f.cont i)
  · exact (rightEnd a b).continuous.comp_continuousOn (g.cont j)
  · exact ((cylinder a b).continuous.comp (continuous_const.prodMk continuous_time)).continuousOn
  · exact (cylinder a b).continuous.comp_continuousOn (cylinderMap_cont p)

private theorem param_inj (i : ι ⊕ κ ⊕ Bool) : InjOn (param a b f g p i) (ball 0 1) := by
  rcases i with i | j | (_ | _)
  · exact fun _ h _ k he ↦ (f.inj i) h k (Subtype.ext
      (congrArg (fun z : Space a b ↦ z.val.1) he))
  · exact fun _ h _ k he ↦ (g.inj j) h k (Subtype.ext
      (congrArg (fun z : Space a b ↦ z.val.2) he))
  · intro v hv w hw he
    obtain ⟨h₀, h₁⟩ := time_interior hv
    exact time_inj hv hw (congrArg Prod.snd
      (cylinder_inj a b (z := (p, time v)) (w := (p, time w)) h₀ h₁ he))
  · intro v hv w hw he
    obtain ⟨_, h₀, h₁⟩ := cylinderMap_open p hv
    exact cylinderMap_inj p hv hw (cylinder_inj a b h₀ h₁ he)

private theorem param_onto (x : Space a b) :
    ∃ i v, v ∈ ball 0 1 ∧ param a b f g p i v = x := by
  rcases cases_cylinder a b x with ⟨y, rfl⟩ | ⟨z, rfl⟩ | ⟨u, t, h₀, h₁, rfl⟩
  · obtain ⟨i, v, hv, rfl⟩ := f.onto y
    exact ⟨.inl i, v, hv, rfl⟩
  · obtain ⟨j, v, hv, rfl⟩ := g.onto z
    exact ⟨.inr (.inl j), v, hv, rfl⟩
  · by_cases hu : u = p
    · subst u
      obtain ⟨v, hv, rfl⟩ := time_onto h₀ h₁
      exact ⟨.inr (.inr false), v, hv, rfl⟩
    obtain ⟨v, hv, he⟩ := cylinderMap_onto p hu h₀ h₁
    exact ⟨.inr (.inr true), v, hv, congrArg (cylinder a b) he⟩

private theorem label_param (i : ι ⊕ κ ⊕ Bool) (v : Fin (dimensions f g d i) → ℝ)
    (hv : v ∈ ball 0 1) : label a b f g p (param a b f g p i v) = i := by
  rcases i with i | j | (_ | _)
  · rw [param, Function.comp_apply, label_left, f.interior i v hv]
  · rw [param, Function.comp_apply, label_right, g.interior j v hv]
  · obtain ⟨h₀, h₁⟩ := time_interior hv
    rw [param, label_middle a b f g p p h₀ h₁, ite_eq_left rfl]
  · obtain ⟨h, h₀, h₁⟩ := cylinderMap_open p hv
    exact (label_middle a b f g p (cylinderMap p v).1 h₀ h₁).trans
      (congrArg (fun x ↦ Sum.inr (Sum.inr x)) (ite_eq_right h))

section

variable (hd : 0 < d) (hf : ∀ u, f.dim (f.label (endpoint a u)) < d + 1)
  (hg : ∀ u, g.dim (g.label (endpoint b u)) < d + 1)
  (hp : f.dim (f.label (endpoint a p)) = 0) (hq : g.dim (g.label (endpoint b p)) = 0)

include hd hf hg in
private theorem lower_end (u : Boundary (d + 1)) {t : I} (h : u = p ∨ t = 0 ∨ t = 1) :
    dimensions f g d (label a b f g p (cylinder a b (u, t))) < d + 1 := by
  by_cases h₀ : t = 0
  · subst t
    rw [cylinder_zero, label_right]
    exact hg u
  by_cases h₁ : t = 1
  · subst t
    rw [cylinder_one, label_left]
    exact hf u
  obtain rfl := h.resolve_right (not_or.mpr ⟨h₀, h₁⟩)
  rw [label_middle a b f g _ _ h₀ h₁, ite_eq_left rfl]
  exact Nat.succ_lt_succ hd

include hd hf hg hp hq in
private theorem lower (i : ι ⊕ κ ⊕ Bool) (v : Fin (dimensions f g d i) → ℝ)
    (hv : v ∈ sphere 0 1) :
    dimensions f g d (label a b f g p (param a b f g p i v)) < dimensions f g d i := by
  rcases i with i | j | (_ | _)
  · rw [param, Function.comp_apply, label_left]
    exact f.lower _ _ hv
  · rw [param, Function.comp_apply, label_right]
    exact g.lower _ _ hv
  · change dimensions f g d (label a b f g p (cylinder a b (p, time v))) < 1
    rcases time_boundary hv with h | h
    · rw [h, cylinder_zero, label_right]
      exact hq.trans_lt Nat.zero_lt_one
    · rw [h, cylinder_one, label_left]
      exact hp.trans_lt Nat.zero_lt_one
  · exact lower_end a b f g p hd hf hg _ (cylinderMap_boundary p hv)

end

variable (hd : 0 < d) (hf : ∀ i, f.dim i < d + 1) (hg : ∀ j, g.dim j < d + 1)
  (hp : f.dim (f.label (endpoint a p)) = 0) (hq : g.dim (g.label (endpoint b p)) = 0)

include hd hf hg hp hq in
/-- The connected sum of two finite cell complexes has a finite CW
structure whenever the chosen boundary direction lands at vertices of
both given lower skeleta. -/
public theorem cw_of_decompositions [T2Space X] [T2Space Y] [Finite ι] [Finite κ] :
    CWComplexSpace (Space a b) :=
  Decomposition.cw
    ⟨dimensions f g d, label a b f g p, param a b f g p, param_cont a b f g p,
      param_inj a b f g p, param_onto a b f g p, label_param a b f g p,
      lower a b f g p hd (fun _ ↦ hf _) (fun _ ↦ hg _) hp hq⟩

end TopologyByExample.CWConnectedSum
