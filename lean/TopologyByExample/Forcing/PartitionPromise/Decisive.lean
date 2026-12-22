/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Poset
public import TopologyByExample.Forcing.PartitionForcing.Poset
public import TopologyByExample.Forcing.ProperIteration.Pic
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.TreePoset.Iso

/-!
# Properness of the forcing with promises

The fusion theorem is applied to two pools. The conditions in a countable elementary submodel give
finite decisions. For an isomorphism `h` of countable elementary submodels, the conditions
`(T, F ∪ h(F))`, for `(T, F)` in the first submodel, give the isomorphism condition: the
isomorphism fixes the trees and moves only the families.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing PPointLimit ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {F T K K₁ K₂ N t θ h : ZFSet.{u}}

/-- Cones of conditions of a submodel are in it. -/
theorem cone_mem (hm : Model V θ N) (hr : ZFSet.pair T F ∈ N)
    (hc : ZFSet.pair T F ∈ (promisePoset V).P) (ht : t ∈ T) :
    ZFSet.pair (sacksSubtree T t) F ∈ N := by
  obtain ⟨hT, hF⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hr
  have h := (mem_iff.mp hc).2.1
  have htN : t ∈ N := elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hT
    (isCountableIn_of_subset h.1 (finSeqs_mem_of_mem omega_mem)
      h.subset_finSeqs isCountableIn_finSeqs_omega) ht
  exact elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
    (elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hT
      ((PureDelta0.subset 0 1).or (PureDelta0.subset 1 0)) [t]
      (by simpa using htN) fun _ _ ↦ Iff.rfl) hF

/-- The forcing with promises is finitely decisive. -/
theorem promisePoset_finitelyDecisive : FinitelyDecisive V (promisePoset V) := by
  intro θ N hm _ _ D hD hDN hdense p hpN hp
  have hNV := hm.elem.1
  have hP := (promisePoset V).P_mem
  let E := ZFSet.sep (fun r ↦ r ∈ (promisePoset V).P) N
  have hpool : Pool V E D := by
    refine ⟨sep_mem_of_definable (by zfdef) hNV, hD, fun r hr ↦ (ZFSet.mem_sep.mp hr).2,
      fun T F hr t ht ↦ ?_, fun n hn r hr ↦ ?_, fun n a h ↦ ZFSet.mem_sep.mpr (hDN n a h)⟩
    · obtain ⟨hrN, hr⟩ := ZFSet.mem_sep.mp hr
      exact ZFSet.mem_sep.mpr ⟨cone_mem hm hrN hr ht, (cone_le hr ht).mem_left⟩
    · obtain ⟨hrN, hr⟩ := ZFSet.mem_sep.mp hr
      exact hdense n hn r hrN hr
  obtain ⟨T, F, rfl⟩ := exists_pair hp
  exact exists_fusion hpool (ZFSet.mem_sep.mpr ⟨hpN, hp⟩)

/-- Trees are hereditarily countable. -/
theorem tree_hered (hT : IsSacksTree V T) : T ∈ heredCardLtIn V (aleph1In V) :=
  subset_mem_heredCardLtIn_of_mem aleph1In_mem isCardinalIn_aleph1In hT.1
    (finSeqs_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
      (omega_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In))
    hT.subset_finSeqs

/-- `c` is the condition `(T, F ∪ h(F))`, where `r = (T, F)`. -/
private def Lift (V : Set ZFSet.{u}) [TransitiveModel V] (h r c : ZFSet.{u}) : Prop :=
  ∃ T ∈ nodeSets V, ∃ F ∈ families V, ∃ F' ∈ families V, r = ZFSet.pair T F ∧
    ZFSet.pair F F' ∈ h ∧ c = ZFSet.pair T (F ∪ F')

