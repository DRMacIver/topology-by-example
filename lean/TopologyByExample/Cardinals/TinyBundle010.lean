/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchCube
public import TopologyByExample.Cardinals.ClassicSixWitnesses
public import TopologyByExample.Cardinals.LargeContinuumBernstein

/-!
# `TopologyByExample.Cardinals.TinyBundle010`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.BranchCubeRank
section _Consolidated_001

/-!
# The branch cube at the first power of two above the density

For infinite κ use the least λ with κ < 2^λ. Every proper level of the tree
of height λ with κ labels has cardinality at most κ. The top level has
cardinality 2^λ. At κ = 𝔠, adjoining the independent-tail apex gives a ccc
Lindelöf Hausdorff space with density 𝔠 and character strictly above its size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.BranchCube

/-- Height of the first full binary tree with more than κ branches. -/
noncomputable def height (κ : Cardinal.{0}) := sInf {μ : Cardinal.{0} | κ < 2 ^ μ}

theorem lt_power_height (κ : Cardinal.{0}) : κ < 2 ^ height κ :=
  show height κ ∈ {μ : Cardinal.{0} | κ < 2 ^ μ} from csInf_mem ⟨κ, cantor κ⟩

theorem height_le (κ : Cardinal.{0}) : height κ ≤ κ :=
  csInf_le' (show κ ∈ {μ : Cardinal.{0} | κ < 2 ^ μ} from cantor κ)

theorem aleph0_le_height {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) : ℵ₀ ≤ height κ := by
  by_contra! h
  exact (lt_power_height κ).not_ge ((power_lt_aleph0 ofNat_lt_aleph0 h).le.trans hκ)

/-- Proper levels use at most κ nodes, even at singular height. -/
theorem mk_node_le {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (i : (height κ).ord.ToType) :
    #(Node κ.out (i : WithTop (height κ).ord.ToType)) ≤ #κ.out := by
  have hlt : #(Iio i) < height κ := by
    have h := Cardinal.mk_Iio_lt i (by rw [mk_toType, Cardinal.card_ord, Ordinal.type_toType])
    rwa [mk_toType, Cardinal.card_ord] at h
  have hpow : (2 : Cardinal.{0}) ^ #(Iio i) ≤ κ := by
    by_contra! h
    exact hlt.not_ge (csInf_le' (show #(Iio i) ∈ {μ : Cardinal.{0} | κ < 2 ^ μ} from h))
  unfold Node
  simp only [WithTop.coe_lt_coe, mk_prod, lift_id, mk_arrow, mk_bool, mk_out]
  exact (mul_le_mul' le_rfl hpow).trans (Cardinal.mul_eq_self hκ).le

private noncomputable def chain (μ : Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => 𝔠
  | 2 => μ
  | n + 3 => 2 ^ chain μ (n + 2)

private theorem chain_mono {μ : Cardinal.{0}} (h : 𝔠 < μ) : StrictMono (chain μ) := by
  apply strictMono_nat_of_lt_succ
  rintro (_ | _ | n)
  · exact aleph0_lt_continuum
  · exact h
  · exact cantor _

/-- The rank does not require identifying the cardinal strictly above the continuum. -/
theorem rank_of_vec {X : Type} [TopologicalSpace X] {μ : Cardinal.{0}} (h : 𝔠 < μ)
    (hv : classicSixVec X = ![ℵ₀, 𝔠, 2 ^ μ, ℵ₀, 2 ^ μ, μ]) :
    denseRank8 (classicEightVec X) = ⟨0, 1, 0, 1, 3, 0, 3, 2⟩ := by
  have h8 : classicEightVec X =
      fun i ↦ chain μ ((![0, 1, 0, 1, 3, 0, 3, 2] : Fin 8 → ℕ) i) := by
    ext i
    fin_cases i
    · rfl
    · rfl
    · exact congrFun hv 0
    · exact congrFun hv 1
    · exact congrFun hv 2
    · exact congrFun hv 3
    · exact congrFun hv 4
    · exact congrFun hv 5
  rw [h8, denseRank8_comp_strictMono (chain_mono h)]
  decide

end TopologyByExample.Cardinals.BranchCube
end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargeContinuumWitness
section _Consolidated_002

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
continuum suffices for all the listed profiles under ℵ₆ < 𝔠. -/
theorem topGaps_realised_of_vec (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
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
theorem topGaps_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ topGaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r :=
  topGaps_realised_of_vec h BernsteinLabels.exists_vec hr

assert_standard_axioms exists_vec_at_continuum
assert_standard_axioms topGaps_realised

end TopologyByExample.Cardinals
end

end _Consolidated_002
