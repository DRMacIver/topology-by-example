/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RestrictedMartin.ClosedChain
import TopologyByExample.Forcing.SymmetricSystems.InfPoset

/-!
# Towers in generic filters of countably closed posets

Let `G` be a generic filter for a countably closed poset.

* `closed_exists_lower_generic`: a countable part of `G` has a lower bound in `G`.
* `closed_exists_tower`: if the poset has at most `ℵ₁` conditions, then `G` has a decreasing base of
  length `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {f α : ZFSet.{u}}

/-- **Lower bounds in the filter.** A countable part of the generic filter of a countably closed
poset has a lower bound in the filter. -/
theorem closed_exists_lower_generic (hP : IsCountablyClosedIn M.carrier P) (hG : IsGeneric P G)
    (hα : α ∈ aleph1In M.carrier) (hf : f ∈ (M.extend P hG).carrier)
    (hff : ZFSet.IsFunc α P.P f) (hfG : ∀ ξ ∈ α, apply f ξ ∈ G) :
    ∃ q ∈ G, ∀ ξ ∈ α, P.Le q (apply f ξ) := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hO := isOrdinal_aleph1In (M := M.carrier)
  have hPm := P.P_mem
  have hle := definable_le P
  have hαM := trans h1 hα
  replace hf := SymmetricSystems.closed_func_mem M hP hG hα hPm hf hff
  have hfF := isFunction_of_isFunc hff
  have hfp {ξ} (hξ : ξ ∈ α) : ZFSet.pair ξ (apply f ξ) ∈ f :=
    pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸ hξ)
  have hd : Definable1 M.carrier fun q ↦ ∀ ξ ∈ α, ∀ z ∈ P.P, ZFSet.pair ξ z ∈ f →
      P.Le q z ∨ ∀ y ∈ P.P, P.Le y q → ¬ P.Le y z := by zfdef [hle]
  obtain ⟨q, hq, hqd, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd fun b hb _ ↦ by
      have hbM : b ∈ M.carrier := trans hPm hb
      let Step (ξ r y : ZFSet.{u}) : Prop := P.Le y b ∧
        (∀ v ∈ ξ, ∀ z ∈ P.P, ZFSet.pair v z ∈ r → P.Le y z) ∧
          ∀ z ∈ P.P, ZFSet.pair ξ z ∈ f → P.Le y z ∨ ∀ x ∈ P.P, P.Le x y → ¬ P.Le x z
      have hStep : Definable3 M.carrier Step := by
        unfold Step
        zfdef [hle]
      obtain ⟨g, hg, hs⟩ := exists_ord_seq_of_step h1 hO hPm hb hStep
        fun ξ hξ r hr hrf hprev ↦ by
          have hrF := isFunction_of_isFunc hrf
          have hξo := hO.mem hξ
          have hrp {v} (hv : v ∈ ξ) : ZFSet.pair v (apply r v) ∈ r :=
            pair_apply_mem hrF ((dom_eq_of_isFunc hrf).symm ▸ hv)
          obtain ⟨d, hdb, hd⟩ := hP.exists_lower_bound hξ hr hrf hb (fun v hv ↦ (hprev v hv).1)
            fun w hw v hv ↦
              have hv' := hξo.isTransitive.mem_trans hv hw
              (hprev w hw).2.1 v hv _ (apply_mem_codomain hrf hv')
                (pair_mem_restrict.mpr ⟨hrp hv', hv⟩)
          have hdv {y} (hy : P.Le y d) : ∀ v ∈ ξ, ∀ z ∈ P.P, ZFSet.pair v z ∈ r → P.Le y z :=
            fun v hv z _ h ↦ apply_eq_of_mem hrF h ▸ P.le_trans hy (hd v hv)
          by_cases h : ∃ y ∈ P.P, P.Le y d ∧ ∃ z ∈ P.P, ZFSet.pair ξ z ∈ f ∧ P.Le y z
          · obtain ⟨y, hy, hyd, z, -, hz, hyz⟩ := h
            refine ⟨y, hy, P.le_trans hyd hdb, hdv hyd, fun z' _ hz' ↦ .inl ?_⟩
            rwa [hfF.2 _ _ _ hz' hz]
          · push Not at h
            exact ⟨d, hdb.mem_left, hdb, hdv (P.le_refl _ hdb.mem_left), fun z hz hξz ↦
              .inr fun y hy hyd ↦ h y hy hyd z hz hξz⟩
      obtain ⟨hgM, hgf⟩ := (mem_funsIn h1 hPm).mp hg
      have hgF := isFunction_of_isFunc hgf
      refine ⟨_, apply_mem_codomain hgf hα, (hs α hα).1, fun ξ hξ z hz hξz ↦ ?_⟩
      have hξ' := hO.isTransitive.mem_trans hξ hα
      have hgξ := apply_mem_codomain hgf hξ'
      have hl := (hs α hα).2.1 ξ hξ _ hgξ (pair_mem_restrict.mpr
        ⟨pair_apply_mem hgF ((dom_eq_of_isFunc hgf).symm ▸ hξ'), hξ⟩)
      rcases (hs ξ hξ').2.2 z hz hξz with h | h
      · exact .inl (P.le_trans hl h)
      · exact .inr fun y hy hyl ↦ h y hy (P.le_trans hyl hl)
  refine ⟨q, hq, fun ξ hξ ↦ ?_⟩
  refine (hqd ξ hξ _ (apply_mem_codomain hff hξ) (hfp hξ)).resolve_right fun h ↦ ?_
  obtain ⟨r, hr, hrq, hrf⟩ := hG.directed hq (hfG ξ hξ)
  exact h r (hG.subset hr) hrq hrf

/-- **A tower.** The generic filter of a countably closed poset with at most `ℵ₁` conditions has a
decreasing base of length `ω₁` which starts with the largest condition. -/
theorem closed_exists_tower (hP : IsCountablyClosedIn M.carrier P) (hG : IsGeneric P G)
    (hs : HasInjectionIn M.carrier P.P (aleph1In M.carrier)) :
    ∃ T ∈ (M.extend P hG).carrier, ZFSet.IsFunc (aleph1In M.carrier) P.P T ∧
      apply T ∅ = P.one ∧ (∀ α ∈ aleph1In M.carrier, apply T α ∈ G) ∧
      (∀ α ∈ aleph1In M.carrier, ∀ β ∈ α, P.Le (apply T α) (apply T β)) ∧
        ∀ b ∈ G, ∃ α ∈ aleph1In M.carrier, P.Le (apply T α) b := by
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have h1M := aleph1In_mem (M := M.carrier)
  have hO := isOrdinal_aleph1In (M := M.carrier)
  obtain ⟨e, heM, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn P.P_mem h1M P.one_mem_P hs
  have he := hsub heM
  have h1 := hsub h1M
  have hPm := hsub P.P_mem
  have hlm := hsub P.le_mem
  have hom := hsub P.one_mem
  have hg : genericSet P G ∈ (M.extend P hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hgm {x} : x ∈ genericSet P G ↔ x ∈ G := mem_genericSet hG.subset
  set g := genericSet P G
  let St (α r y : ZFSet.{u}) : Prop := y ∈ g ∧ (α = ∅ → y = P.one) ∧
    ∀ v ∈ α, ∀ z ∈ P.P, (ZFSet.pair v z ∈ r → ZFSet.pair y z ∈ P.le) ∧
      (ZFSet.pair v z ∈ e → z ∈ g → ZFSet.pair y z ∈ P.le)
  have h0 : (∅ : ZFSet.{u}) ∈ (M.extend P hG).carrier := empty_mem _
  have hSt : Definable3 (M.extend P hG).carrier St := by
    unfold St
    zfdef
  obtain ⟨T, hT, hstep⟩ := exists_ord_seq_of_step h1 hO hPm P.one_mem_P hSt
    fun α hα r hr hrf hprev ↦ by
      by_cases hα0 : α = ∅
      · subst hα0
        exact ⟨_, P.one_mem_P, hgm.mpr hG.one_mem, fun _ ↦ rfl,
          fun v hv ↦ (ZFSet.notMem_empty _ hv).elim⟩
      have hrF := isFunction_of_isFunc hrf
      have heF := isFunction_of_isFunc hef
      obtain ⟨q₁, hq₁, h₁⟩ := closed_exists_lower_generic hP hG hα hr hrf fun v hv ↦
        hgm.mp (hprev v hv).1
      obtain ⟨e', he', hef', hes'⟩ := exists_selector_of_definable (trans h1 hα) hPm
        (P := fun v z ↦ z ∈ g ∧ ∀ z' ∈ P.P, ZFSet.pair v z' ∈ e → z' ∈ g → z = z')
        (by zfdef) fun v hv ↦ by
          by_cases h : ∃ z ∈ P.P, ZFSet.pair v z ∈ e ∧ z ∈ g
          · obtain ⟨z, hz, hvz, hzg⟩ := h
            exact ⟨z, hz, hzg, fun z' _ h _ ↦ heF.2 _ _ _ hvz h⟩
          · exact ⟨_, P.one_mem_P, hgm.mpr hG.one_mem, fun z hz hvz hzg ↦
              (h ⟨z, hz, hvz, hzg⟩).elim⟩
      obtain ⟨q₂, hq₂, h₂⟩ := closed_exists_lower_generic hP hG hα he' hef' fun v hv ↦
        hgm.mp (hes' v hv).1
      obtain ⟨q, hq, hqq₁, hqq₂⟩ := hG.directed hq₁ hq₂
      refine ⟨q, hG.subset hq, hgm.mpr hq, fun h ↦ (hα0 h).elim, fun v hv z hz ↦
        ⟨fun h ↦ ?_, fun h hzg ↦ ?_⟩⟩
      · exact P.le_trans hqq₁ (apply_eq_of_mem hrF h ▸ h₁ v hv)
      · exact P.le_trans hqq₂ ((hes' v hv).2 z hz h hzg ▸ h₂ v hv)
  obtain ⟨hT, hTf⟩ := (mem_funsIn h1 hPm).mp hT
  have hTF := isFunction_of_isFunc hTf
  refine ⟨T, hT, hTf, (hstep ∅ (omega_subset_aleph1In ZFSet.omega_zero)).2.1 rfl,
    fun α hα ↦ hgm.mp (hstep α hα).1, fun α hα β hβ ↦ ?_, fun b hb ↦ ?_⟩
  · have hβ' := hO.isTransitive.mem_trans hβ hα
    exact ((hstep α hα).2.2 β hβ _ (apply_mem_codomain hTf hβ')).1 (pair_mem_restrict.mpr
      ⟨pair_apply_mem hTF ((dom_eq_of_isFunc hTf).symm ▸ hβ'), hβ⟩)
  · obtain ⟨α, hα, h⟩ := hes b (hG.subset hb)
    have hs := isLimitOrdinal_aleph1In.2.2 α hα
    exact ⟨_, hs, ((hstep _ hs).2.2 α (ZFSet.mem_insert _ _) b (hG.subset hb)).2 h (hgm.mpr hb)⟩

end TopologyByExample.Forcing.CompactPoints
