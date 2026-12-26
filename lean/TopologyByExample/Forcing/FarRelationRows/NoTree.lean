/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Alternation
public import TopologyByExample.Forcing.FarRelationRows.CohenModel
public import TopologyByExample.Forcing.FarRelationRows.TreeChain
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.ProperIteration.Souslin
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Free sequences without Souslin trees

We add to the iterands of `withFree B A` one more iterand, which destroys one guessed Souslin tree.
It is used at the stages `α + 2` for which `α` has no largest element. In the last model there are
no Souslin trees.

* `withTree B A`: the iterand which destroys guessed trees at these stages, and is `A` elsewhere.
* `noSouslinTree_withTree`: there are no Souslin trees in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect NamedOrder RowHitting SymmetricSystems
open MillerReflect

variable {M : CTM.{u}}

/-! ### The stages -/

variable (M) in
/-- The stages which come two steps after a stage without a largest element. -/
def thirds : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ γ ∈ β, (∀ w ∈ β, w = γ ∨ w ∈ γ) ∧
    ∃ α ∈ γ, (∀ w ∈ γ, w = α ∨ w ∈ α) ∧ NoLast α) (aleph2In M.carrier)

theorem thirds_mem : thirds M ∈ M.carrier :=
  sep_mem_of_definable (by unfold NoLast; zfdef) aleph2In_mem

/-- The set `x` is the largest element of `y`. -/
def Last (y x : ZFSet.{u}) : Prop := x ∈ y ∧ ∀ w ∈ y, w = x ∨ w ∈ x

