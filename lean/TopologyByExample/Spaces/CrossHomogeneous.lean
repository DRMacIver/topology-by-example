/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrossPower
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Basic.Denumerable
import Mathlib.Logic.Equiv.Sum

/-!
# Homogeneity of a space of finite modifications

Each function takes every prescribed value on a countably infinite
set of indices. Matching these sets reindexes the coordinate lines
and gives a homeomorphism carrying one function to another.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CrossPower

variable {B : Type}

private theorem fibre (f : Space B) (b : B) : Nonempty ({i // f.val i = b} ≃ ℕ) := by
  let S : Set (Index B) := {i | f.val i = b}
  let R := range (Prod.mk b : ℕ → Index B)
  have hc : S.Countable := by
    apply ((countable_range (Prod.mk b : ℕ → Index B)).union f.finite.countable).mono
    intro i hi
    by_cases h : f.val i = i.1
    · exact Or.inl ⟨i.2, Prod.ext ((show f.val i = b from hi).symm.trans h) rfl⟩
    exact Or.inr h
  have hr : R.Infinite :=
    infinite_range_of_injective (fun _ _ h ↦ congrArg Prod.snd h)
  have hs : S.Infinite := by
    apply (hr.sdiff f.finite).mono
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact not_not.mp hn
  have : Countable S := hc.to_subtype
  have : Infinite S := infinite_coe_iff.mpr hs
  exact nonempty_equiv_of_countable (α := S) (β := ℕ)

private theorem matching (f g : Space B) :
    ∃ σ : Equiv.Perm (Index B), ∀ i, f.val (σ i) = g.val i := by
  let e (b : B) := (fibre g b).some.trans (fibre f b).some.symm
  let σ := (Equiv.sigmaFiberEquiv g.val).symm.trans
    ((Equiv.sigmaCongrRight e).trans (Equiv.sigmaFiberEquiv f.val))
  exact ⟨σ, fun i ↦ (e (g.val i) ⟨i, rfl⟩).property⟩

variable {f g : Space B} {σ : Equiv.Perm (Index B)}

private def reindex (h : ∀ i, f.val (σ i) = g.val i) (p : Space B) : Space B where
  val := p.val ∘ σ
  finite := by
    apply (((p.finite.union f.finite).preimage σ.injective.injOn).union g.finite).subset
    intro i hi
    by_contra hn
    have hp : p.val (σ i) = (σ i).1 := not_not.mp fun h' ↦ hn (.inl (.inl h'))
    have hf : f.val (σ i) = (σ i).1 := not_not.mp fun h' ↦ hn (.inl (.inr h'))
    have hg : g.val i = i.1 := not_not.mp fun h' ↦ hn (.inr h')
    exact hi (hp.trans (hf.symm.trans ((h i).trans hg)))

variable [TopologicalSpace B]

private theorem continuous_reindex (h : ∀ i, f.val (σ i) = g.val i) :
    Continuous (reindex h) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr fun p i ↦ ?_
  have he : reindex h ∘ line p i = line (reindex h p) (σ.symm i) := by
    funext x
    apply Space.ext
    funext j
    change (line p i x).val (σ j) = _
    by_cases hj : j = σ.symm i
    · rw [hj, σ.apply_symm_apply, line_self, line_self]
    rw [line_other _ _ _ (mt σ.eq_symm_apply.mpr hj), line_other _ _ _ hj]
    rfl
  rw [← preimage_comp, he]
  exact isOpen_iff.mp hu _ _

/-- Reindexing the coordinates acts transitively on the space of finite
modifications of the first projection. -/
theorem homogeneous : HomogeneousSpace (Space B) := by
  constructor
  intro p q
  obtain ⟨σ, h⟩ := matching p q
  have h' (i) : q.val (σ.symm i) = p.val i := by rw [← h, σ.apply_symm_apply]
  let e : Space B ≃ₜ Space B :=
    { toFun := reindex h
      invFun := reindex h'
      left_inv := fun r ↦ Space.ext (funext fun i ↦ congrArg r.val (σ.apply_symm_apply i))
      right_inv := fun r ↦ Space.ext (funext fun i ↦ congrArg r.val (σ.symm_apply_apply i))
      continuous_toFun := continuous_reindex h
      continuous_invFun := continuous_reindex h' }
  exact ⟨e, Space.ext (funext h)⟩

end TopologyByExample.CrossPower
