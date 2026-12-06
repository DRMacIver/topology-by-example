/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.a_r_meagre_criterion: when an F_σ set given by a representation, and when a set A_r, is meagre

The item makes two claims about the Baire space `ℕ → ℕ`. First, for an F_σ set `A = ⋃_m ⋂_n (ω^ω \ O_{s(n,m)})`
given by a representation `s`, the set `A` is meagre if and only if, for each `m`, the union `⋃_n O_{s(n,m)}` is
open and dense. Second, for a real `r` the set `A_r` is meagre if and only if every finite sequence `s` is
compatible (one an initial segment of the other) with some `η_r(n,m)`, for each `m`. The second claim is the
first applied to the representation `η_r`. Both are stated as separate theorems. The notions used are the
glossary's `fSigmaSet`, `IsBaireMeagre`, `IsBaireOpen`, `baireBasicOpen`, `IsDenseSet`, `etaCode` and `aSet`.
The codes `h₁` and `h₂` are the fixed bijections of the coding, taken as arguments as the glossary requires.
The book's `s ⊆ t` for finite sequences is the initial-segment relation `s <+: t`.

No hypothesis is added and no glossary notion used here drops a condition the item relies on. The item's
proof is omitted in the book as obvious, and the statements do not rely on any Cited or Related Result.

Not formalized: none. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Two finite sequences that both initially segment the same function are compatible: one is an initial
segment of the other. Compare the two by length and read off the common values. -/
private lemma compat_of_common (a b : List ℕ) (g : ℕ → ℕ) (ha : InitialSegmentOf a g)
    (hb : InitialSegmentOf b g) : a <+: b ∨ b <+: a := by
  have key : ∀ x y : List ℕ, InitialSegmentOf x g → InitialSegmentOf y g → x.length ≤ y.length →
      x <+: y := by
    intro x y hx hy hle
    rw [List.prefix_iff_eq_take]
    apply List.ext_getElem
    · rw [List.length_take]
      omega
    · intro i h1 h2
      simp only [List.getElem_take]
      have e : x.getD i 0 = y.getD i 0 :=
        (hx i h1).symm.trans (hy i (lt_of_lt_of_le h1 hle))
      rwa [List.getD_eq_getElem _ _ h1, List.getD_eq_getElem _ _ (lt_of_lt_of_le h1 hle)] at e
  rcases le_total a.length b.length with h | h
  · exact Or.inl (key a b ha hb h)
  · exact Or.inr (key b a hb ha h)

/-- Every basic open set `O_s` is nonempty: the function that reads `s` and then takes the value `0`
extends `s`. -/
private lemma baireBasicOpen_nonempty (s : List ℕ) : (baireBasicOpen s).Nonempty :=
  ⟨fun i => s.getD i 0, fun _ _ => rfl⟩

/-- A union of basic open sets along a sequence of finite sequences is open in the book's sense. -/
private lemma isBaireOpen_etaUnion (t : ℕ → List ℕ) : IsBaireOpen (⋃ n, baireBasicOpen (t n)) :=
  ⟨Set.range t, by rw [Set.biUnion_range]⟩

/-- The union of the basic open sets along a sequence `t` is dense exactly when every finite sequence is
compatible with some `t n`. -/
private lemma isDenseSet_etaUnion_iff (t : ℕ → List ℕ) :
    IsDenseSet (⋃ n, baireBasicOpen (t n)) ↔ ∀ s : List ℕ, ∃ n : ℕ, (s <+: t n ∨ t n <+: s) := by
  constructor
  · intro hd s
    obtain ⟨g, hgU, hgO⟩ := hd (baireBasicOpen s) (isOpen_baireBasicOpen s) (baireBasicOpen_nonempty s)
    obtain ⟨n, hn⟩ := Set.mem_iUnion.1 hgU
    exact ⟨n, compat_of_common s (t n) g ((mem_baireBasicOpen_iff _ _).1 hgO)
      ((mem_baireBasicOpen_iff _ _).1 hn)⟩
  · intro h O hO hne
    obtain ⟨f, hf⟩ := hne
    obtain ⟨𝒮, hEq⟩ := (isBaireOpen_iff_isOpen O).2 hO
    have hf' := hf
    rw [hEq] at hf'
    obtain ⟨s, hs𝒮, hfs⟩ := Set.mem_iUnion₂.1 hf'
    have hsO : baireBasicOpen s ⊆ O := by
      intro g hg
      rw [hEq]
      exact Set.mem_biUnion hs𝒮 hg
    obtain ⟨n, hn⟩ := h s
    rcases hn with hsn | hns
    · obtain ⟨w, hw⟩ := baireBasicOpen_nonempty (t n)
      exact ⟨w, Set.mem_iUnion.2 ⟨n, hw⟩, hsO (baireBasicOpen_subset_of_prefix hsn hw)⟩
    · exact ⟨f, Set.mem_iUnion.2 ⟨n, baireBasicOpen_subset_of_prefix hns hfs⟩, hsO hfs⟩

