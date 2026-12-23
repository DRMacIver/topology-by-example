/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.EfimovSpace.Bridge
public import TopologyByExample.Forcing.RandomSplitting.QSetRow
import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TreeSplittingRule
import all TopologyByExample.Forcing.EfimovSpace.Model

/-!
# Systems of nodes with refinements in the iteration with coding

The last model of the iteration with coding has a system of nodes with refinements. The proofs
repeat those of `IsBook.exists_often_sep` and `IsBook.refinedSplittingIn`, which use the iteration
only through the covering property and through the properties `IsNodeModel`.

* `IsCodingSetup.refinedSplittingIn`;
* `exists_ctm_refinedSplitting_nonMeagre_qSet`: the model with its profile;
* `exists_sentence_refutes_nonMeagre`: a sentence which holds in the model and refutes the
  properties `A`, `B` and `K` of the universe.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs UniverseProfile
open _root_.TopologyByExample.Forcing.EfimovTree

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
  {e b₀ c raw E L W s C D I : ZFSet.{u}}

/-- If `D` gives for each natural number `n` a place at which a branch leaves the branch `s`, then
some restriction of `s` separates `s` from infinitely many of these branches. -/
theorem _root_.TopologyByExample.IndependentSplitting.IsCodingSetup.exists_often_sep
    (S : IsCodingSetup M V e b₀ c raw E L W) (hB : IsCodingBook raw E L W B)
    (hV : CHIn V) (hG : IsGeneric (B.poset B.index_top) G) (hs : s ∈ St hG B.index_top)
    (hsO : s ⊆ aleph1In M.carrier)
    (hIe : ∀ b ∈ aleph1In M.carrier, ∀ c ∈ b, ∀ n ∈ ZFSet.omega.{u},
      Tr I b c n ↔ ZFSet.pair (ZFSet.pair b c) n ∈ e)
    (hCN : C ∈ St hG B.index_top)
    (hC : Along M (aleph1In M.carrier) I b₀ c (gs (G := G) B.index_top) s C)
    (hD : D ∈ St hG B.index_top)
    (hD₁ : ∀ n ∈ ZFSet.omega.{u}, ∃ d ∈ aleph1In M.carrier, ZFSet.pair n d ∈ D ∧
      ∀ d', ZFSet.pair n d' ∈ D → d' = d) :
    ∃ b ∈ aleph1In M.carrier, {n | n ∈ ZFSet.omega.{u} ∧ ∃ d, ZFSet.pair n d ∈ D ∧
      Sep C s d b}.Infinite := by
  have hN := ground_subset hG B.index_top
  have hT := aleph1_st hG B.index_top
  have hOM := aleph1In_mem (M := M.carrier)
  have hO := hN hOM
  have hω := omega_mem (M := St hG B.index_top)
  have hc := S.stationaryCoveringIn_dataSet hB hV hG hs hsO (empty_mem _)
    empty_subset_aleph1
  let R (n b : ZFSet.{u}) : Prop := ∃ d ∈ aleph1In M.carrier, ZFSet.pair n d ∈ D ∧ Sep C s d b
  have hV : ZFSet.pairSep R ZFSet.omega (aleph1In M.carrier) ∈ St hG B.index_top := by
    refine pairSep_mem (P := R) ?_ hω hO
    unfold R EfimovTree.Sep
    generalize aleph1In M.carrier = O at *
    tvdef
  have hm {n b : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      ZFSet.pair n b ∈ ZFSet.pairSep R ZFSet.omega (aleph1In M.carrier) ↔
        b ∈ aleph1In M.carrier ∧ R n b :=
    Filling.pair_mem_pairSep.trans (and_iff_right hn)
  obtain ⟨b, hb, h⟩ := hc.exists_often (hT.symm ▸ S.indexing) hω (fun _ h ↦ h)
    (Set.infinite_of_injective_forall_mem zfNat_injective zfNat_mem_omega) hV
    (fun n hn ↦ by
      obtain ⟨d, hd, h₁, h₂⟩ := hD₁ n hn
      rw [hT]
      have := trace_sep isOrdinal_aleph1In S.indexing hIe hC (h := dataSet M b₀ c
        (gs (G := G) B.index_top) s ∅) (fun b hb n hn ↦
          (isDataSet_dataSet b hb n hn).trans (by rw [pair_mem_realSet hb hn])) (d := d)
      convert this using 1
      ext b
      refine (hm hn).trans (and_congr_right fun _ ↦ ⟨fun ⟨d', _, h, h'⟩ ↦ h₂ d' h ▸ h', fun h ↦
        ⟨d, hd, h₁, h⟩⟩))
    fun n hn ↦
      let ⟨d, hd, h₁, _⟩ := hD₁ n hn
      ⟨d, (hm hn).mpr ⟨hd, d, hd, h₁, .inl rfl⟩⟩
  refine ⟨b, hT ▸ hb, h.mono ?_⟩
  rintro n ⟨hn, h⟩
  obtain ⟨-, d, -, h⟩ := (hm hn).mp h
  exact ⟨hn, d, h⟩

/-- **The last model of the iteration with coding has a system of nodes with refinements.** -/
theorem _root_.TopologyByExample.IndependentSplitting.IsCodingSetup.refinedSplittingIn
    (S : IsCodingSetup M V e b₀ c raw E L W) (hB : IsCodingBook raw E L W B)
    (hV : CHIn V) (hCH : CHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G) :
    RefinedSplittingIn (M.extend _ hG).carrier := by
  rw [← st_top hG]
  obtain ⟨I, hM, hIe⟩ := S.exists_isNodeModel hB hG hCH
  have hN := ground_subset hG B.index_top
  have h1 := aleph1_st hG B.index_top
  have hgs := gs_mem hG B.index_top
  have hO := aleph1In_mem (M := St hG B.index_top)
  have hIN := hN hM.num_mem
  have hdN := hN hM.blocks.mem
  have hcN := hN hM.code_mem
  refine ⟨I, hIN, _, realTriples_mem hN hgs hdN hcN, _, sideTriples_mem hN h1 hIN hgs hdN hcN,
    stages hG, stages_mem hG, isSystem hN h1 hM.num hIN hgs hdN hcN,
      fun s _ ρ _ σ _ ↦ stages_unique hG, fun Z hZ Y hY j hj h ↦ ?_,
        fun δ _ hδ γ hγ n hn i _ A hA Z hZ f hf g hg hF hbad ↦
          exists_refines hG hM hδ hγ hn hA hZ hf hg hF hbad⟩
  have hjN := trans hO hj
  obtain ⟨D, hD, hDm⟩ := exists_places hZ hY hjN h
  have hxN := row_mem hZ hjN
  have hxO : row (St hG B.index_top) Z j ⊆ aleph1In M.carrier := fun z hz ↦ h1 ▸ (mem_row.mp hz).1
  obtain ⟨C, hC, hCa⟩ := exists_along hN h1 hIN hgs hdN hcN hxN
  have hCN := ((mem_powersetIn (h1 ▸ prod_mem hO hO)).mp hC).1
  obtain ⟨b, hb, hinf⟩ := S.exists_often_sep hB hV hG hxN hxO hIe hCN hCa hD fun n hn ↦
    let ⟨d, hd, h₁, h₂, _⟩ := hDm n hn
    ⟨d, h1 ▸ hd, h₁, h₂⟩
  have hb' : b ∈ aleph1In (St hG B.index_top) := h1.symm ▸ hb
  refine ⟨b, hb', fun m hm ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨n, ⟨hn, d, hnd, hs⟩, hnm⟩ := hinf.exists_notMem_finite
    ((Set.finite_Iic m).image zfNat.{u})
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hmn : m < n := not_le.mp fun h ↦ hnm ⟨n, h, rfl⟩
  refine ⟨_, hn, zfNat_mem_iff.mpr hmn, ?_⟩
  obtain ⟨d₀, hd, -, huniq, hd₁, hd₂⟩ := hDm _ hn
  obtain rfl := huniq d hnd
  rintro (⟨h₁, h₂⟩ | ⟨q, hqb, h₁, h₂, s, -, hs', h₃⟩)
  · rcases hs with rfl | ⟨hdb, -⟩
    exacts [hd₁ h₂, hd₁ (h₁ _ hdb)]
  · have hqd : q = d := by
      rcases lt_trichotomy_aleph1 (mem_aleph1_trans hqb hb') hd with h | h | h
      exacts [(h₂ (hd₂ _ h)).elim, h, (hd₁ (h₁ _ h)).elim]
    subst hqd
    obtain rfl := (rowCut_iff hb').mp hs'
    rw [tr_sideTriples hN h1 hM.num hIN hgs hdN hcN hb' hxN hqb hCa] at h₃
    rcases hs with rfl | ⟨-, hs⟩
    · exact ZFSet.mem_irrefl _ hqb
    · exact hs (h₃.trans (mem_row.trans (and_iff_right hb')).symm)

/-- **The full row.** There is a model with the full profile of the row in which `𝔠 = ℵ₂`, the
independent splitting principle holds and there is a system of nodes with refinements. -/
theorem exists_ctm_refinedSplitting_nonMeagre_qSet :
    ∃ N : CTM.{u}, (withQSet true false true true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ IndependentSplittingIn N.carrier ∧
        RefinedSplittingIn N.carrier := by
  obtain ⟨M₀, M, e, d, c, raw, C, L, D, B, G, hG, S, hB, hCH₀, hGCH, hN, hc⟩ :=
    exists_ctm_codingIteration_profile.{u}
  exact ⟨_, hN, hc, S.independentSplittingIn hB hCH₀ hG,
    S.refinedSplittingIn hB hCH₀ (gchIn_implies_chIn hGCH) hG⟩

/-- **The failure of `A`, `B` and `K` with `non(ℳ) = ℵ₁` and an uncountable `Q`-set.** Some closed
sentence refutes `A`, `B` and `K` if it holds in the universe, and it holds in a model with a
Souslin tree, an uncountable `Q`-set, `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡 = cov(ℳ) = 𝔠 = ℵ₂`. -/
theorem exists_sentence_refutes_nonMeagre : ∃ φ : ZFFormula, φ.IsSentence ∧
    (Satisfies (Set.univ : Set ZFSet.{0}) φ →
      ¬ UniverseProperty.A ∧ ¬ UniverseProperty.B ∧ ¬ UniverseProperty.K) ∧
    ∃ N : CTM.{0}, (withQSet true false true true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Satisfies N.carrier φ := by
  obtain ⟨φ, hφ, h⟩ := RefinedSplittingIn.exists_sentence
  refine ⟨φ, hφ, fun hu ↦ ?_, ?_⟩
  · have ht := ((h _).mp hu).treeSplitting
    exact ⟨UniverseRules.treeSplitting_imp_not_A ht, UniverseRules.treeSplitting_imp_not_B ht,
      UniverseRules.treeSplitting_imp_not_K ht⟩
  · obtain ⟨N, hN, hc, -, hR⟩ := exists_ctm_refinedSplitting_nonMeagre_qSet.{0}
    exact ⟨N, hN, hc, (h _).mpr hR⟩

end TopologyByExample.Forcing.EfimovSpace
