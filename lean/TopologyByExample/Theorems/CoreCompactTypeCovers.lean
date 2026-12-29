/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCompactCovers
public import TopologyByExample.Theorems.CompactOuterCharacter
import TopologyByExample.Theorems.LindelofInterpolation
import TopologyByExample.Theorems.TinyBundle057
import Mathlib.Tactic.TypeStar

/-!
# Covering modulo σ-compact sets in core-compact spaces of countable type

When a family of open sets covers an open set except for a σ-compact
set, countably many of its members suffice, up to another σ-compact set,
on any set way below the open set. Applying this to the intersections
of a fixed number of cover members bounds the sets of points of finite
order in a cover by open sets way below the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCompactSpace

variable {X : Type*} [TopologicalSpace X] [CoreCompactSpace X]

/-- A countable subcover up to a σ-compact set, on a smaller open set. -/
theorem countable_cover_modulo_sigmaCompact (ht : CountableTypeSpace X)
    {V Z K : Set X} (hv : WayBelowOpen V Z) (hz : IsOpen Z) (hk : IsSigmaCompact K)
    {ι : Type*} {O : ι → Set X} (ho : ∀ i, IsOpen (O i)) (hc : Z ⊆ K ∪ ⋃ i, O i) :
    ∃ L : Set X, IsSigmaCompact L ∧ ∃ s : Set ι, s.Countable ∧ V ⊆ L ∪ ⋃ i ∈ s, O i := by
  classical
  obtain ⟨W, _, hvw, hwz⟩ := interpolate hz hv
  obtain ⟨C, hcpt, hku⟩ := hk
  choose A ha hka hchar using fun n ↦ ht (C n) (hcpt n)
  have hbasis (n : ℕ) : ∃ B : ℕ → Set X, (∀ k, IsOpen (B k) ∧ A n ⊆ B k) ∧
      ∀ y, y ∉ saturation (A n) → ∃ k, y ∉ B k := by
    have : (𝓝ˢ (A n)).IsCountablyGenerated := hchar n
    obtain ⟨B, ho, hb⟩ := (hasBasis_nhdsSet (A n)).exists_antitone_subbasis
    refine ⟨B, ho, fun y hy ↦ ?_⟩
    by_contra! h
    apply hy
    intro U hU
    obtain ⟨k, hk⟩ := hb.mem_iff.mp (hU.1.mem_nhdsSet.mpr hU.2)
    exact hk (h k)
  choose B hb hop using hbasis
  let G (i : ℕ × ℕ) := B i.1 i.2
  let T (P : Finset (ℕ × ℕ)) := ⋃ i ∈ P, G i
  have hfinite (P : Finset (ℕ × ℕ)) :
      ∃ r : Finset ι, (W ⊆ T P ∪ ⋃ i, O i) → V \ T P ⊆ ⋃ i ∈ r, O i := by
    by_cases h : W ⊆ T P ∪ ⋃ i, O i
    · have hT : IsOpen (T P) := isOpen_biUnion fun i _ ↦ (hb i.1 i.2).1
      obtain ⟨r, hr⟩ := SatQ.exists_finset_of_wayBelowOpen hvw hT ho h
      exact ⟨r, fun _ ↦ hr⟩
    exact ⟨∅, fun h' ↦ (h h').elim⟩
  choose r hr using hfinite
  refine ⟨_, isSigmaCompact_iUnion_of_isCompact (fun n ↦ saturation (A n))
    (fun n ↦ IsCompact.saturation (hka n)), ⋃ P, ↑(r P),
    countable_iUnion fun P ↦ (r P).finite_toSet.countable, fun y hy ↦ ?_⟩
  apply or_iff_not_imp_left.mpr
  intro hn
  choose k hk using fun n ↦ hop n y (fun h ↦ hn (mem_iUnion.mpr ⟨n, h⟩))
  have hcov : Z ⊆ (⋃ i, O i) ∪ ⋃ n, B n (k n) := by
    intro x hx
    rcases hc hx with h | h
    · obtain ⟨n, h⟩ := mem_iUnion.mp (show x ∈ ⋃ n, C n from hku.symm ▸ h)
      exact Or.inr (mem_iUnion.mpr ⟨n, (hb n _).2 (ha n h)⟩)
    exact Or.inl h
  obtain ⟨p, hp⟩ := SatQ.exists_finset_of_wayBelowOpen hwz (isOpen_iUnion ho)
    (fun n ↦ (hb n (k n)).1) hcov
  let P := p.image fun n ↦ (n, k n)
  have hW : W ⊆ T P ∪ ⋃ i, O i := by
    intro x hx
    apply or_iff_not_imp_right.mpr
    intro h
    obtain ⟨n, hn, hx⟩ := mem_iUnion₂.mp (hp ⟨hx, h⟩)
    exact mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem _ hn, hx⟩
  have hyT : y ∉ T P := by
    intro h
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp h
    obtain ⟨n, _, rfl⟩ := Finset.mem_image.mp hi
    exact hk n hyi
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hr P hW ⟨hy, hyT⟩)
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨P, hi⟩, hyi⟩

