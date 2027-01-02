/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductCut
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductRows
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Separation at the cuts of the open splitting iteration

A limit ordinal without countable cofinal sequences in a transitive model has a cofinal sequence of
regular uncountable length. Hence the quotient of the iteration at such a stage has the Knaster
property for sequences indexed by the stage, and no real of the final model separates cofinally
many old infinite subsets of the rows on both sides.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel FSFrame OpenSplit CaptureCuts CaptureMixed

section

variable {V : Set ZFSet.{u}} [TransitiveModel V] {δ κ : ZFSet.{u}}

/-- In the model, the ordinal is a limit without countable cofinal sequences. -/
structure LongCut (V : Set ZFSet.{u}) (δ : ZFSet.{u}) : Prop where
  ord : ZFSet.IsOrdinal δ
  nonempty : ∃ i, i ∈ δ
  limit : ∀ i ∈ δ, ∃ j ∈ δ, i ∈ j
  long : ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega δ f → ∃ x ∈ δ, ∀ n ∈ ZFSet.omega, apply f n ∈ x

/-- **A cofinal sequence of regular uncountable length.** -/
theorem LongCut.exists_cofinal (h : LongCut V δ) (hδ : δ ∈ V) :
    ∃ κ ∈ V, IsRegularUncountableIn V κ ∧ ∃ d ∈ V, ZFSet.IsFunc κ δ d ∧
      (∀ i ∈ κ, ∀ j ∈ κ, i ∈ j → apply d i ⊆ apply d j) ∧ ∀ i ∈ δ, ∃ j ∈ κ, i ∈ apply d j := by
  have ho := h.ord
  obtain ⟨x₀, hx₀⟩ := h.nonempty
  have hx₀m := trans hδ hx₀
  let A : Set ZFSet.{u} := {θ | θ ∈ V ∧ ZFSet.IsOrdinal θ ∧
    ∃ f ∈ V, ZFSet.IsFunc θ δ f ∧ ∀ x ∈ δ, ∃ i ∈ θ, apply f i ∉ x}
  obtain ⟨κ, ⟨hκ, hκo, f, hf, hff, hfu⟩, hmin⟩ := ZFSet.mem_wf.has_min A ⟨δ, hδ, ho,
    idFunc δ, idFunc_mem hδ, (isBijection_idFunc δ).1.1, fun x hx ↦
      ⟨x, hx, by rw [apply_idFunc hx]; exact ZFSet.mem_irrefl _⟩⟩
  -- shorter sequences are bounded
  have small {β e : ZFSet.{u}} (hβ : β ∈ κ) (he : e ∈ V) (hef : ZFSet.IsFunc β δ e) :
      ∃ x ∈ δ, ∀ i ∈ β, apply e i ∈ x := by
    by_contra! hn
    exact hmin β ⟨trans hκ hβ, hκo.mem hβ, e, he, hef, hn⟩ hβ
  have ge {x y : ZFSet.{u}} (hx : x ∈ δ) (hy : y ∈ δ) (hxy : y ∉ x) : x ⊆ y := by
    rcases (ho.mem hx).mem_trichotomous (ho.mem hy) with h | rfl | h
    exacts [(ho.mem hy).isTransitive _ h, subset_rfl, (hxy h).elim]
  have ge' {x y : ZFSet.{u}} (hx : x ∈ δ) (hy : y ∈ δ) (hxy : y ∉ x) {z : ZFSet.{u}}
      (hz : y ∈ z) (hzδ : z ∈ δ) : x ∈ z := by
    rcases (ho.mem hx).mem_trichotomous (ho.mem hy) with h | rfl | h
    exacts [(ho.mem hzδ).mem_trans h hz, hz, (hxy h).elim]
  have bound (i) (hi : i ∈ κ) : ∃ x ∈ δ, ∀ j ∈ insert i i, apply f j ∈ x := by
    obtain ⟨x, hx, hxi⟩ := small hi (restrict_mem hf (trans hκ hi))
      (isFunc_restrict_of_subset hff (hκo.isTransitive _ hi))
    obtain ⟨y, hy, hxy⟩ := h.limit x hx
    have hfi := apply_mem_codomain hff hi
    obtain ⟨z, hz, hfz⟩ := h.limit _ hfi
    have key {w : ZFSet.{u}} (hw : w ∈ δ) (h1 : x ⊆ w) (h2 : apply f i ∈ w) :
        ∃ x ∈ δ, ∀ j ∈ insert i i, apply f j ∈ x := by
      refine ⟨w, hw, fun j hj ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.1 hj with rfl | hj
      · exact h2
      · have := hxi j hj
        rw [apply_restrict (isFunction_of_isFunc hff)
          ((dom_eq_of_isFunc hff).symm ▸ hκo.isTransitive _ hi hj) hj] at this
        exact h1 this
    by_cases hc : apply f i ∈ y
    · exact key hy ((ho.mem hy).isTransitive _ hxy) hc
    · exact key hz (fun w hw ↦ (ho.mem hz).mem_trans (ge hy hfi hc
        ((ho.mem hy).mem_trans hw hxy)) hfz) hfz
  let R (i x : ZFSet.{u}) := (∀ j ∈ insert i i, apply f j ∈ x) ∧
    ∀ y ∈ x, ¬ ∀ j ∈ insert i i, apply f j ∈ y
  obtain ⟨d, hd, hdf, hdR⟩ := exists_selector_of_definable hκ hδ (P := R) (by unfold R; zfdef)
    fun i hi ↦ by
      obtain ⟨x, ⟨hx, hxi⟩, hm⟩ := ZFSet.mem_wf.has_min
        {x | x ∈ δ ∧ ∀ j ∈ insert i i, apply f j ∈ x} (bound i hi)
      exact ⟨x, hx, hxi, fun y hy h ↦ hm y ⟨ho.isTransitive _ hx hy, h⟩ hy⟩
  have hdm (i) (hi : i ∈ κ) (j) (hj : j ∈ κ) (hij : i ∈ j) : apply d i ⊆ apply d j := by
    refine ge (apply_mem_codomain hdf hi) (apply_mem_codomain hdf hj) fun hji ↦
      (hdR i hi).2 _ hji fun k hk ↦ (hdR j hj).1 k (ZFSet.mem_insert_of_mem _ ?_)
    rcases ZFSet.mem_insert_iff.1 hk with rfl | hk
    · exact hij
    · exact (hκo.mem hj).mem_trans hk hij
  have hdc (x) (hx : x ∈ δ) : ∃ j ∈ κ, x ∈ apply d j := by
    obtain ⟨i, hi, hxi⟩ := hfu x hx
    exact ⟨i, hi, ge' hx (apply_mem_codomain hff hi) hxi ((hdR i hi).1 i (ZFSet.mem_insert _ _))
      (apply_mem_codomain hdf hi)⟩
  -- a function from a set which covers `κ` gives an unbounded sequence
  have cover {β e : ZFSet.{u}} (he : e ∈ V) (hβ : β ∈ V) (hef : ZFSet.IsFunc κ β e)
      (hei : ∀ i ∈ κ, ∀ j ∈ κ, apply e i = apply e j → i = j) :
      ∃ k ∈ V, ZFSet.IsFunc β δ k ∧ ∀ i ∈ κ, apply k (apply e i) = apply f i := by
    obtain ⟨k, hk, hkf, hkR⟩ := exists_selector_of_definable hβ hδ
      (P := fun b x ↦ ∀ i ∈ κ, apply e i = b → x = apply f i) (by zfdef) fun b _ ↦ by
        by_cases hb : ∃ i ∈ κ, apply e i = b
        · obtain ⟨i, hi, rfl⟩ := hb
          exact ⟨_, apply_mem_codomain hff hi, fun j hj hij ↦ by rw [hei j hj i hi hij]⟩
        · exact ⟨x₀, hx₀, fun i hi hib ↦ (hb ⟨i, hi, hib⟩).elim⟩
    exact ⟨k, hk, hkf, fun i hi ↦ hkR _ (apply_mem_codomain hef hi) i hi rfl⟩
  have hωκ : ZFSet.omega ∈ κ := by
    by_contra hn
    have hs : κ ⊆ ZFSet.omega := by
      rcases hκo.mem_trichotomous isOrdinal_omega with h | rfl | h
      exacts [isOrdinal_omega.isTransitive _ h, subset_rfl, (hn h).elim]
    obtain ⟨k, hk, hkf, hke⟩ := cover (idFunc_mem hκ) omega_mem
      (isFunc_mono_right (isBijection_idFunc κ).1.1 hs) fun i hi j hj hij ↦ by
        rwa [apply_idFunc hi, apply_idFunc hj] at hij
    obtain ⟨x, hx, hb⟩ := h.long k hk hkf
    obtain ⟨i, hi, hix⟩ := hfu x hx
    have h := hb i (hs hi)
    have he := hke i hi
    rw [apply_idFunc hi] at he
    exact hix (he ▸ h)
  refine ⟨κ, hκ, ⟨⟨⟨hκo, fun β hβ ⟨e, he, hei⟩ ↦ ?_⟩, hκo.isTransitive _ hωκ,
    fun α hα k hk hkf ↦ ?_⟩, hωκ⟩, d, hd, hdf, hdm, hdc⟩
  · obtain ⟨k, hk, hkf, hke⟩ := cover he (trans hκ hβ) hei.1 fun i hi j hj ↦ hei.apply_inj hi hj
    obtain ⟨x, hx, hb⟩ := small hβ hk hkf
    obtain ⟨i, hi, hix⟩ := hfu x hx
    exact hix (hke i hi ▸ hb _ (apply_mem_codomain hei.1 hi))
  · by_contra! hn
    obtain ⟨e, he, hef, hee⟩ := exists_selector_of_definable (trans hκ hα) hδ
      (P := fun i x ↦ x = apply d (apply k i)) (by zfdef) fun i hi ↦
        ⟨_, apply_mem_codomain hdf (apply_mem_codomain hkf hi), rfl⟩
    obtain ⟨x, hx, hb⟩ := small hα he hef
    obtain ⟨j, hj, hxj⟩ := hdc x hx
    obtain ⟨i, hi, hij⟩ := hn j hj
    have hki := apply_mem_codomain hkf hi
    have hs : apply d j ⊆ apply d (apply k i) := by
      rcases (hκo.mem hj).mem_trichotomous (hκo.mem hki) with h | h | h
      exacts [hdm j hj _ hki h, h ▸ subset_rfl, (hij h).elim]
    have h1 := hb i hi
    rw [hee i hi] at h1
    exact ZFSet.mem_asymm h1 (hs hxj)

