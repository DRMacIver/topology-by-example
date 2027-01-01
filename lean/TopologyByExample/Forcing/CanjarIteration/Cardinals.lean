/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Book
public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.HechlerIteration.Cond
import TopologyByExample.Forcing.Iteration.CaptureFamilies
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Cardinal characteristics after the iteration

The unbounded family of the ground model keeps the bounding number at `ℵ₁`. Each stage adds an
infinite set that no set of the previous model splits, and a binary sequence that avoids every
nowhere dense tree of the previous model. Hence the splitting number and the covering number of
the meagre ideal are greater than `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

section Filter

variable {O Q B R H : ZFSet.{u}} {N K : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel K]

/-- A filter of the extension that meets the dense sets of the model. -/
structure Generic (N K : Set ZFSet.{u}) (O R H : ZFSet.{u}) : Prop where
  mem : H ∈ K
  sub : H ⊆ O
  dir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R
  gen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D

/-- The generic set of a stage is not split by a set of the model. -/
theorem exists_unsplit (h : Stage N O ZFSet.omega Q B R) (hO : O ∈ N) (hR : R ∈ N)
    (hNK : N ⊆ K) (hH : Generic N K O R H) :
    ∃ x ∈ powersetIn K ZFSet.omega, IsInfiniteSubOmega x ∧ ∀ A ∈ N, A ⊆ ZFSet.omega →
      IsInfiniteSubOmega (x ∩ A) → IsInfiniteSubOmega (x \ A) → False := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hHK := hH.mem
  obtain ⟨e, he, hmono, hinf, hdec⟩ := h.real
  have heK := hNK he
  let x := ZFSet.sep (fun a ↦ ∃ ξ ∈ H, ZFSet.pair ξ a ∈ e) ZFSet.omega
  have hx : x ∈ K := by
    refine sep_mem' omega_mem ?_
    zfdef
  refine ⟨x, (mem_powersetIn omega_mem).mpr ⟨hx, ZFSet.sep_subset⟩, ⟨ZFSet.sep_subset,
    fun n hn ↦ ?_⟩, fun A hA hAω h1 h2 ↦ ?_⟩
  · have hn' := TransitiveModel.trans hω (ZFSet.omega_succ hn)
    let D := ZFSet.sep (fun η ↦ ∃ a ∈ ZFSet.omega.{u}, insert n n ⊆ a ∧ ZFSet.pair η a ∈ e) O
    have hD : D ∈ N := by
      refine sep_mem' hO ?_
      zfdef
    obtain ⟨ξ, hξ, hξD⟩ := hH.gen D hD fun ξ hξ ↦ by
      obtain ⟨η, hη, hle, h⟩ := hinf ξ hξ _ (ZFSet.omega_succ hn)
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h⟩, hη, hle⟩
    obtain ⟨-, a, ha, hna, hξa⟩ := ZFSet.mem_sep.mp hξD
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, ξ, hξ, hξa⟩, hna (ZFSet.mem_insert _ _)⟩
  · let D := ZFSet.sep (fun η ↦ ∃ k ∈ ZFSet.omega.{u},
      (∀ ζ ∈ O, ZFSet.pair ζ η ∈ R → ∀ a ∈ ZFSet.omega.{u}, k ⊆ a → ZFSet.pair ζ a ∈ e → a ∈ A) ∨
      (∀ ζ ∈ O, ZFSet.pair ζ η ∈ R → ∀ a ∈ ZFSet.omega.{u}, k ⊆ a → ZFSet.pair ζ a ∈ e →
        ¬ a ∈ A)) O
    have hD : D ∈ N := by
      refine sep_mem' hO ?_
      zfdef
    obtain ⟨η, hη, hηD⟩ := hH.gen D hD fun ξ hξ ↦ by
      obtain ⟨η, hη, hle, h⟩ := hdec A hA hAω ξ hξ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h⟩, hη, hle⟩
    obtain ⟨-, k, hk, hd⟩ := ZFSet.mem_sep.mp hηD
    have key {a : ZFSet.{u}} (ha : a ∈ x) (hka : k ∈ a) : ∃ ζ ∈ O, ZFSet.pair ζ η ∈ R ∧
        a ∈ ZFSet.omega.{u} ∧ k ⊆ a ∧ ZFSet.pair ζ a ∈ e := by
      obtain ⟨haω, ξ, hξ, hξa⟩ := ZFSet.mem_sep.mp ha
      obtain ⟨ζ, hζ, hζξ, hζη⟩ := hH.dir ξ hξ η hη
      exact ⟨ζ, hH.sub hζ, hζη, haω, (isOrdinal_omega.mem haω).isTransitive _ hka,
        hmono ξ (hH.sub hξ) ζ (hH.sub hζ) hζξ a haω hξa⟩
    rcases hd with hd | hd
    · obtain ⟨a, ha, hka⟩ := h2.2 k hk
      obtain ⟨ha, haA⟩ := ZFSet.mem_sdiff.mp ha
      obtain ⟨ζ, hζ, hle, haω, hs, hζa⟩ := key ha hka
      exact haA (hd ζ hζ hle a haω hs hζa)
    · obtain ⟨a, ha, hka⟩ := h1.2 k hk
      obtain ⟨ha, haA⟩ := ZFSet.mem_inter.mp ha
      obtain ⟨ζ, hζ, hle, haω, hs, hζa⟩ := key ha hka
      exact hd ζ hζ hle a haω hs hζa haA

/-- A stage adds a binary sequence that avoids the nowhere dense trees of the model. -/
private theorem exists_cohen (h : Stage N O ZFSet.omega rndBinSeqs B R) (hO : O ∈ N) (hR : R ∈ N)
    (hNK : N ⊆ K) (hH : Generic N K O R H) :
    ∃ x ∈ cantorRealsIn K, ∀ T ∈ N, IsNowhereDenseTree T → ¬ InTreeBody x T := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hQ : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hQK : rndBinSeqs.{u} ∈ K := rndBinSeqs_mem
  have hHK := hH.mem
  obtain ⟨c, hc, hcoh, hmeet⟩ := h.cohen
  have hcK := hNK hc
  let S := ZFSet.sep (fun s ↦ ∃ ξ ∈ H, ZFSet.pair ξ s ∈ c) rndBinSeqs
  have hS : S ∈ K := by
    refine sep_mem' hQK ?_
    zfdef
  have hmeets (T : ZFSet.{u}) (hT : T ∈ N) (hTn : IsNowhereDenseTree T) : ∃ t ∈ S, t ∉ T := by
    let D := ZFSet.sep (fun η ↦ ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair η t ∈ c ∧ ¬ t ∈ T) O
    have hD : D ∈ N := by
      refine sep_mem' hO ?_
      zfdef
    obtain ⟨η, hη, hηD⟩ := hH.gen D hD fun ξ hξ ↦ by
      obtain ⟨η, hη, hle, h⟩ := hmeet T hT hTn.2 ξ hξ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h⟩, hη, hle⟩
    obtain ⟨-, t, ht, hηt, htT⟩ := ZFSet.mem_sep.mp hηD
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, η, hη, hηt⟩, htT⟩
  -- below each member of the filter another member has a value
  have hbelow (ζ : ZFSet.{u}) (hζ : ζ ∈ H) : ∃ η ∈ H, ZFSet.pair η ζ ∈ R ∧
      ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair η t ∈ c := by
    have hζO := hH.sub hζ
    have hζN := TransitiveModel.trans hO hζO
    let D := ZFSet.sep (fun η ↦ (ZFSet.pair η ζ ∈ R ∧ ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair η t ∈ c) ∨
      ¬ ∃ θ ∈ O, ZFSet.pair θ η ∈ R ∧ ZFSet.pair θ ζ ∈ R) O
    have hD : D ∈ N := by
      refine sep_mem' hO ?_
      zfdef
    obtain ⟨η, hη, hηD⟩ := hH.gen D hD fun ξ hξ ↦ by
      by_cases hcomp : ∃ θ ∈ O, ZFSet.pair θ ξ ∈ R ∧ ZFSet.pair θ ζ ∈ R
      · obtain ⟨θ, hθ, h1, h2⟩ := hcomp
        obtain ⟨η, hη, hle, t, ht, hηt, -⟩ := hmeet ∅ (empty_mem N)
          (fun s hs ↦ ⟨s, hs, fun _ h ↦ h, ZFSet.notMem_empty s⟩) θ hθ
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, .inl ⟨h.trans η hη θ hθ ζ hζO hle h2, t, ht, hηt⟩⟩, hη,
          h.trans η hη θ hθ ξ hξ hle h1⟩
      · exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, .inr hcomp⟩, hξ, h.refl ξ hξ⟩
    rcases (ZFSet.mem_sep.mp hηD).2 with h | h
    · exact ⟨η, hη, h⟩
    · obtain ⟨θ, hθ, h1, h2⟩ := hH.dir η hη ζ hζ
      exact (h ⟨θ, hH.sub hθ, h1, h2⟩).elim
  have hdir (s : ZFSet.{u}) (hs : s ∈ S) (t : ZFSet.{u}) (ht : t ∈ S) :
      ∃ r ∈ rndBinSeqs.{u}, s ⊆ r ∧ t ⊆ r := by
    obtain ⟨hs, ξ, hξ, hξs⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨ht, η, hη, hηt⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨ζ, hζ, h1, h2⟩ := hH.dir ξ hξ η hη
    obtain ⟨θ, hθ, hle, r, hr, hθr⟩ := hbelow ζ hζ
    have hξO := hH.sub hξ
    have hηO := hH.sub hη
    have hζO := hH.sub hζ
    have hθO := hH.sub hθ
    exact ⟨r, hr, hcoh ξ hξO θ hθO (h.trans θ hθO ζ hζO ξ hξO hle h1) s hs r hr hξs hθr,
      hcoh η hηO θ hθO (h.trans θ hθO ζ hζO η hηO hle h2) t ht r hr hηt hθr⟩
  have hxf : ZFSet.IsFunc ZFSet.omega (zfNat 2) (ZFSet.sUnion S) := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨s, hs, hz⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp (ZFSet.mem_sep.mp hs).1
      obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hi, hk⟩
    · have hnN := TransitiveModel.trans hω hn
      let T := ZFSet.sep (fun s ↦ ¬ n ∈ dom s) rndBinSeqs
      have hT : T ∈ N := by
        refine sep_mem' hQ ?_
        zfdef
      obtain ⟨s, hs, hsT⟩ := hmeets T hT ⟨ZFSet.sep_subset, fun r hr ↦ by
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨t, ht, hrt, hm, -⟩ := extend_const_mem_rndBinSeqs hr zero_mem_two (m + 1)
        exact ⟨t, ht, hrt, fun h ↦ (ZFSet.mem_sep.mp h).2 (hm (ZFSet.mem_insert _ _))⟩⟩
      have hns : n ∈ dom s := by
        by_contra hns
        exact hsT (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hs).1, hns⟩)
      obtain ⟨k, hk⟩ := mem_dom.mp hns
      refine ⟨k, ZFSet.mem_sUnion.mpr ⟨s, hs, hk⟩, fun l hl ↦ ?_⟩
      obtain ⟨t, ht, hl⟩ := ZFSet.mem_sUnion.mp hl
      obtain ⟨r, hr, hsr, htr⟩ := hdir s hs t ht
      obtain ⟨m, -, hf⟩ := mem_finSeqs.mp hr
      exact (isFunction_of_isFunc hf).2 _ _ _ (htr hl) (hsr hk)
  refine ⟨_, mem_cantorRealsIn.mpr ⟨sUnion_mem hS, hxf⟩, fun T hT hTn hbody ↦ ?_⟩
  obtain ⟨t, ht, htT⟩ := hmeets T hT hTn
  exact htT (hbody t (ZFSet.mem_sep.mp ht).1 fun z hz ↦ ZFSet.mem_sUnion.mpr ⟨t, ht, hz⟩)

end Filter

/-- An unbounded family of functions of an inner model gives the bounding number. -/
theorem boundingNumberEqAleph1In {N K : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel K]
    (hNK : N ⊆ K) (h1 : aleph1In K = aleph1In N) {B T : ZFSet.{u}}
    (hB : Unbounded K (aleph1In N) B) (hT : T ∈ N)
    (hTf : ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) T) (hBT : ∀ ξ n v,
      ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ξ ∈ aleph1In N ∧ v ∈ apply (apply T ξ) n) :
    BoundingNumberEqAleph1In K := by
  have hran : ran T ∈ N := ran_mem hT
  obtain ⟨i, hi, hii⟩ := hasInjectionIn_ran_of_func aleph1In_mem hT hTf
  refine ⟨ran T, hNK hran, ⟨i, hNK hi, h1.symm ▸ hii⟩, fun f hf ↦ ?_, fun g hg ↦ ?_⟩
  · obtain ⟨ξ, hξ⟩ := mem_ran.mp hf
    obtain ⟨hf, hff⟩ := mem_omegaFunsIn.mp (ZFSet.pair_mem_prod.mp (hTf.1 hξ)).2
    exact mem_omegaFunsIn.mpr ⟨hNK hf, hff⟩
  · obtain ⟨hg, hgf⟩ := mem_omegaFunsIn.mp hg
    obtain ⟨ξ, hξ, h⟩ := hB g hg fun n hn ↦ by
      obtain ⟨v, hv, -⟩ := hgf.2 n hn
      exact ⟨v, (ZFSet.pair_mem_prod.mp (hgf.1 hv)).2, hv⟩
    obtain ⟨y, hy, -⟩ := hTf.2 ξ hξ
    refine ⟨apply T ξ, mem_ran.mpr ⟨ξ, ?_⟩, fun ⟨m, hm, hle⟩ ↦ ?_⟩
    · rwa [apply_eq_of_mem (isFunction_of_isFunc hTf) hy]
    · obtain ⟨n, hn, hmn, v, -, hv, hB⟩ := h m hm
      have h2 := hle n hn hmn (hBT ξ n v hB).2
      rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hv] at h2
      exact ZFSet.mem_irrefl v h2

section Iteration

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- In an iteration of stages of length `ω₂` neither the splitting number nor the covering number
of the meagre ideal is `ℵ₁`. -/
theorem not_splitting_and_not_meagreCovering_of_cofinal {B : ZFSet.{u}}
    (hbook : ∀ γ ∈ aleph2In M.carrier, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, γ ⊆ β ∧
      ∀ (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        Stage (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega rndBinSeqs B
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hwi {A : ZFSet.{u}} (hA : A ∈ M.carrier) (hc : IsCountableIn M.carrier A) :
      HasInjectionIn M.carrier A (aleph1In M.carrier) :=
    hasInjectionIn_trans hA hw aleph1In_mem hc (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  have hres {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
      IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β) :=
    fsIter_generic_restrict hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ)
      (fun _ h ↦ isOrdinal_aleph2In.isTransitive _ hβ h) hG
  have hreals {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
      (hL : IsGeneric (FSBook.before M hb hbf hγ) (FSCond.res M.carrier G γ)) :
      (∃ x ∈ powersetIn (M.extend _ hG).carrier ZFSet.omega, IsInfiniteSubOmega x ∧
        ∀ A ∈ (M.extend _ hL).carrier, A ⊆ ZFSet.omega →
          IsInfiniteSubOmega (x ∩ A) → IsInfiniteSubOmega (x \ A) → False) ∧
      ∃ x ∈ cantorRealsIn (M.extend _ hG).carrier, ∀ T ∈ (M.extend _ hL).carrier,
        IsNowhereDenseTree T → ¬ InTreeBody x T := by
    obtain ⟨β, hβ, hs, hbook⟩ := hbook γ hγ
    have hK := hres hβ
    have ht : (M.extend _ hL).carrier ⊆ (M.extend _ hK).carrier :=
      fsIter_extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hβ) (ZFSet.mem_insert_of_mem _ hγ)
        hs hL hK (Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, fsDomain_mono
          (trans aleph2In_mem hγ) (trans aleph2In_mem hβ) hs h.2⟩, h.2⟩⟩)
    obtain ⟨hgood, -⟩ := stageGood M hb hbf hβ hbook
    obtain ⟨H, hH, hHO, -, -, hdir, hgen⟩ := fsIter_stage_generic_filter M hb hbf hβ hgood hG
    have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hR := fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub (apply_mem_codomain hbf hβ)
      (genericSet_mem_genericExtension _ hK.toIsFilter)
    have hNK : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
      fsIter_extend_subset hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ)
        (fun _ h ↦ isOrdinal_aleph2In.isTransitive _ hβ h) hK hG rfl
    have h := hbook _ hK
    have hg : Generic (M.extend _ hK).carrier (M.extend _ hG).carrier (aleph1In M.carrier) _ H :=
      ⟨hH, hHO, hdir, hgen⟩
    obtain ⟨x, hx, hi, hxu⟩ := exists_unsplit h (hsub aleph1In_mem) hR hNK hg
    obtain ⟨y, hy, hyc⟩ := exists_cohen h (hsub aleph1In_mem) hR hNK hg
    exact ⟨⟨x, hx, hi, fun A ha ↦ hxu A (ht ha)⟩, y, hy, fun T hT ↦ hyc T (ht hT)⟩
  constructor
  · rintro ⟨F, hF, hFs, hFi, hFu⟩
    obtain ⟨β, hβ, hFβ⟩ := fsIter_aleph1_subset_stage M hb hbf hw (hwi hw isCountableIn_omega) hG
      hF (fun A hA ↦ (mem_powersetIn (hsub hw)).mpr ⟨TransitiveModel.trans hF hA,
        (hFs A hA).1⟩) hFi
    obtain ⟨⟨x, hx, hxi, h⟩, -⟩ := hreals hβ (hres hβ)
    obtain ⟨A, hA, h1, h2⟩ := hFu x hx hxi
    exact h A (hFβ A hA) (hFs A hA).1 h1 h2
  · rintro ⟨F, hF, hFi, hFn, hFc⟩
    obtain ⟨β, hβ, hFβ⟩ := fsIter_aleph1_subset_stage M hb hbf rndBinSeqs_mem
      (hwi rndBinSeqs_mem isCountableIn_rndBinSeqs) hG hF
      (fun T hT ↦ (mem_powersetIn rndBinSeqs_mem).mpr ⟨TransitiveModel.trans hF hT,
        (hFn T hT).1⟩) hFi
    obtain ⟨-, c, hc, hd⟩ := hreals hβ (hres hβ)
    obtain ⟨T, hT, hcT⟩ := hFc c hc
    exact hd T (hFβ T hT) (hFn T hT) hcT

/-- The special case where every stage adds both kinds of reals. -/
theorem not_splitting_and_not_meagreCovering {B : ZFSet.{u}}
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        Stage (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega rndBinSeqs B
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier :=
  not_splitting_and_not_meagreCovering_of_cofinal M hb hbf
    (fun γ hγ ↦ ⟨γ, hγ, fun _ h ↦ h, hbook γ hγ⟩) hG

end Iteration

end TopologyByExample.Forcing.CanjarIteration
