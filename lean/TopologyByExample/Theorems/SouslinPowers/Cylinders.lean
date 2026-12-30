/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Space

/-!
# Finite cylinders in powers of the sum

A neighbourhood in a finite power is controlled by a single
finite list of bit coordinates. On a proper set of projections,
every assignment at these coordinates above a given row can be
realized on one higher row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {I : Type} {n : ℕ}

namespace Family

variable (P : Family I)

open ProjectiveParity

/-- Projected cones shrink along extensions of integer rows. -/
theorem cone_mono (i : I) {u v : Node} (h : Le P.rows u v) :
    P.cone i v ⊆ P.cone i u := by
  rintro _ ⟨x,hx,rfl⟩
  exact ⟨x,(P.part i).tree.prefix_trans (node_prefix h) hx,rfl⟩

/-- A finite list of bit positions suffices for an open neighbourhood
in any finite power. -/
theorem power_cylinder {x : Fin n → P.X} {U : Set (Fin n → P.X)}
    (ho : IsOpen U) (hx : x ∈ U) :
    ∃ F : Finset OmegaOne, ∀ y : Fin n → P.X,
      (∀ k, (y k).1 = (x k).1) →
      (∀ k, ∀ a ∈ F, P.code (y k) a = P.code (x k) a) → y ∈ U := by
  obtain ⟨G,V,hv,hs⟩ := isOpen_pi_iff.mp ho x hx
  choose F hf using fun k : G ↦ P.cylinder (hv k.val k.property).1 (hv k.val k.property).2
  refine ⟨Finset.univ.biUnion F,fun y he h ↦ hs ?_⟩
  intro k hk
  exact hf ⟨k,hk⟩ (y k) (he k) fun a ha ↦ h k a
    (Finset.mem_biUnion.mpr ⟨⟨k,hk⟩,Finset.mem_univ _,ha⟩)

/-- Simultaneously prescribe a finite rectangle of bits on any
proper set of sheets, above the level of the starting row. -/
theorem simultaneous {s : Set I} (hs : ∃ i, i ∉ s) (u : Node)
    (F : Finset OmegaOne) (b : I → OmegaOne → Bool) :
    ∃ q, Le P.rows u q ∧ ∀ i ∈ s, ∀ x ∈ P.cone i q, ∀ a ∈ F,
      levels u.1 ≤ a → P.code x a = b i a := by
  choose f hf using fun a ↦ P.independent s hs fun i ↦ b i a
  let g (a : OmegaOne) := if a < levels u.1 then label P.rows u a else f a
  obtain ⟨q,hq,hg⟩ := force_labels P.free F g u (fun _ _ h ↦ (ite_eq_left h).symm)
  refine ⟨q,hq,fun i hi x hx a ha hl ↦ ?_⟩
  obtain ⟨ht,he⟩ := hg a ha
  rw [P.cone_bit hx ht,he,show g a = f a from ite_eq_right hl.not_gt,hf a i hi]

end Family

end TopologyByExample.ProjectivePowers
