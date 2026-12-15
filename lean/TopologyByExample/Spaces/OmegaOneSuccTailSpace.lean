/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Connected.PathConnected
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A Noetherian space with the fixed-point property that is not path connected

The space `TopologyByExample.OmegaOneSuccTailSpace`.

The points are the countable ordinals `ω₁` and an extra point `p`. A set is open when its ordinal
part is an upper set whose least element is `0` or a successor ordinal, and it contains an
ordinal if it contains `p`.

* Every subset is compact, so the space is Noetherian.
* No path leaves `p`: the preimages of the open tails `[α + 1, ω₁)` form a decreasing family of
  open subsets of the unit interval with empty intersection; second countability makes one of
  them empty, so the ordinal values of the path are bounded by some `γ`. Then the preimage of `p`
  equals that of the open set `{p} ∪ [γ + 1, ω₁)`, and `{p}` is closed.
* Every continuous self-map `f` has a fixed point. If some ordinal goes to `p`, all larger
  ordinals go to `p` too, and `f p = p` (otherwise the open preimage of the ordinals would contain
  `p`, hence ordinals). Otherwise `f` restricts to a monotone map `g` of `ω₁`. Iterate `g` from
  `0`; the supremum `λ` of the iterates satisfies `λ ≤ g λ`, and `g λ > λ` would put `λ` into the
  open preimage of `[λ + 1, ω₁)`, whose least element is a successor or `0`, so it would contain
  an iterate below `λ`, which is absurd.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample

/-- The countable ordinals with an extra point. -/
inductive OmegaOneSuccTailSpace : Type
  /-- The extra point. -/
  | p : OmegaOneSuccTailSpace
  /-- A countable ordinal. -/
  | pt (a : OmegaOne) : OmegaOneSuccTailSpace

namespace OmegaOneSuccTailSpace