/-- Halbeisen 22.S.a_r_meagre_criterion. Given a representation `s` of an F_σ set, that set is meagre precisely
when, for every `m`, the union over `n` of the basic open sets `O_{s(n,m)}` is an open dense subset of the Baire
space. -/
theorem fSigmaSet_isBaireMeagre_iff (s : ℕ → ℕ → List ℕ) :
    IsBaireMeagre (fSigmaSet s) ↔
      ∀ m : ℕ, IsBaireOpen (⋃ n : ℕ, baireBasicOpen (s n m)) ∧
        IsDenseSet (⋃ n : ℕ, baireBasicOpen (s n m)) := by
  rw [isBaireMeagre_iff_isMeagreSet, isMeagreSet_iff]
  simp only [isBaireOpen_iff_isOpen, isDenseSet_iff]
  constructor
  · intro hA m
    have hsub : (⋃ n : ℕ, baireBasicOpen (s n m))ᶜ ⊆ fSigmaSet s := by
      intro x hx
      simp only [fSigmaSet, Set.mem_iUnion, Set.mem_iInter, Set.mem_compl_iff]
      exact ⟨m, fun n hn => hx (Set.mem_iUnion.2 ⟨n, hn⟩)⟩
    have hmeagre := IsMeagre.mono hsub hA
    have hint : interior (⋃ n : ℕ, baireBasicOpen (s n m))ᶜ = ∅ := by
      by_contra hne
      exact not_isMeagre_of_isOpen isOpen_interior (Set.ne_empty_iff_nonempty.1 hne)
        (IsMeagre.mono interior_subset hmeagre)
    refine ⟨isOpen_iUnion fun n => isOpen_baireBasicOpen (s n m), ?_⟩
    simpa using interior_eq_empty_iff_dense_compl.1 hint
  · intro h
    have heq : fSigmaSet s = ⋃ m, (⋃ n : ℕ, baireBasicOpen (s n m))ᶜ := by
      simp only [fSigmaSet, Set.compl_iUnion]
    rw [heq]
    refine isMeagre_iUnion fun m => ?_
    obtain ⟨hop, hd⟩ := h m
    apply IsNowhereDense.isMeagre
    unfold IsNowhereDense
    rw [hop.isClosed_compl.closure_eq]
    exact interior_eq_empty_iff_dense_compl.2 (by simpa using hd)

/-- Halbeisen 22.S.a_r_meagre_criterion. For a real `r`, the set `A_r` is meagre if and only if, for every
finite sequence `s` and every `m`, some `n` makes `s` and `η_r(n,m)` compatible: one is an initial segment of
the other. -/
theorem aSet_isBaireMeagre_iff (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) (r : ℕ → ℕ) :
    IsBaireMeagre (aSet h₁ h₂ r) ↔
      ∀ s : List ℕ, ∀ m : ℕ, ∃ n : ℕ,
        (s <+: etaCode h₁ h₂ r (n, m) ∨ etaCode h₁ h₂ r (n, m) <+: s) := by
  rw [aSet_eq_fSigmaSet, fSigmaSet_isBaireMeagre_iff]
  constructor
  · intro h s m
    exact (isDenseSet_etaUnion_iff (fun n => etaCode h₁ h₂ r (n, m))).1 (h m).2 s
  · intro h m
    exact ⟨isBaireOpen_etaUnion (fun n => etaCode h₁ h₂ r (n, m)),
      (isDenseSet_etaUnion_iff (fun n => etaCode h₁ h₂ r (n, m))).2 (fun s => h s m)⟩

end Halbeisen
