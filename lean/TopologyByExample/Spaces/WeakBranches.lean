/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.DomainTheorySpaces
import all TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Theorems.RadialMore

/-!
# The branch-closed Noetherian space has no countable weak base

Encode a branch by its bits and by its incidences with a proposed countable
weak base. Some branch is approximated by others in every finite part of the
record. The weak openness test would then make a proper union of infinitely
many full branches closed.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Filter

namespace TopologyByExample.AlmostDisjointNoetherianNat

private theorem indistinguishable_records
    (record : (ℕ → Bool) → ℕ → Bool × Bool) :
    ∃ b : ℕ → Bool, ∀ k : ℕ, ∃ g : ℕ → Bool, g ≠ b ∧
      ∀ i ≤ k, record g i = record b i := by
  by_contra! h
  have unique (b : ℕ → Bool) : ∃ k : ℕ, ∀ g, (∀ i ≤ k, record g i = record b i) → g = b := by
    obtain ⟨k, hk⟩ := h b
    refine ⟨k, fun g hg ↦ ?_⟩
    by_contra hne
    obtain ⟨i, hi, hh⟩ := hk g hne
    exact hh (hg i hi)
  choose k hk using unique
  let code (b : ℕ → Bool) : Σ n : ℕ, Fin (n + 1) → Bool × Bool :=
    ⟨k b, fun i ↦ record b i⟩
  have hi : Function.Injective code := by
    intro f g he
    have heq : k f = k g := congrArg Sigma.fst he
    unfold code at he
    rw [heq] at he
    exact hk g f fun i hle ↦ congrFun (eq_of_heq (Sigma.mk.inj he).2)
      ⟨i, Nat.lt_succ_of_le hle⟩
  exact not_countable_nat_to_bool hi.countable

private theorem misses_word (g : ℕ → Bool) {v : Bool} (h : g 0 = v) :
    (⟨[!v]⟩ : AlmostDisjointNoetherianNat) ∉ branch g := by
  rintro ⟨n, hn⟩
  have hl := congrArg (fun w ↦ w.val.length) hn
  simp only [List.length_ofFn, List.length_cons, List.length_nil] at hl
  subst n
  have he := congrArg (fun w ↦ w.val[0]?) hn
  cases v <;> simp [h] at he

/-- No decreasing weak base can test openness in the branch-closed topology. -/
theorem not_weak : ¬ RadialMore.Weak AlmostDisjointNoetherianNat := by
  classical
  rintro ⟨⟨V, _, ha, ho⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (AlmostDisjointNoetherianNat × ℕ)
  let W (i : ℕ) := V (e i).1 (e i).2
  let r (b : ℕ → Bool) (i : ℕ) := (b i, decide (W i ⊆ (branch b)ᶜ))
  obtain ⟨b, hb⟩ := indistinguishable_records r
  choose g hne hg using hb
  have bits (k i : ℕ) (h : i ≤ k) : g k i = b i := congrArg Prod.fst (hg k i h)
  let C := branch b ∪ ⋃ k, branch (g k)
  have hc : IsClosed C := by
    rw [← isOpen_compl_iff, ho]
    intro p hp
    have hbcl : IsClosed (branch b) :=
      isClosed_iff.mpr (Or.inr ⟨∅, {b}, finite_empty, by simp⟩)
    obtain ⟨n, hn⟩ := (ho _).mp hbcl.isOpen_compl p
      (show p ∉ branch b from fun h ↦ hp (Or.inl h))
    obtain ⟨i, hi⟩ := he (p, n)
    have hw : W i = V p n := by simp [W, hi]
    have tail (k : ℕ) (hk : i ≤ k) : V p n ⊆ (branch (g k))ᶜ := by
      have heq := congrArg Prod.snd (hg k i hk)
      simpa [r, hw, hn] using heq
    let F := (Finset.range i).image g
    have hF : IsClosed (⋃ f ∈ F, branch f) :=
      isClosed_iff.mpr (Or.inr ⟨∅, F, finite_empty, by simp⟩)
    have hpF : p ∉ ⋃ f ∈ F, branch f := by
      intro hh
      obtain ⟨f, hf, hpf⟩ := mem_iUnion₂.mp hh
      obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hf
      exact hp (Or.inr (mem_iUnion.mpr ⟨k, hpf⟩))
    obtain ⟨m, hm⟩ := (ho _).mp hF.isOpen_compl p hpF
    refine ⟨max n m, fun w hw' h ↦ ?_⟩
    have hwn := ha p (le_max_left n m) hw'
    rcases h with h | h
    · exact hn hwn h
    obtain ⟨k, hk⟩ := mem_iUnion.mp h
    rcases le_or_gt i k with h | h
    · exact tail k h hwn hk
    exact hm (ha p (le_max_right n m) hw') (mem_iUnion₂.mpr
      ⟨g k, Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr h, rfl⟩, hk⟩)
  rcases isClosed_iff.mp hc with h | ⟨F, S, hF, h⟩
  · have hd : (⟨[!(b 0)]⟩ : AlmostDisjointNoetherianNat) ∈ C := h.symm ▸ mem_univ _
    rcases hd with hd | hd
    · exact misses_word b (v := b 0) rfl hd
    obtain ⟨k, hk⟩ := mem_iUnion.mp hd
    exact misses_word _ (bits k 0 (Nat.zero_le _)) hk
  have avoid : ∀ᶠ k in atTop, ∀ f ∈ S, g k ≠ f := by
    rw [eventually_all_finset]
    intro f _
    by_cases hf : f = b
    · subst f
      exact Eventually.of_forall hne
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hf
    exact (eventually_ge_atTop i).mono fun k hk e ↦ hi ((congrFun e i).symm.trans (bits k i hk))
  obtain ⟨k, hk⟩ := avoid.exists
  apply not_branch_subset_of_not_mem hF (show g k ∉ S from fun he ↦ hk _ he rfl)
  rw [← h]
  exact fun _ hm ↦ Or.inr (mem_iUnion.mpr ⟨k, hm⟩)

end TopologyByExample.AlmostDisjointNoetherianNat