/-- Open sets have an ordinal part that is an upper set with a least element that is `0` or a
successor, and contain an ordinal if they contain `p`. -/
instance instTopologicalSpace : TopologicalSpace OmegaOneSuccTailSpace where
  IsOpen U := (∀ a b, a ≤ b → pt a ∈ U → pt b ∈ U) ∧
    (∀ a, pt a ∈ U → a = ⊥ ∨ ∃ b < a, pt (succ b) ∈ U) ∧ (p ∈ U → ∃ a, pt a ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ mem_univ _,
    fun a _ ↦ if h : a = ⊥ then Or.inl h else Or.inr ⟨⊥, bot_lt_iff_ne_bot.mpr h, mem_univ _⟩,
    fun _ ↦ ⟨⊥, mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun a b hab h ↦ ⟨hU.1 a b hab h.1, hV.1 a b hab h.2⟩, fun a ha ↦ ?_, fun h ↦ ?_⟩
    · rcases hU.2.1 a ha.1 with h | ⟨b₁, hb₁, hb₁U⟩
      · exact Or.inl h
      rcases hV.2.1 a ha.2 with h | ⟨b₂, hb₂, hb₂V⟩
      · exact Or.inl h
      exact Or.inr ⟨max b₁ b₂, max_lt hb₁ hb₂,
        hU.1 _ _ (succ_mono (le_max_left b₁ b₂)) hb₁U,
        hV.1 _ _ (succ_mono (le_max_right b₁ b₂)) hb₂V⟩
    · obtain ⟨a, ha⟩ := hU.2.2 h.1
      obtain ⟨b, hb⟩ := hV.2.2 h.2
      exact ⟨max a b, hU.1 a _ (le_max_left a b) ha, hV.1 b _ (le_max_right a b) hb⟩
  isOpen_sUnion S hS := by
    refine ⟨fun a b hab ⟨U, hUS, hU⟩ ↦ ⟨U, hUS, (hS U hUS).1 a b hab hU⟩,
      fun a ⟨U, hUS, ha⟩ ↦ ?_, fun ⟨U, hUS, hU⟩ ↦ ?_⟩
    · rcases (hS U hUS).2.1 a ha with h | ⟨b, hb, hbU⟩
      · exact Or.inl h
      · exact Or.inr ⟨b, hb, U, hUS, hbU⟩
    · obtain ⟨a, ha⟩ := (hS U hUS).2.2 hU
      exact ⟨a, U, hUS, ha⟩

theorem isCompact (S : Set OmegaOneSuccTailSpace) : IsCompact S := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have h1 : ∃ t : Finset ι, ∀ a, pt a ∈ S → pt a ∈ ⋃ i ∈ t, U i := by
    by_cases hO : ∃ a, pt a ∈ S
    · let a₀ := WellFoundedLT.min {a | pt a ∈ S} hO
      have ha₀ : pt a₀ ∈ S := wellFounded_lt.min_mem {a | pt a ∈ S} hO
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ha₀)
      exact ⟨{i}, fun a ha ↦ mem_biUnion (Finset.mem_singleton_self i)
        ((hU i).1 a₀ a (WellFoundedLT.min_le (s := {a | pt a ∈ S}) ha) hi)⟩
    · exact ⟨∅, fun a ha ↦ (hO ⟨a, ha⟩).elim⟩
  have h2 : ∃ t : Finset ι, p ∈ S → p ∈ ⋃ i ∈ t, U i := by
    by_cases hp : p ∈ S
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hp)
      exact ⟨{i}, fun _ ↦ mem_biUnion (Finset.mem_singleton_self i) hi⟩
    · exact ⟨∅, fun h ↦ (hp h).elim⟩
  obtain ⟨t₁, ht₁⟩ := h1
  obtain ⟨t₂, ht₂⟩ := h2
  refine ⟨t₁ ∪ t₂, fun x hx ↦ ?_⟩
  have hsub : ∀ t : Finset ι, t ⊆ t₁ ∪ t₂ → ⋃ i ∈ t, U i ⊆ ⋃ i ∈ t₁ ∪ t₂, U i :=
    fun t ht ↦ biUnion_subset_biUnion_left fun i hi ↦ ht hi
  rcases x with _ | a
  · exact hsub t₂ Finset.subset_union_right (ht₂ hx)
  · exact hsub t₁ Finset.subset_union_left (ht₁ a hx)

instance : NoetherianSpace OmegaOneSuccTailSpace := noetherianSpace_iff_isCompact.mpr isCompact

/-- The ordinals strictly above `c`. -/
def tail (c : OmegaOne) : Set OmegaOneSuccTailSpace := {x | ∃ e, succ c ≤ e ∧ x = pt e}

theorem isOpen_tail (c : OmegaOne) : IsOpen (tail c) := by
  refine ⟨fun a b hab ⟨e, he, hae⟩ ↦ ⟨b, ?_, rfl⟩, fun a ⟨e, he, hae⟩ ↦ ?_,
    fun ⟨e, _, he⟩ ↦ absurd he (by simp)⟩
  · cases hae
    exact he.trans hab
  · cases hae
    exact Or.inr ⟨c, (lt_succ c).trans_le he, succ c, le_rfl, rfl⟩

theorem isOpen_insert_tail (c : OmegaOne) : IsOpen (insert p (tail c)) := by
  refine ⟨fun a b hab h ↦ ?_, fun a h ↦ ?_, fun _ ↦ ⟨succ c, Or.inr ⟨succ c, le_rfl, rfl⟩⟩⟩
  · rcases h with h | h
    · exact absurd h (by simp)
    · exact Or.inr ((isOpen_tail c).1 a b hab h)
  · rcases h with h | h
    · exact absurd h (by simp)
    · rcases (isOpen_tail c).2.1 a h with h' | ⟨b, hb, hbU⟩
      · exact Or.inl h'
      · exact Or.inr ⟨b, hb, Or.inr hbU⟩

