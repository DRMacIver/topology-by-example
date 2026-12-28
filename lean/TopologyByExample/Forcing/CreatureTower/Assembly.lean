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

We iterate `ω₂` times with countable support. Certain stages prolong a tower. A splitting task
immediately after such a stage is given a set of indices. Over the last member of the tower the
task adds a set containing almost all points of the graphs of the functions with index in the
given set and almost no points of the other graphs. At other stages we allow iterands which
localize functions for all bounds. In the last model there is an uncountable `Q`-set,
Borel's conjecture holds, `cov(ℳ) = ℵ₁`, and `𝔰`, `𝔟`, `non(ℳ)` are larger than `ℵ₁`.

Mathias forcing relative to the coideal occurs at cofinally many of the tower stages. Using
all even stages for the tower is one choice. The model construction applies unchanged if some
stages are reserved, provided that the tower stages still have selective coideals.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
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
  E : Iterand.Described M.carrier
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

/-- The names of the conditions of the iterand which prolongs the tower are small. -/
theorem towerSpec_small {E : ZFSet.{u}} (hE : E ∈ M.carrier) {P : ForcingPoset M.carrier}
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier) :
    (towerData M.carrier hE).names P.P P.le ⊆ PartitionForcing.Small M.carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  exact (towerData M.carrier hE).names_small hcc hs (fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small) ht)
    (hasInjectionIn_trans (finSeqs_mem_of_mem hω) hω aleph1In_mem isCountableIn_finSeqs_omega
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))

section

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
  small : Iterand.HasSmallNames T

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
    Φ (M.extend _ hK) ((csIterStageQ M (F.iterOver hb A T) hγ).eval hK) :=
  SameStage.stage (.trans (.mix_right _ ho) (.mix_right _ hs)) h hγ hK

