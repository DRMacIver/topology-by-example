/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
public import TopologyByExample.Forcing.SouslinExtension.Basic
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.Forcing.SequentialModels.Transport
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.CountablyClosedForcing
import TopologyByExample.Forcing.Examples.PFAImpliesOCA
import TopologyByExample.Forcing.TreePoset.Iso

/-!
# Countably closed posets, Souslin trees and copies of countable posets

* Countably closed posets are totally proper.
* A Souslin tree, as a poset, is totally proper and satisfies the isomorphism condition, and its
  conditions are hereditarily countable.
* A copy of a countable poset has reductions to countable elementary submodels, so it is row
  preserving.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration NamedOrder RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-! ### Countably closed posets -/

/-- **Countably closed posets are totally proper.** -/
theorem totallyProper_of_isCountablyClosedIn (hQ : IsCountablyClosedIn V Q) :
    TotallyProper V Q := by
  intro θ hθ hr hl hs K hK hP hle p hp hpK
  obtain ⟨p₀, hp₀, hpp, -, hgen⟩ :=
    isProperIn_of_isCountablyClosed Q hQ θ hθ hr hl hs K hK hP hle p hp hpK
  have hKV := hK.1
  have hPV := Q.P_mem
  have hLV := Q.le_mem
  let 𝒟 := ZFSet.sep (fun D ↦ D ⊆ Q.P ∧ ∀ r ∈ Q.P, ∃ d ∈ D, ZFSet.pair d r ∈ Q.le) K
  have h𝒟 : 𝒟 ∈ V := sep_mem_of_definable (by zfdef) hKV
  have hQ𝒟 : Q.P ∈ 𝒟 := ZFSet.mem_sep.mpr ⟨hP, fun _ h ↦ h, fun r hr ↦ ⟨r, hr, Q.le_refl r hr⟩⟩
  obtain ⟨E, hE, hEf, hEs⟩ := hasSurjectionIn_of_hasInjectionIn h𝒟 omega_mem hQ𝒟
    (isCountableIn_of_subset h𝒟 hKV ZFSet.sep_subset hK.2.1)
  let Step (n r y : ZFSet.{u}) : Prop := ZFSet.pair y p₀ ∈ Q.le ∧ ∀ k ∈ n, n = insert k k →
    ∀ x ∈ Q.P, ZFSet.pair k x ∈ r → ZFSet.pair y x ∈ Q.le ∧
      ∃ D ∈ 𝒟, ZFSet.pair k D ∈ E ∧ ∃ d ∈ D, d ∈ K ∧ ZFSet.pair y d ∈ Q.le
  have hp₀V := trans hPV hp₀
  have hStep : Definable3 V Step := by
    have h : DefinablePred V fun ρ : ℕ → ZFSet.{u} ↦ Step (ρ 0) (ρ 1) (ρ 2) := by
      unfold Step
      zfdef
    exact h
  obtain ⟨f, hf, hst⟩ := exists_ord_seq_of_step omega_mem isOrdinal_omega hPV hp₀ hStep
    fun n hn r _ hrf hrs ↦ by
      by_cases hk : ∃ k ∈ n, n = insert k k
      swap
      · exact ⟨p₀, hp₀, Q.le_refl _ hp₀, fun k hkn he ↦ (hk ⟨k, hkn, he⟩).elim⟩
      obtain ⟨k, hkn, rfl⟩ := hk
      have hkω := isOrdinal_omega.isTransitive.mem_trans hkn hn
      have hx := (hrs k hkn).1
      have hD := apply_mem_codomain hEf hkω
      obtain ⟨hDK, hDs, hDd⟩ := ZFSet.mem_sep.mp hD
      obtain ⟨d, hd, y, hy, hyx, hyd⟩ := hgen _ hDK hDs hDd _ hx
      obtain ⟨hd, hdK⟩ := ZFSet.mem_inter.mp hd
      refine ⟨y, hy, hyx.trans hx, fun k' hk' he x hx' hkx ↦ ?_⟩
      obtain rfl : k = k' := by
        rcases ZFSet.mem_insert_iff.mp hk' with h | h
        · exact h.symm
        · rcases ZFSet.mem_insert_iff.mp (he ▸ ZFSet.mem_insert k k) with h' | h'
          exacts [h', (ZFSet.mem_asymm h h').elim]
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hrf) hkx
      exact ⟨hyx, _, hD, pair_apply_mem (isFunction_of_isFunc hEf)
        ((dom_eq_of_isFunc hEf).symm ▸ hkω), d, hd, hdK, hyd⟩
  have hff := (mem_funsIn omega_mem hPV).mp hf |>.2
  have hsucc {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) := (hst _ (ZFSet.omega_succ hk)).2 k
    (ZFSet.mem_insert _ _) rfl _ (apply_mem_codomain hff hk) (mem_restrict.mpr
      ⟨pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hk), k,
        ZFSet.mem_insert _ _, _, rfl⟩)
  obtain ⟨q, hq, hqf⟩ := hQ f hf fun n hn ↦ (hsucc hn).1
  refine ⟨q, (hqf _ ZFSet.omega_zero).trans (ForcingPoset.Le.trans (hst _ ZFSet.omega_zero).1 hpp),
    fun D hD hDs hDd ↦ ?_⟩
  obtain ⟨k, hk, hkD⟩ := hEs D (ZFSet.mem_sep.mpr ⟨hD, hDs, hDd⟩)
  obtain ⟨-, D', -, hD', d, hd, hdK, hle'⟩ := hsucc hk
  obtain rfl := (isFunction_of_isFunc hEf).2 _ _ _ hkD hD'
  exact ⟨d, hd, hdK, (hqf _ (ZFSet.omega_succ hk)).trans hle'⟩

