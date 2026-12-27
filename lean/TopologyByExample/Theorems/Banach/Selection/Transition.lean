/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Selection.Control
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.Linarith

/-!
# One step of avoidance in a convex Gδ selection

At a partial mixture, inspect the whole segment obtained by moving
the residual mass from its anchor to the next selection. Contact
with a forbidden closed set is a closed condition. The step also
checks earlier terms against a growing finite family of open sets
containing the target. Both tests can fail only on the locus with
closed-set control.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric

namespace TopologyByExample.Banach

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- State of the construction of a series of partial selections.
Its history records earlier choices and supplies the next point.
Outside the specified locus, replacing the residual mass with any
point of the target stays in the target. -/
structure SelectionState (G : X → Set E) (y : X → E) (S : Set X) (Y A : Set E) where
  /-- Current mixture. -/
  p : X → E
  /-- Remaining mass at the anchor. -/
  r : X → ℝ
  /-- Previous terms together with the next admissible point. -/
  v : ℕ → X → E
  /-- Continuity of the mixture. -/
  continuous_p : Continuous p
  /-- Continuity of the residual mass. -/
  continuous_r : Continuous r
  /-- Continuity of each admissible map. -/
  continuous_v : ∀ i, Continuous (v i)
  /-- All entries in the history select from the field. -/
  mem : ∀ i x, v i x ∈ G x
  /-- The residual mass is between zero and one. -/
  mass : ∀ x, r x ∈ Icc (0 : ℝ) 1
  /-- The partial mixture avoids the forbidden set. -/
  avoids : ∀ x, p x ∉ A
  /-- Outside the control locus, any assignment of the residual mass
  to a point of the target stays inside the target. -/
  replace : ∀ x, x ∉ S → ∀ z ∈ Y, p x + r x • (z - y x) ∈ Y

namespace SelectionState

variable {G : X → Set E} {y : X → E} {S : Set X} {Y A : Set E}

/-- Begin with all mass at the anchor and a single admissible selection. -/
def initial (hy : Continuous y) (ht : ∀ x, y x ∈ Y) (hd : Disjoint Y A)
    {g : X → E} (hg : Continuous g) (hm : ∀ x, g x ∈ G x) : SelectionState G y S Y A where
  p := y
  r := fun _ ↦ 1
  v := fun _ ↦ g
  continuous_p := hy
  continuous_r := continuous_const
  continuous_v _ := hg
  mem _ := hm
  mass _ := ⟨zero_le_one, le_rfl⟩
  avoids x := disjoint_left.mp hd (ht x)
  replace x _ z hz := by simpa using hz

