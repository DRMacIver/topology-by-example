/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelSequences
public import TopologyByExample.Theorems.BorelSelectionImages
import Mathlib.Data.Nat.Pairing
import Mathlib.SetTheory.Cardinal.Aleph
import Mathlib.Topology.Instances.CantorSet

/-!
# From Borel's conjecture to nested sequences

Code a sequence by its graph in Cantor space. Compactness gives a uniform
bound on how many bits are needed to control distances in the real image.
Two successive radii can then be used for the two guesses at a single level.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Cardinal

namespace TopologyByExample.SelectionPrinciples.BorelConjecture

private theorem small_cylinders (g : (ℕ → Bool) → ℝ) (hg : Continuous g)
    {r : ℝ} (hr : 0 < r) :
    ∃ i : ℕ, ∀ a b : ℕ → Bool, (∀ j ≤ i, a j = b j) → dist (g a) (g b) < r := by
  let X := (ℕ → Bool) × (ℕ → Bool)
  let F (i : ℕ) : Set X := {p | (∀ j ≤ i, p.1 j = p.2 j) ∧ r ≤ dist (g p.1) (g p.2)}
  have hcl (i) : IsClosed (F i) := by
    have he : IsClosed {p : X | ∀ j ≤ i, p.1 j = p.2 j} := by
      simp only [ofPred_forall]
      exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
        isClosed_eq ((continuous_apply j).comp continuous_fst)
          ((continuous_apply j).comp continuous_snd)
    exact he.inter (isClosed_le continuous_const
      ((hg.comp continuous_fst).dist (hg.comp continuous_snd)))
  by_contra! h
  have hn (i) : (F i).Nonempty := by
    obtain ⟨a, b, hh, hd⟩ := h i
    exact ⟨(a, b), hh, hd⟩
  have hm (i) : F (i+1) ⊆ F i :=
    fun _ hp ↦ ⟨fun j hj ↦ hp.1 j (Nat.le_succ_of_le hj), hp.2⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed F hm hn
    (hcl 0).isCompact hcl
  have he : p.1 = p.2 := funext fun i ↦ (mem_iInter.mp hp i).1 i le_rfl
  have hd := (mem_iInter.mp hp 0).2
  rw [he, dist_self] at hd
  exact hr.not_ge hd

private def bits (a : ℕ → ℕ) (k : ℕ) := decide (a (Nat.unpair k).1 = (Nat.unpair k).2)

private theorem bits_injective : Injective bits := by
  intro a b he
  funext i
  have h := congrFun he (Nat.pair i (b i))
  simpa [bits] using h

private theorem small_range {I : Type*} (x : I → ℕ → ℕ)
    (hn : ∀ a b, ∀ i j : ℕ, i ≤ j → x a j = x b j → x a i = x b i)
    (hh : ∀ f : ℕ → ℕ, ∃ g h : ℕ → ℕ, ∀ a, ∃ᶠ n in atTop,
      x a (f n) = g n ∨ x a (f n) = h n) (u : (ℕ → Bool) → ℝ) (hu : Continuous u) :
    StrongMeasureZero (range (u ∘ bits ∘ x)) := by
  intro ε hε
  let r (n) := min (ε (2*n)) (ε (2*n+1))
  choose f hf using fun n ↦ small_cylinders u hu
    (show 0 < r n from lt_min (hε _) (hε _))
  obtain ⟨g, h, hag⟩ := hh f
  have hex (n k : ℕ) : ∃ c : ℝ, ∀ a, x a (f n) = k → dist (u (bits (x a))) c < r n := by
    by_cases hk : ∃ b, x b (f n) = k
    · obtain ⟨b, hb⟩ := hk
      refine ⟨u (bits (x b)), fun a ha ↦ hf n _ _ fun j hj ↦ ?_⟩
      unfold bits
      rw [hn a b _ _ ((Nat.unpair_left_le j).trans hj) (ha.trans hb.symm)]
    exact ⟨0, fun a ha ↦ (hk ⟨a, ha⟩).elim⟩
  choose c hc using hex
  let centre (m : ℕ) := if m % 2 = 0 then c (m / 2) (g (m / 2)) else c (m / 2) (h (m / 2))
  refine ⟨centre, ?_⟩
  rintro _ ⟨a, rfl⟩
  obtain ⟨n, hn⟩ := (hag a).exists
  rcases hn with h₁ | h₂
  · refine mem_iUnion.mpr ⟨2*n, Metric.mem_ball.mpr ?_⟩
    have he : centre (2*n) = c n (g n) := by
      unfold centre
      rw [ite_eq_left (by omega), show 2*n/2 = n by omega]
    rw [he]
    exact (hc n _ a h₁).trans_le (min_le_left _ _)
  refine mem_iUnion.mpr ⟨2*n+1, Metric.mem_ball.mpr ?_⟩
  have he : centre (2*n+1) = c n (h n) := by
    unfold centre
    rw [ite_eq_right (by omega), show (2*n+1)/2 = n by omega]
  rw [he]
  exact (hc n _ a h₂).trans_le (min_le_right _ _)

/-- Under Borel's conjecture, nested sequences admitting two guesses at each
chosen level cannot form an injective ω₁-family. -/
theorem borelSequences (h : BorelConjecture) : BorelSequences := by
  intro x _ hn hh hx
  let I := (Ordinal.omega 1 : Ordinal.{0}).ToType
  let u (a : ℕ → Bool) := (cantorSetHomeomorphNatToBool.symm a).val
  have hu : Continuous u := continuous_subtypeVal.comp cantorSetHomeomorphNatToBool.symm.continuous
  have hi : Injective u := Subtype.val_injective.comp cantorSetHomeomorphNatToBool.symm.injective
  have hc := h _ (small_range x hn hh u hu)
  have hI : (univ : Set I).Countable := by
    refine (hc.preimage (hi.comp (bits_injective.comp hx))).mono ?_
    intro a _
    exact mem_range_self a
  have : Countable I := countable_univ_iff.mp hI
  have hle : #I ≤ ℵ₀ := mk_le_aleph0
  unfold I at hle
  rw [mk_toType, Ordinal.card_omega] at hle
  exact aleph0_lt_aleph_one.not_ge hle

end TopologyByExample.SelectionPrinciples.BorelConjecture
