/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSixWitnesses

/-!
# `TopologyByExample.Cardinals.SparseTwin003`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.GapSums
section _Consolidated_001

/-!
# Additional Classic Six profiles with a gap below the continuum

An injection of a successor cardinal into the Cantor set gives a
first-countable Lindelöf space of that density by taking the final-segment
topology. No cofinal density condition on the injection is needed.

Of the 277 sums, 182 use this construction and 95 start with a space on
the beth chain. The common chain for comparison is strictly increasing
whenever the continuum exceeds ℵ₆. In each profile some cardinal lies
strictly between ℵ₀ and the continuum, so CH rules it out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- Two final segments meeting the same basic open set at their respective
initial points already overlap at the later of the points. -/
theorem FinalSegTop.cellularity_le_weight {κ : Cardinal.{0}} {Y : Type} [TopologicalSpace Y]
    {φ : SuccOrdIdx κ → Y} : cellularity (FinalSegTop κ φ) ≤ weight Y := by
  rw [cellularity_le_iff (aleph0_le_weight Y)]
  intro S ho hd
  obtain ⟨B, hb, hcard⟩ := exists_basis_mk_le_weight Y
  have h (U : S) : ∃ (x : FinalSegTop κ φ) (b : B), φ x.idx ∈ b.val ∧
      ∀ y : FinalSegTop κ φ, x.idx ≤ y.idx → φ y.idx ∈ b.val → y ∈ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    obtain ⟨V, hv, hxv, hsub⟩ := FinalSegTop.isOpen_iff.mp (ho _ U.property).1 x hx
    obtain ⟨b, hB, hxb, hbv⟩ := hb.exists_subset_of_mem_open hxv hv
    exact ⟨x, ⟨b, hB⟩, hxb, fun y hy hyb ↦ hsub y hy (hbv hyb)⟩
  choose x b hx hsub using h
  refine le_trans (mk_le_of_injective (f := b) ?_) hcard
  intro U V he
  by_contra hne
  have hdisj := Set.disjoint_left.mp (hd U.property V.property (fun h ↦ hne (Subtype.ext h)))
  rcases le_total (x U).idx (x V).idx with hle | hle
  · exact hdisj (hsub U (x V) hle (he.symm ▸ hx V)) (hsub V (x V) le_rfl (hx V))
  · exact hdisj (hsub U (x U) le_rfl (hx U)) (hsub V (x U) hle (he ▸ hx U))

/-- A ccc first-countable Lindelöf Hausdorff space with density, weight and
cardinality any prescribed uncountable successor cardinal at most the continuum. -/
theorem exists_finalSegTop_small {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (hs : Order.succ κ ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ κ, Order.succ κ, ℵ₀, ℵ₀, Order.succ κ] := by
  have hm : #(SuccOrdIdx κ) ≤ #(CantorCube (ℵ₀ : Cardinal.{0})) := by
    rw [mk_succOrdIdx]
    exact le_mk_cantorCube_aleph0 hs
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp hm
  have hw := (CantorCube.weight_eq (le_rfl : (ℵ₀ : Cardinal.{0}) ≤ ℵ₀)).le
  have hc := (CantorCube.character_eq (le_rfl : (ℵ₀ : Cardinal.{0}) ≤ ℵ₀)).le
  refine ⟨FinalSegTop κ f, inferInstance, FinalSegTop.infinite hk,
    FinalSegTop.t2Space_of_injective f.injective, ?_⟩
  funext i
  fin_cases i
  · exact le_antisymm (FinalSegTop.cellularity_le_weight.trans hw) (aleph0_le_cellularity _)
  · exact FinalSegTop.density_eq hk
  · exact FinalSegTop.weight_eq hk (hc.trans (hk.trans (Order.le_succ κ)))
  · exact le_antisymm (FinalSegTop.lindelofDegree_le_weight.trans hw) (aleph0_le_lindelofDegree _)
  · exact le_antisymm (FinalSegTop.character_le.trans hc) (aleph0_le_character _)
  · exact FinalSegTop.card_eq hk

namespace GapSum

/-- First summand of a gap recipe. -/
inductive First where
  | beth (a : ZfcAtom)
  | tail (k : Fin 6)

/-- Levels of the first summand in the conditional chain. -/
def First.vec : First → Fin 6 → Nat
  | .beth a => fun j ↦ condBethIdx (a.vec j)
  | .tail k => ![0, k.val + 1, k.val + 1, 0, 0, k.val + 1]

private theorem succ_condChain (k : Fin 6) :
    Order.succ (condChain k.val) = condChain (k.val + 1) := by
  fin_cases k
  · exact Cardinal.succ_aleph0
  · change Order.succ (aleph.{0} 1) = aleph 2
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 2) = aleph 3
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 3) = aleph 4
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 4) = aleph 5
    rw [Cardinal.succ_aleph]
    norm_num
  · change Order.succ (aleph.{0} 5) = aleph 6
    rw [Cardinal.succ_aleph]
    norm_num

