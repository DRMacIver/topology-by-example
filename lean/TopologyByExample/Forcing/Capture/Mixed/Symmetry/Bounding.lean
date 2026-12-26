/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Source
import TopologyByExample.Forcing.Internal.CountableSubsets
import TopologyByExample.Forcing.Internal.ProjectionSize
import all TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Supports deciding the horizontal orders

Every horizontal condition at `j < ω₂` consists of two countable partial functions with values in
`ω₁ × ω₁` and `ω₁`. The preparation adds no countable sets, so these conditions belong to a set in
the ground model, which has size at most `ℵ₁` under CH.

It follows that there is one function `f : ω₂ → ω₂` in the ground model such that two generic
filters which agree on the conditions with support in `f j` give the same horizontal order at `j`
(`SourceData.exists_bound`).

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CapturePatterns CaptureHorizontal
open CaptureStages CaptureIteration CaptureIteration.Plan CaptureMixed CaptureJoint

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The set of all pairs consisting of a countable partial function from `j` to `ω₁ × ω₁` and one
from the odd indices below `j` to `ω₁`, together with the empty set. -/
def horPool (V : Set ZFSet.{u}) [TransitiveModel V] (j : ZFSet.{u}) : ZFSet.{u} :=
  insert ∅ (ZFSet.prod
    (ctbl V (ZFSet.prod j (ZFSet.prod (aleph1In V) (aleph1In V))))
    (ctbl V (ZFSet.prod (oddSet j) (aleph1In V))))

/-- The pool belongs to the model. -/
theorem horPool_mem {j : ZFSet.{u}} (hj : j ∈ V) : horPool V j ∈ V :=
  insert_mem (empty_mem _) (prod_mem
    (ctbl_mem (prod_mem hj (prod_mem aleph1In_mem aleph1In_mem)))
    (ctbl_mem (prod_mem (oddSet_mem hj) aleph1In_mem)))

