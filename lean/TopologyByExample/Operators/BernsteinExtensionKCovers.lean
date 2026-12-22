/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.BernsteinExtension
public import TopologyByExample.Theorems.Disconnectedness
import all TopologyByExample.Theorems.CoverGames

/-!
# Bernstein extensions without countable k-subcovers

Let `X` have an uncountable compact subset, and let `N` be a `T₁` space that is not countably
compact. Then the Bernstein extension of `X` by `N` has a k-cover without a countable k-subcover.

The private copies of uncountably many points of a compact set contain an infinite closed discrete
sequence each. A member of the k-cover bounds the terms in `n + 1` of these copies by `n`. One term
from each copy, bounded on uncountably many copies, gives the covering property. Pairwise different
terms in countably many copies defeat a countable subfamily.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CoverGames
open LadderTree (I)

universe u v

namespace BernsteinExtension

variable {X : Type u} {N : Type v} [TopologicalSpace X] [TopologicalSpace N]

/-- A `T₁` space that is not countably compact has an infinite sequence all of whose subsets are
closed. -/
theorem exists_closed_sequence [T1Space N] (h : ¬CountablyCompactSpace N) :
    ∃ p : ℕ → N, Function.Injective p ∧ ∀ A : Set ℕ, IsClosed (p '' A) := by
  have : ∃ B : Set N, B.Infinite ∧ ∀ x, ¬AccPt x (𝓟 B) := by
    by_contra! hB
    exact h (isCountablyCompact_univ_iff.mp (isCountablyCompact_iff_infinite_subset_has_accPt.mpr
      fun B _ hi ↦ (hB B hi).imp fun x hx ↦ ⟨mem_univ x, hx⟩))
  obtain ⟨B, hB, hacc⟩ := this
  let e := hB.natEmbedding
  refine ⟨fun n ↦ e n, Subtype.val_injective.comp e.injective, fun A ↦ ?_⟩
  refine (isClosed_iff_derivedSet_subset _).mpr fun x hx ↦ (hacc x ?_).elim
  refine AccPt.mono hx (principal_mono.mpr ?_)
  rintro _ ⟨n, -, rfl⟩
  exact (e n).property

