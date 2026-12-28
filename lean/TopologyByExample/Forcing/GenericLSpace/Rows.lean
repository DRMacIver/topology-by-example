/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Internal
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
import TopologyByExample.Forcing.GenericLSpace.Iterate
import TopologyByExample.Forcing.GenericLSpace.NodeSystems
import TopologyByExample.Forcing.RandomTreeIteration.Reals
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.Universe.Partition

/-!
# A compact L-space together with Souslin's hypothesis

Start from a model of the generalised continuum hypothesis with generic nodes and iterate with
finite supports in `ω₂` steps. The bookkeeping uses all ccc orders on `ω₁` which have countable
traces and keep the systems of sequences of nodes tight. All other stages use the poset of sequences
that avoid narrow sets.

The specialising posets of Souslin trees belong to the class, so there is no Souslin tree in the
last model. The systems stay tight, and the pairs of numbers which fit the tasks still catch the
columns; so the nodes give a compact L-space in the last model. As the stages have countable traces
or clustered colourings, a sequence with long constant runs keeps this property, and each sequence
of `ℵ₁` reals catches its own rows outside some unbounded set. Hence `𝔟 = 𝔰 = ℵ₁` and there is no
uncountable `Q`-set. The other stages make `cov(ℳ)` and `non(ℳ)` larger than `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile Hechler Narrow Approximation SubOstaszewski
open TopologyByExample.Forcing.CompactLSpaces TopologyByExample.Forcing.GenericLSpace

/-- There is an iteration which uses all orders in the class for a set of tight systems, whose
other stages use the poset of sequences that avoid narrow sets. In the last model `non(ℳ)` and
`cov(ℳ)` are larger than `ℵ₁`. -/
private theorem exists_keeping (M : CTM.{u}) (hGCH : GCHIn M.carrier) {J Y : ZFSet.{u}}
    (hJ : J ∈ M.carrier) (hY : Y ∈ M.carrier) :
    ∃ B : Book M, B.KeepsSystems J Y ∧ (∀ I, B.Traced I) ∧
      (∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
          FSBook.Always M B.mem B.func InClass (ZFSet.pair J Y) F hα) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F) ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
        ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
          ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨j, hj, hji⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  have hL : levels j ∈ M.carrier := by
    refine pairSep_mem (((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and ((PureDelta0.ball 2
      (PureDelta0.mem_dom 0 1)).and (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3))))).toDefinable2
        (M := M.carrier) [rndBinSeqs, j] ?_).of_iff fun _ _ ↦ Iff.rfl) omega_mem omega_mem
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨rndBinSeqs_mem, hj⟩
  obtain ⟨Φ, hΦ, hspec⟩ := Narrow.exists_property.{u}
  obtain ⟨B, hB, hhit, hBl⟩ := Book.exists_mixed M hGCH pureFormula_inClass hΦ (pair_mem hJ hY)
    (q := ZFSet.pair ZFSet.omega (ZFSet.pair FS (levels j)))
    (pair_mem omega_mem (pair_mem FS_mem hL)) fun B α hα K hK ↦ by
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      obtain ⟨R, hR, hRs, h⟩ := exists_isCopy (B.chIn_stage hCH hα hK) (hMK hL)
      rw [ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK] at hRs h
      exact ⟨R, hR, hRs, (hspec _ _ _ _ (hMK hL)).mpr h⟩
  have hcopy {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
      (h : B.Uses Φ (ZFSet.pair ZFSet.omega (ZFSet.pair FS (levels j))) hβ) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
      ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier ZFSet.omega FS (levels j)
        (B.rel hβ K) (aleph1In M.carrier) e :=
    (hspec (M.extend _ hK).carrier _ _ _ (subset_genericExtension _ hK.one_mem hL)).mp (h K hK)
  refine ⟨B, fun β hβ K hK ↦ (hB β hβ).imp (fun h ↦ h.keepingOrder hK) fun h ↦ ?_,
    fun I β hβ _ K hK ↦ ?_, hhit, fun G hG ↦ ?_⟩
  · obtain ⟨c, hc, hcl, hf⟩ := (good_of_isCopy hL hβ (hcopy hβ h)).2 K hK
    refine ⟨c, hc, hcl.func, fun n _ ξ _ η _ h1 h2 ↦ ?_⟩
    obtain ⟨ρ, hρ, h⟩ := hf {ξ, η} (Set.toFinite _) n (by
      rintro _ (rfl | rfl)
      exacts [h1, h2])
    exact ⟨ρ, hρ, h ξ (.inl rfl), h η (.inr rfl)⟩
  · rcases hB β hβ with h | h
    · exact .inr (.inl (h.keepingOrder hK).traces)
    · obtain ⟨c, hc, hcl, -⟩ := (good_of_isCopy hL hβ (hcopy hβ h)).2 K hK
      exact .inl ⟨c, hc, hcl⟩
  · refine not_meagreUniformity_and_not_meagreCovering hj hji hL (fun γ hγ ↦ ?_) hG
    obtain ⟨α, hα, hγα, h⟩ := hBl γ hγ
    exact ⟨α, hα, hγα, hcopy hα h⟩

/-- Catching in the model at a stage is kept in the final model. -/
private theorem catches_top {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
    (hB : ∀ I, B.Traced I) (hG : IsGeneric (B.poset B.index_top) G)
    {I : ZFSet.{u}} (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier I) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) (hK : IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ))
    {r E : ZFSet.{u}} (hE : ∀ e ∈ E, e ⊆ I) (hr : r ∈ (M.extend _ hK).carrier)
    (hEm : E ∈ (M.extend _ hK).carrier)
    (hs : Spined (M.extend _ hK).carrier (aleph1In M.carrier) I r E)
    (h : Catches (aleph1In M.carrier) r E (M.extend _ hK).carrier) :
    Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier :=
  Book.catches_extend_traced hI hIc (hB I) hE (B.index_lt hγ) hK hr hEm hs h _
    (isOrdinal_aleph2In.isTransitive _ hγ) B.index_top G hG rfl

/-- If all stages of a finite support iteration over a model of the continuum hypothesis have
countable traces or clustered colourings, then `𝔟 = 𝔰 = ℵ₁` in the final model, and there is no
uncountable `Q`-set. -/
private theorem small_of_traced {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
    (hCH : CHIn M.carrier) (hB : ∀ I, B.Traced I) (hG : IsGeneric (B.poset B.index_top) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
        ¬ ExistsQSetIn (M.extend _ hG).carrier :=
  B.small_of_catches hCH hG fun _ hγ hK _ hr _ hEm hE hs h ↦
    catches_top hB hG questions_mem isCountableIn_questions hγ hK hE hr hEm hs h

/-- A sequence which catches a family with spines in the ground model does so in the final model. -/
private theorem catches_ground {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
    (hB : ∀ I, B.Traced I) (hG : IsGeneric (B.poset B.index_top) G)
    {I : ZFSet.{u}} (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier I) {r E : ZFSet.{u}}
    (hE : ∀ e ∈ E, e ⊆ I) (hr : r ∈ M.carrier) (hEm : E ∈ M.carrier)
    (hs : Spined M.carrier (aleph1In M.carrier) I r E)
    (h : Catches (aleph1In M.carrier) r E M.carrier) :
    Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
  have h0 : ∅ ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  have hK : IsGeneric (B.poset (B.index_lt h0)) (B.res G ∅) :=
    Book.res_generic B.index_top (B.index_lt h0) (isOrdinal_aleph2In.isTransitive _ h0) hG
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  refine catches_top hB hG hI hIc h0 hK hE (hMK hr) (hMK hEm) (fun e he ↦ ?_) fun X hX hXs hXu ↦ ?_
  · obtain ⟨σ, hσ, h⟩ := hs e he
    exact ⟨σ, hMK hσ, h⟩
  · exact h X (Book.no_new_zero hK aleph1In_mem hX hXs) hXs hXu

/-- **A compact L-space with Souslin's hypothesis.** There is a model with a compact L-space in
which there is no Souslin tree and no uncountable `Q`-set, `𝔟 = 𝔰 = ℵ₁`, `non(ℳ), cov(ℳ) > ℵ₁` and
`2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_compactLSpace_noSouslin :
    ∃ N : CTM.{u}, CompactLSpaceIn N.carrier ∧ ¬ ExistsBinarySouslinTreeIn N.carrier ∧
      ¬ ExistsQSetIn N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ¬ MeagreUniformityEqAleph1In N.carrier ∧
      ¬ MeagreCoveringEqAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M₀, -, hGCH₀, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨M, -, -, hGCH, S, hg, hsp, p, hp, hpt, hcat⟩ := exists_ground M₀ hGCH₀
  have hCH := gchIn_implies_chIn hGCH
  have hY := isSystems_nodeSystems hsp
  obtain ⟨B, hB, hBt, hhit, hmeagre⟩ := exists_keeping M hGCH hY.mem_label hY.mem
  let P := B.poset B.index_top
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hnon, hcov⟩ := hmeagre G hG
  let N := M.extend P hG
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hs : M.carrier ⊆ N.carrier := subset_genericExtension _ hG.one_mem
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hL : CompactLSpaceIn N.carrier := by
    refine compactLSpaceIn_of_catches hg hs h1 (hB.allTight hY (allTight_nodeSystems hsp hg)
      B.index_top hG _ _ _ ((mem_nodeSystems hsp).mpr ⟨∅, h0, rfl⟩)) hp hpt fun e he ↦ ?_
    obtain ⟨F, hF, hFe, h⟩ := hcat e he
    exact ⟨F, hF, hFe, catches_ground hBt hG (prod_mem omega_mem omega_mem)
      (hasInjectionIn_card_prod_self omega_mem (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
      (fun _ h ↦ subset_of_mem_starts h) (fitRows_mem hg.mem hF finSets_mem hp
        (trans aleph1In_mem he))
      (starts_mem ZFSet.omega_zero) (spined_fitRows hFe) (h ∅ ZFSet.omega_zero)⟩
  obtain ⟨hb, hsp', hQ⟩ := small_of_traced hCH hBt hG
  have hnCH : ¬ CHIn N.carrier := mt chIn_implies_meagreCoveringEqAleph1In hcov
  have h2 : HasInjectionIn N.carrier (aleph2In N.carrier) (powersetIn N.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH
  obtain ⟨h3, h4, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  exact ⟨N, hL, hB.not_existsBinarySouslinTreeIn hsp hg hhit hG, hQ, hb, hsp', hnon, hcov, ⟨h2, h3⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h4 h2⟩

/-- **The row.** A model with a compact L-space has `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with
`2^ℵ₁ = 𝔠`, Souslin's hypothesis and no uncountable `Q`-set. -/
theorem UniverseProfile.holds_noSouslin_narrow_compactLSpace :
    ∃ N : CTM.{u}, (withoutTree false true false true true true false false).Holds N.carrier ∧
      CompactLSpaceIn N.carrier := by
  obtain ⟨M, hL, hST, hQ, hb, hs, hn, hcov, hc, hp⟩ := exists_ctm_compactLSpace_noSouslin.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd : ¬ DominatingNumberEqAleph1In M.carrier := fun h ↦ hcov
    (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In h)
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M, holds_of_cell ?_ (by simp [withoutTree, hST]) (by simp [withoutTree, withTree, hQ])
    (tower hQ) rfl rfl, hL⟩
  constructor <;> simp [withoutTree, withTree, *]

end TopologyByExample.Forcing
