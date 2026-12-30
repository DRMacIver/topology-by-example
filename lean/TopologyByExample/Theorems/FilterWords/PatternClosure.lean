/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Layers

/-!
# Countable sets of labels closed under finite star data

Record a finite list of words, each with an integer parameter.
If a countable set of labels is assigned to each such finite
pattern, we can find a countable alphabet containing the assigned
labels of every pattern written in that alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- A countable subalphabet gives only countably many finite words. -/
theorem countable_words {D : Set ι} (h : D.Countable) : (words F D).Countable := by
  have := h.to_subtype
  let f (l : List D) : Tree F := l.map Subtype.val
  refine (countable_range f).mono fun s hs ↦ ?_
  exact ⟨List.attachWith s (fun a ↦ a ∈ D) hs,List.attachWith_map_subtype_val hs⟩

/-- A pattern consists of finitely many pairs of a centre and
an index, using only the prescribed alphabet. -/
def patterns (F : Filter ι) (D : Set ι) :=
  {p : Set (Tree F × ℕ) | p.Finite ∧ p ⊆ words F D ×ˢ univ}

/-- There are countably many patterns over a countable alphabet. -/
theorem countable_patterns {D : Set ι} (h : D.Countable) : (patterns F D).Countable :=
  countable_ofPred_finite_subset ((countable_words h).prod (countable_univ (α := ℕ)))

/-- A finite pattern in an increasing union already occurs at one stage. -/
theorem patterns_stage {A : ℕ → Set ι} (ha : Monotone A) {p : Set (Tree F × ℕ)}
    (hp : p ∈ patterns F (⋃ n, A n)) : ∃ n, p ∈ patterns F (A n) := by
  have hev : ∀ᶠ n in atTop, ∀ q ∈ p, q.1 ∈ words F (A n) := by
    refine hp.1.eventually_all.mpr fun q hq ↦ ?_
    have hf : {a | List.Mem a q.1}.Finite := List.finite_toSet q.1
    refine hf.eventually_all.mpr fun a h ↦ ?_
    obtain ⟨m,hm⟩ := mem_iUnion.mp ((hp.2 hq).1 a h)
    exact (eventually_ge_atTop m).mono fun n hn ↦ ha hn hm
  obtain ⟨n,hn⟩ := hev.exists
  exact ⟨n,hp.1,fun q hq ↦ ⟨hn q hq,mem_univ _⟩⟩

/-- A countable alphabet closed under all assigned sets of labels. -/
theorem pattern_closure (g : Set (Tree F × ℕ) → Set ι)
    (h : ∀ p : Set (Tree F × ℕ), p.Finite → (g p).Countable) :
    ∃ D : Set ι, D.Countable ∧ ∀ p ∈ patterns F D, g p ⊆ D := by
  let T (D : Set ι) := D ∪ ⋃ p ∈ patterns F D, g p
  let A : ℕ → Set ι := Nat.rec ∅ fun _ D ↦ T D
  have ha : Monotone A := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hc (n : ℕ) : (A n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih => exact ih.union ((countable_patterns ih).biUnion fun p hp ↦ h p hp.1)
  refine ⟨_,countable_iUnion hc,fun p hp ↦ ?_⟩
  obtain ⟨n,hn⟩ := patterns_stage ha hp
  exact fun a hm ↦ mem_iUnion.mpr ⟨n+1,show a ∈ T (A n) from
    Or.inr (mem_iUnion₂.mpr ⟨p,hn,hm⟩)⟩

/-- Read a word until reaching a letter outside the subalphabet. -/
theorem first_outside (D : Set ι) (x : Tree F) :
    ∃ s ∈ words F D, x ∈ star s Dᶜ := by
  suffices ∀ l : List ι, ∃ s ∈ words F D, (show Tree F from l) ∈ star s Dᶜ from this x
  intro l
  induction l with
  | nil => exact ⟨[],fun _ h ↦ (nomatch h),centre _ _⟩
  | cons a l ih =>
    obtain ⟨s,hs,he | hm⟩ := ih
    · by_cases ha : a ∈ D
      · refine ⟨a :: l,fun b hb ↦ ?_,centre _ _⟩
        rcases List.mem_cons.mp hb with rfl | h
        · exact ha
        exact hs b (he ▸ h)
      refine ⟨s,hs,Or.inr (mem_iUnion₂.mpr ⟨a,ha,?_⟩)⟩
      exact he.symm ▸ self_mem_cone (ext a (show Tree F from l))
    obtain ⟨b,hb,h⟩ := mem_iUnion₂.mp hm
    exact ⟨s,hs,Or.inr (mem_iUnion₂.mpr ⟨b,hb,cone_subset h (ext_mem_cone a _)⟩)⟩

end TopologyByExample.FilterTree
