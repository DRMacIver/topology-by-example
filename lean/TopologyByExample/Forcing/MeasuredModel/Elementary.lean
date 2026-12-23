/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.Limit
public import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.TreePoset.Model
import TopologyByExample.Forcing.Proper.CountableGeneric
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# Elementary submodels with a generic condition in the generic set

Let `G` be a generic set for a proper poset. For finitely many members of the ground model there is
a countable elementary submodel with these members such that some condition in `G` is generic for
the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionTight PartitionForcing RandomGuess

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {N q r : ZFSet.{u}}

/-- Stronger conditions are generic, too. -/
theorem isNGenericIn_mono (h : IsNGenericIn M.carrier P N q) (hr : P.Le r q) :
    IsNGenericIn M.carrier P N r :=
  ⟨hr.mem_left, fun D hD hs hd v hv ↦ h.2 D hD hs hd v (hv.trans hr)⟩

/-- The set `X` consists of `p` and the elements of `a`. -/
private def IsInsert (p a X : ZFSet.{u}) : Prop :=
  p ∈ X ∧ (∀ y ∈ a, y ∈ X) ∧ ∀ y ∈ X, y = p ∨ y ∈ a

private theorem isInsert_iff {p a X : ZFSet.{u}} : IsInsert p a X ↔ X = insert p a := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    ext y
    rw [ZFSet.mem_insert_iff]
    exact ⟨h3 y, fun h ↦ h.elim (fun h ↦ h ▸ h1) (h2 y)⟩
  · rintro rfl
    exact ⟨ZFSet.mem_insert _ _, fun y ↦ ZFSet.mem_insert_of_mem _, fun y ↦ ZFSet.mem_insert_iff.mp⟩

/-- **Elementary submodels with a generic condition in the generic set.** -/
theorem exists_model_generic (hP : IsProperIn M.carrier P) (hG : IsGeneric P G)
    {xs : List ZFSet.{u}} (hxs : ∀ x ∈ xs, x ∈ M.carrier) :
    ∃ θ N, Model M.carrier θ N ∧ (∀ x ∈ xs, x ∈ N ∧ x ∈ heredCardLtIn M.carrier θ) ∧ Has N P ∧
      ∃ q ∈ G, IsNGenericIn M.carrier P N q := by
  have hPM := P.P_mem
  have hLM := P.le_mem
  obtain ⟨a, ha, haf, hae⟩ := CohenSymmetry.realise_finite (M := M.carrier)
    (s := {x | x ∈ P.P :: P.le :: powersetIn M.carrier P.P :: xs})
    (List.finite_toSet _) fun y hy ↦ by
      simp only [Set.mem_ofPred_eq, List.mem_cons] at hy
      rcases hy with rfl | rfl | rfl | hy
      exacts [hPM, hLM, powersetIn_mem hPM, hxs y hy]
  obtain ⟨θ, hθ, hθr, hθ1, haH⟩ := exists_regular_uncountable_cardinal_with ha
  let H := heredCardLtIn M.carrier θ
  have hHM : H ∈ M.carrier := heredCardLtIn_mem hθ
  have hHt : ZFSet.IsTransitive H := heredCardLtIn_isTransitive hθ hθr.1
  obtain ⟨R, hR, hWO⟩ := exists_strictWellOrder_mem (M := M.carrier) hHM
  let Nm (p : ZFSet.{u}) : ZFSet.{u} := skolemHull H R (insert p a)
  have hin {y : ZFSet.{u}} (hy : y ∈ P.P :: P.le :: powersetIn M.carrier P.P :: xs) : y ∈ a :=
    (hae y).mpr hy
  have hPH : P.P ∈ H := hHt.mem_trans (hin (by simp)) haH
  have hNm {p : ZFSet.{u}} (hp : p ∈ P.P) : Model M.carrier θ (Nm p) ∧ insert p a ⊆ Nm p := by
    have hpM := trans hPM hp
    have hX : insert p a ∈ M.carrier := insert_mem hpM ha
    have hXH : insert p a ⊆ H := fun y hy ↦ by
      rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
      exacts [hHt.mem_trans hp hPH, hHt.mem_trans hy haH]
    have hXc : IsCountableIn M.carrier (insert p a) :=
      isCountableIn_insert hpM ha (isCountableIn_of_isFiniteIn ha haf)
    exact ⟨⟨hθ, hθr, hθ1, skolemHull_mem_general hHM hR hX,
      isCountableIn_skolemHull hHM hR hX hXH hWO hXc,
      skolemHull_subset_ambient, fun φ ρ hρ ↦ skolemHull_realize_iff hWO φ ρ hρ⟩,
      skolemHull_subset_base hXH⟩
  have hmem {p y : ZFSet.{u}} (hp : p ∈ P.P)
      (hy : y ∈ P.P :: P.le :: powersetIn M.carrier P.P :: xs) : y ∈ Nm p :=
    (hNm hp).2 (ZFSet.mem_insert_of_mem _ (hin hy))
  have hdS := definable2_skolemHull hHM hR
  have hdN := definable2_isNGenericIn P
  let D := ZFSet.sep (fun r ↦ ∃ p ∈ P.P, ∃ X ∈ M.carrier, IsInsert p a X ∧
    ∃ N ∈ M.carrier, N = skolemHull H R X ∧ IsNGenericIn M.carrier P N r) P.P
  have hD : D ∈ M.carrier := sep_mem_of_definable (by unfold IsInsert; zfdef [hdS, hdN]) hPM
  obtain ⟨r, hrG, hr⟩ := hG.meets_dense D hD fun p hp ↦ by
    obtain ⟨hm, hs⟩ := hNm hp
    obtain ⟨q, -, hqp, hq⟩ := hP θ hm.mem hm.regular hm.large (hHt.mem_trans (hin (by simp)) haH)
      (Nm p) hm.elem (hmem hp (by simp)) (hmem hp (by simp)) p hp (hs (ZFSet.mem_insert _ _))
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hqp.mem_left, p, hp, _, insert_mem (trans hPM hp) ha,
      isInsert_iff.mpr rfl, _, hm.elem.1, rfl, hq⟩, hqp⟩
  obtain ⟨-, p, hp, X, -, hX, N, -, rfl, hgen⟩ := ZFSet.mem_sep.mp hr
  obtain rfl := isInsert_iff.mp hX
  exact ⟨θ, Nm p, (hNm hp).1, fun x hx ↦ ⟨hmem hp (by simp [hx]),
    hHt.mem_trans (hin (by simp [hx])) haH⟩, ⟨hmem hp (by simp), hmem hp (by simp)⟩, r, hrG, hgen⟩

end TopologyByExample.Forcing.MeasuredModel
