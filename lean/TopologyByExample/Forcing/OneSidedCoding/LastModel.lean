/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Tasks
public import TopologyByExample.Forcing.OneSidedCoding.QSet
public import TopologyByExample.Forcing.OneSidedCoding.Tasks
import all TopologyByExample.Forcing.BoundedQSet.Separate
import all TopologyByExample.Forcing.BoundedQSet.Tasks
import all TopologyByExample.Forcing.PartitionForcing.Different.Avoid

/-!
# The last model of an iteration with one-sided codes

Consider a countable support iteration of length `ω₂` with small conditions and a bookkeeping
function. Suppose that each small set which describes a task is given by the function at arbitrarily
late stages at which the iterand adds a generic filter for the forcing of this task. The iterand
itself may be this forcing or a copy of it. Then point-countable families of closed sets omit points
in the last model. If new functions are also dominated by functions of the ground model, then there
is an uncountable `Q`-set in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing PartitionForcing.Different
open BoundedQSet (Ground target target_mem tag tag_ne_empty exists_taskName small_insert)

/-- The generic object of the one-sided coding gives a set which codes `Y`, if the index set is the
first uncountable ordinal. -/
theorem exists_codes_of_eq (M : CTM.{u}) {B A e Y : ZFSet.{u}}
    (S : BoundedQSet.Setting M.carrier B A e Y) {I : ZFSet.{u}} (hI : I = aleph1In M.carrier)
    {hIM : I ∈ M.carrier} {hB : B ∈ M.carrier} {hA : A ∈ M.carrier} {he : e ∈ M.carrier}
    {hY : Y ∈ M.carrier} {H : Set ZFSet.{u}}
    (hH : IsGeneric (codePoset M.carrier hIM hB hA he hY) H) :
    ∃ P ∈ (M.extend _ hH).carrier, Codes I A Y P := by
  subst hI
  exact Setting.exists_codes M ⟨S⟩ hH

