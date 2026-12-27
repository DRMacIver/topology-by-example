/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Separate
public import TopologyByExample.Forcing.BoundedQSet.Spec
public import TopologyByExample.Forcing.PartitionForcing.Different.PowerSet

/-!
# Tasks in iterations with other iterands

Consider a countable support iteration of length `ω₂` with small conditions. The bookkeeping
function gives a set for each stage. The empty set and the sets with the element `{∅}` are reserved
for other iterands. All other sets describe tasks. Suppose that each task is given at arbitrarily
late stages at which the iterand adds a generic filter for the forcing of the task. Then
point-countable families of closed sets omit points in the last model
(`avoiding_of_tasksOccur`). If, moreover, new functions are dominated by functions of the ground
model, then there is an uncountable `Q`-set (`existsQSetIn_of_tasksOccur`). In particular this holds
if the iteration uses the forcing of the task at all stages at which a task is given.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing
open ProperIteration (upTo generic_upTo upTo_subset exists_step iter_aleph1)

/-- A set with this element does not describe a task. -/
def tag : ZFSet.{u} := {∅}

/-- The tag is not empty. -/
theorem tag_ne_empty : tag.{u} ≠ ∅ := fun h ↦
  ZFSet.notMem_empty ∅ (h.subset (show ∅ ∈ tag from ZFSet.mem_singleton.mpr rfl))

variable {M : CTM.{u}} (D : Ground M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)
  {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- The iteration uses the forcing for the given task at all stages where the bookkeeping gives a
task. -/
def UsesTasks (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ β (hβ : β ∈ aleph2In M.carrier), ∀ c, ZFSet.pair β c ∈ b → c ≠ ∅ → tag ∉ c → ∀ K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
      (csIterStageQ M S hβ).eval hK = stagePoset M D _ hK hb (trans aleph2In_mem hβ)

/-- The iteration uses the coding forcing at all stages where the bookkeeping gives a set with the
element `∅` and without the element `{∅}`. -/
def UsesCodes (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ β (hβ : β ∈ aleph2In M.carrier), ∀ c, ZFSet.pair β c ∈ b → ∅ ∈ c → tag ∉ c → ∀ K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
      (csIterStageQ M S hβ).eval hK = stagePoset M D _ hK hb (trans aleph2In_mem hβ)

/-- An iteration which uses the forcing for every task uses the coding forcing. -/
theorem UsesTasks.usesCodes {D : Ground M.carrier} {hb : b ∈ M.carrier} (h : UsesTasks D hb S) :
    UsesCodes D hb S :=
  fun β hβ c hc h0 h1 ↦ h β hβ c hc (fun he ↦ ZFSet.notMem_empty _ (he ▸ h0)) h1

/-- Each small set `x` with `T x` and without the tag is given by the bookkeeping function at
arbitrarily late stages, at which the iterand adds a generic filter for the forcing which `Q` gives
for this set. The iterand itself may be this forcing or a copy of it. -/
def TasksOccur (Q : Iterand.Described M.carrier) (hb : b ∈ M.carrier)
    (S : CSIterSpec M (aleph2In M.carrier)) (T : ZFSet.{u} → Prop) : Prop :=
  ∀ x ∈ PartitionForcing.Small M.carrier, T x → tag ∉ x → ∀ α ∈ aleph2In M.carrier,
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b ∧
      ∀ K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K) H
        (hH : IsGeneric ((csIterStageQ M S hβ).eval hK) H), ∃ H',
          ∃ hH' : IsGeneric (Q.stagePoset _ hK hb (trans aleph2In_mem hβ)) H',
            ((M.extend _ hK).extend _ hH').carrier ⊆ ((M.extend _ hK).extend _ hH).carrier

/-- If the bookkeeping takes all small values arbitrarily late and the iteration uses the forcing
for the sets `c` with `T c`, then the tasks given by these sets occur. -/
theorem tasksOccur_of_eval_eq {T : ZFSet.{u} → Prop}
    (h : ∀ β (hβ : β ∈ aleph2In M.carrier), ∀ c, ZFSet.pair β c ∈ b → T c → tag ∉ c → ∀ K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
        (csIterStageQ M S hβ).eval hK = stagePoset M D _ hK hb (trans aleph2In_mem hβ))
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) : TasksOccur (mixData D) hb S T := by
  intro x hx h0 h1 α hα
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs x hx α hα
  refine ⟨β, hβ, hαβ, hbβ, fun K hK ↦ ?_⟩
  rw [h β hβ x hbβ h0 h1 K hK]
  exact fun H hH ↦ ⟨H, hH, fun _ h ↦ h⟩

/-- A small set of the last model has a small name consisting of pairs. -/
theorem exists_taskName
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {X Z : ZFSet.{u}}
    (hZ : Z ∈ M.carrier) (hZs : Z ⊆ PartitionForcing.Small M.carrier)
    (hZ1 : HasInjectionIn M.carrier Z (aleph1In M.carrier))
    (hX : X ∈ (M.extend _ hG).carrier) :
    ∃ E ∈ PartitionForcing.Small M.carrier, (∅ ∉ E ∧ {∅} ∉ E) ∧
      ∃ α ∈ aleph2In M.carrier, ∀ β ∈ aleph2In M.carrier, α ⊆ β →
        ∀ z ∈ Z, z ∈ X ↔ ∃ p ∈ upTo (S := S) β G, ZFSet.pair p z ∈ E :=
  exists_smallName_of_small hcc hPs hG hZ hZs hZ1 hX

/-- **A task for each set of indices.** For each set of countable ordinals in the last model there
is a small set which describes a task and from which this set is decoded at all late stages. -/
theorem exists_targetCode
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {Y : ZFSet.{u}}
    (hY : Y ∈ (M.extend _ hG).carrier) :
    ∃ c ∈ PartitionForcing.Small M.carrier, ∅ ∈ c ∧ tag ∉ c ∧
      ∃ α ∈ aleph2In M.carrier, ∀ β (hβ : β ∈ aleph2In M.carrier), α ⊆ β →
        ∀ i ∈ aleph1In M.carrier, i ∈ target (aleph1In M.carrier) c (genericSet
          (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) (upTo (S := S) β G)) ↔ i ∈ Y := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hs0 : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem (empty_mem M.carrier)
  have hp0 := prod_mem h1 hs0
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hX : ZFSet.prod (ZFSet.sep (· ∈ Y) (aleph1In M.carrier)) {∅} ∈ (M.extend _ hG).carrier :=
    prod_mem (sep_mem_of_definable (by zfdef) (hsub h1)) (hsub hs0)
  have hinj : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) {∅})
      (aleph1In M.carrier) := by
    refine hasInjectionIn_trans hp0 (prod_mem h1 h1) h1 (hasInjectionIn_of_subset hp0 ?_)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
    intro z hz
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mp hx ▸
      omega_subset_alephNatIn 1 ZFSet.omega_zero⟩
  obtain ⟨E, hE, ⟨-, hE1⟩, α, hα, hEY⟩ := exists_smallName_of_small hcc hPs hG hp0 (fun z hz ↦ by
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
    exact small_pair (ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi))
      (ZFSet.mem_singleton.mp hx ▸ small_empty)) hinj hX
  refine ⟨insert ∅ E, small_insert small_empty hE, ZFSet.mem_insert ∅ E,
    fun h ↦ (ZFSet.mem_insert_iff.mp h).elim tag_ne_empty hE1, α, hα, fun β hβ hαβ i hi ↦ ?_⟩
  have hK := generic_upTo hG hβ
  have hpair {p i : ZFSet.{u}} : ZFSet.pair p (ZFSet.pair i ∅) ≠ ∅ := fun h ↦ by
    have : ({p} : ZFSet.{u}) ∈ ZFSet.pair p (ZFSet.pair i ∅) := ZFSet.mem_pair.mpr (.inl rfl)
    exact ZFSet.notMem_empty _ (h ▸ this)
  refine (ZFSet.mem_sep.trans (and_iff_right hi)).trans ?_
  have := hEY β hβ hαβ (ZFSet.pair i ∅)
    (ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mpr rfl⟩)
  rw [ZFSet.pair_mem_prod, ZFSet.mem_sep] at this
  simp only [ZFSet.mem_singleton, and_true, hi, true_and] at this
  rw [this]
  exact exists_congr fun p ↦ and_congr (mem_genericSet hK.subset)
    (ZFSet.mem_insert_iff.trans (or_iff_right hpair))