/-- Each first summand has the prescribed six cardinal functions. -/
theorem First.realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0})) (a : First) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = fun j ↦ condChain (a.vec j) := by
  cases a with
  | beth a =>
    refine ⟨a.space, a.instTop, a.instInf, a.instT2, ?_⟩
    rw [a.sound]
    exact funext fun j ↦ (condChain_condBethIdx (a.vec j)).symm
  | tail k =>
    have hs : Order.succ (condChain k.val) ≤ 𝔠 := by
      rw [succ_condChain k]
      exact condChain_le_continuum h (by omega)
    obtain ⟨X, t, hX, ht, hv⟩ := exists_finalSegTop_small (aleph0_le_condChain h k.val) hs
    refine ⟨X, t, hX, ht, ?_⟩
    rw [hv, succ_condChain k]
    funext j
    fin_cases j <;> rfl

/-- The first summand followed by a nonempty conditional sum. -/
abbrev Recipe := First × CondAtom × List CondAtom

/-- Take coordinatewise maxima in the common chain. -/
def vec (p : Recipe) (i : Fin 6) : Nat := max (p.1.vec i) (condRecipeVec p.2.1 p.2.2 i)

/-- Convert the levels to dense ranks, putting the continuum at level seven. -/
def rank (p : Recipe) : Rank8 :=
  denseRankNat8 ![0, 7, vec p 0, vec p 1, vec p 2, vec p 3, vec p 4, vec p 5]

/-- The rank calculation is sound for disjoint sums. -/
theorem rank_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0})) (p : Recipe) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p := by
  obtain ⟨X, t, hX, ht, hv⟩ := First.realised h p.1
  let Y := evalCondSpace h p.2.1 p.2.2
  have : Infinite Y := instInfEvalCond h p.2.1 p.2.2
  have : T2Space Y := instT2EvalCond h p.2.1 p.2.2
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
  have hvec (j : Fin 6) : classicSixVec (X ⊕ Y) j = condChain (vec p j) := by
    rw [classicSixVec_sum, congrFun hv j, congrFun (evalCondSpace_sound h p.2.1 p.2.2) j]
    exact ((condChain_strictMono h).monotone.map_max).symm
  have he : classicEightVec (X ⊕ Y) = fun i ↦ condChain
      ((![0, 7, vec p 0, vec p 1, vec p 2, vec p 3, vec p 4, vec p 5] : Fin 8 → Nat) i) := by
    funext i
    fin_cases i
    · exact condChain_zero.symm
    · exact condChain_seven.symm
    · exact hvec 0
    · exact hvec 1
    · exact hvec 2
    · exact hvec 3
    · exact hvec 4
    · exact hvec 5
  rw [he, denseRank8_comp_strictMono (condChain_strictMono h)]
  rfl

