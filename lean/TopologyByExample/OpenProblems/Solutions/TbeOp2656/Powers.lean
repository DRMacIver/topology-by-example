/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Obstruction

/-!
# Maps from arbitrary powers of the kernel

A nonconstant one-coordinate slice has a fixed translation formula. Comparing values
at a noncommuting pair of kernel elements forces the same formula after changing
another coordinate. It extends to every tuple by finite changes and continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open Function

variable {G : Type} [Group G] [TopologicalSpace G] {ε : G →* Label × Label}
    {I : Type}

theorem Strong.shape (h : Strong ε) {f : ε.ker → G} (hf : Continuous f) (s : ε.ker) :
    (∀ x : ε.ker, f (s * x) = f s) ∨ (∀ x : ε.ker, f (s * x) = f s * x.val) := by
  obtain ⟨a, ha | ha⟩ := h.rigid f hf
  · exact Or.inl fun x ↦ (ha _).trans (ha s).symm
  · exact Or.inr fun x ↦ by rw [ha, ha, Subgroup.coe_mul, mul_assoc]

/-- A translated row forces every row to be the same translation.
Only separate continuity is used. -/
theorem Strong.rows (h : Strong ε) {F : ε.ker → ε.ker → G}
    (h₁ : ∀ y, Continuous (fun x ↦ F x y)) (h₂ : ∀ x, Continuous (F x))
    {s : ε.ker} {A : G} (hs : ∀ x, F x s = A * x.val) (y x : ε.ker) :
    F x y = A * x.val := by
  obtain ⟨a, b, hne⟩ := h.noncomm
  have hn : a.val * b.val ≠ b.val * a.val := fun he ↦ hne (Subtype.ext he)
  have ha : a.val ≠ 1 := fun he ↦ hn (by rw [he, one_mul, mul_one])
  have hb : b.val ≠ 1 := fun he ↦ hn (by rw [he, one_mul, mul_one])
  have hab : a.val ≠ b.val := fun he ↦ hn (by rw [he])
  have hone : F 1 s = A := by rw [hs, Subgroup.coe_one, mul_one]
  have row (t : ε.ker) :
      (∀ z, F z t = F 1 t) ∨ (∀ z, F z t = F 1 t * z.val) := by
    simpa only [one_mul] using h.shape (h₁ t) 1
  have hcol (u : ε.ker) : F 1 u = A := by
    rcases h.shape (h₂ 1) s with hc | hc
    · simpa only [mul_inv_cancel_left, hone] using hc (s⁻¹ * u)
    exfalso
    have e : F 1 (s * b) = A * b.val := by rw [hc, hone]
    rcases row (s * b) with hr | hr <;> rcases h.shape (h₂ a) s with hd | hd
    · exact hab (mul_left_cancel (by rw [← hs, ← hd b, hr, e] : A * a.val = A * b.val))
    · have he := hd b
      rw [hr, e, hs, mul_assoc] at he
      exact ha (mul_right_cancel ((mul_left_cancel he).symm.trans (one_mul _).symm))
    · have he := hr a
      rw [hd, hs, e, mul_assoc] at he
      exact hb (mul_right_cancel ((mul_left_cancel he).symm.trans (one_mul _).symm))
    · have he := hd b
      rw [hr, e, hs, mul_assoc, mul_assoc] at he
      exact hn (mul_left_cancel he.symm)
  have hcol' (u : ε.ker) : F a u = A * a.val := by
    rcases h.shape (h₂ a) s with hc | hc
    · simpa only [mul_inv_cancel_left, hs] using hc (s⁻¹ * u)
    exfalso
    have he := hc b
    rw [hs, mul_assoc] at he
    rcases row (s * b) with hr | hr
    · rw [hr, hcol] at he
      have he' : a.val * b.val = 1 :=
        mul_left_cancel (he.symm.trans (mul_one _).symm)
      exact hn (by rw [he', eq_inv_of_mul_eq_one_left he', mul_inv_cancel])
    · rw [hr, hcol] at he
      exact hb (mul_left_cancel ((mul_left_cancel he).symm.trans (mul_one _).symm))
  rcases row y with hr | hr
  · have he := hr a
    rw [hcol', hcol] at he
    exact (ha (mul_left_cancel (he.trans (mul_one _).symm))).elim
  · rw [hr, hcol]

section Updates


omit [Group G] in
/-- Agreement after a single coordinate change propagates to all finite changes,
which approximate arbitrary tuples in the product topology. -/
theorem eq_of_updates [DecidableEq I] {N : Type} [TopologicalSpace N] [T2Space G]
    {P : (I → N) → Prop} {s : I → N} (hs : P s)
    (step : ∀ z, P z → ∀ i x, P (update z i x))
    {f g : (I → N) → G} (hf : Continuous f) (hg : Continuous g)
    (he : ∀ z, P z → f z = g z) : f = g := by
  funext z
  let t : Finset I → I → N := fun u i ↦ if i ∈ u then z i else s i
  have hp (u : Finset I) : P (t u) := by
    induction u using Finset.induction_on with
    | empty => simpa [t] using hs
    | insert i u _ ih =>
      have hu : t (insert i u) = update (t u) i (z i) := by
        funext j
        by_cases hji : j = i
        · simp [t, hji]
        · simp [t, hji]
      rw [hu]
      exact step _ ih _ _
  have ht : Tendsto t atTop (𝓝 z) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply EventuallyEq.tendsto
    filter_upwards [eventually_ge_atTop ({i} : Finset I)] with u hu
    exact ite_eq_left (Finset.singleton_subset_iff.mp hu)
  exact tendsto_nhds_unique_of_eventuallyEq (hf.continuousAt.tendsto.comp ht)
    (hg.continuousAt.tendsto.comp ht) (Eventually.of_forall (fun u ↦ he _ (hp u)))

theorem Strong.powers [T2Space G] (h : Strong ε) {f : (I → ε.ker) → G} (hf : Continuous f) :
    (∃ a, ∀ z, f z = a) ∨ (∃ (i : I) (a : G), ∀ z, f z = a * (z i).val) := by
  classical
  by_cases hex : ∃ (s : I → ε.ker) (i : I) (a : G),
      ∀ x : ε.ker, f (update s i x) = a * x.val
  · obtain ⟨s, i, a, hs⟩ := hex
    let P := fun z ↦ ∀ x : ε.ker, f (update z i x) = a * x.val
    have step (z : I → ε.ker) (hz : P z) (j : I) (y : ε.ker) : P (update z j y) := by
      intro x
      let F := fun (u v : ε.ker) ↦ f (update (update z j v) i u)
      have h₁ (v : ε.ker) : Continuous fun u ↦ F u v :=
        hf.comp (continuous_const.update i continuous_id)
      have h₂ (u : ε.ker) : Continuous (F u) :=
        hf.comp (((continuous_const (y := z)).update j continuous_id).update i continuous_const)
      exact h.rows h₁ h₂ (s := z j) (A := a)
        (fun u ↦ by simpa only [F, update_eq_self] using hz u) y x
    have hc : Continuous fun z : I → ε.ker ↦ a * (z i).val :=
      (h.left a).comp (continuous_subtypeVal.comp (continuous_apply i))
    have he := eq_of_updates (P := P) (s := s) hs step hf hc (fun z hz ↦ by
      simpa only [update_eq_self] using hz (z i))
    exact Or.inr ⟨i, a, congrFun he⟩
  have hconst (z : I → ε.ker) (i : I) (x : ε.ker) : f (update z i x) = f z := by
    obtain ⟨a, ha | ha⟩ := h.rigid (fun u ↦ f (update z i u))
      (hf.comp (continuous_const.update i continuous_id))
    · exact (ha x).trans (by simpa only [update_eq_self] using (ha (z i)).symm)
    · exact (hex ⟨z, i, a, ha⟩).elim
  have he := eq_of_updates (P := fun z ↦ f z = f 1) (s := 1) rfl
    (fun z hz i x ↦ (hconst z i x).trans hz) hf (continuous_const (y := f 1)) (fun _ hz ↦ hz)
  exact Or.inl ⟨f 1, congrFun he⟩

end Updates

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
