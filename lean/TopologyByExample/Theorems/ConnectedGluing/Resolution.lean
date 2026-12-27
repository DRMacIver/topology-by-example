/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedGluing.ThinSeed
public import TopologyByExample.Theorems.ConnectedGluing.Gluing
public import TopologyByExample.Theorems.ConnectedGluing.Light
public import TopologyByExample.Theorems.ConnectedGluing.Connection
public import TopologyByExample.Theorems.ConnectedGluing.Rows
public import TopologyByExample.Theorems.BiconnectedObstructions

/-!
# Light Polish resolutions of countable carriers

Every nontrivial countable first-countable connected T₁ carrier has a
connected Polish space mapping continuously onto it with totally disconnected
fibres. This particular construction always contains two disjoint nondegenerate
connected regions, even though removing its closed discrete set of reference
points leaves a totally disconnected space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ConnectedGluing

namespace Schedule

variable {s : Seed} {Y : Type} [TopologicalSpace Y] (t : Schedule s Y) (a : Atlas s t.attach)
  [Nontrivial Y] [ConnectedSpace Y] [T1Space Y]

/-- A dense family of reference labels makes a region nondegenerate. -/
lemma region_nontrivial {A : Set Y} (ha : Dense A) (L : Set Y) :
    (t.region a L A).Nontrivial := by
  obtain ⟨z, hz⟩ := ha.nonempty
  obtain ⟨w, hw, hn⟩ := (ha.sdiff_finite (finite_singleton z)).nonempty
  exact ⟨_, t.region_root a hw, _, t.region_root a hz,
    fun h ↦ hn (t.injective_root (a.injective h))⟩

variable [Countable Y] [FirstCountableTopology Y]

/-- The construction always contains disjoint nontrivial connected subsets,
regardless of the choices made in the fans or in the compatible metric. -/
theorem two_regions :
    ∃ A B : Set a.X, IsConnected A ∧ IsConnected B ∧ A.Nontrivial ∧ B.Nontrivial ∧
      Disjoint A B := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Y
  obtain ⟨A, ha, hb⟩ := split_dense (g := id) (denseRange_id (X := Y))
  rw [image_id] at ha hb
  exact ⟨_, _, t.region_connected a (singleton_nonempty x) ha,
    t.region_connected a (singleton_nonempty y) hb,
    t.region_nontrivial a ha _, t.region_nontrivial a hb _,
    t.region_disjoint a (disjoint_singleton.mpr hxy) disjoint_compl_right⟩

/-- No resolution of this form is biconnected. -/
theorem not_biconnected : ¬ BiconnectedSpace a.X := by
  intro h
  obtain ⟨A, B, ha, hb, hn, hm, hd⟩ := t.two_regions a
  exact (BiconnectedSpace.subsingleton_or_subsingleton ha.2 hb.2 hd).elim
    hn.not_subsingleton hm.not_subsingleton

end Schedule

/-- A connected, completely metrized Polish light resolution of any nontrivial
countable first-countable connected T₁ carrier. The kernel equivalence is
closed if the carrier is Hausdorff. There is a countable closed discrete
dispersion set consisting of a single representative of each fibre.
Nevertheless the resolution is never biconnected. -/
theorem exists_resolution (Y : Type) [TopologicalSpace Y] [Nontrivial Y] [Countable Y]
    [FirstCountableTopology Y] [ConnectedSpace Y] [T1Space Y] :
    ∃ (X : Type) (_ : MetricSpace X) (p : X → Y) (r : Y → X),
      CompleteSpace X ∧ PolishSpace X ∧ Nontrivial X ∧ ConnectedSpace X ∧
      Continuous p ∧ Surjective p ∧
      (∀ y, IsClosed (p ⁻¹' {y}) ∧ IsTotallyDisconnected (p ⁻¹' {y})) ∧
      (T2Space Y → IsClosed {u : X × X | p u.1 = p u.2}) ∧
      LeftInverse p r ∧ (range r).Countable ∧ IsClosed (range r) ∧ IsDiscrete (range r) ∧
      IsTotallyDisconnected (range r)ᶜ ∧ ¬ BiconnectedSpace X ∧
      ∃ A B : Set X, IsConnected A ∧ IsConnected B ∧ A.Nontrivial ∧ B.Nontrivial ∧
        Disjoint A B := by
  obtain ⟨s⟩ := Thin.exists_seed
  obtain ⟨t⟩ := Schedule.exists_schedule s Y
  obtain ⟨a, p, hp, hc, -⟩ := Atlas.exists_labelled s t.attach t.injective_attach
    t.pieceLabel t.continuous_pieceLabel t.label t.pieceLabel_port
  let r := a.core ∘ t.root
  have hr : LeftInverse p r := fun y ↦ (hc (t.root y)).trans (t.label_root y)
  have hsub : range r ⊆ range a.core := t.roots_subset a
  refine ⟨a.X, a.metric, p, r, a.complete, inferInstance, hr.surjective.nontrivial,
    t.connected a, hp, hr.surjective, fun y ↦ ⟨isClosed_singleton.preimage hp, t.light a hc y⟩,
    ?_, hr, countable_range _, isClosed_of_subset_discrete_closed hsub a.discrete a.closed,
    a.discrete.mono hsub, t.dispersion a, t.not_biconnected a, t.two_regions a⟩
  intro hy
  exact isClosed_eq (hp.comp continuous_fst) (hp.comp continuous_snd)

end TopologyByExample.ConnectedGluing
