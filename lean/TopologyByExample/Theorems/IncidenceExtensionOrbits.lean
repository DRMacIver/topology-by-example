/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.IncidenceExtension
public import TopologyByExample.Theorems.IncidenceExtensionActions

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

namespace TopologyByExample.Spaces.Incidence.Model

/-- The finite extension has the full action by translations and permutations. -/
@[expose] public noncomputable def actionZ (M : Model) (I : Type) [Finite I] :
    M.TranslationAction I (M.Z I) where
  core := M.core I
  extra := M.extra I
  core_inj := M.core_inj I
  extra_inj := M.extra_inj I
  cases := M.casesZ I
  lift := M.lift I
  lift_core := M.lift_core I
  lift_extra := M.lift_extra I
  exists_lift := M.exists_lift I

end TopologyByExample.Spaces.Incidence.Model