theorem Last.unique {y x x' : ZFSet.{u}} (h : Last y x) (h' : Last y x') : x = x' := by
  rcases h.2 x' h'.1 with h1 | h1
  · exact h1.symm
  · rcases h'.2 x h.1 with h2 | h2
    exacts [h2, (ZFSet.mem_asymm h1 h2).elim]

theorem last_succ (x : ZFSet.{u}) : Last (insert x x) x :=
  ⟨ZFSet.mem_insert _ _, fun _ h ↦ ZFSet.mem_insert_iff.mp h⟩

/-- The largest element of a successor. -/
theorem eq_of_last {γ γ' : ZFSet.{u}} (h : γ' ∈ insert γ γ)
    (hm : ∀ w ∈ insert γ γ, w = γ' ∨ w ∈ γ') : γ' = γ :=
  Last.unique ⟨h, hm⟩ (last_succ γ)

theorem noLast_succ (x : ZFSet.{u}) : ¬ NoLast (insert x x) := fun h ↦ by
  obtain ⟨z, hz, hxz⟩ := h x (ZFSet.mem_insert _ _)
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  · exact ZFSet.mem_irrefl _ hxz
  · exact ZFSet.mem_asymm hz hxz

theorem succ_succ_mem_thirds {α : ZFSet.{u}}
    (hs : insert (insert α α) (insert α α) ∈ aleph2In M.carrier) :
    insert (insert α α) (insert α α) ∈ thirds M ↔ NoLast α := by
  refine ZFSet.mem_sep.trans ((and_iff_right hs).trans ⟨?_, fun h ↦
    ⟨_, ZFSet.mem_insert _ _, fun w hw ↦ ZFSet.mem_insert_iff.mp hw,
      α, ZFSet.mem_insert _ _, fun w hw ↦ ZFSet.mem_insert_iff.mp hw, h⟩⟩)
  rintro ⟨γ, hγ, hm, α', hα', hm', h⟩
  obtain rfl := eq_of_last hγ hm
  obtain rfl := eq_of_last hα' hm'
  exact h

/-- Above each stage there is a stage which is of none of the three kinds. -/
theorem exists_free_stage {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∉ limits M ∧ β ∉ nexts M ∧ β ∉ thirds M := by
  have hsub (x : ZFSet.{u}) : x ⊆ insert x x := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have h1 := succ_mem hα
  have h2 := succ_mem h1
  have h3 := succ_mem h2
  exact ⟨_, h3, (hsub _).trans ((hsub _).trans (hsub _)), succ_notMem_limits, fun h ↦
    noLast_succ _ ((succ_mem_nexts h3).mp h), fun h ↦
      noLast_succ _ ((succ_succ_mem_thirds h3).mp h)⟩

variable (M) in
/-- The stages which come three steps after a stage without a largest element. -/
def fourths : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ γ ∈ thirds M, γ ∈ β ∧ ∀ w ∈ β, w = γ ∨ w ∈ γ) (aleph2In M.carrier)

theorem fourths_mem : fourths M ∈ M.carrier := by
  have h := thirds_mem (M := M)
  exact sep_mem_of_definable (by zfdef) aleph2In_mem

theorem succ_mem_fourths {γ : ZFSet.{u}} (hs : insert γ γ ∈ aleph2In M.carrier) :
    insert γ γ ∈ fourths M ↔ γ ∈ thirds M := by
  refine ZFSet.mem_sep.trans ((and_iff_right hs).trans ⟨?_, fun h ↦
    ⟨γ, h, ZFSet.mem_insert _ _, fun w hw ↦ ZFSet.mem_insert_iff.mp hw⟩⟩)
  rintro ⟨γ', h, hγ, hm⟩
  exact eq_of_last hγ hm ▸ h

/-- The model of an earlier stage is contained in the model of a later stage. -/
theorem stage_mono {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
    (hG : IsGeneric (full S) G) {α β : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hβ : β ∈ aleph2In M.carrier) (h : α ⊆ β) :
    (stage hG hα).carrier ⊆ (stage hG hβ).carrier := by
  have hs := (csIterInclEmbedding M S (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert_of_mem _ hβ) h).genericExtension_subset (upTo (S := S) β G)
  rw [csIterInclEmbedding_preimage] at hs
  have he : {p | p ∈ (poset (S := S) hα).P ∧ p ∈ upTo (S := S) β G} = upTo (S := S) α G := by
    refine Set.ext fun p ↦ ⟨fun hp ↦ ⟨hp.1, hp.2.2⟩, fun hp ↦ ⟨hp.1, ?_, hp.2⟩⟩
    have hp' := (poset_iff (S := S) hα).mp hp.1
    exact (poset_iff (S := S) hβ).mpr ⟨hp'.1, hp'.2.trans h⟩
  change genericExtension M.carrier (poset (S := S) hα).P
    {p | p ∈ (poset (S := S) hα).P ∧ p ∈ upTo (S := S) β G} ⊆ _ at hs
  rw [he] at hs
  exact hs

/-! ### The iterand -/

variable (B : Book M) (A : CSIterSpec M (aleph2In M.carrier))

/-- **The iterand which destroys guessed trees.** -/
def withTree : CSIterSpec M (aleph2In M.carrier) :=
  mix (guessChoice pure_longChainF B).orders.spec A thirds_mem

variable {B A}

/-- Properties of both iterands are properties of the mixed iterand. -/
theorem supplies_mix {κ S : ZFSet.{u}} {A B : CSIterSpec M κ} (hS : S ∈ M.carrier)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hA : Supplies A Φ) (hB : Supplies B Φ) :
    Supplies (mix A B hS) Φ := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  by_cases hs : β ∈ S
  · simp only [mix, ite_eq_left hs] at h₁ h₂ h₃
    exact hA β hβ P ho Q h₁ h₂ h₃ K hK
  · simp only [mix, ite_eq_right hs] at h₁ h₂ h₃
    exact hB β hβ P ho Q h₁ h₂ h₃ K hK

theorem supplies_withTree_isPicIn (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) :
    Supplies (withTree B A) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_mix _ ((supplies_guess_isPicIn _ B).mono fun _ _ h ↦ h.1) hA

/-! ### The last model -/

section Final

variable (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hGCH : GCHIn M.carrier)

include hA hGCH

/-- The iterand at a stage of the third kind is a copy of the iterand which destroys a tree. -/
theorem withFree_third {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (h : β ∉ limits M)
    (h' : β ∉ nexts M) (ht : β ∈ thirds M) {K : Set ZFSet.{u}}
    (hK : IsGeneric (poset (S := withFree B (withTree B A)) hβ) K) :
    ∃ π, IsCopy ((csIterStageQ M (withFree B (withTree B A)) hβ).eval hK)
      ((guessChoice pure_longChainF B).orders.stagePoset _ rfl hK (trans aleph2In_mem hβ)) π := by
  have hA' := supplies_withTree_isPicIn (B := B) hA
  obtain ⟨hcc, hs', hpw, -, -, h2⟩ := stage_facts (allPic_withFree B hA') hGCH
    (small_withFree B hA' hGCH) hβ hK
  obtain ⟨Q, -, h₁, h₂, h₃⟩ :=
    (withTree B A).stage_forced β hβ (poset (S := withFree B (withTree B A)) hβ) rfl
  have he : Q.eval hK = (guessChoice pure_longChainF B).orders.stagePoset _ rfl hK
      (trans aleph2In_mem hβ) := by
    refine (guessChoice pure_longChainF B).orders.eval_eq (trans aleph2In_mem hβ) _ rfl _
      ?_ ?_ ?_ hK
    · exact h₁.trans (by simp only [withTree, mix, ite_eq_left ht])
    · exact h₂.trans (by simp only [withTree, mix, ite_eq_left ht])
    · exact h₃.trans (by simp only [withTree, mix, ite_eq_left ht])
  rw [eval_rest hβ hK h h', ← he]
  refine exists_isCopy hβ _ rfl hK hcc hs' hpw h2 Q h₁ h₂ fun x hx ↦ ?_
  rw [he] at hx
  have h3 : pairs (aleph2In (M.extend _ hK).carrier) ⊆
      PartitionForcing.Small (M.extend _ hK).carrier := pairs_small
  rw [h2] at h3
  exact h3 (mem_orderPoset.mp hx).1

/-- **The other stages.** At a stage of none of the three kinds the iterand is a copy of a poset
with all properties supplied by `A`. -/
theorem withFree_free {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hΦ : Supplies A Φ)
    (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (h : β ∉ limits M) (h' : β ∉ nexts M) (ht : β ∉ thirds M)
    {K : Set ZFSet.{u}} (hK : IsGeneric (poset (S := withFree B (withTree B A)) hβ) K) :
    ∃ Q, Φ (M.extend _ hK) Q ∧ ∃ π,
      IsCopy ((csIterStageQ M (withFree B (withTree B A)) hβ).eval hK) Q π := by
  have hA' := supplies_withTree_isPicIn (B := B) hA
  obtain ⟨hcc, hs', hpw, -, -, h2⟩ := stage_facts (allPic_withFree B hA') hGCH
    (small_withFree B hA' hGCH) hβ hK
  obtain ⟨Q, -, h₁, h₂, h₃⟩ :=
    (withTree B A).stage_forced β hβ (poset (S := withFree B (withTree B A)) hβ) rfl
  have h₁' := h₁
  have h₂' := h₂
  simp only [withTree, mix, ite_eq_right ht] at h₁' h₂' h₃
  refine ⟨Q.eval hK, hΦ β hβ _ rfl Q h₁' h₂' h₃ K hK, ?_⟩
  rw [eval_rest hβ hK h h']
  exact exists_isCopy hβ _ rfl hK hcc hs' hpw h2 Q h₁ h₂ (hs β hβ _ rfl Q h₁' h₂' h₃ K hK)

/-- **Arbitrarily late stages.** If the conditions of `A` are small, then every property supplied by
`A` which passes to copies holds at arbitrarily late stages of the iteration. -/
theorem cofinally_withTree {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier) (hΦ : Supplies A Φ)
    (hc : PassesToCopies Φ) : Cofinally (withFree B (withTree B A)) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, h, h', ht⟩ := exists_free_stage hα
  refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  obtain ⟨Q, hQ, π, C⟩ := withFree_free hA hGCH hΦ hs hβ h h' ht hK
  exact hc _ _ _ _ C hQ

/-- **There are no Souslin trees in the last model.** -/
theorem noSouslinTree_withTree {G : Set ZFSet.{u}}
    (hG : IsGeneric (full (withFree B (withTree B A))) G) :
    ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier := by
  rintro ⟨T, hT, hST⟩
  have hA' := supplies_withTree_isPicIn (B := B) hA
  have hAll := allPic_withFree B hA'
  have hCH := gchIn_implies_chIn hGCH
  have hS := small_withFree B hA' hGCH
  -- The tree belongs to an intermediate model, and so does a code for it.
  obtain ⟨α₀, hα₀, hTα⟩ := hAll.exists_stage_souslinTree hCH hG hT hST
  obtain ⟨hT₀, hS₀⟩ := hTα α₀ hα₀ fun _ h ↦ h
  obtain ⟨c, hc, hci⟩ := souslinTree_code hT₀ hS₀
  have hR := treeRel_mem hT₀ hc
  have hN₀ : (stage hG hα₀).carrier ⊆ (finalModel hG).carrier := stage_subset hG hα₀
  have hRs : treeRel (stage hG hα₀).carrier T c ⊆ ZFSet.prod
      (powersetIn (finalModel hG).carrier ZFSet.omega)
      (powersetIn (finalModel hG).carrier ZFSet.omega) := by
    rw [← treeRel_eq hN₀ hci]
    intro z hz
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  -- A later stage at which the relation is guessed.
  obtain ⟨l, hl, ⟨hlf, hls⟩, hll⟩ :=
    exists_list_of_small hGCH B.W_mem B.listing B.e_mem B.pairing hS
  obtain ⟨ν, -, -, hν, hνG⟩ := exists_guessing_relations hAll hCH B.g_mem B.guessing B.e_mem
    B.pairing hl hlf hls B.i_mem B.tripling
  have hα₀N : α₀ ∈ (finalModel hG).carrier := ground_subset hG (trans aleph2In_mem hα₀)
  obtain ⟨α, hα, hb, hQ, hdec⟩ := hνG G hG _ (hN₀ hR) hRs (fun _ y ↦ α₀ ⊆ y)
    (((PureDelta0.subset 2 1).toDefinable2 (M := (finalModel hG).carrier) [α₀]
      (by simp [hα₀N])).of_iff fun _ _ ↦ Iff.rfl)
    (fun _ _ ↦ ⟨α₀, hα₀, fun _ h ↦ h⟩) fun _ _ _ _ _ _ h h' ↦ h'.trans h
  have hαo : ZFSet.IsOrdinal α := isOrdinal_aleph2In.mem hα
  have hlast : NoLast α := fun y hy ↦ by
    have hyN := trans (ground_subset hG (trans aleph2In_mem hα)) hy
    obtain ⟨β, hβ, h⟩ := hb _ (singleton_mem hyN) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hy)
      (isCountableIn_singleton hyN)
    exact ⟨β, hβ, h (ZFSet.mem_singleton.mpr rfl)⟩
  have hle : α₀ ⊆ α := by
    obtain ⟨β, hβ, -⟩ := hb ∅ (empty_mem _) (ZFSet.empty_subset _)
      (hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _))
    obtain ⟨-, -, -, h⟩ := hQ β hβ
    exact h
  have hs1 := succ_mem hα
  have hs2 := succ_mem hs1
  have hs3 := succ_mem hs2
  have hsub (x : ZFSet.{u}) : x ⊆ insert x x := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hle2 := (hsub α).trans (hsub (insert α α))
  obtain ⟨hcc, hs, hpw, -, h1, h2⟩ := stage_facts hAll hGCH hS hs2 (generic_upTo hG hs2)
  obtain ⟨hTN, hSN⟩ := hTα _ hs2 (hle.trans hle2)
  have hN0 := stage_mono hG hα₀ hα hle
  have hN1 := stage_mono hG hα hs2 hle2
  let N := stage hG hs2
  have hcN : c ∈ N.carrier := hN1 (hN0 hc)
  have hciN : IsInjection T (powersetIn N.carrier ZFSet.omega) c := by
    refine ⟨⟨fun z hz ↦ ?_, hci.1.2⟩, fun x hx y hy z _ h h' ↦
      hci.2 x hx y hy z (ZFSet.pair_mem_prod.mp (hci.1.1 h)).2 h h'⟩
    obtain ⟨s, hs, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hci.1.1 hz)
    obtain ⟨ha, ha'⟩ := (mem_powersetIn omega_mem).mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨hs, (mem_powersetIn omega_mem).mpr ⟨hN1 (hN0 ha), ha'⟩⟩
  -- The guess is the relation of the tree.
  have hY : val (upTo (S := withFree B (withTree B A)) α G) (apply ν α) ∈
      (stage hG hα).carrier :=
    ⟨_, trans (codes_mem _ triples_mem) (hν α hα).1, code_name _ triples_mem (hν α hα).1, rfl⟩
  have hαN : α ∈ (stage hG hα).carrier := ground_stage hG hα (trans aleph2In_mem hα)
  have hun {x : ZFSet.{u}} (hx : ZFSet.IsOrdinal x) : ZFSet.sUnion (insert x x) = x := by
    ext y
    refine ZFSet.mem_sUnion.trans ⟨?_, fun h ↦ ⟨x, ZFSet.mem_insert _ _, h⟩⟩
    rintro ⟨z, hz, hy⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    exacts [hy, hx.isTransitive.mem_trans hy hz]
  have hguess : decodeRel N.carrier
      (ZFSet.sUnion (ZFSet.sUnion (insert (insert α α) (insert α α))))
      (val (upTo (S := withFree B (withTree B A)) (insert (insert α α) (insert α α)) G)
        (guessName B (ZFSet.sUnion (ZFSet.sUnion (insert (insert α α) (insert α α))))
          (poset (S := withFree B (withTree B A)) hs2).P)) = treeRel N.carrier T c := by
    rw [hun (isOrdinal_aleph2In.mem hs1), hun hαo,
      show guessName B α (poset (S := withFree B (withTree B A)) hs2).P =
        guessName B α (csIterP M (withFree B (withTree B A)) (insert (insert α α) (insert α α)))
        from rfl, val_guessName_later B hG hα hs2 hle2 hll (hν α hα).1 (hν α hα).2,
      decodeRel_eq hN1 hαN hY, treeRel_eq (hN0.trans hN1) hci]
    exact ZFSet.ext fun z ↦ (hdec z).trans (and_iff_left_of_imp fun hz ↦ hN0 (trans hR hz))
  -- The next iterand adds a chain.
  have h3 : insert (insert α α) (insert α α) ∉ nexts M := fun h ↦
    noLast_succ _ ((succ_mem_nexts hs2).mp h)
  obtain ⟨H, hH, he⟩ := exists_split_upTo hG hs2 hs3
  obtain ⟨π, C⟩ := withFree_third hA hGCH hs2 succ_notMem_limits h3
    ((succ_succ_mem_thirds hs2).mpr hlast) (generic_upTo hG hs2)
  obtain ⟨H', hH', he'⟩ := C.exists_extend hH
  have ho1 : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hP : powersetIn N.carrier ZFSet.omega ∈ N.carrier := powersetIn_mem omega_mem
  have hRN := treeRel_mem hTN hcN
  have h := guess_of_poset pure_longChainF B (trans aleph2In_mem hs2) _ rfl (generic_upTo hG hs2)
    hcc hs hpw h1 h2 (b3SouslinTreePoset T hTN hSN) (souslinTree_small hTN hSN)
    (isPicIn_souslinTree hTN hSN) (totallyProper_souslinTree hTN hSN) (fun K hK ↦ by
      rw [hguess]
      have hsK : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact (longChainF_iff (hsK ho1) (hsK hP) (hsK hRN)).mpr
        (longChain_of_branch N hTN hSN hcN hciN hK)) hH'
  rw [hguess] at h
  have hsH : N.carrier ⊆ (N.extend _ hH').carrier := subset_genericExtension _ hH'.one_mem
  obtain ⟨f, hf, hfc⟩ := (longChainF_iff (hsH ho1) (hsH hP) (hsH hRN)).mp h
  have hf' : f ∈ (finalModel hG).carrier := stage_subset hG hs3 (by rw [he, ← he']; exact hf)
  exact not_souslinTree_of_longChain hT (hN₀ hc) hciN (stage_aleph1In_eq hG hAll hs2).symm hf' hfc
    hST

end Final

end TopologyByExample.Forcing.FarRelationRows
