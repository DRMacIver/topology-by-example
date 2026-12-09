/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.Basic

/-!
# Escaping fewer than `𝔡` bounds on a Miller tree

Let `q` be a Miller tree and let `H i` (for `i` in an index set of size less than the dominating
number `𝔡`) assign a natural number to each node. We find one function `G` on nodes such that
every branch which, from some point on, takes values below `H i` at all of its splitting
positions, also takes values below `G` at infinitely many splitting positions. Pruning the values
below `G` then gives a Miller subtree all of whose branches escape every `H i` infinitely often.

The proof bounds, for a node `t` and an index `i`, the finitely many nodes of a given length that
extend `t` and respect the bound `H i` beyond `t`, and chooses `G` along a function that is not
dominated by any of these countably-many-times-fewer-than-`𝔡` bounds.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0201

theorem aleph0_lt_dominatingNumber : ℵ₀ < dominatingNumber :=
  aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber

/-- A countable union of families of size less than `𝔡` has size less than `𝔡`. -/
theorem mk_list_prod_lt_dominating {ι : Type} (hι : #ι < dominatingNumber) :
    #(List ℕ × ι) < dominatingNumber := by
  rw [mk_prod, lift_id, lift_id, mk_list_eq_aleph0]
  exact mul_lt_of_lt aleph0_lt_dominatingNumber.le aleph0_lt_dominatingNumber hι

/-- The nodes extending `t` that respect the bound `H` at the splitting nodes beyond `t`. -/
def capNodes (q : Set (List ℕ)) (H : List ℕ → ℕ) (t : List ℕ) : Set (List ℕ) :=
  {s | s ∈ q ∧ t <+: s ∧ ∀ u k, t <+: u → u ++ [k] <+: s → u ∈ Split q → k < H u}

theorem capNodes_level_finite {q : Set (List ℕ)} (hq : IsTree q) (H : List ℕ → ℕ)
    (t : List ℕ) (ℓ : ℕ) : {s | s ∈ capNodes q H t ∧ s.length = ℓ}.Finite := by
  classical
  induction ℓ with
  | zero =>
    refine (finite_singleton ([] : List ℕ)).subset ?_
    rintro s ⟨-, hs⟩
    simpa using hs
  | succ ℓ ih =>
    let K : List ℕ → Set ℕ := fun s' =>
      if s' ∈ Split q then Iio (H s') else succSet q s'
    have hK : ∀ s' ∈ {s | s ∈ capNodes q H t ∧ s.length = ℓ}, (K s').Finite := by
      intro s' hs'
      by_cases h : s' ∈ Split q
      · simp only [K, h, ↓reduceIte]
        exact finite_Iio _
      · simp only [K, h, ↓reduceIte]
        by_contra hinf
        exact h ⟨hs'.1.1, hinf⟩
    refine ((finite_singleton t).union
      (ih.biUnion fun s' hs' => (hK s' hs').image fun k => s' ++ [k])).subset ?_
    rintro s ⟨⟨hsq, hts, hcap⟩, hlen⟩
    obtain ⟨s', k, rfl⟩ : ∃ s' k, s = s' ++ [k] := by
      rcases List.eq_nil_or_concat s with h | ⟨L, b, h⟩
      · subst h; simp at hlen
      · exact ⟨L, b, by simpa using h⟩
    by_cases hts' : t <+: s'
    · right
      have hs'len : s'.length = ℓ := by simpa using hlen
      refine mem_iUnion₂.2 ⟨s', ⟨⟨hq.2 _ _ hsq, hts', fun u j htu hu hus =>
        hcap u j htu (hu.trans (List.prefix_append _ _)) hus⟩, hs'len⟩, k, ?_, rfl⟩
      by_cases h : s' ∈ Split q
      · simp only [K, h, ↓reduceIte]
        exact hcap s' k hts' (List.prefix_refl _) h
      · simp only [K, h, ↓reduceIte]
        exact hsq
    · left
      rcases List.prefix_concat_iff.mp hts with h | h
      · exact h.symm
      · exact absurd h hts'

/-- **Lemma 22 (Guzmán), main step.** Fewer than `𝔡` bounds on the nodes of a Miller tree are
all caught by a single bound `G`. -/
theorem exists_catching_bound {q : Set (List ℕ)} (hq : IsMiller q) {ι : Type}
    (H : ι → List ℕ → ℕ) (hι : #ι < dominatingNumber) :
    ∃ G : List ℕ → ℕ, ∀ f, IsBranch q f → ∀ i,
      (∀ᶠ n in atTop, pre f n ∈ Split q → f n < H i (pre f n)) →
      ∃ᶠ n in atTop, pre f n ∈ Split q ∧ f n < G (pre f n) := by
  classical
  -- a minimal splitting extension of each node
  have hns : ∀ u, ∃ s, u ∈ q → (s ∈ Split q ∧ u <+: s ∧
      ∀ v, u <+: v → v <+: s → v ≠ s → v ∉ Split q) := by
    intro u
    by_cases hu : u ∈ q
    · obtain ⟨s, h⟩ := hq.exists_min_split hu
      exact ⟨s, fun _ => h⟩
    · exact ⟨u, fun h => absurd h hu⟩
  choose ns hns using hns
  let φ : List ℕ × ι → ℕ → ℕ := fun p ℓ =>
    (capNodes_level_finite hq.tree (H p.2) p.1 ℓ).toFinset.sup (fun s => H p.2 (ns s) + 1)
  have hF : #(range φ) < dominatingNumber :=
    mk_range_le.trans_lt (mk_list_prod_lt_dominating hι)
  obtain ⟨G', hG'⟩ := exists_not_dominated_of_cardinal_lt hF
  refine ⟨fun s => (Finset.range (s.length + 1)).sup G', ?_⟩
  intro f hf i hev
  obtain ⟨N, hN⟩ := eventually_atTop.1 hev
  set t := pre f N with ht
  have hcap : ∀ ℓ, N ≤ ℓ → pre f ℓ ∈ capNodes q (H i) t := by
    intro ℓ hℓ
    refine ⟨hf ℓ, pre_prefix f hℓ, fun u k htu hu hus => ?_⟩
    obtain ⟨hu1, hu2⟩ := append_singleton_prefix_pre hu
    have hNu : N ≤ u.length := by simpa [ht] using htu.length_le
    have := hN u.length hNu (hu1 ▸ hus)
    rw [hu2, ← hu1] at *
    exact this
  have hfreq : ∃ᶠ ℓ in atTop, φ (t, i) ℓ < G' ℓ := by
    have := hG' (φ (t, i)) ⟨_, rfl⟩
    rw [Filter.EventuallyLE, Filter.not_eventually] at this
    exact this.mono fun ℓ h => not_le.mp h
  rw [Filter.frequently_atTop] at hfreq ⊢
  intro a
  obtain ⟨ℓ, hℓ, hlt⟩ := hfreq (max a N)
  set u := pre f ℓ with hu
  have huq : u ∈ q := hf ℓ
  obtain ⟨hsplit, hus, hmin⟩ := hns u huq
  have hpre := hq.pre_eq_of_min_split hf hus hsplit.1 hmin (by simp [hu])
  refine ⟨(ns u).length, ?_, ?_, ?_⟩
  · have := hus.length_le
    have h2 := le_max_left a N
    have h3 : u.length = ℓ := by rw [hu]; exact pre_length f ℓ
    omega
  · rw [hpre]; exact hsplit
  · have hlen : ℓ ≤ (ns u).length := by
      have := hus.length_le
      simpa [hu] using this
    have h1 : f (ns u).length < H i (pre f (ns u).length) :=
      hN _ (by have := le_max_right a N; omega) (by rw [hpre]; exact hsplit)
    have h2 : H i (ns u) + 1 ≤ φ (t, i) ℓ := by
      refine Finset.le_sup (f := fun s => H i (ns s) + 1) ?_
      rw [Finite.mem_toFinset]
      exact ⟨hcap ℓ (by have := le_max_right a N; omega), by simp [hu]⟩
    have h3 : G' ℓ ≤ (Finset.range ((ns u).length + 1)).sup G' :=
      Finset.le_sup (Finset.mem_range.2 (by omega))
    rw [hpre] at h1 ⊢
    beta_reduce
    omega

/-- **Lemma 22 (Guzmán).** For fewer than `𝔡` bounds `H i` on a Miller tree `q` there is a Miller
subtree, obtained by pruning splitting successors, every branch of which exceeds each `H i` at
infinitely many splitting positions. -/
theorem exists_escaping_subtree {q : Set (List ℕ)} (hq : IsMiller q) {ι : Type}
    (H : ι → List ℕ → ℕ) (hι : #ι < dominatingNumber) :
    ∃ G : List ℕ → ℕ, ∀ f, IsBranch (prune q fun s k => G s ≤ k) f → ∀ i,
      ∃ᶠ n in atTop, pre f n ∈ Split q ∧ H i (pre f n) ≤ f n := by
  obtain ⟨G, hG⟩ := exists_catching_bound hq H hι
  refine ⟨G, fun f hf i => ?_⟩
  obtain ⟨hfq, hfG⟩ := isBranch_prune_iff.1 hf
  by_contra hcon
  rw [Filter.not_frequently] at hcon
  have hev : ∀ᶠ n in atTop, pre f n ∈ Split q → f n < H i (pre f n) :=
    hcon.mono fun n hn hs => not_le.mp fun h => hn ⟨hs, h⟩
  have := hG f hfq i hev
  obtain ⟨n, hs, hlt⟩ := this.exists
  exact absurd (hfG n hs) (not_le.mpr hlt)

/-- The pruning used in Lemma 22 keeps a Miller tree. -/
theorem prune_ge_isMiller {q : Set (List ℕ)} (hq : IsMiller q) (G : List ℕ → ℕ) :
    IsMiller (prune q fun s k => G s ≤ k) := by
  refine prune_isMiller hq fun s hs => ?_
  have : {k | k ∈ succSet q s ∧ G s ≤ k} = succSet q s \ Iio (G s) := by
    ext k; simp [not_lt]
  rw [this]
  exact hs.2.sdiff (finite_Iio _)

end TopologyByExample.OpenProblems.Solutions.TbeOp0201
