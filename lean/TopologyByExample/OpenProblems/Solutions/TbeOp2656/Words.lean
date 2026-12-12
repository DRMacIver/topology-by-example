/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Generator

/-!
# Reduced words and a simultaneous parameter choice

A certificate records a word's leading old element, its first new letter and its suffix.
The stored polynomial representatives at that letter permit immediate cancellation
or extension. This avoids a separate normal form theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

/-- All elements generated from a small set are products of signed letters. -/
theorem small_closure {G : Type} [Group G] {S : Set G} (hS : #S < 𝔠) :
    #(Subgroup.closure S) < 𝔠 := by
  let read := fun a : S × Bool ↦ if a.2 then a.1.val else a.1.val⁻¹
  let ev := fun l : List (S × Bool) ↦ (l.map read).prod
  have hsub : (Subgroup.closure S : Set G) ⊆ range ev := by
    intro g hg
    induction hg using Subgroup.closure_induction_left with
    | one => exact ⟨[], rfl⟩
    | mul_left x hx _ _ ih =>
      obtain ⟨l, rfl⟩ := ih
      exact ⟨(⟨x, hx⟩, true) :: l, rfl⟩
    | inv_mul_cancel x hx _ _ ih =>
      obtain ⟨l, rfl⟩ := ih
      exact ⟨(⟨x, hx⟩, false) :: l, rfl⟩
  refine (mk_le_mk_of_subset hsub).trans_lt (mk_range_le.trans_lt
    ((mk_list_le_max _).trans_lt (max_lt aleph0_lt_continuum ?_)))
  simp only [mk_prod, lift_id]
  exact mul_lt_of_lt aleph0_lt_continuum.le hS (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- Conditions on the attracting and exceptional points of a new letter. -/
structure Ready (H : Subgroup Motion) (B : Set Plane) (x z : Plane) : Prop where
  good : Good H
  avoids : ∀ g ∈ H, pt g ∉ B
  base : ∀ i, FreeAt H i (x i) ∧ ∀ g ∈ H, frac g i (x i) ≠ 0
  misses : ∀ g ∈ H, act g x ∉ B
  extra : ∀ i, Fresh H (insert x B) i (z i)

variable {H : Subgroup Motion} {B : Set Plane} {x z : Plane} {d : Label × Label}

theorem Ready.z_ne (R : Ready H B x z) (i : Bool) : z i ≠ 0 := by
  simpa using (R.extra i).2.1 1 H.one_mem

theorem Ready.regular (R : Ready H B x z) (s i : Bool) :
    FreeAt H i (target x z s i) ∧ ∀ g ∈ H, frac g i (target x z s i) ≠ 0 := by
  cases s
  · exact ⟨(R.extra i).1, (R.extra i).2.1⟩
  · exact R.base i

theorem Ready.disjoint (R : Ready H B x z) (s i : Bool) {g : Motion} (hg : g ∈ H) :
    frac g i (target x z s i) ≠ target x z (!s) i := by
  cases s
  · exact (R.extra i).2.2 g hg x (mem_insert _ _)
  · intro he
    apply (R.extra i).2.2 g⁻¹ (H.inv_mem hg) x (mem_insert _ _)
    change frac g i (x i) = z i at he
    rw [← he, frac_inverse g i ((R.base i).1 g hg).1]

theorem Ready.miss (R : Ready H B x z) (s : Bool) {g : Motion} (hg : g ∈ H) :
    act g (target x z s) ∉ B := by
  cases s
  · intro he
    exact (R.extra false).2.2 g hg _ (mem_insert_of_mem _ he) rfl
  · exact R.misses g hg

/-- A word decomposed into an old prefix and either no new letter or a new letter
with a polynomial representative at its suffix. -/
inductive Certified (H : Subgroup Motion) (x z : Plane) (d : Label × Label) :
    (ℂ → Motion) → Prop where
  | old (g : Motion) (hg : g ∈ H) : Certified H x z d (fun _ ↦ g)
  | step (g : Motion) (hg : g ∈ H) (s : Bool) (a : ℂ → Motion) (ha : Certified H x z d a)
      (hr : ∀ i, Ray (fun t ↦ letter x z d s t * a t) i (target x z s i)) :
      Certified H x z d (fun t ↦ g * (letter x z d s t * a t))

theorem Certified.mul {a : ℂ → Motion} (ha : Certified H x z d a) {g : Motion}
    (hg : g ∈ H) : Certified H x z d (fun t ↦ g * a t) := by
  cases ha with
  | old h hh => exact .old _ (H.mul_mem hg hh)
  | step h hh s b hb hr =>
    simpa only [mul_assoc] using Certified.step (g * h) (H.mul_mem hg hh) s b hb hr

theorem Certified.prepend {a : ℂ → Motion} (ha : Certified H x z d a) (R : Ready H B x z)
    (s : Bool) : Certified H x z d (fun t ↦ letter x z d s t * a t) := by
  by_cases he : ∀ i, ∃ y, Ray a i y ∧ y ≠ target x z (!s) i
  · have hr (i : Bool) : Ray (fun t ↦ letter x z d s t * a t) i (target x z s i) := by
      obtain ⟨_, h, hy⟩ := he i
      exact h.letter d s (R.z_ne i) hy
    simpa only [one_mul] using Certified.step 1 H.one_mem s a ha hr
  cases ha with
  | old g hg =>
    exfalso
    apply he
    intro i
    have hd := (R.good g hg i).1
    refine ⟨_, Ray.const g i hd, fun h ↦ ?_⟩
    apply (R.regular (!s) i).2 g⁻¹ (H.inv_mem hg)
    rw [← h, frac_inverse _ _ hd]
  | step g hg r b hb hr =>
    by_cases hc : r = (!s) ∧ g = 1
    · obtain ⟨rfl', rfl⟩ := hc
      subst r
      simpa only [one_mul, ← mul_assoc, letter_cancel] using hb
    exfalso
    apply he
    intro i
    have hfree := (R.regular r i).1 g hg
    refine ⟨_, (hr i).old g hfree.1, ?_⟩
    by_cases hs : r = (!s)
    · rw [← hs]
      exact hfree.2 fun eg ↦ hc ⟨hs, eg⟩
    · have h : r = s := by cases r <;> cases s <;> simp_all
      subst r
      exact R.disjoint s i hg

/-- A subgroup of parameterized words. -/
def families (H : Subgroup Motion) (x z : Plane) (d : Label × Label) :
    Subgroup (ℂ → Motion) :=
  Subgroup.closure (insert (gen x z d) (range fun g : H ↦ fun _ : ℂ ↦ g.val))

theorem families_small (hH : #H < 𝔠) : #(families H x z d) < 𝔠 :=
  small_closure (mk_insert_le.trans_lt (add_lt_of_lt aleph0_lt_continuum.le
    (mk_range_le.trans_lt hH) (one_lt_aleph0.trans aleph0_lt_continuum)))

theorem Ready.certified (R : Ready H B x z) (a : ℂ → Motion) (ha : a ∈ families H x z d) :
    Certified H x z d a := by
  induction ha using Subgroup.closure_induction_left with
  | one => exact .old 1 H.one_mem
  | mul_left f hf _ _ ih =>
    rcases hf with rfl | ⟨g, rfl⟩
    · exact ih.prepend R true
    · exact ih.mul g.property
  | inv_mul_cancel f hf _ _ ih =>
    rcases hf with rfl | ⟨g, rfl⟩
    · exact ih.prepend R false
    · exact ih.mul (H.inv_mem g.property)

theorem families_spec {t : ℂ} {g : Motion} (hg : g ∈ Subgroup.closure
    (insert (gen x z d t) (H : Set Motion))) : ∃ a : families H x z d, a.val t = g := by
  induction hg using Subgroup.closure_induction_left with
  | one => exact ⟨1, rfl⟩
  | mul_left f hf _ _ ih =>
    obtain ⟨a, rfl⟩ := ih
    rcases hf with rfl | hf
    · exact ⟨⟨_, Subgroup.subset_closure (mem_insert (gen x z d) _)⟩ * a, rfl⟩
    · have hm : (fun _ : ℂ ↦ f) ∈ families H x z d :=
        Subgroup.subset_closure (Or.inr ⟨⟨f, hf⟩, rfl⟩)
      exact ⟨⟨_, hm⟩ * a, rfl⟩
  | inv_mul_cancel f hf _ _ ih =>
    obtain ⟨a, rfl⟩ := ih
    rcases hf with rfl | hf
    · have hm : gen x z d ∈ families H x z d := Subgroup.subset_closure (mem_insert _ _)
      exact ⟨(⟨_, hm⟩ : families H x z d)⁻¹ * a, rfl⟩
    · have hm : (fun _ : ℂ ↦ f) ∈ families H x z d :=
        Subgroup.subset_closure (Or.inr ⟨⟨f, hf⟩, rfl⟩)
      exact ⟨(⟨_, hm⟩ : families H x z d)⁻¹ * a, rfl⟩

theorem Ready.good_eventually (R : Ready H B x z) (a : families H x z d) (i : Bool) :
    ∀ᶠ t in cofinite, den (a.val t) i 0 ≠ 0 ∧ (a.val t ≠ 1 → frac (a.val t) i 0 ≠ 0) := by
  have ha := R.certified _ a.property
  generalize a.val = f at *
  cases ha with
  | old g hg => exact Eventually.of_forall fun _ ↦ R.good g hg i
  | step g hg s b _ hr =>
    have h := R.regular s i
    filter_upwards [((hr i).old g (h.1 _ hg).1).avoid (h.2 g hg)] with t ht
    exact ⟨ht.1, fun _ ↦ ht.2⟩

theorem Ready.avoid_eventually (R : Ready H B x z) (a : families H x z d) (u : B) :
    ∀ᶠ t in cofinite, pt (a.val t) ≠ u.val := by
  have ha := R.certified _ a.property
  generalize a.val = f at *
  cases ha with
  | old g hg =>
    exact Eventually.of_forall fun _ e ↦ R.avoids g hg (e ▸ u.property)
  | step g hg s b _ hr =>
    have h : act g (target x z s) ≠ u.val := fun e ↦ R.miss s hg (e ▸ u.property)
    obtain ⟨i, hi⟩ := Function.ne_iff.mp h
    have ha := ((hr i).old g ((R.regular s i).1 _ hg).1).avoid hi
    filter_upwards [ha] with t ht
    exact fun e ↦ ht.2 (congrFun e i)

theorem Ready.noncommute (R : Ready H B x z) (g : H) (d : Label × Label) :
    ∀ᶠ t in cofinite, g.val ≠ 1 → gen x z d t * g.val ≠ g.val * gen x z d t := by
  by_cases hg : g.val = 1
  · exact Eventually.of_forall fun _ h ↦ (h hg).elim
  have hd := (R.good g g.property false).1
  have he : frac g false 0 ≠ z false := by
    intro h
    apply (R.extra false).2.1 g.val⁻¹ (H.inv_mem g.property)
    rw [← h, frac_inverse _ _ hd]
  have hr := (Ray.const g false hd).letter (x := x) (z := z) d true (R.z_ne false) he
  have hx : x false ≠ frac g false (x false) :=
    ((R.base false).1 g g.property).2 hg |>.symm
  filter_upwards [hr.avoid hx, eventually_cofinite_ne 0] with t ht ht'
  intro _ hc
  apply ht.2
  have hm : den (gen x z d t) false 0 ≠ 0 := by
    simp [den, gen, pair, forward, R.z_ne false, ht']
  change frac (gen x z d t * g.val) false 0 = frac g false (x false)
  rw [hc, frac_mul _ _ _ hm]
  exact congrArg (frac g false) (congrFun (pt_gen R.z_ne ht') false)

/-- A simultaneous choice of generator satisfying all orbit restrictions.
The new generator fails to commute with every nonidentity element of the old subgroup. -/
theorem Ready.adjoin (R : Ready H B x z) (hH : #H < 𝔠) (hB : #B < 𝔠)
    (d : Label × Label) : ∃ g : Motion, pt g = x ∧ g.2 = d ∧
      Good (Subgroup.closure (insert g (H : Set Motion))) ∧
      (∀ a ∈ Subgroup.closure (insert g (H : Set Motion)), pt a ∉ B) ∧
      ∀ a ∈ H, a ≠ 1 → g * a ≠ a * g := by
  have hF : #(families H x z d) < 𝔠 := families_small hH
  have hg := Large.all hF (fun a ↦ eventually_all.mpr (R.good_eventually a))
  have hb' : #(families H x z d × B) < 𝔠 := by
    simp only [mk_prod, lift_id]
    exact mul_lt_of_lt aleph0_lt_continuum.le hF hB
  have hb := Large.all hb' fun p ↦ R.avoid_eventually p.1 p.2
  have hc := Large.all hH fun g ↦ R.noncommute g d
  have hn : Large fun t ↦ t ≠ 0 := by
    have h := Large.all (show #Unit < 𝔠 from mk_le_aleph0.trans_lt aleph0_lt_continuum)
      (fun _ ↦ eventually_cofinite_ne (0 : ℂ))
    exact h.mono fun _ e ↦ e ()
  obtain ⟨t, ht, hgt, hbt, hct⟩ := (hn.and (hg.and (hb.and hc))).exists
  refine ⟨gen x z d t, pt_gen R.z_ne ht, rfl, ?_, ?_, fun a ha ↦ hct ⟨a, ha⟩⟩
  · intro a ha i
    obtain ⟨p, rfl⟩ := families_spec ha
    exact hgt p i
  · intro a ha hmem
    obtain ⟨p, rfl⟩ := families_spec ha
    exact hbt (p, ⟨_, hmem⟩) rfl

/-- Adjoin a point while avoiding a prescribed set of ordered pairs. -/
theorem Good.extend {C : Set Plane} (h : Good H) (hH : #H < 𝔠)
    (hC : #C < 𝔠) (havoid : ∀ g ∈ H, pt g ∉ C) (hx : ∀ i, Fresh H B i (x i))
    (hmiss : ∀ g ∈ H, act g x ∉ C) (d : Label × Label) :
    ∃ g : Motion, pt g = x ∧ g.2 = d ∧ Good (Subgroup.closure (insert g (H : Set Motion))) ∧
      (∀ a ∈ Subgroup.closure (insert g (H : Set Motion)), pt a ∉ C) ∧
      ∀ a ∈ H, a ≠ 1 → g * a ≠ a * g := by
  have hc : #↥(insert x C) < 𝔠 := mk_insert_le.trans_lt (add_lt_of_lt
    aleph0_lt_continuum.le hC (one_lt_aleph0.trans aleph0_lt_continuum))
  choose z hz using fun i ↦ (h.large_fresh hH hc i).exists
  have R : Ready H C x z :=
    ⟨h, havoid, fun i ↦ ⟨(hx i).1, (hx i).2.1⟩, hmiss, hz⟩
  exact R.adjoin hH hC d

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
