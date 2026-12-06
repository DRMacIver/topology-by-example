/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.5: a mad family of size the continuum exists

The item states that there is a maximal almost disjoint family of cardinality `𝔠`. In the glossary, a mad family
is `IsMADFamily`: an infinite family of infinite subsets of the naturals whose distinct members meet in finite sets,
and which no almost disjoint family properly extends. The statement is existential and uses the glossary notion
directly, with `Cardinal.continuum` for `𝔠`. The book's infiniteness convention for mad families is part of
`IsMADFamily`, and it is not an added hypothesis.

The argument has two stages. First, each function from `ω` to `ω` is sent to the set of codes of its initial
segments; distinct functions give almost disjoint sets, and the map is injective, so the family of these sets has
cardinality `𝔠`. Second, Zorn's lemma extends that family to a maximal almost disjoint family, which is still
infinite and still has cardinality `𝔠`, since it is squeezed between the family and `[ω]^ω`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- The list of the first `n` values of `f`. -/
private def prefixList (f : ℕ → ℕ) (n : ℕ) : List ℕ :=
  (List.range n).map f

/-- The code of the list of the first `n` values of `f`. -/
private def prefixCode (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  Encodable.encode (prefixList f n)

/-- The set of codes of all initial segments of `f`. -/
private def prefixSet (f : ℕ → ℕ) : Set ℕ :=
  Set.range (prefixCode f)

/-- The family of all the sets `prefixSet f`. -/
private def prefixFamily : Set (Set ℕ) :=
  Set.range prefixSet

private lemma prefixList_length (f : ℕ → ℕ) (n : ℕ) : (prefixList f n).length = n := by
  simp [prefixList]

private lemma prefixList_getElem? {f : ℕ → ℕ} {n j : ℕ} (hj : j < n) :
    (prefixList f n)[j]? = some (f j) := by
  simp [prefixList, hj]

private lemma prefixCode_injective (f : ℕ → ℕ) : Function.Injective (prefixCode f) := by
  intro n m h
  have hl : prefixList f n = prefixList f m := Encodable.encode_injective h
  have hlen := congrArg List.length hl
  simpa [prefixList_length] using hlen

/-- Equal codes of initial segments come from equal lengths, and the two functions agree below that length. -/
private lemma prefixCode_eq_imp {f g : ℕ → ℕ} {k m : ℕ} (h : prefixCode f k = prefixCode g m) :
    k = m ∧ ∀ j < m, g j = f j := by
  have hl : prefixList f k = prefixList g m := Encodable.encode_injective h
  have hkm : k = m := by
    have hlen := congrArg List.length hl
    simpa [prefixList_length] using hlen
  refine ⟨hkm, fun j hj => ?_⟩
  have hjk : j < k := lt_of_lt_of_eq hj hkm.symm
  have h2 : (prefixList f k)[j]? = (prefixList g m)[j]? := by rw [hl]
  rw [prefixList_getElem? hjk, prefixList_getElem? hj] at h2
  exact (Option.some_injective _ h2).symm

private lemma prefixSet_infinite (f : ℕ → ℕ) : (prefixSet f).Infinite :=
  Set.infinite_range_of_injective (prefixCode_injective f)

/-- Two different functions have finitely many codes of initial segments in common. -/
private lemma prefixSet_inter_subset {f g : ℕ → ℕ} {n0 : ℕ} (hn0 : f n0 ≠ g n0) :
    prefixSet f ∩ prefixSet g ⊆ prefixCode f '' Set.Iic n0 := by
  rintro i ⟨⟨k, rfl⟩, ⟨m, hm⟩⟩
  obtain ⟨hmk, hagree⟩ := prefixCode_eq_imp hm
  refine ⟨k, ?_, rfl⟩
  show k ≤ n0
  by_contra hlt
  exact hn0 (hagree n0 (by omega))

private lemma prefixSet_inter_finite {f g : ℕ → ℕ} (hfg : f ≠ g) :
    (prefixSet f ∩ prefixSet g).Finite := by
  obtain ⟨n0, hn0⟩ : ∃ n0, f n0 ≠ g n0 := by
    by_contra h
    exact hfg (funext fun n => by_contra fun hn => h ⟨n, hn⟩)
  exact ((Set.finite_Iic n0).image (prefixCode f)).subset (prefixSet_inter_subset hn0)

private lemma prefixSet_injective : Function.Injective prefixSet := by
  intro f g h
  by_contra hfg
  have hfin := prefixSet_inter_finite hfg
  rw [h, Set.inter_self] at hfin
  exact prefixSet_infinite g hfin

private lemma prefixFamily_subset : prefixFamily ⊆ infSubsets (Set.univ : Set ℕ) := by
  rintro _ ⟨f, rfl⟩
  rw [mem_infSubsets_nat]
  exact ⟨Set.subset_univ _, prefixSet_infinite f⟩

private lemma prefixFamily_almostDisjoint : IsAlmostDisjointFamily prefixFamily := by
  refine ⟨prefixFamily_subset, ?_⟩
  rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hne
  have hfg : f ≠ g := fun h => hne (by rw [h])
  exact prefixSet_inter_finite hfg

private lemma prefixFamily_card : #prefixFamily = Cardinal.continuum := by
  have h := Cardinal.mk_range_eq_of_injective prefixSet_injective
  rw [Cardinal.lift_id, Cardinal.lift_id] at h
  change #(Set.range prefixSet) = _
  rw [h, ← Cardinal.power_def ℕ ℕ, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0]

private lemma prefixFamily_infinite : prefixFamily.Infinite := by
  have h : Cardinal.aleph0 ≤ #prefixFamily := by
    rw [prefixFamily_card]
    exact Cardinal.aleph0_le_continuum
  have : Infinite prefixFamily := Cardinal.infinite_iff.mpr h
  exact Set.infinite_coe_iff.mp this

/-- A union of a chain of almost disjoint families is almost disjoint. -/
private lemma isAlmostDisjointFamily_sUnion {c : Set (Set (Set ℕ))} (hchain : IsChain (· ⊆ ·) c)
    (hc : ∀ s ∈ c, IsAlmostDisjointFamily s) : IsAlmostDisjointFamily (⋃₀ c) := by
  refine ⟨?_, ?_⟩
  · intro x hx
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨hsub, -⟩ := hc s hs
    exact hsub hxs
  · rintro x ⟨s, hs, hxs⟩ y ⟨t, ht, hyt⟩ hne
    obtain ⟨-, hs'⟩ := hc s hs
    obtain ⟨-, ht'⟩ := hc t ht
    rcases hchain.total hs ht with hst | hst
    · exact ht' x (hst hxs) y hyt hne
    · exact hs' x hxs y (hst hyt) hne

/-- Halbeisen 9.5. There is a mad family `A` of subsets of `ω` whose cardinality is `𝔠`. -/
theorem exists_mad_family_card_continuum :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧ #A = Cardinal.continuum := by
  have H : ∀ c ⊆ {A : Set (Set ℕ) | IsAlmostDisjointFamily A ∧ prefixFamily ⊆ A},
      IsChain (· ⊆ ·) c → c.Nonempty →
        ∃ ub ∈ {A : Set (Set ℕ) | IsAlmostDisjointFamily A ∧ prefixFamily ⊆ A},
          ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hchain hne
    obtain ⟨s0, hs0⟩ := hne
    have hs0' : IsAlmostDisjointFamily s0 ∧ prefixFamily ⊆ s0 := hcS hs0
    refine ⟨⋃₀ c, ⟨isAlmostDisjointFamily_sUnion hchain (fun s hs => (hcS hs).1), ?_⟩,
      fun s hs => Set.subset_sUnion_of_mem hs⟩
    exact hs0'.2.trans (Set.subset_sUnion_of_mem hs0)
  obtain ⟨M, hMsub, hmax⟩ := zorn_subset_nonempty
    {A : Set (Set ℕ) | IsAlmostDisjointFamily A ∧ prefixFamily ⊆ A} H prefixFamily
    ⟨prefixFamily_almostDisjoint, subset_rfl⟩
  obtain ⟨hMAD, -⟩ : IsAlmostDisjointFamily M ∧ prefixFamily ⊆ M := hmax.1
  obtain ⟨hMsubInf, -⟩ := id hMAD
  have hMad : IsMADFamily M := by
    refine ⟨Set.Infinite.mono hMsub prefixFamily_infinite, hMAD, ?_⟩
    intro A' hA' hsub
    have hA'S : A' ∈ {A : Set (Set ℕ) | IsAlmostDisjointFamily A ∧ prefixFamily ⊆ A} :=
      ⟨hA', hMsub.trans hsub⟩
    exact Set.Subset.antisymm (hmax.2 hA'S hsub) hsub
  refine ⟨M, hMad, le_antisymm ?_ ?_⟩
  · calc #M ≤ #(infSubsets (Set.univ : Set ℕ)) := Cardinal.mk_le_mk_of_subset hMsubInf
      _ ≤ Cardinal.continuum := mk_infSubsets_le_continuum
  · rw [← prefixFamily_card]
    exact Cardinal.mk_le_mk_of_subset hMsub

end Halbeisen
