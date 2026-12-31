/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.Forcing
import TopologyByExample.Forcing.Sequence.Nodes

/-!
# Semantics of the forcing predicates for random tree names

The syntactic predicates for a pruned tree of positive measure, membership in the
effective tree and inclusion between effective trees hold at a condition precisely
when their interpretations hold in every generic extension through that condition.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) applied the shared definitions and
separated the argument under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The level witnesses in the forcing relation ensure that the evaluated tree
has positive measure. -/
private theorem posMeas_of_forced_lower_bound (M : CTM.{u}) {book α τ p : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hτ : τ ∈ fsRndTreeNames M.carrier α)
    (hPos : ∀ q ∈ fsDomain M.carrier α, ZFSet.pair q p ∈ fsIterLe M.carrier book α →
      ∃ r ∈ fsDomain M.carrier α, ZFSet.pair r q ∈ fsIterLe M.carrier book α ∧
        ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
          ∀ w ∈ fsDomain M.carrier α, ZFSet.pair w r ∈ fsIterLe M.carrier book α →
            ∃ u ∈ fsDomain M.carrier α, ZFSet.pair u w ∈ fsIterLe M.carrier book α ∧
              ∃ f ∈ fsRndFinInjSet M.carrier, fsRndIsLevelInj k n f ∧
                fsRndInjInTree (fsDomain M.carrier α) (fsIterLe M.carrier book α) τ u f)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K) (hpK : p ∈ K) :
    0 < rndMeas (fsRndEvalTree τ (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K)) := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hτM : τ ∈ M.carrier := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinM : fsRndFinInjSet M.carrier ∈ M.carrier := fsRndFinInjSet_mem
  let MK := (M.extend Pα hK).carrier
  have hSubK : M.carrier ⊆ MK := subset_genericExtension Pα hK.toIsFilter.one_mem
  have hTMK := fsRndEvalTree_mem_ext hSubK hαM hτ
    (genericSet_mem_genericExtension Pα hK.toIsFilter)
  rw [fsRnd_posMeas_iff_finInj hSubK hTMK]
  have hP := Pα.P_mem
  have hl := Pα.le_mem
  have hInj : Definable2 M.carrier (fsRndInjInTree Pα.P Pα.le τ) :=
    definable_fsRndInjInTree (.const hP) (.const hl) (.const hτM) (.var 0) (.var 1)
  have hLevel := definable_fsRndIsLevelInj (M := M.carrier)
  have hd : Definable1 M.carrier fun r ↦
      ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, ∀ w ∈ Pα.P, ZFSet.pair w r ∈ Pα.le →
        ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧ ∃ f ∈ fsRndFinInjSet M.carrier,
          fsRndIsLevelInj k n f ∧ fsRndInjInTree Pα.P Pα.le τ u f := by zfdef [hInj, hLevel]
  obtain ⟨r, hrK, ⟨k, hk, hN⟩, -⟩ := hK.meets_definable_denseBelow hpK hd hPos
  refine ⟨k, hk, fun n hn ↦ ?_⟩
  have hkM := TransitiveModel.trans hW hk
  have hnM := TransitiveModel.trans hW hn
  have he : Definable1 M.carrier fun u ↦ ∃ f ∈ fsRndFinInjSet M.carrier,
      fsRndIsLevelInj k n f ∧ fsRndInjInTree Pα.P Pα.le τ u f := by zfdef [hInj, hLevel]
  obtain ⟨u, huK, ⟨f, hf, hInjF, hPr⟩, -⟩ :=
    hK.meets_definable_denseBelow hrK he (hN n hn)
  refine ⟨f, hf, hInjF, fun pr hpr ↦ ?_⟩
  obtain ⟨s, hs, a, ha, t, ht, hEq, hTm⟩ := hPr pr hpr
  exact ⟨s, hs, a, ha, t, ht, hEq,
    (fsRndTreeMem_iff_forall_generic M hBookM hBookFunc hαIns hτ
      (hK.toIsFilter.subset huK) ht).mp hTm K hK huK⟩