/-- The Knaster property passes along weakly increasing cofinal sequences. -/
theorem reindex {P : ForcingPoset V} (hk : CofinalKnaster P κ) (hκ : κ ∈ V) {d : ZFSet.{u}}
    (hδ : δ ∈ V) (hd : d ∈ V) (hdf : ZFSet.IsFunc κ δ d)
    (hm : ∀ i ∈ κ, ∀ j ∈ κ, i ∈ j → apply d i ⊆ apply d j)
    (hu : ∀ i ∈ δ, ∃ j ∈ κ, i ∈ apply d j) : CofinalKnaster P δ := by
  intro f hf hff
  obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable hκ P.P_mem
    (P := fun i p ↦ p = apply f (apply d i)) (by zfdef) fun i hi ↦
      ⟨_, apply_mem_codomain hff (apply_mem_codomain hdf hi), rfl⟩
  obtain ⟨B, hB, hbs, hbu, hc⟩ := hk g hg hgf
  refine ⟨ZFSet.sep (fun i ↦ ∃ j ∈ B, i = apply d j) δ, sep_mem_of_definable (by zfdef) hδ,
    ZFSet.sep_subset, fun i hi ↦ ?_, fun i hi j hj ↦ ?_⟩
  · obtain ⟨j, hj, hij⟩ := hu i hi
    obtain ⟨k, hk, hjk⟩ := hbu j hj
    exact ⟨_, ZFSet.mem_sep.2 ⟨apply_mem_codomain hdf (hbs hk), k, hk, rfl⟩,
      hm j hj k (hbs hk) hjk hij⟩
  · obtain ⟨-, a, ha, rfl⟩ := ZFSet.mem_sep.1 hi
    obtain ⟨-, b, hb, rfl⟩ := ZFSet.mem_sep.1 hj
    rw [← he a (hbs ha), ← he b (hbs hb)]
    exact hc a ha b hb

