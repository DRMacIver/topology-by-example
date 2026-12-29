/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Martin's axiom for filling posets

A family of functions `f ξ : ℕ → ℕ` for `ξ < ω₁` is *filling* if for each uncountable set of
indices there are arbitrarily large `n` such that each `v < n` is `f ξ n` for some `ξ` in the set.
A poset is filling for `f` if in any `ℵ₁` indexed conditions the indices can be chosen such that
their conditions have a common extension. *Martin's axiom for filling posets* says that some
family is filling, and that for each poset on `ω₁` which is filling for it and each family of `ℵ₁`
dense sets there is a filter which meets them.

For each relation on `ω₁` whose finite homogeneous sets can be amalgamated, we obtain a homogeneous
set meeting any `ℵ₁` dense requirements on the finite sets. In particular there is an uncountable
homogeneous set.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.FillingAxiom

/-- For each unbounded set of indices there are arbitrarily large `n` such that each `v < n` is
the value at `n` of a function with index in the set. -/
@[expose] def Fills (f : OmegaOne → ℕ → ℕ) : Prop :=
  ∀ S : Set OmegaOne, (∀ γ, ∃ ξ ∈ S, γ < ξ) → ∀ k, ∃ n, k < n ∧ ∀ v < n, ∃ ξ ∈ S, f ξ n = v

/-- The version of `Fills` for indexed conditions: the conditions used at `n` have a common
extension. Here `r ζ η` says that `ζ` is an extension of `η`. -/
@[expose] def FillsRel (f : OmegaOne → ℕ → ℕ) (r : OmegaOne → OmegaOne → Prop) : Prop :=
  ∀ W : Set (OmegaOne × OmegaOne), (∀ γ, ∃ ξ η, γ < ξ ∧ (ξ, η) ∈ W) →
    ∀ k, ∃ n, k < n ∧ ∃ ζ, ∀ v < n, ∃ ξ η, (ξ, η) ∈ W ∧ f ξ n = v ∧ r ζ η

/-- A preorder on `ω₁` in which `0` is the weakest condition. -/
structure IsPoset (r : OmegaOne → OmegaOne → Prop) : Prop where
  /-- The relation is reflexive. -/
  refl (p : OmegaOne) : r p p
  /-- The relation is transitive. -/
  trans {p q s : OmegaOne} : r p q → r q s → r p s
  /-- Each condition extends `0`. -/
  le_bot (p : OmegaOne) : r p ⊥

/-- **Martin's axiom for filling posets.** -/
@[expose] def FillingMartinAxiom : Prop :=
  ∃ f : OmegaOne → ℕ → ℕ, Fills f ∧ ∀ r, IsPoset r → FillsRel f r →
    ∀ D : OmegaOne → Set OmegaOne, (∀ γ p, ∃ q ∈ D γ, r q p) →
      ∃ H : Set OmegaOne, (∀ p ∈ H, ∀ q ∈ H, ∃ s ∈ H, r s p ∧ r s q) ∧ ∀ γ, ∃ q ∈ H, q ∈ D γ

theorem not_countable_iff {S : Set OmegaOne} : ¬ S.Countable ↔ ∀ γ, ∃ ξ ∈ S, γ < ξ := by
  refine ⟨fun h γ ↦ ?_, fun h hS ↦ ?_⟩
  · by_contra! hn
    exact h ((OmegaOne.countable_Iic γ).mono fun ξ hξ ↦ hn ξ hξ)
  · obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hS
    obtain ⟨ξ, hξ, hbξ⟩ := h b
    exact (hb hξ).not_gt hbξ

/-- A finite set of indices is homogeneous for the relation. -/
@[expose] def Free (R : OmegaOne → OmegaOne → Prop) (a : Finset OmegaOne) : Prop :=
  (a : Set OmegaOne).Pairwise R

/-- Uncountably many of any given `ℵ₁` homogeneous finite sets can be amalgamated: from finitely
many uncountable sets of indices one can choose indices such that their sets are contained in one
homogeneous finite set. -/
@[expose] def Amalgam (R : OmegaOne → OmegaOne → Prop) : Prop :=
  ∀ E₀ : Set OmegaOne, ¬ E₀.Countable → ∀ p : OmegaOne → Finset OmegaOne, (∀ ξ, Free R (p ξ)) →
    ∃ E ⊆ E₀, ¬ E.Countable ∧ ∀ (n : ℕ) (E' : ℕ → Set OmegaOne),
      (∀ v < n, E' v ⊆ E ∧ ¬ (E' v).Countable) →
        ∃ q, Free R q ∧ ∀ v < n, ∃ ξ ∈ E' v, p ξ ⊆ q

