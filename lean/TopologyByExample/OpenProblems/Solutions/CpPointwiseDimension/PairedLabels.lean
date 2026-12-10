/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.FiniteLabels

/-!
# Matching forward and reverse controls

Pair the labels in the two directions of a continuous section. A finite reverse control must
contain the given output point, since a test taking the value two there can vanish on the rest
of the finite controls. The resulting compactified relations have injective projections in both
directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.CompactLabels0015

/-- Input readings, compact switches, and extensions of the bounded output tests. -/
structure Frame (Z X K J : Type) [TopologicalSpace K] where
  /-- Value of an input test at an actual coordinate. -/
  p : Z → X → ℝ
  /-- Inclusion of actual coordinates in the compact model. -/
  ι : X → K
  /-- Continuous switches on the compact model. -/
  s : J → C(K, I)
  sep : ∀ x x' : K, x ≠ x' → ∃ j, s j x = 0 ∧ s j x' = 1
  /-- Bounded continuous extension of the threshold reading. -/
  valI : Z → ℚ → C(K, I)
  readI : ∀ f b x, valI f b (ι x) = clip 1 b |p f x|
  edit : Edit p
  /-- Pointwise interpolation of two tests using a switch. -/
  blend : Z → Z → J → Z
  valBlend : ∀ u v j x, p (blend u v j) x = (1 - (s j (ι x)).val) * p u x + (s j (ι x)).val * p v x

/-- Two test inputs and two rational thresholds label one coordinate. -/
abbrev LCode (Z : Type) := Z × Z × ℚ × ℚ
variable {A B X Y K L J M : Type} [TopologicalSpace K] [TopologicalSpace L]

/-- The relation determined by a test label and a function-space map. -/
def labelled (P : Frame A X K J) (Q : Frame B Y L M) (H : A → B) (c : LCode A) : Set (L × K) :=
  if 0 < c.2.2.1 then graph P.s (fun j ↦ Q.valI (H (P.blend c.1 c.2.1 j)) c.2.2.2) c.2.2.1 else ∅

/-- The relation of a fixed label is closed. -/
theorem closed_labelled (P : Frame A X K J) (Q : Frame B Y L M) (H : A → B) (c : LCode A) :
    IsClosed (labelled P Q H c) := by
  unfold labelled
  split
  · apply closed_graph
  · exact isClosed_empty

