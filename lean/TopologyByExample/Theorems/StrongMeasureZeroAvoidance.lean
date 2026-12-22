/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.OpenCells

/-!
# Uniform avoidance by a bounded family of words

When cov(ℳ) = ℵ₁ < 𝔟, for any finite list widths there is a bounded family
of ℵ₁ pairwise eventually different words such that each sequence of lists
hits only countably many words infinitely often. The lists may even depend
continuously on a parameter in Cantor space, with a single countable
exceptional set of words for all parameters in any strong measure zero set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set PiNat Function

namespace TopologyByExample.OpenCells

open CardinalCharacteristics

/-- Code an initial segment of a family without a common match into each
word. Each position on a list reads a different column of the table. -/
private theorem exists_avoiding_words (hm : meagreCoveringNumber = aleph 1) (h : ℕ → ℕ) :
    ∃ w : OmegaOne → ℕ → ℕ, (∀ a b, a ≠ b → ∀ᶠ n in atTop, w a n ≠ w b n) ∧
      ∀ L : ∀ n, Fin (h n) → ℕ, {a | ∃ᶠ n in atTop, w a n ∈ range (L n)}.Countable := by
  classical
  have hn : ¬ HasCommonMatch (aleph 1) := by
    rw [hasCommonMatch_iff, hm]
    exact lt_irrefl _
  unfold HasCommonMatch at hn
  push Not at hn
  obtain ⟨I, hi, f, hf⟩ := hn
  obtain ⟨e⟩ : Nonempty (I ↪ OmegaOne) := hi.trans_eq OrdinalCardinalities.omegaOne.symm
  let z := extend e f (fun _ ↦ 0)
  have assign (a : OmegaOne) : ∃ r : Iic a → ℕ, Injective r := by
    have := (OmegaOne.countable_Iic a).to_subtype
    exact exists_injective_nat _
  choose r hr using assign
  obtain ⟨x⟩ : Nonempty (OmegaOne ↪ (ℕ → Bool)) := by
    change #OmegaOne ≤ #(ℕ → Bool)
    simpa [OrdinalCardinalities.omegaOne, two_power_aleph0] using aleph_one_le_continuum.{0}
  let J := Σ n, Fin (n + 1) × Fin (h n)
  obtain ⟨pos, hp⟩ := exists_injective_nat J
  let T (n : ℕ) := (Fin n → Bool) × (Fin (n + 1) → Fin (h n) → ℕ)
  choose code hc using fun n ↦ exists_injective_nat (T n)
  let table (a : OmegaOne) (n : ℕ) : T n :=
    (fun j ↦ x a j, fun i k ↦
      extend (r a) (fun b ↦ z b.val (pos ⟨n, i, k⟩)) (fun _ ↦ 0) i)
  let w (a : OmegaOne) (n : ℕ) := code n (table a n)
  refine ⟨w, fun a b hab ↦ ?_, fun L ↦ ?_⟩
  · obtain ⟨j, hj⟩ := Function.ne_iff.mp (x.injective.ne hab)
    filter_upwards [eventually_gt_atTop j] with n hn he
    exact hj (congrFun (congrArg Prod.fst (hc n he)) ⟨j, hn⟩)
  let read (p : J) := (invFun (code p.1) (L p.1 p.2.2)).2 p.2.1 p.2.2
  let g := extend pos read (fun _ ↦ 0)
  obtain ⟨b, hb⟩ := hf g
  refine (OmegaOne.countable_Iio (e b)).mono fun a ha ↦ ?_
  change a < e b
  by_contra! hle
  let i := r a ⟨e b, hle⟩
  obtain ⟨n, hin, k, hk⟩ := frequently_atTop.mp ha i
  let j : Fin (n + 1) := ⟨i, Nat.lt_succ_of_le hin⟩
  apply hb (pos ⟨n, j, k⟩)
  unfold g
  rw [hp.extend_apply]
  change (invFun (code n) (L n k)).2 j k = _
  rw [hk, show w a n = code n (table a n) from rfl, leftInverse_invFun (hc n) _]
  have he := (hr a).extend_apply (fun b ↦ z b.val (pos ⟨n, j, k⟩)) (fun _ ↦ 0) ⟨e b, hle⟩
  exact he.trans (congrFun (e.injective.extend_apply f (fun _ ↦ 0) b) _)