/-- Contact with the forbidden closed set along a full segment is closed. -/
private theorem isClosed_contact {p w : X → E} (hp : Continuous p) (hw : Continuous w)
    (ha : IsClosed A) : IsClosed {x | ∃ t ∈ Icc (0 : ℝ) 1, p x + t • w x ∈ A} := by
  let f (z : X × Icc (0 : ℝ) 1) := p z.1 + z.2.val • w z.1
  have hf : Continuous f := by fun_prop
  have he : {x | ∃ t ∈ Icc (0 : ℝ) 1, p x + t • w x ∈ A} = Prod.fst '' (f ⁻¹' A) := by
    ext x
    constructor
    · rintro ⟨t, ht, h⟩
      exact ⟨(x, ⟨t, ht⟩), h, rfl⟩
    · rintro ⟨⟨x, t⟩, h, rfl⟩
      exact ⟨t.val, t.property, h⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace _ (ha.preimage hf)

/-- Transfer some of the remaining mass while imposing both avoidance
tests and ensuring a small residual error at the next step. -/
theorem exists_next (hctl : HasClosedSelectionControl G y S) (hy : Continuous y)
    (ht : ∀ x, y x ∈ Y) (hsub : ∀ x, x ∉ S → G x ⊆ Y)
    (hY : Convex ℝ Y) (ha : IsClosed A) (hd : Disjoint Y A)
    {U : ℕ → Set E} (ho : ∀ i, IsOpen (U i)) (hu : ∀ i, Y ⊆ U i)
    (n : ℕ) (s : SelectionState G y S Y A) {ε : ℝ} (hε : 0 < ε) :
    ∃ t : SelectionState G y S Y A,
      (∀ i ≤ n, t.v i = s.v i) ∧ (∀ x, t.r x ≤ s.r x) ∧
      (∀ x, t.p x = s.p x + (s.r x - t.r x) • (s.v n x - y x)) ∧
      (∀ x, ‖t.r x • (t.v (n + 1) x - y x)‖ ≤ ε) ∧
      ∀ x, ∀ i ≤ n, ∀ j ≤ n, s.v i x ∉ U j → t.r x = s.r x := by
  let w (x : X) := s.r x • (s.v n x - y x)
  let C := {x | ∃ t ∈ Icc (0 : ℝ) 1, s.p x + t • w x ∈ A}
  let D := ⋃ i ∈ Iic n, ⋃ j ∈ Iic n, s.v i ⁻¹' (U j)ᶜ
  have hc : IsClosed C := isClosed_contact s.continuous_p
    (s.continuous_r.smul ((s.continuous_v n).sub hy)) ha
  have he : IsClosed D := (finite_Iic n).isClosed_biUnion fun i _ ↦
    (finite_Iic n).isClosed_biUnion fun j _ ↦ (ho j).isClosed_compl.preimage (s.continuous_v i)
  have hrep (x) (hx : x ∉ S) (t : ℝ) (ht' : t ∈ Icc (0 : ℝ) 1) (z : E) (hz : z ∈ Y) :
      s.p x + t • w x + ((1 - t) * s.r x) • (z - y x) ∈ Y := by
    have hm := s.replace x hx _ (hY (hsub x hx (s.mem n x)) hz ht'.1
      (sub_nonneg.mpr ht'.2) (add_sub_cancel _ _))
    convert hm using 1
    unfold w
    module
  have hs : C ∪ D ⊆ S := by
    intro x hx
    by_contra h
    rcases hx with ⟨t, hti, hta⟩ | hx
    · apply disjoint_left.mp hd _ hta
      simpa only [sub_self, smul_zero, add_zero] using hrep x h t hti _ (ht x)
    · obtain ⟨i, _, hj⟩ := mem_iUnion₂.mp hx
      obtain ⟨j, _, hh⟩ := mem_iUnion₂.mp hj
      exact hh (hu j (hsub x h (s.mem i x)))
  obtain ⟨b, u, hb, huc, hbi, hbz, hum, hclose⟩ := hctl _ (hc.union he) hs ε hε
  let R (x : X) := (1 - b x) * s.r x
  have hR (x : X) : R x ≤ s.r x :=
    mul_le_of_le_one_left (s.mass x).1 (sub_le_self _ (hbi x).1)
  have hnn (x : X) : 0 ≤ R x := mul_nonneg (sub_nonneg.mpr (hbi x).2) (s.mass x).1
  have havoid (x : X) : s.p x + b x • w x ∉ A := by
    intro h
    have hx := hbz x (Or.inl ⟨b x, hbi x, h⟩)
    apply s.avoids x
    simpa [hx] using h
  let t : SelectionState G y S Y A :=
    { p := fun x ↦ s.p x + b x • w x
      r := R
      v := fun i ↦ if i ≤ n then s.v i else u
      continuous_p := s.continuous_p.add (hb.smul
        (s.continuous_r.smul ((s.continuous_v n).sub hy)))
      continuous_r := (continuous_const.sub hb).mul s.continuous_r
      continuous_v := fun i ↦ by split <;> [exact s.continuous_v i; exact huc]
      mem := fun i x ↦ by split <;> [exact s.mem i x; exact hum x]
      mass := fun x ↦ ⟨hnn x, (hR x).trans (s.mass x).2⟩
      avoids := havoid
      replace := fun x hx ↦ hrep x hx _ (hbi x) }
  refine ⟨t, fun i hi ↦ ite_eq_left hi, hR, fun x ↦ ?_, fun x ↦ ?_, ?_⟩
  · change s.p x + b x • w x = s.p x + (s.r x - R x) • (s.v n x - y x)
    unfold w R
    module
  · change ‖R x • ((if n + 1 ≤ n then s.v (n + 1) else u) x - y x)‖ ≤ ε
    rw [ite_eq_right (by omega : ¬ n + 1 ≤ n)]
    by_cases hx : b x = 1
    · simpa [R, hx] using hε.le
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (hnn x), ← dist_eq_norm]
    exact (mul_le_of_le_one_left dist_nonneg ((hR x).trans (s.mass x).2)).trans (hclose x hx)
  · intro x i hi j hj hbad
    have hx := hbz x (Or.inr (mem_iUnion₂.mpr ⟨i, hi,
      mem_iUnion₂.mpr ⟨j, hj, hbad⟩⟩))
    change (1 - b x) * s.r x = s.r x
    simp [hx]

end SelectionState

end TopologyByExample.Banach
