/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.ramsey_contrast_cardinality: why the partition counterexample does not transfer to Ramsey's theorem

The item contrasts two cardinality facts that explain why the partition-based counterexample to a
Ramsey-type statement cannot be copied for Ramsey's theorem itself. For an infinite partition `X` of `ω`,
the family of two-block partitions coarser than `X` has the cardinality of the continuum. For an infinite
set `x` of natural numbers and any `n`, the family of `n`-element subsets of `x` is countable. The Lean
renders the first family as `xNBlocks X 2` (the book's `(X)^2`) and the second as `finSubsets x n` (the
book's `[x]^n`).

Hypotheses are the book's own: `X ∈ (ω)^ω` is the infinite-partition hypothesis of `xNBlocks`, and
`x ∈ [ω]^ω` is the infinite-subset hypothesis. No hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal


/-- Two-block partitions of `ω` are exactly the pairs `{C, Cᶜ}`. -/
private lemma omegaNBlocks_two_eq_compl {Y : Set (Set ℕ)} (hY : Y ∈ omegaNBlocks 2) :
    ∃ C : Set ℕ, Y = {C, Cᶜ} := by
  obtain ⟨⟨⟨_, hdis⟩, hcov⟩, hcard⟩ := hY
  obtain ⟨x, y, hxy, rfl⟩ := Set.encard_eq_two.1 hcard
  have hdisj : Disjoint x y := hdis x (Set.mem_insert _ _) y (Set.mem_insert_of_mem _ rfl) hxy
  rw [Set.sUnion_pair] at hcov
  have hcompl : y = xᶜ := by
    ext p
    constructor
    · intro hp hx'
      exact Set.disjoint_left.1 hdisj hx' hp
    · intro hp
      have hmem : p ∈ x ∪ y := by rw [hcov]; exact Set.mem_univ p
      rcases hmem with h | h
      · exact absurd h hp
      · exact h
  exact ⟨x, by rw [hcompl]⟩

/-- The two blocks of a partition `S` of a set `X` with union `ω` are disjoint. -/
private lemma disjoint_sUnion_compl {X S : Set (Set ℕ)}
    (hdis : ∀ p ∈ X, ∀ q ∈ X, p ≠ q → Disjoint p q) (hSX : S ⊆ X) :
    Disjoint (⋃₀ S) (⋃₀ (X \ S)) := by
  rw [Set.disjoint_left]
  intro p hpS hpB
  obtain ⟨x, hxS, hpx⟩ := Set.mem_sUnion.1 hpS
  obtain ⟨y, hyD, hpy⟩ := Set.mem_sUnion.1 hpB
  have hyX : y ∈ X := hyD.1
  have hyS : y ∉ S := hyD.2
  have hxy : x ≠ y := fun h => hyS (h ▸ hxS)
  exact Set.disjoint_left.1 (hdis x (hSX hxS) y hyX hxy) hpx hpy

/-- The two blocks of a split of a cover of `ω` cover `ω`. -/
private lemma sUnion_compl_union {X S : Set (Set ℕ)} (hcov : ⋃₀ X = univ) :
    ⋃₀ S ∪ ⋃₀ (X \ S) = univ := by
  apply Set.eq_univ_of_forall
  intro p
  have hp : p ∈ ⋃₀ X := by rw [hcov]; exact Set.mem_univ p
  obtain ⟨x, hxX, hpx⟩ := Set.mem_sUnion.1 hp
  by_cases hxS : x ∈ S
  · exact Set.mem_union_left _ (Set.mem_sUnion.2 ⟨x, hxS, hpx⟩)
  · exact Set.mem_union_right _ (Set.mem_sUnion.2 ⟨x, Set.mem_sdiff_of_mem hxX hxS, hpx⟩)

/-- The pair `{⋃S, ⋃(X \ S)}` is coarser than `X` whenever `S ⊆ X` and `X` covers `ω`. -/
private lemma coarser_pair {X S : Set (Set ℕ)} (hcov : ⋃₀ X = univ) (hSX : S ⊆ X) :
    IsCoarserThan ({⋃₀ S, ⋃₀ (X \ S)} : Set (Set ℕ)) X := by
  have hdomX : partitionDom X = univ := hcov
  have hdomY : partitionDom ({⋃₀ S, ⋃₀ (X \ S)} : Set (Set ℕ)) = univ := by
    unfold partitionDom
    rw [Set.sUnion_pair]
    exact sUnion_compl_union hcov
  unfold IsCoarserThan
  intro y hy
  rw [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
  rcases hy with rfl | rfl
  · refine ⟨S, hSX, ?_⟩
    rw [hdomX, hdomY]
    ext p
    simp [Set.mem_sUnion]
  · refine ⟨X \ S, Set.sdiff_subset, ?_⟩
    rw [hdomX, hdomY]
    ext p
    simp [Set.mem_sUnion]

/-- For a split `S ⊆ X` with both sides nonempty, the pair of unions is a two-block partition of `ω`
coarser than `X`. -/
private lemma pair_mem_xNBlocks {X S : Set (Set ℕ)}
    (hdis : ∀ p ∈ X, ∀ q ∈ X, p ≠ q → Disjoint p q) (hcov : ⋃₀ X = univ) (hSX : S ⊆ X)
    (hA : (⋃₀ S).Nonempty) (hB : (⋃₀ (X \ S)).Nonempty) :
    ({⋃₀ S, ⋃₀ (X \ S)} : Set (Set ℕ)) ∈ xNBlocks X 2 := by
  have hAB := disjoint_sUnion_compl hdis hSX
  have hcov2 : ⋃₀ S ∪ ⋃₀ (X \ S) = univ := sUnion_compl_union hcov
  have hne2 : ⋃₀ S ≠ ⋃₀ (X \ S) := by
    intro h
    obtain ⟨p, hp⟩ := hA
    rw [h] at hp
    exact Set.disjoint_left.1 hAB (h ▸ hp) hp
  have hnp : (∅ : Set ℕ) ∉ ({⋃₀ S, ⋃₀ (X \ S)} : Set (Set ℕ)) := by
    intro h
    rw [Set.mem_insert_iff, Set.mem_singleton_iff] at h
    rcases h with h | h
    · exact Set.ne_empty_iff_nonempty.2 hA h.symm
    · exact Set.ne_empty_iff_nonempty.2 hB h.symm
  have hpd : ∀ p ∈ ({⋃₀ S, ⋃₀ (X \ S)} : Set (Set ℕ)), ∀ q ∈ ({⋃₀ S, ⋃₀ (X \ S)} : Set (Set ℕ)),
      p ≠ q → Disjoint p q := by
    intro p hp q hq hpq
    rw [Set.mem_insert_iff, Set.mem_singleton_iff] at hp hq
    rcases hp with rfl | rfl <;> rcases hq with rfl | rfl
    · exact absurd rfl hpq
    · exact hAB
    · exact hAB.symm
    · exact absurd rfl hpq
  have hpart : IsPartitionOf Set.univ ({⋃₀ S, ⋃₀ (X \ S)} : Set (Set ℕ)) := by
    unfold IsPartitionOf IsPartition
    refine ⟨⟨hnp, hpd⟩, ?_⟩
    rw [Set.sUnion_pair]
    exact hcov2
  have hcard : ({⋃₀ S, ⋃₀ (X \ S)} : Set (Set ℕ)).encard = 2 := Set.encard_pair hne2
  simp only [xNBlocks, omegaNBlocks, Set.mem_ofPred_eq]
  exact ⟨⟨hpart, by exact_mod_cast hcard⟩, coarser_pair hcov hSX⟩

/-- Upper bound: there are at most `𝔠` two-block partitions of `ω` coarser than anything. -/
private lemma xNBlocks_two_mk_le (X : Set (Set ℕ)) :
    Cardinal.mk (xNBlocks X 2) ≤ Cardinal.continuum := by
  have hsub : xNBlocks X 2 ⊆ Set.range (fun C : Set ℕ => ({C, Cᶜ} : Set (Set ℕ))) := by
    intro Y hY
    obtain ⟨hY1, _⟩ := hY
    obtain ⟨C, rfl⟩ := omegaNBlocks_two_eq_compl hY1
    exact ⟨C, rfl⟩
  calc Cardinal.mk (xNBlocks X 2)
      ≤ Cardinal.mk (Set.range (fun C : Set ℕ => ({C, Cᶜ} : Set (Set ℕ)))) :=
        Cardinal.mk_le_mk_of_subset hsub
    _ ≤ Cardinal.mk (Set ℕ) := Cardinal.mk_range_le
    _ = Cardinal.continuum := by
        rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]

/-- The indices selected by a set `U`: the index `0` together with every `m + 2` for `m ∈ U`. -/
private def tauSet (U : Set ℕ) : Set ℕ := insert 0 ((fun m => m + 2) '' U)

/-- The blocks of the enumeration `e` selected by `U`. -/
private def blockSet (e : ℕ → Set ℕ) (U : Set ℕ) : Set (Set ℕ) := e '' tauSet U

private lemma mem_tauSet_shift (U : Set ℕ) (m : ℕ) : m ∈ U ↔ m + 2 ∈ tauSet U := by
  unfold tauSet
  constructor
  · intro h
    exact Set.mem_insert_of_mem _ ⟨m, h, rfl⟩
  · intro h
    rw [Set.mem_insert_iff] at h
    rcases h with h | ⟨k, hk, hkm⟩
    · exact absurd h (by omega)
    · dsimp only at hkm
      rw [show k = m by omega] at hk
      exact hk

private lemma blockSet_subset {X : Set (Set ℕ)} {e : ℕ → Set ℕ} (he_mem : ∀ n, e n ∈ X)
    (U : Set ℕ) : blockSet e U ⊆ X := by
  rintro _ ⟨m, _, rfl⟩
  exact he_mem m

/-- The block `e n` lies in the union of the selected blocks exactly when `n` is selected. -/
private lemma block_sub_iff {X : Set (Set ℕ)} {e : ℕ → Set ℕ}
    (hne : ∅ ∉ X) (hdis : ∀ p ∈ X, ∀ q ∈ X, p ≠ q → Disjoint p q)
    (he_mem : ∀ n, e n ∈ X) (he_inj : Function.Injective e) (U : Set ℕ) (n : ℕ) :
    e n ⊆ ⋃₀ blockSet e U ↔ n ∈ tauSet U := by
  have hnon : (e n).Nonempty :=
    Set.ne_empty_iff_nonempty.1 (fun h => hne (h ▸ he_mem n))
  constructor
  · intro h
    obtain ⟨p, hp⟩ := hnon
    obtain ⟨b, hb, hpb⟩ := Set.mem_sUnion.1 (h hp)
    obtain ⟨m, hm, rfl⟩ := hb
    by_cases hnm : n = m
    · subst hnm
      exact hm
    · exact (Set.disjoint_left.1
        (hdis _ (he_mem n) _ (he_mem m) (fun h' => hnm (he_inj h'))) hp hpb).elim
  · intro hn p hp
    exact Set.mem_sUnion.2 ⟨e n, Set.mem_image_of_mem e hn, hp⟩