variable {M : CTM.{u}} (D : Ground M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

section Stage

variable {P : ForcingPoset M.carrier} {K : Set ZFSet.{u}} (hK : IsGeneric P K) {β : ZFSet.{u}}
  (hβ : β ∈ M.carrier)

/-- The forcing at a stage at which the bookkeeping gives a family of closed sets. -/
theorem stagePoset_thin (h : ∅ ∉ entry b β) : (taskData D).stagePoset P hK hb hβ =
    thinPoset (M.extend P hK).carrier (subset_genericExtension P hK.one_mem aleph1In_mem)
      (decode_mem (subset_genericExtension P hK.one_mem aleph1In_mem)
        (subset_genericExtension P hK.one_mem (entry_mem hb hβ))
        (genericSet_mem_genericExtension P hK.toIsFilter)) :=
  taskPoset_thin (W := (M.extend P hK).carrier)
    (hc := subset_genericExtension P hK.one_mem (entry_mem hb hβ))
    (hg := genericSet_mem_genericExtension P hK.toIsFilter) h

/-- The forcing at a stage at which the bookkeeping gives a set to be coded. -/
theorem stagePoset_code (h : ∅ ∈ entry b β) : (taskData D).stagePoset P hK hb hβ =
    codePoset (M.extend P hK).carrier (subset_genericExtension P hK.one_mem aleph1In_mem)
      (subset_genericExtension P hK.one_mem D.memB) (subset_genericExtension P hK.one_mem D.memA)
      (subset_genericExtension P hK.one_mem D.meme)
      (target_mem (subset_genericExtension P hK.one_mem aleph1In_mem)
        (subset_genericExtension P hK.one_mem (entry_mem hb hβ))
        (genericSet_mem_genericExtension P hK.toIsFilter)) :=
  taskPoset_code (W := (M.extend P hK).carrier)
    (hc := subset_genericExtension P hK.one_mem (entry_mem hb hβ))
    (hg := genericSet_mem_genericExtension P hK.toIsFilter) h

end Stage

variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- Each nonempty small set without the tag is given by the bookkeeping function at arbitrarily late
stages, at which the iterand adds a generic filter for the forcing of the task described by the
set. -/
def TasksOccur (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ x ∈ PartitionForcing.Small M.carrier, x ≠ ∅ → tag ∉ x → ∀ α ∈ aleph2In M.carrier,
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b ∧
      ∀ K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K) H
        (hH : IsGeneric ((csIterStageQ M S hβ).eval hK) H), ∃ H',
          ∃ hH' : IsGeneric ((taskData D).stagePoset _ hK hb (trans aleph2In_mem hβ)) H',
            ((M.extend _ hK).extend _ hH').carrier ⊆ ((M.extend _ hK).extend _ hH).carrier

/-- Each small set which contains the empty set and not the tag is given by the bookkeeping function
at arbitrarily late stages, at which the iterand adds a generic filter for the forcing of the task
described by the set. The tasks for partitions are not mentioned. -/
def CodesOccur (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ x ∈ PartitionForcing.Small M.carrier, ∅ ∈ x → tag ∉ x → ∀ α ∈ aleph2In M.carrier,
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b ∧
      ∀ K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K) H
        (hH : IsGeneric ((csIterStageQ M S hβ).eval hK) H), ∃ H',
          ∃ hH' : IsGeneric ((taskData D).stagePoset _ hK hb (trans aleph2In_mem hβ)) H',
            ((M.extend _ hK).extend _ hH').carrier ⊆ ((M.extend _ hK).extend _ hH).carrier

/-- If all tasks occur, then those for one-sided codes do. -/
theorem TasksOccur.codesOccur (h : TasksOccur D hb S) : CodesOccur D hb S :=
  fun x hx h0 ↦ h x hx fun he ↦ ZFSet.notMem_empty ∅ (he ▸ h0)

/-- **Partitions.** If all tasks occur, then point-countable families of closed sets omit points in
the last model. -/
theorem avoiding_of_tasksOccur (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hst : TasksOccur D hb S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    Avoiding (M.extend _ hG).carrier := by
  intro R hR hc ⟨T, hT⟩
  let W := (M.extend _ hG).carrier
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have h1W : aleph1In W = aleph1In M.carrier :=
    iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hsub : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hBf : (finSeqs ZFSet.omega.{u}) ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hB1 : HasInjectionIn M.carrier rndBinSeqs.{u} (aleph1In M.carrier) :=
    hasInjectionIn_trans hB hBf h1 (hasInjectionIn_of_subset hB rndBinSeqs_subset_finSeqs)
      (hasInjectionIn_trans hBf omega_mem h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset omega_mem hsub))
  have hBs : rndBinSeqs.{u} ⊆ PartitionForcing.Small M.carrier := fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small)
    (rndBinSeqs_subset_finSeqs ht)
  have hZ := prod_mem h1 hB
  have hZ1 : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) rndBinSeqs.{u})
      (aleph1In M.carrier) :=
    hasInjectionIn_trans hZ (prod_mem h1 h1) h1 (hasInjectionIn_prod_map h1 hB h1 h1
      (hasInjectionIn_of_subset h1 fun _ h ↦ h) hB1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)
  obtain ⟨E, hE, ⟨hE0, hE1⟩, α, hα, hER⟩ := exists_taskName hcc hPs hG hZ (fun z hz ↦ by
    obtain ⟨i, hi, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
    exact small_pair (ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)) (hBs ht)) hZ1 hR
  have hB0 : (∅ : ZFSet.{u}) ∈ rndBinSeqs := empty_mem_rndBinSeqs
  by_cases hEe : E = ∅
  · -- the family is empty
    obtain ⟨y, hy⟩ := Different.exists_point (N := W)
    refine ⟨y, hy.1, hy.2, fun i hi hr ↦ ?_⟩
    obtain ⟨p, -, hp⟩ := (hER α hα (fun _ h ↦ h) _ (ZFSet.pair_mem_prod.mpr
      ⟨h1W ▸ hi, hB0⟩)).mp (hr ∅ hB0 (ZFSet.empty_subset _))
    exact ZFSet.notMem_empty _ (hEe ▸ hp)
  obtain ⟨E', hE', -, α', hα', hET⟩ := exists_taskName hcc hPs hG hB hBs hB1 hT.1.1
  obtain ⟨δ, hδ, hαδ, hαδ'⟩ : ∃ δ ∈ aleph2In M.carrier, α ⊆ δ ∧ α' ⊆ δ := by
    have ho := isOrdinal_aleph2In (M := M.carrier)
    rcases (ho.mem hα).mem_trichotomous (ho.mem hα') with h | rfl | h
    · exact ⟨α', hα', (ho.mem hα').isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, (ho.mem hα).isTransitive _ h⟩
  obtain ⟨β, hβ, hδβ, hbβ, htask⟩ := hst E hE hEe hE1 δ hδ
  have hαβ : α ⊆ β := fun _ h ↦ hδβ (hαδ h)
  have hαβ' : α' ⊆ β := fun _ h ↦ hδβ (hαδ' h)
  have hβM : β ∈ M.carrier := trans h2 hβ
  have hK := generic_upTo hG hβ
  let P := csIterPoset M (S) (ZFSet.mem_insert_of_mem _ hβ)
  let K := upTo (S := S) β G
  let N := (M.extend P hK).carrier
  have hNW : N ⊆ W := upTo_subset hG hβ
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have h1N : aleph1In N = aleph1In M.carrier := iter_aleph1 hprop _ hK
  have hen : entry b β = E := entry_eq (isFunction_of_isFunc hbf) hbβ
  have hgK {p} : p ∈ genericSet P K ↔ p ∈ K := mem_genericSet hK.subset
  let R' := decode (aleph1In M.carrier) (entry b β) (genericSet P K)
  have hR' : ∀ i ∈ aleph1In N, ∀ t ∈ rndBinSeqs.{u}, ZFSet.pair i t ∈ R' ↔
      ZFSet.pair i t ∈ R := fun i hi t ht ↦ by
    have hi' : i ∈ aleph1In M.carrier := h1N ▸ hi
    refine (pair_mem_decode hi' ht).trans ?_
    rw [hen, hER β hβ hαβ _ (ZFSet.pair_mem_prod.mpr ⟨hi', ht⟩)]
    exact exists_congr fun p ↦ and_congr_left fun _ ↦ hgK
  have hc' : PointCountable N (aleph1In N) R' := hc.down hNW (h1W.trans h1N.symm) hR'
  have hTN : T ∈ N := by
    have hE'N : E' ∈ N := hMN (trans small_mem hE')
    have hgN : genericSet P K ∈ N := genericSet_mem_genericExtension _ hK.toIsFilter
    have : T = ZFSet.sep (fun t ↦ ∃ p ∈ genericSet P K, ZFSet.pair p t ∈ E') rndBinSeqs.{u} := by
      ext t
      rw [ZFSet.mem_sep]
      constructor
      · intro ht
        obtain ⟨p, hp, h⟩ := (hET β hβ hαβ' t (hT.1.2.1 ht)).mp ht
        exact ⟨hT.1.2.1 ht, p, hgK.mpr hp, h⟩
      · rintro ⟨ht, p, hp, h⟩
        exact (hET β hβ hαβ' t ht).mpr ⟨p, hgK.mp hp, h⟩
    rw [this]
    exact sep_mem_of_definable (by zfdef) rndBinSeqs_mem
  have hT' : IsThin N (aleph1In N) R' T := by
    refine ⟨⟨hTN, hT.1.2⟩, fun i hi t ht ↦ ?_⟩
    obtain ⟨s, hs, hts, h⟩ := hT.2 i ((h1W.trans h1N.symm) ▸ hi) t ht
    exact ⟨s, hs, hts, fun h' ↦ h ((hR' i hi s (hT.1.2.1 hs)).mp h')⟩
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  obtain ⟨H', hH', hsubH⟩ := htask K hK H hH
  revert hH'
  rw [stagePoset_thin D hb hK (trans h2 hβ) (hen.symm ▸ hE0)]
  intro hH' hsubH
  rw [h1N] at hc' hT'
  obtain ⟨y, hy, hyp, hyn⟩ := exists_new_point (M.extend P hK) _ _ hc' hT' hH'
  refine ⟨y, hsubW (hsubH hy), hyp, fun i hi hr ↦ ?_⟩
  have hi' : i ∈ aleph1In M.carrier := h1W ▸ hi
  exact hyn i hi' fun t ht hty ↦ (hR' i (h1N.symm ▸ hi') t ht).mpr (hr t ht hty)

/-- If all tasks for one-sided codes occur and new functions are dominated by old ones, then all
sets of indices are coded in the last model. -/
theorem exists_codes_of_codesOccur (hD : BoundedQSet.Setting M.carrier D.B D.A D.e ∅)
    (hdom : ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) K
      (hK : IsGeneric (csIterPoset M S hβ) K), ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
        ∃ g ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n)
    (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hst : CodesOccur D hb S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {Y : ZFSet.{u}}
    (hY : Y ∈ (M.extend _ hG).carrier) :
    ∃ P ∈ (M.extend _ hG).carrier, Codes (aleph1In M.carrier) D.A Y P := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have h0 := empty_mem M.carrier
  have hs0 : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem h0
  have hp0 := prod_mem h1 hs0
  let W := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hsm {i} (hi : i ∈ aleph1In M.carrier) : i ∈ PartitionForcing.Small M.carrier :=
    ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)
  have hX : ZFSet.prod (ZFSet.sep (· ∈ Y) (aleph1In M.carrier)) {∅} ∈ W :=
    prod_mem (sep_mem_of_definable (by zfdef) (hsub h1)) (hsub hs0)
  have hinj : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) {∅})
      (aleph1In M.carrier) := by
    refine hasInjectionIn_trans hp0 (prod_mem h1 h1) h1 (hasInjectionIn_of_subset hp0 ?_)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
    intro z hz
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mp hx ▸
      omega_subset_alephNatIn 1 ZFSet.omega_zero⟩
  obtain ⟨E, hE, ⟨-, hE1⟩, α, hα, hEY⟩ := exists_taskName hcc hPs hG hp0 (fun z hz ↦ by
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
    exact small_pair (hsm hi) (ZFSet.mem_singleton.mp hx ▸ small_empty)) hinj hX
  have hEs : insert ∅ E ∈ PartitionForcing.Small M.carrier := small_insert small_empty hE
  obtain ⟨β, hβ, hαβ, hbβ, htask⟩ := hst _ hEs (ZFSet.mem_insert ∅ E)
    (fun h ↦ (ZFSet.mem_insert_iff.mp h).elim tag_ne_empty hE1) α hα
  have hK := generic_upTo hG hβ
  let P := csIterPoset M (S) (ZFSet.mem_insert_of_mem _ hβ)
  let K := upTo (S := S) β G
  let N := (M.extend P hK).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have h1N : aleph1In N = aleph1In M.carrier := iter_aleph1 hprop _ hK
  have hen : entry b β = insert ∅ E := entry_eq (isFunction_of_isFunc hbf) hbβ
  have hgK {p} : p ∈ genericSet P K ↔ p ∈ K := mem_genericSet hK.subset
  have hpair {p i : ZFSet.{u}} : ZFSet.pair p (ZFSet.pair i ∅) ≠ ∅ := fun h ↦ by
    have : ({p} : ZFSet.{u}) ∈ ZFSet.pair p (ZFSet.pair i ∅) := ZFSet.mem_pair.mpr (.inl rfl)
    exact ZFSet.notMem_empty _ (h ▸ this)
  have ht {i} (hi : i ∈ aleph1In M.carrier) :
      i ∈ target (aleph1In M.carrier) (entry b β) (genericSet P K) ↔ i ∈ Y := by
    refine (ZFSet.mem_sep.trans (and_iff_right hi)).trans ?_
    have := hEY β hβ hαβ (ZFSet.pair i ∅)
      (ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mpr rfl⟩)
    rw [ZFSet.pair_mem_prod, ZFSet.mem_sep] at this
    simp only [ZFSet.mem_singleton, and_true, hi, true_and] at this
    rw [this, hen]
    refine exists_congr fun p ↦ and_congr hgK ?_
    exact ZFSet.mem_insert_iff.trans (or_iff_right hpair)
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  obtain ⟨H', hH', hsubH⟩ := htask K hK H hH
  have hSN : ∀ Z ∈ N, BoundedQSet.Setting N D.B D.A D.e Z := fun Z hZ ↦ ⟨hMN D.memB, hMN D.memA,
    hMN D.meme, hZ, hD.code, h1N.symm ▸ hD.tower.extend_of_dominated (hdom β _ K hK)⟩
  revert hH'
  rw [stagePoset_code D hb hK (trans h2 hβ) (by rw [hen]; exact ZFSet.mem_insert ∅ E)]
  intro hH' hsubH
  obtain ⟨P', hP', hs⟩ := exists_codes_of_eq (M.extend P hK) (hSN _ (target_mem (hMN h1)
    (hen.symm ▸ hMN (trans small_mem hEs)) (genericSet_mem_genericExtension _ hK.toIsFilter)))
      h1N.symm hH'
  exact ⟨P', hsubW (hsubH hP'), fun i hi ↦ (ht hi).symm.trans (hs i hi)⟩

/-- **An uncountable `Q`-set.** If all tasks for one-sided codes occur and new functions are
dominated by old ones, then there is an uncountable `Q`-set in the last model. -/
theorem existsQSetIn_of_codesOccur (hD : BoundedQSet.Setting M.carrier D.B D.A D.e ∅)
    (hdom : ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) K
      (hK : IsGeneric (csIterPoset M S hβ) K), ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
        ∃ g ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n)
    (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hst : CodesOccur D hb S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier := by
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  have C : BoundedQSet.Setting (M.extend _ hG).carrier D.B D.A D.e ∅ := ⟨hsub D.memB, hsub D.memA,
    hsub D.meme, empty_mem _, hD.code, h1.symm ▸ hD.tower.extend_of_dominated (hdom _ _ G hG)⟩
  refine existsQSetIn_of_codes C fun Z hZ _ ↦ ?_
  rw [h1]
  exact exists_codes_of_codesOccur D hb hD hdom hprop hcc hPs hbf hst hG hZ

/-- **An uncountable `Q`-set.** If all tasks occur and new functions are dominated by old ones, then
there is an uncountable `Q`-set in the last model. -/
theorem existsQSetIn_of_tasksOccur (hD : BoundedQSet.Setting M.carrier D.B D.A D.e ∅)
    (hdom : ∀ β (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) K
      (hK : IsGeneric (csIterPoset M S hβ) K), ∀ f ∈ omegaFunsIn (M.extend _ hK).carrier,
        ∃ g ∈ omegaFunsIn M.carrier, ∀ n ∈ ZFSet.omega, apply f n ∈ apply g n)
    (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hst : TasksOccur D hb S)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier :=
  existsQSetIn_of_codesOccur D hb hD hdom hprop hcc hPs hbf hst.codesOccur hG

end TopologyByExample.Forcing.OneSidedCoding