/-- Each fixed label determines at most one input point for a given output point. -/
theorem unique_labelled (P : Frame A X K J) (Q : Frame B Y L M) (H : A → B) (c : LCode A)
    {y : L} {x x' : K} (h : (y, x) ∈ labelled P Q H c) (h' : (y, x') ∈ labelled P Q H c) :
    x = x' := by
  unfold labelled at h h'
  split at h
  · rename_i hp
    simp only [hp, ↓reduceIte] at h'
    exact unique _ _ (by exact_mod_cast hp) P.sep h h'
  · exact h.elim

/-- Necessary coordinates lie on closed labelled relations in the compact models. -/
theorem use_labels (P : Frame A X K J) (Q : Frame B Y L M) (H : A → B) (z : A) (y : Y)
    (hz : Q.p (H z) y = 0) (tube : Tubes P.p (fun f ↦ Q.p (H f) y)) :
    ∃ k : ℕ, ∃ S : Finset X, Ctrl P.p (fun f ↦ Q.p (H f) y) z (1 / ((k : ℝ) + 1)) S ∧
    ∀ x ∈ S, ∃ c : LCode A, (Q.ι y, P.ι x) ∈ labelled P Q H c := by
  obtain ⟨k, S, ctrl, lab⟩ := label_controls _ _ tube z hz P.edit P.ι P.s P.blend P.valBlend
  refine ⟨k, S, ctrl, fun x hx ↦ ?_⟩
  obtain ⟨u, v, δ, b, hd, _, hp⟩ := lab x hx
  refine ⟨(u, v, δ, b), ?_⟩
  simp only [labelled, hd, ↓reduceIte]
  intro j
  rw [Q.readI]
  exact hp j

/-- A code records a forward label, the inverse scaling, and a reverse label
at the same pair of points. -/
def paired (P : Frame A X K J) (Q : Frame B Y L M) (H : A → B) (F : ℕ → B → A)
    (c : LCode A × ℕ × LCode B) : Set (L × K) :=
  labelled P Q H c.1 ∩ Prod.swap ⁻¹' labelled Q P (F c.2.1) c.2.2

/-- An actual output site has a matching actual input site carrying both labels. -/
theorem matching_point (P : Frame A X K J) (Q : Frame B Y L M)
    (H : A → B) (G : B → A) (sec : RightInverse G H)
    (zero : B) (zeroAt : ∀ y, Q.p zero y = 0)
    (F : ℕ → B → A)
    (hF : ∀ k g x, P.p (F k g) x = ((k : ℝ) + 2) * (P.p (G g) x - P.p (G zero) x))
    (th : ∀ y, Tubes P.p (fun f ↦ Q.p (H f) y))
    (tf : ∀ k x, Tubes Q.p (fun g ↦ P.p (F k g) x))
    (bump : ∀ y : Y, ∀ U : Finset Y, y ∉ U →
      ∃ b : B, Q.p b y = 2 ∧ ∀ t ∈ U, Q.p b t = 0) (y : Y) :
    ∃ (c : LCode A × ℕ × LCode B) (x : X),
      (Q.ι y, P.ι x) ∈ paired P Q H F c := by
  classical
  obtain ⟨k, S, ctrl, lab⟩ := use_labels P Q H (G zero) y (by rw [sec, zeroAt]) (th y)
  choose n T rev label using fun x : S ↦
    use_labels Q P (F k) zero x.val (by simp [hF]) (tf k x.val)
  let U := Finset.univ.biUnion T
  have hit : y ∈ U := by
    by_contra miss
    obtain ⟨g, hgy, off⟩ := bump y _ miss
    have bound := ctrl (G g) (fun x hx ↦ by
      let i : S := ⟨x, hx⟩
      have hb := rev i g (fun t ht ↦ by
        rw [off t (Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i, ht⟩), zeroAt, dist_self]
        positivity)
      change |P.p (F k g) x| ≤ 1 at hb
      rw [hF, abs_mul, abs_of_pos (by positivity : 0 < (k : ℝ) + 2)] at hb
      rw [Real.dist_eq, lt_div_iff₀ (by positivity)]
      by_cases h : |P.p (G g) x - P.p (G zero) x| = 0
      · simp [h]
      · have pos := lt_of_le_of_ne (abs_nonneg _) (Ne.symm h)
        change ((k : ℝ) + 2) * |P.p (G g) x - P.p (G zero) x| ≤ 1 at hb
        nlinarith)
    change |Q.p (H (G g)) y| ≤ 1 at bound
    rw [sec, hgy] at bound
    norm_num at bound
  obtain ⟨x, _, hx⟩ := Finset.mem_biUnion.mp hit
  obtain ⟨c, hc⟩ := lab x.val x.prop
  obtain ⟨b, hb⟩ := label x y hx
  exact ⟨(c, k, b), x.val, hc, hb⟩

/-- Paired labels witnessing all actual output sites give a closed family with both
projections injective on each member. -/
theorem matching_of_points (P : Frame A X K J) (Q : Frame B Y L M)
    (H : A → B) (F : ℕ → B → A)
    (hits : ∀ y : Y, ∃ c x, (Q.ι y, P.ι x) ∈ paired P Q H F c) :
    ∃ R : (LCode A × ℕ × LCode B) → Set (L × K), (∀ c, IsClosed (R c)) ∧
    (∀ c y x x', (y, x) ∈ R c → (y, x') ∈ R c → x = x') ∧
    (∀ c x y y', (y, x) ∈ R c → (y', x) ∈ R c → y = y') ∧
    (∀ y : Y, ∃ c x, (Q.ι y, x) ∈ R c) := by
  refine ⟨paired P Q H F, fun _ ↦ (closed_labelled ..).inter ((closed_labelled ..).preimage
    (continuous_snd.prodMk continuous_fst)), fun c _ _ _ h h' ↦ unique_labelled _ _ _ c.1 h.1 h'.1,
    fun c _ _ _ h h' ↦ unique_labelled _ _ (F c.2.1) c.2.2 h.2 h'.2, ?_⟩
  intro y
  obtain ⟨c, x, hx⟩ := hits y
  exact ⟨c, P.ι x, hx⟩

/-- Paired controls give closed relations with both projections injective covering actual
output points. -/
theorem matching (P : Frame A X K J) (Q : Frame B Y L M)
    (H : A → B) (G : B → A) (sec : RightInverse G H)
    (zero : B) (zeroAt : ∀ y, Q.p zero y = 0)
    (F : ℕ → B → A)
    (hF : ∀ k g x, P.p (F k g) x = ((k : ℝ) + 2) * (P.p (G g) x - P.p (G zero) x))
    (th : ∀ y, Tubes P.p (fun f ↦ Q.p (H f) y))
    (tf : ∀ k x, Tubes Q.p (fun g ↦ P.p (F k g) x))
    (bump : ∀ y : Y, ∀ U : Finset Y, y ∉ U →
      ∃ b : B, Q.p b y = 2 ∧ ∀ t ∈ U, Q.p b t = 0) :
    ∃ R : (LCode A × ℕ × LCode B) → Set (L × K), (∀ c, IsClosed (R c)) ∧
    (∀ c y x x', (y, x) ∈ R c → (y, x') ∈ R c → x = x') ∧
    (∀ c x y y', (y, x) ∈ R c → (y', x) ∈ R c → y = y') ∧
    (∀ y : Y, ∃ c x, (Q.ι y, x) ∈ R c) := by
  exact matching_of_points P Q H F (matching_point P Q H G sec zero zeroAt F hF th tf bump)
end TopologyByExample.OpenProblems.Solutions.CompactLabels0015