/-- Sums with one or two levels strictly between ℵ₀ and the continuum. -/
def shortRecipes : List Recipe := [
  (.beth (.punctNext 0), .niem 1, []),
  (.beth (.apexDenseOnePtKat 0), .niem 1, []),
  (.tail 0, .disc 0, []),
  (.tail 0, .sub 7, []),
  (.tail 0, .sorg 7, []),
  (.beth (.punctNext 0), .sig0 1, []),
  (.beth (.apexDenseOnePtKat 0), .sig0 1, []),
  (.beth (.punctNext 0), .prSub 1, []),
  (.beth (.apexDenseOnePtKat 0), .prSub 1, []),
  (.beth (.punctNext 0), .sig0 1, [.niem 7]),
  (.beth .bernBetaN, .sig0 1, []),
  (.beth (.apexKatDenseSig 0), .sig0 1, []),
  (.beth (.punctEq 1), .niem 1, []),
  (.beth (.apexSig0 1), .niem 1, []),
  (.beth (.punctNext 1), .niem 1, []),
  (.beth (.punctEq 2), .niem 1, []),
  (.beth (.apexSig0 2), .niem 1, []),
  (.beth (.punctNext 2), .niem 1, []),
  (.beth (.punctNext 0), .fort 1, []),
  (.beth (.apexDenseOnePtKat 0), .fort 1, []),
  (.beth (.punctNext 0), .disc 1, []),
  (.beth (.apexDenseOnePtKat 0), .disc 1, []),
  (.beth (.punctNext 0), .disc 1, [.niem 7]),
  (.beth .bernBetaN, .disc 1, []),
  (.beth (.apexKatDenseSig 0), .disc 1, []),
  (.beth (.punctEq 1), .fort 1, []),
  (.beth (.apexSig0 1), .fort 1, []),
  (.beth (.punctEq 1), .disc 1, []),
  (.beth (.apexSig0 1), .disc 1, []),
  (.beth (.punctNext 0), .disc 1, [.prSub 7]),
  (.beth (.punctNext 1), .fort 1, []),
  (.beth (.punctNext 1), .disc 1, []),
  (.beth (.punctNext 1), .disc 1, [.niem 7]),
  (.beth (.apexDenseOnePtKat 1), .disc 1, []),
  (.beth (.punctNext 1), .disc 1, [.katFilter 0]),
  (.beth (.punctEq 2), .fort 1, []),
  (.beth (.apexSig0 2), .fort 1, []),
  (.beth (.punctEq 2), .disc 1, []),
  (.beth (.apexSig0 2), .disc 1, []),
  (.beth (.punctEq 2), .disc 1, [.niem 7]),
  (.beth (.apexSig0 3), .disc 1, [.niem 7]),
  (.beth (.punctEq 3), .disc 1, [.katDenseSig 1]),
  (.beth (.punctNext 2), .fort 1, []),
  (.beth (.punctNext 2), .disc 1, []),
  (.beth (.punctNext 2), .disc 1, [.niem 7]),
  (.beth (.punctNext 3), .disc 1, [.katDenseSig 1]),
  (.beth (.apexDenseOnePtKat 2), .disc 1, []),
  (.beth (.punctNext 2), .disc 1, [.katDenseSig 1]),
  (.beth (.punctEq 4), .disc 1, [.katDenseSig 1]),
  (.beth (.apexSig0 5), .disc 1, [.katDenseSig 1]),
  (.beth (.punctNext 4), .disc 1, [.katDenseSig 1]),
  (.beth (.punctNext 0), .disc 1, [.fort 7]),
  (.beth (.apexFort 1), .disc 1, []),
  (.beth (.punctNext 1), .disc 1, [.fort 7]),
  (.beth (.punctEq 2), .disc 1, [.fort 7]),
  (.beth (.apexSig0 2), .disc 1, [.fort 7]),
  (.beth (.punctNext 2), .disc 1, [.fort 7]),
  (.beth (.punctNext 3), .disc 1, [.fort 10]),
  (.beth (.apexFort 2), .disc 1, []),
  (.beth (.punctNext 4), .disc 1, [.fort 10]),
  (.beth (.punctEq 5), .disc 1, [.fort 10]),
  (.beth (.apexSig0 5), .disc 1, [.fort 10]),
  (.beth (.punctNext 5), .disc 1, [.fort 10]),
  (.tail 0, .sub 2, []),
  (.tail 0, .sorg 2, []),
  (.tail 0, .sorg 2, [.sub 7]),
  (.beth (.punctNext 0), .sig0 1, [.niem 2]),
  (.beth (.apexDenseOnePtKat 0), .sig0 1, [.niem 2]),
  (.tail 1, .sig0 1, []),
  (.tail 1, .sig0 1, [.sub 7]),
  (.tail 1, .niem 1, []),
  (.tail 1, .niem 1, [.sub 7]),
  (.tail 1, .sig0 1, [.niem 1]),
  (.tail 1, .sig0 1, [.niem 1, .sub 7]),
  (.tail 1, .sig0 1, [.sorg 7]),
  (.tail 1, .niem 1, [.sorg 7]),
  (.tail 1, .sig0 1, [.niem 1, .sorg 7]),
  (.beth (.punctNext 0), .sig0 2, [.niem 1]),
  (.beth (.apexDenseOnePtKat 0), .sig0 2, [.niem 1]),
  (.beth (.punctNext 0), .disc 1, [.niem 2]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.niem 2]),
  (.tail 1, .adSub 1, []),
  (.tail 1, .adSub 1, [.sub 7]),
  (.tail 1, .fort 1, []),
  (.tail 1, .fort 1, [.sub 7]),
  (.tail 1, .disc 1, []),
  (.tail 1, .disc 1, [.sub 7]),
  (.tail 1, .disc 1, [.fort 1]),
  (.tail 1, .disc 1, [.fort 1, .sub 7]),
  (.tail 1, .adSub 1, [.sorg 7]),
  (.tail 1, .fort 1, [.sorg 7]),
  (.tail 1, .disc 1, [.sorg 7]),
  (.tail 1, .disc 1, [.fort 1, .sorg 7]),
  (.beth (.punctNext 0), .fort 1, [.sig0 2]),
  (.beth (.apexDenseOnePtKat 0), .fort 1, [.sig0 2]),
  (.beth (.punctNext 0), .disc 1, [.sig0 2]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.sig0 2]),
  (.beth (.punctNext 0), .disc 1, [.prSub 2]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.prSub 2]),
  (.beth (.punctNext 0), .disc 1, [.sig0 2, .niem 7]),
  (.beth .bernBetaN, .disc 1, [.sig0 2]),
  (.beth (.apexKatDenseSig 0), .disc 1, [.sig0 2]),
  (.beth (.punctEq 1), .disc 1, [.niem 2]),
  (.beth (.apexSig0 1), .disc 1, [.niem 2]),
  (.beth (.punctNext 1), .disc 1, [.niem 2]),
  (.beth (.punctEq 2), .disc 1, [.niem 2]),
  (.beth (.apexSig0 2), .disc 1, [.niem 2]),
  (.beth (.punctNext 2), .disc 1, [.niem 2]),
  (.beth (.punctNext 0), .disc 1, [.fort 2]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.fort 2]),
  (.beth (.punctEq 1), .disc 1, [.fort 2]),
  (.beth (.apexSig0 1), .disc 1, [.fort 2]),
  (.beth (.punctNext 1), .disc 1, [.fort 2]),
  (.beth (.punctEq 2), .disc 1, [.fort 2]),
  (.beth (.apexSig0 2), .disc 1, [.fort 2]),
  (.beth (.punctNext 2), .disc 1, [.fort 2])
]