private theorem definable_lift (hh : h ∈ V) : Definable2 V (Lift V h) := by
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have h : Definable2 V fun r c ↦ ∃ T ∈ nodeSets V, ∃ F ∈ families V, ∃ F' ∈ families V,
      r = ZFSet.pair T F ∧ ZFSet.pair F F' ∈ h ∧
        ∃ G ∈ families V, c = ZFSet.pair T G ∧ ∀ a ∈ nodeSets V, a ∈ G ↔ a ∈ F ∨ a ∈ F' := by
    zfdef
  refine h.of_iff fun ρ _ ↦ ?_
  unfold Lift
  refine exists_congr fun T ↦ and_congr_right fun _ ↦ exists_congr fun F ↦ and_congr_right
    fun hF ↦ exists_congr fun F' ↦ and_congr_right fun hF' ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ ⟨fun ⟨G, hG, he, h⟩ ↦ ?_, fun h ↦ ⟨F ∪ F', ?_, h, fun a _ ↦
        ZFSet.mem_union⟩⟩
  · rw [he]
    congr 1
    refine ZFSet.ext fun a ↦ ⟨fun ha ↦ ZFSet.mem_union.mpr
      ((h a ((mem_families.mp hG).2 ha)).mp ha), fun ha ↦ (h a ?_).mpr (ZFSet.mem_union.mp ha)⟩
    exact (ZFSet.mem_union.mp ha).elim (fun h ↦ (mem_families.mp hF).2 h)
      fun h ↦ (mem_families.mp hF').2 h
  · obtain ⟨h₃, h₄⟩ := mem_families.mp hF
    obtain ⟨h₅, h₆⟩ := mem_families.mp hF'
    exact mem_families.mpr ⟨union_mem h₃ h₅, fun a ha ↦ (ZFSet.mem_union.mp ha).elim
      (fun h ↦ h₄ h) fun h ↦ h₆ h⟩

/-- **The isomorphism condition** for the forcing with promises. -/
theorem promisePoset_isPicIn : IsPicIn V (promisePoset V) := by
  intro θ K₁ K₂ h H _ hP₁ hL₁ hhP hhL p hp hpK
  let Q := promisePoset V
  have hm := H.model₁
  have hKV := H.left.1
  have hhV := H.map_mem
  have hPV := Q.P_mem
  have hproj {T F} (h : ZFSet.pair T F ∈ K₁) :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  -- The image of a condition of the first submodel.
  have himg {T F} (hK : ZFSet.pair T F ∈ K₁) (hc : ZFSet.pair T F ∈ Q.P) :
      apply h (ZFSet.pair T F) = ZFSet.pair T (apply h F) ∧
        ZFSet.pair T (apply h F) ∈ Q.P := by
    obtain ⟨hT, hF⟩ := hproj hK
    have he := H.map_pair hT hF
    rw [H.fix hT (tree_hered (mem_iff.mp hc).2.1)] at he
    exact ⟨he, he ▸ hhP ▸ (H.mem_iff hK hP₁).mp hc⟩
  have hle {a b} (ha : a ∈ K₁) (hb : b ∈ K₁) (hl : Q.Le a b) : Q.Le (apply h a) (apply h b) := by
    have hab := elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 ha hb
    have := (H.mem_iff hab hL₁).mp hl
    rwa [H.map_pair ha hb, hhL] at this
  have hboth {T F} (hK : ZFSet.pair T F ∈ K₁) (hc : ZFSet.pair T F ∈ Q.P) :
      ZFSet.pair T (F ∪ apply h F) ∈ Q.P := by
    have h₁ := mem_iff.mp hc
    have h₂ := mem_iff.mp (himg hK hc).2
    exact mem_iff.mpr ⟨h₁.1.union h₂.1, h₁.2.union h₂.2⟩
  have hbelow {T F} (hK : ZFSet.pair T F ∈ K₁) (hc : ZFSet.pair T F ∈ Q.P) :
      Q.Le (ZFSet.pair T (F ∪ apply h F)) (ZFSet.pair T F) ∧
        Q.Le (ZFSet.pair T (F ∪ apply h F)) (apply h (ZFSet.pair T F)) := by
    have h₁ := mem_iff.mp (hboth hK hc)
    rw [(himg hK hc).1]
    exact ⟨le_of_subset hc h₁.1 h₁.2 (fun _ h ↦ h) fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      le_of_subset (himg hK hc).2 h₁.1 h₁.2 (fun _ h ↦ h) fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
  have hlift {T F} (hK : ZFSet.pair T F ∈ K₁) (hc : ZFSet.pair T F ∈ Q.P) :
      Lift V h (ZFSet.pair T F) (ZFSet.pair T (F ∪ apply h F)) :=
    ⟨T, (parts_mem hc).1, F, (parts_mem hc).2, _, (parts_mem (himg hK hc).2).2, rfl,
      H.pair_mem (hproj hK).2, rfl⟩
  have hlift' {r c} (hl : Lift V h r c) : ∃ T F, r = ZFSet.pair T F ∧
      c = ZFSet.pair T (F ∪ apply h F) := by
    obtain ⟨T, -, F, -, F', -, rfl, hF, rfl⟩ := hl
    exact ⟨T, F, rfl, by rw [(H.pair_mem_iff.mp hF).2]⟩
  have hL := definable_lift hhV
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hKV omega_mem hpK H.left.2.1
  let E := ZFSet.sep (fun c ↦ ∃ r ∈ K₁, r ∈ Q.P ∧ Lift V h r c) Q.P
  have hE : E ∈ V := sep_mem_of_definable (by zfdef [hL]) hPV
  have hEi {c} : c ∈ E ↔ ∃ T F, ZFSet.pair T F ∈ K₁ ∧ ZFSet.pair T F ∈ Q.P ∧
      c = ZFSet.pair T (F ∪ apply h F) := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, r, hr, hrP, hl⟩ ↦ ?_, ?_⟩
    · obtain ⟨T, F, rfl, rfl⟩ := hlift' hl
      exact ⟨T, F, hr, hrP, rfl⟩
    · rintro ⟨T, F, hK, hc, rfl⟩
      exact ⟨hboth hK hc, _, hK, hc, hlift hK hc⟩
  let D := ZFSet.pairSep (fun n c ↦ ∀ d ∈ K₁, ZFSet.pair n d ∈ e →
    (∀ x ∈ Q.P, ∃ y ∈ d, Q.Le y x) → ∃ r ∈ K₁, r ∈ Q.P ∧ r ∈ d ∧ Lift V h r c) ZFSet.omega E
  have hD : D ∈ V := pairSep_mem (by zfdef [definable_le Q, hL]) omega_mem hE
  have hDi {n c} : ZFSet.pair n c ∈ D ↔ n ∈ ZFSet.omega ∧ c ∈ E ∧ ∀ d ∈ K₁, ZFSet.pair n d ∈ e →
      (∀ x ∈ Q.P, ∃ y ∈ d, Q.Le y x) → ∃ r ∈ K₁, r ∈ Q.P ∧ r ∈ d ∧ Lift V h r c := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have hpool : Pool V E D := by
    refine ⟨hE, hD, fun r hr ↦ (ZFSet.mem_sep.mp hr).1, fun T G hr t ht ↦ ?_, fun n hn r hr ↦ ?_,
      fun n a h ↦ (hDi.mp h).2.1⟩
    · obtain ⟨T', F, hK, hc, he⟩ := hEi.mp hr
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hEi.mpr ⟨_, F, cone_mem hm hK hc ht, (cone_le hc ht).mem_left, rfl⟩
    · obtain ⟨T, F, hK, hc, rfl⟩ := hEi.mp hr
      obtain ⟨d, hd⟩ := mem_dom.mp ((dom_eq_of_isFunc hen.1).symm ▸ hn)
      have hdN := (ZFSet.pair_mem_prod.mp (hen.1.1 hd)).2
      have huniq {d'} (h : ZFSet.pair n d' ∈ e) : d' = d :=
        (isFunction_of_isFunc hen.1).2 _ _ _ h hd
      by_cases hden : ∀ x ∈ Q.P, ∃ y ∈ d, Q.Le y x
      · obtain ⟨a, had, haN, har⟩ := elemSubmodel_dense_witness hm.mem hm.regular hm.elem.2.2 Q
          hP₁ hL₁ hdN hden hc hK
        obtain ⟨T', F', rfl⟩ := exists_pair har.mem_left
        have hl := hle haN hK har
        rw [(himg haN har.mem_left).1, (himg hK hc).1] at hl
        obtain ⟨-, -, hs, hb⟩ := le_iff.mp har
        obtain ⟨-, -, -, hb'⟩ := le_iff.mp hl
        have hu {F G S : ZFSet.{u}} (h : Thin V (F ∪ G) S) : Thin V F S ∧ Thin V G S :=
          ⟨⟨h.1, fun a ha ↦ h.2 a (ZFSet.mem_union.mpr (.inl ha))⟩,
            ⟨h.1, fun a ha ↦ h.2 a (ZFSet.mem_union.mpr (.inr ha))⟩⟩
        exact ⟨_, hDi.mpr ⟨hn, hEi.mpr ⟨_, _, haN, har.mem_left, rfl⟩, fun d' _ h _ ↦
          ⟨_, haN, har.mem_left, huniq h ▸ had, hlift haN har.mem_left⟩⟩, le_iff.mpr
            ⟨mem_iff.mp (hboth haN har.mem_left), mem_iff.mp (hboth hK hc), hs, fun S hS h ↦
              (hb S hS (hu h).1).union (hb' S hS (hu h).2)⟩⟩
      · exact ⟨_, hDi.mpr ⟨hn, hr, fun d' _ h h' ↦ (hden (huniq h ▸ h')).elim⟩,
          .refl (hboth hK hc)⟩
  obtain ⟨T, F, rfl⟩ := exists_pair hp
  obtain ⟨q, hqp, A, -, hAD, hA⟩ := exists_fusion hpool (hEi.mpr ⟨T, F, hpK, hp, rfl⟩)
  -- Dense sets of the first submodel are met below `q` by lifted conditions.
  have key (d) (hd : d ∈ K₁) (hdd : ∀ x ∈ Q.P, ∃ y ∈ d, Q.Le y x) (v) (hv : Q.Le v q) :
      ∃ r ∈ K₁, r ∈ Q.P ∧ r ∈ d ∧ ∃ s, Q.Le s v ∧ Q.Le s r ∧ Q.Le s (apply h r) := by
    obtain ⟨n, hn, hnd⟩ := hen.2 d hd
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨c, hc, s, -, hsv, hsc⟩ := (hA n).2 v hv
    obtain ⟨r, hr, hrP, hrd, hl⟩ := (hDi.mp (hAD hc)).2.2 d hd hnd hdd
    obtain ⟨T', F', rfl, rfl⟩ := hlift' hl
    exact ⟨_, hr, hrP, hrd, s, hsv, hsc.trans (hbelow hr hrP).1, hsc.trans (hbelow hr hrP).2⟩
  refine ⟨q, hqp.trans (hbelow hpK hp).1, ⟨hqp.mem_left, fun d hd _ hdd v hv ↦ ?_⟩,
    fun a ha haP v hvq hva ↦ ?_⟩
  · obtain ⟨r, hr, -, hrd, s, hsv, hsr, -⟩ := key d hd hdd v hv
    exact ⟨r, ZFSet.mem_inter.mpr ⟨hrd, hr⟩, s, hsv.mem_left, hsv, hsr⟩
  · have hhP' : apply h a ∈ Q.P := hhP ▸ (H.mem_iff ha hP₁).mp haP
    refine le_of_dense hvq.mem_left hhP' fun r hr ↦ ?_
    let D' := ZFSet.sep (fun b ↦ ZFSet.pair b a ∈ Q.le ∨
      ∀ c ∈ Q.P, ZFSet.pair c b ∈ Q.le → ZFSet.pair c a ∉ Q.le) Q.P
    have hD' : D' ∈ K₁ := by
      refine elemSubmodel_sep_mem_of_pureDelta0 H.mem H.regular H.omega H.left hP₁
        ((PureDelta0.pair_mem 0 1 2).or (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 3).imp
          (PureDelta0.pair_mem 0 2 3).not))) [a, Q.le, Q.P] ?_ fun _ _ ↦ Iff.rfl
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl) <;> assumption
    obtain ⟨b, hb, hbP, hbD, s, hsr, hsb, hsb'⟩ := key D' hD' (fun b hb ↦ by
      by_cases he : ∃ c ∈ Q.P, Q.Le c b ∧ Q.Le c a
      · obtain ⟨c, hc, hcb, hca⟩ := he
        exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, .inl hca⟩, hcb⟩
      · exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, .inr fun c hc h₁ h₂ ↦ he ⟨c, hc, h₁, h₂⟩⟩, .refl hb⟩)
      r (hr.trans hvq)
    refine ⟨s, hsr, ?_⟩
    rcases (ZFSet.mem_sep.mp hbD).2 with hba | hba
    · exact hsb'.trans (hle hb ha hba)
    · exact (hba s hsr.mem_left hsb (hsr.trans (hr.trans hva))).elim

end TopologyByExample.Forcing.PartitionPromise
