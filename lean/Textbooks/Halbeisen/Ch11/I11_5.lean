/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.5: a characterisation of happy families by decreasing sequences

For a free family `E`, the item says that happiness is equivalent to the following selection property: for every
decreasing sequence `y 0 ⊇ y 1 ⊇ ⋯` of members of `E`, some function `f : ℕ → ℕ` has range in `E`, satisfies
`f 0 ∈ y 0`, and satisfies `f (n + 1) ∈ y (f n)` for every `n`. The sequence is indexed by `ℕ`, so "countable"
means countably infinite here, and the function `f` is an element of `ℕ → ℕ`. The freeness of `E` is the
hypothesis `IsFreeFamily E`, as the book states. The glossary predicate `IsHappyFamily` already includes freeness,
so the equivalence is stated with the hypothesis made explicit. The Lean statement is a single equivalence.

No degenerate-case hypothesis is added, and no reading choice is needed. The proof follows the book: the forward
direction diagonalises the family indexed by finite sets through the sequence itself, and the backward direction
takes the intersections along a finite-set index as the decreasing sequence, after trimming each one to a tail so
that the selected function is strictly increasing.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Members of a free family are infinite. -/
private theorem i11_5_infinite_of_mem {E : Set (Set ℕ)} (hE : IsFreeFamily E) {z : Set ℕ} (hz : z ∈ E) :
    z.Infinite := by
  obtain ⟨F, hF, rfl⟩ := hE
  have hz' : zᶜ ∉ F := hz
  by_contra hfin
  rw [Set.not_infinite] at hfin
  apply hz'
  apply ((isFreeFilter_iff F).1 hF).2 zᶜ
  rw [compl_compl]
  exact hfin

/-- A superset of a member of a free family is a member. -/
private theorem i11_5_mem_of_superset {E : Set (Set ℕ)} (hE : IsFreeFamily E) {x z : Set ℕ}
    (hx : x ∈ E) (hxz : x ⊆ z) : z ∈ E := by
  obtain ⟨F, -, rfl⟩ := hE
  have hx' : xᶜ ∉ F := hx
  show zᶜ ∉ F
  intro h
  exact hx' (Filter.mem_of_superset h (compl_subset_compl.2 hxz))

/-- A member of a free family stays a member after intersecting with a set with finite complement. -/
private theorem i11_5_inter_mem {E : Set (Set ℕ)} (hE : IsFreeFamily E) {z C : Set ℕ}
    (hz : z ∈ E) (hC : Cᶜ.Finite) : z ∩ C ∈ E := by
  obtain ⟨F, hF, rfl⟩ := hE
  have hz' : zᶜ ∉ F := hz
  show (z ∩ C)ᶜ ∉ F
  intro h
  have hCF : C ∈ F := ((isFreeFilter_iff F).1 hF).2 C hC
  apply hz'
  refine Filter.mem_of_superset (Filter.inter_mem h hCF) ?_
  rintro w ⟨hw1, hw2⟩
  exact fun hwz => hw1 ⟨hwz, hw2⟩

/-- The singleton `{a}` has `bar` equal to `a`. -/
private theorem i11_5_bar_singleton (a : ℕ) : bar {a} = a := by
  simp [bar]

/-- A finite set whose `bar` is at most `i` lies in the powerset of `range (i + 1)`. -/
private theorem i11_5_mem_powerset_of_bar_le {s : Finset ℕ} {i : ℕ} (h : bar s ≤ i) :
    s ∈ (Finset.range (i + 1)).powerset := by
  refine Finset.mem_powerset.2 fun a ha => Finset.mem_range.2 ?_
  have h1 : a ≤ bar s := Finset.le_sup (f := id) ha
  omega

