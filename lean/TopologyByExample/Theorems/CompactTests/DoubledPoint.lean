/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import TopologyByExample.Theorems.LinesWithOrigins
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Tactic.TypeStar

/-!
# Compact Hausdorff probes of a space with two origins

The sheets at a nonisolated point have no common injective factor through a Hausdorff
space. When the original space is T₁, every compact Hausdorff probe lifts to the disjoint
sum of the two sheets after precomposition with a compact Hausdorff surjection. This
lifting argument works for any map with continuous sections on a finite open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology

universe u v w

namespace TopologyByExample.CondensedTopology.Charts

open WithOrigins

variable {X : Type u} {p : X} {I : Type v} {i j : I}

/-- The equalizer of distinct charts is the complement of the split point. -/
theorem chart_equalizer (hij : i ≠ j) :
    {x | (chart i : X → WithOrigins X p I) x = chart j x} = {p}ᶜ := by
  ext x
  exact ⟨fun h e ↦ hij ((mk_eq_mk_iff.mp h).2 e), fun h ↦ mk_eq_mk_of_ne h i j⟩

variable [TopologicalSpace X]

/-- A sheet as a continuous map. -/
def sheet (p : X) (i : I) : C(X, WithOrigins X p I) :=
  ⟨chart i, continuous_chart i⟩

/-- Postcomposition by a sheet is injective on probes from any space. -/
theorem sheet_comp_injective (p : X) (i : I) (S : Type w) [TopologicalSpace S] :
    Function.Injective (fun f : C(S, X) ↦ (sheet p i).comp f) :=
  fun _ _ h ↦ (ContinuousMap.cancel_left (f := sheet p i) (chart_injective i)).mp h

/-- For distinct sheets at a nonisolated point, the coincidence set is not closed. -/
theorem not_isClosed_equalizer [(𝓝[≠] p).NeBot] (hij : i ≠ j) :
    ¬IsClosed {x | (sheet p i) x = (sheet p j) x} := by
  change ¬IsClosed {x | (chart i : X → WithOrigins X p I) x = chart j x}
  rw [chart_equalizer hij, isClosed_compl_iff]
  exact not_isOpen_singleton p

/-- The charts cannot both factor continuously through one injection from a Hausdorff
space. Even continuity of the injection itself is unnecessary. -/
theorem no_common_factor [(𝓝[≠] p).NeBot] (hij : i ≠ j)
    {H : Type w} [TopologicalSpace H] [T2Space H]
    (m : H → WithOrigins X p I) (hm : Function.Injective m) :
    ¬∃ a b : C(X, H), m ∘ a = sheet p i ∧ m ∘ b = sheet p j := by
  rintro ⟨a, b, ha, hb⟩
  apply not_isClosed_equalizer (p := p) hij
  rw [← ha, ← hb]
  simp only [Function.comp_apply, hm.eq_iff]
  exact isClosed_eq a.continuous b.continuous

section Lifting

variable {S : Type w} [TopologicalSpace S] [CompactSpace S] [T2Space S]

/-- Continuous sections on a finite open cover suffice to lift every compact Hausdorff
probe after pulling it back along a compact Hausdorff surjection of the same universe. -/
theorem exists_lift_of_finite_sections {Y : Type v} [TopologicalSpace Y] (q : C(X, Y))
    {ι : Type*} [Finite ι] (U : ι → Set Y) (ho : ∀ i, IsOpen (U i))
    (hc : ⋃ i, U i = univ) (s : ∀ i, C(U i, X)) (hs : ∀ i (y : U i), q (s i y) = y)
    (f : C(S, Y)) :
    ∃ (T : Type w) (_ : TopologicalSpace T), CompactSpace T ∧ T2Space T ∧
      ∃ (r : C(T, S)) (g : C(T, X)), Function.Surjective r ∧ q.comp g = f.comp r := by
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin ι
  have hcov : ⋃ i, f ⁻¹' U (e.symm i) = univ := by
    rw [← preimage_iUnion, e.symm.surjective.iUnion_comp U, hc, preimage_univ]
  obtain ⟨V, hV, hclosed, hsub⟩ := exists_iUnion_eq_closed_subset
    (fun i ↦ (ho (e.symm i)).preimage f.continuous) (fun _ ↦ toFinite _) hcov
  have : ∀ i, CompactSpace (V i) :=
    fun i ↦ isCompact_iff_compactSpace.mp (hclosed i).isCompact
  let r : C((Σ i, V i), S) :=
    ⟨fun t ↦ t.2.val, continuous_sigma fun _ ↦ continuous_subtypeVal⟩
  let piece (i : Fin n) : C(V i, U (e.symm i)) :=
    ⟨fun x ↦ ⟨f x.val, hsub i x.property⟩,
      (f.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  let g : C((Σ i, V i), X) :=
    ⟨fun t ↦ s (e.symm t.1) (piece t.1 t.2), continuous_sigma fun i ↦
      (s (e.symm i)).continuous.comp (piece i).continuous⟩
  refine ⟨Σ i, V i, inferInstance, inferInstance, inferInstance, r, g, ?_, ?_⟩
  · intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hV.symm ▸ mem_univ x : x ∈ ⋃ i, V i)
    exact ⟨⟨i, x, hi⟩, rfl⟩
  · exact ContinuousMap.ext fun t ↦ hs (e.symm t.1) (piece t.1 t.2)

/-- The map from the two disjoint copies of the original space to the doubled space. -/
def coverMap (p : X) : C(X ⊕ X, WithOrigins X p Bool) :=
  ⟨Sum.elim (chart false) (chart true), (continuous_chart false).sumElim (continuous_chart true)⟩

/-- After doubling a point of a T₁ space, every compact Hausdorff probe lifts to the
two disjoint sheets after precomposition with a compact Hausdorff surjection. -/
theorem exists_lift_coverMap [T1Space X] (f : C(S, WithOrigins X p Bool)) :
    ∃ (T : Type w) (_ : TopologicalSpace T), CompactSpace T ∧ T2Space T ∧
      ∃ (r : C(T, S)) (g : C(T, X ⊕ X)), Function.Surjective r ∧
        (coverMap p).comp g = f.comp r := by
  let side : Bool → C(X, X ⊕ X)
    | false => ⟨Sum.inl, continuous_inl⟩
    | true => ⟨Sum.inr, continuous_inr⟩
  let U (i : Bool) := range (chart i : X → WithOrigins X p Bool)
  let s (i : Bool) : C(U i, X ⊕ X) := ⟨fun y ↦ side i (proj y.val),
    (side i).continuous.comp (continuous_proj.comp continuous_subtypeVal)⟩
  refine exists_lift_of_finite_sections (coverMap p) U isOpen_range_chart iUnion_range_chart s ?_ f
  rintro i ⟨_, x, rfl⟩
  cases i <;> rfl

end Lifting

end TopologyByExample.CondensedTopology.Charts
