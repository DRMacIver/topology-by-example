/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanTrace.Slices
public import TopologyByExample.Theorems.LuzinPairBasic
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Residual sets and tuples in arbitrary order

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanLuzin

open BooleanTrace LuzinPair

variable {A Y : Type} [TopologicalSpace A] {x : OmegaOne → A} {n : ℕ}

/-- Requiring eventual membership in a residual set for increasing
tuples also gives eventual membership for arbitrary injective tuples. -/
theorem generic_injective (hx : TailGeneric x) {R : Set (Fin n → A)}
    (hr : R ∈ residual (Fin n → A)) :
    ∃ a : OmegaOne, ∀ t : Fin n → OmegaOne, Injective t → (∀ i, a ≤ t i) → x ∘ t ∈ R := by
  let reorder (σ : Equiv.Perm (Fin n)) := Homeomorph.piCongrLeft (Y := fun _ ↦ A) σ
  have h (σ) : reorder σ ⁻¹' R ∈ residual (Fin n → A) :=
    tendsto_residual_of_isOpenMap (reorder σ).continuous (reorder σ).isOpenMap hr
  obtain ⟨a, ha⟩ := hx n _ (countable_iInter_mem.mpr h)
  refine ⟨a, fun t ht hb ↦ ?_⟩
  let σ := Tuple.sort t
  have hm : StrictMono (t ∘ σ) :=
    (Tuple.monotone_sort t).strictMono_of_injective (ht.comp σ.injective)
  have hhit := mem_iInter.mp (ha _ hm (fun _ ↦ hb _)) σ
  have e : reorder σ (x ∘ (t ∘ σ)) = x ∘ t := by
    ext j
    obtain ⟨i, rfl⟩ := σ.surjective j
    exact Homeomorph.piCongrLeft_apply_apply (Y := fun _ ↦ A) σ _ _
  exact e ▸ (show reorder σ (x ∘ (t ∘ σ)) ∈ R from hhit)

/-- For an injective labelling by a generic sequence, failure of any
residual condition is confined to slices and diagonals. -/
theorem away_of_generic (hx : TailGeneric x) {e : Y → A} (he : Injective e)
    (hs : range e ⊆ range x) {R : Set (Fin n → A)} (hr : R ∈ residual (Fin n → A)) :
    Away fun t : Fin n → Y ↦ e ∘ t ∈ R := by
  obtain ⟨a, ha⟩ := generic_injective hx hr
  refine ⟨_, ((OmegaOne.countable_Iio a).image x).preimage he, fun t ht hb ↦ ?_⟩
  choose u hu using fun i ↦ hs (mem_range_self (t i))
  have hi : Injective u := by
    intro i j h
    exact ht (he ((hu i).symm.trans ((congrArg x h).trans (hu j))))
  have hlate (i) : a ≤ u i := not_lt.mp fun h ↦ hb i ⟨u i, h, hu i⟩
  exact (show x ∘ u = e ∘ t from funext hu) ▸ ha _ hi hlate

end TopologyByExample.BooleanLuzin