/-- Halbeisen 11.5. For a free family `E` of subsets of `ω`, `E` is happy exactly when every decreasing
`ℕ`-indexed sequence of members of `E` admits a function `f : ℕ → ℕ` whose range lies in `E`, with `f 0` in the
first set and `f (n + 1)` in the set indexed by `f n`. -/
theorem isHappyFamily_iff_decreasing_sequence_selection {E : Set (Set ℕ)} (hE : IsFreeFamily E) :
    IsHappyFamily E ↔
      ∀ y : ℕ → Set ℕ, (∀ i, y i ∈ E) → (∀ i, y (i + 1) ⊆ y i) →
        ∃ f : ℕ → ℕ, Set.range f ∈ E ∧ f 0 ∈ y 0 ∧ ∀ n, f (n + 1) ∈ y (f n) := by
  constructor
  · -- Happy implies the selection property: diagonalise the family indexed by finite sets through `y`.
    intro hH y hyE hdec
    unfold IsHappyFamily at hH
    have hanti : Antitone y := antitone_nat_of_succ_le hdec
    have hfinf : ∀ s : Finset ℕ, ((fun s : Finset ℕ => y (bar s)) s).Infinite :=
      fun s => i11_5_infinite_of_mem hE (hyE (bar s))
    have key : ∀ w, Filter.GenerateSets (Set.range (fun s : Finset ℕ => y (bar s))) w →
        ∃ m, y m ⊆ w := by
      intro w hw
      induction hw with
      | basic hmem =>
        obtain ⟨s, rfl⟩ := hmem
        exact ⟨bar s, subset_rfl⟩
      | univ => exact ⟨0, Set.subset_univ _⟩
      | superset _ hxy ih =>
        obtain ⟨m, hm⟩ := ih
        exact ⟨m, hm.trans hxy⟩
      | inter _ _ ih₁ ih₂ =>
        obtain ⟨m, hm⟩ := ih₁
        obtain ⟨k, hk⟩ := ih₂
        refine ⟨max m k, fun a ha => ⟨hm (hanti (le_max_left m k) ha), hk (hanti (le_max_right m k) ha)⟩⟩
    have hfil : ∀ z ∈ fil (Set.range (fun s : Finset ℕ => y (bar s))), z ∈ E := by
      intro z hz
      obtain ⟨m, hm⟩ := key z hz
      exact i11_5_mem_of_superset hE (hyE m) hm
    obtain ⟨x, hxE, hdiag⟩ := hH.2 (fun s : Finset ℕ => y (bar s)) hfinf hfil
    unfold Diagonalises at hdiag
    obtain ⟨hx0, hxs⟩ := hdiag
    have hx0' : x ⊆ y (bar ∅) := hx0
    rw [bar_empty] at hx0'
    have hxinf : x.Infinite := i11_5_infinite_of_mem hE hxE
    have hrange : Set.range (incEnum x) = x := range_incEnum hxinf
    have hmono : StrictMono (incEnum x) := strictMono_incEnum hxinf
    have hmem : ∀ k, incEnum x k ∈ x := by
      intro k
      have h := Set.mem_range_self (f := incEnum x) k
      rwa [hrange] at h
    refine ⟨incEnum x, ?_, hx0' (hmem 0), ?_⟩
    · rw [hrange]
      exact hxE
    · intro n
      have hbar : bar {incEnum x n} = incEnum x n := i11_5_bar_singleton _
      have hsub := hxs {incEnum x n} (by rw [hbar]; exact hmem n)
      have hnot : incEnum x (n + 1) ∈ x \ Set.Iio (bar {incEnum x n} + 1) := by
        refine ⟨hmem (n + 1), ?_⟩
        rw [hbar]
        intro hlt
        have h1 : incEnum x (n + 1) < incEnum x n + 1 := hlt
        have h2 : incEnum x n < incEnum x (n + 1) := hmono (Nat.lt_succ_self n)
        omega
      have h3 : incEnum x (n + 1) ∈ y (bar {incEnum x n}) := hsub hnot
      rwa [hbar] at h3
  · -- The selection property implies happiness: intersect the family along finite sets and trim.
    intro hB
    unfold IsHappyFamily
    refine ⟨hE, ?_⟩
    intro f hfinf hfil
    let T : ℕ → Finset (Finset ℕ) := fun i => (Finset.range (i + 1)).powerset
    let y0 : ℕ → Set ℕ := fun i => ⋂ s ∈ T i, f s
    let y : ℕ → Set ℕ := fun i => y0 i ∩ Set.Ioi i
    have hfmem : ∀ s, f s ∈ fil (Set.range f) := fun s =>
      Filter.GenerateSets.basic (Set.mem_range_self s)
    have hy0mem : ∀ i, y0 i ∈ fil (Set.range f) := fun i =>
      (Filter.biInter_finset_mem (T i)).2 fun s _ => hfmem s
    have hyE : ∀ i, y i ∈ E := by
      intro i
      refine i11_5_inter_mem hE (hfil _ (hy0mem i)) ?_
      rw [Set.compl_Ioi]
      exact Set.finite_Iic i
    have hTmono : ∀ i, T i ⊆ T (i + 1) := by
      intro i s hs
      exact Finset.mem_powerset.2 ((Finset.mem_powerset.1 hs).trans
        (Finset.range_subset_range.2 (by omega)))
    have hdec : ∀ i, y (i + 1) ⊆ y i := by
      intro i a ha
      refine ⟨Set.mem_iInter₂.2 fun s hs => Set.mem_iInter₂.1 ha.1 s (hTmono i hs), ?_⟩
      exact lt_trans (Nat.lt_succ_self i) ha.2
    have hanti : Antitone y := antitone_nat_of_succ_le hdec
    obtain ⟨g, hgE, hg0, hgs⟩ := hB y hyE hdec
    have hgmono : StrictMono g := strictMono_nat_of_lt_succ fun n => (hgs n).2
    have hyle : ∀ i, y i ⊆ f ∅ := by
      intro i a ha
      exact Set.mem_iInter₂.1 ha.1 ∅ (Finset.empty_mem_powerset _)
    have hchain : ∀ n j, g (n + 1 + j) ∈ y (g n) := by
      intro n j
      induction j with
      | zero => exact hgs n
      | succ j ih =>
        have hle : g n ≤ g (n + 1 + j) := hgmono.monotone (by omega)
        have hsub : y (g (n + 1 + j)) ⊆ y (g n) := hanti hle
        show g (n + 1 + j + 1) ∈ y (g n)
        exact hsub (hgs (n + 1 + j))
    refine ⟨Set.range g, hgE, ?_⟩
    unfold Diagonalises
    refine ⟨?_, ?_⟩
    · rintro _ ⟨k, rfl⟩
      rcases k with _ | n
      · exact hyle 0 hg0
      · exact hyle _ (hgs n)
    · intro s hs
      obtain ⟨n, hn⟩ := hs
      rintro z ⟨⟨k, rfl⟩, hz⟩
      have hz' : ¬ (g k < bar s + 1) := hz
      have hlt : g n < g k := by omega
      have hk : n < k := hgmono.lt_iff_lt.1 hlt
      obtain ⟨j, rfl⟩ : ∃ j, k = n + 1 + j := ⟨k - (n + 1), by omega⟩
      have hc := hchain n j
      rw [hn] at hc
      exact Set.mem_iInter₂.1 hc.1 s (i11_5_mem_powerset_of_bar_le le_rfl)

end Halbeisen
