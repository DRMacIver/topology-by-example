/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.General
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.IndependentSplitting.Ideals
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.SouslinExtension.Basic
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerQSet.Poset
import all TopologyByExample.Forcing.IndependentSplitting.StageFormula
import TopologyByExample.Forcing.FilledTowers.Book

/-!
# Cohen reals at the limit stages and avoiding posets at the successor stages

Under the continuum hypothesis there is a finite support iteration of length `ω₂` which adds Cohen
reals at the limit stages and which uses at each successor stage the poset which avoids the ideal
given by the bookkeeping function. The covering property for stationary sets holds along all
branches of its last model, and so the last model has a system of nodes with refinements. The ground
model need not satisfy the diamond principle.

* `IsAvoidingBook`: the iteration;
* `exists_isAvoidingBook`: its existence;
* `IsAvoidingBook.covers`: the covering property in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Book Hechler CccPrecaliber IndependentSplitting
open MixedTower (insert_inj)

variable {M : CTM.{u}} {S : Setup M} {N : Set ZFSet.{u}} [TransitiveModel N]
  {R g a b s α : ZFSet.{u}}

/-- The property of the iterand at the stage `α`. -/
def IsAvoidingStage (S : Setup M) (N : Set ZFSet.{u}) [TransitiveModel N]
    (g α R : ZFSet.{u}) : Prop :=
  (IsLim α ∧ IsCohenOrder M S.c R) ∨
    ∃ a ∈ α, α = insert a a ∧ ∃ F₀ ∈ N, ZFSet.pair a F₀ ∈ S.raw ∧
      ∃ k ∈ N, Avoid.IsCopy (Avoid.small N S.fam (fsEvalRel M.carrier F₀ g)) R
        (aleph1In M.carrier) k

/-- The iterands are described by a first-order formula. -/
theorem exists_avoidingStage_formula (M : CTM.{u}) :
    ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
      PureFormula Φ ∧ ∀ (S : Setup M) (N : Set ZFSet.{u}) [TransitiveModel N], M.carrier ⊆ N →
        ∀ R, ∀ g ∈ N, ∀ α,
          (Φ N (stageEnv R g (aleph1In M.carrier) (ZFSet.pair α (tuple S.params))) ↔
            IsAvoidingStage S N g α R) := by
  obtain ⟨Θ, hΘ, hspec⟩ := Avoid.exists_property.{u}
  have h1 := (limRaw_def.{u} 11).and (cohenRaw_def 14 4 6 12)
  have h3 := PureFormula.bex 11 ((insert_def.{u} 0 0 12).and
    (PureFormula.ex (((PureDelta0.pair_mem 1 0 4).toPureFormula).and
      (PureFormula.ex ((valueRaw_def 0 1 16 17).and (hΘ.reindex
        (fun | 0 => 15 | 1 => 0 | 2 => 17 | _ => 4)))))))
  obtain ⟨Ψ, hΨ, h⟩ := exists_tuple_formula (h1.or h3) 12
  refine ⟨_, hΨ.reindex (fun | 0 => 3 | n + 1 => n), fun S N _ hs R g hg α ↦ ?_⟩
  have he : (stageEnv R g (aleph1In M.carrier) (ZFSet.pair α (tuple S.params))) ∘
      (fun | 0 => 3 | n + 1 => n : ℕ → ℕ) = envCons (tuple (α :: S.params))
        (stageEnv R g (aleph1In M.carrier) (ZFSet.pair α (tuple S.params))) := by
    funext i
    match i with
    | 0 => rfl
    | _ + 1 => rfl
  simp only [he]
  refine (h N _ _ rfl).trans (or_congr (and_congr limRaw_iff Iff.rfl) ?_)
  refine exists_congr fun a ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun F₀ ↦ and_congr_right fun _ ↦ and_congr_right fun hF ↦ ?_
  have hF₀ : F₀ ∈ fsNicePreorders M.carrier := (ZFSet.pair_mem_prod.mp (S.raw_func.1 hF)).2
  have hS := fsEvalRel_mem_ext (N := N) hs hF₀ hg
  have he (V : ZFSet.{u}) : (envCons V (envCons F₀ (envCons a
      (tupleEnv (α :: S.params) (stageEnv R g (aleph1In M.carrier)
        (ZFSet.pair α (tuple S.params))))))) ∘
          (fun | 0 => 15 | 1 => 0 | 2 => 17 | _ => 4 : ℕ → ℕ) =
      Avoid.env R V (aleph1In M.carrier) (ZFSet.pair FS S.fam) := by
    funext i
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | _ + 3 => rfl
  simp only [he]
  constructor
  · rintro ⟨V, -, h1, h2⟩
    obtain rfl : V = fsEvalRel M.carrier F₀ g := (valueRaw_iff hF₀).mp h1
    exact (hspec N _ _ _ _ (hs S.codes.B_mem) hS).mp h2
  · exact fun h ↦ ⟨_, hS, (valueRaw_iff hF₀).mpr rfl,
      (hspec N _ _ _ _ (hs S.codes.B_mem) hS).mpr h⟩