variable {R : OmegaOne → OmegaOne → Prop}

theorem exists_step (g : OmegaOne → OmegaOne) :
    ∃ e : OmegaOne → OmegaOne, ∀ η ξ, η < ξ → g (e η) ≤ e ξ := by
  have h (ξ : OmegaOne) (e : ∀ η < ξ, OmegaOne) : ∃ b, ∀ η (hη : η < ξ), g (e η hη) ≤ b := by
    have := (OmegaOne.countable_Iio ξ).to_subtype
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      (countable_range fun η : Iio ξ ↦ g (e η.val η.property))
    exact ⟨b, fun η hη ↦ hb ⟨⟨η, hη⟩, rfl⟩⟩
  choose F hF using h
  refine ⟨wellFounded_lt.fix F, fun η ξ hηξ ↦ ?_⟩
  rw [wellFounded_lt.fix_eq F ξ]
  exact hF ξ (fun η _ ↦ wellFounded_lt.fix F η) η hηξ

private theorem exists_disjoint {E : Set OmegaOne} (hE : ¬ E.Countable) :
    ∃ s ⊆ E, ∃ t ⊆ E, Disjoint s t ∧ ¬ s.Countable ∧ ¬ t.Countable := by
  obtain ⟨s, t, rfl, hst, hc⟩ := Infinite.exists_union_disjoint_cardinal_eq_of_infinite
    (s := E) fun hf ↦ hE hf.countable
  have hiff : s.Countable ↔ t.Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable, ← Cardinal.le_aleph0_iff_set_countable, hc]
  have hs : ¬ s.Countable := fun hs ↦ hE (hs.union (hiff.mp hs))
  exact ⟨s, subset_union_left, t, subset_union_right, hst, hs, fun ht ↦ hs (hiff.mpr ht)⟩

/-- Some homogeneous finite set has only extensions which can be extended by large ordinals. -/
private theorem exists_root (hA : Amalgam R) : ∃ p₀, Free R p₀ ∧
    ∀ γ q, Free R q → p₀ ⊆ q → ∃ α, γ ≤ α ∧ ∃ s, Free R s ∧ q ⊆ s ∧ α ∈ s := by
  by_contra! hno
  have hs (ξ : OmegaOne) : Free R {ξ} := by simp [Free]
  choose g q hq hξq hgq using fun ξ ↦ hno {ξ} (hs ξ)
  obtain ⟨e, he⟩ := exists_step g
  obtain ⟨E, -, hE, h⟩ := hA univ (by
    rw [not_countable_iff]
    exact fun γ ↦ ⟨_, mem_univ _, Order.lt_succ γ⟩) (fun ξ ↦ q (e ξ)) fun ξ ↦ hq _
  obtain ⟨s, hsE, t, htE, hst, hs, ht⟩ := exists_disjoint hE
  obtain ⟨a, ha, h⟩ := h 2 (fun v ↦ if v = 0 then s else t) fun v hv ↦ by
    split_ifs
    exacts [⟨hsE, hs⟩, ⟨htE, ht⟩]
  obtain ⟨ξ, hξ, hξa⟩ := h 0 (by lia)
  obtain ⟨η, hη, hηa⟩ := h 1 (by lia)
  have hξ : ξ ∈ s := by simpa using hξ
  have hη : η ∈ t := by simpa using hη
  have hmem (ζ : OmegaOne) : e ζ ∈ q (e ζ) := hξq _ (Finset.mem_singleton_self _)
  rcases (hst.ne_of_mem hξ hη).lt_or_gt with h | h
  · exact hgq _ _ (he ξ η h) a ha hξa (hηa (hmem η))
  · exact hgq _ _ (he η ξ h) a ha hηa (hξa (hmem ξ))

