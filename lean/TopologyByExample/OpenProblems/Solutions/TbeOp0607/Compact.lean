/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0607.Binary
public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# The Hattori compactification

Label the split Cantor set by a value and a side. At a doubleton the right-hand
side includes the terminating binary expansion, and at a singleton it is the only
side. These labels give an order-preserving bijection onto the compactification
of Chatyrko and Karassev, hence a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0149

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0607

variable {Y : Set Cantor}

open QagtPartQ3

/-- A real point is ordinary if its fibre has no left-hand representative. -/
def ordinary (Y : Set Cantor) : Set ℝ := {x | ∀ p : Space Y, proj p = scale x → p ∈ right Y}

/-- The real line sits in the compactification on the right side of each doubleton. -/
def liftReal (A : Set ℝ) (x : ℝ) : HattoriCompCarrier A :=
  some (some ⟨(x, true), fun _ ↦ rfl⟩)

/-- The value of the label on the closed unit interval. -/
def valK {A : Set ℝ} : HattoriCompCarrier A → ℝ
  | none => 0
  | some none => 1
  | some (some p) => scale p.val.1

/-- Which labels are on the right. The left endpoint is included and the right one excluded. -/
def rightK {A : Set ℝ} : HattoriCompCarrier A → Prop
  | none => True
  | some none => False
  | some (some p) => p.val.2 = true

