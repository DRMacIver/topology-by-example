/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
import TopologyByExample.Forcing.FilterMiller.Param
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Submodels.BoundedSeparation

/-!
# Isomorphic posets

Two posets of a model are copies of each other if an isomorphism between them belongs to the model.
Copies have the same generic extensions, and a copy of a proper poset is proper.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q Q' : ForcingPoset V} {e x x' y y' : ZFSet.{u}}

/-- The set `e` is an isomorphism in the model from `Q` to `Q'`. -/
structure Copy (Q Q' : ForcingPoset V) (e : ZFSet.{u}) : Prop where
  mem : e ∈ V
  func : ZFSet.IsFunc Q.P Q'.P e
  surj : ∀ y ∈ Q'.P, ∃ x, ZFSet.pair x y ∈ e
  inj : ∀ x x' y, ZFSet.pair x y ∈ e → ZFSet.pair x' y ∈ e → x = x'
  one : ZFSet.pair Q.one Q'.one ∈ e
  le : ∀ x x' y y', ZFSet.pair x y ∈ e → ZFSet.pair x' y' ∈ e → (Q.Le x x' ↔ Q'.Le y y')

namespace Copy

variable (h : Copy Q Q' e)
include h

/-- The members of the graph are pairs of conditions. -/
theorem mem_P (hxy : ZFSet.pair x y ∈ e) : x ∈ Q.P ∧ y ∈ Q'.P :=
  ZFSet.pair_mem_prod.mp (h.func.1 hxy)

/-- Every condition has an image. -/
theorem image (hx : x ∈ Q.P) : ∃ y, ZFSet.pair x y ∈ e := (h.func.2 x hx).exists

/-- The inverse isomorphism. -/
theorem symm : Copy Q' Q (invFunc Q.P Q'.P e) := by
  have hi {x y : ZFSet.{u}} : ZFSet.pair y x ∈ invFunc Q.P Q'.P e ↔ ZFSet.pair x y ∈ e :=
    pair_mem_invFunc.trans ⟨fun h ↦ h.2.2, fun h' ↦ ⟨(h.mem_P h').1, (h.mem_P h').2, h'⟩⟩
  refine ⟨invFunc_mem Q.P_mem Q'.P_mem h.mem, ⟨ZFSet.sep_subset, fun y hy ↦ ?_⟩, fun x hx ↦ ?_,
    fun y y' x hy hy' ↦ ?_, hi.mpr h.one, fun y y' x x' hy hy' ↦ (h.le _ _ _ _ (hi.mp hy)
      (hi.mp hy')).symm⟩
  · obtain ⟨x, hx⟩ := h.surj y hy
    exact ⟨x, hi.mpr hx, fun z hz ↦ h.inj _ _ _ (hi.mp hz) hx⟩
  · obtain ⟨y, hy⟩ := h.image hx
    exact ⟨y, hi.mpr hy⟩
  · exact (isFunction_of_isFunc h.func).2 _ _ _ (hi.mp hy) (hi.mp hy')

/-- A condition is related to its image. -/
theorem pair_apply (hx : x ∈ Q.P) : ZFSet.pair x (apply e x) ∈ e :=
  pair_apply_mem_of_isFunc h.func hx

/-- The isomorphism is a complete embedding. -/
def embedding : CompleteEmbedding Q Q' where
  fn := e
  fn_mem := h.mem
  isFunc := h.func
  map_one := apply_eq_of_mem (isFunction_of_isFunc h.func) h.one
  mono := fun _ h₁ _ h₂ ↦ (h.le _ _ _ _ (h.pair_apply h₁) (h.pair_apply h₂)).mp
  incompat := fun _ h₁ _ h₂ hi ⟨z, hz, hz₁, hz₂⟩ ↦ by
    obtain ⟨x, hx⟩ := h.surj z hz
    exact hi ⟨x, (h.mem_P hx).1, (h.le _ _ _ _ hx (h.pair_apply h₁)).mpr hz₁,
      (h.le _ _ _ _ hx (h.pair_apply h₂)).mpr hz₂⟩
  reduction := fun y hy ↦ by
    obtain ⟨x, hx⟩ := h.surj y hy
    refine ⟨x, (h.mem_P hx).1, fun x' hx' hl ↦ ?_⟩
    have hx' := h.pair_apply hx'
    exact ⟨_, (h.mem_P hx').2, .refl (h.mem_P hx').2, (h.le _ _ _ _ hx' hx).mp hl⟩

/-- **A copy of a proper poset is proper.** -/
theorem isProperIn (hQ : IsProperIn V Q) : IsProperIn V Q' := by
  have hpw := powersetIn_mem (M := V) Q.P_mem
  refine FilterMiller.isProperIn_of_param (c := ZFSet.pair e (ZFSet.pair (powersetIn V Q.P)
    (ZFSet.pair Q.P Q.le))) (pair_mem h.mem (pair_mem hpw (pair_mem Q.P_mem Q.le_mem)))
    fun θ N hm hP' _ hc p' hp' hpN' ↦ ?_
  have hproj {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ N) : x ∈ N ∧ y ∈ N :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  obtain ⟨he, hc⟩ := hproj hc
  obtain ⟨hw, hc⟩ := hproj hc
  obtain ⟨hP, hle⟩ := hproj hc
  have hfun := isFunction_of_isFunc h.func
  -- the isomorphism maps the submodel to itself
  have hback {y} (hy : y ∈ Q'.P) (hyN : y ∈ N) : ∃ x ∈ N, ZFSet.pair x y ∈ e := by
    obtain ⟨x, hx⟩ := h.surj y hy
    have hs := elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hP
      (PureDelta0.pair_mem 0 1 2) [y, e] (by simp [hyN, he])
      (P := fun x ↦ ZFSet.pair x y ∈ e) fun _ _ ↦ Iff.rfl
    obtain ⟨x, hxN, hx⟩ := hm.pick hs ⟨x, ZFSet.mem_sep.mpr ⟨(h.mem_P hx).1, hx⟩⟩
    exact ⟨x, hxN, (ZFSet.mem_sep.mp hx).2⟩
  have hforth {x y} (hxN : x ∈ N) (hxy : ZFSet.pair x y ∈ e) : y ∈ N := by
    obtain ⟨z, hzN, hz⟩ := hm.pick (hm.section_mem hP' he hxN)
      ⟨y, ZFSet.mem_sep.mpr ⟨(h.mem_P hxy).2, hxy⟩⟩
    exact hfun.2 _ _ _ (ZFSet.mem_sep.mp hz).2 hxy ▸ hzN
  obtain ⟨p, hpN, hpe⟩ := hback hp' hpN'
  obtain ⟨q, hq, hqp, -, hg⟩ := hQ θ hm.mem hm.regular hm.large (hm.elem.2.2.1 hw) N hm.elem hP
    hle p (h.mem_P hpe).1 hpN
  obtain ⟨q', hqe⟩ := h.image hq
  refine ⟨q', (h.mem_P hqe).2, (h.le _ _ _ _ hqe hpe).mp hqp, (h.mem_P hqe).2,
    fun D' hD' hs hd r' hr' ↦ ?_⟩
  have hD := elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hP
    (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)) [D', e] (by simp [hD', he])
    (P := fun x ↦ ∃ y ∈ D', ZFSet.pair x y ∈ e) fun _ _ ↦ Iff.rfl
  obtain ⟨r, hre⟩ := h.surj r' hr'.mem_left
  obtain ⟨a, ha, z, hz, hzr, hza⟩ := hg _ hD ZFSet.sep_subset (fun x hx ↦ by
    obtain ⟨y, hy⟩ := h.image hx
    obtain ⟨d, hd, hdy⟩ := hd y (h.mem_P hy).2
    obtain ⟨c, hc⟩ := h.surj d (hs hd)
    exact ⟨c, ZFSet.mem_sep.mpr ⟨(h.mem_P hc).1, d, hd, hc⟩, (h.le _ _ _ _ hc hy).mpr hdy⟩) r
      ((h.le _ _ _ _ hre hqe).mpr hr')
  obtain ⟨ha, haN⟩ := ZFSet.mem_inter.mp ha
  obtain ⟨-, d, hd, hda⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨z', hz'⟩ := h.image hz
  exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hforth haN hda⟩, z', (h.mem_P hz').2,
    (h.le _ _ _ _ hz' hre).mp hzr, (h.le _ _ _ _ hz' hda).mp hza⟩

end Copy

/-- **Copies have the same generic extensions.** -/
theorem Copy.exists_extend {M : CTM.{u}} {Q Q' : ForcingPoset M.carrier} (h : Copy Q Q' e)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q' G) :
    ∃ H, ∃ hH : IsGeneric Q H, M.extend Q hH = M.extend Q' hG := by
  have hH := h.embedding.preimage_isGeneric hG
  have he : h.symm.embedding.preimage (h.embedding.preimage G) = G := by
    ext y
    constructor
    · rintro ⟨hy, hx, hxG⟩
      obtain ⟨x, hxy⟩ := h.surj y hy
      have h₁ : apply (invFunc Q.P Q'.P e) y = x := apply_eq_of_mem
        (isFunction_of_isFunc h.symm.func) (pair_mem_invFunc.mpr
          ⟨(h.mem_P hxy).1, hy, hxy⟩)
      have h₂ : apply e x = y := apply_eq_of_mem (isFunction_of_isFunc h.func) hxy
      change apply e (apply (invFunc Q.P Q'.P e) y) ∈ G at hxG
      rwa [h₁, h₂] at hxG
    · intro hyG
      have hy := hG.subset hyG
      obtain ⟨x, hxy⟩ := h.surj y hy
      have h₁ : apply (invFunc Q.P Q'.P e) y = x := apply_eq_of_mem
        (isFunction_of_isFunc h.symm.func) (pair_mem_invFunc.mpr
          ⟨(h.mem_P hxy).1, hy, hxy⟩)
      have h₂ : apply e x = y := apply_eq_of_mem (isFunction_of_isFunc h.func) hxy
      refine ⟨hy, ?_⟩
      change apply (invFunc Q.P Q'.P e) y ∈ h.embedding.preimage G
      rw [h₁]
      refine ⟨(h.mem_P hxy).1, ?_⟩
      change apply e x ∈ G
      rwa [h₂]
  refine ⟨_, hH, ?_⟩
  have hs : (M.extend Q hH).carrier = (M.extend Q' hG).carrier := by
    refine Set.Subset.antisymm (h.embedding.genericExtension_subset G) ?_
    have := h.symm.embedding.genericExtension_subset (h.embedding.preimage G)
    rwa [he] at this
  revert hs
  generalize M.extend Q hH = A
  generalize M.extend Q' hG = B
  obtain ⟨A, hA, hA'⟩ := A
  obtain ⟨B, hB, hB'⟩ := B
  rintro (rfl : A = B)
  rfl

end TopologyByExample.Forcing.PartitionForcing.Different
