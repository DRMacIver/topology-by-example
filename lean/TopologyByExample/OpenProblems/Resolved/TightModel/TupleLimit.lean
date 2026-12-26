/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Subsequence

/-!
# Coordinatewise convergence of point-name tuples

For each coordinate take the projected sequence in the model.
The convergence relation is first order in the original sequence,
the index set of the subsequence and the limit tuple.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- Simultaneous limits of sequences of point names, with all three slots free. -/
theorem def_limit : Definable3 V D.Limit := by
  have ht := D.tree
  have hi := D.opens
  have hr := D.incidences
  have hy := D.names
  unfold Limit Tends Answers Inside AtIndex Hit
  unfold Answers
  zfdef

/-- All tuples on W. -/
abbrev tuples (W : ZFSet.{u}) := funsIn V W D.Y

/-- The sequences used to test closure in the product. -/
abbrev strings (W : ZFSet.{u}) := funsIn V ZFSet.omega (D.tuples W)

/-- A ground sequence h of names is the projection of f at i. -/
def Projects (f i h : ZFSet.{u}) :=
  ∀ n ∈ ZFSet.omega, apply h n = apply (apply f n) i

/-- The name sequence can be constructed in the model. -/
theorem projects (hw : W ∈ V) (hf : f ∈ D.strings W) (hi : i ∈ W) :
    ∃ h ∈ D.tuples ZFSet.omega, Projects f i h := by
  obtain ⟨hv, hF⟩ := (mem_funsIn omega_mem (funsIn_mem hw D.names)).mp hf
  have hi' := trans hw hi
  have hd : Definable2 V (fun n y ↦ y = apply (apply f n) i) := by
    zfdef [Deck.def_apply (V := V)]
    exact fun _ ha _ hb ↦ apply_mem ha hb
  obtain ⟨h, hh, hft, he⟩ := Singular.select_rel omega_mem D.names hd (by
    intro n hn
    have hfn := ((mem_funsIn hw D.names).mp (apply_mem_codomain hF hn)).2
    exact ⟨_, apply_mem_codomain hfn hi, rfl⟩)
  exact ⟨h, (mem_funsIn omega_mem D.names).mpr ⟨hh, hft⟩,
    fun _ hn ↦ he _ _ (CohenSymmetry.graph hft hn)⟩

/-- Coordinatewise limits along one set of indices. -/
def Joint (W f B z : ZFSet.{u}) :=
  ∀ i ∈ W, ∃ h ∈ D.tuples ZFSet.omega, Projects f i h ∧ D.Limit h B (apply z i)

/-- Projection is definable in all arguments. -/
theorem def_projects : Definable3 V Projects := by
  unfold Projects
  zfdef [Deck.def_apply (V := V)]
  all_goals exact fun _ ha _ hb ↦ apply_mem ha hb

/-- Coordinatewise convergence is definable for fixed W. -/
theorem def_joint (hw : W ∈ V) : Definable3 V (D.Joint W) := by
  have hy := funsIn_mem omega_mem D.names
  unfold Joint tuples
  zfdef [def_projects (V := V), D.def_limit, Deck.def_apply (V := V)]
  exact fun _ ha _ hb ↦ apply_mem ha hb

/-- Agreement on a common tail transports a limit. -/
theorem limit_tail (hh : D.Limit f A x) (hn : n ∈ ZFSet.omega)
    (he : ∀ k ∈ A, n ∈ k → ∀ y ∈ D.Y, ZFSet.pair k y ∈ f → ZFSet.pair k y ∈ g)
    (ha : Indices.Long A) : D.Limit g A x := by
  intro s hs t ht hst i hi hit
  obtain ⟨r, hr, htr, m, hm, he'⟩ := hh s hs t ht hst i hi hit
  refine ⟨r, hr, htr, _, union_mem_of_isOrdinal isOrdinal_omega hm hn, ?_⟩
  intro u hu hru k hk hmk
  have ho := isOrdinal_omega.mem (ha.1 hk)
  have h₁ := (isOrdinal_omega.mem hm).mem_of_subset_of_mem ho
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hmk
  have h₂ := (isOrdinal_omega.mem hn).mem_of_subset_of_mem ho
    (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hmk
  obtain ⟨v, hv, huv, y, hy, heq, h⟩ := he' u hu hru k hk h₁
  exact ⟨v, hv, huv, y, hy, he k hk h₂ _ hy heq, h⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