theorem isOpen_compl_p : IsOpen ({p}ᶜ : Set OmegaOneSuccTailSpace) :=
  ⟨fun _ _ _ _ ↦ by simp, fun a _ ↦ if h : a = ⊥ then Or.inl h else
    Or.inr ⟨⊥, bot_lt_iff_ne_bot.mpr h, by simp⟩, fun h ↦ absurd rfl h⟩

/-- In a second countable space, an antitone `ω₁`-indexed family of open sets with empty
intersection has an empty member. -/
theorem exists_eq_empty_of_antitone (V : OmegaOne → Set unitInterval) (hV : ∀ a, IsOpen (V a))
    (hanti : Antitone V) (hempty : ∀ x, ∃ a, x ∉ V a) : ∃ c, V c = ∅ := by
  classical
  have key : ∀ B : countableBasis unitInterval,
      ∃ a, ¬ ((B : Set unitInterval).Nonempty ∧ (B : Set unitInterval) ⊆ V a) := by
    intro B
    by_cases hB : (B : Set unitInterval).Nonempty
    · obtain ⟨x, hx⟩ := hB
      obtain ⟨a, ha⟩ := hempty x
      exact ⟨a, fun h ↦ ha (h.2 hx)⟩
    · exact ⟨⊥, fun h ↦ hB h.1⟩
  choose a ha using key
  have : Countable (countableBasis unitInterval) := (countable_countableBasis _).to_subtype
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  refine ⟨c, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  obtain ⟨B, hB, hxB, hBV⟩ :=
    (isBasis_countableBasis unitInterval).exists_subset_of_mem_open hx (hV c)
  exact ha ⟨B, hB⟩ ⟨⟨x, hxB⟩, hBV.trans (hanti (hc ⟨⟨B, hB⟩, rfl⟩))⟩