/-- Under CH the pool below `j < ω₂` has size at most `ℵ₁`. -/
theorem horPool_small (hCH : CHIn V) {j : ZFSet.{u}} (hj : j ∈ aleph2In V) :
    HasInjectionIn V (horPool V j) (aleph1In V) := by
  have hjm := TransitiveModel.trans aleph2In_mem hj
  have h1 := aleph1In_mem (M := V)
  have h2 := prod_mem h1 h1
  have ho := oddSet_mem hjm
  have hjs : HasInjectionIn V j (aleph1In V) := hasInjectionIn_of_mem_cardSuccIn h1 hj
  have hos : HasInjectionIn V (oddSet j) (aleph1In V) :=
    hasInjectionIn_trans ho hjm h1 (hasInjectionIn_of_selector (P := fun y α ↦ y = oddIdx α)
      ho hjm (by zfdef [definable_oddIdx (V := V)])
      (fun y hy ↦ let ⟨α, hα, h⟩ := mem_oddSet.mp hy; ⟨α, hα, h.symm⟩)
      (fun _ _ _ h h' ↦ h.trans h'.symm)) hjs
  have hr := size_countable_subsets 0 hCH (prod_mem hjm h2) (size_product 1 hjm h2 hjs
    (size_product 1 h1 h1 (hasInjectionIn_refl h1) (hasInjectionIn_refl h1)))
  have hq := size_countable_subsets 0 hCH (prod_mem ho h1)
    (size_product 1 ho h1 hos (hasInjectionIn_refl h1))
  have he : horPool V j = {∅} ∪ ZFSet.prod _ _ := ZFSet.ext fun z ↦ by
    rw [horPool, ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton]
  rw [he]
  exact hasInjectionIn_union_of_card h1 isCardinalIn_aleph1In omega_subset_aleph1In
    (singleton_mem (empty_mem _))
    (prod_mem (ctbl_mem (prod_mem hjm h2)) (ctbl_mem (prod_mem ho h1)))
    (hasInjectionIn_trans (singleton_mem (empty_mem _)) omega_mem h1
      (isCountableIn_singleton (empty_mem _))
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
    (size_product 1 (ctbl_mem (prod_mem hjm h2)) (ctbl_mem (prod_mem ho h1)) hr hq)

/-- Every horizontal condition at `j < ω₂` belongs to the pool below `j`. -/
theorem horPoset_subset_horPool {hP : PowerBase M} (sd : SourceData hP) {G : Set ZFSet.{u}}
    (hg : IsGeneric (fullPrep M) G) {j : ZFSet.{u}} (hj : j ∈ aleph2In M.carrier)
    (hjδ : j ∈ (sd.chainAt hg).δ) :
    ((sd.chainAt hg).horPoset hjδ).P ⊆ horPool M.carrier j := by
  have hκ := aleph2In_mem (M := M.carrier)
  have hjm := TransitiveModel.trans hκ hj
  have h1 := aleph1In_mem (M := M.carrier)
  have hc := symPrep_closed (V := M.carrier) hκ
  have he : aleph1In (M.extend _ hg).carrier = aleph1In M.carrier :=
    countablyClosed_aleph1In_eq M _ hc hg
  let d := sd.chainAt hg
  intro x hx
  obtain ⟨r, hr, q, hq, rfl⟩ := CaptureJoint.mem_points.mp hx
  have hrv := (d.realIter hjδ).mem_iff.mp hr
  have hqp := d.S.mem_patterns.mp (System.mem_poset.mp hq).1
  have hrs : r ⊆ ZFSet.prod j (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :=
    fun z hz ↦ by
      obtain ⟨α, _, e, he', rfl⟩ := ZFSet.mem_prod.mp (hrv.sub hz)
      obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he'
      exact ZFSet.pair_mem_prod.mpr ⟨hrv.bound (mem_dom.mpr ⟨_, hz⟩),
        ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In hn, he ▸ hξ⟩⟩
  have hqs : q ⊆ ZFSet.prod (oddSet j) (aleph1In M.carrier) := fun z hz ↦ by
    obtain ⟨α, _, n, hn, rfl⟩ := ZFSet.mem_prod.mp (((mem_assignments d.κ_mem).mp hqp.1).2.1 hz)
    exact ZFSet.pair_mem_prod.mpr
      ⟨(System.mem_poset.mp hq).2 (mem_dom.mpr ⟨n, hz⟩), omega_subset_aleph1In hn⟩
  have hDr := prod_mem hjm (prod_mem h1 h1)
  have hDq := prod_mem (oddSet_mem hjm) h1
  obtain ⟨hrm, hrc⟩ := old_countable hc hg hDr hrv.mem hrs hrv.graph_countable
  obtain ⟨hqm, hqc⟩ := old_countable hc hg hDq (d.S.internal (System.mem_poset.mp hq).1) hqs
    (assignment_countable d.κ_mem hqp.1)
  unfold CaptureJoint.pack
  split_ifs
  · exact ZFSet.mem_insert _ _
  · exact ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr
      ⟨(mem_ctbl hDr).mpr ⟨hrm, hrs, hrc⟩, (mem_ctbl hDq).mpr ⟨hqm, hqs, hqc⟩⟩)

/-- One function in the ground model bounds, for every `j < ω₂`, the supports of the conditions
which decide the horizontal order at `j`. -/
theorem SourceData.exists_bound {hP : PowerBase M} (sd : SourceData hP) :
    ∃ f ∈ M.carrier, (aleph2In M.carrier).IsFunc (aleph2In M.carrier) f ∧
      ∀ j ∈ aleph2In M.carrier, ∀ G G' (hg : IsGeneric (fullPrep M) G)
        (hg' : IsGeneric (fullPrep M) G'),
        (∀ p ∈ (fullPrep M).P, symSupport p ⊆ apply f j → (p ∈ G ↔ p ∈ G')) →
        ∀ hj : j ∈ (sd.chainAt hg).δ, ∀ hj' : j ∈ (sd.chainAt hg').δ,
          ((sd.chainAt hg).horPoset hj).le = ((sd.chainAt hg').horPoset hj').le := by
  let R := fullPrep M
  have hκ := aleph2In_mem (M := M.carrier)
  obtain ⟨φ, hφ⟩ : Uniform.{u} fun V _ ρ ↦ ∃ j ∈ V, ∃ z ∈ V, ∃ P ∈ V, ∃ L ∈ V,
      ∃ o ∈ V, ρ 0 = ZFSet.pair j z ∧
        apply (ρ 1) j = ZFSet.pair P (ZFSet.pair L o) ∧ z ∈ L := by
    uform [CaptureFormula.Term.value]
  let F (j z p : ZFSet.{u}) : Prop :=
    Forces R φ p (envCons (check R.one (ZFSet.pair j z)) fun _ ↦ sd.E_name)
  have hF : Definable3 M.carrier F := by
    have h1 := definable_forces_cons M R φ (ν := fun _ ↦ sd.E_name) fun _ ↦ sd.E_mem
    have h : Definable3 M.carrier fun j z p ↦ ∃ y ∈ M.carrier, y = ZFSet.pair j z ∧
        ∃ c ∈ M.carrier, c = check R.one y ∧ Forces R φ p (envCons c fun _ ↦ sd.E_name) := by
      zfdef [h1, definable2_check R.one_mem]
    refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, hy, _, _, hc, h⟩ ↦ by subst hy hc; exact h, fun h ↦ ?_⟩
    have hy := pair_mem (hρ 0) (hρ 1)
    exact ⟨_, hy, rfl, _, check_mem R.one_mem hy, rfl, h⟩
  have hiff {H : Set ZFSet.{u}} (hh : IsGeneric R H) {j z : ZFSet.{u}}
      (hj : j ∈ aleph2In M.carrier) (hz : z ∈ M.carrier) (hjδ : j ∈ (sd.chainAt hh).δ) :
      z ∈ ((sd.chainAt hh).horPoset hjδ).le ↔ ∃ p ∈ H, F j z p := by
    let Q := (sd.chainAt hh).horPoset hjδ
    have hjm := TransitiveModel.trans hκ hj
    have hs := subset_genericExtension R hh.one_mem
    have hy := pair_mem hjm hz
    have hE : apply (val H sd.E_name) j = record Q := by
      rw [← (sd.chain hh).horizontal]
      exact (sd.toSource.layout hh).read hjδ
    have hEm : val H sd.E_name ∈ (M.extend R hh).carrier := ⟨_, sd.E_mem, sd.E_isName, rfl⟩
    have ht := truth_lemma hh φ (ρ := envCons (check R.one (ZFSet.pair j z)) fun _ ↦ sd.E_name)
      (by rintro (_ | i); exacts [check_mem R.one_mem hy, sd.E_mem])
      (by rintro (_ | i); exacts [isName_check R.one_mem_P _, sd.E_isName])
    rw [show val H ∘ envCons (check R.one (ZFSet.pair j z)) (fun _ ↦ sd.E_name) =
        envCons (ZFSet.pair j z) fun _ ↦ val H sd.E_name from funext fun i ↦ by
          rcases i with _ | i <;> [exact val_check hh.one_mem _; rfl]] at ht
    rw [← ht]
    refine Iff.trans ?_ (hφ (M.extend R hh).carrier
      (envCons (ZFSet.pair j z) fun _ ↦ val H sd.E_name)
      (by rintro (_ | i); exacts [hs hy, hEm])).symm
    simp only [envCons_zero, envCons_succ]
    constructor
    · exact fun h ↦
        ⟨j, hs hjm, z, hs hz, Q.P, Q.P_mem, Q.le, Q.le_mem, Q.one, Q.one_mem, rfl, hE, h⟩
    · rintro ⟨_, _, _, _, P, _, L, _, o, _, he, hr, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [← (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hE.symm.trans hr)).2).1] at h
  have hle {H : Set ZFSet.{u}} (hh : IsGeneric R H) {j : ZFSet.{u}} (hj : j ∈ aleph2In M.carrier)
      (hjδ : j ∈ (sd.chainAt hh).δ) : ((sd.chainAt hh).horPoset hjδ).le ⊆
        ZFSet.prod (horPool M.carrier j) (horPool M.carrier j) := fun z hz ↦ by
    have h := horPoset_subset_horPool sd hh hj hjδ
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (((sd.chainAt hh).horPoset hjδ).le_subset hz)
    exact ZFSet.pair_mem_prod.mpr ⟨h hx, h hy⟩
  have hU {j : ZFSet.{u}} (hj : j ∈ aleph2In M.carrier) :
      ZFSet.prod (horPool M.carrier j) (horPool M.carrier j) ∈ M.carrier :=
    have h := horPool_mem (TransitiveModel.trans hκ hj); prod_mem h h
  obtain ⟨f, hf, hfun, h⟩ := exists_bound_fn hP.ch hF fun j hj ↦ by
    have hm := horPool_mem (TransitiveModel.trans hκ hj)
    have hs := horPool_small hP.ch hj
    refine ⟨_, hU hj, size_product 1 hm hm hs hs, fun z hz p hp h ↦ ?_⟩
    obtain ⟨H, hh, hpH⟩ := exists_generic M R hp
    have hjδ := sd.toSource.index hh hj
    exact hle hh hj hjδ ((hiff hh hj hz hjδ).mpr ⟨p, hpH, h⟩)
  refine ⟨f, hf, hfun, fun j hj G G' hg hg' ha hjδ hjδ' ↦ ZFSet.ext fun z ↦ ?_⟩
  by_cases hz : z ∈ M.carrier
  swap
  · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hU hj) (hle hg hj hjδ h))).elim,
      fun h ↦ (hz (TransitiveModel.trans (hU hj) (hle hg' hj hjδ' h))).elim⟩
  have hP := R.P_mem
  have hL := R.le_mem
  have hfj := apply_mem hf (TransitiveModel.trans hκ hj)
  have hjm := TransitiveModel.trans hκ hj
  obtain ⟨q, hqG, ⟨s, -, rfl, hs⟩, hd⟩ := exists_mem_of_predense hg
    (D := fun q ↦ (∃ s ∈ M.carrier, s = symSupport q ∧ s ⊆ apply f j) ∧ Settles R (F j z) q)
    (by unfold Settles ForcingPoset.Le; zfdef [hF, definable_symSupport (V := M.carrier)])
    fun p hp ↦ let ⟨q, hq, hpq, hs, hd⟩ := h j hj z hz p hp
      ⟨q, hq, hpq, ⟨_, symSupport_mem (TransitiveModel.trans hP hq), rfl, hs⟩, hd⟩
  have key {H : Set ZFSet.{u}} (hh : IsGeneric R H) (hqH : q ∈ H) :
      (∃ p ∈ H, F j z p) ↔ F j z q := by
    refine ⟨fun ⟨p, hp, h⟩ ↦ hd.elim id fun hn ↦ ?_, fun h ↦ ⟨q, hqH, h⟩⟩
    obtain ⟨w, hw, hwq, hwp⟩ := hh.directed hqH hp
    exact (hn w (hh.subset hw) hwq (Forces.mono h hwp)).elim
  rw [hiff hg hj hz, hiff hg' hj hz, key hg hqG, key hg' ((ha q (hg.subset hqG) hs).mp hqG)]

end TopologyByExample.Forcing.CaptureSymmetry
