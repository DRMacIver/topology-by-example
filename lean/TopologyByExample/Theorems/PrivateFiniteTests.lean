/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateRestriction
import all TopologyByExample.Theorems.PrivateRestriction
import all TopologyByExample.Theorems.PrivateOrbits

/-!
# Testing homeomorphisms by finitely many fixed points

Every isolated leaf determines its projection to a Kolmogorov base.
If fixing finitely many points controls each compact-open condition,
a family with locally constant leaf images restricts to a continuous
family in the compact-open topology on the base. Both group operations
are then continuous on the homeomorphisms of the private extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.PrivateExtension

variable {X : Type} [TopologicalSpace X] [T0Space X]

local notation "Y" => PrivateExtension X

local instance {Z : Type} [TopologicalSpace Z] :
    TopologicalSpace (Z ≃ₜ Z) := compactOpenHomeoTopology Z

private theorem project_restrict (e : Y ≃ₜ Y) (z : Y) :
    proj (e z) = restrictHomeomorph e (proj z) := by
  have step (g : Y ≃ₜ Y) (w : Y) : proj (g w) ⤳ restrictHomeomorph g (proj w) := by
    have hw : w ⤳ base (proj w) :=
      specializes_iff_forall_open.mpr fun _ ho h ↦ expand_subset ho h
    exact (hw.map g.continuous).map continuous_proj
  have back := (step e.symm (e z)).map (restrictHomeomorph e).continuous
  rw [e.symm_apply_apply] at back
  change _ ⤳ restrictHomeomorph e ((restrictHomeomorph e).symm (proj (e z))) at back
  rw [Homeomorph.apply_symm_apply] at back
  exact inseparable_iff_eq.mp ((step e z).antisymm back)

variable (h : ∀ K : Set X, IsCompact K → ∀ U : Set X, IsOpen U → K ⊆ U →
  ∃ F : Set X, F.Finite ∧ ∀ e : X ≃ₜ X, (∀ z ∈ F, e z = z) → MapsTo e K U)

include h

private theorem continuous_of_leaves {T : Type} [TopologicalSpace T] {f : T → (Y ≃ₜ Y)}
    (hl : ∀ t z, IsOpen ({z} : Set Y) → ∀ᶠ s in 𝓝 t, f s z = f t z) :
    Continuous f := by
  let g := restrictHomeomorph ∘ f
  have hg (t : T) (x : X) : ∀ᶠ s in 𝓝 t, g s x = g t x := by
    filter_upwards [hl t (leaf x true) (open_leaf x true)] with s hs
    have he := congrArg proj hs
    rw [project_restrict, project_restrict] at he
    exact he
  refine continuous_of_restrict ?_ hl
  rw [continuous_induced_rng]
  rw [continuous_iff_continuousAt]
  intro t
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hk U ho hx
  obtain ⟨F, hF, htest⟩ := h K hk ((g t) ⁻¹' U) (ho.preimage (g t).continuous) hx
  have he := (eventually_all_finite hF).mpr fun z _ ↦ hg t z
  filter_upwards [he] with s hp
  have hfix (z : X) (hz : z ∈ F) : ((g s).trans (g t).symm) z = z :=
    (g t).symm_apply_eq.mpr (hp z hz)
  intro x hx
  have hu : g t ((g t).symm (g s x)) ∈ U := htest _ hfix hx
  rwa [Homeomorph.apply_symm_apply] at hu

/-- A finite point stabiliser inside each compact-open test at the identity
suffices for the private extension. -/
public theorem compactOpen_of_compact_tests : CompactOpenHomeoGroup (PrivateExtension X) := by
  constructor
  · apply continuous_of_leaves h
    rintro ⟨f, g⟩ z hz
    have ho : IsOpen ({f z} : Set Y) := by rw [← image_singleton, f.isOpen_image]; exact hz
    filter_upwards [(continuous_fst.continuousAt (x := (f, g))).tendsto
      (eventually_fixed f z hz), (continuous_snd.continuousAt (x := (f, g))).tendsto
      (eventually_fixed g (f z) ho)] with p hp hq
    change p.2 (p.1 z) = g (f z)
    rw [show p.1 z = f z from hp]
    exact hq
  · apply continuous_of_leaves h
    intro f z hz
    have ho : IsOpen ({f.symm z} : Set Y) := by
      rw [← image_singleton, f.symm.isOpen_image]
      exact hz
    filter_upwards [eventually_fixed f (f.symm z) ho] with g hg
    exact g.symm_apply_eq.mpr (by simpa using hg.symm)

omit h in
/-- It suffices to control the images of neighbourhoods by finite point stabilisers. -/
public theorem compactOpen_of_finite_tests
    (ht : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ F : Set X, F.Finite ∧ ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
        ∀ e : X ≃ₜ X, (∀ z ∈ F, e z = z) → MapsTo e V U) :
    CompactOpenHomeoGroup (PrivateExtension X) := by
  apply compactOpen_of_compact_tests
  intro K hk U ho hku
  choose F hf V hv hx hm using fun x : K ↦ ht x U ho (hku x.property)
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover V hv
    (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx _⟩)
  refine ⟨⋃ i ∈ s, F i, s.finite_toSet.biUnion fun i _ ↦ hf i, ?_⟩
  intro e he x hx
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs hx)
  exact hm i e (fun z hz ↦ he z (mem_iUnion₂.mpr ⟨i, hi, hz⟩)) hxi

end TopologyByExample.PrivateExtension
