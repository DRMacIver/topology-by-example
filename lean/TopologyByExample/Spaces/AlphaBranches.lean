/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Failure of α₁ in the branch-closed Noetherian space

For each position take the antichain of words ending with the first one after
that position. Keeping cofinitely many words on each antichain forces an
infinite chain of retained words on a branch that misses the proposed limit.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology

namespace TopologyByExample.AlmostDisjointNoetherianNat

private def prefixAt (f : ℕ → Bool) (n : ℕ) : AlmostDisjointNoetherianNat :=
  ⟨List.ofFn fun i : Fin n ↦ f i⟩

private def row (n : ℕ) : Set AlmostDisjointNoetherianNat :=
  {w | ∃ k > n, w.val.length = k + 1 ∧ w.val[k]? = some true ∧
    ∀ j, n < j → j < k → w.val[j]? = some false}

private theorem prefix_mem {f : ℕ → Bool} {n k : ℕ} (hn : n < k) (hk : f k = true)
    (h : ∀ j, n < j → j < k → f j = false) : prefixAt f (k+1) ∈ row n := by
  refine ⟨k, hn, List.length_ofFn, ?_, fun j hj hjk ↦ ?_⟩
  · simp only [prefixAt, List.length_ofFn, Nat.lt_succ_self, getElem?_pos, List.getElem_ofFn, hk]
  · simp only [prefixAt, List.length_ofFn, getElem?_pos, List.getElem_ofFn,
      show j < k + 1 by omega, h j hj hjk]

private theorem row_infinite (n : ℕ) : (row n).Infinite := by
  intro h
  obtain ⟨b, hb⟩ := (h.image fun x ↦ x.val.length).bddAbove
  let k := n+b+1
  have hm := prefix_mem (f := fun i ↦ decide (i = k)) (n := n) (k := k)
    (by unfold k; omega) (by simp) (fun j _ hj ↦ by simp [hj.ne])
  have hle := hb (mem_image_of_mem (fun x ↦ x.val.length) hm)
  simp only [prefixAt, List.length_ofFn] at hle
  unfold k at hle
  omega