namespace IsAvoidingStage

/-- The iterands also occur in the iteration for the independent splitting principle, at stages of
the same kind. -/
theorem exists_isStage (h : IsAvoidingStage S N g α R) : ∃ β, IsStage S N g β R := by
  rcases h with ⟨h, h'⟩ | ⟨a, -, -, h⟩
  · exact ⟨α, .inl ⟨h, h'⟩⟩
  · exact ⟨_, .inr (.inr ⟨_, ZFSet.mem_insert _ _, a, ZFSet.mem_insert _ _, rfl, rfl, h⟩)⟩

theorem of_lim (h : IsAvoidingStage S N g α R) (hl : IsLim α) : IsCohenOrder M S.c R := by
  rcases h with ⟨-, h⟩ | ⟨a, -, rfl, -⟩
  exacts [h, (not_isLim_succ hl).elim]

theorem of_succ (h : IsAvoidingStage S N g (insert a a) R) :
    ∃ F₀ ∈ N, ZFSet.pair a F₀ ∈ S.raw ∧ ∃ k ∈ N, Avoid.IsCopy
      (Avoid.small N S.fam (fsEvalRel M.carrier F₀ g)) R (aleph1In M.carrier) k := by
  rcases h with ⟨h, -⟩ | ⟨b, -, h1, h⟩
  exacts [(not_isLim_succ h).elim, insert_inj h1 ▸ h]

end IsAvoidingStage

/-! ### Existence -/

/-- There is an iterand with the property at each stage. -/
theorem exists_avoidingStage (hCH : CHIn M.carrier) (S : Setup M) (B : Book M)
    (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) : ∃ R ∈ (M.extend _ hK).carrier,
      R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      IsAvoidingStage S (M.extend _ hK).carrier (genericSet (B.poset (B.index_lt hα)) K) α R := by
  rcases isLim_or_succ (isOrdinal_aleph2In.mem hα) with hl | ⟨a, ha, rfl⟩
  · obtain ⟨R, hR, hRs, h⟩ := exists_stage hCH S B hα hK
    exact ⟨R, hR, hRs, .inl ⟨hl, h.of_lim hl⟩⟩
  have hO := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hCH := chIn_stage hCH B hα hK
  have hg : genericSet (B.poset (B.index_lt hα)) K ∈ (M.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have ha2 := isOrdinal_aleph2In.isTransitive _ hα ha
  have hF := pair_apply_mem (isFunction_of_isFunc S.raw_func)
    ((dom_eq_of_isFunc S.raw_func).symm ▸ ha2)
  have hF₀ := apply_mem_codomain S.raw_func ha2
  obtain ⟨R, hR, hRs, h⟩ := Avoid.exists_isCopy hCH (hsub S.codes.B_mem)
    (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsub hF₀ hg)
  rw [hO] at hRs h
  exact ⟨R, hR, hRs, .inr ⟨a, ha, rfl, _, hsub (trans fsNicePreorders_mem hF₀), hF, h⟩⟩

/-- All iterands of the iteration have the property. -/
def IsAvoidingBook (S : Setup M) (B : Book M) : Prop :=
  ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (B.poset (B.index_lt hα)) K), IsAvoidingStage S (M.extend _ hK).carrier
      (genericSet (B.poset (B.index_lt hα)) K) α (B.rel hα K)

theorem setup_params_mem (S : Setup M) : tuple S.params ∈ M.carrier := by
  refine tuple_mem fun x hx ↦ ?_
  simp only [Setup.params, List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  exacts [omega_mem, FS_mem, S.e_mem, S.blocks.mem, S.code.mem, nameSets_mem, cohen_mem,
    aleph2In_mem, S.raw_mem, pair_mem FS_mem S.codes.B_mem, one_mem _]

/-- Under the continuum hypothesis there is an iteration of this kind. -/
theorem exists_isAvoidingBook (hCH : CHIn M.carrier) (S : Setup M) :
    ∃ B : Book M, IsAvoidingBook S B := by
  obtain ⟨Φ, hΦ, hspec⟩ := exists_avoidingStage_formula M
  have key (B : Book M) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) :=
    hspec S (M.extend _ hK).carrier (subset_genericExtension _ hK.one_mem) R _
      (genericSet_mem_genericExtension _ hK.toIsFilter) α
  obtain ⟨B, hB⟩ := exists_generic_book M hΦ (setup_params_mem S) fun B α hα K hK ↦ by
    obtain ⟨R, hR, hRs, h⟩ := exists_avoidingStage hCH S B hα hK
    exact ⟨R, hR, hRs, (key B hα hK R).mpr h⟩
  exact ⟨B, fun α hα K hK ↦ (key B hα hK _).mp (hB α hα K hK)⟩