/-- Sums with three to six levels strictly between ℵ₀ and the continuum. -/
def longRecipes : List Recipe := [
  (.tail 0, .sorg 2, [.sub 3]),
  (.tail 1, .sig0 1, [.sub 3]),
  (.tail 1, .niem 1, [.sub 3]),
  (.tail 1, .sig0 1, [.niem 1, .sub 3]),
  (.tail 1, .sig0 1, [.sorg 3]),
  (.tail 1, .sig0 1, [.sorg 3, .sub 7]),
  (.tail 1, .niem 1, [.sorg 3]),
  (.tail 1, .niem 1, [.sorg 3, .sub 7]),
  (.tail 1, .sig0 1, [.niem 1, .sorg 3]),
  (.tail 1, .sig0 1, [.niem 1, .sorg 3, .sub 7]),
  (.tail 2, .sig0 2, [.niem 1]),
  (.tail 2, .sig0 2, [.niem 1, .sub 7]),
  (.tail 2, .sig0 1, [.niem 2]),
  (.tail 2, .sig0 1, [.niem 2, .sub 7]),
  (.tail 2, .sig0 2, [.niem 1, .sorg 7]),
  (.tail 2, .sig0 1, [.niem 2, .sorg 7]),
  (.tail 1, .adSub 1, [.sub 3]),
  (.tail 1, .fort 1, [.sub 3]),
  (.tail 1, .disc 1, [.sub 3]),
  (.tail 1, .disc 1, [.fort 1, .sub 3]),
  (.tail 1, .adSub 1, [.sorg 3]),
  (.tail 1, .adSub 1, [.sorg 3, .sub 7]),
  (.tail 1, .fort 1, [.sorg 3]),
  (.tail 1, .fort 1, [.sorg 3, .sub 7]),
  (.tail 1, .disc 1, [.sorg 3]),
  (.tail 1, .disc 1, [.sorg 3, .sub 7]),
  (.tail 1, .disc 1, [.fort 1, .sorg 3]),
  (.tail 1, .disc 1, [.fort 1, .sorg 3, .sub 7]),
  (.beth (.punctNext 0), .disc 1, [.sig0 2, .niem 3]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.sig0 2, .niem 3]),
  (.tail 2, .fort 1, [.sig0 2]),
  (.tail 2, .fort 1, [.sig0 2, .sub 7]),
  (.tail 2, .disc 1, [.sig0 2]),
  (.tail 2, .disc 1, [.sig0 2, .sub 7]),
  (.tail 2, .disc 1, [.niem 2]),
  (.tail 2, .disc 1, [.niem 2, .sub 7]),
  (.tail 2, .fort 1, [.niem 2]),
  (.tail 2, .fort 1, [.niem 2, .sub 7]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2, .sub 7]),
  (.tail 2, .fort 1, [.sig0 2, .sorg 7]),
  (.tail 2, .disc 1, [.sig0 2, .sorg 7]),
  (.tail 2, .disc 1, [.niem 2, .sorg 7]),
  (.tail 2, .fort 1, [.niem 2, .sorg 7]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2, .sorg 7]),
  (.beth (.punctNext 0), .disc 1, [.sig0 3, .niem 2]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.sig0 3, .niem 2]),
  (.tail 2, .fort 1, [.adSub 2]),
  (.tail 2, .fort 1, [.adSub 2, .sub 7]),
  (.tail 2, .disc 1, [.adSub 2]),
  (.tail 2, .disc 1, [.adSub 2, .sub 7]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2, .sub 7]),
  (.tail 2, .disc 1, [.fort 2]),
  (.tail 2, .disc 1, [.fort 2, .sub 7]),
  (.tail 2, .fort 1, [.disc 2]),
  (.tail 2, .fort 1, [.disc 2, .sub 7]),
  (.tail 2, .fort 1, [.adSub 2, .sorg 7]),
  (.tail 2, .disc 1, [.adSub 2, .sorg 7]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2, .sorg 7]),
  (.tail 2, .disc 1, [.fort 2, .sorg 7]),
  (.tail 2, .fort 1, [.disc 2, .sorg 7]),
  (.beth (.punctNext 0), .disc 1, [.fort 2, .sig0 3]),
  (.beth (.apexDenseOnePtKat 0), .disc 1, [.fort 2, .sig0 3]),
  (.tail 1, .sig0 1, [.sorg 3, .sub 4]),
  (.tail 1, .niem 1, [.sorg 3, .sub 4]),
  (.tail 1, .sig0 1, [.niem 1, .sorg 3, .sub 4]),
  (.tail 2, .sig0 2, [.niem 1, .sub 4]),
  (.tail 2, .sig0 1, [.niem 2, .sub 4]),
  (.tail 2, .sig0 2, [.niem 1, .sorg 4]),
  (.tail 2, .sig0 2, [.niem 1, .sorg 4, .sub 7]),
  (.tail 2, .sig0 1, [.niem 2, .sorg 4]),
  (.tail 2, .sig0 1, [.niem 2, .sorg 4, .sub 7]),
  (.tail 1, .adSub 1, [.sorg 3, .sub 4]),
  (.tail 1, .fort 1, [.sorg 3, .sub 4]),
  (.tail 1, .disc 1, [.sorg 3, .sub 4]),
  (.tail 1, .disc 1, [.fort 1, .sorg 3, .sub 4]),
  (.tail 2, .fort 1, [.sig0 2, .sub 4]),
  (.tail 2, .disc 1, [.sig0 2, .sub 4]),
  (.tail 2, .disc 1, [.niem 2, .sub 4]),
  (.tail 2, .fort 1, [.niem 2, .sub 4]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2, .sub 4]),
  (.tail 2, .fort 1, [.sig0 2, .sorg 4]),
  (.tail 2, .fort 1, [.sig0 2, .sorg 4, .sub 7]),
  (.tail 2, .disc 1, [.sig0 2, .sorg 4]),
  (.tail 2, .disc 1, [.sig0 2, .sorg 4, .sub 7]),
  (.tail 2, .disc 1, [.niem 2, .sorg 4]),
  (.tail 2, .disc 1, [.niem 2, .sorg 4, .sub 7]),
  (.tail 2, .fort 1, [.niem 2, .sorg 4]),
  (.tail 2, .fort 1, [.niem 2, .sorg 4, .sub 7]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2, .sorg 4]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2, .sorg 4, .sub 7]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2, .sub 7]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3, .sub 7]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2, .sorg 7]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3, .sorg 7]),
  (.tail 2, .fort 1, [.adSub 2, .sub 4]),
  (.tail 2, .disc 1, [.adSub 2, .sub 4]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2, .sub 4]),
  (.tail 2, .disc 1, [.fort 2, .sub 4]),
  (.tail 2, .fort 1, [.disc 2, .sub 4]),
  (.tail 2, .fort 1, [.adSub 2, .sorg 4]),
  (.tail 2, .fort 1, [.adSub 2, .sorg 4, .sub 7]),
  (.tail 2, .disc 1, [.adSub 2, .sorg 4]),
  (.tail 2, .disc 1, [.adSub 2, .sorg 4, .sub 7]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2, .sorg 4]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2, .sorg 4, .sub 7]),
  (.tail 2, .disc 1, [.fort 2, .sorg 4]),
  (.tail 2, .disc 1, [.fort 2, .sorg 4, .sub 7]),
  (.tail 2, .fort 1, [.disc 2, .sorg 4]),
  (.tail 2, .fort 1, [.disc 2, .sorg 4, .sub 7]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3, .sub 7]),
  (.tail 3, .fort 1, [.disc 2, .niem 3]),
  (.tail 3, .fort 1, [.disc 2, .niem 3, .sub 7]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3, .sorg 7]),
  (.tail 3, .fort 1, [.disc 2, .niem 3, .sorg 7]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3, .sub 7]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3, .sub 7]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3, .sorg 7]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3, .sorg 7]),
  (.tail 2, .sig0 2, [.niem 1, .sorg 4, .sub 5]),
  (.tail 2, .sig0 1, [.niem 2, .sorg 4, .sub 5]),
  (.tail 2, .fort 1, [.sig0 2, .sorg 4, .sub 5]),
  (.tail 2, .disc 1, [.sig0 2, .sorg 4, .sub 5]),
  (.tail 2, .disc 1, [.niem 2, .sorg 4, .sub 5]),
  (.tail 2, .fort 1, [.niem 2, .sorg 4, .sub 5]),
  (.tail 2, .disc 1, [.sig0 2, .niem 2, .sorg 4, .sub 5]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2, .sub 5]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3, .sub 5]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2, .sorg 5]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2, .sorg 5, .sub 7]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3, .sorg 5]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3, .sorg 5, .sub 7]),
  (.tail 2, .fort 1, [.adSub 2, .sorg 4, .sub 5]),
  (.tail 2, .disc 1, [.adSub 2, .sorg 4, .sub 5]),
  (.tail 2, .disc 1, [.fort 1, .adSub 2, .sorg 4, .sub 5]),
  (.tail 2, .disc 1, [.fort 2, .sorg 4, .sub 5]),
  (.tail 2, .fort 1, [.disc 2, .sorg 4, .sub 5]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3, .sub 5]),
  (.tail 3, .fort 1, [.disc 2, .niem 3, .sub 5]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3, .sorg 5]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3, .sorg 5, .sub 7]),
  (.tail 3, .fort 1, [.disc 2, .niem 3, .sorg 5]),
  (.tail 3, .fort 1, [.disc 2, .niem 3, .sorg 5, .sub 7]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3, .sub 5]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3, .sub 5]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3, .sorg 5]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3, .sorg 5, .sub 7]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3, .sorg 5]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3, .sorg 5, .sub 7]),
  (.tail 3, .disc 1, [.sig0 3, .niem 2, .sorg 5, .sub 6]),
  (.tail 3, .disc 1, [.sig0 2, .niem 3, .sorg 5, .sub 6]),
  (.tail 3, .disc 1, [.fort 2, .sig0 3, .sorg 5, .sub 6]),
  (.tail 3, .fort 1, [.disc 2, .niem 3, .sorg 5, .sub 6]),
  (.tail 3, .disc 1, [.fort 2, .adSub 3, .sorg 5, .sub 6]),
  (.tail 3, .fort 1, [.disc 2, .adSub 3, .sorg 5, .sub 6])
]