private theorem thin (n : ℕ) (f : ℕ → Bool) : (row n ∩ branch f).Finite := by
  have tag (a : ℕ) (ha : prefixAt f a ∈ row n) :
      ∃ k > n, a = k + 1 ∧ f k = true ∧ ∀ j, n < j → j < k → f j = false := by
    obtain ⟨k, hk, hlen, hlast, hzero⟩ := ha
    simp only [prefixAt, List.length_ofFn] at hlen
    subst a
    refine ⟨k, hk, rfl, by simpa only [prefixAt, List.length_ofFn, Nat.lt_succ_self,
      getElem?_pos, List.getElem_ofFn, Option.some.injEq] using hlast,
      fun j hj hjk ↦ ?_⟩
    simpa only [prefixAt, List.length_ofFn, getElem?_pos, List.getElem_ofFn,
      Option.some.injEq, show j < k + 1 by omega] using hzero j hj hjk
  apply Set.Subsingleton.finite
  rintro _ ⟨hx, ⟨i, rfl⟩⟩ _ ⟨hy, ⟨j, rfl⟩⟩
  obtain ⟨k, hk, rfl, hk', hk''⟩ := tag i hx
  obtain ⟨l, hl, rfl, hl', hl''⟩ := tag j hy
  rcases lt_trichotomy k l with h | rfl | h
  · exact Bool.noConfusion (hk'.symm.trans (hl'' k hk h))
  · rfl
  exact Bool.noConfusion (hl'.symm.trans (hk'' l hl h))

private theorem row_converges (x : AlmostDisjointNoetherianNat) (n : ℕ) :
    Alpha.Converges x (row n) := by
  intro U hu
  obtain ⟨V, hV, hv, hx⟩ := mem_nhds_iff.mp hu
  rcases isClosed_iff.mp hv.isClosed_compl with he | ⟨F, S, hf, he⟩
  · exact ((show x ∈ Vᶜ by rw [he]; trivial) hx).elim
  refine (hf.union (S.finite_toSet.biUnion fun f _ ↦ thin n f)).subset fun w hw ↦ ?_
  have hw' : w ∈ Vᶜ := fun h ↦ hw.2 (hV h)
  rw [he] at hw'
  rcases hw' with hw' | hw'
  · exact Or.inl hw'
  obtain ⟨f, hf, hh⟩ := mem_iUnion₂.mp hw'
  exact Or.inr (mem_iUnion₂.mpr ⟨f, hf, hw.1, hh⟩)

/-- Cofinite amalgamation of these antichains contradicts convergence
at the length-one word consisting of zero. -/
theorem not_alpha_one : ¬Alpha.Space .one AlmostDisjointNoetherianNat := by
  classical
  intro h
  let x : AlmostDisjointNoetherianNat := ⟨[false]⟩
  obtain ⟨A, _, _, _, hc, ha⟩ := h.out x row (fun n ↦
    ⟨to_countable _, row_infinite n, row_converges x n⟩) (by simp)
  have bound (n) : ∃ k : ℕ, ∀ w ∈ row n \ A, w.val.length ≤ k := by
    obtain ⟨k, hk⟩ := ((ha n).image (fun z : AlmostDisjointNoetherianNat ↦ z.val.length)).bddAbove
    exact ⟨k, fun w hw ↦ hk (mem_image_of_mem _ hw)⟩
  choose b hb using bound
  let u : ℕ → ℕ := Nat.rec 0 (fun _ m ↦ m + b m + 1)
  have step (i : ℕ) : u (i+1) = u i + b (u i) + 1 := rfl
  have hu : StrictMono u := strictMono_nat_of_lt_succ fun i ↦ by rw [step]; omega
  let f (j : ℕ) : Bool := @decide (j ∈ range u) (Classical.propDecidable _)
  have hf (i) : f (u i) = true := by simp [f]
  have hrow (i) : prefixAt f (u (i+1) + 1) ∈ row (u i) := by
    refine prefix_mem (hu (Nat.lt_succ_self i)) (hf (i+1)) ?_
    intro j hj hj'
    have hn : j ∉ range u := by
      rintro ⟨k, rfl⟩
      have h₁ : i < k := hu.lt_iff_lt.mp hj
      have h₂ : k < i + 1 := hu.lt_iff_lt.mp hj'
      omega
    simp [f, hn]
  have hmem (i) : prefixAt f (u (i+1) + 1) ∈ A := by
    by_contra hn
    have hs := hb (u i) _ ⟨hrow i, hn⟩
    simp only [prefixAt, List.length_ofFn, step] at hs
    omega
  have hclosed : IsClosed (branch f) :=
    isClosed_iff.mpr (Or.inr ⟨∅, {f}, finite_empty, by simp⟩)
  have hnot : x ∉ branch f := by
    rintro ⟨k, he⟩
    have hl := congrArg (fun w ↦ w.val.length) he
    simp only [x, List.length_ofFn, List.length_cons, List.length_nil] at hl
    subst k
    have he' := congrArg (fun w ↦ w.val[0]?) he
    have hz : f 0 = true := hf 0
    simp [x, hz] at he'
  obtain ⟨B, hB⟩ := ((hc _ (hclosed.isOpen_compl.mem_nhds hnot)).image
    fun z ↦ z.val.length).bddAbove
  have hm : prefixAt f (u (B+1)+1) ∈ A \ (branch f)ᶜ :=
    ⟨hmem B, fun h ↦ h ⟨_, rfl⟩⟩
  have he := hB (mem_image_of_mem (fun w ↦ w.val.length) hm)
  simp only [prefixAt, List.length_ofFn] at he
  exact (not_le_of_gt (Nat.lt_succ_of_le (hu.id_le (B+1)))) (le_trans he (Nat.le_succ _))

end TopologyByExample.AlmostDisjointNoetherianNat
