/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Reduction
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Order.Interval.Finset.Nat

/-!
# The combinatorics of irreducible sets of tops, and the two sober dcpos

For a set `Z` of tops satisfying `IrrZ σ` and catcher-free for `σ`:

* the levels of `Z` are unbounded (`levels_unbounded`): at a highest level, every top would be
  approximated by one-letter extensions of its word inside its block, and two such extensions
  split `Z`;
* some level of `Z` meets infinitely many blocks (`exists_level_blocks_infinite`): otherwise
  cutting `Z` at a level with infinitely many tops splits it.

The first sober dcpo `P₁` has a chain picking one top per level; the second, `P₂`, has a chain
picking one top per block at a fixed level. These facts make both sober.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set BElt TopologyByExample.OpenProblems.QagtPartQ3

variable {I : Type} {σ : I → ℕ → ℕ × ℕ}

/-- An infinite set of natural numbers is unbounded. -/
theorem unbounded_of_infinite {S : Set ℕ} (h : S.Infinite) : ∀ N, ∃ n ∈ S, N ≤ n := by
  intro N
  by_contra hc
  push Not at hc
  exact h ((Set.finite_Iio N).subset fun n hn ↦ hc n hn)

/-- The levels of an irreducible catcher-free set of tops are unbounded. -/
theorem levels_unbounded {Z : Set (ℕ × ℕ)} (hZ : IrrZ σ Z) (hcf : CatcherFree σ Z) :
    ∀ N, ∃ t ∈ Z, N ≤ t.2 := by
  by_contra hc
  push Not at hc
  obtain ⟨N, hN⟩ := hc
  have hbdd : BddAbove (Prod.snd '' Z) := ⟨N, by rintro _ ⟨t, ht, rfl⟩; exact (hN t ht).le⟩
  obtain ⟨ns, ⟨t0, ht0, rfl⟩, hmax⟩ :=
    hbdd.exists_isGreatest_of_nonempty (hZ.1.image Prod.snd)
  have hlev : ∀ t ∈ Z, t.2 ≤ t0.2 := fun t ht ↦ hmax ⟨t, ht, rfl⟩
  obtain ⟨m0, n0⟩ := t0
  simp only at hlev
  rcases (hZ.2.2.1 _ ht0).cases with ⟨b, hb⟩ | ⟨a, ha⟩ | ⟨a, b, s, hs, hsk⟩
  · obtain ⟨w, -, hw⟩ := hb 0
    have := hlev _ hw.1
    simp at this
  · obtain ⟨k, -, hk⟩ := ha 0
    have := hlev _ hk.1
    simp at this
  obtain ⟨k1, -, hk1⟩ := hsk 0
  obtain ⟨k2, hk2, hk2'⟩ := hsk (k1 + 1)
  have hk12 : k1 ≠ k2 := by omega
  set S1 : Set (ℕ × ℕ) := {t | ∃ w, t = (code a b w, n0) ∧ (s.snoc k1).Pre w} with hS1
  have hZ1 : ApproxClosed {t | t ∈ Z ∧ (t.2 ≠ n0 ∨ t ∈ S1)} := by
    rintro ⟨m, n⟩ h
    have htZ : (m, n) ∈ Z := hZ.2.1 _ (h.mono fun t ht ↦ ht.1)
    refine ⟨htZ, ?_⟩
    by_contra hcon
    push Not at hcon
    obtain ⟨hn, hnS⟩ := hcon
    simp only at hn
    subst hn
    rcases h.cases with ⟨b', hb'⟩ | ⟨a', ha'⟩ | ⟨a', b', s', hs', hsk'⟩
    · obtain ⟨w, -, hw⟩ := hb' 0
      have := hlev _ hw.1
      simp at this
    · obtain ⟨k, -, hk⟩ := ha' 0
      have := hlev _ hk.1
      simp at this
    · have mem : ∀ K, ∃ k, K ≤ k ∧ (s.snoc k1).Pre (s'.snoc k) ∧ a' = a ∧ b' = b := by
        intro K
        obtain ⟨k, hk, hkZ, hkS⟩ := hsk' K
        rcases hkS with h1 | ⟨w, hw, hpre⟩
        · exact absurd rfl h1
        · obtain ⟨rfl, rfl, rfl⟩ := code_inj (congrArg Prod.fst hw)
          exact ⟨k, hk, hpre, rfl, rfl⟩
      obtain ⟨j1, -, hj1, rfl, rfl⟩ := mem 0
      obtain ⟨j2, hj2, hj2', -⟩ := mem (j1 + 1)
      have hpre := Word.pre_of_pre_snoc_snoc (show j1 ≠ j2 by omega) hj1 hj2'
      exact hnS ⟨s', by rw [hs'], hpre⟩
  have hZ2 : ApproxClosed (Z \ S1) := by
    rintro ⟨m, n⟩ h
    have htZ : (m, n) ∈ Z := hZ.2.1 _ (h.mono sdiff_subset)
    refine ⟨htZ, ?_⟩
    rintro ⟨w, hw, hpre⟩
    simp only [Prod.mk.injEq] at hw
    obtain ⟨rfl, rfl⟩ := hw
    rcases h.cases with ⟨b', hb'⟩ | ⟨a', ha'⟩ | ⟨a', b', s', hs', hsk'⟩
    · obtain ⟨w', -, hw'⟩ := hb' 0
      have := hlev _ hw'.1
      simp at this
    · obtain ⟨k, -, hk⟩ := ha' 0
      have := hlev _ hk.1
      simp at this
    · have e := code_inj hs'
      obtain ⟨k, -, -, hkS⟩ := hsk' 0
      rw [← e.1, ← e.2.1, ← e.2.2] at hkS
      exact hkS ⟨w.snoc k, rfl, hpre.trans (Word.pre_snoc w k)⟩
  rcases hZ.2.2.2 _ _ hZ1 hZ2 (hcf.mono fun t ht ↦ ht.1) (hcf.mono sdiff_subset)
    (fun t ht ↦ by
      by_cases htS : t ∈ S1
      · exact Or.inl ⟨ht, Or.inr htS⟩
      · exact Or.inr ⟨ht, htS⟩) with h | h
  · rcases (h hk2'.1).2 with h1 | ⟨w, hw, hpre⟩
    · exact h1 rfl
    · have := (code_inj (congrArg Prod.fst hw)).2.2
      subst this
      have h3 := hpre.eq_of_len_le (by rw [Word.len_snoc, Word.len_snoc])
      exact hk12 (snoc_injective s h3)
  · exact (h hk1.1).2 ⟨s.snoc k1, rfl, Word.Pre.refl _⟩

/-- The blocks met by `Z` at level `ℓ`. -/
def blocks (Z : Set (ℕ × ℕ)) (ℓ : ℕ) : Set (ℕ × ℕ) := {p | ∃ w, (code p.1 p.2 w, ℓ) ∈ Z}

/-- Some level of an irreducible catcher-free set of tops meets infinitely many blocks. -/
theorem exists_level_blocks_infinite (hσ : ∀ i, Function.Injective (σ i)) {Z : Set (ℕ × ℕ)}
    (hZ : IrrZ σ Z) (hcf : CatcherFree σ Z) : ∃ ℓ, (blocks Z ℓ).Infinite := by
  by_contra hc
  push Not at hc
  have hfin : ∀ ℓ, (blocks Z ℓ).Finite := hc
  have hunb := levels_unbounded hZ hcf
  obtain ⟨t, ht⟩ := hZ.1
  obtain ⟨a, b, n1, -, hinf⟩ := (hZ.2.2.1 t ht).exists_infinite
  have hLinf : {t | t ∈ Z ∧ t.2 = n1}.Infinite := by
    have : ((fun w ↦ (code a b w, n1)) '' {w : Word | (code a b w, n1) ∈ Z \ {t}}).Infinite :=
      hinf.image fun w _ w' _ h ↦ (code_inj (congrArg Prod.fst h)).2.2
    exact this.mono (by rintro _ ⟨w, hw, rfl⟩; exact ⟨hw.1, rfl⟩)
  set X1 : Set (ℕ × ℕ) := (fun p ↦ (p.1, n1 - 1)) '' blocks Z n1 ∪
    (fun p ↦ (p.2, n1 - 1)) '' blocks Z n1 with hX1
  set X2 : Set (ℕ × ℕ) := (fun p ↦ (p.1, n1)) '' blocks Z (n1 + 1) ∪
    (fun p ↦ (p.2, n1)) '' blocks Z (n1 + 1) with hX2
  have hX1f : X1.Finite := ((hfin n1).image _).union ((hfin n1).image _)
  have hX2f : X2.Finite := ((hfin (n1 + 1)).image _).union ((hfin (n1 + 1)).image _)
  have hZ1 : ApproxClosed ({t | t ∈ Z ∧ t.2 = n1} ∪ X1) := by
    rintro ⟨m, n⟩ h
    have h' := h.of_union_finite hX1f
    have htZ : (m, n) ∈ Z := hZ.2.1 _ (h'.mono fun t ht ↦ ht.1)
    rcases h'.cases with ⟨b', hb'⟩ | ⟨a', ha'⟩ | ⟨a', b', s', -, hsk'⟩
    · obtain ⟨w, -, hw, hlev⟩ := hb' 0
      simp only at hlev
      right; left
      refine ⟨(m, b'), ⟨w, hlev ▸ hw⟩, ?_⟩
      simp only [Prod.mk.injEq, true_and]
      omega
    · obtain ⟨k, -, hk, hlev⟩ := ha' 0
      simp only at hlev
      right; right
      refine ⟨(a', m), ⟨(k, []), hlev ▸ hk⟩, ?_⟩
      simp only [Prod.mk.injEq, true_and]
      omega
    · obtain ⟨k, -, -, hlev⟩ := hsk' 0
      exact Or.inl ⟨htZ, hlev⟩
  have hZ2 : ApproxClosed ({t | t ∈ Z ∧ t.2 ≠ n1} ∪ X2) := by
    rintro ⟨m, n⟩ h
    have h' := h.of_union_finite hX2f
    have htZ : (m, n) ∈ Z := hZ.2.1 _ (h'.mono fun t ht ↦ ht.1)
    by_cases hn : n = n1
    · subst hn
      rcases h'.cases with ⟨b', hb'⟩ | ⟨a', ha'⟩ | ⟨a', b', s', -, hsk'⟩
      · obtain ⟨w, -, hw, -⟩ := hb' 0
        exact Or.inr (Or.inl ⟨(m, b'), ⟨w, hw⟩, rfl⟩)
      · obtain ⟨k, -, hk, -⟩ := ha' 0
        exact Or.inr (Or.inr ⟨(a', m), ⟨(k, []), hk⟩, rfl⟩)
      · obtain ⟨k, -, -, hlev⟩ := hsk' 0
        exact absurd rfl hlev
    · exact Or.inl ⟨htZ, hn⟩
  have hc1 : CatcherFree σ ({t | t ∈ Z ∧ t.2 = n1} ∪ X1) :=
    (hcf.union_finite hσ hX1f).mono (union_subset_union_left _ fun t ht ↦ ht.1)
  have hc2 : CatcherFree σ ({t | t ∈ Z ∧ t.2 ≠ n1} ∪ X2) :=
    (hcf.union_finite hσ hX2f).mono (union_subset_union_left _ fun t ht ↦ ht.1)
  rcases hZ.2.2.2 _ _ hZ1 hZ2 hc1 hc2 (fun t ht ↦ by
      by_cases hn : t.2 = n1
      · exact Or.inl (Or.inl ⟨ht, hn⟩)
      · exact Or.inr (Or.inl ⟨ht, hn⟩)) with h | h
  · obtain ⟨t, ht, hn⟩ := hunb (n1 + 1)
    rcases h ht with ⟨-, h1⟩ | ⟨p, -, rfl⟩ | ⟨p, -, rfl⟩
    · omega
    · simp only at hn; omega
    · simp only at hn; omega
  · apply hLinf
    refine hX2f.subset fun t ht ↦ ?_
    rcases h ht.1 with ⟨-, h1⟩ | h1
    · exact absurd ht.2 h1
    · exact h1

/-! ### The two sober dcpos -/

/-- The chains of the first dcpo: one top `(g n, n)` at each level `n`. -/
def σ₁ : (ℕ → ℕ) → ℕ → ℕ × ℕ := fun g n ↦ (g n, n)

/-- The chains of the second dcpo: at the level `ℓ`, one top in the block `Nat.unpair n`. -/
def σ₂ : ℕ × (ℕ → Word) → ℕ → ℕ × ℕ :=
  fun p n ↦ (code (Nat.unpair n).1 (Nat.unpair n).2 (p.2 n), p.1)

/-- The chains of the first dcpo are injective. -/
theorem σ₁_injective (g : ℕ → ℕ) : Function.Injective (σ₁ g) := fun _ _ h ↦
  congrArg Prod.snd h

/-- The chains of the second dcpo are injective. -/
theorem σ₂_injective (p : ℕ × (ℕ → Word)) : Function.Injective (σ₂ p) := fun n n' h ↦ by
  obtain ⟨h1, h2, -⟩ := code_inj (congrArg Prod.fst h)
  rw [← Nat.pair_unpair n, ← Nat.pair_unpair n', h1, h2]

/-- The first sober dcpo. -/
abbrev P₁ : Type := Ext σ₁
/-- The second sober dcpo. -/
abbrev P₂ : Type := Ext σ₂

/-- No irreducible set of tops is catcher-free for the chains of the first dcpo. -/
theorem comb₁ : ∀ Z, IrrZ σ₁ Z → ¬ CatcherFree σ₁ Z := by
  intro Z hZ hcf
  have hunb := levels_unbounded hZ hcf
  classical
  let g : ℕ → ℕ := fun n ↦ if h : ∃ m, (m, n) ∈ Z then h.choose else 0
  apply hcf
  refine ⟨g, fun N ↦ ?_⟩
  obtain ⟨⟨m, n⟩, ht, hn⟩ := hunb N
  have hex : ∃ m, (m, n) ∈ Z := ⟨m, ht⟩
  refine ⟨n, hn, ?_⟩
  change (g n, n) ∈ Z
  simp only [g, hex, ↓reduceDIte]
  exact hex.choose_spec

/-- No irreducible set of tops is catcher-free for the chains of the second dcpo. -/
theorem comb₂ : ∀ Z, IrrZ σ₂ Z → ¬ CatcherFree σ₂ Z := by
  intro Z hZ hcf
  obtain ⟨ℓ, hinf⟩ := exists_level_blocks_infinite σ₂_injective hZ hcf
  classical
  let h : ℕ → Word := fun n ↦
    if hh : ∃ w, (code (Nat.unpair n).1 (Nat.unpair n).2 w, ℓ) ∈ Z then hh.choose else (0, [])
  have hS : {n | ∃ w, (code (Nat.unpair n).1 (Nat.unpair n).2 w, ℓ) ∈ Z}.Infinite := by
    intro hfin
    apply hinf
    refine (hfin.image Nat.unpair).subset fun p hp ↦ ⟨Nat.pair p.1 p.2, ?_, ?_⟩
    · simpa [Nat.unpair_pair, blocks] using hp
    · simp [Nat.unpair_pair]
  apply hcf
  refine ⟨(ℓ, h), fun N ↦ ?_⟩
  obtain ⟨n, hn, hNn⟩ := unbounded_of_infinite hS N
  refine ⟨n, hNn, ?_⟩
  change (code (Nat.unpair n).1 (Nat.unpair n).2 (h n), ℓ) ∈ Z
  have hn' : ∃ w, (code (Nat.unpair n).1 (Nat.unpair n).2 w, ℓ) ∈ Z := hn
  simp only [h, hn', ↓reduceDIte]
  exact hn'.choose_spec

/-- The Scott space of `P₁` is sober. -/
theorem P₁_sober : @IsSoberSpace P₁ (scottTop P₁) :=
  isSoberSpace_of_forall (Ext.principal_of_irrZ σ₁_injective comb₁)

/-- The Scott space of `P₂` is sober. -/
theorem P₂_sober : @IsSoberSpace P₂ (scottTop P₂) :=
  isSoberSpace_of_forall (Ext.principal_of_irrZ σ₂_injective comb₂)

end TopologyByExample.OpenProblems.Solutions.TbeOp0221
