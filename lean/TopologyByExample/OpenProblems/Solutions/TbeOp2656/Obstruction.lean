/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Orbit

/-!
# The obstruction from noncommuting homeomorphisms

For a uniquely homogeneous space, a quotient by left cosets has no effective
stabilizer. Right translations therefore descend too. When both translations are
continuous, all self-homeomorphisms must commute. This also treats a homeomorphism
to a semitopological group as a special case.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open RecentProgress3Part1

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Left translation in a left-topological group. -/
def leftShift (h : IsLeftTopologicalGroup G) (a : G) : G ≃ₜ G :=
  ⟨Equiv.mulLeft a, h a, h a⁻¹⟩

theorem unique_of_left (h : IsLeftTopologicalGroup G)
    (hu : ∀ f : G ≃ₜ G, f 1 = 1 → ∀ x, f x = x) : IsUniquelyHomogeneous G := by
  have hl (f : G ≃ₜ G) (x : G) : f x = f 1 * x := by
    have hf := hu (f.trans (leftShift h (f 1)⁻¹)) (inv_mul_cancel _) x
    exact inv_mul_eq_iff_eq_mul.mp hf
  intro x y
  refine ⟨leftShift h (y / x), div_mul_cancel _ _, ?_⟩
  intro f hf
  have he : f 1 = y / x := by rw [← hf, hl f x, mul_div_cancel_right]
  exact Homeomorph.ext fun z ↦ (hl f z).trans (congrArg (· * z) he)

variable {ε : G →* Label × Label}

theorem Strong.ne_one (h : Strong ε) : ∃ a : ε.ker, a ≠ 1 := by
  obtain ⟨a, b, hne⟩ := h.noncomm
  exact ⟨a, fun he ↦ hne (by rw [he, one_mul, mul_one])⟩

theorem Strong.unique [T2Space G] (h : Strong ε) : IsUniquelyHomogeneous G := by
  apply unique_of_left h.left
  intro f hf
  obtain ⟨a, ha | ha⟩ :=
    h.rigid (fun x ↦ f x.val) (f.continuous.comp continuous_subtypeVal)
  · obtain ⟨b, hb⟩ := h.ne_one
    exact (hb (Subtype.ext (f.injective ((ha b).trans (ha 1).symm)))).elim
  · have he : a = 1 := (mul_one a).symm.trans ((ha 1).symm.trans hf)
    have hid : (f : G → G) = id := Continuous.ext_on h.dense f.continuous continuous_id
      fun x hx ↦ (ha ⟨x, hx⟩).trans (by rw [he, one_mul]; rfl)
    exact congrFun hid

variable {X P : Type} [TopologicalSpace X] [TopologicalSpace P] {q : P → X}

/-- Descend a continuous pair of inverse maps along a quotient. -/
theorem descend (hq : IsQuotientMap q) (u v : P → P)
    (hu : Continuous u) (hv : Continuous v)
    (hvu : ∀ x, v (u x) = x) (huv : ∀ x, u (v x) = x)
    (hqu : ∀ x y, q x = q y → q (u x) = q (u y))
    (hqv : ∀ x y, q x = q y → q (v x) = q (v y)) :
    ∃ f : X ≃ₜ X, ∀ x, f (q x) = q (u x) := by
  let s := Function.surjInv hq.surjective
  let U := q ∘ u ∘ s
  let V := q ∘ v ∘ s
  have hU (x : P) : U (q x) = q (u x) := hqu _ _ (Function.surjInv_eq _ _)
  have hV (x : P) : V (q x) = q (v x) := hqv _ _ (Function.surjInv_eq _ _)
  have h₁ : Function.LeftInverse V U := by
    intro x
    obtain ⟨x, rfl⟩ := hq.surjective x
    rw [hU, hV, hvu]
  have h₂ : Function.RightInverse V U := by
    intro x
    obtain ⟨x, rfl⟩ := hq.surjective x
    rw [hV, hU, huv]
  have hcu : Continuous U := hq.continuous_iff.mpr
    ((show U ∘ q = q ∘ u from funext hU).symm ▸ hq.continuous.comp hu)
  have hcv : Continuous V := hq.continuous_iff.mpr
    ((show V ∘ q = q ∘ v from funext hV).symm ▸ hq.continuous.comp hv)
  exact ⟨⟨⟨U, V, h₁, h₂⟩, hcu, hcv⟩, hU⟩

