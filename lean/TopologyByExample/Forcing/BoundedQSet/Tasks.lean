/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Separate
public import TopologyByExample.Forcing.BoundedQSet.Spec
public import TopologyByExample.Forcing.PartitionForcing.Different.Avoid
import all TopologyByExample.Forcing.BoundedQSet.Separate
import all TopologyByExample.Forcing.PartitionForcing.Different.Avoid

/-!
# Tasks in iterations with other iterands

Consider a countable support iteration of length `ω₂` with small conditions. The bookkeeping
function gives a set for each stage. The empty set and the sets with the element `{∅}` are reserved
for other iterands. At all other stages the iteration uses the forcing for the task described by the
given set. We show that
point-countable families of closed sets omit points in the last model and, if new functions are
dominated by functions of the ground model, that there is an uncountable `Q`-set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing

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

/-- A small set of the last model has a small name consisting of pairs. -/
private theorem exists_taskName
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {X Z : ZFSet.{u}}
    (hZ : Z ∈ M.carrier) (hZs : Z ⊆ PartitionForcing.Small M.carrier)
    (hZ1 : HasInjectionIn M.carrier Z (aleph1In M.carrier))
    (hX : X ∈ (M.extend _ hG).carrier) :
    ∃ E ∈ PartitionForcing.Small M.carrier, (∅ ∉ E ∧ {∅} ∉ E) ∧
      ∃ α ∈ aleph2In M.carrier, ∀ β ∈ aleph2In M.carrier, α ⊆ β →
        ∀ z ∈ Z, z ∈ X ↔ ∃ p ∈ upTo (S := S) β G, ZFSet.pair p z ∈ E := by
  obtain ⟨E, hE, α, hα, h⟩ := Different.exists_smallName_of_small hcc hPs hG hZ hZs hZ1 hX
  have hEM := trans small_mem hE
  have h0 := empty_mem M.carrier
  have h0' : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem h0
  have hs {p z : ZFSet.{u}} : ({p} : ZFSet.{u}) ∈ ZFSet.pair p z := ZFSet.mem_pair.mpr (.inl rfl)
  refine ⟨ZFSet.sep (fun x ↦ x ≠ ∅ ∧ x ≠ {∅}) E, subset_mem_heredCardLtIn_of_mem aleph2In_mem
    isCardinalIn_aleph2In (sep_mem_of_definable (by zfdef) hEM) hE ZFSet.sep_subset,
    ⟨fun h ↦ (ZFSet.mem_sep.mp h).2.1 rfl, fun h ↦ (ZFSet.mem_sep.mp h).2.2 rfl⟩, α, hα,
    fun β hβ hαβ z hz ↦ (h β hβ hαβ z hz).trans (exists_congr fun p ↦ and_congr_right fun _ ↦
      ⟨fun hp ↦ ZFSet.mem_sep.mpr ⟨hp, fun he ↦ ?_, fun he ↦ ?_⟩, fun hp ↦
        (ZFSet.mem_sep.mp hp).1⟩)⟩
  · exact ZFSet.notMem_empty _ (he ▸ hs (p := p) (z := z))
  · have h₁ := ZFSet.mem_singleton.mp (he ▸ hs (p := p) (z := z))
    exact ZFSet.notMem_empty _ (h₁ ▸ ZFSet.mem_singleton.mpr rfl)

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
  obtain ⟨β, hβ, hδβ, hbβ⟩ := hbs E hE δ hδ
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
  have hev := (hst β hβ E hbβ hEe hE1 K hK).trans (mixPoset_thin (hen.symm ▸ hE0))
  revert hH
  rw [hev]
  intro hH hsubW
  rw [h1N] at hc' hT'
  obtain ⟨y, hy, hyp, hyn⟩ := exists_new_point (M.extend P hK) _ _ hc' hT' hH
  refine ⟨y, hsubW hy, hyp, fun i hi hr ↦ ?_⟩
  have hi' : i ∈ aleph1In M.carrier := h1W ▸ hi
  exact hyn i hi' fun t ht hty ↦ (hR' i (h1N.symm ▸ hi') t ht).mpr (hr t ht hty)

/-- If the bookkeeping takes all small values arbitrarily late and new functions are dominated by
old ones, then all sets of indices can be separated in the last model. -/
theorem separates_of_codes (hD : Setting M.carrier D.B D.A D.e ∅)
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
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {Y : ZFSet.{u}}
    (hY : Y ∈ (M.extend _ hG).carrier) :
    ∃ P ∈ (M.extend _ hG).carrier, Separates (aleph1In M.carrier) D.A Y P := by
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
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs _ hEs α hα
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
  have hev := (hst β hβ _ hbβ (ZFSet.mem_insert ∅ E)
    (fun h ↦ (ZFSet.mem_insert_iff.mp h).elim tag_ne_empty hE1) K hK).trans
    (mixPoset_code (hen.symm ▸ ZFSet.mem_insert ∅ E))
  have hSN : ∀ Z ∈ N, Setting N D.B D.A D.e Z := fun Z hZ ↦ ⟨hMN D.memB, hMN D.memA, hMN D.meme, hZ,
    hD.code, h1N.symm ▸ hD.tower.extend_of_dominated (hdom β _ K hK)⟩
  revert hH
  rw [hev]
  intro hH hsubW
  obtain ⟨P', hP', hs⟩ := (hSN _ (target_mem (hMN h1) (hen.symm ▸ hMN (trans small_mem hEs))
    (genericSet_mem_genericExtension _ hK.toIsFilter))).exists_separates (M.extend P hK) h1N.symm hH
  exact ⟨P', hsubW hP', fun i hi ↦ (hs i hi).mono fun k hk hkA ↦ (hk hkA).trans (ht hi)⟩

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
    ExistsQSetIn (M.extend _ hG).carrier := by
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  have C : Setting (M.extend _ hG).carrier D.B D.A D.e ∅ := ⟨hsub D.memB, hsub D.memA, hsub D.meme,
    empty_mem _, hD.code, h1.symm ▸ hD.tower.extend_of_dominated (hdom _ _ G hG)⟩
  refine C.existsQSetIn fun Z hZ _ ↦ ?_
  rw [h1]
  exact separates_of_codes D hb hD hdom hprop hcc hPs hst hbf hbs hG hZ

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