end

namespace Run

variable {M : CTM.{u}} {ν R δ : ZFSet.{u}} (S : Run M ν R)

/-- The final model. -/
abbrev F : CTM.{u} := S.N (ZFSet.mem_insert ν ν)

/-- **Separation at a cut.** -/
theorem separation {C : ZFSet.{u}} (H : GroundColours S.I S.mem S.func C) (hδ : δ ∈ insert ν ν)
    (hc : LongCut (S.N hδ).carrier δ) {T A : ZFSet.{u}} (hT : T ∈ (S.N hδ).carrier)
    (ht : DecidesAt (S.N hδ).carrier δ T) (hA : A ∈ S.F.carrier)
    (hl : CofinalOld (S.N hδ).carrier δ T A) :
    ¬ CofinalOld (S.N hδ).carrier δ T (ZFSet.omega \ A) := by
  have hδm : δ ∈ (S.N hδ).carrier := S.base hδ (S.I.stage_mem hδ)
  obtain ⟨κ, hκ, hr, d, hd, hdf, hdm, hdc⟩ := hc.exists_cofinal hδm
  have hν := ZFSet.mem_insert ν ν
  have hK := S.res_generic hδ
  have hG := S.res_generic hν
  obtain ⟨L, hL⟩ := finiteLabels_quotient H hν hδ (S.sub hδ) hK
  have hk := reindex (hL.knaster hκ hr) hκ hδm hd hdf hdm hdc
  have hq : IsGeneric (quotient (cut (hb := S.mem) (hbf := S.func) hν hδ (S.sub hδ)) hK)
      (S.I.res S.G ν) := by
    refine ((cut hν hδ (S.sub hδ)).inclusion.quotient_generic_iff hK).2 ⟨hG, ?_⟩
    exact ((cut hν hδ (S.sub hδ)).part_eq _).symm.trans
      ((part_eq_res (I := S.I) hδ).trans (S.I.res_res hδ hν (S.sub hδ) S.G))
  refine no_separation hδm hc.ord hT ht hk hq ?_ hl
  have he := extend_quotient (cut (hb := S.mem) (hbf := S.func) hν hδ (S.sub hδ)) hK hq hG
  exact (congrArg CTM.carrier he).symm ▸ hA

end Run

end TopologyByExample.Forcing.ProductModel
