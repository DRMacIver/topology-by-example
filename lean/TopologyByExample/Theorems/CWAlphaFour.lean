/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CWSymmetric
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The α₄ property in CW complexes

Sequential closure takes a compact-finite indexed family to a point-finite
one in a T₁ space with the α₄ property. For the open cells of a CW complex
this gives the point-finite closed cells needed for symmetrizability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Taking sequential closures preserves point-finiteness for a compact-finite
family in a T₁ space with the α₄ property. -/
theorem Alpha.pointFinite_seqClosure [T1Space X] [h : Alpha.Space .four X]
    {ι : Type*} {A : ι → Set X} (hf : ∀ K : Set X, IsCompact K →
      {i | (K ∩ A i).Nonempty}.Finite) (x : X) : {i | x ∈ seqClosure (A i)}.Finite := by
  classical
  by_contra hi
  have hs : {i | x ∈ A i}.Finite :=
    (hf _ (isCompact_singleton (x := x))).subset fun _ hx ↦ ⟨x, rfl, hx⟩
  let e := (Set.Infinite.sdiff hi hs).natEmbedding _
  choose u hu ht using fun n ↦ (e n).property.1
  have hi' (n) : (range (u n)).Infinite := by
    intro hfin
    have hmem := hfin.isClosed.mem_of_tendsto (ht n)
      (Eventually.of_forall fun m ↦ mem_range_self m)
    obtain ⟨m, hm⟩ := hmem
    exact (e n).property.2 (hm ▸ hu n m)
  have hc (n) : Alpha.Converges x (range (u n)) := by
    intro V hv
    have hfin : (u n ⁻¹' V)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact ht n hv)
    exact (hfin.image (u n)).subset (by rintro _ ⟨⟨m, rfl⟩, hm⟩; exact ⟨m, hm, rfl⟩)
  obtain ⟨B, -, -, -, hb, hk⟩ := h.out x (fun n ↦ range (u n))
    (fun n ↦ ⟨countable_range _, hi' n, hc n⟩) (by simp)
  have ht' : Tendsto (Subtype.val : B → X) cofinite (𝓝 x) := by
    intro V hv
    exact mem_cofinite.mpr (((hb V hv).preimage Subtype.val_injective.injOn).subset
      fun b h ↦ ⟨b.property, h⟩)
  have hfin := (hf _ ht'.isCompact_insert_range_of_cofinite).preimage
    (Subtype.val_injective.comp e.injective).injOn
  apply hk
  apply hfin.subset
  rintro n ⟨_, ⟨m, rfl⟩, hm⟩
  exact ⟨u n m, Or.inr ⟨⟨_, hm⟩, rfl⟩, hu n m⟩

/-- An α₄ CW complex is weakly first countable. -/
theorem CWComplexes.weak_of_alphaFour [h : CWComplexSpace X] [Alpha.Space .four X] :
    RadialMore.Weak X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  apply CWComplexes.cw_symmetrizable_iff_weak.mp
  apply CWComplexes.cw_symmetrizable_of_pointFinite_closedCells
  intro x
  simp_rw [← CWComplexes.cw_seqClosure_openCell]
  exact Alpha.pointFinite_seqClosure (A := fun c : Σ n, cw.cell n ↦ CWComplexes.cwOpenCell c.1 c.2)
    (fun _ ↦ CWComplexes.cw_isCompact_finite_openCells) x

end TopologyByExample

end