/-! ### Souslin trees -/

section Tree

variable {T : ZFSet.{u}} (hT : T ∈ V) (hS : IsBinarySouslinTreeIn V T)

/-- The nodes of a Souslin tree are hereditarily countable. -/
theorem souslinTree_hered : (b3SouslinTreePoset T hT hS).P ⊆ heredCardLtIn V (aleph1In V) := by
  intro x hx
  change x ∈ T at hx
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hc : IsCardinalIn V (aleph1In V) := isCardinalIn_aleph1In
  obtain ⟨α, hα, hf⟩ := hS.1 x hx
  have h2 : zfNat.{u} 2 ∈ aleph1In V := omega_subset_aleph1In (zfNat_mem_omega 2)
  exact subset_mem_heredCardLtIn_of_mem h1 hc (trans hT hx)
    (prod_mem_heredCardLtIn h1 isRegularCardinalIn_aleph1In omega_mem_aleph1In
      (ordinal_mem_heredCardLtIn h1 hc hα) (ordinal_mem_heredCardLtIn h1 hc h2)) hf.1

/-- The nodes of a Souslin tree are small. -/
theorem souslinTree_small :
    (b3SouslinTreePoset T hT hS).P ⊆ PartitionForcing.Small V := fun x hx ↦ by
  have h2 : aleph2In V ∈ V := aleph2In_mem
  have hc : IsCardinalIn V (aleph2In V) := isCardinalIn_aleph2In
  obtain ⟨hxV, κ, hκ, hi⟩ := (mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In).mp
    (souslinTree_hered hT hS hx)
  exact (mem_heredCardLtIn h2 hc).mpr ⟨hxV, κ,
    hc.1.isTransitive.mem_trans hκ aleph1In_mem_aleph2In, hi⟩

