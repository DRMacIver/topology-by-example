/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.LargeContinuumBernstein

/-!
# Profiles at density, weight and cardinality continuum

Starting from the first-countable ccc Lindelöf refinement of the real line
by finite labels, three disjoint summands allow cellularity, Lindelöf degree and
character to vary independently up to the continuum. For the profiles
where all three are strictly below the continuum, we only need enough
intermediate levels to represent the prescribed order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- The Alexandroff duplicate, a Niemytzki subspace and a countable dense
cube adjust cellularity, Lindelöf degree and character respectively. -/
theorem exists_vec_of_continuum_witness
    (hw : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, 𝔠, 𝔠, ℵ₀, ℵ₀, 𝔠])
    {κ ν τ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hkc : κ ≤ 𝔠) (hn : ℵ₀ ≤ ν) (hnc : ν ≤ 𝔠)
    (ht : ℵ₀ ≤ τ) (htc : τ ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, 𝔠, 𝔠, ν, τ, 𝔠] := by
  obtain ⟨X, t, hX, hT, hv⟩ := hw
  have : Infinite (SubspaceCantor κ hkc) := SubspaceCantor.infinite hk hkc
  have : Infinite (AlexandroffDup (SubspaceCantor κ hkc)) := AlexandroffDup.infinite
  have : Infinite (NiemytzkiSub ν hnc) := NiemytzkiSub.infinite hnc
  have : Infinite (CountableDenseCube τ htc) := CountableDenseCube.infinite ht htc
  have hA := classicSixVec_alexandroffDup_subspaceCantor hk hkc
  have hN : classicSixVec (NiemytzkiSub ν hnc) = ![ℵ₀, ℵ₀, ν, ν, ℵ₀, ν] := by
    ext i
    fin_cases i <;> simp [classicSixVec, NiemytzkiSub.cellularity_eq hnc,
      NiemytzkiSub.density_eq hnc, NiemytzkiSub.weight_eq hn hnc,
      NiemytzkiSub.lindelofDegree_eq hn hnc, NiemytzkiSub.character_eq hnc,
      NiemytzkiSub.card_eq hn hnc]
  have hC : classicSixVec (CountableDenseCube τ htc) = ![ℵ₀, ℵ₀, τ, ℵ₀, τ, ℵ₀] := by
    ext i
    fin_cases i <;> simp [classicSixVec, CountableDenseCube.cellularity_eq htc,
      CountableDenseCube.density_eq htc, CountableDenseCube.weight_eq ht htc,
      CountableDenseCube.lindelofDegree_eq htc, CountableDenseCube.character_eq ht htc,
      CountableDenseCube.card_eq htc]
  refine ⟨((X ⊕ AlexandroffDup (SubspaceCantor κ hkc)) ⊕ NiemytzkiSub ν hnc) ⊕
    CountableDenseCube τ htc, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_sum, classicSixVec_sum, hv, hA, hN, hC]
  fin_cases i <;> simp [hk, hkc, hn, hnc, ht, htc, aleph0_le_continuum]

/-- At density, weight and cardinality continuum, the other three invariants
can be arbitrary infinite cardinals at most the continuum, independently. -/
theorem exists_vec_at_continuum {κ ν τ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (hkc : κ ≤ 𝔠)
    (hn : ℵ₀ ≤ ν) (hnc : ν ≤ 𝔠) (ht : ℵ₀ ≤ τ) (htc : τ ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, 𝔠, 𝔠, ν, τ, 𝔠] :=
  exists_vec_of_continuum_witness BernsteinLabels.exists_vec hk hkc hn hnc ht htc

namespace TopGap

/-- The three index positions are cellularity, Lindelöf degree and character.
Only the levels from zero through the greatest index used occur. -/
def triples : List (Fin 4 × Fin 4 × Fin 4) := [
  (0, 0, 1), (0, 1, 0), (0, 1, 1), (1, 0, 0), (1, 0, 1), (1, 1, 0), (1, 1, 1),
  (0, 1, 2), (0, 2, 1), (1, 0, 2), (1, 1, 2), (1, 2, 0), (1, 2, 1), (1, 2, 2),
  (2, 0, 1), (2, 1, 0), (2, 1, 1), (2, 1, 2), (2, 2, 1),
  (1, 2, 3), (1, 3, 2), (2, 1, 3), (2, 3, 1), (3, 1, 2), (3, 2, 1)
]

/-- Place the continuum above the three indices and compress the resulting order. -/
def rank (p : Fin 4 × Fin 4 × Fin 4) : Rank8 :=
  denseRankNat8 ![0, 7, p.1.val, 7, 7, p.2.1.val, p.2.2.val, 7]

end TopGap

/-- Profiles with all three adjustable invariants strictly below density
continuum and at least one of them uncountable. -/
def topGaps : List Rank8 := TopGap.triples.map TopGap.rank

theorem topGaps_length : topGaps.length = 25 := by decide

theorem topGaps_sorted : isStrictlySorted (topGaps.map Rank8.key) = true := by decide +kernel

theorem topGaps_nodup : topGaps.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key topGaps topGaps_sorted

theorem topGaps_not_ch {r : Rank8} (hr : r ∈ topGaps) : r.isChRule = false := by
  have he : topGaps.all (fun r ↦ !r.isChRule) = true := by decide +kernel
  simpa using List.all_eq_true.mp he r hr

/-- A single first-countable ccc Lindelöf witness of density and size
continuum suffices for all the listed profiles under ℵ_ω ≤ 𝔠. -/
theorem topGaps_realised_of_vec (h : aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    (hw : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, 𝔠, 𝔠, ℵ₀, ℵ₀, 𝔠]) {r : Rank8} (hr : r ∈ topGaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨⟨i, j, k⟩, _, rfl⟩ := List.mem_map.mp hr
  have lo (a : Fin 4) := aleph0_le_condChain h a.val
  have hi (a : Fin 4) : condChain a.val ≤ 𝔠 := condChain_le_continuum h (by omega)
  obtain ⟨X, t, hX, hT, hv⟩ :=
    exists_vec_of_continuum_witness hw (lo i) (hi i) (lo j) (hi j) (lo k) (hi k)
  refine ⟨X, t, hX, hT, ?_⟩
  have he : classicEightVec X = fun a ↦
      condChain ((![0, 7, i.val, 7, 7, j.val, k.val, 7] : Fin 8 → ℕ) a) := by
    funext a
    fin_cases a
    · exact condChain_zero.symm
    · exact condChain_seven.symm
    · exact congrFun hv 0
    · exact (congrFun hv 1).trans condChain_seven.symm
    · exact (congrFun hv 2).trans condChain_seven.symm
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact (congrFun hv 5).trans condChain_seven.symm
  rw [he, denseRank8_comp_strictMono (condChain_strictMono h)]
  rfl

/-- All 25 profiles occur whenever the continuum is sufficiently large. -/
theorem topGaps_realised (h : aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ topGaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r :=
  topGaps_realised_of_vec h BernsteinLabels.exists_vec hr

assert_standard_axioms exists_vec_at_continuum
assert_standard_axioms topGaps_realised

end TopologyByExample.Cardinals