/-- Lower bound: an infinite partition `X` with an injective enumeration gives `𝔠` two-block coarsenings. -/
private lemma continuum_le_xNBlocks_aux (X : Set (Set ℕ)) (hne : ∅ ∉ X)
    (hdis : ∀ p ∈ X, ∀ q ∈ X, p ≠ q → Disjoint p q) (hcov : ⋃₀ X = univ)
    (e : ℕ → Set ℕ) (he_mem : ∀ n, e n ∈ X) (he_inj : Function.Injective e) :
    Cardinal.continuum ≤ Cardinal.mk (xNBlocks X 2) := by
  have hnon : ∀ n, (e n).Nonempty := fun n =>
    Set.ne_empty_iff_nonempty.1 (fun h => hne (h ▸ he_mem n))
  have hA : ∀ U, (⋃₀ blockSet e U).Nonempty := by
    intro U
    obtain ⟨p, hp⟩ := hnon 0
    exact ⟨p, Set.mem_sUnion.2 ⟨e 0, Set.mem_image_of_mem e (Set.mem_insert 0 _), hp⟩⟩
  have hB : ∀ U, (⋃₀ (X \ blockSet e U)).Nonempty := by
    intro U
    have h1 : e 1 ∉ blockSet e U := by
      intro h1
      obtain ⟨m, hm, hem⟩ := h1
      have hm1 : m = 1 := he_inj hem
      rw [hm1] at hm
      unfold tauSet at hm
      rw [Set.mem_insert_iff] at hm
      rcases hm with h | ⟨k, _, hk⟩
      · norm_num at h
      · dsimp only at hk
        omega
    obtain ⟨p, hp⟩ := hnon 1
    exact ⟨p, Set.mem_sUnion.2 ⟨e 1, Set.mem_sdiff_of_mem (he_mem 1) h1, hp⟩⟩
  have hmem : ∀ U, ({⋃₀ blockSet e U, ⋃₀ (X \ blockSet e U)} : Set (Set ℕ)) ∈ xNBlocks X 2 :=
    fun U => pair_mem_xNBlocks hdis hcov (blockSet_subset he_mem U) (hA U) (hB U)
  let f : Set ℕ → xNBlocks X 2 := fun U => ⟨_, hmem U⟩
  have hinj : Function.Injective f := by
    intro U1 U2 h
    have hval : ({⋃₀ blockSet e U1, ⋃₀ (X \ blockSet e U1)} : Set (Set ℕ)) =
        {⋃₀ blockSet e U2, ⋃₀ (X \ blockSet e U2)} := congrArg Subtype.val h
    have hA1 : ⋃₀ blockSet e U1 ∈
        ({⋃₀ blockSet e U2, ⋃₀ (X \ blockSet e U2)} : Set (Set ℕ)) := by
      have h0 : ⋃₀ blockSet e U1 ∈
          ({⋃₀ blockSet e U1, ⋃₀ (X \ blockSet e U1)} : Set (Set ℕ)) := Set.mem_insert _ _
      rw [hval] at h0
      exact h0
    rcases Set.mem_insert_iff.1 hA1 with h1 | h1
    · have hτ : ∀ n, n ∈ tauSet U1 ↔ n ∈ tauSet U2 := by
        intro n
        rw [← block_sub_iff hne hdis he_mem he_inj U1 n,
          ← block_sub_iff hne hdis he_mem he_inj U2 n, h1]
      have hU : U1 = U2 := by
        ext m
        rw [mem_tauSet_shift U1 m, mem_tauSet_shift U2 m]
        exact hτ (m + 2)
      exact hU
    · exfalso
      have h1' := Set.mem_singleton_iff.1 h1
      have h0A2 : e 0 ⊆ ⋃₀ blockSet e U2 :=
        (block_sub_iff hne hdis he_mem he_inj U2 0).2 (Set.mem_insert 0 _)
      have h0A1 : e 0 ⊆ ⋃₀ blockSet e U1 :=
        (block_sub_iff hne hdis he_mem he_inj U1 0).2 (Set.mem_insert 0 _)
      obtain ⟨p, hp⟩ := hnon 0
      have hpB : p ∈ ⋃₀ (X \ blockSet e U2) := h1' ▸ h0A1 hp
      have hpA : p ∈ ⋃₀ blockSet e U2 := h0A2 hp
      exact Set.disjoint_left.1 (disjoint_sUnion_compl hdis (blockSet_subset he_mem U2)) hpA hpB
  calc Cardinal.continuum = Cardinal.mk (Set ℕ) := by
        rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    _ ≤ Cardinal.mk (xNBlocks X 2) := Cardinal.mk_le_of_injective hinj

