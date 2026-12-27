/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.FeebleCompactness
import Mathlib.Tactic.TypeStar

/-!
# Usual open supports in the cocountable refinement

Replacing a refined open set by the union of all its open supports
preserves nonempty intersections when countable sets have empty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace CocountableRefinement

variable {X : Type*} [TopologicalSpace X]

/-- Countable sets are closed in every cocountable refinement. -/
theorem countableSetsClosed : CountableSetsClosed (CocountableRefinement X) :=
  ⟨fun _ h ↦ isClosed_of_countable h⟩

/-- Separation by disjoint open neighbourhoods is retained under refinement. -/
theorem t2Space [T2Space X] : T2Space (CocountableRefinement X) :=
  T2Space.of_injective_continuous toOrig_injective continuous_toOrig

/-- The union of all original open sets contained in the given set up to countably
many exceptions. -/
def envelope (W : Set (CocountableRefinement X)) : Set X :=
  {x | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ C : Set X, C.Countable ∧
    ∀ y : CocountableRefinement X, y.val ∈ U \ C → y ∈ W}

variable {W V : Set (CocountableRefinement X)}

/-- The envelope is open in the original topology. -/
theorem isOpen_envelope (W : Set (CocountableRefinement X)) : IsOpen (envelope W) := by
  rw [isOpen_iff_mem_nhds]
  rintro x ⟨U, hu, hx, h⟩
  exact mem_of_superset (hu.mem_nhds hx) fun _ hy ↦ ⟨U, hu, hy, h⟩

/-- Refined open sets are contained in their envelopes. -/
theorem mem_envelope (ho : IsOpen W) {x} (hx : x ∈ W) : x.val ∈ envelope W := by
  obtain ⟨U, hu, C, hc, hv, hs⟩ := isOpen_iff.mp ho x hx
  exact ⟨U, hu, hv.1, C, hc, hs⟩

/-- The envelope of a nonempty refined open set is nonempty. -/
theorem nonempty_envelope (ho : IsOpen W) (hn : W.Nonempty) : (envelope W).Nonempty := by
  obtain ⟨x, hx⟩ := hn
  exact ⟨_, mem_envelope ho hx⟩

variable [BaireSpace X] [T1Space X]

/-- Each countable subset has dense complement in a crowded Baire T₁ space. -/
theorem countable_dense_compl (h : ¬HasIsolatedPoint X) {C : Set X} (hc : C.Countable) :
    Dense Cᶜ := by
  have hd (x : X) : Dense ({x}ᶜ : Set X) :=
    dense_compl_singleton_iff_not_open.mpr fun ho ↦ h ⟨x, ho⟩
  refine (dense_biInter_of_isOpen (f := fun x ↦ ({x}ᶜ : Set X))
    (fun _ _ ↦ isClosed_singleton.isOpen_compl) hc (fun x _ ↦ hd x)).mono ?_
  exact fun x hx hxC ↦ (mem_iInter₂.mp hx x hxC) rfl

/-- Meeting envelopes force the original sets to meet. -/
theorem inter_of_envelope (h : ¬HasIsolatedPoint X)
    (hn : (envelope W ∩ envelope V).Nonempty) : (W ∩ V).Nonempty := by
  obtain ⟨x, ⟨U, hu, hx, C, hc, hs⟩, U', hu', hx', C', hc', hs'⟩ := hn
  obtain ⟨y, hy, hn⟩ := (countable_dense_compl h (hc.union hc')).inter_open_nonempty
    _ (hu.inter hu') ⟨x, hx, hx'⟩
  exact ⟨ofOrig y, hs _ ⟨hy.1, fun z ↦ hn (.inl z)⟩, hs' _ ⟨hy.2, fun z ↦ hn (.inr z)⟩⟩

/-- The refined closure of an open set equals the original closure of its envelope. -/
theorem mem_closure_iff_envelope (h : ¬HasIsolatedPoint X) (ho : IsOpen W)
    (x : CocountableRefinement X) : x ∈ closure W ↔ x.val ∈ closure (envelope W) := by
  constructor
  · have hsub : W ⊆ toOrig ⁻¹' closure (envelope W) :=
      fun _ hy ↦ subset_closure (mem_envelope ho hy)
    exact fun hx ↦ closure_minimal hsub (isClosed_closure.preimage continuous_toOrig) hx
  intro hx
  rw [mem_closure_iff]
  intro V hv hxv
  exact inter_of_envelope h (mem_closure_iff.mp hx _ (isOpen_envelope V) (mem_envelope hv hxv))

/-- The envelope contains the refined open set, has the same closure, and meets another envelope
exactly when the refined open sets meet. -/
theorem open_supports (h : ¬HasIsolatedPoint X) (hw : IsOpen W) (hv : IsOpen V) :
    (∀ x ∈ W, x.val ∈ envelope W) ∧ closure W = toOrig ⁻¹' closure (envelope W) ∧
      ((W ∩ V).Nonempty ↔ (envelope W ∩ envelope V).Nonempty) :=
  ⟨fun _ hx ↦ mem_envelope hw hx, Set.ext (mem_closure_iff_envelope h hw),
    fun ⟨x, hx⟩ ↦ ⟨x.val, mem_envelope hw hx.1, mem_envelope hv hx.2⟩, inter_of_envelope h⟩

/-- The refinement does not isolate any point under the category hypothesis. -/
theorem not_hasIsolatedPoint (h : ¬HasIsolatedPoint X) :
    ¬HasIsolatedPoint (CocountableRefinement X) := by
  rintro ⟨x, hx⟩
  obtain ⟨U, hu, C, hc, hm, hs⟩ := isOpen_iff.mp hx x rfl
  obtain ⟨y, hy, hn⟩ := (countable_dense_compl h (hc.insert x.val)).inter_open_nonempty
    U hu ⟨_, hm.1⟩
  exact hn (.inl (congrArg toOrig (show ofOrig y = x from hs (ofOrig y)
    ⟨hy, fun z ↦ hn (.inr z)⟩)))

/-- Deleting a countable dense set leaves no room for the closure of a nonempty open. -/
theorem not_quasiRegularSpace [SeparableSpace X] [Nonempty X] (h : ¬HasIsolatedPoint X) :
    ¬QuasiRegularSpace (CocountableRefinement X) := by
  intro hr
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  obtain ⟨x, hx⟩ := (countable_dense_compl h hc).nonempty
  obtain ⟨V, hv, hn, hs⟩ := hr _ (isOpen_sdiff_countable isOpen_univ hc)
    ⟨ofOrig x, trivial, hx⟩
  obtain ⟨y, hy, hyD⟩ := hd.inter_open_nonempty _ (isOpen_envelope V) (nonempty_envelope hv hn)
  exact (hs ((mem_closure_iff_envelope h hv (ofOrig y)).mpr (subset_closure hy))).2 hyD

end CocountableRefinement

end TopologyByExample
