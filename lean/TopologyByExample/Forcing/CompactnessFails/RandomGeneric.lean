/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Random
public import TopologyByExample.Forcing.RandomExtension.PartitionGeneric
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomSouslin.Compare
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.RandomExtension.PartitionGeneric

/-!
# Random filters over submodels

Let `V ⊆ K` be transitive models. The conditions for adding `κ` random reals in `V` are conditions
in `K`, and a dense set of `V` covers almost everything. So the part in `V` of a generic filter over
`K` is generic over `V`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel MeasureTheory RandomPartition

variable {V K : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel K] {κ : ZFSet.{u}}
  (hκ : κ ∈ V) (hκ' : κ ∈ K) (hω : ZFSet.omega.{u} ⊆ κ)

/-- The conditions of the smaller model are conditions in the larger one. -/
theorem randomPoset_mem_of_subset (hVK : V ⊆ K) {p : ZFSet.{u}}
    (hp : p ∈ (randomPoset V κ hκ hω).P) : p ∈ (randomPoset K κ hκ' hω).P := by
  obtain ⟨e, T, rfl⟩ := exists_eq_cond hκ hω hp
  obtain ⟨he, h1, h2, hT, h3⟩ := (cond_iff hκ hω).mp hp
  exact (cond_iff hκ' hω).mpr ⟨hVK he, h1, h2, hVK hT, h3⟩

/-- The order of the conditions does not depend on the model. -/
theorem randomPoset_le_iff_of_subset (hVK : V ⊆ K) {p q : ZFSet.{u}}
    (hp : p ∈ (randomPoset V κ hκ hω).P) (hq : q ∈ (randomPoset V κ hκ hω).P) :
    (randomPoset V κ hκ hω).Le p q ↔ (randomPoset K κ hκ' hω).Le p q := by
  have hp' := randomPoset_mem_of_subset hκ hκ' hω hVK hp
  have hq' := randomPoset_mem_of_subset hκ hκ' hω hVK hq
  obtain ⟨e, T, rfl⟩ := exists_eq_cond hκ hω hp
  obtain ⟨d, S, rfl⟩ := exists_eq_cond hκ hω hq
  rw [randomPoset_le_iff hκ hω, randomPoset_le_iff hκ' hω]
  exact ⟨fun h ↦ ⟨hp', hq', h.2.2⟩, fun h ↦ ⟨hp, hq, h.2.2⟩⟩

private theorem randomSet_pos {p : ZFSet.{u}} (hp : p ∈ (randomPoset V κ hκ hω).P) :
    0 < coinMeasure.real (randomSet p) := (randomMeasureRep hκ hω).pos p hp

private theorem compat_of_subset {p q : ZFSet.{u}}
    (hp : p ∈ (randomPoset V κ hκ hω).P) (hq : q ∈ (randomPoset V κ hκ hω).P)
    (h : (randomPoset K κ hκ' hω).Compat p q) : (randomPoset V κ hκ hω).Compat p q := by
  obtain ⟨r, hr, hrp, hrq⟩ := h
  obtain ⟨s, h1, h2, -⟩ := randomSet_inter hκ hω hp hq ((randomSet_pos hκ' hω hr).trans_le
    (measureReal_mono (Set.subset_inter (randomSet_mono hκ' hω hrp) (randomSet_mono hκ' hω hrq))
      (measure_ne_top _ _)))
  exact ⟨s, h1.mem_left, h1, h2⟩

/-- **Random filters are random over submodels.** -/
theorem randomPoset_isGeneric_of_subset (hVK : V ⊆ K) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset K κ hκ' hω) G) :
    IsGeneric (randomPoset V κ hκ hω) {p | p ∈ G ∧ p ∈ (randomPoset V κ hκ hω).P} := by
  classical
  have hle {p q : ZFSet.{u}} (hp : p ∈ (randomPoset V κ hκ hω).P)
      (hq : q ∈ (randomPoset V κ hκ hω).P) :=
    randomPoset_le_iff_of_subset hκ hκ' hω hVK hp hq
  have hsub {p : ZFSet.{u}} (hp : p ∈ (randomPoset V κ hκ hω).P) :=
    randomPoset_mem_of_subset hκ hκ' hω hVK hp
  have hmeets : ∀ D ∈ V, (randomPoset V κ hκ hω).IsDense D →
      ∃ p ∈ {p | p ∈ G ∧ p ∈ (randomPoset V κ hκ hω).P}, p ∈ D := by
    intro D hD hDd
    have hD' : D ∩ (randomPoset V κ hκ hω).P ∈ V := inter_mem hD (randomPoset V κ hκ hω).P_mem
    obtain ⟨A, hA, hAD, hmax⟩ := exists_max_antichain_in_subset (randomPoset V κ hκ hω) hD'
      fun x hx ↦ (ZFSet.mem_inter.mp hx).2
    obtain ⟨hAV, hAa⟩ := (mem_antichainsIn _).mp hA
    have hAP {a : ZFSet.{u}} (ha : a ∈ A) := (ZFSet.mem_inter.mp (hAD ha)).2
    have hmax' : ∀ p ∈ (randomPoset V κ hκ hω).P, ∃ a ∈ A,
        (randomPoset V κ hκ hω).Compat p a := by
      intro p hp
      obtain ⟨d, hd, hdp⟩ := hDd p hp
      obtain ⟨a, ha, r, hr, hrd, hra⟩ := hmax d (ZFSet.mem_inter.mpr ⟨hd, hdp.mem_left⟩)
      exact ⟨a, ha, r, hr, hrd.trans hdp, hra⟩
    have hE : ZFSet.sep (fun q ↦ ∃ a ∈ A, ZFSet.pair q a ∈ (randomPoset K κ hκ' hω).le)
        (randomPoset K κ hκ' hω).P ∈ K := by
      have h1 := hVK hAV
      have h2 := (randomPoset K κ hκ' hω).le_mem
      exact sep_mem_of_definable (by zfdef) (randomPoset K κ hκ' hω).P_mem
    obtain ⟨q, hq, hqE⟩ := hG.meets_dense _ hE fun q hq ↦ by
      obtain ⟨Q, hQA, hQ⟩ := randomSet_exhaust hκ hω hAV hAa hmax' (randomSet_pos hκ' hω hq)
      obtain ⟨a, ha, hpos⟩ : ∃ a ∈ Q, 0 < coinMeasure.real (randomSet q ∩ randomSet a) := by
        by_contra! hno
        refine absurd hQ (not_lt.mpr ?_)
        have hcov : randomSet q ⊆ (⋃ a ∈ Q, randomSet a)ᶜ ∪ ⋃ a ∈ Q, randomSet q ∩ randomSet a := by
          intro x hx
          by_cases h : x ∈ ⋃ a ∈ Q, randomSet a
          · obtain ⟨a, ha, hxa⟩ := Set.mem_iUnion₂.mp h
            exact .inr (Set.mem_iUnion₂.mpr ⟨a, ha, hx, hxa⟩)
          · exact .inl h
        have h0 : coinMeasure.real (⋃ a ∈ Q, randomSet q ∩ randomSet a) ≤ 0 :=
          (measureReal_biUnion_finset_le _ _).trans (Finset.sum_nonpos hno)
        have := (measureReal_mono (μ := coinMeasure) hcov (measure_ne_top _ _)).trans
          (measureReal_union_le _ _)
        linarith
      obtain ⟨r, hrq, hra, -⟩ := randomSet_inter hκ' hω hq (hsub (hAP (hQA a ha))) hpos
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrq.mem_left, a, hQA a ha, hra⟩, hrq⟩
    obtain ⟨-, a, ha, hqa⟩ := ZFSet.mem_sep.mp hqE
    exact ⟨a, ⟨hG.upward hq (hsub (hAP ha)) hqa, hAP ha⟩, (ZFSet.mem_inter.mp (hAD ha)).1⟩
  refine { subset := fun p hp ↦ hp.2, one_mem := ⟨hG.one_mem, ForcingPoset.one_mem_P _⟩,
           upward := ?_, directed := ?_, meets_dense := hmeets }
  · exact fun p q hp hq h ↦ ⟨hG.upward hp.1 (hsub hq) ((hle hp.2 hq).mp h), hq⟩
  · intro p q hp hq
    let P := randomPoset V κ hκ hω
    have hpV := TransitiveModel.trans P.P_mem hp.2
    have hqV := TransitiveModel.trans P.P_mem hq.2
    have h1 := P.le_mem
    have h2 := P.P_mem
    obtain ⟨r, hr, hrD⟩ := hmeets (ZFSet.sep (fun r ↦ (ZFSet.pair r p ∈ P.le ∧
        ZFSet.pair r q ∈ P.le) ∨ (¬ ∃ s ∈ P.P, ZFSet.pair s r ∈ P.le ∧ ZFSet.pair s p ∈ P.le) ∨
        ¬ ∃ s ∈ P.P, ZFSet.pair s r ∈ P.le ∧ ZFSet.pair s q ∈ P.le) P.P)
      (sep_mem_of_definable (by zfdef) h2) fun s hs ↦ by
        by_cases hsp : ∃ t ∈ P.P, ZFSet.pair t s ∈ P.le ∧ ZFSet.pair t p ∈ P.le
        · obtain ⟨t, ht, hts, htp⟩ := hsp
          by_cases htq : ∃ w ∈ P.P, ZFSet.pair w t ∈ P.le ∧ ZFSet.pair w q ∈ P.le
          · obtain ⟨w, hw, hwt, hwq⟩ := htq
            exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl ⟨P.le_trans hwt htp, hwq⟩⟩,
              P.le_trans hwt hts⟩
          · exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, .inr (.inr htq)⟩, hts⟩
        · exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inr (.inl hsp)⟩, P.le_refl s hs⟩
    obtain ⟨hrP, h | h | h⟩ := ZFSet.mem_sep.mp hrD
    · exact ⟨r, hr, h.1, h.2⟩
    · exact (h (compat_of_subset hκ hκ' hω hrP hp.2 (hG.toIsFilter.compat hr.1 hp.1))).elim
    · exact (h (compat_of_subset hκ hκ' hω hrP hq.2 (hG.toIsFilter.compat hr.1 hq.1))).elim

end TopologyByExample.Forcing.CompactnessFails