/-- Semantic equivalence for `fsRndTreeGood`. -/
theorem fsRndTreeGood_iff_forall_generic (M : CTM.{u}) {book α τ p : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hτ : τ ∈ fsRndTreeNames M.carrier α)
    (hp : p ∈ fsDomain M.carrier α) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    fsRndTreeGood M.carrier α (fsIterLe M.carrier book α) τ p ↔
      ∀ K : Set ZFSet.{u}, IsGeneric Pα K → p ∈ K →
        rndIsPrunedTree (fsRndEvalTree τ (genericSet Pα K)) ∧
          0 < rndMeas (fsRndEvalTree τ (genericSet Pα K)) := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hτM : τ ∈ M.carrier := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hMemIff := fun q (hq : q ∈ fsDomain M.carrier α) s (hs : s ∈ rndBinSeqs.{u}) =>
    fsRndTreeMem_iff_forall_generic M hBookM hBookFunc hαIns hτ hq hs
  have hmem := definable_fsInA_poset (P := Pα) hτM
  constructor
  · rintro ⟨hRoot, hPrune, hPos⟩ K hK hpK
    refine ⟨⟨⟨fsRndEvalTree_subset τ _, ?_⟩,
      (hMemIff p hp ∅ empty_mem_rndBinSeqs).mp hRoot K hK hpK, ?_⟩,
      posMeas_of_forced_lower_bound M hBookM hBookFunc hα2 hτ hPos hK hpK⟩
    · intro s hsT m hm hsub
      obtain ⟨hsB, c, hcτ, hcK⟩ := (mem_nameValue_genericSet hK).mp hsT
      obtain ⟨q, hqK, hqp, hq⟩ := exists_fsInA_of_mem hK.toIsFilter hcτ hcK hpK
      have hrB := restrict_mem_rndBinSeqs hsB hm hsub
      have hrM := TransitiveModel.trans hB hrB
      have hd : Definable1 M.carrier fun u ↦ FSInA Pα.P Pα.le τ u (restrict s m) :=
        hmem.app (.var 0) (.const hrM)
      obtain ⟨u, hu, huT, -⟩ := hK.meets_definable_denseBelow hqK hd fun v hv hvq ↦
        (hPrune v hv (Pα.le_trans hvq hqp) s hsB (FSInA.mono hq hvq)).1 m hm hsub
      exact (hMemIff u (hK.subset hu) _ hrB).mp huT K hK hu
    · intro s hsT
      obtain ⟨hsB, c, hcτ, hcK⟩ := (mem_nameValue_genericSet hK).mp hsT
      obtain ⟨q, hqK, hqp, hq⟩ := exists_fsInA_of_mem hK.toIsFilter hcτ hcK hpK
      have hsM := TransitiveModel.trans hB hsB
      have hd : Definable1 M.carrier fun u ↦
          ∃ b ∈ zfNat 2, FSInA Pα.P Pα.le τ u (insert (ZFSet.pair (dom s) b) s) := by
        zfdef [hmem]
      obtain ⟨u, hu, ⟨b, hb, ht⟩, -⟩ := hK.meets_definable_denseBelow hqK hd fun v hv hvq ↦
        (hPrune v hv (Pα.le_trans hvq hqp) s hsB (FSInA.mono hq hvq)).2
      exact ⟨b, hb, (hMemIff u (hK.subset hu) _ (snoc_mem_rndBinSeqs hsB hb)).mp ht K hK hu⟩
  · intro hAll
    refine ⟨(hMemIff p hp ∅ empty_mem_rndBinSeqs).mpr fun K hK hpK ↦ (hAll K hK hpK).1.2.1,
      fun q hqP hqp ↦ ?_, fun q hqP hqp ↦ ?_⟩
    · obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
      exact fsRndPrunes_of_generic hτM hK (hAll K hK (hK.upward hqK hp hqp)).1 hqK
    · obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
      have hpK := hK.toIsFilter.upward hqK hp hqp
      obtain ⟨r₀, hr₀K, k, hkW, hr₀⟩ :=
        exists_cond_forcing_posMeas M hBookM hBookFunc hα2 hτ hK
          (hAll K hK hpK).2
      obtain ⟨r, hrK, hrr₀, hrq⟩ := hK.toIsFilter.directed hr₀K hqK
      exact ⟨r, hK.toIsFilter.subset hrK, hrq, k, hkW, fun n hn w hw hwr =>
        hr₀ n hn w hw (Pα.le_trans hwr hrr₀)⟩