/-- Recipes ordered by the key of their resulting rank. -/
def recipes : List Recipe := shortRecipes ++ longRecipes

end GapSum

/-- Additional profiles realised by sums under ℵ₆ < 𝔠. -/
def gapSums : List Rank8 := GapSum.recipes.map GapSum.rank

/-- The 277 profiles have strictly increasing keys and all violate the CH rule. -/
theorem gapSums_summary :
    gapSums.length = 277 ∧ isStrictlySorted (gapSums.map Rank8.key) = true ∧
      gapSums.all (fun r ↦ !r.isChRule) = true := by
  decide +kernel

/-- There are 277 sums in the list. -/
theorem gapSums_length : gapSums.length = 277 := gapSums_summary.1

/-- The profiles of the sums are distinct. -/
theorem gapSums_nodup : gapSums.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key gapSums gapSums_summary.2.1

/-- The continuum is above the first uncountable level in every profile of the list. -/
theorem gapSums_not_ch {r : Rank8} (hr : r ∈ gapSums) : r.isChRule = false := by
  simpa using List.all_eq_true.mp gapSums_summary.2.2 r hr

/-- Every listed sum is realised under ℵ₆ < 𝔠. -/
theorem gapSums_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ gapSums) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨p, _, rfl⟩ := List.mem_map.mp hr
  exact GapSum.rank_realised h p

