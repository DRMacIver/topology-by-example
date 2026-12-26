/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.ChainCondition
public import TopologyByExample.Forcing.LadderRows.HeightModel
import TopologyByExample.Forcing.TreePoset.Iso
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Examples.PFADefs
import all TopologyByExample.Forcing.Examples.PFADefs
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Frames with height in a stationary set

Over a model of the continuum hypothesis there are frames of isomorphic submodels for an iteration
of length `ω₂` whose common height lies in a given stationary set. For each `ξ ∈ ω₂` choose a
submodel `C ξ` which contains `ξ` and has its height in the stationary set. Then take a pair of
isomorphic submodels of a larger `H(θ')` which contain the function `C`, with indices `i` and `j`,
and restrict the isomorphism to `C i`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel PPointLimit IndependentSplitting

/-- A function which chooses, for each `ξ` below `ω₂`, a submodel of `H(θ)` which contains `ξ` and
given parameters, with height in a stationary set. -/
theorem exists_height_models {V : Set ZFSet.{u}} [TransitiveModel V] {θ S T : ZFSet.{u}}
    (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ) (h1 : aleph1In V ∈ θ) (hS : S ∈ V)
    (hSH : S ⊆ heredCardLtIn V θ) (hc : IsCountableIn V S)
    (h2 : aleph2In V ⊆ heredCardLtIn V θ) (hT : IsStationaryIn V T) (hTV : T ∈ V) :
    ∃ C ∈ V, IsFunction C ∧ dom C = aleph2In V ∧ ∀ ξ ∈ aleph2In V, Model V θ (apply C ξ) ∧
      ξ ∈ apply C ξ ∧ S ⊆ apply C ξ ∧ Model.height V (apply C ξ) ∈ T := by
  let H := heredCardLtIn V θ
  have hHM : H ∈ V := heredCardLtIn_mem hθ
  have hwM : aleph1In V ∈ V := aleph1In_mem
  have h2M : aleph2In V ∈ V := aleph2In_mem
  obtain ⟨R, hR, hWO⟩ := exists_strictWellOrder_mem (M := V) hHM
  have hins {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In V) : insert ξ S ∈ V ∧ insert ξ S ⊆ H ∧
      IsCountableIn V (insert ξ S) :=
    ⟨insert_mem (trans h2M hξ) hS, fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim
      (fun h ↦ h ▸ h2 hξ) (hSH ·), isCountableIn_insert (trans h2M hξ) hS hc⟩
  have hX {ξ e : ZFSet.{u}} (hξ : ξ ∈ aleph2In V) (he : e ∈ aleph1In V) :
      e ∪ insert ξ S ∈ V ∧ e ∪ insert ξ S ⊆ H ∧ IsCountableIn V (e ∪ insert ξ S) := by
    obtain ⟨ha, hb, hc⟩ := hins hξ
    have heV := trans hwM he
    exact ⟨union_mem heV ha, fun y hy ↦ (ZFSet.mem_union.mp hy).elim
      (fun h ↦ ordinal_mem_heredCardLtIn hθ hr.1 (hr.1.1.isTransitive.mem_trans
        (mem_aleph1_trans h he) h1)) (hb ·),
      isCountableIn_union heV ha (isCountableIn_of_mem_aleph1In he) hc⟩
  have hdef := definable2_skolemHull hHM hR
  obtain ⟨C, hC, hCf, hCs⟩ := exists_selector_of_definable (M := V) h2M (powersetIn_mem hHM)
    (P := fun ξ K ↦ ∃ e ∈ aleph1In V, ∃ X ∈ V, (∀ z ∈ X, z ∈ e ∨ z = ξ ∨ z ∈ S) ∧
      (∀ z ∈ e, z ∈ X) ∧ ξ ∈ X ∧ (∀ z ∈ S, z ∈ X) ∧ K = skolemHull H R X ∧
      ∃ t ∈ T, ∀ α ∈ aleph1In V, α ∈ t ↔ α ∈ K) (by zfdef [hdef]) fun ξ hξ ↦ by
    obtain ⟨ha, hb, hc⟩ := hins hξ
    obtain ⟨e, he, h⟩ := exists_hull_height hθ hr h1 ha hb hc hT hR hWO
    obtain ⟨hXV, hXH, hXc⟩ := hX hξ he
    have hm := model_hull hθ hr h1 hR hWO hXV hXH hXc
    refine ⟨_, (mem_powersetIn hHM).mpr ⟨hm.elem.1, hm.elem.2.2.1⟩, e, he, _, hXV, fun z hz ↦ ?_,
      fun z hz ↦ ZFSet.mem_union.mpr (.inl hz), ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)),
      fun z hz ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert_of_mem _ hz)), rfl, _, h,
      fun α hα ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1, fun h ↦ ZFSet.mem_inter.mpr ⟨h, hα⟩⟩⟩
    exact (ZFSet.mem_union.mp hz).imp id ZFSet.mem_insert_iff.mp
  refine ⟨C, hC, isFunction_of_isFunc hCf, dom_eq_of_isFunc hCf, fun ξ hξ ↦ ?_⟩
  obtain ⟨e, he, X, -, h1', h2', h3', h4', hK, t, ht, htK⟩ := hCs ξ hξ
  obtain rfl : X = e ∪ insert ξ S := ZFSet.ext fun z ↦ by
    rw [ZFSet.mem_union, ZFSet.mem_insert_iff]
    exact ⟨h1' z, fun h ↦ h.elim (h2' z) fun h ↦ h.elim (fun h ↦ h ▸ h3') (h4' z)⟩
  obtain ⟨hXV, hXH, hXc⟩ := hX hξ he
  have hb : e ∪ insert ξ S ⊆ apply C ξ := hK ▸ skolemHull_subset_base hXH
  refine ⟨hK ▸ model_hull hθ hr h1 hR hWO hXV hXH hXc, hb h3', fun z hz ↦ hb (h4' z hz), ?_⟩
  convert ht using 1
  ext α
  rw [ZFSet.mem_inter]
  exact ⟨fun h ↦ (htK α h.2).mpr h.1, fun h ↦
    have hα := mem_aleph1_trans h (hT.1 ht)
    ⟨(htK α hα).mp h, hα⟩⟩