/-- **Partitions.** Suppose that all tasks occur, and that the forcing for a point-countable family
of closed sets is the one which adds a point outside these sets. Then point-countable families of
closed sets omit points in the last model. -/
theorem avoiding_of_tasksOccur {Q : Iterand.Described M.carrier}
    (hthin : ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M.carrier ⊆ N) {c g : ZFSet.{u}}
      (hc : c ∈ N) (hg : g ∈ N), ∅ ∉ c → Q.poset N hN hc hg =
        thinPoset N (hN aleph1In_mem) (decode_mem (hN aleph1In_mem) hc hg))
    (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hst : TasksOccur Q hb S (· ≠ ∅))
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    Avoiding (M.extend _ hG).carrier := by
  refine avoiding_of_thinPoset hprop hcc hPs (fun c hc hne h0 h1 α hα ↦ ?_) hG
  obtain ⟨β, hβ, hαβ, hbβ, h⟩ := hst c hc hne h1 α hα
  obtain rfl := entry_eq (isFunction_of_isFunc hbf) hbβ
  refine ⟨β, hβ, hαβ, fun K hK _ _ ↦ ?_⟩
  have he : Q.stagePoset _ hK hb (trans aleph2In_mem hβ) = _ :=
    hthin (M.extend _ hK).carrier (subset_genericExtension _ hK.one_mem) _ _ h0
  exact he ▸ h K hK