/-- At an odd stage with a task the iterand is the splitting poset. -/
theorem iter_task (hγ : γ ∈ aleph2In M.carrier) (ho : γ ∉ evens (aleph2In M.carrier))
    (hs : γ ∈ tasks M b)
    (hK : IsGeneric (csIterPoset M (F.iterOver hb A T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    (csIterStageQ M (F.iterOver hb A T) hγ).eval hK = F.E.stagePoset _ hK
      (predBook_mem (V := M.carrier) aleph2In_mem hb) (trans aleph2In_mem hγ) :=
  F.E.eval_of_sameStage (predBook_mem aleph2In_mem hb)
    (.trans (.mix_right _ ho) (.mix_left _ hs)) hγ hK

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
  small : Iterand.HasSmallNames A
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

end

section

variable {E b : ZFSet.{u}} {A S T : CSIterSpec M (aleph2In M.carrier)}
  {D : Params M.carrier} {F : SplittingAlong D} {G : Set ZFSet.{u}}

/-- The preservation and localisation data of the iteration. -/
structure RunsTower (S : CSIterSpec M (aleph2In M.carrier)) (E O : ZFSet.{u}) : Prop
    extends SelectiveSteps S E O where
  /-- The iterands have the isomorphism condition. -/
  allPic : AllPic S
  /-- The names of the conditions are small. -/
  small : Iterand.HasSmallNames S
  /-- The ordinary stages are cofinal. -/
  cofinal : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ O
  /-- Intervening iterands localise along a last member, or for all bounds. -/
  outside : LocalizesOutside S E

/-- A splitting poset receives the index code and the coordinate to use.
Only its actual occurrences matter. No hypothesis on the unused entries
of the parameter function is required. -/
@[expose] def RunsTasks (S : CSIterSpec M (aleph2In M.carrier)) (E : ZFSet.{u})
    (F : SplittingAlong D) (hb : b ∈ M.carrier) : Prop :=
  ∀ x ∈ PartitionForcing.Small M.carrier, x ≠ ∅ → tag ∉ x → ∀ α ∈ aleph2In M.carrier,
    ∃ δ ∈ E, insert δ δ ∈ aleph2In M.carrier ∧ α ⊆ insert δ δ ∧
      entry b (insert δ δ) = ZFSet.pair δ x ∧ SameStage S (F.E.spec hb) (insert δ δ)

namespace RunsTower

variable (hS : RunsTower S E O) {hb : b ∈ M.carrier}

include hS

/-- The full iteration has small conditions. -/
theorem small_conditions (hCH : CHIn M.carrier) :
    (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier :=
  Iterand.small_conditions_of_stage _ (hS.allPic.aleph2CC hCH) hS.small _ _

/-- The family of functions avoids slaloms at all stages of the iteration. -/
theorem avoiding (D : Params M.carrier)
    {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hG : IsGeneric (csIterPoset M S hβ) G) :
    CreatureQSet.Avoiding (M.extend _ hG).carrier Num.s' D.x := by
  have hprop := hS.allPic.proper
  obtain ⟨π, hπ⟩ := (bound_P (M := M.carrier)).1
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s'
  have hL := localizesIn_iteration (𝒲 := widths M.carrier) (𝓑 := CreatureQSet.Bound M.carrier)
    (fun _ h ↦ h.1) (fun _ h ↦ h.pow) ⟨_, bound_P⟩ hprop (fun γ hγ K hK H hH ↦ by
      by_cases ho : γ ∈ E
      · exact ((hS.stage hγ ho hK).laver H hH |>.of_subset
            (subset_genericExtension _ hK.one_mem)).localizesIn _ _
      rcases hS.outside γ hγ ho K hK H hH with h | ⟨δ, -, -, -, h⟩
      · exact h _
      exact h _ fun b hb ↦ hb.prod_le.mono fun _ h _ ↦ h)
    (ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)) hβ hG
  exact D.avoiding.extend D.family hπ (fun _ h ↦ h) (subset_genericExtension _ hG.one_mem)
    (ProperIteration.iter_aleph1 hprop hβ hG) hL (fun _ h ↦ h.pow) bound_P hσ grows_s'
      (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n)) wide_s' hσ fun n ↦ (Num.s'_mul n).le

/-- The splitting forcing treats every set of indices along some member
of the tower. -/
theorem splits (hCH : CHIn M.carrier) (ht : RunsTasks S E F hb)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    {Y : ZFSet.{u}} (hY : Y ∈ (M.extend _ hG).carrier) :
    ∃ Δ ∈ (M.extend _ hG).carrier, ∃ C ∈ (M.extend _ hG).carrier,
      SplitsAlong C (aleph1In M.carrier) D.x Δ Y := by
  obtain ⟨c, hc, h0, hc1, α, hα, hcY⟩ := exists_targetCode (hS.allPic.aleph2CC hCH)
    (hS.small_conditions hCH) hG hY
  obtain ⟨δ, hδ, hβ, hαβ, he, hs⟩ := ht c hc (fun h ↦ ZFSet.notMem_empty _ (h ▸ h0)) hc1 α hα
  have hδβ : δ ∈ insert δ δ := ZFSet.mem_insert _ _
  have hδκ := isOrdinal_aleph2In.isTransitive _ hβ hδβ
  have hK := ProperIteration.generic_upTo hG hβ
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)
  let K := ProperIteration.upTo (S := S) (insert δ δ) G
  obtain ⟨H, hH, hsubW⟩ := ProperIteration.exists_step hG hβ
  have hinf := hS.coordSet_infinite hδβ hδ hK
  have hC : coordSet (genericSet P K) δ ∈ (M.extend _ hG).carrier := by
    obtain ⟨J, hJ, hP, hle, -, he⟩ := exists_coord hS.toUsesSteps hK hδκ hδ hδβ
      (hS.selective δ hδκ hδ)
    rw [he]
    exact upTo_subset hG hβ (hle (hP.mem _ hJ))
  revert hH
  rw [F.E.eval_of_sameStage hb hs hβ hK]
  intro hH hsubW
  obtain ⟨Δ, hΔ, -, h⟩ := F.splits (M.extend P hK) _ _ _ he
    (ProperIteration.iter_aleph1 hS.proper _ hK) (hS.avoiding D _ hK) hinf H hH
  exact ⟨Δ, hsubW hΔ, _, hC, hinf, fun i hi ↦ (h i hi).mono fun j h hj a ha ↦
    (h hj a ha).trans (hcY _ hβ hαβ i hi)⟩