/-- **Frames with height in a stationary set.** Under the continuum hypothesis there are isomorphic
submodels containing a given iteration of length `ω₂` and a given parameter, whose height lies in a
given stationary set. -/
theorem exists_frame_height {M : CTM.{u}} (hCH : CHIn M.carrier)
    (spec : CSIterSpec M (aleph2In M.carrier)) {x T : ZFSet.{u}} (hx : x ∈ M.carrier)
    (hT : IsStationaryIn M.carrier T) (hTM : T ∈ M.carrier) :
    ∃ θ N₁ N₂ h i j, Frame spec θ N₁ N₂ h i j ∧ x ∈ N₁ ∧ x ∈ N₂ ∧
      (∀ γ ∈ N₁, γ ∈ aleph2In M.carrier → γ ∈ j) ∧ Model.height M.carrier N₁ ∈ T := by
  have := M.model
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  let P2 := csIterPoset M spec (ZFSet.mem_insert _ _)
  let Pow := powersetIn M.carrier P2.P
  let S₀ : ZFSet.{u} := {P2.P, P2.le, x}
  let S : ZFSet.{u} := {Pow, aleph2In M.carrier, S₀}
  have h₁ := upair_mem P2.le_mem hx
  have hS₀M : S₀ ∈ M.carrier := insert_mem P2.P_mem h₁
  have hSM : S ∈ M.carrier := insert_mem (powersetIn_mem P2.P_mem) (upair_mem h2M hS₀M)
  obtain ⟨θ, hθM, hθ, h1θ, hSH⟩ := exists_regular_uncountable_cardinal_with hSM
  have ht := heredCardLtIn_isTransitive hθM hθ.1
  have hS {y} (hy : y ∈ S) : y ∈ heredCardLtIn M.carrier θ := ht _ hSH hy
  have hc : IsCountableIn M.carrier S₀ :=
    isCountableIn_insert P2.P_mem h₁ (isCountableIn_upair P2.le_mem hx)
  obtain ⟨C, hC, hCf, hCd, hCs⟩ := exists_height_models hθM hθ h1θ hS₀M
    (ht _ (hS (by simp [S]))) hc (ht _ (hS (by simp [S]))) hT hTM
  have hS'M : ({C, aleph2In M.carrier} : ZFSet.{u}) ∈ M.carrier := upair_mem hC h2M
  have hC1 : ({C} : ZFSet.{u}) ∈ M.carrier := singleton_mem hC
  obtain ⟨θ', hθ'M, hθ', h1θ', hS'H⟩ := exists_regular_uncountable_cardinal_with hS'M
  have ht' := heredCardLtIn_isTransitive hθ'M hθ'.1
  have hS' {y} (hy : y ∈ ({C, aleph2In M.carrier} : ZFSet.{u})) :
      y ∈ heredCardLtIn M.carrier θ' := ht' _ hS'H hy
  obtain ⟨i, hi, j, hj, hij, N₁, -, N₂, -, h, hhM, hN₁, hN₂, hs₁, hs₂, hiN, hjN, hiso, hhi, hfix,
    hinit, hsub⟩ := exists_isomorphic_submodels_of_ch hCH hθ'M hC1
      (fun _ hy ↦ hS' (ZFSet.mem_singleton.mp hy ▸ ZFSet.mem_insert _ _))
      (isCountableIn_insert hC (empty_mem _) (hasInjectionIn_of_subset (empty_mem _)
        (ZFSet.empty_subset _))) ⟨C, ZFSet.mem_singleton.mpr rfl⟩
      (ht' _ (hS' (by simp)))
  have I : IsoPair M.carrier θ' N₁ N₂ h := ⟨hθ'M, hθ', h1θ', hN₁, hN₂, hhM, hiso⟩
  have hC₁ := hs₁ (ZFSet.mem_singleton.mpr rfl)
  have hC₂ := hs₂ (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨m₁, k₁, p₁, hT₁⟩ := hCs i hi
  obtain ⟨m₂, k₂, p₂, -⟩ := hCs j hj
  have hK : apply C i ∈ N₁ := elemSubmodel_apply_mem hθ'M hθ' hN₁.2.2 hC₁ hiN hCf (hCd ▸ hi)
  have hKe : apply h (apply C i) = apply C j := by
    have h' := (I.mem_iff (I.model₁.pair hiN hK) hC₁).mp (pair_apply_mem hCf (hCd ▸ hi))
    rw [I.map_pair hiN hK, hhi, hfix C hC₁ hC₂] at h'
    exact (apply_eq_of_mem hCf h').symm
  have hKs := I.model₁.countable_subset hK m₁.elem.2.1
  have him {y} : y ∈ apply C j ↔ ∃ z ∈ apply C i, apply h z = y :=
    hKe ▸ I.mem_image hK m₁.elem.2.1
  have hKs' : apply C j ⊆ N₂ := fun y hy ↦ by
    obtain ⟨z, hz, rfl⟩ := him.mp hy
    exact I.image (hKs hz)
  have hhf := isFunction_of_isFunc hiso.1.1.1
  have hga {z} (hz : z ∈ apply C i) : apply (restrict h (apply C i)) z = apply h z :=
    apply_restrict hhf ((dom_eq_of_isFunc hiso.1.1.1).symm ▸ hKs hz) hz
  have hgm {y z} : ZFSet.pair z y ∈ restrict h (apply C i) ↔ z ∈ apply C i ∧ apply h z = y := by
    rw [pair_mem_restrict, I.pair_mem_iff]
    exact ⟨fun h ↦ ⟨h.2, h.1.2⟩, fun h ↦ ⟨⟨hKs h.1, h.2⟩, h.1⟩⟩
  have hg : IsMemIso (apply C i) (apply C j) (restrict h (apply C i)) := by
    have hf : ZFSet.IsFunc (apply C i) (apply C j) (restrict h (apply C i)) := by
      refine ⟨fun p hp ↦ ?_, fun z hz ↦ ⟨_, hgm.mpr ⟨hz, rfl⟩, fun y hy ↦ (hgm.mp hy).2.symm⟩⟩
      obtain ⟨z, y, rfl⟩ := hhf.1 p (mem_restrict.mp hp).1
      obtain ⟨hz, rfl⟩ := hgm.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hz, him.mpr ⟨z, hz, rfl⟩⟩
    refine ⟨⟨⟨hf, ?_⟩, hf, fun y hy ↦ ?_⟩, fun x hx y hy ↦ ?_⟩
    · intro x hx y hy z _ hxz hyz
      exact I.inj (hKs hx) (hKs hy) ((hgm.mp hxz).2.trans (hgm.mp hyz).2.symm)
    · obtain ⟨z, hz, he⟩ := him.mp hy
      exact ⟨z, hz, hgm.mpr ⟨hz, he⟩⟩
    · rw [hga hx, hga hy]
      exact I.mem_iff (hKs hx) (hKs hy)
  have e1 : P2.P ∈ S₀ := ZFSet.mem_insert _ _
  have e2 : P2.le ∈ S₀ := ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
  have e3 : x ∈ S₀ := ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_singleton.mpr rfl))
  refine ⟨θ, apply C i, apply C j, restrict h (apply C i), i, j,
    ⟨⟨hθM, hθ, h1θ, m₁.elem, m₂.elem, restrict_mem hhM m₁.elem.1, hg⟩, hS (ZFSet.mem_insert _ _),
    p₁ e1, p₁ e2, p₂ e1, p₂ e2, fun z hz hz' ↦ (hga hz).trans (hfix z (hKs hz) (hKs' hz')),
    fun z ↦ ⟨fun ⟨hz, hzi⟩ ↦ ?_, fun ⟨hz, hzj⟩ ↦ ?_⟩, hi, hj, hij, k₁, k₂, (hga k₁).trans hhi⟩,
    p₁ e3, p₂ e3, fun γ hγ ↦ hsub γ (hKs hγ), hT₁⟩
  · obtain ⟨hz₂, hzj⟩ := (hinit z).mp ⟨hKs hz, hzi⟩
    exact ⟨him.mpr ⟨z, hz, hfix z (hKs hz) hz₂⟩, hzj⟩
  · obtain ⟨hz₁, hzi⟩ := (hinit z).mpr ⟨hKs' hz, hzj⟩
    refine ⟨(I.mem_iff hz₁ hK).mpr ?_, hzi⟩
    rwa [hKe, hfix z hz₁ (hKs' hz)]

end TopologyByExample.Forcing.ProperIteration
