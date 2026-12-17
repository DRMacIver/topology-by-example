/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.Ultrafilter
public import TopologyByExample.Spaces.NovakInvolution
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.TinyBundle016

/-!
# `TopologyByExample.Theorems.TinyBundle022`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.StoneCechRemainderInterface
section _Consolidated_003

/-!
# Identification of the two free-ultrafilter interfaces

The nonprincipal and cofinite-filter descriptions of the remainder are
homeomorphic by the identity on their underlying ultrafilters. Existing clients
can retain either interface without introducing another model of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.StoneCechRemainder

/-- An ultrafilter is nonprincipal exactly when it contains the cofinite filter. -/
theorem not_mem_range_pure_iff_le_cofinite (p : Ultrafilter ℕ) :
    p ∉ range (pure : ℕ → Ultrafilter ℕ) ↔ (p : Filter ℕ) ≤ cofinite := by
  constructor
  · intro hp
    rcases p.le_cofinite_or_eq_pure with h | ⟨n, rfl⟩
    · exact h
    · exact False.elim (hp (mem_range_self n))
  · rintro hp ⟨n, rfl⟩
    have hn := hp (finite_singleton n).compl_mem_cofinite
    simp at hn

/-- The two public remainder carriers agree by the identity on ultrafilters. -/
def cofiniteHomeomorph : StoneCechRemainder ≃ₜ Carrier where
  toFun p := ⟨p.val, (not_mem_range_pure_iff_le_cofinite p.val).mp p.property⟩
  invFun p := ⟨p.val, (not_mem_range_pure_iff_le_cofinite p.val).mpr p.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_subtypeVal.subtype_mk _
  continuous_invFun := continuous_subtypeVal.subtype_mk _

/-- The comparison preserves the ambient ultrafilter. -/
@[simp] theorem cofiniteHomeomorph_val (p : StoneCechRemainder) :
    (cofiniteHomeomorph p).val = p.val := rfl

/-- The comparison preserves each basic clopen set. -/
@[simp] theorem preimage_cofiniteHomeomorph_basic (A : Set ℕ) :
    cofiniteHomeomorph ⁻¹' basic A = basicSet A := rfl

end TopologyByExample.StoneCechRemainder
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.StoneCechHomeoFixed
section _Consolidated_004

/-!
# Fixed-point-free homeomorphisms of spaces of ultrafilters

Swapping two equipotent parts of an infinite set induces an involution interchanging
complementary clopen subsets of the ultrafilter space. On the natural numbers the
adjacent-integer swap also restricts to a fixed-point-free involution of the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.HomeoGroups

/-- The Stone–Čech compactification of any infinite discrete space admits an involution
without fixed points. -/
theorem ultrafilter_exists_free_involution (X : Type*) [Infinite X] :
    ∃ h : Ultrafilter X ≃ₜ Ultrafilter X, Function.Involutive h ∧ ∀ u, h u ≠ u := by
  obtain ⟨e⟩ : Nonempty (X ⊕ X ≃ X) := by
    rw [← Cardinal.eq, ← Cardinal.add_def, Cardinal.add_mk_eq_self]
  let f : X → X := fun x ↦ e (e.symm x).swap
  have hf : f ∘ f = id := by
    funext x
    simp [f]
  have hi : Function.Involutive (Ultrafilter.map f) := by
    intro u
    rw [Ultrafilter.map_map, hf, Ultrafilter.map_id]
  have hc := NovakInvolution.continuous_map f
  let h : Ultrafilter X ≃ₜ Ultrafilter X :=
    ⟨⟨Ultrafilter.map f, Ultrafilter.map f, hi, hi⟩, hc, hc⟩
  refine ⟨h, hi, fun u hu ↦ ?_⟩
  let A : Set X := {x | (e.symm x).isLeft}
  have hs : f ⁻¹' A = Aᶜ := by
    ext x
    simp only [mem_preimage, A, mem_ofPred_eq, mem_compl_iff, f, e.symm_apply_apply]
    cases e.symm x <;> simp
  have hm : A ∈ h u ↔ A ∉ u := by
    change f ⁻¹' A ∈ u ↔ A ∉ u
    rw [hs, Ultrafilter.compl_mem_iff_notMem]
  rw [hu] at hm
  exact iff_not_self hm

/-- The ultrafilter space on an infinite set fails the homeomorphism fixed-point property. -/
theorem ultrafilter_not_homeomorphismFixedPointProperty {X : Type*} [Infinite X] :
    ¬HomeomorphismFixedPointProperty (Ultrafilter X) := by
  obtain ⟨h, _, hfree⟩ := ultrafilter_exists_free_involution X
  intro he
  obtain ⟨u, hu⟩ := he.out h
  exact hfree u hu

/-- The adjacent-integer swap has no fixed ultrafilter on the naturals. -/
theorem stoneCechNaturals_not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty (Ultrafilter ℕ) := by
  intro h
  obtain ⟨u, hu⟩ := h.out NovakInvolution.homeomorph
  exact NovakInvolution.extension_ne u hu

open NovakInvolution

/-- The adjacent-integer involution preserves the nonprincipal ultrafilters. -/
theorem extension_nonprincipal_iff (u : Ultrafilter ℕ) :
    u ∉ range (pure : ℕ → Ultrafilter ℕ) ↔ extension u ∉ range (pure : ℕ → Ultrafilter ℕ) := by
  apply not_congr
  constructor
  · rintro ⟨n, rfl⟩
    exact ⟨swap n, (extension_pure n).symm⟩
  · rintro ⟨n, hn⟩
    exact ⟨swap n, (extension_pure n).symm.trans
      ((congrArg extension hn).trans (extension_involutive u))⟩

/-- The restriction of the adjacent-integer swap witnesses failure of the homeomorphism
fixed-point property for the remainder of the naturals. -/
theorem stoneCechRemainder_not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty StoneCechRemainder := by
  intro h
  let e : StoneCechRemainder ≃ₜ StoneCechRemainder :=
    homeomorph.subtype extension_nonprincipal_iff
  obtain ⟨u, hu⟩ := h.out e
  exact extension_ne u.val (congrArg Subtype.val hu)

end TopologyByExample.HomeoGroups
end

end _Consolidated_004