/-- The forcings which `Q` gives for the sets with the element `∅` add codes for the sets of
indices. -/
def AddsCodes (Q : Iterand.Described M.carrier) (D : Ground M.carrier) : Prop :=
  ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {c g : ZFSet.{u}} (hc : c ∈ N.carrier)
    (hg : g ∈ N.carrier), ∅ ∈ c → aleph1In N.carrier = aleph1In M.carrier →
    (∀ Z ∈ N.carrier, Setting N.carrier D.B D.A D.e Z) →
      ∀ H (hH : IsGeneric (Q.poset N.carrier hN hc hg) H), ∃ P ∈ (N.extend _ hH).carrier,
        Codes (aleph1In M.carrier) D.A (target (aleph1In M.carrier) c g) P

/-- **An uncountable `Q`-set.** If tasks which add codes for all sets of indices occur and new
functions are dominated by old ones, then there is an uncountable `Q`-set in the last model. -/
theorem existsQSetIn_of_tasksOccur {Q : Iterand.Described M.carrier} (hcode : AddsCodes Q D)
    (hD : Setting M.carrier D.B D.A D.e ∅)
    (hdom : ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) K
      (hK : IsGeneric (csIterPoset M S hβ) K), ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
        ∃ g ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n)
    (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hst : TasksOccur Q hb S (∅ ∈ ·))
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  let W := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have h1W : aleph1In W = aleph1In M.carrier := iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  have C : Setting W D.B D.A D.e ∅ := ⟨hsub D.memB, hsub D.memA, hsub D.meme, empty_mem _, hD.code,
    h1W.symm ▸ hD.tower.extend_of_dominated (hdom _ _ G hG)⟩
  refine C.isAlmostDisjoint.existsQSetIn_of_codes fun Y hY _ ↦ ?_
  rw [h1W]
  obtain ⟨c, hcs, h0, hc1, α, hα, hcY⟩ := exists_targetCode hcc hPs hG hY
  obtain ⟨β, hβ, hαβ, hbβ, htask⟩ := hst c hcs h0 hc1 α hα
  obtain rfl := entry_eq (isFunction_of_isFunc hbf) hbβ
  have hK := generic_upTo hG hβ
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1N := iter_aleph1 hprop _ hK
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  obtain ⟨H', hH', hsubH⟩ := htask _ hK H hH
  obtain ⟨P', hP', hs⟩ := hcode (M.extend _ hK) hMN (hMN (entry_mem hb (trans aleph2In_mem hβ)))
    (genericSet_mem_genericExtension _ hK.toIsFilter) h0 h1N (fun Z hZ ↦ ⟨hMN D.memB, hMN D.memA,
      hMN D.meme, hZ, hD.code, h1N.symm ▸ hD.tower.extend_of_dominated (hdom β _ _ hK)⟩) H' hH'
  exact ⟨P', hsubW (hsubH hP'), fun i hi ↦ (hcY β hβ hαβ i hi).symm.trans (hs i hi)⟩

/-- If the bookkeeping takes all small values arbitrarily late, then point-countable families omit
points in the last model. -/
theorem avoiding_of_tasks (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : UsesTasks D hb S)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    Avoiding (M.extend _ hG).carrier :=
  avoiding_of_tasksOccur hb (fun _ _ _ _ _ hc hg h ↦ mixPoset_thin (hc := hc) (hg := hg) h) hprop
    hcc hPs hbf (tasksOccur_of_eval_eq D hb hst hbs) hG

/-- The coding forcings of `BoundedQSet` add codes. -/
theorem addsCodes_mixData : AddsCodes (mixData D) D := by
  intro N hN c g hc hg h0 h1 hS H
  rw [show (mixData D).poset N.carrier hN hc hg = _ from mixPoset_code (hc := hc) (hg := hg) h0]
  intro hH
  obtain ⟨P, hP, h⟩ := (hS _ (target_mem (hN aleph1In_mem) hc hg)).exists_separates N h1.symm hH
  exact ⟨P, hP, h1 ▸ (hS _ (empty_mem _)).isAlmostDisjoint.codes (h1.symm ▸ h)⟩

/-- If the bookkeeping takes all small values arbitrarily late and new functions are dominated by
old ones, then there is an uncountable `Q`-set in the last model. -/
theorem existsQSetIn_of_codes (hD : Setting M.carrier D.B D.A D.e ∅)
    (hdom : ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) K
      (hK : IsGeneric (csIterPoset M S hβ) K), ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
        ∃ g ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n)
    (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : UsesCodes D hb S)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier :=
  existsQSetIn_of_tasksOccur D hb (addsCodes_mixData D) hD hdom hprop hcc hPs hbf
    (tasksOccur_of_eval_eq D hb hst hbs) hG

/-- The previous theorem for iterations which use the forcing for every task: if the
bookkeeping takes all small values arbitrarily late and new functions are dominated by
old ones, then there is an uncountable `Q`-set in the last model. -/
theorem existsQSetIn_of_tasks (hD : Setting M.carrier D.B D.A D.e ∅)
    (hdom : ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) K
      (hK : IsGeneric (csIterPoset M S hβ) K), ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
        ∃ g ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n)
    (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : UsesTasks D hb S)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier :=
  existsQSetIn_of_codes D hb hD hdom hprop hcc hPs hst.usesCodes hbf hbs hG

end TopologyByExample.Forcing.BoundedQSet
