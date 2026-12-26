/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.PicFormula
public import TopologyByExample.Forcing.SequentialModels.CodedOrder
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Constructible.Condensation
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Total properness of the order which describes a poset

* `totF_iff`: one formula says in every transitive model that a poset is totally proper.
* `exists_copy`: every poset with at most `ℵ₂` hereditary elements has a copy which is an order on
  pairs of ordinals. The copy satisfies the isomorphism condition or is totally proper if the poset
  has this property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration CanjarIteration NamedOrder RowHitting

/-! ### The formula -/

/-- Each condition of `K` has an extension which lies below a member of `K` in each dense set of
`K`. -/
def MasterF (P le K : ZFSet.{u}) : Prop :=
  ∀ p ∈ P, p ∈ K → ∃ q ∈ P, ZFSet.pair q p ∈ le ∧
    ∀ D ∈ K, D ⊆ P → (∀ r ∈ P, ∃ d ∈ D, ZFSet.pair d r ∈ le) → ∃ d ∈ D, d ∈ K ∧ ZFSet.pair q d ∈ le

/-- **The formula for total properness.** -/
def TotF (T : Set ZFSet.{u}) (P le : ZFSet.{u}) : Prop :=
  ∀ w ∈ T, w = ZFSet.omega → ∀ θ ∈ T, ∀ H ∈ T, ∀ K ∈ T, RegularF T w θ → HeredF T θ H →
    (∃ e ∈ K, e = ∅) → (ElemF T H K ∧ HasInjectionIn T K w) →
      (∃ s ∈ H, ∀ z ∈ T, z ∈ s ↔ z ⊆ P) → (P ∈ K ∧ le ∈ K) → MasterF P le K

/-- The formula for total properness is uniform. -/
theorem pure_totF (P le : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ TotF T (ρ P) (ρ le) := by
  unfold TotF
  refine pure_all (.imp (PureDelta0.isOmega 0).toPureFormula (pure_all (pure_all (pure_all ?_))))
  refine .imp (pure_regularF 3 2) (.imp (pure_heredF 2 1) (.imp ?_ (.imp
    (.and (pure_elemF 1 0) (PureFormula.hasInjectionIn 0 3)) (.imp ?_ (.imp ?_ ?_)))))
  · pure_terms
  · exact pure_bex 1 (pure_all ((PureDelta0.mem 0 1).toPureFormula.iff
      (PureDelta0.subset 0 (P + 6)).toPureFormula))
  · pure_terms
  · unfold MasterF
    pure_terms

/-- **The formula for total properness describes it.** -/
theorem totF_iff {T : Set ZFSet.{u}} [TransitiveModel T] (Q : ForcingPoset T) :
    TotF T Q.P Q.le ↔ TotallyProper T Q := by
  have hω : ZFSet.omega.{u} ∈ T := omega_mem
  have hpow {s : ZFSet.{u}} (hs : s ∈ T) :
      (∀ z ∈ T, z ∈ s ↔ z ⊆ Q.P) ↔ s = powersetIn T Q.P := by
    constructor
    · intro h
      ext z
      rw [mem_powersetIn Q.P_mem]
      exact ⟨fun hz ↦ ⟨trans hs hz, (h z (trans hs hz)).mp hz⟩, fun hz ↦ (h z hz.1).mpr hz.2⟩
    · rintro rfl z hz
      rw [mem_powersetIn Q.P_mem]
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨hz, h⟩⟩
  constructor
  · intro h θ hθ hr hl hs K hK hP hle p hp hpK
    have hHT := heredCardLtIn_mem hθ
    have h1 : ∅ ∈ K := elemSubmodel_empty_mem hθ hr (hr.1.1.isTransitive.mem_trans
      omega_mem_aleph1In hl) hK.2.2 ⟨_, hP⟩
    obtain ⟨q, -, hqp, h⟩ := h _ hω rfl θ hθ _ hHT K hK.1 (regularF_iff.mpr ⟨hr, hl⟩)
      ((heredF_iff hθ hr hHT).mpr rfl) ⟨_, h1, rfl⟩ ⟨(elemF_iff hHT hK.1 h1).mpr hK.2.2, hK.2.1⟩
      ⟨_, hs, (hpow (powersetIn_mem Q.P_mem)).mpr rfl⟩ ⟨hP, hle⟩ p hp hpK
    exact ⟨q, hqp, h⟩
  · rintro h _ - rfl θ hθ H hH K hK hr hH' ⟨_, h1, rfl⟩ ⟨h3, h3'⟩ ⟨s, hs, hsP⟩ ⟨h6, h6'⟩ p hp hpK
    obtain ⟨hr, hl⟩ := regularF_iff.mp hr
    obtain rfl := (heredF_iff hθ hr hH).mp hH'
    obtain ⟨q, hqp, h⟩ := h θ hθ hr hl ((hpow (trans hH hs)).mp hsP ▸ hs) K
      ⟨hK, h3', (elemF_iff hH hK h1).mp h3⟩ h6 h6' p hp hpK
    exact ⟨q, ForcingPoset.Le.mem_left hqp, hqp, h⟩

/-! ### Copies -/

section Copy

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R Q : ForcingPoset V} {π θ : ZFSet.{u}}
  (C : IsCopy R Q π)

