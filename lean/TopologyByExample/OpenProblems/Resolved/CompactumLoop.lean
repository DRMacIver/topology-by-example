/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Loop
public import TopologyByExample.OpenProblems.Resolved.PolyhedronFibre
public import TopologyByExample.OpenProblems.Resolved.CocycleObstruction
import TopologyByExample.OpenProblems.Resolved.ModificationLimit
import Mathlib.Tactic

/-!
# Two-dimensional compacta with prescribed polyhedra as extensors

Let finitely or countably many connected complexes with simplices of at most three vertices be given
such that the edge cocycles with values in a group `A` are coboundaries. There is a compactum of
dimension at most two for which their polyhedra are absolute extensors, together with a map of a
closed subset to a polygonal circle, such that no simplicial map of the circle along which some edge
cocycle with values in `A` has a nonzero sum extends to the compactum.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Modification

open TopologyByExample.OpenProblems.QagtPartQ1 Cocycle NbhdExtensor Polyhedron

theorem exists_compactum_loop {A : Type} [AddCommGroup A] {κ : Type} [Countable κ] [Nonempty κ]
    {m : κ → ℕ} {K : ∀ i, Set (Finset (Fin (m i)))} (hK : ∀ i, IsSimplicialComplex (m i) (K i))
    (hKc : ∀ i, EdgeConnected (K i)) (hK3 : ∀ i, ∀ s ∈ K i, s.card ≤ 3)
    (hKA : ∀ i, EdgeAcyclic A (K i)) :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : CompactSpace X) (_ : MetrizableSpace X)
      (F : Set X) (σ : F → GeomRealization loop), SmallInductiveDimLe 2 X ∧ IsClosed F ∧
      Continuous σ ∧ (∀ i, IsAbsExtensor X (GeomRealization (K i))) ∧
      ∀ (n : ℕ) (Q : Set (Finset (Fin n))) (θ : Fin 13 → Fin n) (g : Fin n → Fin n → A),
        IsSimplicialComplex n Q → (∀ s ∈ loop, s.image θ ∈ Q) → EdgeCocycle Q g →
        ∑ i : Fin 12, g (θ i.castSucc) (θ (i + 1).castSucc) ≠ 0 →
        ¬ ∃ G : X → GeomRealization Q, Continuous G ∧ ∀ x : F, (G x).val = push θ (σ x).val := by
  classical
  obtain ⟨X, _, _, _, π, hX, hπ, hAE, hne⟩ := exists_compactum
    (D := GeomRealization disc) (fun i ↦ isFibre_geomRealization (hK i) (hKc i) (hK3 i))
    (small_geomRealization card_le_of_mem_disc)
  let Γ : Set (GeomRealization disc) := {x | x.val ∈ GeomRealization loop}
  have hΓ : IsClosed Γ := isCompact_geomRealization.isClosed.preimage continuous_subtypeVal
  refine ⟨X, inferInstance, inferInstance, inferInstance, π ⁻¹' Γ,
    fun x ↦ ⟨(π x.val).val, x.property⟩, hX, hΓ.preimage hπ, ?_, hAE, ?_⟩
  · exact (continuous_subtypeVal.comp (hπ.comp continuous_subtypeVal)).subtype_mk _
  rintro n Q θ g hQ hθ hg hsum ⟨G, hG, hGσ⟩
  let h : GeomRealization disc → GeomRealization Q := fun x ↦
    if hx : x.val ∈ GeomRealization loop then ⟨push θ x.val, push_mem hθ hx⟩
    else vert hQ ⟨0, hQ.1⟩
  have hh : ∀ x (hx : x.val ∈ GeomRealization loop), h x = ⟨push θ x.val, push_mem hθ hx⟩ :=
    fun x hx ↦ dite_eq_left hx
  have hhc : ContinuousOn h Γ := by
    rw [continuousOn_iff_continuous_domRestrict]
    have : Continuous fun x : Γ ↦
        (⟨push θ x.val.val, push_mem hθ x.property⟩ : GeomRealization Q) :=
      ((continuous_push θ).comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
    convert this using 1
    exact funext fun x ↦ hh x.val x.property
  obtain ⟨Y, _, ρ, G', hρ, hρc, hρf, hYA, hG', hGρ⟩ := hne A
    (acyclic_geomRealization isSimplicialComplex_disc edgeAcyclic_disc)
    (fun i ↦ acyclic_geomRealization (hK i) (hKA i)) _ Γ h (nbhdExt_geomRealization hQ) hΓ hhc G hG
    fun x hx ↦ (Subtype.ext (hGσ ⟨x, hx⟩)).trans (hh _ hx).symm
  refine not_exists_extension isSimplicialComplex_loop hQ hθ hg
    (fun h' ↦ hsum (sum_eq_zero_of_coboundary h')) hYA hρc
    (fun d ↦ (hρf d).nonempty) (fun d ↦ (hρf d).isPreconnected) loop_subset_disc hG'
    fun y hy ↦ ?_
  rw [hGρ y hy, hh _ hy]

end TopologyByExample.OpenProblems.Resolved.Modification