private theorem lt_iff {A : Set ℝ} (x y : HattoriCompCarrier A) :
    hattoriCompLt A x y ↔
      valK x < valK y ∨ (valK x = valK y ∧ ¬rightK x ∧ rightK y) := by
  rcases x with _ | (_ | x) <;> rcases y with _ | (_ | y)
  · simp [hattoriCompLt, valK]
  · simp [hattoriCompLt, valK]
  · simp [hattoriCompLt, valK, (scale_mem y.val.1).1]
  · simp [hattoriCompLt, valK]
  · simp [hattoriCompLt, valK]
  · have hy := (scale_mem y.val.1).2
    simp [hattoriCompLt, valK, hy.not_gt, hy.ne']
  · have hx := (scale_mem x.val.1).1
    simp [hattoriCompLt, valK, hx.not_gt, hx.ne']
  · simp [hattoriCompLt, valK, (scale_mem x.val.1).2]
  · simp [hattoriCompLt, valK, rightK, scale_mono.lt_iff_lt, scale_mono.injective.eq_iff]

private theorem lt_cases {A : Set ℝ} (x y : HattoriCompCarrier A) (h : x ≠ y) :
    hattoriCompLt A x y ∨ hattoriCompLt A y x := by
  rcases x with _ | (_ | ⟨⟨x, a⟩, hx⟩) <;> rcases y with _ | (_ | ⟨⟨y, b⟩, hy⟩) <;>
    simp_all only [hattoriCompLt, ne_eq, Option.some.injEq, Subtype.mk.injEq, Prod.mk.injEq,
      not_true_eq_false, or_true, true_or]
  rcases lt_trichotomy x y with hl | rfl | hl
  · exact Or.inl (Or.inl hl)
  · cases a <;> cases b <;> simp_all
  · exact Or.inr (Or.inl hl)

private theorem lt_asymm {A : Set ℝ} {x y : HattoriCompCarrier A}
    (h : hattoriCompLt A x y) : ¬ hattoriCompLt A y x := by
  rw [lt_iff] at h ⊢
  grind

theorem open_below (A : Set ℝ) (x : HattoriCompCarrier A) :
    IsOpen[hattoriCompTop A] {z | hattoriCompLt A z x} :=
  isOpen_generateFrom_of_mem (Or.inl ⟨x, rfl⟩)

theorem open_above (A : Set ℝ) (x : HattoriCompCarrier A) :
    IsOpen[hattoriCompTop A] {z | hattoriCompLt A x z} :=
  isOpen_generateFrom_of_mem (Or.inr ⟨x, rfl⟩)

private theorem t2Compact (A : Set ℝ) : @T2Space _ (hattoriCompTop A) := by
  let := hattoriCompTop A
  have sep (x y : HattoriCompCarrier A) (h : hattoriCompLt A x y) :
      ∃ u v, IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧ Disjoint u v := by
    by_cases ht : ∃ z, hattoriCompLt A x z ∧ hattoriCompLt A z y
    · obtain ⟨z, hz, hz'⟩ := ht
      exact ⟨_, _, open_below A z, open_above A z, hz, hz',
        disjoint_left.mpr fun _ hp hq ↦ lt_asymm hp hq⟩
    · exact ⟨_, _, open_below A y, open_above A x, h, h,
        disjoint_left.mpr fun z hp hq ↦ ht ⟨z, hq, hp⟩⟩
  refine ⟨fun x y hn ↦ ?_⟩
  rcases lt_cases x y hn with h | h
  · exact sep x y h
  · obtain ⟨u, v, hu, hv, hy, hx, hd⟩ := sep y x h
    exact ⟨v, u, hv, hu, hx, hy, hd.symm⟩

/-- The two realizations of a point have the same projection and the same side. -/
def Represents (p : Space Y) (x : HattoriCompCarrier (ordinary Y)) : Prop :=
  proj p = valK x ∧ (p ∈ right Y ↔ rightK x)

private theorem has_label (hY : NoEventuallyConst Y) (p : Space Y) :
    ∃ x, Represents p x := by
  rcases (proj_mem p).1.eq_or_lt with h₀ | h₀
  · have he := (proj_zero_iff hY).mp h₀.symm
    subst p
    exact ⟨none, value_zero, iff_of_true ⟨side_true _, not_both (TailEq.refl _)⟩ trivial⟩
  rcases (proj_mem p).2.eq_or_lt with h₁ | h₁
  · have he := value_eq_one h₁
    have hn : p ∉ right Y := fun h ↦ h.2 (he ▸ TailEq.refl (fun _ ↦ true))
    exact ⟨some none, h₁, iff_of_false hn id⟩
  obtain ⟨r, hr⟩ := scale_onto ⟨h₀, h₁⟩
  by_cases h : p ∈ right Y
  · exact ⟨liftReal _ r, hr.symm, iff_of_true h rfl⟩
  · have hn : r ∉ ordinary Y := fun hx ↦ h (hx p hr.symm)
    exact ⟨some (some ⟨(r, false), fun hx ↦ (hn hx).elim⟩), hr.symm,
      iff_of_false h Bool.false_ne_true⟩

private theorem label_onto (x : HattoriCompCarrier (ordinary Y)) : ∃ p, Represents p x := by
  rcases x with _ | (_ | ⟨⟨r, b⟩, hr⟩)
  · exact ⟨first Y, value_zero, iff_of_true ⟨side_true _, not_both (TailEq.refl _)⟩ trivial⟩
  · exact ⟨mk (fun _ ↦ true) true, value_one, iff_of_false (fun h ↦ h.2 (TailEq.refl _)) id⟩
  cases b
  · have hn : r ∉ ordinary Y := fun h ↦ Bool.false_ne_true (hr h)
    change ¬∀ p : Space Y, proj p = scale r → p ∈ right Y at hn
    push Not at hn
    obtain ⟨p, hp, hp'⟩ := hn
    exact ⟨p, hp, iff_of_false hp' Bool.false_ne_true⟩
  · obtain ⟨p, hp, hp'⟩ := right_exists (Y := Y) _ (scale_mem r)
    exact ⟨p, hp, iff_of_true hp' rfl⟩

private theorem Represents.before (hY : NoEventuallyConst Y)
    {x y : HattoriCompCarrier (ordinary Y)} {p q : Space Y}
    (hp : Represents p x) (hq : Represents q y) : Before p q ↔ hattoriCompLt (ordinary Y) x y := by
  rw [before_iff hY, lt_iff, hp.1, hq.1, hp.2, hq.2]

/-- The split Cantor compactum is the Hattori compactification for this ordinary set. -/
theorem compact_equiv (hY : NoEventuallyConst Y) :
    letI := hattoriCompTop (ordinary Y)
    ∃ e : Space Y ≃ₜ HattoriCompCarrier (ordinary Y), ∀ p, Represents p (e p) := by
  let := hattoriCompTop (ordinary Y)
  have := t2Compact (ordinary Y)
  choose f hf using has_label hY
  have inj : Function.Injective f := by
    intro p q h
    have hh : ¬hattoriCompLt (ordinary Y) (f p) (f p) := fun he ↦ lt_asymm he he
    rcases before_cases p q with he | he | he
    · exact he
    · exact (hh (h.symm ▸ ((hf p).before hY (hf q)).mp he)).elim
    · exact (hh (h.symm ▸ ((hf q).before hY (hf p)).mp he)).elim
  have surj : Function.Surjective f := by
    intro x
    obtain ⟨p, hp⟩ := label_onto x
    refine ⟨p, by_contra fun hn ↦ ?_⟩
    have hne : ¬Before p p := by simp [before_iff hY]
    exact (lt_cases _ _ hn).elim
      (fun h ↦ hne (((hf p).before hY hp).mpr h))
      (fun h ↦ hne ((hp.before hY (hf p)).mpr h))
  let e := Equiv.ofBijective f ⟨inj, surj⟩
  have hc : Continuous f := by
    apply continuous_generateFrom_iff.mpr
    rintro _ (⟨y, rfl⟩ | ⟨y, rfl⟩) <;> obtain ⟨q, rfl⟩ := surj y
    · convert below_open q using 1
      ext p
      exact ((hf p).before hY (hf q)).symm
    · convert above_open q using 1
      ext p
      exact ((hf q).before hY (hf p)).symm
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := e) hc, hf⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0607
