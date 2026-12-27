/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.HechlerQSet.Separate
public import TopologyByExample.Forcing.HittingRows.AvoidRows
public import TopologyByExample.Forcing.Principles.SmallHitting
import TopologyByExample.Forcing.ConvergenceModels.OmegaHitting
import TopologyByExample.Forcing.PowerCollapse.Sequences
import TopologyByExample.Forcing.ProperModels.Stem
import TopologyByExample.Forcing.SouslinFree.Countable.TreeStep
import TopologyByExample.Forcing.Universe.Rows

/-!
# Uncountable `Q`-sets in tame countable support iterations

Fix `ℵ₁` reals of the ground model, coded by an almost disjoint family. We mix the avoiding posets
for the subfamilies given by a bookkeeping function with the iterands of another iteration `T`. The
iteration `T` is tame if its iterands satisfy the isomorphism condition and preserve the sets which
meet all infinite sets of a countable elementary submodel, and the names of its conditions are
small. Over a model of GCH the last model of the mixed iteration then has an uncountable `Q`-set,
`2^ℵ₁ = 𝔠 = ℵ₂` and `𝔰 = ℵ₁`, and every `ω`-hitting family of infinite subsets of `ω` has an
`ω`-hitting subfamily of size at most `ℵ₁`. If `T` is Hechler forcing, then `𝔟` and `cov(ℳ)` are
larger than `ℵ₁`. If `T` also uses the Souslin trees given by the bookkeeping, then the last model
has no Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.AvoidCoding

open TransitiveModel RowHitting ProperPreservation BoundedQSet
open ProperIteration
open PartitionForcing hiding stagePoset
open PartitionForcing.Different
open Avoid (Codes)

variable {M : CTM.{u}} {B b : ZFSet.{u}} (hB : B ∈ M.carrier) (hb : b ∈ M.carrier)

/-- The iteration `T` can be used at the stages without a task: its iterands satisfy the
isomorphism condition and preserve the sets which meet all infinite sets of a countable model, and
the names of its conditions are small. -/
structure IsTame (T : CSIterSpec M (aleph2In M.carrier)) : Prop where
  pic : Supplies T fun N Q ↦ IsPicIn N.carrier Q
  rows : Supplies T fun N Q ↦ RowPreservingFor N.carrier Q tailRows
  small : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
    P.P ⊆ PartitionForcing.Small M.carrier →
      T.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier

/-- The iterations of the avoiding posets are tame. -/
theorem isTame_avoid : IsTame (avoidSpec hB hb) :=
  ⟨supplies_avoid_isPicIn hB hb, supplies_avoid_rowPreservingFor hB hb, avoidSpec_small hB hb⟩