open Cardinal in
omit [TopologicalSpace X] in
private theorem exists_points {C : Set X} (hC : ¬C.Countable) :
    ∃ g : I → X, Function.Injective g ∧ ∀ a, g a ∈ C := by
  have h : Cardinal.lift.{u} #I ≤ Cardinal.lift.{0} #C := by
    have hI : #I = ℵ₁ := by
      simpa only [I, Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
    rw [hI, lift_aleph, Ordinal.lift_one, lift_uzero, aleph_one_le_iff, ← not_le,
      le_aleph0_iff_set_countable]
    exact hC
  obtain ⟨e⟩ := lift_mk_le'.mp h
  exact ⟨fun a ↦ e a, Subtype.val_injective.comp e.injective, fun a ↦ (e a).property⟩

/-- If `X` has an uncountable compact subset and `N` is a `T₁` space that is not countably compact,
then some k-cover of the extension has no countable k-subcover. -/
theorem not_kLindelof [T1Space N] (hN : ¬CountablyCompactSpace N) {C : Set X} (hC : IsCompact C)
    (hCu : ¬C.Countable) : ¬CountableSubcover .compact (BernsteinExtension X N) := by
  classical
  intro h
  obtain ⟨p, hp, hcl⟩ := exists_closed_sequence hN
  obtain ⟨g, hg, hgC⟩ := exists_points hCu
  let j (a : I) : Index X := .inl (g a, 0)
  have hj : Function.Injective j := fun a b hab ↦ hg (congrArg Prod.fst (Sum.inl.inj hab))
  -- in the copies with index in `S` only the first `n` terms are allowed
  let U (S : Finset I) (n : ℕ) : Set (BernsteinExtension X N) :=
    (⋃ a ∈ S, copy (j a) '' (p '' Ici n))ᶜ
  have hUo (S n) : IsOpen (U S n) := (S.finite_toSet.isClosed_biUnion fun a _ ↦
    (isClosedEmbedding_copy (j a)).isClosedMap _ (hcl _)).isOpen_compl
  have hmem {S : Finset I} {n : ℕ} {a : I} (ha : a ∈ S) {s : ℕ}
      (hs : copy (j a) (p s) ∈ U S n) : s < n := by
    by_contra hsn
    exact hs (mem_biUnion ha (mem_image_of_mem _ (mem_image_of_mem p (not_lt.mp hsn))))
  let 𝒰 := {u | ∃ S : Finset I, ∃ n, S.card = n + 1 ∧ U S n = u}
  have hcov (K : Set (BernsteinExtension X N)) (hK : IsCompact K) : ∃ u ∈ 𝒰, K ⊆ u := by
    have hbd (a : I) : ∃ n, ∀ s, copy (j a) (p s) ∈ K → s < n := by
      obtain ⟨n, hn⟩ := ((isClosedEmbedding_copy (j a)).isCompact_preimage hK).elim_directed_cover
        (fun n ↦ (p '' Ici n)ᶜ) (fun n ↦ (hcl _).isOpen_compl) (fun x _ ↦ by
          by_cases hx : x ∈ range p
          · obtain ⟨s, rfl⟩ := hx
            refine mem_iUnion.mpr ⟨s + 1, fun ⟨t, ht, he⟩ ↦ ?_⟩
            have := hp he
            exact absurd (mem_Ici.mp ht) (by omega)
          · exact mem_iUnion.mpr ⟨0, fun ⟨t, _, he⟩ ↦ hx ⟨t, he⟩⟩)
        (Monotone.directed_le fun m n hmn ↦
          compl_subset_compl.mpr (image_mono (Ici_subset_Ici.mpr hmn)))
      exact ⟨n, fun s hs ↦ by_contra fun h ↦ hn hs (mem_image_of_mem p (not_lt.mp h))⟩
    choose n hn using hbd
    obtain ⟨m, hm⟩ : ∃ m, (n ⁻¹' {m}).Infinite := by
      by_contra! hf
      exact uncountable_index ((countable_iUnion fun m ↦ (hf m).countable).mono
        fun a _ ↦ mem_iUnion.mpr ⟨n a, rfl⟩)
    obtain ⟨S, hS, hcard⟩ := hm.exists_subset_card_eq (m + 1)
    refine ⟨_, ⟨S, m, hcard, rfl⟩, fun q hq hqU ↦ ?_⟩
    obtain ⟨a, ha, _, ⟨s, hs, rfl⟩, rfl⟩ := mem_iUnion₂.mp hqU
    have h1 := hn a s hq
    rw [show n a = m from hS ha] at h1
    exact (mem_Ici.mp hs).not_gt h1
  have hlegal : Legal .compact 𝒰 := by
    refine ⟨?_, ?_, ?_, hcov⟩
    · obtain ⟨u, hu, -⟩ := hcov ∅ isCompact_empty
      exact ⟨u, hu⟩
    · rintro _ ⟨S, n, -, rfl⟩
      exact hUo S n
    · rintro - ⟨S, n, hcard, he⟩
      obtain ⟨a, ha⟩ : S.Nonempty := Finset.card_pos.mp (by omega)
      exact absurd (hmem ha (he ▸ mem_univ (copy (j a) (p n)))) (lt_irrefl n)
  obtain ⟨V, hVU, hV, hVc⟩ := h.out 𝒰 hlegal
  have hex : ∀ u ∈ V, ∃ S : Finset I, ∃ n, S.card = n + 1 ∧ U S n = u := fun u hu ↦ hVU hu
  choose! S n hcard hu using hex
  -- one term in each copy that occurs, with different terms in different copies
  let T : Set I := ⋃ u ∈ V, S u
  have hT : T.Countable := hV.biUnion fun u _ ↦ (S u).countable_toSet
  obtain ⟨e, he⟩ := countable_iff_exists_injOn.mp hT
  let K : Set (BernsteinExtension X N) := base '' C ∪ (fun a ↦ copy (j a) (p (e a))) '' T
  have hK : IsCompact K := by
    refine isCompact_of_finite_subcover fun {ι} O ho hc ↦ ?_
    obtain ⟨t, ht⟩ := (hC.image continuous_base).elim_finite_subcover O ho
      (subset_union_left.trans hc)
    have hO := isOpen_biUnion fun i (_ : i ∈ t) ↦ ho i
    choose W hW hxW hf using fun x : C ↦ ((isOpen_iff.mp hO).2.2 x (ht ⟨x, x.property, rfl⟩)).1
    obtain ⟨r, hr⟩ := hC.elim_finite_subcover W hW fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxW _⟩
    have hfin : {a | j a ∈ missed (⋃ i ∈ t, O i)}.Finite := by
      refine (((r.finite_toSet.biUnion fun x _ ↦ hf x).image Sum.inl).preimage hj.injOn).subset
        fun a ha ↦ ?_
      obtain ⟨x, hx, hax⟩ := mem_iUnion₂.mp (hr (hgC a))
      exact ⟨_, mem_biUnion hx ⟨hax, ha⟩, rfl⟩
    obtain ⟨t', ht'⟩ := ((hfin.inter_of_right T).image
      fun a ↦ (copy (j a) (p (e a)) : BernsteinExtension X N)).isCompact.elim_finite_subcover O ho
        ((image_mono inter_subset_left).trans (subset_union_right.trans hc))
    refine ⟨t ∪ t', ?_⟩
    rintro q (hq | ⟨a, ha, rfl⟩)
    · obtain ⟨i, hi, hqi⟩ := mem_iUnion₂.mp (ht hq)
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hqi⟩
    · by_cases hq : copy (j a) (p (e a)) ∈ ⋃ i ∈ t, O i
      · obtain ⟨i, hi, hqi⟩ := mem_iUnion₂.mp hq
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hqi⟩
      · obtain ⟨i, hi, hqi⟩ := mem_iUnion₂.mp (ht' ⟨a, ⟨ha, _, hq⟩, rfl⟩)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hqi⟩
  obtain ⟨u, huV, hKu⟩ := hVc K hK
  have hST : ↑(S u) ⊆ T := subset_biUnion_of_mem (u := fun u ↦ (S u : Set I)) huV
  have hlt : ∀ a ∈ S u, e a ∈ Finset.range (n u) := fun a ha ↦ Finset.mem_range.mpr
    (hmem ha ((hu u huV).symm ▸ hKu (Or.inr ⟨a, hST ha, rfl⟩)))
  have := Finset.card_le_card_of_injOn e hlt (he.mono hST)
  rw [Finset.card_range, hcard u huV] at this
  omega

/-- If `X` is σ-compact and uncountable and `N` is a `T₁` space that is not countably compact, then
some k-cover of the extension has no countable k-subcover. -/
theorem not_kLindelof_of_sigmaCompact [SigmaCompactSpace X] (hX : ¬Countable X) [T1Space N]
    (hN : ¬CountablyCompactSpace N) : ¬CountableSubcover .compact (BernsteinExtension X N) := by
  intro h
  refine hX (countable_univ_iff.mp ?_)
  rw [← iUnion_compactCovering X]
  exact countable_iUnion fun n ↦ by_contra fun hn ↦
    not_kLindelof hN (isCompact_compactCovering X n) hn h

/-- If `X` is a `T₁` space with a nonconstant path and `N` is a `T₁` space that is not countably
compact, then some k-cover of the extension has no countable k-subcover. -/
theorem not_kLindelof_of_path [T1Space X] (hX : ¬TotallyPathDisconnectedSpace X) [T1Space N]
    (hN : ¬CountablyCompactSpace N) : ¬CountableSubcover .compact (BernsteinExtension X N) := by
  intro h
  refine hX ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  have hc : (range γ).Countable := by_contra fun hn ↦
    not_kLindelof hN (isCompact_range γ.continuous) hn h
  have := hc.to_subtype
  have : TotallyPathDisconnectedSpace (range γ) := inferInstance
  have hj : Joined (⟨x, 0, γ.source⟩ : range γ) ⟨y, 1, γ.target⟩ :=
    ⟨⟨⟨rangeFactorization γ, γ.continuous.subtype_mk _⟩, Subtype.ext γ.source,
      Subtype.ext γ.target⟩⟩
  exact congrArg Subtype.val (this.eq_of_joined _ _ hj)

end BernsteinExtension

end TopologyByExample
