/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CosetTopologyGroup.Conjuncts
public import TopologyByExample.Spaces.CosetTopologyGroup.Rigid
public import TopologyByExample.Spaces.CosetTopologyGroup.GraphRigid
public import TopologyByExample.Spaces.CosetTopologyGroup.Concrete
public import TopologyByExample.Spaces.CosetTopologyGroup.ConcreteAlg
public import TopologyByExample.Spaces.CosetTopologyGroup.Coords
public import Mathlib.Data.Finsupp.Fintype
public import Mathlib.Data.Finsupp.Encodable

/-!
# The coset-topology Boolean group

The Boolean group `A^ℕ`, `A = F₂[x, x⁻¹]`, carrying a coset topology whose closed sets are
intersections of finite unions of cosets of coordinate subgroups and edge-labelled subgroups of an
asymmetric graph, together with product-nowhere-dense sets. Its homeomorphisms are exactly the
translations, every compact set is finite and the space is hyperconnected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.CosetTopologyGroup

open Set

/-- The coset-topology Boolean group built from the concrete asymmetric graph. -/
abbrev Space : Type := Tau concrete.setup

/-- Every homeomorphism of the concrete coset-topology space is a translation. -/
theorem concrete_rigid : concrete.setup.Rigid := by
  refine ⟨LA_boolean, fun f => ⟨f 0, fun v => ?_⟩⟩
  let f' : Tau concrete.setup ≃ₜ Tau concrete.setup := f.trans (concrete.setup.translate (f 0))
  have hf' : ∀ w, f' w = f w + f 0 := fun w => concrete.setup.translate_apply _ _
  have hbool : ∀ w : Tau concrete.setup, w + w = 0 := fun w => by
    show (w : ℕ → LA) + (w : ℕ → LA) = 0
    funext i
    exact LA_boolean _
  have hf'0 : f' 0 = 0 := by rw [hf']; exact hbool _
  obtain ⟨φ, hφ⟩ := concrete.setup.exists_phi f' hf'0 LA_boolean
  have key : ∀ X (w : ℕ → LA), concrete.ell X w = 0 ↔ concrete.ell (φ X) (f' w) = 0 := by
    intro X w
    have := hφ X 0 w
    rw [show f' (0 : ℕ → LA) = (0 : Tau concrete.setup) from hf'0] at this
    simpa using this
  have hsub : ∀ X Y Z, concrete.Sub X Y Z ↔ concrete.Sub (φ X) (φ Y) (φ Z) := by
    intro X Y Z
    constructor
    · intro h w hX hY
      have hw : f' (f'.symm w) = w := f'.apply_symm_apply w
      rw [← hw] at hX hY ⊢
      exact (key Z _).1 (h _ ((key X _).2 hX) ((key Y _).2 hY))
    · intro h w hX hY
      exact (key Z w).2 (h _ ((key X w).1 hX) ((key Y w).1 hY))
  have hφ1 : φ = Equiv.refl _ := concrete.phi_eq_refl concrete_asym φ hsub
  have h : ∀ (X : ℕ ⊕ ℕ) (c w : ℕ → LA),
      concrete.ell X (w + c) = 0 ↔ concrete.ell X (f' w + f' c) = 0 := by
    intro X c w
    have := hφ X c w
    rw [hφ1] at this
    simpa using this
  obtain ⟨g, hg, hbij, h0, hadd, hlab⟩ :=
    concrete.coords LA_boolean (fun w => f' w) f'.bijective hf'0 h
  have hid : f' v = v := by
    funext i
    exact (hg v i).trans (coords_id g hbij h0 hadd hlab i (v i))
  have : f v + f 0 = v := (hf' v).symm.trans hid
  calc f v = f v + f 0 + f 0 := by rw [add_assoc, hbool, add_zero]
    _ = v + f 0 := by rw [this]

end TopologyByExample.CosetTopologyGroup
