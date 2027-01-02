/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.ForestGeneric
public import TopologyByExample.Forcing.ForestSystems.PartitionOrder
import TopologyByExample.Forcing.ForestSystems.SystemDomain
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Coding the finite approximation orders of forest system forcing

The nodes of the forest can be recovered from the condition set. We use this to recover
the finite approximation orders in any elementary submodel containing the forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit TreePoset PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R θ N : ZFSet.{u}}

/-- Both parameters of forest system forcing belong to a submodel containing its conditions. -/
theorem forest_mem_of_conds_mem (hm : Model V θ N) (hP : (forestPoset V).P ∈ N) :
    forestNodes V ∈ N ∧ forestOrder V ∈ N := by
  have hT := tree_mem_of_conds_mem isThinTree_forest hm hP
  refine ⟨hT, ?_⟩
  have hf : PureDelta0 fun ρ ↦ ∃ x ∈ ρ 1, ∃ y ∈ ρ 1,
      ρ 0 = ZFSet.pair x y ∧ NodeLe x y :=
    .bex 1 (.bex 2 ((PureDelta0.isPair 1 0 2).and (pureDelta0_nodeLe 1 0)))
  have hs := hm.sep (hm.prod_mem hT hT) hf [forestNodes V] (by simpa using hT)
    (P := fun z ↦ ∃ x ∈ forestNodes V, ∃ y ∈ forestNodes V, z = ZFSet.pair x y ∧ NodeLe x y)
    (fun _ _ ↦ Iff.rfl)
  convert hs using 1
  ext z
  exact ZFSet.mem_pairSep.trans ⟨fun ⟨x, hx, y, hy, he, h⟩ ↦
    ZFSet.mem_sep.mpr ⟨he.symm ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, x, hx, y, hy, he, h⟩,
    fun hz ↦ (ZFSet.mem_sep.mp hz).2⟩

assert_standard_axioms forest_mem_of_conds_mem


section Formula

variable {H : Set ZFSet.{u}} {p q E a : ZFSet.{u}} {n j k : ℕ}

private def NodeAt (p j E a : ZFSet.{u}) : Prop := ZFSet.pair j (ZFSet.pair E a) ∈ p

private theorem pure_nodeAt (p j E a : ℕ) : PureDelta0.{u} fun ρ ↦
    NodeAt (ρ p) (ρ j) (ρ E) (ρ a) := by
  refine (PureDelta0.bex_pair_mem p ((PureDelta0.eq 1 (j + 2)).and
    (PureDelta0.isPair (E + 2) (a + 2) 0))).of_iff fun ρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, hi, rfl, rfl⟩ ↦ hi, fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩

private theorem pure_above (E a F b : ℕ) :
    PureDelta0.{u} fun ρ ↦ Above (ρ E) (ρ a) (ρ F) (ρ b) := by
  unfold Above
  pure_delta0

private def NormAt (H : Set ZFSet.{u}) (W T R p n j E a : ZFSet.{u}) : Prop :=
  ∃ k ∈ W, k = insert j j ∧ ∀ Y ∈ H, Y ⊆ T → HasInjectionIn H Y n →
    ∃ F ∈ H, ∃ b ∈ H, NodeAt p k F b ∧ Above E a F b ∧
      ∀ x ∈ b, x ∉ E → ∀ y ∈ Y, ZFSet.pair x y ∉ R

private theorem pure_normAt (w T R p n j E a : ℕ) : PureFormula.{u} fun H ρ ↦
    NormAt H (ρ w) (ρ T) (ρ R) (ρ p) (ρ n) (ρ j) (ρ E) (ρ a) := by
  unfold NormAt
  pure_formula [pure_nodeAt, pure_above, PureFormula.hasInjectionIn]

private theorem node_fields_mem (hH : IsTransitiveClass H) (hp : p ∈ H) (hn : Nd p j E a) :
    E ∈ H ∧ a ∈ H := by
  have parts {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ H) : x ∈ H ∧ y ∈ H := by
    have hxy := hH h (ZFSet.mem_pair.mpr (.inr rfl))
    exact ⟨hH hxy (ZFSet.mem_pair.mpr (.inl rfl)), hH hxy (ZFSet.mem_pair.mpr (.inr rfl))⟩
  exact parts (parts (hH hp hn)).2