/-- On a set way below the space, the points of bounded order in a cover by
sets way below the space are contained in a σ-compact subset. -/
theorem exists_isSigmaCompact_of_bounded_order (ht : CountableTypeSpace X)
    {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u) (hw : ∀ u ∈ U, WayBelowOpen u univ)
    (hc : ⋃₀ U = univ) (k : ℕ) {V : Set X} (hv : WayBelowOpen V univ) :
    ∃ S : Set X, IsSigmaCompact S ∧ ∀ x ∈ V,
      (∀ P : Finset (Set X), (∀ u ∈ P, u ∈ U ∧ x ∈ u) → P.card ≤ k) → x ∈ S := by
  classical
  induction k generalizing V with
  | zero =>
    refine ⟨∅, isSigmaCompact_empty, fun x _ h ↦ ?_⟩
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U from hc ▸ mem_univ x)
    have := h {u} (by simpa only [Finset.mem_singleton, forall_eq] using And.intro hu hxu)
    simp at this
  | succ k ih =>
    obtain ⟨Z, hz, hvz, hzu⟩ := interpolate isOpen_univ hv
    obtain ⟨K, hk, hcover⟩ := ih hzu
    let I := {P : Finset (Set X) // P.card = k + 1 ∧ ∀ u ∈ P, u ∈ U}
    let O (p : I) := ⋂ v ∈ p.val, v
    have hopen (p : I) : IsOpen (O p) :=
      isOpen_biInter_finset fun v hv ↦ ho v (p.property.2 _ hv)
    have hcov : Z ⊆ K ∪ ⋃ i, O i := by
      intro x hx
      apply or_iff_not_imp_left.mpr
      intro hn
      have he := mt (hcover x hx) hn
      push Not at he
      obtain ⟨P, hP, he⟩ := he
      obtain ⟨Q, hq, heq⟩ := Finset.exists_subset_card_eq (Nat.succ_le_of_lt he)
      exact mem_iUnion.mpr ⟨⟨Q, heq, fun v h ↦ (hP v (hq h)).1⟩,
        mem_iInter₂.mpr fun v h ↦ (hP v (hq h)).2⟩
    obtain ⟨L, hl, s, hs, hcov⟩ := countable_cover_modulo_sigmaCompact ht hvz hz hk hopen hcov
    have hsig : IsSigmaCompact (⋃ i ∈ s, confined U i.val) :=
      isSigmaCompact_biUnion hs fun i _ ↦ (isCompact_confined ho hw hc i.property.2).isSigmaCompact
    refine ⟨L ∪ ⋃ i ∈ s, confined U i.val, ?_, fun x hx hp ↦ ?_⟩
    · obtain ⟨f, hf, he⟩ := hl
      obtain ⟨g, hg, he'⟩ := hsig
      exact ⟨fun n ↦ f n ∪ g n, fun n ↦ (hf n).union (hg n), by
        rw [iUnion_union_distrib, he, he']⟩
    rcases hcov hx with h | h
    · exact Or.inl h
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp h
    refine Or.inr (mem_iUnion₂.mpr ⟨i, hi, fun u hu hx' ↦ ?_⟩)
    by_contra hn
    have h := hp (insert u i.val) (by
      intro v hv
      rcases Finset.mem_insert.mp hv with rfl | hv
      · exact ⟨hu, hx'⟩
      exact ⟨i.property.2 _ hv, mem_iInter₂.mp hx v hv⟩)
    rw [Finset.card_insert_of_notMem hn, i.property.1] at h
    exact Nat.not_succ_le_self _ h

/-- Countable type controls the strata of finite order in refining covers. -/
theorem locallySigmaCompact_of_submeta_countableType [SubmetacompactSpace X]
    (ht : CountableTypeSpace X) : LocallySigmaCompactSpace X := by
  classical
  constructor
  intro x
  obtain ⟨V, ho, hx, hv⟩ := exists_wayBelowOpen univ isOpen_univ x (mem_univ _)
  obtain ⟨U, hu, hf⟩ := exists_finite_order_covers (X := X)
  choose S hs hS using fun n k ↦ exists_isSigmaCompact_of_bounded_order ht
    (hu n).1 (hu n).2.2 (hu n).2.1 k hv
  refine ⟨_, mem_of_superset (ho.mem_nhds hx) ?_,
    isSigmaCompact_iUnion _ fun n ↦ isSigmaCompact_iUnion (S n) (hs n)⟩
  intro y hy
  obtain ⟨n, hn⟩ := hf y
  refine mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨hn.toFinset.card, hS n _ y hy ?_⟩⟩
  exact fun P hP ↦ Finset.card_le_card fun u h ↦ hn.mem_toFinset.mpr (hP u h)

end TopologyByExample.CoreCompactSpace
