/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.IncidenceExtension

/-!
# Orbits and the compact-open topology on the finite extension

The core and the added points are the two homeomorphism orbits when at least
one point is added. The latter orbit is not open. Restriction to the open core
is continuous in the compact-open topology, and each fibre is finite. As the
homeomorphism group of the core is discrete, these fibres are finite open sets
in a T₁ space. Hence the full homeomorphism group is discrete too.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model) (I : Type) [Finite I]

/-- A single core point and the finitely many extra points meet all orbits. -/
public theorem finitelyManyOrbitsZ : FinitelyManyOrbitsSpace (M.Z I) := by
  let rep : Option I → M.Z I
    | none => M.core I (M.pt 1)
    | some i => M.extra I i
  refine ⟨Finite.of_surjective (fun i ↦ Quotient.mk (homeoOrbitSetoid (M.Z I)) (rep i)) ?_⟩
  intro q
  obtain ⟨z, rfl⟩ := Quotient.exists_rep q
  rcases M.casesZ I z with ⟨x, rfl⟩ | ⟨i, rfl⟩
  · obtain ⟨f, hf, _⟩ := M.sharpY.out (M.pt 1) x
    refine ⟨none, Quotient.sound ⟨M.lift I f (Equiv.refl I), ?_⟩⟩
    change M.lift I f _ (M.core I (M.pt 1)) = _
    rw [M.lift_core, hf]
  · exact ⟨some i, rfl⟩

/-- The orbit of any extra point is the nonopen set of all extra points. -/
public theorem notOpenOrbitsZ [Nonempty I] : ¬ OpenOrbitsSpace (M.Z I) := by
  classical
  intro h
  let i := Classical.arbitrary I
  apply M.not_open_extra I
  convert h.out (M.extra I i) using 1
  ext z
  constructor
  · rintro ⟨j, rfl⟩
    exact ⟨M.lift I (Homeomorph.refl _) (Equiv.swap i j), by simp⟩
  · rintro ⟨e, rfl⟩
    obtain ⟨f, σ, rfl⟩ := M.exists_lift I e
    exact ⟨σ i, (M.lift_extra I f σ i).symm⟩

/-- The compact-open topology on homeomorphisms of the extension is discrete. -/
public theorem discreteZ :
    @DiscreteTopology (M.Z I ≃ₜ M.Z I) (compactOpenHomeoTopology (M.Z I)) := by
  let : TopologicalSpace (M.Z I ≃ₜ M.Z I) := compactOpenHomeoTopology (M.Z I)
  let : TopologicalSpace (M.Y ≃ₜ M.Y) := compactOpenHomeoTopology M.Y
  have : DiscreteTopology (M.Y ≃ₜ M.Y) := M.discreteY
  have : T1Space (M.Z I ≃ₜ M.Z I) := t1Space_of_injective_of_continuous
    (f := Homeomorph.toContinuousMap)
    (fun _ _ h ↦ Homeomorph.ext fun x ↦ DFunLike.congr_fun h x) continuous_induced_dom
  choose r σ he using M.exists_lift I
  have hr (e : M.Z I ≃ₜ M.Z I) (x : M.Y) :
      e (M.core I x) = M.core I (r e x) :=
    (congrArg (fun g : M.Z I ≃ₜ M.Z I ↦ g (M.core I x)) (he e)).trans (M.lift_core I _ _ x)
  have hc : Continuous r := by
    rw [continuous_induced_rng, ContinuousMap.continuous_compactOpen]
    intro K hK U hU
    have eq : {e : M.Z I ≃ₜ M.Z I | MapsTo (r e) K U} =
        Homeomorph.toContinuousMap ⁻¹' {g : C(M.Z I, M.Z I) |
          MapsTo g (M.core I '' K) (M.core I '' U)} := by
      ext e
      change MapsTo (r e) K U ↔ MapsTo e (M.core I '' K) (M.core I '' U)
      constructor
      · rintro h _ ⟨x, hx, rfl⟩
        exact ⟨r e x, h hx, (hr e x).symm⟩
      · intro h x hx
        obtain ⟨y, hy, heq⟩ := h (mem_image_of_mem (M.core I) hx)
        exact M.core_inj I (heq.trans (hr e x)) ▸ hy
    change IsOpen {e : M.Z I ≃ₜ M.Z I | MapsTo (r e) K U}
    rw [eq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo (hK.image (M.core_open I).continuous)
      ((M.core_open I).isOpenMap U hU)).preimage continuous_induced_dom
  rw [discreteTopology_iff_isOpen_singleton]
  intro e
  let F := r ⁻¹' {r e}
  have ho : IsOpen F := (isOpen_discrete _).preimage hc
  have hf : F.Finite := by
    apply (finite_range (M.lift I (r e))).subset
    intro g hg
    exact ⟨σ g, by rw [← (show r g = r e from hg)]; exact (he g).symm⟩
  have heF : e ∈ F := rfl
  simpa [inter_eq_right.mpr (singleton_subset_iff.mpr heF)] using
    ho.sdiff (hf.sdiff (t := {e})).isClosed

/-- The extension has a compact-open topological homeomorphism group. -/
public theorem cogZ : CompactOpenHomeoGroup (M.Z I) := by
  let : TopologicalSpace (M.Z I ≃ₜ M.Z I) := compactOpenHomeoTopology (M.Z I)
  have : DiscreteTopology (M.Z I ≃ₜ M.Z I) := M.discreteZ I
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

end TopologyByExample.Spaces.Incidence.Model