private theorem normAt_iff (hH : H ⊆ V) (htH : IsTransitiveClass H)
    (hYH : ∀ Y ∈ V, Y ⊆ T → Y ∈ H)
    (hIH : ∀ Y ∈ H, ∀ n : ℕ, HasInjectionIn V Y (zfNat n) → HasInjectionIn H Y (zfNat n))
    (hTV : T ∈ V) (hp : p ∈ H) :
    NormAt H ZFSet.omega T R p (zfNat n) (zfNat j) E a ↔ Norm T R p n j E a := by
  have hcard {Y : ZFSet.{u}} (hY : Y ∈ V) : HasInjectionIn V Y (zfNat n) ↔ size Y ≤ n := by
    rw [hasInjectionIn_iff_size hY (zfNat_mem n) (by simp [size_zfNat]), size_zfNat]
  constructor
  · rintro ⟨i, -, rfl, h⟩ Y hY hYn
    obtain ⟨Z, hZV, -, hZ⟩ := exists_isFiniteIn_of_finite (M := V)
      (Set.finite_of_encard_le_coe hYn) fun x hx ↦ TransitiveModel.trans hTV (hY x hx)
    have hZT : Z ⊆ T := fun x hx ↦ hY x ((hZ x).mp hx)
    have hZH := hYH Z hZV hZT
    have he : {x | x ∈ Z} = Y := Set.ext hZ
    have hZc : size Z ≤ n := by
      rw [size, he]
      exact hYn
    obtain ⟨F, -, b, -, hn, ha, ho⟩ := h Z hZH hZT
      (hIH Z hZH n ((hcard hZV).mpr hZc))
    exact ⟨F, b, hn, ha, he ▸ ho⟩
  · intro h
    refine ⟨zfNat (j + 1), zfNat_mem_omega _, rfl, fun Y hY hYT hI ↦ ?_⟩
    obtain ⟨g, hg, hi⟩ := hI
    obtain ⟨F, b, hn, ha, ho⟩ := h {x | x ∈ Y} (fun _ hx ↦ hYT hx)
      ((hcard (hH hY)).mp ⟨g, hH hg, hi⟩)
    obtain ⟨hF, hb⟩ := node_fields_mem htH hp hn
    exact ⟨F, hF, b, hb, hn, ha, ho⟩


private def CommonAt (H : Set ZFSet.{u}) (p j x : ZFSet.{u}) : Prop :=
  ∀ E ∈ H, ∀ a ∈ H, NodeAt p j E a → x ∈ E

private theorem pure_commonAt (p j x : ℕ) :
    PureFormula.{u} fun H ρ ↦ CommonAt H (ρ p) (ρ j) (ρ x) := by
  unfold CommonAt
  pure_formula [pure_nodeAt]

private theorem commonAt_iff (hH : IsTransitiveClass H) (hp : p ∈ H) (x : ZFSet.{u}) :
    CommonAt H p (zfNat j) x ↔ ∀ E a, Nd p j E a → x ∈ E :=
  ⟨fun h E a hn ↦ h E (node_fields_mem hH hp hn).1 a (node_fields_mem hH hp hn).2 hn,
    fun h E _ a _ ↦ h E a⟩

private def NormAbove (H : Set ZFSet.{u}) (W T R p n k : ZFSet.{u}) : Prop :=
  ∀ j ∈ W, k ⊆ j → ∀ E ∈ H, ∀ a ∈ H, NodeAt p j E a → NormAt H W T R p n j E a

private theorem pure_normAbove (w T R p n k : ℕ) : PureFormula.{u} fun H ρ ↦
    NormAbove H (ρ w) (ρ T) (ρ R) (ρ p) (ρ n) (ρ k) := by
  unfold NormAbove
  pure_formula [pure_nodeAt, pure_normAt]

