/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Selector
public import TopologyByExample.Forcing.Miller.ConeWidth
public import TopologyByExample.Forcing.Miller.Poset
public import TopologyByExample.Forcing.Sequence.Finite

/-!
# Choosing bounded width refinements at the children of a split

The index can be selected inside the model by testing both cone inclusion
and the bound on possible patterns at the corresponding child index.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace MillerApprox

variable {N : Set ZFSet.{u}} [TransitiveModel N]

variable {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {T s I E X D : ZFSet.{u}} {W : ℕ}

/-- A refinement of the specified child, named by an entry of E. -/
def RefinesChild (N : Set ZFSet.{u}) [TransitiveModel N] (E T s i c : ZFSet.{u}) : Prop :=
  ∃ V ∈ millerP N, ZFSet.pair c V ∈ E ∧ V ⊆ T ∧ ∃ v ∈ T,
    v = snoc s i ∧ ∀ t ∈ V, t ⊆ v ∨ v ⊆ t

theorem definable_refinesChild (he : E ∈ N) (ht : T ∈ N) (hs : s ∈ N) :
    Definable2 N (RefinesChild N E T s) :=
  DefinablePred.bex_const trans millerP_mem
    ((Delta0Pred.pair_mem_const trans nonempty he 2 0).toDefinable.and
      (((PureDelta0.subset 1 0).toDefinablePred.spec ht).and
        (DefinablePred.bex_const trans ht
          (((PureDelta0.isSnoc 0 3 1).toDefinablePred.spec hs).and
            (DefinablePred.ball trans 1 ((PureDelta0.subset 0 1).toDefinablePred.or
              (PureDelta0.subset 1 0).toDefinablePred))))))

/-- An internal choice of one index per child keeps the bound on
the width of the corresponding row. -/
theorem select_children (hT : IsMillerTree N T) (hs : s ∈ N) (hI : I ∈ N)
    (he : E ∈ N) (hE : ZFSet.IsFunc I X E) (hp : Definable3 N P)
    (hd : D ∈ N) (hdom : ∀ i ∈ D, i ∈ ZFSet.omega ∧ snoc s i ∈ T)
    (hw : ∀ i ∈ ZFSet.omega, snoc s i ∈ T → ∃ c ∈ I,
      (millerPoset N).Le (apply E c) (millerSubtree T (snoc s i)) ∧
      ∃ f : Fin W → ZFSet.{u}, ∀ y ∈ powersetIn N i, P i y c → ∃ j, f j = y) :
    ∃ H ∈ N, ZFSet.IsFunc D I H ∧ ∀ i ∈ D,
      (millerPoset N).Le (apply E (apply H i)) (millerSubtree T (snoc s i)) ∧
      ∃ f : Fin W → ZFSet.{u}, ∀ y ∈ powersetIn N ZFSet.omega,
        y ⊆ i → P i y (apply H i) → ∃ j, f j = y := by
  let Q (i c) := RefinesChild N E T s i c ∧ ∃ f : Fin W → ZFSet.{u},
    ∀ y ∈ powersetIn N ZFSet.omega, y ⊆ i → P i y c → ∃ j, f j = y
  have hq : Definable2 N Q := (definable_refinesChild he hT.1 hs).and (definable_width W hp)
  have hex : ∀ i ∈ D, ∃ c ∈ I, Q i c := by
    intro i hi
    obtain ⟨hiw, hchild⟩ := hdom i hi
    obtain ⟨c, hc, hl, f, hf⟩ := hw i hiw hchild
    obtain ⟨hv, -, hsub⟩ := millerPoset_le_iff.mp hl
    refine ⟨c, hc, ⟨_, mem_millerP.mpr hv,
      pair_apply_mem (isFunction_of_isFunc hE) ((dom_eq_of_isFunc hE).symm ▸ hc),
      fun _ hx ↦ (ZFSet.mem_sep.mp (hsub hx)).1, _, hchild, rfl,
      fun _ hx ↦ (ZFSet.mem_sep.mp (hsub hx)).2⟩, f, fun y hy hsi ↦ ?_⟩
    exact hf y ((mem_powersetIn (trans omega_mem hiw)).mpr
      ⟨((mem_powersetIn omega_mem).mp hy).1, hsi⟩)
  obtain ⟨H, hh, hH, hsel⟩ := exists_selector_of_definable hd hI hq hex
  refine ⟨H, hh, hH, fun i hi ↦ ?_⟩
  obtain ⟨⟨V, hv, hpair, hsub, _, -, rfl, hcmp⟩, hcov⟩ := hsel i hi
  refine ⟨?_, hcov⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hE) hpair]
  exact millerPoset_le_iff.mpr ⟨mem_millerP.mp hv, hT.subtree (hdom _ hi).2,
    fun t ht ↦ ZFSet.mem_sep.mpr ⟨hsub ht, hcmp _ ht⟩⟩

/-- Compose the selected indices with E on a smaller domain. -/
theorem child_trees {H J : ZFSet.{u}} (he : E ∈ N) (hE : ZFSet.IsFunc I X E)
    (hh : H ∈ N) (hH : ZFSet.IsFunc D I H) (hj : J ∈ N) (hsub : J ⊆ D) :
    ∃ F ∈ N, ZFSet.IsFunc J (ran E) F ∧ ∀ i ∈ J, apply F i = apply E (apply H i) := by
  let Q (i V) := ∃ c ∈ ran H, ZFSet.pair i c ∈ H ∧ ZFSet.pair c V ∈ E
  have hq : Definable2 N Q := DefinablePred.bex_const trans (ran_mem hh)
    ((Delta0Pred.pair_mem_const trans nonempty hh 1 0).toDefinable.and
      (Delta0Pred.pair_mem_const trans nonempty he 0 2).toDefinable)
  have hex : ∀ i ∈ J, ∃ V ∈ ran E, Q i V := by
    intro i hi
    have hc := apply_mem_codomain hH (hsub hi)
    have ph := pair_apply_mem (isFunction_of_isFunc hH) ((dom_eq_of_isFunc hH).symm ▸ hsub hi)
    have pe := pair_apply_mem (isFunction_of_isFunc hE) ((dom_eq_of_isFunc hE).symm ▸ hc)
    exact ⟨_, mem_ran.mpr ⟨_, pe⟩, _, mem_ran.mpr ⟨_, ph⟩, ph, pe⟩
  obtain ⟨F, hf, hF, hsel⟩ := exists_selector_of_definable hj (ran_mem he) hq hex
  refine ⟨F, hf, hF, fun i hi ↦ ?_⟩
  obtain ⟨c, -, ph, pe⟩ := hsel i hi
  rw [apply_eq_of_mem (isFunction_of_isFunc hH) ph, apply_eq_of_mem (isFunction_of_isFunc hE) pe]

end MillerApprox

end TopologyByExample.Forcing
