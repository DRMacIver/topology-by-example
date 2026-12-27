/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Aspherical
public import TopologyByExample.Spaces.KanThurston.BandHomology
public import TopologyByExample.Spaces.KanThurston.Extension

/-!
# Preserving acyclic envelopes

Keep an aspherical order together with an order map to an acyclic
aspherical order that permits extensions of actions. If the attaching
domain has such an envelope mapping compatibly to the ambient order
and admitting extensions there, the passage to this second envelope
also has an acyclic aspherical envelope.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.KanThurston

open FinitePoset CWComplexes

variable {X Y W R H J K : Type} [PartialOrder X] [PartialOrder Y] [PartialOrder W]
    [PartialOrder R] [PartialOrder H] [PartialOrder J]
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace W]
    [TopologicalSpace R] [TopologicalSpace H] [TopologicalSpace J]

/-- An aspherical source with an acyclic aspherical target, allowing
every flat labelling of the source to extend as an action. -/
structure Envelope (u : X →o W) : Prop where
  /-- The domain is aspherical. -/
  domain : AsphericalSpace X
  /-- The ambient order is aspherical. -/
  target : AsphericalSpace W
  /-- It also has the homology of a point. -/
  acyclic : AcyclicSpace W
  /-- The comparison map admits extensions of actions. -/
  actions : Extends u

variable [Topology.IsUpperSet X] [Topology.IsUpperSet Y] [Topology.IsUpperSet W]
    [Topology.IsUpperSet R] {u : X →o W}

omit [TopologicalSpace X] [TopologicalSpace Y] [Topology.IsUpperSet X] [Topology.IsUpperSet Y] in
theorem Extends.iso (a : X ≃o Y) : Extends (⟨a, a.monotone⟩ : X →o Y) :=
  Extends.of_leftInverse ⟨a.symm, a.symm.monotone⟩ a.symm_apply_apply

theorem Envelope.congr (hu : Envelope u) {v : R →o Y} (a : X ≃o R) (b : W ≃o Y)
    (e : ∀ x, v (a x) = b (u x)) : Envelope v := by
  refine ⟨(Homeomorph.asphericalSpace_iff (homeomorphOfOrderIso a)).mp hu.domain,
    (Homeomorph.asphericalSpace_iff (homeomorphOfOrderIso b)).mp hu.target,
    (HomologyIso.homeomorph ℤ (homeomorphOfOrderIso b)).acyclic_iff.mp hu.acyclic, ?_⟩
  let t : W →o Y := ⟨b, b.monotone⟩
  let s : R →o X := ⟨a.symm, a.symm.monotone⟩
  have he : v = t.comp (u.comp s) := by
    refine OrderHom.ext _ _ (funext fun r ↦ ?_)
    obtain ⟨x, rfl⟩ := a.surjective r
    change v (a x) = b (u (a.symm (a x)))
    rw [e, a.symm_apply_apply]
  rw [he]
  exact (Extends.iso b).comp (hu.actions.comp (Extends.iso a.symm))

variable [Topology.IsUpperSet J] [Topology.IsUpperSet H] [Nonempty K]
  [ContractibleSpace J] [AsphericalSpace H] [AcyclicSpace H]

/-- The passage to the second envelope maps to the band attached to the
first. The loop in H ensures the resulting map again admits extensions. -/
theorem Envelope.attach (hu : Envelope u) (E : RisingLoop J H K) (hJ : Splits J)
    (f : R →o X) {g : R →o Y} {v : Y →o W} (hg : Envelope g) (hv : Extends v)
    (e : ∀ x, v (g x) = u (f x)) : Envelope (E.wind f g u v e) := by
  have := hu.domain
  have := hu.target
  have := hu.acyclic
  have := hg.domain
  have := hg.target
  have := contractible_aspherical (X := J)
  have hR : Detects (u.comp f) := by
    rw [show u.comp f = v.comp g from (OrderHom.ext _ _ (funext e)).symm]
    exact (hv.comp hg.actions).detects
  exact ⟨Passage.aspherical f g E.l E.r hJ e hu.actions.detects hv.detects hR,
    Band.aspherical _ E.b hR, Band.acyclic _ E.b, E.wind_extends f g e hJ hu.actions hv⟩

end TopologyByExample.KanThurston