private theorem normAbove_iff (hH : H ⊆ V) (htH : IsTransitiveClass H)
    (hYH : ∀ Y ∈ V, Y ⊆ T → Y ∈ H)
    (hIH : ∀ Y ∈ H, ∀ n : ℕ, HasInjectionIn V Y (zfNat n) → HasInjectionIn H Y (zfNat n))
    (hTV : T ∈ V) (hp : p ∈ H) :
    NormAbove H ZFSet.omega T R p (zfNat n) (zfNat k) ↔ NormFrom T R p n k := by
  unfold NormAbove NormFrom
  simp only [forall_mem_omega, zfNat_subset_iff, normAt_iff hH htH hYH hIH hTV hp]
  refine ⟨fun h j hj E a hn ↦ ?_, fun h j hj E _ a _ ↦ h j hj E a⟩
  obtain ⟨hE, ha⟩ := node_fields_mem htH hp hn
  exact h j hj E hE a ha hn

private def StrongAt (H : Set ZFSet.{u}) (W T R le n q p : ZFSet.{u}) : Prop :=
  ∃ k ∈ W, n ∈ k ∧ ZFSet.pair q p ∈ le ∧
    (∀ j ∈ W, j ⊆ k → ∀ E ∈ H, ∀ a ∈ H, NodeAt q j E a ↔ NodeAt p j E a) ∧
    (∀ j ∈ W, ∀ x ∈ T, CommonAt H p j x → CommonAt H q j x) ∧
    NormAbove H W T R p n k ∧ NormAbove H W T R q n k

private theorem pure_strongAt (w T R le n q p : ℕ) : PureFormula.{u} fun H ρ ↦
    StrongAt H (ρ w) (ρ T) (ρ R) (ρ le) (ρ n) (ρ q) (ρ p) := by
  unfold StrongAt
  pure_formula [pure_nodeAt, pure_commonAt, pure_normAbove]

private theorem strongAt_iff (hTV : T ∈ V) (hRV : R ∈ V) (hH : H ⊆ V)
    (htH : IsTransitiveClass H) (hYH : ∀ Y ∈ V, Y ⊆ T → Y ∈ H)
    (hIH : ∀ Y ∈ H, ∀ n : ℕ, HasInjectionIn V Y (zfNat n) → HasInjectionIn H Y (zfNat n))
    (hpH : p ∈ H) (hqH : q ∈ H) (hp : p ∈ conds V T R) (hq : q ∈ conds V T R) :
    StrongAt H ZFSet.omega T R (sysPoset hTV hRV).le (zfNat n) q p ↔ Strong T R n q p := by
  have hps := ((mem_conds hTV).mp hp).2
  have hqle : ZFSet.pair q p ∈ (sysPoset hTV hRV).le ↔ Below q p :=
    sysPoset_le.trans (and_iff_right hq) |>.trans (and_iff_right hp)
  unfold StrongAt Strong
  simp only [exists_mem_omega, forall_mem_omega, zfNat_mem_iff, zfNat_subset_iff, hqle,
    commonAt_iff htH hpH, commonAt_iff htH hqH,
    normAbove_iff hH htH hYH hIH hTV hpH, normAbove_iff hH htH hYH hIH hTV hqH,
    Nat.succ_le_iff]
  constructor
  · rintro ⟨k, hk, hle, hagree, hcommon, hnp, hnq⟩
    refine ⟨k, hk, hle, fun j hj E a ↦ ⟨fun hn ↦ ?_, fun hn ↦ ?_⟩, ?_, hnp, hnq⟩
    · have h := node_fields_mem htH hqH (show Nd q j E a from hn)
      exact (hagree j hj E h.1 a h.2).mp hn
    · have h := node_fields_mem htH hpH (show Nd p j E a from hn)
      exact (hagree j hj E h.1 a h.2).mpr hn
    · intro j x hall
      obtain ⟨E, a, hn⟩ := hps.exists_nd j
      exact hcommon j x (hps.sub hn (hall E a hn)) hall
  · rintro ⟨k, hk, hle, hagree, hcommon, hnp, hnq⟩
    exact ⟨k, hk, hle, fun j hj E _ a _ ↦ hagree j hj E a,
      fun j x _ ↦ hcommon j x, hnp, hnq⟩


private def OrderEntry (H : Set ZFSet.{u}) (W P T R le z : ZFSet.{u}) : Prop :=
  ∃ n ∈ W, ∃ v ∈ le, z = ZFSet.pair n v ∧ ∃ q ∈ P, ∃ p ∈ P,
    v = ZFSet.pair q p ∧ StrongAt H W T R le n q p