/-- The two consistent hypotheses give opposite answers for every listed profile. -/
theorem strict_independence_gapSums {r : Rank8} (hr : r ∈ gapSums) :
    (aleph.{0} 6 < (𝔠 : Cardinal.{0}) →
      ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
        denseRank8 (classicEightVec X) = r) ∧
    ((𝔠 : Cardinal.{0}) = aleph 1 →
      ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
        denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ gapSums_realised h hr,
    fun hCH X _ _ _ ↦ gapProfile_not_realised_of_ch hCH (gapSums_not_ch hr) X⟩

assert_standard_axioms gapSums_realised
assert_standard_axioms strict_independence_gapSums

end TopologyByExample.Cardinals

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.IndependentSums
section _Consolidated_002

/-!
# Profiles from the independent family in a cube

The refined cube with an apex and a Katětov summand gives a witness at
every infinite density. A Fort summand allows a choice of cellularity.
In six cases this eliminates the GCH hypothesis in the earlier recipes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.IndependentCube

/-- Index the chosen cellularity and density in a chain with continuum at index p. -/
def rank (p : ℕ) (kj : ℕ × ℕ) : Rank8 :=
  let k := kj.1
  denseRankNat8 ![0, p, kj.2, k, k + 3, k + 1, k + 3, k + 2]

theorem rank_realised {f : ℕ → Cardinal.{0}} (hf : StrictMono f) (h₀ : f 0 = ℵ₀)
    {p : ℕ} (hp : f p = 𝔠) (hpow : ∀ i, p ≤ i → f (i + 1) = 2 ^ f i)
    {k j : ℕ} (hk : p ≤ k) (hj : j ≤ k) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = rank p (k, j) := by
  have hμ := h₀.ge.trans (hf.monotone (Nat.zero_le j))
  have hle := hf.monotone hj
  have hκ := hμ.trans hle
  let X := IndepTailApex (BernsteinSigCant hκ)
    (BernsteinSigCant.discreteWitness (hκ := hκ)) ⊕ KatetovDenseSub (f k) (2 ^ f k)
  have : Infinite (KatetovDenseSub (f k) (2 ^ f k)) :=
    KatetovDenseSub.infinite hκ (cantor _).le le_rfl
  have hv : classicSixVec X =
      ![ℵ₀, f k, f (k + 3), f (k + 1), f (k + 3), f (k + 2)] := by
    rw [hpow (k + 2) (by omega), hpow (k + 1) (by omega), hpow k hk]
    exact classicSixVec_bernsteinSigCant_apex_sum_katetov hκ
  have hm : classicSixVec (FortCard (f j)) = ![f j, f j, f j, ℵ₀, f j, f j] := by
    ext i
    fin_cases i <;> simp [classicSixVec, FortCard.cellularity_eq hμ, FortCard.density_eq hμ,
      FortCard.weight_eq hμ, FortCard.lindelofDegree_eq, FortCard.character_eq hμ,
      FortCard.card_eq hμ]
  have hs : classicSixVec (X ⊕ FortCard (f j)) =
      ![f j, f k, f (k + 3), f (k + 1), f (k + 3), f (k + 2)] := by
    funext i
    rw [classicSixVec_sum, hv, hm]
    fin_cases i <;> simp [hμ, hle, hf.monotone (show j ≤ k + 3 by omega),
      hf.monotone (show j ≤ k + 2 by omega), h₀.ge.trans (hf.monotone (Nat.zero_le (k + 1)))]
  refine ⟨X ⊕ FortCard (f j), inferInstance, inferInstance, inferInstance, ?_⟩
  unfold rank
  rw [← denseRank8_comp_strictMono hf]
  congr 1
  funext i
  fin_cases i
  · exact h₀.symm
  · exact hp.symm
  · exact congrFun hs 0
  · exact congrFun hs 1
  · exact congrFun hs 2
  · exact congrFun hs 3
  · exact congrFun hs 4
  · exact congrFun hs 5

/-- Six unconditional profiles. -/
def ranks : List Rank8 := [(1, 0), (2, 0), (1, 1), (2, 1), (2, 2), (3, 2)].map (rank 1)

theorem ranks_realised {r : Rank8} (hr : r ∈ ranks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  obtain ⟨⟨k, j⟩, h, rfl⟩ := List.mem_map.mp hr
  simp at h
  apply rank_realised bethChain_strictMono bethChain_zero bethChain_one
    (fun i _ ↦ bethChain_succ i) <;> omega

/-- Two conditional profiles using a Fort space of size ℵ₁ strictly below the continuum. -/
def gaps : List Rank8 := [(7, 1), (8, 1)].map (rank 7)

theorem gaps_realised (h : aleph 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ gaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  have hp : ∀ i, 7 ≤ i → condChain (i + 1) = 2 ^ condChain i := by
    intro i hi
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hi
    rw [Nat.add_comm 7]
    exact bethChain_succ (n + 1)
  obtain ⟨⟨k, j⟩, hk, rfl⟩ := List.mem_map.mp hr
  simp at hk
  apply rank_realised (condChain_strictMono h) condChain_zero condChain_seven hp <;> omega

assert_standard_axioms ranks_realised
assert_standard_axioms gaps_realised

end TopologyByExample.Cardinals.IndependentCube

end
end _Consolidated_002