/-- The iteration which uses the avoiding poset for the given family at the stages with a task, and
the iterands of `T` at the others. -/
@[expose] noncomputable def withAvoid (T : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix (avoidSpec hB hb) T (tasks_mem hb)

variable {T : CSIterSpec M (aleph2In M.carrier)}

/-- A property of both kinds of iterands holds at all stages. -/
theorem withAvoid_stage {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies (avoidSpec hB hb) Φ) (h' : Supplies T Φ)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withAvoid hB hb T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (withAvoid hB hb T) hγ).eval hK) := by
  by_cases hs : γ ∈ tasks M b
  exacts [mix_of_mem _ h hγ hs hK, mix_of_notMem _ h' hγ hs hK]

/-- All iterands of the mixed iteration satisfy the isomorphism condition. -/
theorem IsTame.allPic (hT : IsTame T) : AllPic (withAvoid hB hb T) :=
  allPic_mix _ (supplies_avoid_isPicIn hB hb) hT.pic

/-- The conditions of the mixed iteration are small. -/
theorem IsTame.small_withAvoid (hT : IsTame T) (hCH : CHIn M.carrier) :
    (csIterPoset M (withAvoid hB hb T) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier := by
  refine small_conditions_of_stage _ ((hT.allPic hB hb).aleph2CC hCH) (fun γ P hcc hs ↦ ?_) _ _
  by_cases h : γ ∈ tasks M b
  · simp only [withAvoid, mix, ite_eq_left h]
    exact avoidSpec_small hB hb γ P hcc hs
  · simp only [withAvoid, mix, ite_eq_right h]
    exact hT.small γ P hcc hs

/-- At a stage with a task the iterand is the avoiding poset for the given family. -/
theorem withAvoid_eval (hf : IsFunction b) {β E : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hE : ZFSet.pair β E ∈ b) (h0 : E ≠ ∅) (h1 : tag ∉ E) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withAvoid hB hb T) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M (withAvoid hB hb T) hβ).eval hK =
      (avoidData hB).stagePoset _ hK hb (trans aleph2In_mem hβ) := by
  have hs : β ∈ tasks M b := (mem_tasks hf hβ hE).mpr ⟨h0, h1⟩
  refine (avoidData hB).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [withAvoid, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [withAvoid, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [withAvoid, mix, ite_eq_left hs]; rfl)

/-! ### The `Q`-set -/

/-- A generic filter of an avoiding poset gives a countable family of trees which separates the
reals with indices in the given set from the other reals. -/
theorem exists_family_of_generic {N : CTM.{u}} {V K : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel K] {x i B c g A : ZFSet.{u}} (h : Codes V x i B) (hVN : V ⊆ N.carrier)
    (hW : aleph1In V ∈ N.carrier) (hB : B ∈ N.carrier) (hc : c ∈ N.carrier) (hg : g ∈ N.carrier)
    {H : Set ZFSet.{u}} (hH : IsGeneric (poset hW hB hc hg) H)
    (hK : (N.extend _ hH).carrier ⊆ K)
    (hA : ∀ ξ ∈ aleph1In V, ξ ∈ target (aleph1In V) c g ↔ apply x ξ ∈ A) :
    ∃ ℱ ∈ K, IsCountableIn K ℱ ∧ ∀ y ∈ ran x, y ∈ A ↔ ∃ T ∈ ℱ, InTreeBody y T := by
  obtain ⟨e, he, hcopy⟩ := exists_isCopy (hW := hW) (hB := hB) (hc := hc) (hg := hg)
  obtain ⟨h1, h2, h3, h4⟩ := genericSet_spec hH
  have hsub := subset_genericExtension _ hH.one_mem
  have hS := rel_mem hW hc hg
  have hP := ForcingPoset.P_mem (poset hW hB hc hg)
  refine h.exists_family (fun _ h ↦ hK (hsub (hVN h))) (hK (Avoid.values_mem
    (hsub (Avoid.small_mem hB hS)) (hsub he) h1)) fun ξ hξ ↦ ?_
  rw [← hA ξ hξ]
  refine ⟨fun hξT ↦ Avoid.not_often_values hcopy hB hS hP he h2 h3 h4 (pair_mem_rel.mpr hξT),
    fun hno ↦ ?_⟩
  by_contra hξT
  refine hno (Avoid.often_values hcopy hB hS hP he (hVN (trans aleph1In_mem hξ)) h4 (h.often hξ)
    fun η hη ↦ ?_)
  have hη := pair_mem_rel.mp hη
  exact h.almost_disjoint hξ (ZFSet.mem_sep.mp hη).1 fun he ↦ hξT (he ▸ hη)

/-- **An uncountable `Q`-set.** If the bookkeeping takes all small values arbitrarily late, then the
coded reals form an uncountable `Q`-set in the last model of the mixed iteration. -/
theorem IsTame.existsQSetIn (hT : IsTame T) {x i : ZFSet.{u}} (hx : Codes M.carrier x i B)
    (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (withAvoid hB hb T) (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  have hAll := hT.allPic hB hb
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have e1 : aleph1In N = aleph1In M.carrier := iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have h1M := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hxN := hsub hx.x_mem
  have hxF := isFunction_of_isFunc hx.func
  refine ⟨ran x, ran_mem hxN, fun hc ↦ not_isCountableIn_aleph1In (M := N) ?_, fun y hy ↦ ?_,
    fun A hA hAx ↦ ?_⟩
  · rw [e1]
    refine isCountableIn_of_hasInjectionIn (hsub h1M) (ran_mem hxN) ⟨x, hxN, ⟨fun z hz ↦ ?_,
      hx.func.2⟩, fun a ha b hb y _ h h' ↦ hx.inj a ha b hb ?_⟩ hc
    · obtain ⟨a, ha, y, -, rfl⟩ := ZFSet.mem_prod.mp (hx.func.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩
    · rw [apply_eq_of_mem hxF h, apply_eq_of_mem hxF h']
  · obtain ⟨a, ha⟩ := mem_ran.mp hy
    obtain ⟨hyM, hyf⟩ := mem_cantorRealsIn.mp (ZFSet.pair_mem_prod.mp (hx.func.1 ha)).2
    exact mem_cantorRealsIn.mpr ⟨hsub hyM, hyf⟩
  -- the indices of the reals in `A` have a small name
  let X := ZFSet.sep (fun ξ ↦ ∃ y ∈ A, ZFSet.pair ξ y ∈ x) (aleph1In M.carrier)
  have hX : X ∈ N := sep_mem_of_definable (by zfdef) (hsub h1M)
  have hXm {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) : ξ ∈ X ↔ apply x ξ ∈ A := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, y, hy, hp⟩ ↦ ?_, fun h ↦ ⟨hξ, _, h, pair_apply hx.func hξ⟩⟩
    rwa [apply_eq_of_mem hxF hp]
  obtain ⟨E, hE, ⟨hE0, hE1⟩, α, hα, hEX⟩ := exists_taskName (hAll.aleph2CC hCH)
    (hT.small_withAvoid hB hb hCH) hG h1M (fun ξ hξ ↦ ordinal_mem_heredCardLtIn h2
      isCardinalIn_aleph2In (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hξ))
    (hasInjectionIn_of_subset h1M fun _ h ↦ h) hX
  by_cases hEe : E = ∅
  · refine ⟨∅, empty_mem N, isCountableIn_empty, fun y hy ↦ iff_of_false (fun hyA ↦ ?_) ?_⟩
    · obtain ⟨ξ, hξ⟩ := mem_ran.mp hy
      have hξ1 := (ZFSet.pair_mem_prod.mp (hx.func.1 hξ)).1
      obtain ⟨p, -, hp⟩ := (hEX α hα (fun _ h ↦ h) ξ hξ1).mp
        ((hXm hξ1).mpr (apply_eq_of_mem hxF hξ ▸ hyA))
      exact ZFSet.notMem_empty _ (hEe ▸ hp)
    · rintro ⟨T, hT, -⟩
      exact ZFSet.notMem_empty _ hT
  -- take a late stage at which the bookkeeping gives this name
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs E hE α hα
  have hK := generic_upTo hG hβ
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  have hf := isFunction_of_isFunc hbf
  have hev := withAvoid_eval hB hb hf hβ hbβ hEe hE1 hK
  revert hH
  rw [hev]
  intro hH hsubW
  have hMK := subset_genericExtension _ hK.one_mem
  refine exists_family_of_generic hx hMK (hMK h1M) (hMK hB)
    (hMK (entry_mem hb (trans aleph2In_mem hβ))) (genericSet_mem_genericExtension _ hK.toIsFilter)
    hH hsubW fun ξ hξ ↦ ?_
  rw [← hXm hξ, hEX β hβ hαβ ξ hξ, target, ZFSet.mem_sep, and_iff_right hξ, entry_eq hf hbβ]
  exact exists_congr fun p ↦ and_congr_left' (mem_genericSet hK.subset)

/-- **The last model of the mixed iteration.** Over a model of GCH there are an uncountable
`Q`-set, `𝔠 = ℵ₂` and `𝔰 = ℵ₁`, and every `ω`-hitting family has an `ω`-hitting subfamily of size
at most `ℵ₁`. -/
theorem IsTame.last_model (hT : IsTame T) {x i : ZFSet.{u}} (hx : Codes M.carrier x i B)
    (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (withAvoid hB hb T) (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SmallHittingIn (M.extend _ hG).carrier := by
  have hAll := hT.allPic hB hb
  have hrow (γ) (hγ : γ ∈ aleph2In M.carrier) (K)
      (hK : IsGeneric (csIterPoset M (withAvoid hB hb T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
      RowPreservingFor (M.extend _ hK).carrier
        ((csIterStageQ M (withAvoid hB hb T) hγ).eval hK) tailRows :=
    withAvoid_stage hB hb (Φ := fun N Q ↦ RowPreservingFor N.carrier Q tailRows)
      (supplies_avoid_rowPreservingFor hB hb) hT.rows hγ hK
  have hQ := hT.existsQSetIn hB hb hx hCH hbf hbs hG
  exact ⟨hQ, ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
      aleph1In_mem (powerAleph1EqContinuumIn_implies_not_chIn hQ.powerAleph1EqContinuumIn),
      hAll.continuum_le hCH hG⟩,
    csIter_splittingNumberEqAleph1In hCH hAll.proper isLimitOrdinal_aleph2In.2.2 hrow
      (ZFSet.mem_insert _ _) hG, hAll.smallHittingIn hCH hrow hG⟩

/-! ### Souslin trees -/

variable {k : ZFSet.{u}} (hk : k ∈ M.carrier)

/-- The iterands for decoded trees preserve all rows. -/
theorem supplies_tree_rowPreserving :
    Supplies (treeSpec M hk hb) fun N Q ↦ RowPreserving N.carrier Q :=
  (treeData M hk).supplies_spec hb fun N hN c g hc hg ↦ by
    change RowPreserving N.carrier (treeStage N.carrier (hN digits_mem) (hN aleph1In_mem) (hN hk)
      hc hg)
    by_cases h : IsTask N.carrier (aleph1In M.carrier)
      (treeOf N.carrier (digits M.carrier) (aleph1In M.carrier) k c g)
    · rw [treeStage_tree h]
      exact rowPreserving_souslinTree _ h.2
    · rw [treeStage_one h]
      exact rowPreserving_of_countable (isCountableIn_singleton (empty_mem N.carrier))

/-- The decoded trees together with a tame iteration are tame. -/
theorem IsTame.withTrees (hT : IsTame T) : IsTame (withTrees hb hk T) where
  pic := supplies_withTrees hb hk (supplies_tree_isPicIn M hk hb) hT.pic
  rows := supplies_withTrees hb hk
    ((supplies_tree_rowPreserving hb hk).mono fun _ _ h ↦ h tailRows) hT.rows
  small γ P hcc hs := by
    by_cases h : γ ∈ tagged M b
    · simp only [BoundedQSet.withTrees, mix, ite_eq_left h]
      exact treeSpec_small M hk hb γ P hcc hs
    · simp only [BoundedQSet.withTrees, mix, ite_eq_right h]
      exact hT.small γ P hcc hs

/-- **No Souslin trees.** If the iteration uses the decoded trees at the tagged stages, then there
are no Souslin trees in the last model. -/
theorem IsTame.no_souslinTree (hT : IsTame T)
    (hkf : IsInjection (digits M.carrier) (aleph1In M.carrier) k) (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (withAvoid hB hb (BoundedQSet.withTrees hb hk T))
      (ZFSet.mem_insert _ _)) G) : ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  have hT' := hT.withTrees hb hk
  have hf := isFunction_of_isFunc hbf
  refine not_existsBinarySouslinTreeIn_of_trees hb hk hkf (hT'.allPic hB hb) hCH
    (hT'.small_withAvoid hB hb hCH) (fun β hβ c hc h0 K hK ↦ ?_) hbf hbs hG
  have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
  have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
  refine (treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by
      simp only [withAvoid, BoundedQSet.withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by
      simp only [withAvoid, BoundedQSet.withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by
      simp only [withAvoid, BoundedQSet.withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)

/-- The iterands of `T` are used cofinally often, also together with the decoded trees. -/
theorem cofinally_withAvoid {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies T Φ)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) :
    Cofinally (withAvoid hB hb T) Φ ∧
      Cofinally (withAvoid hB hb (BoundedQSet.withTrees hb hk T)) Φ := by
  have hf := isFunction_of_isFunc hbf
  have hs {β} (hβ : β ∈ aleph2In M.carrier) (hβb : ZFSet.pair β ∅ ∈ b) : β ∉ tasks M b :=
    fun h ↦ ((mem_tasks hf hβ hβb).mp h).1 rfl
  refine ⟨fun α hα ↦ ?_, fun α hα ↦ ?_⟩ <;>
    obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα <;>
    refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
  · exact mix_of_notMem _ h hβ (hs hβ hβb) hK
  have hs := hs hβ hβb
  have ht : β ∉ tagged M b := fun h ↦ ZFSet.notMem_empty _ ((mem_tagged hf hβ hβb).mp h)
  refine h β hβ _ rfl _ ?_ ?_ ?_ K hK
  · exact (csIterStageQ_QP _ hβ).trans (by
      simp only [withAvoid, BoundedQSet.withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by
      simp only [withAvoid, BoundedQSet.withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by
      simp only [withAvoid, BoundedQSet.withTrees, mix, ite_eq_right hs, ite_eq_right ht]; rfl)

end TopologyByExample.Forcing.AvoidCoding