private theorem pure_orderEntry (w P T R le z : ℕ) : PureFormula.{u} fun H ρ ↦
    OrderEntry H (ρ w) (ρ P) (ρ T) (ρ R) (ρ le) (ρ z) := by
  unfold OrderEntry
  pure_formula [pure_strongAt]

private theorem orderEntry_iff (hTV : T ∈ V) (hRV : R ∈ V) (hH : H ⊆ V)
    (htH : IsTransitiveClass H) (hYH : ∀ Y ∈ V, Y ⊆ T → Y ∈ H)
    (hIH : ∀ Y ∈ H, ∀ n : ℕ, HasInjectionIn V Y (zfNat n) → HasInjectionIn H Y (zfNat n))
    (hP : conds V T R ∈ H) (z : ZFSet.{u}) :
    OrderEntry H ZFSet.omega (conds V T R) T R (sysPoset hTV hRV).le z ↔
      ∃ (n : ℕ) (q p : ZFSet.{u}), z = ZFSet.pair (zfNat n) (ZFSet.pair q p) ∧
        q ∈ conds V T R ∧ p ∈ conds V T R ∧ Strong T R n q p := by
  unfold OrderEntry
  rw [exists_mem_omega]
  constructor
  · rintro ⟨n, v, -, he, q, hq, p, hp, rfl, h⟩
    exact ⟨n, q, p, he, hq, hp,
      (strongAt_iff hTV hRV hH htH hYH hIH (htH hP hp) (htH hP hq) hp hq).mp h⟩
  · rintro ⟨n, q, p, rfl, hq, hp, h⟩
    obtain ⟨k, hk, hle, hagree, hcommon, hnp, hnq⟩ := h
    have hl : (sysPoset hTV hRV).Le q p := sysPoset_le.mpr ⟨hq, hp, hle⟩
    exact ⟨n, ZFSet.pair q p, hl, rfl, q, hq, p, hp, rfl,
      (strongAt_iff hTV hRV hH htH hYH hIH (htH hP hp) (htH hP hq) hp hq).mpr
        ⟨k, hk, hle, hagree, hcommon, hnp, hnq⟩⟩

end Formula

/-- The order on systems at each stage of the fusion, coded as a single set. -/
def partitionFusionOrder (hT : T ∈ V) (hR : R ∈ V) : ZFSet.{u} :=
  let Q := sysPoset hT hR
  ZFSet.sep (fun z ↦ ∃ (n : ℕ) (q p : ZFSet.{u}),
    z = ZFSet.pair (zfNat n) (ZFSet.pair q p) ∧
      q ∈ conds V T R ∧ p ∈ conds V T R ∧ Strong T R n q p) (ZFSet.prod ZFSet.omega Q.le)

/-- The order code belongs to the ground model. -/
theorem partitionFusionOrder_mem (hT : T ∈ V) (hR : R ∈ V) : partitionFusionOrder hT hR ∈ V := by
  let Q := sysPoset hT hR
  have hw : ZFSet.omega ∈ V := omega_mem
  have hd := (pure_orderEntry 1 2 3 4 5 0).toDefinable1 (M := V)
    [ZFSet.omega, Q.P, T, R, Q.le] (by simp [hw, Q.P_mem, hT, hR, Q.le_mem])
  unfold partitionFusionOrder
  refine sep_mem_of_definable (hd.of_iff fun ρ _ ↦ ?_) (prod_mem hw Q.le_mem)
  change OrderEntry V ZFSet.omega Q.P T R Q.le (ρ 0) ↔ _
  exact orderEntry_iff hT hR Set.Subset.rfl TransitiveModel.trans (fun _ hy _ ↦ hy)
    (fun _ _ _ h ↦ h) Q.P_mem (ρ 0)

/-- The pairs in the coded finite approximation orders. -/
theorem mem_partitionFusionOrder (hT : T ∈ V) (hR : R ∈ V) (n : ℕ) (q p : ZFSet.{u}) :
    ZFSet.pair (zfNat n) (ZFSet.pair q p) ∈ partitionFusionOrder hT hR ↔
      q ∈ conds V T R ∧ p ∈ conds V T R ∧ Strong T R n q p := by
  rw [partitionFusionOrder, ZFSet.mem_sep]
  constructor
  · intro h
    obtain ⟨n', q', p', heq, hq, hp, hs⟩ := h.2
    obtain ⟨hn, hpq⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact ⟨hq, hp, zfNat_injective hn ▸ hs⟩
  · rintro ⟨hq, hp, hs⟩
    obtain ⟨k, hk, hle, hagree, hcommon, hnp, hnq⟩ := hs
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, sysPoset_le.mpr ⟨hq, hp, hle⟩⟩,
      n, q, p, rfl, hq, hp, k, hk, hle, hagree, hcommon, hnp, hnq⟩