/-- Membership in the effective tree has a forcing witness in the generic filter
below any given member of that filter. If the named tree fails the positivity or
pruning test, some condition in the filter rules out every witness to this test. -/
theorem exists_cond_forcing_effMem (M : CTM.{u}) {book α e p ξ s : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (heFunc : ZFSet.IsFunc (aleph1In M.carrier) (fsRndTreeNames M.carrier α) e)
    (hξ : ξ ∈ aleph1In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K) (hpK : p ∈ K)
    (hs : s ∈ fsRndEffTree e (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K) ξ) :
    ∃ q ∈ K, ZFSet.pair q p ∈ fsIterLe M.carrier book α ∧
      fsRndEffMem M.carrier α (fsIterLe M.carrier book α) e q ξ s := by
  let P := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
  have hτ := apply_mem_codomain heFunc hξ
  by_cases h0 : ξ = ∅
  · exact ⟨p, hpK, P.le_refl p (hK.subset hpK),
      fun u hu _ ↦ ⟨u, hu, P.le_refl u hu, Or.inl h0⟩⟩
  let T := fsRndEvalTree (apply e ξ) (genericSet P K)
  by_cases hGood : rndIsPrunedTree T ∧ 0 < rndMeas T
  · have hsT : s ∈ T := by
      change s ∈ fsRndEffTree e (genericSet P K) ξ at hs
      rwa [fsRndEffTree, ite_eq_left ⟨h0, hGood⟩] at hs
    obtain ⟨_, c, hcτ, hcK⟩ := (mem_nameValue_genericSet hK).mp hsT
    obtain ⟨u, huK, huG⟩ := exists_cond_forcing_treeGood M hBookM hBookFunc hα2
      hτ hK hGood.1 hGood.2
    obtain ⟨v, hvK, hvu, hvp⟩ := hK.directed huK hpK
    obtain ⟨q, hqK, hqv, hq⟩ := exists_fsInA_of_mem hK.toIsFilter hcτ hcK hvK
    refine ⟨q, hqK, P.le_trans hqv hvp, fun w hw hwq ↦ ⟨w, hw, P.le_refl w hw,
      Or.inr (Or.inr ⟨?_, FSInA.mono hq hwq⟩)⟩⟩
    exact fsRndTreeGood_mono (fun _ _ _ a b ↦ P.le_trans a b)
      (P.le_trans hwq (P.le_trans hqv hvu)) huG
  · have hαM := TransitiveModel.trans aleph2In_mem hα2
    have hτM := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
    have hd : Definable1 M.carrier (fsRndTreeGood M.carrier α P.le (apply e ξ)) :=
      definable_fsRndTreeGood (.const hαM) (.const P.le_mem) (.const hτM) (.var 0)
    obtain ⟨q, hqK, hqp, hq | hq⟩ := hK.exists_decides hpK hd
    · exact (hGood ((fsRndTreeGood_iff_forall_generic M hBookM hBookFunc hα2 hτ
        (hK.subset hqK)).mp hq K hK hqK)).elim
    · exact ⟨q, hqK, hqp, fun w hw hwq ↦ ⟨w, hw, P.le_refl w hw,
        Or.inr (Or.inl fun v hv hvw ↦ hq v hv (P.le_trans hvw hwq))⟩⟩

/-- Semantic equivalence for `fsRndEffMem`. -/
theorem fsRndEffMem_iff_forall_generic (M : CTM.{u}) {book α e p ξ s : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (heFunc : ZFSet.IsFunc (aleph1In M.carrier) (fsRndTreeNames M.carrier α) e)
    (hp : p ∈ fsDomain M.carrier α) (hξ : ξ ∈ aleph1In M.carrier) (hs : s ∈ rndBinSeqs.{u}) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    fsRndEffMem M.carrier α (fsIterLe M.carrier book α) e p ξ s ↔
      ∀ K : Set ZFSet.{u}, IsGeneric Pα K → p ∈ K →
        s ∈ fsRndEffTree e (genericSet Pα K) ξ := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hτ : apply e ξ ∈ fsRndTreeNames M.carrier α := apply_mem_codomain heFunc hξ
  have hτM : apply e ξ ∈ M.carrier := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
  have hGoodIff := fun r (hr : r ∈ fsDomain M.carrier α) =>
    fsRndTreeGood_iff_forall_generic M hBookM hBookFunc hα2 hτ hr
  have hMemIff := fun r (hr : r ∈ fsDomain M.carrier α) =>
    fsRndTreeMem_iff_forall_generic M hBookM hBookFunc hαIns hτ hr hs
  have hGFixed : Definable1 M.carrier (fsRndTreeGood M.carrier α Pα.le (apply e ξ)) :=
    definable_fsRndTreeGood (.const hαM) (.const Pα.le_mem) (.const hτM) (.var 0)
  constructor
  · intro hEff K hK hpK
    have hP := Pα.P_mem
    have hl := Pα.le_mem
    have hξM := TransitiveModel.trans aleph1In_mem hξ
    have hsM := TransitiveModel.trans (rndBinSeqs_mem (M := M.carrier)) hs
    have hmem := definable_fsInA_poset (P := Pα) hτM
    have hd : Definable1 M.carrier fun r ↦ ξ = ∅ ∨
        (∀ u ∈ Pα.P, ZFSet.pair u r ∈ Pα.le → ¬ fsRndTreeGood M.carrier α Pα.le (apply e ξ) u) ∨
        (fsRndTreeGood M.carrier α Pα.le (apply e ξ) r ∧
          FSInA Pα.P Pα.le (apply e ξ) r s) := by zfdef [hGFixed, hmem]
    obtain ⟨r, hrK, h0 | hNotG | ⟨hG, hM⟩, -⟩ := hK.meets_definable_denseBelow hpK hd hEff
    · subst h0; rw [fsRndEffTree_empty]; exact hs
    · unfold fsRndEffTree; split_ifs with hCond
      · exfalso
        obtain ⟨u, huK, huG⟩ :=
          exists_cond_forcing_treeGood M hBookM hBookFunc hα2 hτ hK hCond.2.1 hCond.2.2
        obtain ⟨v, hvK, hvu, hvr⟩ := hK.toIsFilter.directed huK hrK
        exact hNotG v (hK.toIsFilter.subset hvK) hvr
          (fsRndTreeGood_mono (fun _ _ _ h1 h2 => Pα.le_trans h1 h2) hvu huG)
      · exact hs
    · unfold fsRndEffTree
      have hrP := hK.toIsFilter.subset hrK
      have hPrPos := (hGoodIff r hrP).mp hG K hK hrK
      have hsIn := (hMemIff r hrP).mp hM K hK hrK
      split_ifs
      · exact hsIn
      · exact hs
  · intro hAll q hqP hqp
    obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
    have hpK := hK.toIsFilter.upward hqK hp hqp
    obtain ⟨v, hvK, hvq, hv⟩ :=
      exists_cond_forcing_effMem M hBookM hBookFunc hα2 heFunc hξ hK hqK (hAll K hK hpK)
    obtain ⟨r, hrP, hrv, hr⟩ := hv v (hK.subset hvK) (Pα.le_refl v (hK.subset hvK))
    exact ⟨r, hrP, Pα.le_trans hrv hvq, hr⟩

/-- Semantic equivalence for `fsRndEffSub`: holds iff `fsRndEffTree e G_α ξ ⊆ fsRndEffTree e G_α η`
in every `M`-generic filter `G_α ∋ p` on `fsIterPoset M book α`. -/
theorem fsRndEffSub_iff_forall_generic (M : CTM.{u}) {book α e p ξ η : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (heFunc : ZFSet.IsFunc (aleph1In M.carrier) (fsRndTreeNames M.carrier α) e)
    (hp : p ∈ fsDomain M.carrier α) (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    fsRndEffSub M.carrier α (fsIterLe M.carrier book α) e p ξ η ↔
      ∀ K : Set ZFSet.{u}, IsGeneric Pα K → p ∈ K →
        fsRndEffTree e (genericSet Pα K) ξ ⊆ fsRndEffTree e (genericSet Pα K) η := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hEffIff := fun q (hq : q ∈ fsDomain M.carrier α) ζ (hζ : ζ ∈ aleph1In M.carrier)
      s (hs : s ∈ rndBinSeqs.{u}) =>
    fsRndEffMem_iff_forall_generic M hBookM hBookFunc hα2 heFunc hq hζ hs
  constructor
  · intro hSub K hK hpK s hsξ
    have hsB : s ∈ rndBinSeqs.{u} := (fsRndEffTree_isPrunedTree e _ ξ).1.1 hsξ
    obtain ⟨q, hqK, hqp, hqEff⟩ :=
      exists_cond_forcing_effMem M hBookM hBookFunc hα2 heFunc hξ hK hpK hsξ
    exact (hEffIff q (hK.toIsFilter.subset hqK) η hη s hsB).mp
      (hSub s hsB q (hK.toIsFilter.subset hqK) hqp hqEff) K hK hqK
  · intro hAll s hs q hqP hqp hqξ
    exact (hEffIff q hqP η hη s hs).mpr fun K hK hqK =>
      hAll K hK (hK.toIsFilter.upward hqK hp hqp) ((hEffIff q hqP ξ hξ s hs).mp hqξ K hK hqK)

end TopologyByExample.Forcing
