/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept
public import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Hitting from an intermediate stage of a finite support iteration

An eventual hitting sequence may itself be added by the iteration. In the limit
argument, take the last common support coordinate at or above its starting
coordinate. A name for each individual test set then has its entire support
below that cut. This lets the two names be compared by amalgamation.

The proof adapts the ground-model argument of Claude (Anthropic's AI model) in
`Iteration.FiniteSupport.Kept`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FSFrame

open TransitiveModel

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book α β κ : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
  {X E T O : ZFSet.{u}}

/-- At a limit, use the tests from a fixed successor stage and the
approximations to the new set at that stage and all later successors. -/
theorem eventuallyHits_from_successors (hα : α ∈ insert I.L I.L)
    (hccc : HasCCC M.carrier (I.poset book hb hbf α hα)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hκ : κ ∈ α) (hs : insert κ κ ∈ insert I.L I.L)
    (hK : IsGeneric (I.poset book hb hbf (insert κ κ) hs) (I.res G (insert κ κ)))
    (hc : HasCCC M.carrier (I.poset book hb hbf (insert κ κ) hs))
    (hX : X ∈ M.carrier) (hXc : IsCountableIn M.carrier X) (hT : T ∈ (M.extend _ hK).carrier)
    (hO : O ∈ M.carrier) (hOo : ZFSet.IsOrdinal O) (hOb : ∀ K ∈ (M.extend _ hG).carrier,
      IsCountableIn (M.extend _ hG).carrier K → K ⊆ O → ∃ ξ ∈ O, K ⊆ ξ)
    (h : ∀ γ ∈ α, κ ∈ insert γ γ → ∀ hγ : insert γ γ ∈ insert I.L I.L,
      ∀ hL : IsGeneric (I.poset book hb hbf (insert γ γ) hγ) (I.res G (insert γ γ)),
        EventuallyHits (M.extend _ hL).carrier X E T O) :
    EventuallyHits (M.extend _ hG).carrier X E T O := by
  intro D hD hDX hl
  obtain ⟨F, hF, hFα, hFD, S, hS, hSc, hSα, hFS⟩ := I.exists_code hα hccc hG hX hXc hD
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hαM := I.stage_mem hα
  have hP := I.conds_mem hαM
  have hαo := I.ordinal hα
  have hFM := hsub hF
  have hXM := hsub hX
  have hTM := I.extension_res_subset hb hbf hα hs hG hK hT
  have hOM := hsub hO
  have hg : genericSet (I.poset book hb hbf α hα) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hκM := trans hαM hκ
  let J := insert κ (ZFSet.sep (fun γ ↦ κ ∈ insert γ γ) S)
  have hJ' : ZFSet.sep (fun γ ↦ κ ∈ insert γ γ) S ∈ M.carrier :=
    sep_mem_of_definable (by zfdef) hS
  have hJ : J ∈ M.carrier := insert_mem hκM hJ'
  have hJc : IsCountableIn M.carrier J :=
    isCountableIn_insert hκM hJ' (isCountableIn_of_subset hJ' hS ZFSet.sep_subset hSc)
  have hJα {γ} (hγ : γ ∈ J) : γ ∈ α ∧ κ ∈ insert γ γ := by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
    · exact ⟨hκ, ZFSet.mem_insert _ _⟩
    exact ⟨hSα (ZFSet.mem_sep.mp hγ).1, (ZFSet.mem_sep.mp hγ).2⟩
  -- The approximations at the successors of the members of the support.
  let R (γ ξ : ZFSet.{u}) := ∀ η ∈ O, ξ ∈ η → ∀ a ∈ ran T, ZFSet.pair η a ∈ T → ∃ i ∈ a, i ∈ X ∧
    ∃ q ∈ apply F i, restrict q (insert γ γ) ∈ genericSet (I.poset book hb hbf α hα) G
  have hR : Definable2 (M.extend _ hG).carrier R := by unfold R; zfdef
  obtain ⟨ρ, hρ, hhit⟩ := exists_bound_of_definable hOM omega_mem hOb (hsub hJ)
    (let ⟨e, he, hi⟩ := hJc; ⟨e, hsub he, hi⟩) hR fun γ hγ ↦ by
      obtain ⟨hδ, hδα⟩ := I.succ_stage hα (hJα hγ).1
      have hL : IsGeneric (I.poset book hb hbf (insert γ γ) hδ) (I.res G (insert γ γ)) :=
        I.iter_generic_restrict hb hbf hα hδ hδα hG
      have hsK : M.carrier ⊆ (M.extend _ hL).carrier := subset_genericExtension _ hL.one_mem
      have hgK : genericSet (I.poset book hb hbf (insert γ γ) hδ) (I.res G (insert γ γ)) ∈
        (M.extend _ hL).carrier := genericSet_mem_genericExtension _ hL.toIsFilter
      have hδK := hsK (I.stage_mem hδ)
      have hFK := hsK hF
      obtain ⟨ξ, hξ, hc⟩ := h γ (hJα hγ).1 (hJα hγ).2 hδ hL (ZFSet.sep (fun i ↦ ∃ q ∈ apply F i,
        restrict q (insert γ γ) ∈ genericSet (I.poset book hb hbf (insert γ γ) hδ)
          (I.res G (insert γ γ))) X) (sep_mem_of_definable (by zfdef) (hsK hX)) ZFSet.sep_subset
        fun e he ↦ by
          obtain ⟨i, hie, hi⟩ := hl e he
          obtain ⟨q, hq, hqF⟩ := (hFD i (hDX hi)).mp hi
          exact ⟨i, hie, ZFSet.mem_sep.mpr ⟨hDX hi, q, hqF, (mem_genericSet hL.subset).mpr
            (I.restrict_mem_res hb hbf hG hδα hδ hq)⟩⟩
      refine ⟨ξ, hξ, fun η hη hlt a _ ha ↦ ?_⟩
      obtain ⟨i, hi, hi'⟩ := hc η hη hlt a ha
      obtain ⟨hiX, q, hqF, hq⟩ := ZFSet.mem_sep.mp hi'
      exact ⟨i, hi, hiX, q, hqF,
        (mem_genericSet hG.subset).mpr ((mem_genericSet hL.subset).mp hq).1⟩
  refine ⟨ρ, hρ, fun η hη hρη a ha ↦ ?_⟩
  by_contra hno
  -- Compare two names. The name for a uses only the initial segment.
  have haK := trans (ran_mem hT) (mem_ran.mpr ⟨η, ha⟩)
  obtain ⟨U, hU, hUs, hUa, -⟩ := I.exists_code hs hc hK hX hXc haK
  have hle := (I.poset book hb hbf α hα).le_mem
  let Rα := (I.poset book hb hbf α hα).le
  let D₀ := ZFSet.sep (fun r ↦ ∃ i ∈ X, (∃ q ∈ apply F i, ZFSet.pair r q ∈ Rα) ∧
    ∃ t ∈ apply U i, ZFSet.pair r t ∈ Rα) (I.conds α)
  have hD₀ : D₀ ∈ M.carrier := by unfold D₀ Rα; exact sep_mem_of_definable (by zfdef) hP
  obtain ⟨p, hp, -, hav⟩ := exists_cond_avoiding_of_generic _ hG hG.one_mem hD₀
    fun r hr hrG ↦ by
      obtain ⟨-, i, hiX, ⟨q, hqF, hrq⟩, t, htU, hrt⟩ := ZFSet.mem_sep.mp hr
      have ht := hUs i hiX htU
      have htG := hG.upward hrG (I.conds_mono (I.stage_mem hs) hαM
        (I.succ_stage hα hκ).2 ht) hrt
      exact hno ⟨i, (hUa i hiX).mpr ⟨t, ⟨htG, ht⟩, htU⟩,
        (hFD i hiX).mpr ⟨q, hG.upward hrG (hFα i hiX hqF) hrq, hqF⟩⟩
  have hpd := (I.mem_conds hαM).mp (hG.subset hp)
  have hpM := trans hP (hG.subset hp)
  have ho (γ) (hγ : γ ∈ insert κ (dom p)) : ZFSet.IsOrdinal γ := by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
    exacts [hαo.mem hκ, hαo.mem (I.mem_dom_or_lt hα (hG.subset hp) hγ)]
  rcases exists_last_mem (S := J) (isFiniteIn_insert hκM (dom_mem hpM) hpd.2.2.2) ho with
    hn | ⟨γ, -, hγ, hm⟩
  · exact hn κ (ZFSet.mem_insert _ _) (ZFSet.mem_insert _ _)
  obtain ⟨hγα, hκγ⟩ := hJα hγ
  obtain ⟨hδ, hδα⟩ := I.succ_stage hα hγα
  have hκδ : insert κ κ ⊆ insert γ γ := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [hκγ, (I.ordinal hδ).isTransitive _ hκγ hx]
  obtain ⟨ξ, hξ, hh⟩ := hhit γ hγ
  obtain ⟨i, hi, hiX, q, hq, hqG⟩ := hh η hη ((hOo.mem hη).isTransitive _ hρη hξ) a
    (mem_ran.mpr ⟨η, ha⟩) ha
  obtain ⟨t, htG, ht⟩ := (hUa i hiX).mp hi
  have hqα := hFα i hiX hq
  have hd : dom p ∩ dom q ⊆ insert γ γ := by
    intro z hz
    obtain ⟨hpz, hqz⟩ := ZFSet.mem_inter.mp hz
    rcases (hαo.mem hκ).mem_trichotomous
        (hαo.mem (I.mem_dom_or_lt hα (hG.subset hp) hpz)) with h | h | h
    · exact hm z (ZFSet.mem_insert_of_mem _ hpz) (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_sep.mpr ⟨hFS i hiX q hq hqz, ZFSet.mem_insert_of_mem _ h⟩))
    · exact h ▸ hκγ
    · exact hκδ (ZFSet.mem_insert_of_mem _ h)
  obtain ⟨p', hp', hp'p, hp't⟩ := hG.directed hp htG.1
  obtain ⟨r, hr, hrp', hrq⟩ := hG.directed hp' ((mem_genericSet hG.subset).mp hqG)
  have h1 := I.iter_le_restrict hα hδ hδα
    ((I.poset book hb hbf α hα).le_trans hrp' hp'p)
  have h2 := I.iter_le_restrict hα hδ hδα hrq
  rw [I.restrict_eq_self (I.stage_mem hδ) (I.restrict_mem_conds hαM (I.stage_mem hδ) hδα hqα)]
    at h2
  have h3 := I.iter_le_restrict hα hδ hδα
    ((I.poset book hb hbf α hα).le_trans hrp' hp't)
  rw [I.restrict_eq_self (I.stage_mem hδ)
    (I.conds_mono (I.stage_mem hs) (I.stage_mem hδ) hκδ htG.2)] at h3
  have hrδ := (I.restrict_mem_res hb hbf hG hδα hδ hr).2
  let p₀ := restrict r (insert γ γ) ∪ (p \ restrict p (insert γ γ))
  obtain ⟨hp₀, he, hle₀, hle₁⟩ := I.iter_compat_of_le_restrict hα hδ hδα (hG.subset hp) hrδ h1
  have hd' : dom p₀ ∩ dom q ⊆ insert γ γ := by
    intro z hz
    obtain ⟨hpz, hqz⟩ := ZFSet.mem_inter.mp hz
    obtain ⟨v, hv⟩ := mem_dom.mp hpz
    rcases ZFSet.mem_union.mp hv with hv | hv
    · exact I.mem_dom_or_lt hδ hrδ (mem_dom.mpr ⟨v, hv⟩)
    exact hd (ZFSet.mem_inter.mpr ⟨mem_dom.mpr ⟨v, (ZFSet.mem_sdiff.mp hv).1⟩, hqz⟩)
  obtain ⟨w, hw, hwp, hwq⟩ := I.compat_of_restrict hb hbf (hα := hα) hδα hδ hp₀ hqα hd' hrδ
    (by rw [he]; exact (I.poset book hb hbf _ hδ).le_refl _ hrδ) h2
  have ht' := (I.iter_le_iff_of_mem hα hδ hδα hrδ
    (I.conds_mono (I.stage_mem hs) (I.stage_mem hδ) hκδ htG.2)).mpr h3
  have ht₀ := (I.poset book hb hbf α hα).le_trans hle₀ ht'
  exact hav w hw ((I.poset book hb hbf α hα).le_trans hwp hle₁)
    (ZFSet.mem_sep.mpr ⟨hw, i, hiX, ⟨q, hq, hwq⟩, t, ht,
      (I.poset book hb hbf α hα).le_trans hwp ht₀⟩)

end TopologyByExample.Forcing.FSFrame
