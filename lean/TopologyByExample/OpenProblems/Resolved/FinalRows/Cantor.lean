/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.ExtremallyDisconnected
import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesZeroDimChar

/-!
# A Cantor parametrization with large images of open sets

Restrict a Cantor surjection to a minimal compact subspace still mapping
onto the target. The image of every nonempty open set now has interior.
A redundant Cantor factor restores the original domain even when the
target has isolated points. This property persists under arbitrary powers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

private theorem large_image (Y : Type) [TopologicalSpace Y] [MetrizableSpace Y]
    [CompactSpace Y] [Nonempty Y] :
    ∃ q : (ℕ → Bool) → Y, Continuous q ∧ Surjective q ∧
      ∀ U, IsOpen U → U.Nonempty → (interior (q '' U)).Nonempty := by
  obtain ⟨f, hf, hs⟩ := CantorSet.exists_continuous_surjective_of_compactSpace Y
  obtain ⟨K, hK, honto, hmin⟩ := exists_compact_surjective_zorn_subset hf hs
  let p := K.domRestrict f
  have hp : Continuous p := hf.comp continuous_subtypeVal
  have hps : Surjective p := fun y ↦ by
    obtain ⟨x, hx, rfl⟩ := honto.ge (mem_univ y)
    exact ⟨⟨x, hx⟩, rfl⟩
  have : Nonempty K := hps.nonempty
  have : ZeroDimensionalSpace K := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  have hperf : ¬HasIsolatedPoint (K × (ℕ → Bool)) := by
    rintro ⟨z, hz⟩
    have ho := isOpenMap_snd _ hz
    rw [image_singleton] at ho
    exact PolishSpaces.piNat_not_hasIsolatedPoint ⟨z.2, ho⟩
  obtain ⟨e⟩ :=
    PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint hperf
  let g := Prod.fst ∘ e.symm
  have hg : Surjective g := Prod.fst_surjective.comp e.symm.surjective
  refine ⟨p ∘ g, hp.comp (continuous_fst.comp e.symm.continuous), hps.comp hg, ?_⟩
  intro U ho hn
  have hw : IsOpen (g '' U) := (isOpenMap_fst.comp e.symm.isOpenMap) U ho
  have hne : (g '' U)ᶜ ≠ univ := by
    intro he
    obtain ⟨x, hx⟩ := hn.image g
    exact he.ge (mem_univ x) hx
  have hi := hmin _ hne hw.isClosed_compl
  have hc := (hw.isClosed_compl.isCompact.image hp).isClosed.isOpen_compl
  apply (nonempty_compl.mpr hi).mono
  refine interior_maximal ?_ hc
  intro y hy
  obtain ⟨x, rfl⟩ := hps y
  have hx : x ∈ g '' U := by
    by_contra h
    exact hy ⟨x, h, rfl⟩
  exact image_comp p g U ▸ mem_image_of_mem p hx

/-- The parametrization of a compact metrizable space can be chosen so that the
image of every nonempty open set has interior in every power. -/
public theorem cantor_parameters (Y : Type) [TopologicalSpace Y] [MetrizableSpace Y]
    [CompactSpace Y] [Nonempty Y] :
    ∃ q : (ℕ → Bool) → Y, Continuous q ∧ Surjective q ∧
      ∀ {I : Type} (V : Set (I → ℕ → Bool)), IsOpen V → V.Nonempty →
        (interior ((fun x i ↦ q (x i)) '' V)).Nonempty := by
  classical
  obtain ⟨q, hq, hs, hl⟩ := large_image Y
  refine ⟨q, hq, hs, ?_⟩
  rintro I V hV ⟨v, hv⟩
  obtain ⟨F, U, ho, hsub⟩ := isOpen_pi_iff.mp hV v hv
  let W (i : I) := interior (q '' U i)
  have hw : ((F : Set I).pi W).Nonempty := by
    refine pi_nonempty_iff.mpr fun i ↦ ?_
    by_cases hi : i ∈ F
    · obtain ⟨y, hy⟩ := hl _ (ho i hi).1 ⟨v i, (ho i hi).2⟩
      exact ⟨y, fun _ ↦ hy⟩
    exact ⟨q (v i), fun h ↦ (hi h).elim⟩
  apply hw.mono
  refine interior_maximal ?_ (isOpen_set_pi F.finite_toSet fun _ _ ↦ isOpen_interior)
  intro y hy
  have lift (i : I) : ∃ t, (i ∈ F → t ∈ U i) ∧ q t = y i := by
    by_cases hi : i ∈ F
    · obtain ⟨t, ht, he⟩ := interior_subset (hy i hi)
      exact ⟨t, fun _ ↦ ht, he⟩
    obtain ⟨t, he⟩ := hs (y i)
    exact ⟨t, fun h ↦ (hi h).elim, he⟩
  choose x hx he using lift
  exact ⟨x, hsub (fun i hi ↦ hx i hi), funext he⟩

end TopologyByExample.OpenProblems.Resolved.FinalRows