/-- **A Souslin tree is totally proper.** -/
theorem totallyProper_souslinTree : TotallyProper V (b3SouslinTreePoset T hT hS) := by
  intro θ hθ hr hl hs K hK hP hle p hp hpK
  have le {s t : ZFSet.{u}} : (b3SouslinTreePoset T hT hS).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s :=
    b3SouslinTreePoset_le_iff hT hS
  obtain ⟨q, hq, hqp, -, hgen⟩ := isProperIn_of_hasCCC _ (b3SouslinTreePoset_hasCCC T hT hS)
    θ hθ hr hl hs K hK hP hle p hp hpK
  have hKV := hK.1
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have ho : ZFSet.IsOrdinal (aleph1In V) := isOrdinal_aleph1In
  obtain ⟨β, hβ, hb⟩ := exists_mem_aleph1In_forall_mem_of_isCountableIn
    (S := K ∩ aleph1In V) (inter_mem hKV h1) (fun x hx ↦ (ZFSet.mem_inter.mp hx).2)
    (isCountableIn_of_subset (inter_mem hKV h1) hKV (fun x hx ↦ (ZFSet.mem_inter.mp hx).1) hK.2.1)
  obtain ⟨α, hα, hqf⟩ := hS.1 q hq
  have hqα := dom_eq_of_isFunc hqf
  obtain ⟨γ, hγ, hαγ, hβγ⟩ : ∃ γ ∈ aleph1In V, α ⊆ γ ∧ β ⊆ γ := by
    rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h | h | h
    · exact ⟨β, hβ, (ho.mem hβ).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨β, hβ, h ▸ fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, (ho.mem hα).isTransitive _ h⟩
  obtain ⟨s, hs, hsγ, hqs⟩ := hS.2.2.2.2.1 q hq γ hγ (hqα ▸ hαγ)
  have hsq := le.mpr ⟨hs, hq, hqs⟩
  refine ⟨s, hsq.trans hqp, fun D hD hDs hDd ↦ ?_⟩
  obtain ⟨a, ha, hc⟩ := hgen D hD hDs hDd s hsq
  obtain ⟨haD, haK⟩ := ZFSet.mem_inter.mp ha
  have haT : a ∈ T := hDs haD
  refine ⟨a, haD, haK, le.mpr ⟨hs, haT, ?_⟩⟩
  obtain ⟨δ, hδ, haf⟩ := hS.1 a haT
  have hδa := dom_eq_of_isFunc haf
  have hδK : δ ∈ K := hδa ▸ TreePoset.model_dom_mem ⟨hθ, hr, hl, hK⟩ haK
  have hδγ : δ ∈ γ := hβγ (hb δ (ZFSet.mem_inter.mpr ⟨hδK, hδ⟩))
  rcases b3_souslin_compat_comparable hT hS hc with h | h
  · obtain ⟨y, hy⟩ := mem_dom.mp (hsγ.symm ▸ hδγ)
    exact (ZFSet.mem_irrefl _ (hδa ▸ mem_dom.mpr ⟨y, h hy⟩)).elim
  · exact h

/-- A Souslin tree satisfies the isomorphism condition. -/
theorem isPicIn_souslinTree : IsPicIn V (b3SouslinTreePoset T hT hS) :=
  isPicIn_of_countable (totallyProper_souslinTree hT hS).isProperIn (souslinTree_hered hT hS)

end Tree

/-! ### Copies of countable posets -/

