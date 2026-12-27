/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.CreatureTower.Book
public import TopologyByExample.Forcing.CreatureTower.QSet
public import TopologyByExample.Forcing.CreatureTower.Spec
import TopologyByExample.Forcing.CreatureModel.Covering
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.ProperPreservation.Decided

/-!
# A tower and posets which split graphs along its sets

We iterate `ω₂` times with countable support. At even stages the iteration prolongs a tower. At odd
stages a bookkeeping function gives sets of indices, and we use posets which add a set containing
almost all points of the graphs of the functions with index in the given set over the last set of
the tower, and almost no points of the other graphs. At the odd stages without a task we use an
iterand which localizes functions for all bounds. In the last model there is an uncountable `Q`-set,
Borel's conjecture holds, `cov(ℳ) = ℵ₁`, and `𝔰`, `𝔟`, `non(ℳ)` are larger than `ℵ₁`.

The iterand at the even stages is Mathias forcing relative to the coideal of the tower at cofinally
many stages, and can have further tasks at the others. The properties of the iterands at the even
stages and of the posets for the tasks are collected in structures.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open ProperPreservation
open CreatureQSet hiding Avoiding tower

variable {M : CTM.{u}} {O : ZFSet.{u}}

/-- A uniformly defined poset which, over the set of the tower decoded from the coordinate `δ`,
splits the graphs of the functions according to a set of indices. The parameter of the poset is
the pair of `δ` and a code for the set of indices. -/
structure SplittingAlong (D : Params M.carrier) where
  /-- The poset, for a set given by a bookkeeping function and a generic filter. -/
  E : Described M.carrier
  small : E.X ⊆ PartitionForcing.Small M.carrier
  size : HasInjectionIn M.carrier E.X (aleph1In M.carrier)
  isPicIn : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {c g : ZFSet.{u}} (hc : c ∈ N.carrier)
    (hg : g ∈ N.carrier), IsPicIn N.carrier (E.poset N.carrier hN hc hg)
  souslin : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {c g : ZFSet.{u}} (hc : c ∈ N.carrier)
    (hg : g ∈ N.carrier), PreservesSouslin N (E.poset N.carrier hN hc hg)
  localizes : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {c g δ t : ZFSet.{u}}
    (hc : c ∈ N.carrier) (hg : g ∈ N.carrier), c = ZFSet.pair δ t → ∀ 𝓑 : (ℕ → ℕ) → Prop,
      (∀ b, 𝓑 b → ∀ᶠ i in Filter.atTop, zfNat i ∈ coordSet g δ →
        ∏ t ∈ Finset.range i, b t ≤ Num.C i) → ∀ H (hH : IsGeneric (E.poset N.carrier hN hc hg) H),
          LocalizesIn (widths M.carrier) 𝓑 N.carrier (N.extend _ hH).carrier
  meagre : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {c g δ t : ZFSet.{u}}
    (hc : c ∈ N.carrier) (hg : g ∈ N.carrier), c = ZFSet.pair δ t →
      aleph1In N.carrier = aleph1In M.carrier → CreatureQSet.Avoiding N.carrier Num.s' D.x →
        IsInfiniteSubOmega (coordSet g δ) → MakesMeagre N (E.poset N.carrier hN hc hg)
  splits : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {c g δ t : ZFSet.{u}}
    (hc : c ∈ N.carrier) (hg : g ∈ N.carrier), c = ZFSet.pair δ t →
      aleph1In N.carrier = aleph1In M.carrier → CreatureQSet.Avoiding N.carrier Num.s' D.x →
        IsInfiniteSubOmega (coordSet g δ) → ∀ H (hH : IsGeneric (E.poset N.carrier hN hc hg) H),
          ∃ Δ ∈ (N.extend _ hH).carrier, SplitsAlong (coordSet g δ) (aleph1In M.carrier) D.x Δ
            (target (aleph1In M.carrier) t g)