/-- Every path starting at `p` stays at `p`. -/
theorem eq_p_of_continuous (γ : C(unitInterval, OmegaOneSuccTailSpace)) (h0 : γ 0 = p)
    (t : unitInterval) : γ t = p := by
  obtain ⟨c, hc⟩ := exists_eq_empty_of_antitone (fun a ↦ γ ⁻¹' tail a)
    (fun a ↦ (isOpen_tail a).preimage γ.continuous)
    (fun a b hab x ⟨e, he, hxe⟩ ↦ ⟨e, (succ_mono hab).trans he, hxe⟩)
    (fun s ↦ by
      cases hs : γ s with
      | p => exact ⟨⊥, fun ⟨e, _, he⟩ ↦ by rw [hs] at he; cases he⟩
      | pt e =>
        refine ⟨e, fun ⟨e', he', hee'⟩ ↦ ?_⟩
        rw [hs] at hee'
        cases hee'
        exact absurd he' (not_le.mpr (lt_succ e)))
  have hpre : γ ⁻¹' {p} = γ ⁻¹' insert p (tail c) := by
    ext s
    refine ⟨fun h ↦ Or.inl h, fun h ↦ ?_⟩
    rcases h with h | h
    · exact h
    · exact absurd (show s ∈ γ ⁻¹' tail c from h) (by rw [hc]; exact notMem_empty s)
  have hclosed : IsClosed ({p} : Set OmegaOneSuccTailSpace) := ⟨isOpen_compl_p⟩
  have hclopen : IsClopen (γ ⁻¹' {p}) :=
    ⟨hclosed.preimage γ.continuous, hpre ▸ (isOpen_insert_tail c).preimage γ.continuous⟩
  have := hclopen.eq_univ ⟨0, h0⟩
  exact (this ▸ mem_univ t : t ∈ γ ⁻¹' {p})

theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace OmegaOneSuccTailSpace := by
  intro h
  obtain ⟨γ⟩ := h.joined p (pt ⊥)
  have := eq_p_of_continuous γ.toContinuousMap γ.source 1
  rw [Path.coe_toContinuousMap, γ.target] at this
  cases this

theorem fixedPointProperty : FixedPointProperty OmegaOneSuccTailSpace := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases h : ∃ a, f (pt a) = p
  · obtain ⟨a, ha⟩ := h
    refine ⟨p, ?_⟩
    have hup : ∀ b, a ≤ b → f (pt b) = p := by
      intro b hab
      cases hfb : f (pt b) with
      | p => rfl
      | pt d =>
        have hO := (isOpen_insert_tail d).preimage hf
        have h1 : pt a ∈ f ⁻¹' insert p (tail d) := by
          rw [mem_preimage, ha]; exact mem_insert _ _
        have h2 := hO.1 a b hab h1
        rw [mem_preimage, hfb] at h2
        rcases h2 with h2 | ⟨e, he, hde⟩
        · cases h2
        · cases hde
          exact absurd he (not_le.mpr (lt_succ d))
    cases hfp : f p with
    | p => rfl
    | pt c =>
      have hO := isOpen_compl_p.preimage hf
      obtain ⟨a', ha'⟩ := hO.2.2 (by rw [mem_preimage, hfp]; simp)
      have := hO.1 a' (max a a') (le_max_right _ _) ha'
      rw [mem_preimage, hup _ (le_max_left _ _)] at this
      exact absurd rfl this
  · push Not at h
    have hex : ∀ a, ∃ c, f (pt a) = pt c := fun a ↦ by
      cases hfa : f (pt a) with
      | p => exact absurd hfa (h a)
      | pt c => exact ⟨c, rfl⟩
    choose g hg using hex
    have hmono : Monotone g := by
      intro a b hab
      by_contra hlt
      push Not at hlt
      have hO := (isOpen_tail (g b)).preimage hf
      have h1 : pt a ∈ f ⁻¹' tail (g b) := by
        rw [mem_preimage, hg]; exact ⟨g a, succ_le_of_lt hlt, rfl⟩
      have h2 := hO.1 a b hab h1
      rw [mem_preimage, hg] at h2
      obtain ⟨e, he, hee⟩ := h2
      cases hee
      exact absurd he (not_le.mpr (lt_succ (g b)))
    let x : ℕ → OmegaOne := fun n ↦ g^[n] ⊥
    have hxs : ∀ n, x (n + 1) = g (x n) := fun n ↦ Function.iterate_succ_apply' g n ⊥
    have hxm : ∀ n, x n ≤ x (n + 1) := by
      intro n
      induction n with
      | zero => exact bot_le
      | succ n ih => rw [hxs n, hxs (n + 1)]; exact hmono ih
    have hbdd : BddAbove (range x) := OmegaOne.bddAbove_of_countable (countable_range x)
    have hle : (⨆ n, x n) ≤ g (⨆ n, x n) :=
      ciSup_le fun n ↦ (hxm n).trans ((hxs n).symm ▸ hmono (le_ciSup hbdd n))
    refine ⟨pt (⨆ n, x n), ?_⟩
    rw [hg]
    congr 1
    refine le_antisymm ?_ hle
    by_contra hgt
    push Not at hgt
    set l := ⨆ n, x n with hl
    have hO := (isOpen_tail l).preimage hf
    have hlP : pt l ∈ f ⁻¹' tail l := by
      rw [mem_preimage, hg]; exact ⟨g l, succ_le_of_lt hgt, rfl⟩
    have hexn : ∃ n, pt (x n) ∈ f ⁻¹' tail l := by
      rcases hO.2.1 l hlP with h0 | ⟨b, hb, hbU⟩
      · refine ⟨0, ?_⟩
        have : x 0 = l := by rw [h0]; rfl
        rw [this]; exact hlP
      · obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).mp hb
        exact ⟨n, hO.1 _ _ (succ_le_of_lt hn) hbU⟩
    obtain ⟨n, hn⟩ := hexn
    rw [mem_preimage, hg] at hn
    obtain ⟨e, he, hee⟩ := hn
    cases hee
    have : g (x n) ≤ l := (hxs n) ▸ le_ciSup hbdd (n + 1)
    exact absurd (he.trans this) (not_le.mpr (lt_succ l))

end OmegaOneSuccTailSpace

end TopologyByExample
