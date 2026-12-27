/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductAxes
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# The cardinality of a weak product

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

open Cardinal

variable {I : Type} {X : I → Type} {b : ∀ i, X i}

/-- Record each changed coordinate with its new value. -/
def graph (x : Space b) : Set (Σ i, X i) := {v | v.1 ∈ supp x ∧ x.val v.1 = v.2}

theorem graph_finite (x : Space b) : (graph x).Finite :=
  ((supp_finite x).image (fun i ↦ (⟨i, x.val i⟩ : Σ i, X i))).subset
    fun ⟨i, _⟩ h ↦ ⟨i, h.1, congrArg (Sigma.mk i) h.2⟩

theorem graph_injective : Function.Injective (graph (b := b)) := by
  intro x y he
  apply Subtype.ext
  funext i
  by_cases hx : x.val i = b i
  · by_cases hy : y.val i = b i
    · exact hx.trans hy.symm
    have hm : ⟨i, y.val i⟩ ∈ graph x := he.symm ▸ (show ⟨i, y.val i⟩ ∈ graph y from ⟨hy, rfl⟩)
    exact hm.2
  have hm : ⟨i, x.val i⟩ ∈ graph y := he ▸ (show ⟨i, x.val i⟩ ∈ graph x from ⟨hx, rfl⟩)
  exact hm.2.symm

variable [Infinite I] [∀ i, Nontrivial (X i)]

theorem cardinality : #(Space b) = max #I (⨆ i, #(X i)) := by
  classical
  choose d hd using fun i ↦ exists_ne (b i)
  have ht : Function.Injective (fun i ↦ axis b i (d i)) := by
    intro i j he
    by_contra hn
    exact hd i ((axis_at (b := b) i (d i)).symm.trans
      ((congrArg (fun x : Space b ↦ x.val i) he).trans (axis_off hn _)))
  refine le_antisymm ?_ (max_le (mk_le_of_injective ht) (ciSup_le' fun i ↦ ?_))
  · let : Infinite (Σ i, X i) := Infinite.of_injective (fun i ↦ (⟨i, d i⟩ : Σ i, X i))
      (fun _ _ h ↦ congrArg Sigma.fst h)
    have hk := (aleph0_le_mk I).trans (le_max_left #I (⨆ i, #(X i)))
    have hi : Function.Injective (fun x : Space b ↦ (graph_finite x).toFinset) := by
      intro x y he
      have hm := congrArg (fun u : Finset (Σ i, X i) ↦ (u : Set (Σ i, X i))) he
      exact graph_injective (by simpa using hm)
    refine (mk_le_of_injective hi).trans ?_
    rw [mk_finset_of_infinite, mk_sigma]
    exact (sum_le_mk_mul_iSup _).trans (mul_le_of_le hk (le_max_left _ _) (le_max_right _ _))
  exact mk_le_of_injective (f := axis b i) fun y z he ↦
    (axis_at (b := b) i y).symm.trans
      ((congrArg (fun x : Space b ↦ x.val i) he).trans (axis_at i z))

end TopologyByExample.WeakProduct