/-- A property of both parts is supplied by a mixed iteration. -/
theorem supplies_mix {A B : CSIterSpec M (aleph2In M.carrier)} {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies A Φ) (h' : Supplies B Φ) :
    Supplies (mix A B hS) Φ := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  by_cases hs : β ∈ S
  · simp only [mix, ite_eq_left hs] at h₁ h₂ h₃
    exact h β hβ P ho Q h₁ h₂ h₃ K hK
  · simp only [mix, ite_eq_right hs] at h₁ h₂ h₃
    exact h' β hβ P ho Q h₁ h₂ h₃ K hK

/-- The names of the conditions of the iterand which prolongs the tower are small. -/
theorem towerSpec_small {E : ZFSet.{u}} (hE : E ∈ M.carrier) {P : ForcingPoset M.carrier}
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier) :
    (towerData M.carrier hE).names P.P P.le ⊆ PartitionForcing.Small M.carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  exact (towerData M.carrier hE).names_small hcc hs (fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small) ht)
    (hasInjectionIn_trans (finSeqs_mem_of_mem hω) hω aleph1In_mem isCountableIn_finSeqs_omega
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))

variable {D : Params M.carrier} (F : SplittingAlong D) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

namespace SplittingAlong

/-- The iterand at the odd stages: the splitting posets at the stages with a task, and the iterands
of `T` at the others. -/
@[expose] noncomputable def oddSpec (T : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix (F.E.spec (predBook_mem aleph2In_mem hb)) T (tasks_mem hb)

/-- The iteration `T` can be used at the odd stages without a task. -/
structure IsPartner (T : CSIterSpec M (aleph2In M.carrier)) : Prop where
  pic : Supplies T fun N Q ↦ IsPicIn N.carrier Q
  localizes : ∀ 𝓑 : (ℕ → ℕ) → Prop, Supplies T fun N Q ↦ ∀ H (hH : IsGeneric Q H),
    LocalizesIn (widths M.carrier) 𝓑 N.carrier (N.extend _ hH).carrier
  small : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
    P.P ⊆ PartitionForcing.Small M.carrier →
      T.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier

/-- The iteration of length `ω₂` which uses the iterands of `A` at the even stages. -/
@[expose] noncomputable def iterOver (A T : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix A (F.oddSpec hb T) (evens_mem aleph2In_mem)

/-- The iteration of length `ω₂` which uses Mathias forcing relative to the coideal of the tower at
all even stages. -/
@[expose] noncomputable def iter (T : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) := F.iterOver hb (towerSpec M (evens_mem aleph2In_mem)) T

variable (A : CSIterSpec M (aleph2In M.carrier)) {T : CSIterSpec M (aleph2In M.carrier)}
  {K : Set ZFSet.{u}} {γ : ZFSet.{u}}

/-- At an odd stage without a task the iterand has the properties of the iterands of `T`. -/
theorem iter_partner {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies T Φ)
    (hγ : γ ∈ aleph2In M.carrier) (ho : γ ∉ evens (aleph2In M.carrier)) (hs : γ ∉ tasks M b)
    (hK : IsGeneric (csIterPoset M (F.iterOver hb A T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (F.iterOver hb A T) hγ).eval hK) := by
  refine h γ hγ _ rfl _ ?_ ?_ ?_ K hK
  · exact (csIterStageQ_QP _ hγ).trans (by
      simp only [iterOver, oddSpec, mix, ite_eq_right ho, ite_eq_right hs]; rfl)
  · exact (csIterStageQ_Qle _ hγ).trans (by
      simp only [iterOver, oddSpec, mix, ite_eq_right ho, ite_eq_right hs]; rfl)
  · exact (csIterStageQ_Qone _ hγ).trans (by
      simp only [iterOver, oddSpec, mix, ite_eq_right ho, ite_eq_right hs]; rfl)

/-- At an odd stage with a task the iterand is the splitting poset. -/
theorem iter_task (hγ : γ ∈ aleph2In M.carrier) (ho : γ ∉ evens (aleph2In M.carrier))
    (hs : γ ∈ tasks M b)
    (hK : IsGeneric (csIterPoset M (F.iterOver hb A T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (F.iterOver hb A T) hγ).eval hK = F.E.stagePoset _ hK
      (predBook_mem (V := M.carrier) aleph2In_mem hb) (trans aleph2In_mem hγ) := by
  refine F.E.eval_eq (predBook_mem aleph2In_mem hb) (trans aleph2In_mem hγ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hγ).trans (by
      simp only [iterOver, oddSpec, mix, ite_eq_right ho, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qle _ hγ).trans (by
      simp only [iterOver, oddSpec, mix, ite_eq_right ho, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qone _ hγ).trans (by
      simp only [iterOver, oddSpec, mix, ite_eq_right ho, ite_eq_left hs]; rfl)

namespace IsPartner

variable {A F} (hT : IsPartner T)

include hT

/-- The iterands at the odd stages satisfy the isomorphism condition. -/
theorem pic_odd : Supplies (F.oddSpec hb T) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_mix _ (F.E.supplies_spec _ fun N hN _ _ hc hg ↦ F.isPicIn N hN hc hg) hT.pic

/-- The iterands at odd stages localize functions for the bounds given by the last set of the
tower. -/
theorem localizesBelow
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b) :
    LocalizesBelow (F.iterOver hb A T) (evens (aleph2In M.carrier)) := by
  intro γ hγ ho K hK
  obtain ⟨δ, hδγ, rfl, hδ, hmax⟩ := exists_pred hγ ho
  intro H hH
  refine ⟨δ, hδγ, hδ, fun ξ hξ _ ↦ hmax ξ hξ, fun 𝓑 h𝓑 ↦ ?_⟩
  by_cases hs : insert δ δ ∈ tasks M b
  · obtain ⟨c, hc, -⟩ := hbf.2 _ hγ
    revert H
    rw [F.iter_task hb A hγ ho hs hK]
    exact F.localizes _ _ _ _ (entry_predBook (isFunction_of_isFunc hbf)
      (isOrdinal_aleph2In.isTransitive _ hγ hδγ) hγ hc) 𝓑 h𝓑
  · exact F.iter_partner hb A (hT.localizes 𝓑) hγ ho hs hK H hH

end IsPartner

end SplittingAlong

/-- The iteration `A` can be used at the even stages, and the stages in `O` are ordinary. -/
structure IsEvenPart (A : CSIterSpec M (aleph2In M.carrier)) (O : ZFSet.{u}) : Prop where
  /-- The iterands satisfy the isomorphism condition. -/
  pic : Supplies A fun N Q ↦ IsPicIn N.carrier Q
  /-- The names of the conditions are small. -/
  small : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
    P.P ⊆ PartitionForcing.Small M.carrier →
      A.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier
  /-- With each iterand at the odd stages a tower is prolonged at the even stages. -/
  uses : ∀ B : CSIterSpec M (aleph2In M.carrier), (Supplies B fun N Q ↦ IsPicIn N.carrier Q) →
    UsesSteps (mix A B (evens_mem aleph2In_mem)) (evens (aleph2In M.carrier)) O
  /-- The ordinary stages are cofinal in each even stage without an even predecessor. -/
  spaced : SpacedBy (aleph2In M.carrier) (evens (aleph2In M.carrier)) O
  /-- The ordinary stages are cofinal. -/
  cofinal : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ O

/-- Mathias forcing relative to the coideal of the tower can be used at all even stages. -/
theorem isEvenPart_towerSpec : IsEvenPart (towerSpec M (evens_mem aleph2In_mem))
    (evens (aleph2In M.carrier)) where
  pic := supplies_towerSpec_isPicIn _
  small _ _ hcc hs := towerSpec_small _ hcc hs
  uses _ hB := usesSteps_towerSpec _ (hB.mono fun _ _ h ↦ IsPicIn.proper h)
  spaced := spaced_evens
  cofinal _ h := (exists_even_odd h).1

namespace IsEvenPart

variable {A T : CSIterSpec M (aleph2In M.carrier)} {F : SplittingAlong D} {G : Set ZFSet.{u}}
  (hA : IsEvenPart A O) (hT : SplittingAlong.IsPartner T)

include hA hT

/-- All iterands satisfy the isomorphism condition. -/
theorem allPic : AllPic (F.iterOver hb A T) := allPic_mix _ hA.pic (hT.pic_odd hb)

/-- The conditions of the iteration are small. -/
theorem small_conditions (hCH : CHIn M.carrier) :
    (csIterPoset M (F.iterOver hb A T) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier := by
  refine small_conditions_of_stage _ ((hA.allPic hb hT).aleph2CC hCH) (fun γ P hcc hs ↦ ?_) _ _
  by_cases ho : γ ∈ evens (aleph2In M.carrier)
  · simp only [SplittingAlong.iterOver, mix, ite_eq_left ho]
    exact hA.small γ P hcc hs
  by_cases h : γ ∈ tasks M b
  · simp only [SplittingAlong.iterOver, SplittingAlong.oddSpec, mix, ite_eq_right ho,
      ite_eq_left h]
    exact F.E.names_small hcc hs F.small F.size
  · simp only [SplittingAlong.iterOver, SplittingAlong.oddSpec, mix, ite_eq_right ho,
      ite_eq_right h]
    exact hT.small γ P hcc hs

/-- The iteration prolongs a tower at even stages. -/
theorem usesSteps : UsesSteps (F.iterOver hb A T) (evens (aleph2In M.carrier)) O :=
  hA.uses _ (hT.pic_odd hb)

/-- The family of functions avoids slaloms at all stages of the iteration. -/
theorem avoiding (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hG : IsGeneric (csIterPoset M (F.iterOver hb A T) hβ) G) :
    CreatureQSet.Avoiding (M.extend _ hG).carrier Num.s' D.x := by
  have hprop := (hA.allPic (F := F) hb hT).proper
  obtain ⟨π, hπ⟩ := (bound_P (M := M.carrier)).1
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s'
  have hL := localizesIn_iteration (𝒲 := widths M.carrier) (𝓑 := CreatureQSet.Bound M.carrier)
    (fun _ h ↦ h.1) (fun _ h ↦ h.pow) ⟨_, bound_P⟩ hprop (fun γ hγ K hK H hH ↦ by
      by_cases ho : γ ∈ evens (aleph2In M.carrier)
      · exact (((hA.usesSteps hb hT).stage hA.spaced hγ ho hK).laver H hH |>.of_subset
            (subset_genericExtension _ hK.one_mem)).localizesIn _ _
      · obtain ⟨δ, -, -, -, h⟩ := hT.localizesBelow hb hbf γ hγ ho K hK H hH
        exact h _ fun b hb ↦ hb.prod_le.mono fun _ h _ ↦ h)
    (ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)) hβ hG
  exact D.avoiding.extend D.family hπ (fun _ h ↦ h) (subset_genericExtension _ hG.one_mem)
    (ProperIteration.iter_aleph1 hprop hβ hG) hL (fun _ h ↦ h.pow) bound_P hσ grows_s'
      (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n)) wide_s' hσ fun n ↦ (Num.s'_mul n).le

/-- If the bookkeeping takes all small values at arbitrarily late odd stages, then in the last model
the graphs of the functions are split for each set of indices, along some set of the tower. -/
theorem splits (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∉ evens (aleph2In M.carrier) ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M (F.iterOver hb A T) (ZFSet.mem_insert _ _)) G)
    {Y : ZFSet.{u}} (hY : Y ∈ (M.extend _ hG).carrier) :
    ∃ Δ ∈ (M.extend _ hG).carrier, ∃ C ∈ (M.extend _ hG).carrier,
      SplitsAlong C (aleph1In M.carrier) D.x Δ Y := by
  have hAll := hA.allPic (F := F) hb hT
  have hprop := hAll.proper
  obtain ⟨c, hc, h0, hc1, α, hα, hcY⟩ := exists_targetCode (hAll.aleph2CC hCH)
    (hA.small_conditions hb hT hCH) hG hY
  obtain ⟨β, hβ, hαβ, ho, hbβ⟩ := hbs c hc α hα
  obtain ⟨δ, hδβ, rfl, hδ, -⟩ := exists_pred hβ ho
  have hf := isFunction_of_isFunc hbf
  have hs : insert δ δ ∈ tasks M b := (mem_tasks hf hβ hbβ).mpr
    ⟨fun h ↦ ZFSet.notMem_empty _ (h ▸ h0), hc1⟩
  have hδκ := isOrdinal_aleph2In.isTransitive _ hβ hδβ
  have hK := ProperIteration.generic_upTo hG hβ
  let P := csIterPoset M (F.iterOver hb A T) (ZFSet.mem_insert_of_mem _ hβ)
  let K := ProperIteration.upTo (S := F.iterOver hb A T) (insert δ δ) G
  obtain ⟨H, hH, hsubW⟩ := ProperIteration.exists_step hG hβ
  have hU := hA.usesSteps (F := F) hb hT
  have hinf := coordSet_infinite hU hA.spaced hδβ hδ hK
  have hC : coordSet (genericSet P K) δ ∈ (M.extend _ hG).carrier := by
    obtain ⟨J, hJ, hP, hle, -, he⟩ := exists_coord hU hK hδκ hδ hδβ
      (selectiveAt hU hA.spaced δ hδκ hδ)
    rw [he]
    exact hsubW (subset_genericExtension _ hH.one_mem (hle (hP.mem _ hJ)))
  revert hH
  rw [F.iter_task hb A hβ ho hs hK]
  intro hH hsubW
  obtain ⟨Δ, hΔ, -, h⟩ := F.splits (M.extend P hK) _ _ _ (entry_predBook hf hδκ hβ hbβ)
    (ProperIteration.iter_aleph1 hprop _ hK) (hA.avoiding hb hT hbf _ hK) hinf H hH
  exact ⟨Δ, hsubW hΔ, _, hC, hinf, fun i hi ↦ (h i hi).mono fun j h hj a ha ↦
    (h hj a ha).trans (hcY _ hβ hαβ i hi)⟩

/-- **The last model.** Over a model of GCH there is an uncountable `Q`-set, Borel's conjecture
holds, `cov(ℳ) = ℵ₁`, the numbers `𝔰`, `𝔟` and `non(ℳ)` are larger than `ℵ₁`, and
`2^ℵ₁ = 𝔠 = ℵ₂`. -/
theorem last_model (hGCH : GCHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∉ evens (aleph2In M.carrier) ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M (F.iterOver hb A T) (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ BorelIn (M.extend _ hG).carrier ∧
      MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      ¬MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
      ¬BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hAll := hA.allPic (F := F) hb hT
  have hprop := hAll.proper
  have hf := isFunction_of_isFunc hbf
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := ProperIteration.iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  have hx := D.family.extend hsub h1
  have hU := hA.usesSteps (F := F) hb hT
  have hn := hAll.not_meagreUniformity hCH hG fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, ho, hβb⟩ := hbs {∅} (small_insert small_empty small_empty) α hα
    refine ⟨β, hβ, hαβ, fun hβ K hK ↦ ?_⟩
    have hs : β ∈ tasks M b := (mem_tasks hf hβ hβb).mpr
      ⟨tag_ne_empty, fun h ↦ tag_ne_empty (ZFSet.mem_singleton.mp h)⟩
    rw [F.iter_task hb A hβ ho hs hK]
    obtain ⟨δ, hδβ, rfl, hδ, -⟩ := exists_pred hβ ho
    exact F.meagre (M.extend _ hK) _ _ _ (entry_predBook hf
      (isOrdinal_aleph2In.isTransitive _ hβ hδβ) hβ hβb)
        (ProperIteration.iter_aleph1 hprop _ hK) (hA.avoiding hb hT hbf _ hK)
          (coordSet_infinite hU hA.spaced hδβ hδ hK)
  have hc := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem fun h ↦ hn (exists_notMeagre h)
  refine ⟨existsQSetIn_of_splitsAlong hx fun Z hZ _ ↦ h1.symm ▸
      hA.splits hb hT hCH hbf hbs hG hZ,
    borelIn_of_tower hU hA.spaced hA.cofinal hAll hCH hG
      (capturesTower hU hA.spaced (hT.localizesBelow hb hbf) hG),
    (hA.avoiding hb hT hbf _ hG).meagreCoveringEqAleph1In
      (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n)) hx.mem fun l hl j ↦ ?_, hn,
    hAll.not_bounding hCH hG (hU.cofinally hA.spaced
      (fun N _ hH ↦ addsDominating_coidealPoset N hH) hA.cofinal),
    hAll.not_splitting hCH hG (hU.cofinally hA.spaced
      (fun N _ hH ↦ addsUnsplit_coidealPoset N hH) hA.cofinal),
    ⟨hc, hAll.continuum_le hCH hG⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
      aleph2In_mem (powersetIn_mem omega_mem) (powerset_aleph1_le hGCH hprop (hAll.aleph2CC hCH)
        (hA.small_conditions hb hT hCH) hG) hc⟩
  obtain ⟨a, -, ha⟩ := hx.val l hl j
  exact ⟨a, (ha _).mpr rfl⟩

/-- A Souslin tree of the ground model remains Souslin if the iterands of `T` preserve Souslin
trees. -/
theorem preserves_souslin (hTS : Supplies T PreservesSouslin)
    (hG : IsGeneric (csIterPoset M (F.iterOver hb A T) (ZFSet.mem_insert _ _)) G) {W : ZFSet.{u}}
    (hW : W ∈ M.carrier) (hWS : IsBinarySouslinTreeIn M.carrier W) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier W :=
  (hA.usesSteps hb hT).preserves_souslin hA.spaced hW hWS
    (fun _ hβ hβE _ hK H hH ↦ mix_of_notMem _ (supplies_mix _ (F.E.supplies_spec _
      fun N hN _ _ hc hg ↦ F.souslin N hN hc hg) hTS) hβ hβE hK H hH W
        (subset_genericExtension _ hK.one_mem hW)) hG

end IsEvenPart

end TopologyByExample.Forcing.CreatureTower