/-! ### Properties of the iteration -/

namespace IsAvoidingBook

variable {B : Book M} {G : Set ZFSet.{u}} (hB : IsAvoidingBook S B)
include hB

theorem isPreorder (hα : α ∈ aleph2In M.carrier) :
    FSIsPreorder M.carrier α (fsIterLe M.carrier B.f α) (apply B.f α) :=
  (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hα) (Book.name_mem hα)).mpr fun K hK ↦
    let ⟨_, h⟩ := (hB α hα K hK).exists_isStage
    h.preorder (rel_subset B hα K)

theorem exists_centring (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) : ∃ I W, IsCentring (M.extend _ hK).carrier
      (aleph1In M.carrier) (B.rel hα K) I W :=
  let ⟨_, h⟩ := (hB α hα K hK).exists_isStage
  h.exists_centring (subset_genericExtension _ hK.one_mem)
    (genericSet_mem_genericExtension _ hK.toIsFilter)

/-- The iterands are `σ`-centred. -/
theorem isSigmaCentredIn (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) : IsSigmaCentredIn (M.extend _ hK).carrier
      (fsStagePoset M B.mem B.func (B.index_lt hα) (Book.name_mem hα) (hB.isPreorder hα) hK) :=
  let ⟨_, _, h⟩ := hB.exists_centring hα hK
  h.isSigmaCentredIn rfl rfl

/-- All stages use their iterands. -/
theorem good (hα : α ∈ aleph2In M.carrier) : B.Good α :=
  ⟨hB.isPreorder hα, (fsIter_isCCC_iff M B.mem B.func (B.index_lt hα) (Book.name_mem hα)
    (hB.isPreorder hα) (fsIter_hasCCC M B.mem B.func α (B.index_lt hα))).mpr fun _ hK ↦
      isSigmaCentredIn_implies_hasCCC _ (hB.isSigmaCentredIn hα hK)⟩

theorem isNodeBook : IsNodeBook S B where
  good _ hα := hB.good hα
  centring hα _ hK := hB.exists_centring hα hK
  cohen hα hl K hK _ hξ _ hη _ hp _ hq h1 h2 := ((hB _ hα K hK).of_lim hl).le_iff hξ hη hp hq h1 h2

end IsAvoidingBook

/-! ### The covering property -/

/-- A step of the iteration for the covering property: the covering property along each pair of
branches of a limit stage passes from each successor stage to the next stage. -/
def StepsCover (S : Setup M) {B : Book M} {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) : Prop :=
  ∀ (q : ZFSet.{u}) (hq : q ∈ aleph2In M.carrier), ¬ IsLim q →
    ∀ h ∈ St hG (B.index_lt hq), StationaryCoveringIn (St hG (B.index_lt hq)) S.e h →
      StationaryCoveringIn (St hG (B.index_succ hq)) S.e h

section Covering

variable {B : Book M} {G : Set ZFSet.{u}} (hB : IsNodeBook S B)
  (hG : IsGeneric (B.poset B.index_top) G) (hst : StepsCover S hG)
include hB hst

/-- The covering property for the data along the branches of a limit stage holds at all later stages
before `ω₂`, if it passes through the successor stages. -/
theorem IsNodeBook.stationaryCoveringIn (hb : b ∈ aleph2In M.carrier) :
    ∀ (a : ZFSet.{u}) (ha : a ∈ b), IsLim a →
      ∀ s ∈ St hG (B.index_of_mem (B.index_lt hb) ha),
      ∀ r ∈ St hG (B.index_of_mem (B.index_lt hb) ha), s ⊆ aleph1In M.carrier →
      r ⊆ aleph1In M.carrier → StationaryCoveringIn (St hG (B.index_lt hb)) S.e
        (dataSet M S.d S.c (gs (G := G) B.index_top) s r) := by
  induction b using ZFSet.inductionOn with
  | h b ih =>
  intro a ha hla s hsa r hra hs hr
  have hbi := B.index_lt hb
  have ho := B.index_ordinal hbi
  have hmem {x : ZFSet.{u}} (hx : x ∈ b) : x ∈ aleph2In M.carrier := B.index_subset hbi hx
  have ha2 := hmem ha
  have hdat := dataSet_mem_succ hG S.blocks S.code ha2 hla hs hr hsa hra
  rcases isLim_or_succ ho with hl | ⟨q, hqb, rfl⟩
  · exact limit_stationaryCoveringIn hG hb hl (hl a ha) S.indexing S.e_mem hdat fun ξ hξ haξ ↦
      ih ξ hξ (hmem hξ) a ((B.index_ordinal (B.index_of_mem hbi hξ)).isTransitive _ haξ
        (ZFSet.mem_insert _ _)) hla s hsa r hra hs hr
  have hq := hmem hqb
  have hqi := B.index_lt hq
  have hqs : a ⊆ q := by
    rcases ZFSet.mem_insert_iff.mp ha with rfl | h
    · exact fun _ h ↦ h
    · exact B.subset_of_mem hqi h
  by_cases hl : IsLim q
  · exact cohenStep_stationaryCoveringIn hG S.indexing S.e_mem S.blocks S.code hq hl (hB.good q hq)
      (hB.cohen hq hl) (fun a ha _ ↦ ⟨hB.good a ha, hB.centredAt hG ha, hB.cohen ha⟩) hs hr
        (st_mono hG hqi (B.index_lt ha2) hqs hsa) (st_mono hG hqi (B.index_lt ha2) hqs hra)
          fun a ha hla hsa hra ↦ ih q hqb hq a ha hla s hsa r hra hs hr
  have haq : a ∈ q := by
    rcases ZFSet.mem_insert_iff.mp ha with rfl | h
    exacts [(hl hla).elim, h]
  refine hst q hq hl _ (st_mono hG hqi (B.index_succ ha2) (fun x hx ↦ ?_) hdat)
    (ih q hqb hq a haq hla s hsa r hra hs hr)
  exact (ZFSet.mem_insert_iff.mp hx).elim (· ▸ haq) (hqs ·)

