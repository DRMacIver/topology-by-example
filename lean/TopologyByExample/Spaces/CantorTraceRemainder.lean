/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorTraceCountability
public import TopologyByExample.Theorems.LocalVolterra
import TopologyByExample.Theorems.Resolvability
import all TopologyByExample.Spaces.CantorTraceRefinement

/-!
# Dense Gδ sets and a closed discrete subset in the refined Cantor space

The countable open part is a dense resolvable subspace. The closed
discrete remainder supports an injection from Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CantorTraceRefinement

open Space

/-- The trace is countable, open, dense and resolvable. -/
theorem not_weaklyVolterra : ¬ WeaklyVolterraSpace Space := by
  let E := val ⁻¹' D
  have : FirstCountableTopology Space := firstCountable
  have : Countable E := ((countable_range (denseSeq C)).preimage val_injective).to_subtype
  have : CountablePiCharacter E := .of_first
  have ho : IsOpen E := isOpen_of_contains_D Subset.rfl
  have he := ho.isOpenEmbedding_subtypeVal
  have d : Dense E := fun x ↦
    mem_closure_of_trace isOpen_univ (preimage_mono inter_subset_right) (mem_univ x.val)
  have dr : DenseRange (Subtype.val : E → Space) := by
    rwa [DenseRange, Subtype.range_coe]
  have hn : ¬HasIsolatedPoint E := by
    rintro ⟨x, hx⟩
    apply no_isolated x.val
    simpa only [image_singleton] using he.isOpenMap _ hx
  exact fun h ↦ ((WeaklyVolterraSpace.dense_open_iff he dr).mp h).not_resolvable
    (ResolvableSpace.of_countablePiCharacter hn)

/-- The complement of the countable trace contains continuum many points. -/
theorem closedDiscreteContinuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := by
  let E := val ⁻¹' D
  refine ⟨Eᶜ, (isOpen_of_contains_D Subset.rfl).isClosed_compl, ?_, ?_⟩
  · refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨insert x E, isOpen_of_contains_D (subset_insert _ _), ?_⟩
    ext y
    simp only [mem_inter_iff, mem_insert_iff, mem_compl_iff, mem_singleton_iff]
    grind
  let f (b : C) (j : ℕ) := if j % 2 = 0 then b (j / 2)
    else !(denseSeq C (j / 2) j)
  have h (b : C) : mk (f b) ∈ Eᶜ := by
    rintro ⟨n, hn⟩
    have he := congrFun (show denseSeq C n = f b from hn) (2 * n + 1)
    have hdiv : (2 * n + 1) / 2 = n := by omega
    have hne : (2 * n + 1) % 2 ≠ 0 := by omega
    simp only [f, hdiv, ite_eq_right hne] at he
    simp at he
  let g (b : C) : ↥(Eᶜ) := ⟨mk (f b), h b⟩
  have hg : Function.Injective g := by
    intro b c hbc
    funext n
    have he := congrFun (congrArg (fun x : ↥(Eᶜ) ↦ x.val.val) hbc) (2 * n)
    simpa [g, f] using he
  have hm : Cardinal.mk C = Cardinal.continuum := by
    simp only [C, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat,
      Cardinal.lift_ofNat, Cardinal.lift_aleph0, Cardinal.two_power_aleph0]
  rw [← hm]
  exact Cardinal.mk_le_of_injective hg

end TopologyByExample.CantorTraceRefinement
