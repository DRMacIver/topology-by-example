/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.RandomStep

/-!
# Moving the threshold in a random step

Finite decisions in the preceding Boolean algebra suffice to determine the
clopens to cut out. At least three quarters of the base remains, uniformly
in the decisions and in how far the threshold moves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Set MeasureTheory

namespace TopologyByExample.Forcing.Preparation.Random

variable {B : Type u} [CompleteBooleanAlgebra B] {s : Set (RealName B)}

private theorem finite_decide {ι : Type*} (t : Finset ι) (f : ι → NatName B) {v : B}
    (h : ∀ b, (∀ i ∈ t, ∃ k, b ≤ (f i).val k) → b ≤ v) : v = ⊤ := by
  classical
  induction t using Finset.induction_on with
  | empty => exact top_unique (h ⊤ (by simp))
  | insert i t _ ih =>
    apply ih
    intro b hb
    have he : b = ⨆ k, b ⊓ (f i).val k := by rw [← inf_iSup_eq, (f i).total, inf_top_eq]
    rw [he]
    refine iSup_le fun k ↦ h _ ?_
    intro j hj
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact ⟨k, inf_le_right⟩
    · obtain ⟨m, hm⟩ := hb j hj
      exact ⟨m, inf_le_left.trans hm⟩

/-- To prove v is true, it suffices to establish it after deciding the first
M coordinates of finitely many names. -/
theorem decide_codes (t : Finset s) (M : ℕ) {v : B}
    (h : ∀ (b : B) (g : s → ℕ → ℕ),
      (∀ x ∈ t, ∀ n < M, b ≤ (x.val n).val (g x n)) → b ≤ v) : v = ⊤ := by
  apply finite_decide (t ×ˢ Finset.range M) (fun i ↦ i.1.val i.2)
  intro b hb
  choose! g hg using hb
  exact h b (fun x n ↦ g (x, n)) fun x hx n hn ↦
    hg (x, n) (Finset.mem_product.mpr ⟨hx, Finset.mem_range.mpr hn⟩)

/-- The part of the base left after the known pieces have been removed. -/
def trim (p : Label s) (g : s → ℕ → ℕ) (M : ℕ) : Set Bits :=
  p.base \ ⋃ x ∈ p.side, strip (g x) p.start M

theorem trim_clopen (p : Label s) (g : s → ℕ → ℕ) (M : ℕ) : IsClopen (trim p g M) :=
  p.clopen.diff (isClopen_biUnion_finset fun _ _ ↦ strip_clopen _ _ _)

theorem trim_measure (p : Label s) (g : s → ℕ → ℕ) {M : ℕ} (h : p.start ≤ M) :
    3 * μ.real p.base ≤ 4 * μ.real (trim p g M) := by
  have hu : μ.real (⋃ x ∈ p.side, strip (g x) p.start M) ≤ p.side.card * cost p.start := by
    refine (measureReal_biUnion_finset_le _ _).trans ?_
    simpa only [Finset.sum_const, nsmul_eq_mul] using
      Finset.sum_le_sum (s := p.side) (fun x _ ↦ strip_bound (g x) h)
  have hb : μ.real p.base - μ.real (⋃ x ∈ p.side, strip (g x) p.start M) ≤
      μ.real (trim p g M) := le_measureReal_sdiff (measure_ne_top μ _)
  linarith only [p.budget, hu, hb]

/-- Any legal condition based in the trimmed set and carrying the original
promises strengthens the original condition on the given Boolean value. -/
theorem extends_trim {p q : Label s} {b : B} {g : s → ℕ → ℕ}
    (hg : ∀ x ∈ p.side, ∀ n < q.start, b ≤ (x.val n).val (g x n))
    (hbase : q.base ⊆ trim p g q.start) (hside : p.side ⊆ q.side) (hl : p.start ≤ q.start) :
    b ≤ (step s).rel q p := by
  apply Extends.le_rel
  refine ⟨fun _ hw ↦ (hbase hw).1, hside, hl, ?_⟩
  rintro x hx n hn hn' k ⟨w, hw, hk⟩
  have hne : g x n ≠ k := by
    intro he
    apply (hbase hw).2
    refine mem_iUnion₂.mpr ⟨x, hx, mem_iUnion₂.mpr ⟨n, Finset.mem_Ico.mpr ⟨hn, hn'⟩, ?_⟩⟩
    rw [he]
    exact hk
  exact ((x.val n).disjoint hne).mono_left (hg x hx n hn')

end TopologyByExample.Forcing.Preparation.Random