/-- **The last model.** Over a model of GCH there is an uncountable `Q`-set, Borel's conjecture
holds, `cov(ℳ) = ℵ₁`, the numbers `𝔰`, `𝔟` and `non(ℳ)` are larger than `ℵ₁`, and
`2^ℵ₁ = 𝔠 = ℵ₂`. -/
theorem last_model (hGCH : GCHIn M.carrier) (ht : RunsTasks S E F hb)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ BorelIn (M.extend _ hG).carrier ∧
      MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      ¬MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
      ¬BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hAll := hS.allPic
  have hprop := hS.proper
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := ProperIteration.iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  have hx := D.family.extend hsub h1
  have hn := hAll.not_meagreUniformity hCH hG fun α hα ↦ by
    obtain ⟨δ, hδ, hβ, hαβ, he, hs⟩ := ht {∅} (small_insert small_empty small_empty)
      tag_ne_empty (fun h ↦ tag_ne_empty (ZFSet.mem_singleton.mp h)) α hα
    refine ⟨_, hβ, hαβ, fun hβ K hK ↦ ?_⟩
    rw [F.E.eval_of_sameStage hb hs hβ hK]
    exact F.meagre (M.extend _ hK) _ _ _ he (ProperIteration.iter_aleph1 hprop _ hK)
      (hS.avoiding D _ hK) (hS.coordSet_infinite (ZFSet.mem_insert _ _) hδ hK)
  have hc := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem fun h ↦ hn (exists_notMeagre h)
  refine ⟨existsQSetIn_of_splitsAlong hx fun Z hZ _ ↦ h1.symm ▸ hS.splits hCH ht hG hZ,
    hS.borelIn hS.cofinal hAll hCH hG (hS.capturesTower hS.outside hG),
    (hS.avoiding D _ hG).meagreCoveringEqAleph1In
      (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n)) hx.mem fun l hl j ↦ ?_, hn,
    hAll.not_bounding hCH hG (hS.cofinally
      (fun N _ hH ↦ addsDominating_coidealPoset N hH) hS.cofinal),
    hAll.not_splitting hCH hG (hS.cofinally
      (fun N _ hH ↦ addsUnsplit_coidealPoset N hH) hS.cofinal),
    ⟨hc, hAll.continuum_le hCH hG⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
      aleph2In_mem (powersetIn_mem omega_mem) (powerset_aleph1_le hGCH hprop (hAll.aleph2CC hCH)
        (hS.small_conditions hCH) hG) hc⟩
  obtain ⟨a, -, ha⟩ := hx.val l hl j
  exact ⟨a, (ha _).mpr rfl⟩

end RunsTower

/-- A partial book suffices. A task outside the tower must immediately
follow a tower stage. -/
structure FollowsTower (M : CTM.{u}) (E b : ZFSet.{u}) : Prop where
  /-- At most one value is assigned at each stage. -/
  func : IsFunction b
  /-- A splitting task can read a previous tower coordinate. -/
  pred : ∀ γ ∈ aleph2In M.carrier, γ ∉ E → γ ∈ tasks M b → ∃ δ ∈ E, γ = insert δ δ

/-- Every possible value is supplied cofinally often away from the tower. -/
@[expose] def LateOutside (M : CTM.{u}) (E b : ZFSet.{u}) : Prop :=
  ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∉ E ∧ ZFSet.pair β x ∈ b

namespace FollowsTower

variable (hf : FollowsTower M E b) (hb : b ∈ M.carrier) (hE : E ∈ M.carrier)

include hf

/-- The task receives the correct parameter after a tower stage. -/
theorem runsTasks (hl : LateOutside M E b) :
    RunsTasks (mix A (F.oddSpec hb T) hE) E F (predBook_mem aleph2In_mem hb) := by
  intro x hx h0 ht α hα
  obtain ⟨β, hβ, hαβ, ho, hbβ⟩ := hl x hx α hα
  have hs : β ∈ tasks M b := (mem_tasks hf.func hβ hbβ).mpr ⟨h0, ht⟩
  obtain ⟨δ, hδ, rfl⟩ := hf.pred β hβ ho hs
  have hδκ := isOrdinal_aleph2In.isTransitive _ hβ (ZFSet.mem_insert _ _)
  exact ⟨δ, hδ, hβ, hαβ, entry_predBook hf.func hδκ hβ hbβ,
    (SameStage.mix_right _ ho).trans (.mix_left _ hs)⟩

/-- A task uses the estimate from the preceding tower coordinate. At an
idle stage the partner gives unrestricted localisation. -/
theorem outside (hT : SplittingAlong.IsPartner T) :
    LocalizesOutside (mix A (F.oddSpec hb T) hE) E := by
  intro γ hγ ho K hK H hH
  by_cases hs : γ ∈ tasks M b
  · obtain ⟨δ, hδ, rfl⟩ := hf.pred γ hγ ho hs
    obtain ⟨-, c, -, hc, -⟩ := ZFSet.mem_sep.mp hs
    have hδγ : δ ∈ insert δ δ := ZFSet.mem_insert _ _
    have hδκ := isOrdinal_aleph2In.isTransitive _ hγ hδγ
    refine .inr ⟨δ, hδγ, hδ, fun ξ hξ _ ↦ ?_, fun 𝓑 h𝓑 ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
      exacts [fun _ h ↦ h, (isOrdinal_aleph2In.mem hδκ).isTransitive _ hξ]
    revert H
    erw [F.E.eval_of_sameStage (predBook_mem aleph2In_mem hb)
      (.trans (.mix_right _ ho) (.mix_left _ hs)) hγ hK]
    exact F.localizes _ _ _ _ (entry_predBook hf.func hδκ hγ hc) 𝓑 h𝓑
  · exact .inl fun 𝓑 ↦ SameStage.stage (.trans (.mix_right _ ho) (.mix_right _ hs))
      (hT.localizes 𝓑) hγ hK H hH

