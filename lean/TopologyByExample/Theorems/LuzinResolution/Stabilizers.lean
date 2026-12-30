/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Model
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Point stabilizers in a resolved prism

The commutator of two positive slides fixes the nonnegative half
and acts nontrivially on the other half. Negating both slides gives
the analogous motion on the complementary side.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

private theorem fix_commutator {X : Type*} [TopologicalSpace X]
    (f g : X ≃ₜ X) (p q : X) (hp : f (g p) = g (f p))
    (hq : f (g q) ≠ g (f q)) :
    ∃ e : X ≃ₜ X, e p = p ∧ e ≠ Homeomorph.refl X := by
  let a := f.trans g
  let b := g.trans f
  refine ⟨a.trans b.symm, ?_, ?_⟩
  · exact b.symm_apply_eq.mpr hp.symm
  intro he
  have hh : b.symm (a q) = q := congrArg (fun e : X ≃ₜ X ↦ e q) he
  exact hq (b.symm_apply_eq.mp hh).symm

private theorem commute_positive {a b c : ℝ} (ha : 0 ≤ a) (ha' : a ≤ 1)
    (hb : 0 ≤ b) (hc : 0 ≤ c) :
    shift b (shift c a) = shift c (shift b a) := by
  have hs (d) (hd : 0 ≤ d) : 0 ≤ shift d a :=
    add_nonneg ha (mul_nonneg hd (sub_nonneg.mpr ((abs_of_nonneg ha).trans_le ha')))
  have he (x y : ℝ) : shift x (shift y a) = shift y a + x * (1 - |shift y a|) := rfl
  rw [he b c, he c b, abs_of_nonneg (hs _ hc), abs_of_nonneg (hs _ hb)]
  simp only [shift, abs_of_nonneg ha]
  ring

private theorem commute_negative {a b c : ℝ} (ha : a ≤ 0) (ha' : -1 ≤ a)
    (hb : b ≤ 0) (hc : c ≤ 0) :
    shift b (shift c a) = shift c (shift b a) := by
  have hs (d) (hd : d ≤ 0) : shift d a ≤ 0 :=
    add_nonpos ha (mul_nonpos_of_nonpos_of_nonneg hd
      (sub_nonneg.mpr (abs_le.mpr ⟨ha', ha.trans zero_le_one⟩)))
  have he (x y : ℝ) : shift x (shift y a) = shift y a + x * (1 - |shift y a|) := rfl
  rw [he b c, he c b, abs_of_nonpos (hs _ hc), abs_of_nonpos (hs _ hb)]
  simp only [shift, abs_of_nonpos ha]
  ring

namespace Model

variable {E : Set ℝ} {Y : Type*} [TopologicalSpace Y] (A : Model E Y)

private theorem commute {b c : ℝ} (hb : |b| ≤ 1) (hc : |c| ≤ 1) (p : Y)
    (h : let a := t (A.map p)
         let r := v (A.map p)
         shift (weight b r) (shift (weight c r) a) =
           shift (weight c r) (shift (weight b r) a)) :
    A.act hb (A.act hc p) = A.act hc (A.act hb p) := by
  apply A.embed.injective
  rw [A.action, A.action, A.action, A.action]
  by_cases hp : 0 < v (A.map p)
  · apply eq_of_base
    · rwa [v_motion, v_motion]
    change base (slide hb (slide hc _)) = base (slide hc (slide hb _))
    rw [base_slide, base_slide, t_slide, t_slide, v_slide, v_slide]
    have hu (r : ℝ) (hr : |r| ≤ 1) : u (slide hr (A.map p)) = u (A.map p) :=
      congrArg (fun d ↦ d.2.1) (base_slide hr _)
    rw [hu, hu]
    exact Prod.ext h rfl
  change slide hb (slide hc _) = slide hc (slide hb _)
  rw [slide_fixed hc _ (by linarith), slide_fixed hb _ (by linarith),
    slide_fixed hc _ (by linarith)]

include A

/-- Every point has a nontrivial stabilizer. Two slides in a common
direction commute on that half of the prism, but fail to commute
at an interior point of the opposite half. -/
theorem stabilizers (p : Y) : ∃ e : Y ≃ₜ Y, e p = p ∧ e ≠ Homeomorph.refl Y := by
  rcases le_total 0 (t (A.map p)) with hp|hp
  · have hb : |(1 : ℝ)| ≤ 1 := by simp
    have hc : |(1 / 2 : ℝ)| ≤ 1 := by norm_num
    obtain ⟨q, ht, hv⟩ := A.top (-1 / 4) (by norm_num)
    refine fix_commutator (A.act hb) (A.act hc) p q (A.commute hb hc p ?_) ?_
    · apply commute_positive hp (abs_le.mp (abs_t _)).2 <;> unfold weight <;> positivity
    intro he
    have h := congrArg (fun y ↦ t (A.map y)) he
    change t (A.map (A.act hb (A.act hc q))) = t (A.map (A.act hc (A.act hb q))) at h
    rw [A.position hb _ ((A.height hc q).trans hv), A.position hc q hv,
      A.position hc _ ((A.height hb q).trans hv), A.position hb q hv, ht] at h
    norm_num [shift] at h
  have hb : |(-1 : ℝ)| ≤ 1 := by simp
  have hc : |(-1 / 2 : ℝ)| ≤ 1 := by norm_num
  obtain ⟨q, ht, hv⟩ := A.top (1 / 4) (by norm_num)
  refine fix_commutator (A.act hb) (A.act hc) p q (A.commute hb hc p ?_) ?_
  · apply commute_negative hp (abs_le.mp (abs_t _)).1 <;>
      exact mul_nonpos_of_nonpos_of_nonneg (by norm_num) (le_max_left _ _)
  intro he
  have h := congrArg (fun y ↦ t (A.map y)) he
  change t (A.map (A.act hb (A.act hc q))) = t (A.map (A.act hc (A.act hb q))) at h
  rw [A.position hb _ ((A.height hc q).trans hv), A.position hc q hv,
    A.position hc _ ((A.height hb q).trans hv), A.position hb q hv, ht] at h
  norm_num [shift] at h

end Model

end TopologyByExample.LuzinResolution
