/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.LastModel
import TopologyByExample.Forcing.FSRandom.Cichon
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.Sacks.Tree
import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.HechlerIteration.Reals

/-!
# The reals added by the poset of the empty relation

The poset which avoids the ideal of the empty relation assigns a finite set of forbidden values to
each finite sequence. A generic filter gives a function which dominates the functions of the ground
model, and a real which avoids its nowhere dense trees, as for Hechler forcing. If copies of this
poset are used cofinally often in an iteration of length `ω₂`, then neither the bounding number nor
the covering number of the meagre ideal is `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book Forcing.Hechler
open TopologyByExample.Forcing (fsIter_stage_generic_filter isOrdinal_omega)

section Stems

variable {N : Set ZFSet.{u}} [TransitiveModel N] {B R O e H : ZFSet.{u}}

private theorem not_caught {D : ZFSet.{u}} : ¬ Avoid.Caught B ∅ D := fun ⟨_, _, h, _⟩ ↦
  ZFSet.notMem_empty _ h

/-- The forbidden values are bounded by a function. -/
private theorem exists_bound {φ : ZFSet.{u}} (hφ : φ ∈ Avoid.small N B ∅) :
    ∃ f ∈ funsIn N FS.{u} ZFSet.omega.{u}, ∀ v ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u},
      ZFSet.pair v k ∈ φ → k ∈ apply f v := by
  obtain ⟨hφN, -, h⟩ := Avoid.mem_small.mp hφ
  have hw := omega_mem (M := N)
  obtain ⟨f, hf, hff, h1⟩ := exists_selector_of_definable (M := N) (I := FS) FS_mem hw
    (P := fun v m ↦ ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair v k ∈ φ → k ∈ m) (by tvdef) fun v hv ↦ by
      let D := ZFSet.sep (fun k ↦ ZFSet.pair v k ∈ φ) ZFSet.omega
      have hvN := trans (FS_mem (N := N)) hv
      have hD : D ∈ N := sep_mem_of_definable (by tvdef) hw
      have hn : ¬ Often (· ∈ D) := fun ho ↦ not_caught (h v hv D hD ZFSet.sep_subset ho fun k hk ↦
        (ZFSet.mem_sep.mp hk).2)
      unfold Often at hn
      push Not at hn
      obtain ⟨m, hm, h2⟩ := hn
      refine ⟨_, ZFSet.omega_succ hm, fun k hk hp ↦ ?_⟩
      have hko := isOrdinal_omega.mem hk
      have hmo := isOrdinal_omega.mem hm
      by_contra hkm
      rcases hko.mem_trichotomous hmo with h3 | rfl | h3
      · exact hkm (ZFSet.mem_insert_of_mem _ h3)
      · exact hkm (ZFSet.mem_insert _ _)
      · exact h2 k hk h3 (ZFSet.mem_sep.mpr ⟨hk, hp⟩)
  exact ⟨f, (mem_funsIn FS_mem hw).mpr ⟨hf, hff⟩, h1⟩

/-- The values below those of a function form a set of forbidden values. -/
private theorem exists_forbidden {f : ZFSet.{u}} (hf : f ∈ funsIn N FS.{u} ZFSet.omega.{u}) :
    ∃ φ ∈ Avoid.small N B ∅, ∀ v ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u},
      ZFSet.pair v k ∈ φ ↔ k ∈ apply f v := by
  have hw := omega_mem (M := N)
  have hF := FS_mem (N := N)
  obtain ⟨hfN, hff⟩ := (mem_funsIn hF hw).mp hf
  have hm {v k : ZFSet.{u}} (hv : v ∈ FS.{u}) (hk : k ∈ ZFSet.omega.{u}) :
      ZFSet.pair v k ∈ ZFSet.pairSep
        (fun v k ↦ ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair v m ∈ f ∧ k ∈ m) FS ZFSet.omega ↔
          k ∈ apply f v := by
    refine pair_mem_pairSep.trans ⟨fun ⟨_, _, m, _, h, hkm⟩ ↦ ?_, fun h ↦ ⟨hv, hk, _,
      apply_mem_codomain hff hv,
      pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hv), h⟩⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hff) h]
  refine ⟨_, Avoid.mem_small.mpr ⟨pairSep_mem ?_ hF hw, Filling.pairSep_subset,
    fun u hu D _ _ ho h ↦ ?_⟩, fun v hv k hk ↦ hm hv hk⟩
  · tvdef
  · obtain ⟨j, hj, hj1, hj2⟩ := ho _ (apply_mem_codomain hff hu)
    exact (ZFSet.mem_asymm hj1 ((hm hu hj).mp (h j hj2))).elim

/-- The stems of a generic filter are as for Hechler forcing. -/
private theorem exists_stems_copy (h : Avoid.IsCopy (Avoid.small N B ∅) R O e) (hB : B ∈ N)
    (hR : R ∈ N) (hO : O ∈ N) (he : e ∈ N) {K : Set ZFSet.{u}} [TransitiveModel K] (hNK : N ⊆ K)
    (hH : H ∈ K) (hHO : H ⊆ O)
    (hdir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D) :
    ∃ S ∈ K, IsStems N S := by
  have hFS : FS.{u} ∈ N := FS_mem
  have hF : Avoid.small N B ∅ ∈ N := Avoid.small_mem hB (empty_mem N)
  let S := ZFSet.sep (fun s ↦ ∃ ξ ∈ H, ∃ φ ∈ Avoid.small N B ∅,
    ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) FS
  have hS : S ∈ K := by
    have h1 := hNK hF
    have h2 := hNK he
    refine sep_mem_of_definable ?_ (hNK hFS)
    generalize Avoid.small N B ∅ = F at *
    tvdef
  refine ⟨S, hS, ZFSet.sep_subset, fun s hs t ht ↦ ?_, fun D hD hd ↦ ?_, fun f hf ↦ ?_⟩
  · obtain ⟨hsF, ξ, hξ, φ, hφ, hξs⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨htF, η, hη, ψ, hψ, hηt⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨ζ, hζ, h1, h2⟩ := hdir ξ hξ η hη
    obtain ⟨r, hr, χ, hχ, hζr⟩ := h.total ζ (hHO hζ)
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, ζ, hζ, χ, hχ, hζr⟩,
      ((h.le_iff ζ (hHO hζ) ξ (hHO hξ) r hr s hsF χ hχ φ hφ hζr hξs).mp h1).1,
      ((h.le_iff ζ (hHO hζ) η (hHO hη) r hr t htF χ hχ ψ hψ hζr hηt).mp h2).1⟩
  · let D' := ZFSet.sep (fun ξ ↦ ∃ s ∈ FS.{u}, ∃ φ ∈ Avoid.small N B ∅,
      ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧ s ∈ D) O
    have hD' : D' ∈ N := by
      refine sep_mem_of_definable ?_ hO
      generalize Avoid.small N B ∅ = F at *
      generalize FS = Q at *
      tvdef
    obtain ⟨ξ, hξ, hξD⟩ := hgen D' hD' fun ξ hξ ↦ by
      obtain ⟨s, hs, φ, hφ, hξs⟩ := h.total ξ hξ
      obtain ⟨f, hf, hfb⟩ := exists_bound hφ
      obtain ⟨t, htD, ht, hts⟩ := hd s hs f hf
      obtain ⟨η, hη, hηt⟩ := h.surj t ht φ hφ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, t, ht, φ, hφ, hηt, htD⟩, hη,
        (h.le_iff η hη ξ hξ t ht s hs φ hφ φ hφ hηt hξs).mpr ⟨hts.1, fun _ h ↦ h,
          fun v hv k hk hsv hvt hp ↦
            ZFSet.mem_irrefl _ (hts.2.2 v hv k hk hsv hvt (hfb v hv k hk hp))⟩⟩
    obtain ⟨-, s, hs, φ, hφ, hξs, hsD⟩ := ZFSet.mem_sep.mp hξD
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, ξ, hξ, φ, hφ, hξs⟩, hsD⟩
  · obtain ⟨φ, hφ, hφf⟩ := exists_forbidden (B := B) hf
    have hφN := trans hF hφ
    let D' := ZFSet.sep (fun ξ ↦ ∃ s ∈ FS.{u}, ∃ η ∈ O, ZFSet.pair η (ZFSet.pair s φ) ∈ e ∧
      ZFSet.pair ξ η ∈ R) O
    have hD' : D' ∈ N := by
      refine sep_mem_of_definable ?_ hO
      generalize FS = Q at *
      tvdef
    obtain ⟨ξ, hξ, hξD⟩ := hgen D' hD' fun ξ hξ ↦ by
      obtain ⟨s, hs, ψ, hψ, hξs⟩ := h.total ξ hξ
      have hχ := Avoid.union_small hφ hψ
      obtain ⟨η, hη, hηs⟩ := h.surj s hs _ hχ
      obtain ⟨θ, hθ, hθs⟩ := h.surj s hs φ hφ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, s, hs, θ, hθ, hθs,
        (h.le_iff η hη θ hθ s hs s hs _ hχ φ hφ hηs hθs).mpr
          (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))⟩,
        hη, (h.le_iff η hη ξ hξ s hs s hs _ hχ ψ hψ hηs hξs).mpr
          (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩
    obtain ⟨hξO, s, hs, η, hη, hηs, hξη⟩ := ZFSet.mem_sep.mp hξD
    obtain ⟨r, hr, ψ, hψ, hξr⟩ := h.total ξ hξO
    have hrs := (h.le_iff ξ hξO η hη r hr s hs ψ hψ φ hφ hξr hηs).mp hξη
    refine ⟨r, ZFSet.mem_sep.mpr ⟨hr, ξ, hξ, ψ, hψ, hξr⟩, fun t ht v hv k hk hrv hvt ↦ ?_⟩
    obtain ⟨htF, ξ', hξ', ψ', hψ', hξt⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨ζ, hζ, h1, h2⟩ := hdir ξ hξ ξ' hξ'
    obtain ⟨q, hq, χ, hχ, hζq⟩ := h.total ζ (hHO hζ)
    have h1 := (h.le_iff ζ (hHO hζ) ξ hξO q hq r hr χ hχ ψ hψ hζq hξr).mp h1
    have h2 := (h.le_iff ζ (hHO hζ) ξ' (hHO hξ') q hq t htF χ hχ ψ' hψ' hζq hξt).mp h2
    have h3 := (h1.trans hrs hq hr).2.2 v hv k hk (hrs.1.trans hrv) (hvt.trans h2.1)
    rw [hφf v hv k hk] at h3
    have ho := isOrdinal_omega.mem (apply_mem_codomain ((mem_funsIn hFS omega_mem).mp hf).2 hv)
    rcases ho.mem_trichotomous (isOrdinal_omega.mem hk) with h4 | h4 | h4
    exacts [(isOrdinal_omega.mem hk).isTransitive _ h4, h4 ▸ fun _ h ↦ h, (h3 h4).elim]

end Stems

section Iteration

variable (M : CTM.{u}) {book fam : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

private theorem eval_bad {g : ZFSet.{u}} : fsEvalRel M.carrier (b3FBad M.carrier) g = ∅ := by
  refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
  obtain ⟨hz, t, ht, -⟩ := ZFSet.mem_sep.mp hz
  rw [apply_eq_of_mem (isFunction_of_isFunc ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp b3FBad_mem_fsNicePreorders).2)
      (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)] at ht
  exact ZFSet.notMem_empty _ ht

/-- The next real after a stage dominates the functions of that stage, and its parities avoid the
nowhere dense trees of that stage. -/
private theorem exists_reals_copy (hfam : fam ∈ M.carrier) {β E : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier)
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    (hcopy : Avoid.AlwaysCopy M hb hbf fam (b3FBad M.carrier) (apply book β) hβ)
    (hEM : E ∈ M.carrier) (hE : Often (· ∈ E)) (hE' : Often (· ∉ E)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hK : IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β)) :
    (∃ h ∈ omegaFunsIn (M.extend _ hG).carrier, ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
      EventuallyLe f h) ∧
    ∃ c ∈ cantorRealsIn (M.extend _ hG).carrier, ∀ T ∈ (M.extend _ hK).carrier,
      IsNowhereDenseTree T → ¬ InTreeBody c T := by
  obtain ⟨H, hH, hHO, -, -, hdir, hgen⟩ := fsIter_stage_generic_filter M hb hbf hβ hgood hG
  obtain ⟨e, he, hc⟩ := hcopy _ hK
  rw [eval_bad] at hc
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hR := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub (apply_mem_codomain hbf hβ)
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hNK : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    fsIter_extend_subset hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ)
      (fun _ h ↦ isOrdinal_aleph2In.isTransitive _ hβ h) hK hG rfl
  obtain ⟨S, hS, h⟩ := exists_stems_copy hc (hsub hfam) hR (hsub aleph1In_mem) he hNK hH hHO hdir
    hgen
  exact ⟨⟨_, mem_omegaFunsIn.mpr ⟨sUnion_mem hS, h.isFunc hE hE'⟩, fun f hf ↦
    h.dominates hE hE' hf⟩, h.exists_cohen (hsub hEM) hE hE' hNK hS⟩

/-- If copies of the poset of the empty relation are used cofinally often, then neither the bounding
number nor the covering number of the meagre ideal is `ℵ₁`. -/
theorem not_bounding_and_not_meagreCovering (hCH : CHIn M.carrier) (hfam : fam ∈ M.carrier)
    (hcof : ∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
      Avoid.AlwaysCopy M hb hbf fam (ZFSet.prod (ZFSet.prod (aleph1In M.carrier)
        (aleph1In M.carrier)) {∅}) (apply book α) hα)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨A, hA, hs⟩ := Hechler.exists_eventuallySplits hCH
  obtain ⟨E, hEM, hE, hE'⟩ : ∃ E ∈ M.carrier, Often (· ∈ E) ∧ Often (· ∉ E) := by
    obtain ⟨ξ, hξ, h⟩ := hs _ hw fun m hm ↦
      ⟨_, ZFSet.omega_succ hm, ZFSet.mem_insert _ _, ZFSet.omega_succ hm⟩
    have hη := Forcing.succ_mem_aleph1 hξ
    obtain ⟨h1, h2⟩ := h _ hη (ZFSet.mem_insert _ _)
    exact ⟨_, Hechler.sec_mem hA hw (TransitiveModel.trans aleph1In_mem hη),
      h1.mono fun j hj h ↦ ZFSet.mem_sep.mpr ⟨hj, h.1⟩,
      h2.mono fun j hj h h' ↦ h.1 (ZFSet.mem_sep.mp h').2⟩
  have hwi {B : ZFSet.{u}} (hB : B ∈ M.carrier) (hc : IsCountableIn M.carrier B) :
      HasInjectionIn M.carrier B (aleph1In M.carrier) :=
    hasInjectionIn_trans hB hw aleph1In_mem hc (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  -- a stage of this kind after the one which contains a given family
  have hlate (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) :
      ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        (M.extend _ (FilteredBook.isGeneric_stage M hb hbf hβ hG)).carrier ⊆
          (M.extend _ (FilteredBook.isGeneric_stage M hb hbf hα hG)).carrier ∧
        Avoid.AlwaysCopy M hb hbf fam (b3FBad M.carrier) (apply book α) hα := by
    obtain ⟨α, hα, hβα, hc⟩ := hcof β hβ
    have hs := (isOrdinal_aleph2In.mem hα).isTransitive _ hβα
    refine ⟨α, hα, fsIter_extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hα)
      (ZFSet.mem_insert_of_mem _ hβ) hs (FilteredBook.isGeneric_stage M hb hbf hβ hG)
        (FilteredBook.isGeneric_stage M hb hbf hα hG) (Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1.1, h.2⟩,
        fun h ↦ ⟨⟨h.1, ?_⟩, h.2⟩⟩), hc⟩
    exact fsDomain_mono (trans aleph2In_mem hβ) (trans aleph2In_mem hα) hs h.2
  constructor
  · rintro ⟨F, hF, hFi, hFs, hFu⟩
    have hww := prod_mem hw hw
    obtain ⟨β, hβ, hFβ⟩ := fsIter_aleph1_subset_stage M hb hbf hww (hwi hww
      (hasInjectionIn_card_prod_self hw (isCardinalIn_alephNatIn 0) fun _ h ↦ h)) hG hF
      (fun f hf ↦ (mem_powersetIn (hsub hww)).mpr ⟨(mem_omegaFunsIn.mp (hFs hf)).1,
        (mem_omegaFunsIn.mp (hFs hf)).2.1⟩) hFi
    obtain ⟨α, hα, hβα, hc⟩ := hlate β hβ
    obtain ⟨⟨h, hh, hd⟩, -⟩ := exists_reals_copy M hb hbf hfam hα
      (hc.stageGood M hb hbf hfam b3FBad_mem_fsNicePreorders (apply_mem_codomain hbf hα)).1 hc hEM
        hE hE' hG (FilteredBook.isGeneric_stage M hb hbf hα hG)
    obtain ⟨f, hf, hn⟩ := hFu h hh
    exact hn (hd f (mem_omegaFunsIn.mpr ⟨hβα (hFβ f hf), (mem_omegaFunsIn.mp (hFs hf)).2⟩))
  · rintro ⟨F, hF, hFi, hFn, hFc⟩
    obtain ⟨β, hβ, hFβ⟩ := fsIter_aleph1_subset_stage M hb hbf rndBinSeqs_mem
      (hwi rndBinSeqs_mem isCountableIn_rndBinSeqs) hG hF
      (fun T hT ↦ (mem_powersetIn rndBinSeqs_mem).mpr ⟨TransitiveModel.trans hF hT,
        (hFn T hT).1⟩) hFi
    obtain ⟨α, hα, hβα, hc⟩ := hlate β hβ
    obtain ⟨-, c, hcr, hd⟩ := exists_reals_copy M hb hbf hfam hα
      (hc.stageGood M hb hbf hfam b3FBad_mem_fsNicePreorders (apply_mem_codomain hbf hα)).1 hc hEM
        hE hE' hG (FilteredBook.isGeneric_stage M hb hbf hα hG)
    obtain ⟨T, hT, hcT⟩ := hFc c hcr
    exact hd T (hβα (hFβ T hT)) (hFn T hT) hcT

end Iteration

end TopologyByExample.IndependentSplitting