/-- **A copy of a countable poset has reductions.** -/
theorem IsCopy.hasReductions_of_countable {R : ForcingPoset V} {π : ZFSet.{u}} (C : IsCopy R Q π)
    (hc : IsCountableIn V Q.P) : HasReductions V R := by
  have hπ := C.mem
  have hQV := Q.P_mem
  have hRV := R.P_mem
  have hLV := R.le_mem
  obtain ⟨e, he, hei⟩ := hc
  -- A sequence which meets all classes of equivalent conditions.
  let Step (n _r y : ZFSet.{u}) : Prop := ∀ q ∈ Q.P, ZFSet.pair q n ∈ e → ZFSet.pair y q ∈ π
  have hStep : Definable3 V Step := by
    have h : DefinablePred V fun ρ : ℕ → ZFSet.{u} ↦ Step (ρ 0) (ρ 1) (ρ 2) := by
      unfold Step
      zfdef
    exact h
  obtain ⟨f, hf, hst⟩ := exists_ord_seq_of_step omega_mem isOrdinal_omega hRV R.one_mem_P hStep
    fun n _ r _ _ _ ↦ by
      by_cases h : ∃ q ∈ Q.P, ZFSet.pair q n ∈ e
      · obtain ⟨q, hq, hqn⟩ := h
        obtain ⟨a, ha, rfl⟩ := C.onto q hq
        refine ⟨a, ha, fun q' hq' hqn' ↦ (C.pair_iff ha).mpr ?_⟩
        exact hei.2 _ hq _ hq' n (ZFSet.pair_mem_prod.mp (hei.1.1 hqn)).2 hqn hqn'
      · exact ⟨_, R.one_mem_P, fun q hq hqn ↦ (h ⟨q, hq, hqn⟩).elim⟩
  obtain ⟨hfV, hff⟩ := (mem_funsIn omega_mem hRV).mp hf
  have hall : ∀ r ∈ R.P, ∃ n ∈ ZFSet.omega, ∃ c ∈ R.P, ZFSet.pair n c ∈ f ∧
      ZFSet.pair r c ∈ R.le ∧ ZFSet.pair c r ∈ R.le := fun r hr ↦ by
    obtain ⟨n, hn, -⟩ := hei.1.2 _ (C.map_mem hr)
    have hnω := (ZFSet.pair_mem_prod.mp (hei.1.1 hn)).2
    have hc := apply_mem_codomain hff hnω
    have h := (C.pair_iff hc).mp (hst n hnω _ (C.map_mem hr) hn)
    exact ⟨n, hnω, _, hc, pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ hnω), (C.le_iff _ hr _ hc).mpr (by
        rw [h]; exact Q.le_refl _ (C.map_mem hr)), (C.le_iff _ hc _ hr).mpr (by
        rw [h]; exact Q.le_refl _ (C.map_mem hr))⟩
  intro θ K hθ hr h1 hK hP hle p hp
  obtain ⟨h, H, -⟩ := IsoPair.refl hθ hr h1 hK
  have hHt := heredCardLtIn_isTransitive hθ hr.1
  have hω : ZFSet.omega.{u} ∈ K := elemSubmodel_omega_mem hθ hr H.omega hK.2.2 ⟨_, hP⟩
  have hfH : f ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem hθ hr.1 hfV
    (prod_mem_heredCardLtIn hθ hr H.omega (hK.2.2.1 hω) (hK.2.2.1 hP)) hff.1
  obtain ⟨f', hf'K, hf's, hf'a⟩ := exists_mem_left H
    (R := fun ρ ↦ (∀ z ∈ ρ 0, ∃ n ∈ ρ 1, ∃ c ∈ ρ 2, z = ZFSet.pair n c ∧
        ∀ c' ∈ ρ 2, ZFSet.pair n c' ∈ ρ 0 → c' = c) ∧
      ∀ r ∈ ρ 2, ∃ n ∈ ρ 1, ∃ c ∈ ρ 2, ZFSet.pair n c ∈ ρ 0 ∧
        ZFSet.pair r c ∈ ρ 3 ∧ ZFSet.pair c r ∈ ρ 3)
    ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.eq 0 1))))))).and
        (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 3).and
          ((PureDelta0.pair_mem 2 0 6).and (PureDelta0.pair_mem 0 2 6)))))))
    (ρ := fun | 0 => ZFSet.omega | 1 => R.P | _ => R.le)
    (fun i ↦ by rcases i with _ | _ | i <;> assumption)
    ⟨f, hfH, fun z hz ↦ by
      obtain ⟨n, hn, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ⟨n, hn, c, hc, rfl, fun c' _ h ↦ (isFunction_of_isFunc hff).2 _ _ _ h hz⟩, hall⟩
  change ∀ z ∈ f', ∃ n ∈ ZFSet.omega, ∃ c ∈ R.P, z = ZFSet.pair n c ∧
    ∀ c' ∈ R.P, ZFSet.pair n c' ∈ f' → c' = c at hf's
  change ∀ r ∈ R.P, ∃ n ∈ ZFSet.omega, ∃ c ∈ R.P, ZFSet.pair n c ∈ f' ∧
    ZFSet.pair r c ∈ R.le ∧ ZFSet.pair c r ∈ R.le at hf'a
  obtain ⟨n, hn, c, hc, hnc, hpc, hcp⟩ := hf'a p hp
  have hnK := elemSubmodel_omega_subset hθ hr H.omega hK.2.2 ⟨_, hP⟩ hn
  obtain ⟨c', hc'K, hc', hnc'⟩ := exists_mem_left H
    ((PureDelta0.mem 0 1).and (PureDelta0.pair_mem 2 0 3))
    (ρ := fun | 0 => R.P | 1 => n | _ => f') (fun i ↦ by rcases i with _ | _ | i <;> assumption)
    ⟨c, hHt _ (hK.2.2.1 hP) hc, hc, hnc⟩
  change c' ∈ R.P at hc'
  change ZFSet.pair n c' ∈ f' at hnc'
  obtain ⟨n₁, -, c₁, -, he₁, hu⟩ := hf's _ hnc
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
  obtain rfl := hu c' hc' hnc'
  have hcp : R.Le c' p := hcp
  exact ⟨c', hc'K, hc', fun a _ ha ↦ ⟨a, ha.mem_left, ha.trans hcp, .refl ha.mem_left⟩⟩

/-- **A copy of a countable poset is row preserving.** -/
theorem IsCopy.rowPreserving_of_countable {R : ForcingPoset V} {π : ZFSet.{u}} (C : IsCopy R Q π)
    (hc : IsCountableIn V Q.P) : RowPreserving V R :=
  HasReductions.rowPreserving (IsCopy.hasReductions_of_countable C hc)

end TopologyByExample.Forcing.FarRelationRows
