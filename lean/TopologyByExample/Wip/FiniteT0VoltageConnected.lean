/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.FiniteT0Voltage
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Components and fundamental groups of labelled coverings

Based holonomy is a homomorphism to the labelling group. A path upstairs between
two points of the same fibre projects to a loop, and each loop lifts from every
point of the fibre. Thus two coordinates belong to the same component exactly
when they represent the same left coset of the image. If the base is connected,
every component meets the chosen fibre. At any lift, projection identifies the
fundamental group with the kernel of holonomy.

See Cianci, arXiv:1907.02624, Theorem 3.14.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.EdgePath.Voltage

open CategoryTheory

universe u v

variable {X : Type u} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  {G : Type v} [Group G] {L : Edge X → G} (hL : IsCocycle L)

/-- The holonomy homomorphism at a basepoint. -/
noncomputable def basedHolonomy (x : X) : FundamentalGroup X x →* G where
  toFun g := (holonomy hL).map g.asHom
  map_one' := (holonomy hL).map_id _
  map_mul' g k := (holonomy hL).map_comp k.asHom g.asHom

/-- The homomorphism on fundamental groups induced by the covering projection. -/
noncomputable def projectionHom (p : Voltage hL) :
    FundamentalGroup (Voltage hL) p →* FundamentalGroup X p.proj :=
  FundamentalGroup.map ⟨proj, (isCoveringMap hL).continuous⟩ p

theorem projectionHom_injective (p : Voltage hL) : Function.Injective (projectionHom hL p) := by
  intro f g h
  exact End.ext ((isCoveringMap hL).injective_path_homotopic_map p p (congrArg End.asHom h))

/-- The loops that lift to loops are exactly those in the kernel. -/
theorem range_projectionHom (p : Voltage hL) :
    (projectionHom hL p).range = (basedHolonomy hL p.proj).ker := by
  ext g
  constructor
  · rintro ⟨f, rfl⟩
    exact (holonomy_proj hL f.asHom).trans (inv_mul_cancel _)
  · intro h
    have hm : g.asHom ∈ Set.range (fun δ : Path.Homotopic.Quotient p p ↦
        δ.map ⟨proj, (isCoveringMap hL).continuous⟩) := by
      rw [range_loops]
      exact h
    obtain ⟨δ, hδ⟩ := hm
    exact ⟨End.of δ, End.ext hδ⟩

/-- The fundamental group at a lift is isomorphic to the kernel of holonomy. -/
noncomputable def fundamentalGroupEquivKer (p : Voltage hL) :
    FundamentalGroup (Voltage hL) p ≃* (basedHolonomy hL p.proj).ker :=
  (MonoidHom.ofInjective (projectionHom_injective hL p)).trans
    (MulEquiv.subgroupCongr (range_projectionHom hL p))

/-- Two points over the same basepoint lie in the same component precisely when
their coordinates determine the same left coset. -/
theorem component_eq_iff (x : X) (g k : G) :
    ConnectedComponents.mk (⟨x, g⟩ : Voltage hL) = ConnectedComponents.mk ⟨x, k⟩ ↔
      g⁻¹ * k ∈ (basedHolonomy hL x).range := by
  rw [eq_comm, ConnectedComponents.coe_eq_coe, connectedComponent_eq_iff_joined]
  constructor
  · rintro ⟨δ⟩
    exact ⟨End.of ((Path.Homotopic.Quotient.mk δ).map ⟨proj, (isCoveringMap hL).continuous⟩),
      holonomy_proj hL (.mk δ)⟩
  · rintro ⟨γ, hγ⟩
    obtain ⟨δ, -⟩ := (exists_lift_iff hL ⟨x, k⟩ ⟨x, g⟩ γ.asHom).mpr hγ
    obtain ⟨δ⟩ := δ
    exact ⟨δ⟩

variable [ConnectedSpace X]

/-- Every connected component meets the fibre over the chosen point. -/
theorem surjective_fiber_component (x : X) :
    Function.Surjective (fun g : G ↦ ConnectedComponents.mk (⟨x, g⟩ : Voltage hL)) := by
  have : PathConnectedSpace X := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  intro c
  obtain ⟨p, rfl⟩ := ConnectedComponents.surjective_coe c
  obtain ⟨γ⟩ := PathConnectedSpace.joined p.proj x
  let e : proj (hL := hL) ⁻¹' {p.proj} := ⟨p, rfl⟩
  let q := (isCoveringMap hL).monodromy (.mk γ) e
  obtain ⟨δ⟩ := (isCoveringMap hL).liftPathQuotient (.mk γ) e
  have he : (⟨x, q.val.coord⟩ : Voltage hL) = q.val := Voltage.ext q.property.symm rfl
  refine ⟨q.val.coord, ?_⟩
  dsimp only
  rw [he, eq_comm, ConnectedComponents.coe_eq_coe, connectedComponent_eq_iff_joined]
  exact ⟨δ⟩

/-- Components correspond to left cosets of the holonomy image. -/
noncomputable def cosetsEquivComponents (x : X) :
    (G ⧸ (basedHolonomy hL x).range) ≃ ConnectedComponents (Voltage hL) := by
  let f : (G ⧸ (basedHolonomy hL x).range) → ConnectedComponents (Voltage hL) :=
    Quotient.lift (fun g ↦ ConnectedComponents.mk (⟨x, g⟩ : Voltage hL))
      (fun g k h ↦ (component_eq_iff hL x g k).mpr (QuotientGroup.leftRel_apply.mp h))
  refine Equiv.ofBijective f ⟨?_, ?_⟩
  · intro a b
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective a
    obtain ⟨k, rfl⟩ := QuotientGroup.mk_surjective b
    exact fun h ↦ QuotientGroup.eq.mpr ((component_eq_iff hL x g k).mp h)
  · intro c
    obtain ⟨g, hg⟩ := surjective_fiber_component hL x c
    exact ⟨QuotientGroup.mk g, hg⟩

/-- The number of components is the index of the holonomy image. -/
theorem card_components (x : X) :
    Nat.card (ConnectedComponents (Voltage hL)) = (basedHolonomy hL x).range.index :=
  Nat.card_congr (cosetsEquivComponents hL x).symm

/-- The total space is connected exactly when based holonomy is onto. -/
theorem connected_iff_surjective (x : X) :
    ConnectedSpace (Voltage hL) ↔ Function.Surjective (basedHolonomy hL x) := by
  constructor
  · intro h g
    have hg := (component_eq_iff hL x 1 g).mp (Subsingleton.elim _ _)
    rw [inv_one, one_mul] at hg
    exact hg
  · intro h
    rw [← pathConnectedSpace_iff_connectedSpace, pathConnectedSpace_iff]
    refine ⟨⟨⟨x, 1⟩⟩, fun p q ↦ ?_⟩
    rw [← connectedComponent_eq_iff_joined, ← ConnectedComponents.coe_eq_coe]
    obtain ⟨g, hg⟩ := surjective_fiber_component hL x (ConnectedComponents.mk p)
    obtain ⟨k, hk⟩ := surjective_fiber_component hL x (ConnectedComponents.mk q)
    exact hg.symm.trans (((component_eq_iff hL x g k).mpr (h _)).trans hk)

assert_standard_axioms fundamentalGroupEquivKer
assert_standard_axioms cosetsEquivComponents
assert_standard_axioms connected_iff_surjective

end TopologyByExample.FinitePoset.EdgePath.Voltage