/-- If the covering property passes through the successor stages, then it holds in the last
model. -/
theorem IsNodeBook.covers : Covers S hG := by
  intro s hs hsO A hA hAs
  have hO := aleph1_st hG B.index_top
  have h0 : (∅ : ZFSet.{u}) ⊆ aleph1In M.carrier := ZFSet.empty_subset _
  obtain ⟨a, ha, hl, hsa, h0a, hAa⟩ := exists_limit_stage_mem hG hs (empty_mem _) hA hsO h0
    (hO ▸ hAs.1)
  have hi := B.index_succ ha
  have hO' := aleph1_st hG hi
  have hm := st_mono hG B.index_top hi (B.index_subset hi)
  have hc := hB.stationaryCoveringIn hG hst (succ_mem_aleph2In ha) a (ZFSet.mem_insert _ _)
    hl s hsa ∅ h0a hsO h0
  have h1 : aleph1In (St hG B.index_top) = aleph1In (St hG hi) := hO.trans hO'.symm
  obtain ⟨F, hF, h2⟩ := hc A (st_mono hG hi (B.index_lt ha)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hAa) (isStationaryIn_down hm h1 hAs (fun _ h ↦ h)
      (h1 ▸ hAs.1))
  exact ⟨F, covering_up hm h1 hF h2⟩

end Covering

namespace IsAvoidingBook

variable {B : Book M} {G : Set ZFSet.{u}} (hB : IsAvoidingBook S B)
include hB

/-- The avoiding posets keep the covering property. -/
theorem stepsCover (hG : IsGeneric (B.poset B.index_top) G) : StepsCover S hG := by
  intro q hq hl h hh hc
  have hqi := B.index_lt hq
  obtain ⟨p, -, rfl⟩ := (isLim_or_succ (B.index_ordinal hqi)).resolve_left hl
  have hO := aleph1_st hG hqi
  have hN := ground_subset hG hqi
  have hX := isGenExt_succ hG hq (hB.good hq)
  have hH := exists_filter_succ hG hq
  have hie : IsIndexing (aleph1In (St hG hqi)) S.e := hO.symm ▸ S.indexing
  obtain ⟨F₀, -, h1, k, hk, hcp⟩ := (hB _ hq _ (res_gen hG hqi)).of_succ
  have hF₀ := (ZFSet.pair_mem_prod.mp (S.raw_func.1 h1)).2
  rw [← hO] at hX hH hcp
  exact hX.copy_stationaryCoveringIn hH (isAssignments_small (hN S.codes.B_mem)
    (fsEvalRel_mem_ext (N := St hG hqi) hN hF₀ (gs_mem hG hqi))) hcp hk
      (hasPositiveLimits_small hc hie) hie (hN S.e_mem) hh hc

/-- The covering property holds in the last model. -/
theorem covers (hG : IsGeneric (B.poset B.index_top) G) : Covers S hG :=
  hB.isNodeBook.covers hG (hB.stepsCover hG)

/-- The last model has a system of nodes with refinements. -/
theorem refinedSplittingIn (hCH : CHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G) :
    RefinedSplittingIn (M.extend _ hG).carrier :=
  hB.isNodeBook.refinedSplittingIn hCH hG (hB.covers hG)

end IsAvoidingBook

end TopologyByExample.Forcing.EfimovSpace
