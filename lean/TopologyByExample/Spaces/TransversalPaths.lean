/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Spectrum
import TopologyByExample.Theorems.Transversal.Product.Powers
import TopologyByExample.Theorems.CountableProductNetworks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The two word grids and their powers

Fix the unbounded scale once, so that the second grid in the
product, the countable power and the axes is the very same space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics
open Cardinal hiding univ

/-- A fixed unbounded scale of increasing positive functions. -/
noncomputable def family := exists_scale.choose

theorem family_scale : Scale family := exists_scale.choose_spec

/-- The second grid for the chosen scale. -/
abbrev Heights := Second family

instance : Infinite First := Infinite.of_injective (fun n : ℕ ↦ ((origin.1, n) : D))
  (fun _ _ h ↦ congrArg Prod.snd h)

instance (f) : Infinite (Second f) := Infinite.of_injective (fun n : ℕ ↦ ((origin.1, n) : D))
  (fun _ _ h ↦ congrArg Prod.snd h)

theorem first_size : #First = ℵ₀ := mk_eq_aleph0 _

theorem second_size : #Heights = ℵ₀ := mk_eq_aleph0 _

theorem heights_partial : PartialTransversalDichotomy Heights := second_partial family_scale

theorem heights_all : UnrestrictedFullTransversalDichotomy Heights := second_full family_scale

theorem heights_full : FullTransversalDichotomy Heights := heights_all.full

theorem heights_not_four : ¬Space .four Heights := second_not_four family_scale

theorem power_failure : ¬PartialTransversalDichotomy (ℕ → Heights) :=
  fun h ↦ countable_obstruction family_scale (h.out (fun _ ↦ origin))

theorem power_full : FullTransversalDichotomy (ℕ → Heights) :=
  full_power_nat_iff.mpr (second_full family_scale)

theorem heights_no_network : ¬CountableKNetwork Heights := by
  intro h
  have : CountableKNetwork (ℕ → Heights) := CountableKNetwork.countablePower
  exact power_failure (CountableCsStar.transversal CountableKNetwork.csStar).2

theorem pair_failure : ¬PartialTransversalDichotomy (First × Heights) :=
  product_failure family_scale

theorem pair_full : FullTransversalDichotomy (First × Heights) :=
  ((show UnrestrictedFullTransversalDichotomy First from first_both.1).prod heights_all).full

/-- The two coordinate axes through the origins. -/
abbrev Axes := {p : First × Heights // p.2 = origin ∨ p.1 = origin}

instance : Infinite Axes :=
  Infinite.of_injective (fun a : First ↦ (⟨(a, origin), Or.inl rfl⟩ : Axes))
    (fun _ _ h ↦ congrArg (fun a : Axes ↦ a.val.1) h)

theorem axes_size : #Axes = ℵ₀ := mk_eq_aleph0 _

theorem axes_properties :
    FrechetUrysohnSpace Axes ∧ AlmostDiscreteSpace Axes ∧
      PartialTransversalDichotomy Axes ∧ ¬PartialTransversalDichotomy (Axes × Axes) := by
  have ho : ¬IsOpen ({origin} : Set First) := by
    intro h
    have hc : @Converges D first origin (fibre origin.1) :=
      first_iff.mpr (confined_fibre _)
    exact fibre_infinite _ ((hc _ (h.mem_nhds rfl)).of_sdiff (finite_singleton _))
  exact axes_of_failure (X := First) (Y := Heights) (x := origin) (y := origin)
    ho (Apex.isolated origin Confined) (Apex.isolated origin (Bounded family))
    first_partial heights_partial pair_failure

theorem axes_all (w : Axes) : AllRowsAt w :=
  AllRowsAt.of_inducing (x := w) (f := Subtype.val)
    ((first_all w.val.1).prod (second_all family_scale w.val.2)) IsEmbedding.subtypeVal.isInducing

theorem axes_full : FullTransversalDichotomy Axes :=
  ⟨fun w ↦ (axes_all w).unrestricted.fullAt⟩

theorem axes_not_four : ¬Space .four Axes := by
  intro h
  have hp := axes_properties.2.2.1
  exact axes_properties.2.2.2 (hp.prod_of_three (three_of_four_partial h hp))

theorem square_full : FullTransversalDichotomy (Axes × Axes) :=
  ⟨fun p ↦ ((axes_all p.1).prod (axes_all p.2)).unrestricted.fullAt⟩

end TopologyByExample.Alpha.Transversal.Paths