include C

/-- If the set of all sets of conditions of a copy is hereditarily small, then so is that of the
poset. -/
theorem powerset_mem_of_copy (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (hω : ZFSet.omega.{u} ∈ θ) (hs : powersetIn V R.P ∈ heredCardLtIn V θ)
    (hQ : Q.P ∈ heredCardLtIn V θ) : powersetIn V Q.P ∈ heredCardLtIn V θ := by
  have hPR := powersetIn_mem R.P_mem
  have hPQ := powersetIn_mem Q.P_mem
  have hπV := C.mem
  have hPV := R.P_mem
  refine mem_heredCardLtIn_of_subset hθ hr hω hPQ (fun c hc ↦ ?_) ?_
  · obtain ⟨hcV, hcs⟩ := (mem_powersetIn Q.P_mem).mp hc
    exact subset_mem_heredCardLtIn_of_mem hθ hr.1 hcV hQ hcs
  obtain ⟨-, μ, hμ, hi⟩ := (mem_heredCardLtIn hθ hr.1).mp hs
  refine ⟨μ, hμ, hasInjectionIn_trans hPQ hPR (trans hθ hμ) ?_
    (hasInjectionIn_trans hPR (tc_mem hPR) (trans hθ hμ)
      (hasInjectionIn_of_subset hPR (subset_tc _)) hi)⟩
  let E (c d : ZFSet.{u}) : Prop := ∀ a ∈ R.P, a ∈ d ↔ ∃ q ∈ c, ZFSet.pair a q ∈ π
  have hE {c d : ZFSet.{u}} (h : ZFSet.pair c d ∈ ZFSet.pairSep E (powersetIn V Q.P)
      (powersetIn V R.P)) : d ∈ powersetIn V R.P ∧ E c d := by
    obtain ⟨_, -, _, hd, heq, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hd, h⟩
  refine ⟨ZFSet.pairSep E (powersetIn V Q.P) (powersetIn V R.P),
    pairSep_mem (by unfold E; zfdef) hPQ hPR, ⟨fun z hz ↦ by
      obtain ⟨c, hc, d, hd, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hc, hd⟩, fun c hc ↦ ?_⟩, fun c hc c' hc' d _ h h' ↦ ?_⟩
  · have hcV := ((mem_powersetIn Q.P_mem).mp hc).1
    have hE' : E c (ZFSet.sep (fun a ↦ ∃ q ∈ c, ZFSet.pair a q ∈ π) R.P) := fun a ha ↦
      ZFSet.mem_sep.trans (and_iff_right ha)
    refine ⟨_, ZFSet.mem_pairSep.mpr ⟨c, hc, _, (mem_powersetIn R.P_mem).mpr
      ⟨sep_mem_of_definable (by zfdef) R.P_mem, ZFSet.sep_subset⟩, rfl, hE'⟩, fun d hd ↦ ?_⟩
    obtain ⟨hd', h⟩ := hE hd
    ext a
    constructor
    · intro ha
      have haP := ((mem_powersetIn R.P_mem).mp hd').2 ha
      exact (hE' a haP).mpr ((h a haP).mp ha)
    · intro ha
      have haP := (ZFSet.mem_sep.mp ha).1
      exact (h a haP).mpr ((hE' a haP).mp ha)
  · have hsub {c c' : ZFSet.{u}} (hc : c ∈ powersetIn V Q.P) (h : E c d) (h' : E c' d) :
        c ⊆ c' := by
      intro q hq
      obtain ⟨a, ha, rfl⟩ := C.onto q (((mem_powersetIn Q.P_mem).mp hc).2 hq)
      obtain ⟨q', hq', h1⟩ := (h' a ha).mp ((h a ha).mpr ⟨_, hq, (C.pair_iff ha).mpr rfl⟩)
      exact ((C.pair_iff ha).mp h1) ▸ hq'
    exact subset_antisymm (hsub hc (hE h).2 (hE h').2) (hsub hc' (hE h').2 (hE h).2)

/-- Total properness passes to a copy from which the poset and the map are definable. -/
theorem totallyProper_of_copy (hQ : TotallyProper V Q)
    (hd : ∀ θ K₁ K₂ h, IsoPair V θ K₁ K₂ h → powersetIn V R.P ∈ heredCardLtIn V θ →
      R.P ∈ K₁ → R.le ∈ K₁ → apply h R.P = R.P → apply h R.le = R.le →
        (π ∈ K₁ ∧ apply h π = π) ∧ (Q.P ∈ K₁ ∧ apply h Q.P = Q.P) ∧
          Q.le ∈ K₁ ∧ apply h Q.le = Q.le) :
    TotallyProper V R := by
  intro θ hθ hr hl hs K hK hP hle p hp hpK
  obtain ⟨h, H, hid⟩ := IsoPair.refl hθ hr hl hK
  obtain ⟨⟨hπ, -⟩, ⟨hA, -⟩, hL, -⟩ := hd θ K K h H hs hP hle (hid _ hP) (hid _ hle)
  have hHt := heredCardLtIn_isTransitive hθ hr.1
  have hAH := hK.2.2.1 hA
  have hpK' : apply π p ∈ K := by
    obtain ⟨x, hx, h⟩ := exists_mem_left H (PureDelta0.pair_mem 1 0 2)
      (ρ := fun | 0 => p | _ => π) (fun i ↦ by rcases i with _ | i <;> assumption)
        ⟨_, hHt _ hAH (C.map_mem hp), (C.pair_iff hp).mpr rfl⟩
    rwa [(C.pair_iff hp).mp h]
  obtain ⟨q, hqp, hq⟩ := hQ θ hθ hr hl (powerset_mem_of_copy C hθ hr H.omega hs hAH) K hK hA hL _
    (C.map_mem hp) hpK'
  obtain ⟨a, ha, rfl⟩ := C.onto q (ForcingPoset.Le.mem_left hqp)
  refine ⟨a, (C.le_iff a ha p hp).mpr hqp, fun D hD hDs hDd ↦ ?_⟩
  let D' := ZFSet.sep (fun q ↦ ∃ d ∈ D, ZFSet.pair d q ∈ π) Q.P
  have hD' : D' ∈ K := elemSubmodel_sep_mem_of_pureDelta0 hθ hr H.omega hK hA
    (R := fun ρ ↦ ∃ d ∈ ρ 1, ZFSet.pair d (ρ 0) ∈ ρ 2)
    (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)) [D, π]
    (fun x hx ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl <;> assumption) fun x _ ↦ Iff.rfl
  obtain ⟨q', hq'D, hq'K, hle'⟩ := hq D' hD' ZFSet.sep_subset fun q hq ↦ by
    obtain ⟨b, hb, rfl⟩ := C.onto q hq
    obtain ⟨d, hd, hdb⟩ := hDd b hb
    exact ⟨_, ZFSet.mem_sep.mpr ⟨C.map_mem (hDs hd), d, hd, (C.pair_iff (hDs hd)).mpr rfl⟩,
      (C.le_iff _ (hDs hd) _ hb).mp hdb⟩
  obtain ⟨-, d, hd, hdq⟩ := ZFSet.mem_sep.mp hq'D
  obtain ⟨d, hdK, hd, hdq⟩ := exists_mem_left H
    ((PureDelta0.mem 0 1).and (PureDelta0.pair_mem 0 2 3))
      (ρ := fun | 0 => D | 1 => q' | _ => π) (fun i ↦ by
        rcases i with _ | _ | i <;> assumption)
        ⟨d, hHt _ (hK.2.2.1 hP) (hDs hd), hd, hdq⟩
  change d ∈ D at hd
  obtain rfl := (C.pair_iff (hDs hd)).mp hdq
  exact ⟨d, hd, hdK, (C.le_iff a ha d (hDs hd)).mpr hle'⟩

end Copy

/-- **Copies on pairs of ordinals.** Each poset with at most `ℵ₂` hereditary elements has a copy
which is an order on a subset of the set of pairs of ordinals below `ω₂`. The copy satisfies the
isomorphism condition or is totally proper if the poset has this property. -/
theorem exists_copy {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (hQ : code Q ∈ heredCardLtIn V (aleph3In V)) :
    ∃ r, ∃ (hr : r ∈ V) (ho : IsOrderOn (pairs (aleph2In V)) r), ∃ π,
      IsCopy (orderPoset (pairs_mem aleph2In_mem) hr ho) Q π ∧
        (IsPicIn V Q → IsPicIn V (orderPoset (pairs_mem aleph2In_mem) hr ho)) ∧
          (TotallyProper V Q → TotallyProper V (orderPoset (pairs_mem aleph2In_mem) hr ho)) := by
  obtain ⟨s, hs, L⟩ := exists_lists hQ
  have C := L.isCopy aleph2In_mem hs
  have hP : (orderPoset (pairs_mem aleph2In_mem) (codedOrder_mem aleph2In_mem hs)
      L.isOrderOn).P = coded s (aleph2In V) := by
    ext a
    rw [mem_orderPoset, L.mem_codedOrder]
    exact ⟨fun h ↦ h.2.1, fun h ↦ ⟨(ZFSet.mem_sep.mp h).1, h, h,
      Q.le_refl _ (apply_mem_codomain L.isFunc_standsMap h)⟩⟩
  refine ⟨_, codedOrder_mem aleph2In_mem hs, L.isOrderOn, _, C, fun h ↦ C.isPicIn h ?_,
    fun h ↦ totallyProper_of_copy C h ?_⟩ <;>
  · rw [hP]
    exact fun θ K₁ K₂ h H _ h2 _ h3 _ ↦ L.definable hs H h2 h3

end TopologyByExample.Forcing.FarRelationRows
