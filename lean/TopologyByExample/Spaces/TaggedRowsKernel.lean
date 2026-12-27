/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsLocal
public import TopologyByExample.Theorems.SigmaStabilitySeparation
public import TopologyByExample.Theorems.SparseTwin058
public import Mathlib.GroupTheory.QuotientGroup.Defs

/-!
# A normal subgroup for a locally constant map

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Factor

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PSpace G]

variable {Y : Type} (F : G → Y)

/-- Elements undetectable by F even after arbitrary left and right translations. -/
def kernel : Subgroup G where
  carrier := {u | ∀ a b, F (a * u * b) = F (a * b)}
  one_mem' := by intro a b; rw [mul_one]
  mul_mem' := by
    intro x y hx hy a b
    rw [← mul_assoc, hy (a * x) b, hx a b]
  inv_mem' := by
    intro x hx a b
    simpa only [inv_mul_cancel_right] using (hx (a * x⁻¹) b).symm

instance : (kernel F).Normal where
  conj_mem x hx g := by
    intro a b
    simpa only [mul_assoc, mul_inv_cancel_left] using hx (a * g) (g⁻¹ * b)

variable [LindelofSpace G] {F}

theorem neighbourhood (hf : Local F) : (kernel F : Set G) ∈ 𝓝 (1 : G) := by
  have : LindelofSpace (G × G) := PSpace.lindelofSpace_prod
  let f (p : (G × G) × G) := p.1.1 * p.2 * p.1.2
  let g (p : (G × G) × G) := p.1.1 * p.1.2
  have h₁ : Continuous f := (continuous_fst.fst.mul continuous_snd).mul continuous_fst.snd
  have h₂ : Continuous g := continuous_fst.fst.mul continuous_fst.snd
  let E := {p | F (f p) = F (g p)}
  have he : IsOpen E := by
    apply isOpen_iff_mem_nhds.mpr
    intro p hp
    exact mem_of_superset (inter_mem (h₁.continuousAt (hf (f p))) (h₂.continuousAt (hf (g p))))
      fun z hz ↦ hz.1.trans (hp.trans hz.2.symm)
  have hh (p : G × G) : (p, 1) ∈ E := by simp [E, f, g]
  exact mem_of_superset (SigmaStability.open_tube he hh) fun _ h a b ↦ h (a, b)

theorem quotient_local (hf : Local F) : Local (QuotientGroup.mk' (kernel F)) := by
  intro x
  have h : Continuous (fun y : G ↦ x⁻¹ * y) := continuous_const.mul continuous_id
  have hs : (kernel F : Set G) ∈ 𝓝 (x⁻¹ * x) := by rw [inv_mul_cancel]; exact neighbourhood hf
  refine mem_of_superset (h.continuousAt hs) fun y hy ↦ ?_
  exact (QuotientGroup.mk'_eq_mk' (kernel F) |>.mpr ⟨_, hy, mul_inv_cancel_left x y⟩).symm

theorem quotient_countable (hf : Local F) : Countable (G ⧸ kernel F) := by
  let p := QuotientGroup.mk' (kernel F)
  obtain ⟨C, hc, h⟩ := LindelofSpace.elim_nhds_subcover _ (quotient_local hf)
  apply countable_univ_iff.mp
  apply (hc.image p).mono
  intro y _
  obtain ⟨x, rfl⟩ := QuotientGroup.mk'_surjective (kernel F) y
  obtain ⟨c, hC, he⟩ := mem_iUnion₂.mp (h.symm ▸ mem_univ x)
  exact ⟨c, hC, he.symm⟩

end Factor

end TopologyByExample.TaggedRows