/-- A selective tower schedule and an appropriate partner give the
preservation hypotheses of the model construction. -/
theorem runsTower (hT : SplittingAlong.IsPartner T)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hAs : Iterand.HasSmallNames A)
    (hS : SelectiveSteps (mix A (F.oddSpec hb T) hE) E O)
    (hcof : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ O) :
    RunsTower (mix A (F.oddSpec hb T) hE) E O where
  toSelectiveSteps := hS
  allPic := allPic_mix _ hA (hT.pic_odd hb)
  small := .mix _ hAs (.mix _ (fun _ _ hcc hs ↦ F.E.names_small hcc hs F.small F.size) hT.small)
  cofinal := hcof
  outside := hf.outside hb hE hT

end FollowsTower

end

variable {D : Params M.carrier} (F : SplittingAlong D) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

namespace IsEvenPart

variable {A T : CSIterSpec M (aleph2In M.carrier)} {F : SplittingAlong D} {G : Set ZFSet.{u}}
  (hA : IsEvenPart A O) (hT : SplittingAlong.IsPartner T)

/-- A task at an odd stage always follows an even stage. -/
theorem follows (hf : IsFunction b) : FollowsTower M (evens (aleph2In M.carrier)) b :=
  ⟨hf, fun _ hγ ho _ ↦
    let ⟨δ, _, he, hδ, _⟩ := exists_pred hγ ho
    ⟨δ, hδ, he⟩⟩

include hA hT

/-- All iterands satisfy the isomorphism condition. -/
theorem allPic : AllPic (F.iterOver hb A T) := allPic_mix _ hA.pic (hT.pic_odd hb)

/-- The conditions of the iteration are small. -/
theorem small_conditions (hCH : CHIn M.carrier) :
    (csIterPoset M (F.iterOver hb A T) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier :=
  Iterand.small_conditions_of_stage _ ((hA.allPic hb hT).aleph2CC hCH)
    (.mix _ hA.small (.mix _ (fun _ _ hcc hs ↦ F.E.names_small hcc hs F.small F.size) hT.small))
    _ _

/-- The iteration prolongs a tower at even stages. -/
theorem usesSteps : UsesSteps (F.iterOver hb A T) (evens (aleph2In M.carrier)) O :=
  hA.uses _ (hT.pic_odd hb)

/-- The original alternating schedule is an instance of the same model construction. -/
theorem runsTower (hf : IsFunction b) : RunsTower (F.iterOver hb A T)
    (evens (aleph2In M.carrier)) O :=
  (follows (M := M) hf).runsTower hb (evens_mem aleph2In_mem) hT hA.pic hA.small
    ((hA.usesSteps hb hT).of_spaced hA.spaced) hA.cofinal

/-- The family of functions avoids slaloms at all stages of the iteration. -/
theorem avoiding (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hG : IsGeneric (csIterPoset M (F.iterOver hb A T) hβ) G) :
    CreatureQSet.Avoiding (M.extend _ hG).carrier Num.s' D.x :=
  (hA.runsTower (F := F) hb hT (isFunction_of_isFunc hbf)).avoiding D _ hG

/-- If the bookkeeping takes all small values at arbitrarily late odd stages, then in the last model
the graphs of the functions are split for each set of indices, along some set of the tower. -/
theorem splits (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∉ evens (aleph2In M.carrier) ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M (F.iterOver hb A T) (ZFSet.mem_insert _ _)) G)
    {Y : ZFSet.{u}} (hY : Y ∈ (M.extend _ hG).carrier) :
    ∃ Δ ∈ (M.extend _ hG).carrier, ∃ C ∈ (M.extend _ hG).carrier,
      SplitsAlong C (aleph1In M.carrier) D.x Δ Y :=
  let hf := isFunction_of_isFunc hbf
  (hA.runsTower (F := F) hb hT hf).splits hCH
    ((follows (M := M) hf).runsTasks hb (evens_mem aleph2In_mem) hbs) hG hY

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
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier :=
  let hf := isFunction_of_isFunc hbf
  (hA.runsTower (F := F) hb hT hf).last_model hGCH
    ((follows (M := M) hf).runsTasks hb (evens_mem aleph2In_mem) hbs) hG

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