/-- Halbeisen 12.S.ramsey_contrast_cardinality (first fact). For an infinite partition `X` of `ω`, the
two-block partitions of `ω` that are coarser than `X` form a set of cardinality `𝔠`. -/
theorem xNBlocks_two_mk_eq_continuum {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) :
    Cardinal.mk (xNBlocks X 2) = Cardinal.continuum := by
  obtain ⟨hpart, hinf⟩ : IsPartitionOf Set.univ X ∧ X.Infinite := hX
  have hpart' : IsPartition X ∧ ⋃₀ X = univ := hpart
  obtain ⟨⟨hne, hdis⟩, hcov⟩ := hpart'
  obtain ⟨e, he_mem, he_inj⟩ : ∃ e : ℕ → Set ℕ, (∀ n, e n ∈ X) ∧ Function.Injective e :=
    ⟨fun n => (Set.Infinite.natEmbedding X hinf n : Set ℕ),
      fun n => (Set.Infinite.natEmbedding X hinf n).2,
      fun a b h => (Set.Infinite.natEmbedding X hinf).injective (Subtype.ext h)⟩
  exact le_antisymm (xNBlocks_two_mk_le X) (continuum_le_xNBlocks_aux X hne hdis hcov e he_mem he_inj)

/-- Halbeisen 12.S.ramsey_contrast_cardinality (second fact). For an infinite set `x` of natural numbers
and any `n`, the set of `n`-element subsets of `x` is countable. -/
theorem finSubsets_countable_of_infSubset {x : Set ℕ} (hx : x ∈ infSubsets (Set.univ : Set ℕ)) (n : ℕ) :
    (finSubsets x n).Countable := by
  have _hx' := hx
  exact Set.countable_univ.mono (Set.subset_univ _)

end Halbeisen
