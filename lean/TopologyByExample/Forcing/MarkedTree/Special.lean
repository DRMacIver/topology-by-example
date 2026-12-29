/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Hull
public import TopologyByExample.Forcing.MarkedTree.Stages

/-!
# Isomorphic submodels with reflection

Apply the isomorphic submodel theorem to a table of reflecting hulls.
The isomorphism between the ambient submodels restricts to one between the
chosen hulls, with the same cut and fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {T : ZFSet.{u}}

private theorem cut {θ θ' K L h N N' : ZFSet.{u}}
    (H : IsoPair V θ' K L h) (hm : Model V θ N) (hm' : Model V θ N')
    (hn : N ∈ K) (he : apply h N = N') :
    N ⊆ K ∧ N' ⊆ L ∧ (∀ x ∈ K, x ∈ N ↔ apply h x ∈ N') ∧
      IsoPair V θ N N' (restrict h N) := by
  have hs := elemSubmodel_countable_subset H.mem H.regular H.omega H.left.2.2 hn hm.elem.2.1
  have hn' : N' ∈ L := he ▸ H.image hn
  have hs' := elemSubmodel_countable_subset H.mem H.regular H.omega H.right.2.2 hn' hm'.elem.2.1
  have ht (x : ZFSet.{u}) (hx : x ∈ K) : x ∈ N ↔ apply h x ∈ N' :=
    he ▸ H.iso.2 x hx N hn
  have hf := isFunction_of_isFunc H.iso.1.1.1
  have hd := dom_eq_of_isFunc H.iso.1.1.1
  have hg := isFunc_restrict_of_subset H.iso.1.1.1 hs
  have hr : ZFSet.IsFunc N N' (restrict h N) := by
    refine ⟨fun z hz ↦ ?_, hg.2⟩
    obtain ⟨hp, x, hx, y, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr
      ⟨hx, apply_eq_of_mem hf hp ▸ (ht x (hs hx)).mp hx⟩
  refine ⟨hs, hs', ht, hm.mem, hm.regular, hm.large, hm.elem, hm'.elem,
    restrict_mem H.map_mem hm.elem.1, ⟨⟨hr, ?_⟩, hr, ?_⟩, ?_⟩
  · intro a ha b hb c hc h₁ h₂
    exact H.iso.1.1.2 _ (hs ha) _ (hs hb) _ (hs' hc) (pair_mem_restrict.mp h₁).1
      (pair_mem_restrict.mp h₂).1
  · intro y hy
    obtain ⟨x, hx, rfl⟩ := H.preimage (hs' hy)
    have hxn := (ht _ hx).mpr hy
    exact ⟨x, hxn, pair_mem_restrict.mpr ⟨pair_apply_mem hf (hd.symm ▸ hx), hxn⟩⟩
  · intro x hx y hy
    rw [apply_restrict hf (hd.symm ▸ hs hx) hx, apply_restrict hf (hd.symm ▸ hs hy) hy]
    exact H.iso.2 _ (hs hx) _ (hs hy)

/-- Under CH the single labelling suffices for all the frames of an arbitrary
iteration of length `ω₂`. -/
theorem Abundant.hasSpecials (h : Abundant M.carrier T) (hT : T ∈ M.carrier)
    (hCH : CHIn M.carrier) (S : CSIterSpec M (aleph2In M.carrier)) :
    HasSpecials S T := by
  intro x hx
  let P := csIterPoset M S (ZFSet.mem_insert _ _)
  let κ := aleph2In M.carrier
  have hk : κ ∈ M.carrier := aleph2In_mem
  let A : Set ZFSet.{u} := {P.P, P.le, T, x}
  have hA : A.Finite := by simp [A]
  obtain ⟨a, ha, haf, hma⟩ := exists_isFiniteIn_of_finite (M := M.carrier) hA
    (by simp [A, P.P_mem, P.le_mem, hT, hx])
  have hc := isCountableIn_of_isFiniteIn ha haf
  let Y := insert κ (insert (powersetIn M.carrier P.P) a)
  have hY : Y ∈ M.carrier := insert_mem hk (insert_mem (powersetIn_mem P.P_mem) ha)
  obtain ⟨θ, hθ, hr, h1, hYH⟩ := exists_regular_uncountable_cardinal_with hY
  have ht := heredCardLtIn_isTransitive hθ hr.1
  have hs : Y ⊆ heredCardLtIn M.carrier θ := ht _ hYH
  have hκ : κ ⊆ heredCardLtIn M.carrier θ := ht _ (hs (ZFSet.mem_insert _ _))
  have haH : a ⊆ heredCardLtIn M.carrier θ := fun _ he ↦
    hs (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ he))
  have hpow := hs (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  obtain ⟨f, hf, hff, hfd, htab⟩ := h.table hT hθ hr h1 hκ ha haH hc
  obtain ⟨θ', K, L, g, i, j, F, hfK, hfL, hbound⟩ := exists_frame hCH S hf
  obtain ⟨hm, hi, hrel⟩ := htab i F.left
  obtain ⟨hm', hj, -⟩ := htab j F.right
  obtain ⟨hK, he⟩ := F.map_apply hff hfd hfK hfL
  obtain ⟨hs₁, hs₂, hmap, hiso⟩ := cut F.iso hm hm' hK he
  have hfix (z : ZFSet.{u}) (hz : z ∈ apply f i) (hz' : z ∈ apply f j) :
      apply (restrict g (apply f i)) z = z := by
    rw [apply_restrict (isFunction_of_isFunc F.iso.iso.1.1.1)
      ((dom_eq_of_isFunc F.iso.iso.1.1.1).symm ▸ hs₁ hz) hz]
    exact F.fix _ (hs₁ hz) (hs₂ hz')
  have hinit (z : ZFSet.{u}) : (z ∈ apply f i ∧ z ∈ i) ↔ (z ∈ apply f j ∧ z ∈ j) := by
    constructor
    · rintro ⟨hz, hzi⟩
      have hk := hs₁ hz
      obtain ⟨hl, hzj⟩ := (F.init z).mp ⟨hk, hzi⟩
      exact ⟨(F.fix z hk hl) ▸ (hmap z hk).mp hz, hzj⟩
    · rintro ⟨hz, hzj⟩
      have hl := hs₂ hz
      obtain ⟨hk, hzi⟩ := (F.init z).mpr ⟨hl, hzj⟩
      exact ⟨(hmap z hk).mpr (by rwa [F.fix z hk hl]), hzi⟩
  have h₁ (z) (hz : z ∈ A) := hi (ZFSet.mem_insert_of_mem _ ((hma z).mpr hz))
  have h₂ (z) (hz : z ∈ A) := hj (ZFSet.mem_insert_of_mem _ ((hma z).mpr hz))
  have hi' := hi (ZFSet.mem_insert _ _)
  have hj' := hj (ZFSet.mem_insert _ _)
  have hmove := (apply_restrict (isFunction_of_isFunc F.iso.iso.1.1.1)
    ((dom_eq_of_isFunc F.iso.iso.1.1.1).symm ▸ F.left_mem) hi').trans F.map
  refine ⟨θ, _, _, _, i, j, ⟨⟨hiso, hpow, h₁ P.P ?_, h₁ P.le ?_, h₂ P.P ?_, h₂ P.le ?_,
    hfix, hinit, F.left, F.right, F.lt, hi', hj', hmove⟩, hm.aleph1 hi', h₁ T ?_, hrel⟩,
    h₁ x ?_, h₂ x ?_, fun γ hγ ↦ hbound γ (hs₁ hγ)⟩ <;> simp [A]

end TopologyByExample.Forcing.MarkedTree