/-- For a relation whose finite homogeneous sets amalgamate, a homogeneous set can meet any
`ℵ₁` requirements dense below a given homogeneous finite set. -/
theorem FillingMartinAxiom.exists_meeting (h : FillingMartinAxiom) (hA : Amalgam R)
    {p₀ : Finset OmegaOne} (hp₀ : Free R p₀) (D : OmegaOne → Finset OmegaOne → Prop)
    (hd : ∀ γ p, Free R p → p₀ ⊆ p → ∃ q, Free R q ∧ p ⊆ q ∧ D γ q) :
    ∃ S : Set OmegaOne, S.Pairwise R ∧
      ∀ γ, ∃ q : Finset OmegaOne, (q : Set OmegaOne) ⊆ S ∧ D γ q := by
  classical
  obtain ⟨f, hf, hM⟩ := h
  -- an enumeration of the conditions
  obtain ⟨π, hπ0, hπf, hπs⟩ : ∃ π : OmegaOne → Finset OmegaOne, π ⊥ = p₀ ∧
      (∀ ξ, Free R (π ξ) ∧ p₀ ⊆ π ξ) ∧ ∀ q, Free R q → p₀ ⊆ q → ∃ ξ, π ξ = q := by
    have hc : Cardinal.mk (Finset OmegaOne) = Cardinal.mk OmegaOne :=
      Cardinal.mk_finset_of_infinite _
    obtain ⟨e⟩ := Cardinal.eq.mp hc
    let F (q : Finset OmegaOne) : Finset OmegaOne := if Free R q ∧ p₀ ⊆ q then q else p₀
    let s : Equiv.Perm OmegaOne := Equiv.swap ⊥ (e p₀)
    refine ⟨fun ξ ↦ F (e.symm (s ξ)), ?_, fun ξ ↦ ?_, fun q hq hpq ↦ ⟨s.symm (e q), ?_⟩⟩
    · simp [s, F]
    · by_cases h : Free R (e.symm (s ξ)) ∧ p₀ ⊆ e.symm (s ξ)
      · simpa only [F, ite_eq_left h] using h
      · simpa only [F, ite_eq_right h] using ⟨hp₀, subset_rfl⟩
    · simp [F, hq, hpq]
  have hfill : FillsRel f fun ζ η ↦ π η ⊆ π ζ := by
    intro W hW k
    let E₀ : Set OmegaOne := {ξ | ∃ η, (ξ, η) ∈ W}
    have hE₀ : ¬ E₀.Countable := not_countable_iff.mpr fun γ ↦ by
      obtain ⟨ξ, η, hξ, h⟩ := hW γ
      exact ⟨ξ, ⟨η, h⟩, hξ⟩
    choose! g hg using fun ξ (hξ : ξ ∈ E₀) ↦ hξ
    obtain ⟨E, hEE, hE, h⟩ := hA E₀ hE₀ (fun ξ ↦ π (g ξ)) fun ξ ↦ (hπf _).1
    let B (n v : ℕ) : Set OmegaOne := {ξ ∈ E | f ξ n = v}
    let E₁ : Set OmegaOne := E \ ⋃ p ∈ {p : ℕ × ℕ | (B p.1 p.2).Countable}, B p.1 p.2
    have hE₁ : ¬ E₁.Countable := fun hc ↦ hE (by
      refine (hc.union ((to_countable {p : ℕ × ℕ | (B p.1 p.2).Countable}).biUnion
        fun p hp ↦ hp)).mono fun ξ hξ ↦ ?_
      by_cases h : ξ ∈ ⋃ p ∈ {p : ℕ × ℕ | (B p.1 p.2).Countable}, B p.1 p.2
      · exact Or.inr h
      · exact Or.inl ⟨hξ, h⟩)
    obtain ⟨n, hkn, hn⟩ := hf E₁ (not_countable_iff.mp hE₁) k
    obtain ⟨q, hq, hqn⟩ := h n (B n) fun v hv ↦ ⟨sep_subset _ _, fun hc ↦ by
      obtain ⟨ξ, ⟨hξ, hξB⟩, hv⟩ := hn v hv
      exact hξB (mem_iUnion₂.mpr ⟨(n, v), hc, hξ, hv⟩)⟩
    obtain ⟨ξ₀, -, h₀⟩ := hqn 0 (by lia)
    obtain ⟨ζ, rfl⟩ := hπs q hq ((hπf _).2.trans h₀)
    refine ⟨n, hkn, ζ, fun v hv ↦ ?_⟩
    obtain ⟨ξ, hξ, hξq⟩ := hqn v hv
    exact ⟨ξ, g ξ, hg ξ (hEE hξ.1), hξ.2, hξq⟩
  have hdense (γ p : OmegaOne) : ∃ q ∈ {ζ | D γ (π ζ)}, π p ⊆ π q := by
    obtain ⟨s, hs, hps, hD⟩ := hd γ (π p) (hπf p).1 (hπf p).2
    obtain ⟨ζ, rfl⟩ := hπs s hs ((hπf p).2.trans hps)
    exact ⟨ζ, hD, hps⟩
  obtain ⟨H, hH, hHD⟩ := hM (fun ζ η ↦ π η ⊆ π ζ)
    ⟨fun _ ↦ subset_rfl, fun h h' ↦ h'.trans h, fun p ↦ hπ0 ▸ (hπf p).2⟩ hfill
    (fun γ ↦ {ζ | D γ (π ζ)}) hdense
  refine ⟨⋃ ζ ∈ H, (π ζ : Set OmegaOne), ?_, fun γ ↦ ?_⟩
  · intro α hα β hβ hne
    obtain ⟨ζ, hζ, hα⟩ := mem_iUnion₂.mp hα
    obtain ⟨η, hη, hβ⟩ := mem_iUnion₂.mp hβ
    obtain ⟨s, -, hs, hs'⟩ := hH ζ hζ η hη
    exact (hπf s).1 (hs hα) (hs' hβ) hne
  · obtain ⟨ζ, hζ, hD⟩ := hHD γ
    exact ⟨π ζ, fun _ hα ↦ mem_iUnion₂.mpr ⟨ζ, hζ, hα⟩, hD⟩

/-- Under Martin's axiom for filling posets, a relation for which finite homogeneous
sets can be amalgamated has an uncountable homogeneous set. -/
theorem FillingMartinAxiom.exists_pairwise (h : FillingMartinAxiom) (hA : Amalgam R) :
    ∃ S : Set OmegaOne, ¬ S.Countable ∧ S.Pairwise R := by
  obtain ⟨p₀, hp₀, hroot⟩ := exists_root hA
  obtain ⟨S, hs, hS⟩ := h.exists_meeting hA hp₀ (fun γ q ↦ ∃ α ∈ q, γ ≤ α) fun γ p hp hp' ↦ by
    obtain ⟨α, hα, q, hq, hpq, hαq⟩ := hroot γ p hp hp'
    exact ⟨q, hq, hpq, α, hαq, hα⟩
  refine ⟨S, not_countable_iff.mpr fun γ ↦ ?_, hs⟩
  obtain ⟨q, hq, α, hα, hγ⟩ := hS (Order.succ γ)
  exact ⟨α, hq hα, (Order.lt_succ γ).trans_le hγ⟩

/-- Finite sets of the same size form a `Δ`-system after thinning, and all but countably many of
the differences with the root are above a given ordinal. -/
private theorem exists_delta (m : ℕ) : ∀ E : Set OmegaOne, ¬ E.Countable →
    ∀ a : OmegaOne → Finset OmegaOne, (∀ ξ ∈ E, (a ξ).card = m) →
      ∃ E' ⊆ E, ¬ E'.Countable ∧ ∃ r, (∀ ξ ∈ E', r ⊆ a ξ) ∧
        ∀ γ, {ξ ∈ E' | ∃ α ∈ a ξ \ r, α ≤ γ}.Countable := by
  classical
  induction m with
  | zero =>
    intro E hE a ha
    refine ⟨E, subset_rfl, hE, ∅, fun _ _ ↦ Finset.empty_subset _, fun γ ↦ ?_⟩
    refine countable_empty.mono fun ξ ⟨hξ, α, hα, _⟩ ↦ ?_
    simp [Finset.card_eq_zero.mp (ha ξ hξ)] at hα
  | succ m ih =>
    intro E hE a ha
    by_cases h : ∀ γ, {ξ ∈ E | ∃ α ∈ a ξ, α ≤ γ}.Countable
    · exact ⟨E, subset_rfl, hE, ∅, fun _ _ ↦ Finset.empty_subset _, by simpa using h⟩
    push Not at h
    obtain ⟨γ, hγ⟩ := h
    obtain ⟨β, hβ⟩ : ∃ β, ¬ {ξ ∈ E | β ∈ a ξ}.Countable := by
      by_contra! hc
      refine hγ (((OmegaOne.countable_Iic γ).biUnion fun β _ ↦ hc β).mono ?_)
      rintro ξ ⟨hξ, α, hα, hαγ⟩
      exact mem_iUnion₂.mpr ⟨α, hαγ, hξ, hα⟩
    obtain ⟨E', hE', hc, r, hr, h⟩ := ih _ hβ (fun ξ ↦ (a ξ).erase β) fun ξ hξ ↦ by
      rw [Finset.card_erase_of_mem hξ.2, ha ξ hξ.1, Nat.add_sub_cancel]
    refine ⟨E', hE'.trans (sep_subset _ _), hc, insert β r, fun ξ hξ ↦ ?_, fun γ ↦ ?_⟩
    · exact Finset.insert_subset (hE' hξ).2 ((hr ξ hξ).trans (Finset.erase_subset _ _))
    · refine (h γ).mono ?_
      rintro ξ ⟨hξ, α, hα, hαγ⟩
      refine ⟨hξ, α, ?_, hαγ⟩
      simp only [Finset.mem_sdiff, Finset.mem_insert, not_or, Finset.mem_erase] at hα ⊢
      exact ⟨⟨hα.2.1, hα.1⟩, hα.2.2⟩

/-- To amalgamate finite homogeneous sets it is enough to amalgamate finite sequences of the same
length which are eventually above each ordinal. -/
theorem amalgam_of_petals (hR : ∀ α β, R α β → R β α)
    (h : ∀ (m : ℕ) (a : OmegaOne → Fin m → OmegaOne) (n : ℕ) (E : ℕ → Set OmegaOne),
      (∀ v < n, ¬ (E v).Countable ∧ ∀ γ, {ξ ∈ E v | ∃ j, a ξ j ≤ γ}.Countable) →
        ∃ ξ : ℕ → OmegaOne, (∀ v < n, ξ v ∈ E v) ∧
          ∀ v w, v < w → w < n → ∀ i j, R (a (ξ v) i) (a (ξ w) j)) : Amalgam R := by
  classical
  intro E₀ hE₀ p hp
  obtain ⟨E₁, hE₁, hc₁, m, hm⟩ : ∃ E₁ ⊆ E₀, ¬ E₁.Countable ∧ ∃ m, ∀ ξ ∈ E₁, (p ξ).card = m := by
    by_contra! hn
    have hm (m : ℕ) : {ξ ∈ E₀ | (p ξ).card = m}.Countable := by
      by_contra hc
      obtain ⟨ξ, hξ, hne⟩ := hn _ (sep_subset _ _) hc m
      exact hne hξ.2
    refine hE₀ ((countable_iUnion hm).mono fun ξ hξ ↦ ?_)
    exact mem_iUnion.mpr ⟨(p ξ).card, hξ, rfl⟩
  obtain ⟨E, hE, hc, r, hr, hγ⟩ := exists_delta m E₁ hc₁ p hm
  have hcard (ξ : OmegaOne) (hξ : ξ ∈ E) : (p ξ \ r).card = m - r.card := by
    rw [Finset.card_sdiff_of_subset (hr ξ hξ), hm ξ (hE hξ)]
  let a (ξ : OmegaOne) (j : Fin (m - r.card)) : OmegaOne :=
    if hξ : ξ ∈ E then (p ξ \ r).orderEmbOfFin (hcard ξ hξ) j else ⊥
  have ha {ξ : OmegaOne} (hξ : ξ ∈ E) (α : OmegaOne) : α ∈ p ξ \ r ↔ ∃ j, a ξ j = α := by
    have h : range ((p ξ \ r).orderEmbOfFin (hcard ξ hξ)) = ↑(p ξ \ r) :=
      Finset.range_orderEmbOfFin _ _
    rw [← Finset.mem_coe, ← h]
    simp only [a, hξ, ↓reduceDIte, mem_range]
  refine ⟨E, hE.trans hE₁, hc, fun n E' hE' ↦ ?_⟩
  obtain ⟨ξ, hξ, hR'⟩ := h _ a n E' fun v hv ↦ ⟨(hE' v hv).2, fun γ ↦ (hγ γ).mono (by
    rintro ξ ⟨hξ, j, hj⟩
    exact ⟨(hE' v hv).1 hξ, _, (ha ((hE' v hv).1 hξ) _).mpr ⟨j, rfl⟩, hj⟩)⟩
  refine ⟨(Finset.range n).biUnion fun v ↦ p (ξ v), ?_, fun v hv ↦ ⟨ξ v, hξ v hv,
    Finset.subset_biUnion_of_mem (fun v ↦ p (ξ v)) (Finset.mem_range.mpr hv)⟩⟩
  intro α hα β hβ hne
  simp only [Finset.coe_biUnion, Finset.coe_range, mem_iUnion, Finset.mem_coe, mem_Iio,
    exists_prop] at hα hβ
  obtain ⟨v, hv, hα⟩ := hα
  obtain ⟨w, hw, hβ⟩ := hβ
  have hvE := (hE' v hv).1 (hξ v hv)
  have hwE := (hE' w hw).1 (hξ w hw)
  by_cases hαr : α ∈ r
  · exact hp _ (hr _ hwE hαr) hβ hne
  by_cases hβr : β ∈ r
  · exact hp _ hα (hr _ hvE hβr) hne
  obtain ⟨i, rfl⟩ := (ha hvE α).mp (Finset.mem_sdiff.mpr ⟨hα, hαr⟩)
  obtain ⟨j, rfl⟩ := (ha hwE β).mp (Finset.mem_sdiff.mpr ⟨hβ, hβr⟩)
  rcases lt_trichotomy v w with h | rfl | h
  · exact hR' v w h hw i j
  · exact hp _ hα hβ hne
  · exact hR _ _ (hR' w v h hv j i)

end TopologyByExample.FillingAxiom