variable [Group P]

theorem quotient_commutes (hu : IsUniquelyHomogeneous X) (hp : IsSemitopologicalGroup P)
    (hq : IsQuotientMap q) (hl : ∀ a x y, q x = q y → q (a * x) = q (a * y))
    (f g : X ≃ₜ X) (z : X) : f (g z) = g (f z) := by
  choose L hL using fun a ↦ descend hq (fun x ↦ a * x) (fun x ↦ a⁻¹ * x)
    (hp.1 a) (hp.1 _) (inv_mul_cancel_left _) (mul_inv_cancel_left _) (hl a) (hl _)
  have htriv (a : P) (ha : q a = q 1) : L a = Homeomorph.refl X :=
    (hu (q 1) (q 1)).unique (by rw [hL, mul_one, ha]) rfl
  have hr (a x y : P) (he : q x = q y) : q (x * a) = q (y * a) := by
    have hxy : q (x⁻¹ * y) = q 1 := by
      rw [← hL, ← he, hL, inv_mul_cancel]
    have ht := htriv _ hxy
    calc
      q (x * a) = L x (L (x⁻¹ * y) (q a)) := by rw [ht, Homeomorph.refl_apply, id, hL]
      _ = q (y * a) := by rw [hL, hL, ← mul_assoc, mul_inv_cancel_left]
  choose R hR using fun a ↦ descend hq (fun x ↦ x * a) (fun x ↦ x * a⁻¹)
    (hp.2 a) (hp.2 _) (fun x ↦ mul_inv_cancel_right x a)
    (fun x ↦ inv_mul_cancel_right x a) (hr a) (hr _)
  obtain ⟨a, ha⟩ := hq.surjective (f (q 1))
  obtain ⟨b, hb⟩ := hq.surjective (g (q 1))
  have hf : f = L a := (hu (q 1) (f (q 1))).unique rfl (by rw [hL, mul_one, ha])
  have hg : g = R b := (hu (q 1) (g (q 1))).unique rfl (by rw [hR, one_mul, hb])
  obtain ⟨x, rfl⟩ := hq.surjective z
  rw [hf, hg, hR, hL, hL, hR, mul_assoc]

theorem Strong.no_quotient [T2Space G] (h : Strong ε) (hp : IsSemitopologicalGroup P)
    {q : P → G} (hq : IsQuotientMap q)
    (hl : ∀ a x y, q x = q y → q (a * x) = q (a * y)) : False := by
  obtain ⟨a, b, hne⟩ := h.noncomm
  have he := quotient_commutes h.unique hp hq hl (leftShift h.left a) (leftShift h.left b) 1
  change a.val * (b.val * 1) = b.val * (a.val * 1) at he
  rw [mul_one, mul_one] at he
  exact hne (Subtype.ext he)

/-- Problem 17.18 of Arhangel'skii and van Mill, TBE-OP-2656. -/
theorem uniquelyHomogeneous : TychonoffUniquelyHomogeneousNotHomeoSemitopologicalGroup := by
  obtain ⟨G, _, _, ε, hT, h⟩ := exists_strong
  refine ⟨G, inferInstance, inferInstance, hT, h.unique, ?_⟩
  rintro ⟨P, _, _, hp, ⟨e⟩⟩
  exact h.no_quotient hp e.symm.isQuotientMap
    (fun a x y he ↦ by rw [e.symm.injective he])

/-- The semitopological form of Problem 13.13, TBE-OP-2204, fails. -/
theorem notCoset : ¬ HomogeneousTychonoffCosetOfSemitopologicalGroup := by
  obtain ⟨G, _, _, ε, hT, h⟩ := exists_strong
  intro all
  obtain ⟨P, _, _, -, hp, H, q, -, hq, he⟩ :=
    all G inferInstance hT (fun x y ↦ (h.unique x y).exists)
  apply h.no_quotient hp hq
  intro a x y hxy
  rw [he, mul_inv_rev, mul_assoc, inv_mul_cancel_left]
  exact (he x y).mp hxy

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
