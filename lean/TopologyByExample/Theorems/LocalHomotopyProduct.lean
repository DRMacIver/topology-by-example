/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SparseTwin031
import Mathlib.Tactic.TypeStar

/-!
# Bases of contractible and simply connected open sets in a product

The product basis inherits either property from the two bases of the factors.
The relative condition on contractions is also preserved by products and passes
to retracts, so a nonempty product satisfies it exactly when both factors do.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set hiding inclusion
open Topology ContinuousMap

namespace TopologyByExample.LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem basis_prod {p : Set X → Prop} {q : Set Y → Prop} {r : Set (X × Y) → Prop}
    (hp : Basis p) (hq : Basis q) (h : ∀ U V, p U → q V → r (U ×ˢ V)) : Basis r := by
  rintro ⟨x, y⟩ W hW
  obtain ⟨A, ha, B, hb, hsub⟩ := mem_nhds_prod_iff.mp hW
  obtain ⟨U, hu, hU, hUA, hpU⟩ := hp x A ha
  obtain ⟨V, hv, hV, hVB, hqV⟩ := hq y B hb
  exact ⟨U ×ˢ V, prod_mem_nhds hu hv, hU.prod hV, (prod_mono hUA hVB).trans hsub, h U V hpU hqV⟩

/-- Products preserve the existence of bases of contractible open sets. -/
theorem LocalContractible.prod (hx : LocalContractible X) (hy : LocalContractible Y) :
    LocalContractible (X × Y) :=
  basis_prod hx hy (fun U V _ _ ↦ (Homeomorph.Set.prod U V).contractibleSpace)

/-- Products preserve the existence of bases of simply connected open sets. -/
theorem LocalSimple.prod (hx : LocalSimple X) (hy : LocalSimple Y) : LocalSimple (X × Y) :=
  basis_prod hx hy fun U V hU hV ↦
    (Homeomorph.Set.prod U V).toHomotopyEquiv.simplyConnectedSpace_iff.mpr
      (CWComplexes.prod_simplyConnected_iff.mpr ⟨hU, hV⟩)

/-- Pair two relative contractions inside a given product neighbourhood. -/
theorem lc_prod (hx : LocallyContractibleSpace X) (hy : LocallyContractibleSpace Y) :
    LocallyContractibleSpace (X × Y) := by
  rintro ⟨x, y⟩ W hW
  obtain ⟨A, ha, B, hb, hsub⟩ := mem_nhds_prod_iff.mp hW
  obtain ⟨U, hUA, hu, a, ha'⟩ := hx x A ha
  obtain ⟨V, hVB, hv, b, hb'⟩ := hy y B hb
  let i := (Homeomorph.Set.prod U V).toContinuousMap
  let j := (inclusion hsub).comp (Homeomorph.Set.prod A B).symm.toContinuousMap
  exact ⟨U ×ˢ V, (prod_mono hUA hVB).trans hsub, prod_mem_nhds hu hv, j (a, b),
    Homotopic.comp (.refl j) ((ha'.prodMap hb').comp (.refl i))⟩

/-- Relative local contractibility passes to retracts. -/
theorem lc_retract {i : X → Y} {r : Y → X} (h : LocallyContractibleSpace Y)
    (hi : Continuous i) (hr : Continuous r) (hri : Function.LeftInverse r i) :
    LocallyContractibleSpace X := by
  intro x U hu
  have hpre : r ⁻¹' U ∈ 𝓝 (i x) := hr.continuousAt.preimage_mem_nhds (by rwa [hri x])
  obtain ⟨V, hVU, hv, hV⟩ := h (i x) _ hpre
  have hsub : i ⁻¹' V ⊆ U := fun z hz ↦ hri z ▸ (show r (i z) ∈ U from hVU hz)
  let j := (⟨i, hi⟩ : C(X, Y)).restrictPreimage V
  let k := (⟨r, hr⟩ : C(Y, X)).restrictPreimage U
  refine ⟨_, hsub, hi.continuousAt.preimage_mem_nhds hv, ?_⟩
  convert! (hV.comp_left j).comp_right k using 1
  exact ContinuousMap.ext fun z ↦ Subtype.ext (hri z.val).symm

/-- A nonempty product is `LC` if and only if its two factors are `LC`. -/
theorem lc_prod_iff [Nonempty X] [Nonempty Y] :
    LocallyContractibleSpace (X × Y) ↔ LocallyContractibleSpace X ∧ LocallyContractibleSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact ⟨fun h ↦ ⟨lc_retract h (continuous_id.prodMk (continuous_const (y := y)))
    continuous_fst (fun _ ↦ rfl), lc_retract h ((continuous_const (y := x)).prodMk continuous_id)
    continuous_snd (fun _ ↦ rfl)⟩, fun h ↦ lc_prod h.1 h.2⟩

end TopologyByExample.LocalHomotopy