/-- The order code belongs to any elementary submodel containing its parameters. -/
theorem partitionFusionOrder_mem_model (hT : T ∈ V) (hR : R ∈ V) (hm : Model V θ N)
    (hP : (sysPoset hT hR).P ∈ N) (hle : (sysPoset hT hR).le ∈ N)
    (hTN : T ∈ N) (hRN : R ∈ N) : partitionFusionOrder hT hR ∈ N := by
  let Q := sysPoset hT hR
  let H := {z | z ∈ heredCardLtIn V θ}
  have hω := hm.omega_mem hP
  have ht := heredCardLtIn_isTransitive hm.mem hm.regular.1
  have htH : IsTransitiveClass H := fun _ _ ha hb ↦ ht _ ha hb
  have hHV : H ⊆ V := fun _ hx ↦ ((mem_heredCardLtIn hm.mem hm.regular.1).mp hx).1
  have hYH : ∀ Y ∈ V, Y ⊆ T → Y ∈ H := fun _ hY hYT ↦
    subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 hY (hm.hered hTN) hYT
  have hIH (Y : ZFSet.{u}) (hY : Y ∈ H) (n : ℕ) (h : HasInjectionIn V Y (zfNat n)) :
      HasInjectionIn H Y (zfNat n) := by
    obtain ⟨g, hg, hi⟩ := h
    have hn := htH (hm.hered hω) (zfNat_mem_omega n)
    have hprod := prod_mem_heredCardLtIn hm.mem hm.regular hm.omega hY hn
    exact ⟨g, subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 hg hprod hi.1.1, hi⟩
  have hA := hm.prod_mem hω hle
  have hsub : partitionFusionOrder hT hR ⊆ ZFSet.prod ZFSet.omega Q.le := by
    unfold partitionFusionOrder
    exact ZFSet.sep_subset
  have hDH := subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1
    (partitionFusionOrder_mem hT hR) (hm.hered hA) hsub
  let params := [ZFSet.omega, Q.P, T, R, Q.le]
  have hparams : ∀ x ∈ params, x ∈ N := by simp [params, hω, hP, hTN, hRN, hle, Q]
  have hρ := hm.envOfList_mem hparams ⟨Q.P, hP⟩
  obtain ⟨φ, hφ⟩ := pure_orderEntry.{u} 1 2 3 4 5 0
  refine elemSubmodel_sep_mem hm.elem.2.2 ht (φ := φ) hρ hA hDH hsub fun z hz ↦ ?_
  have hzH := htH (hm.hered hA) hz
  have hForm := hφ H htH (envCons z (envOfList params)) (fun i ↦ by
    cases i with
    | zero => exact hzH
    | succ i => exact hm.hered (hρ i))
  change Realize H φ (envCons z (envOfList params)) ↔
    OrderEntry H ZFSet.omega Q.P T R Q.le z at hForm
  rw [hForm, partitionFusionOrder, ZFSet.mem_sep, and_iff_right hz]
  exact (orderEntry_iff hT hR hHV htH hYH hIH (hm.hered hP) z).symm

/-- The forest order code is available in every elementary submodel containing the forcing. -/
theorem partitionFusionOrder_forest_mem_model (hm : Model V θ N) (hP : (forestPoset V).P ∈ N)
    (hle : (forestPoset V).le ∈ N) :
    partitionFusionOrder (forestNodes_mem (V := V)) forestOrder_mem ∈ N := by
  obtain ⟨hT, hR⟩ := forest_mem_of_conds_mem hm hP
  exact partitionFusionOrder_mem_model forestNodes_mem forestOrder_mem hm hP hle hT hR

assert_standard_axioms mem_partitionFusionOrder
assert_standard_axioms partitionFusionOrder_forest_mem_model

end TopologyByExample.Forcing.CompactLSpaces