/-- For any prescribed widths, all but countably many words of one bounded
family eventually avoid every list sequence read from a strong measure zero set.
The prefix length needed to read a list may depend on its index. -/
theorem exists_uniformly_avoiding_words (hm : meagreCoveringNumber = aleph 1)
    (hb : aleph 1 < boundingNumber) (h : ℕ → ℕ) :
    ∃ (w : OmegaOne → ℕ → ℕ) (b : ℕ → ℕ), (∀ a n, w a n < b n) ∧
      (∀ a c, a ≠ c → ∀ᶠ n in atTop, w a n ≠ w c n) ∧
      ∀ S, IsStrongMeasureZero S → ∀ (L : ∀ n, (ℕ → Bool) → Fin (h n) → ℕ) (l : ℕ → ℕ),
        (∀ n x y, y ∈ cylinder x (l n) → L n x = L n y) →
        {a | ∃ x ∈ S, ∃ᶠ n in atTop, w a n ∈ range (L n x)}.Countable := by
  classical
  obtain ⟨z, hz, avoid⟩ := exists_avoiding_words hm h
  have ho := OrdinalCardinalities.omegaOne.trans_lt hb
  obtain ⟨b, -, hpos, hbz⟩ := exists_monotone_bound ho z
  let w (a : OmegaOne) (n : ℕ) := if z a n < b n then z a n else 0
  have hw (a : OmegaOne) : ∀ᶠ n in atTop, w a n = z a n :=
    (hbz a).mono fun _ hn ↦ ite_eq_left hn
  refine ⟨w, b, fun a n ↦ ?_, fun a c hac ↦ ?_, fun S hS L l hl ↦ ?_⟩
  · unfold w
    split
    · assumption
    exact (Nat.zero_le n).trans_lt (hpos n)
  · filter_upwards [hw a, hw c, hz a c hac] with n ha hc hn
    rwa [ha, hc]
  let A := {a | ∃ x ∈ S, ∃ᶠ n in atTop, w a n ∈ range (L n x)}
  obtain ⟨p, u, hp, hu⟩ := exists_diagonal_guess hS (mk_set_le A |>.trans_lt ho)
    (fun a n ↦ {x | w a.val n ∈ range (L n x)}) l
    (fun _ n x y hy hx ↦ by simpa only [mem_ofPred_eq, ← hl n x y hy] using hx)
    (fun a ↦ a.property)
  have hex (n : ℕ) : ∃ j, n < p (j + 1) := ⟨n, hp.le_apply (x := n + 1)⟩
  let q (n : ℕ) := Nat.find (hex n)
  have hq {n j : ℕ} (hn : n ∈ Ico (p j) (p (j + 1))) : q n = j := by
    refine le_antisymm (Nat.find_min' _ hn.2) (le_of_not_gt fun hlt ↦ ?_)
    exact (not_lt_of_ge ((hp.monotone (Nat.succ_le_of_lt hlt)).trans hn.1))
      (Nat.find_spec (hex n))
  refine (avoid (fun n ↦ L n (u (q n)))).mono fun a ha ↦ frequently_atTop.mpr fun N ↦ ?_
  obtain ⟨M, hM⟩ := eventually_atTop.mp (hw a)
  obtain ⟨j, hj, n, hn, he⟩ := frequently_atTop.mp (hu ⟨a, ha⟩) (max M N)
  have hle := hj.trans (hp.le_apply.trans hn.1)
  refine ⟨n, (le_max_right _ _).trans hle, ?_⟩
  rw [hq hn, ← hM n ((le_max_left _ _).trans hle)]
  exact he

end TopologyByExample.OpenCells
