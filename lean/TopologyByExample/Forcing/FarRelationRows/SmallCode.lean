/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.CodedOrder
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
import all TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Constructible.Condensation
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Posets of small conditions have at most `ℵ₂` hereditary elements

* `small_card_of_power`: if `2^ℵ₁ ≤ ℵ₂`, then there are at most `ℵ₂` sets which are hereditarily of
  size at most `ℵ₁`.
* `code_mem_hered`: in this case a poset all of whose conditions are such sets has at most `ℵ₂`
  hereditary elements.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel PartitionForcing NamedOrder

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The model satisfies `2^ℵ₁ ≤ ℵ₂`. -/
def PowerLe (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V)

/-- If `2^ℵ₁ ≤ ℵ₂`, then there are at most `ℵ₂` small sets. -/
theorem small_card_of_power (hpw : PowerLe V) :
    HasInjectionIn V (PartitionForcing.Small V) (aleph2In V) := by
  have h1 := aleph1In_mem (M := V)
  have h2 := aleph2In_mem (M := V)
  have h11 := prod_mem h1 h1
  have htc := PartitionForcing.definable_tc (V := V)
  have htm : ∀ x ∈ V, tc x ∈ V := fun _ ↦ tc_mem
  have hinj := PartitionForcing.definable_isInjection (V := V)
  have hpow {X : ZFSet.{u}} (hX : X ∈ V) (h : HasInjectionIn V X (aleph1In V)) :
      HasInjectionIn V (powersetIn V X) (aleph2In V) :=
    hasInjectionIn_trans (powersetIn_mem hX) (powersetIn_mem h1) h2
      (hasInjectionIn_powersetIn_of_hasInjectionIn hX h1 h) hpw
  have hA := powersetIn_mem h11
  have hB := powersetIn_mem h1
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (P := PartitionForcing.Code V) small_mem
    (prod_mem hA hB) (by unfold Code; zfdef [htc, htm, hinj]) (fun x hx ↦ by
      obtain ⟨e, he, hei⟩ := small_size hx
      have hxV := trans small_mem hx
      have htx := tc_mem hxV
      have hr : ZFSet.pairSep (fun ξ η ↦ ∃ y ∈ tc x, ∃ z ∈ y, ZFSet.pair z ξ ∈ e ∧
          ZFSet.pair y η ∈ e) (aleph1In V) (aleph1In V) ∈ V := pairSep_mem (by zfdef) h1 h1
      have hm : ZFSet.sep (fun ξ ↦ ∃ y ∈ x, ZFSet.pair y ξ ∈ e) (aleph1In V) ∈ V :=
        sep_mem_of_definable (by zfdef) h1
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn h11).mpr ⟨hr, ?_⟩,
        (mem_powersetIn h1).mpr ⟨hm, ZFSet.sep_subset⟩⟩, e, he, hei, _, hr, _, hm, rfl, ?_, ?_⟩
      · intro z hz
        obtain ⟨ξ, hξ, η, hη, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩
      · intro ξ hξ η hη
        rw [ZFSet.mem_pairSep]
        constructor
        · rintro ⟨_, -, _, -, h, h'⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
          exact h'
        · exact fun h ↦ ⟨ξ, hξ, η, hη, rfl, h⟩
      · exact fun ξ hξ ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hξ, h⟩⟩)
  have hi : HasInjectionIn V (PartitionForcing.Small V) (ZFSet.prod (powersetIn V
      (ZFSet.prod (aleph1In V) (aleph1In V))) (powersetIn V (aleph1In V))) := by
    refine ⟨F, hF, hFf, fun x hx x' hx' c hc h h' ↦ ?_⟩
    have hn := isFunction_of_isFunc hFf
    have hs := hFs x hx
    have hs' := hFs x' hx'
    rw [apply_eq_of_mem hn h] at hs
    rw [apply_eq_of_mem hn h'] at hs'
    exact ZFSet.ext fun _ ↦ ⟨fun h ↦ hs.subset hs' h, fun h ↦ hs'.subset hs h⟩
  refine hasInjectionIn_trans small_mem (prod_mem hA hB) h2 hi
    (hasInjectionIn_trans (prod_mem hA hB) (prod_mem h2 h2) h2
      (hasInjectionIn_prod_map hA hB h2 h2 (hpow h11 ?_) (hpow h1 ?_)) ?_)
  · exact hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  · exact hasInjectionIn_of_subset h1 fun _ h ↦ h
  · exact hasInjectionIn_card_prod_self h2 isCardinalIn_aleph2In (omega_subset_alephNatIn 2)

/-- **A poset of small conditions has at most `ℵ₂` hereditary elements.** -/
theorem code_mem_hered (hpw : PowerLe V) (Q : ForcingPoset V)
    (hQ : Q.P ⊆ PartitionForcing.Small V) : code Q ∈ heredCardLtIn V (NamedOrder.aleph3In V) := by
  have h2 := aleph2In_mem (M := V)
  have h3 := NamedOrder.aleph3In_mem (V := V)
  have hr := aleph3_regular (V := V)
  have hw := omega_mem_aleph3 (V := V)
  have h23 : aleph2In V ∈ NamedOrder.aleph3In V :=
    mem_cardSuccIn_of_isOrdinal h2 isOrdinal_aleph2In
  have hS := small_mem (V := V)
  have hsub : PartitionForcing.Small V ⊆ heredCardLtIn V (NamedOrder.aleph3In V) := fun x hx ↦ by
    obtain ⟨hxV, κ, hκ, hi⟩ := (mem_heredCardLtIn h2 isCardinalIn_aleph2In).mp hx
    exact (mem_heredCardLtIn h3 hr.1).mpr ⟨hxV, κ, hr.1.1.isTransitive.mem_trans hκ h23, hi⟩
  have hSm : PartitionForcing.Small V ∈ heredCardLtIn V (NamedOrder.aleph3In V) :=
    mem_heredCardLtIn_of_subset h3 hr hw hS hsub ⟨_, h23, small_card_of_power hpw⟩
  have hP := subset_mem_heredCardLtIn_of_mem h3 hr.1 Q.P_mem hSm hQ
  have hle := subset_mem_heredCardLtIn_of_mem h3 hr.1 Q.le_mem
    (prod_mem_heredCardLtIn h3 hr hw hP hP) Q.le_subset
  have hn (n : ℕ) : zfNat.{u} n ∈ heredCardLtIn V (NamedOrder.aleph3In V) :=
    heredCardLtIn_isTransitive h3 hr.1 _ (omega_mem_heredCardLtIn h3 hr.1 hw) (zfNat_mem_omega n)
  exact insert_mem_heredCardLtIn h3 hr hw (pair_mem_heredCardLtIn h3 hr hw (hn 0) hP)
    (insert_mem_heredCardLtIn h3 hr hw (pair_mem_heredCardLtIn h3 hr hw (hn 1) hle)
      (singleton_mem_heredCardLtIn h3 hr hw (pair_mem_heredCardLtIn h3 hr hw (hn 2)
        (hsub (hQ Q.one_mem_P)))))

end TopologyByExample.Forcing.FarRelationRows
