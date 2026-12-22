/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanOrderCharts

/-!
# Coverings from group-valued edge labels

Along an increasing edge, multiply the group coordinate on the right by its label.
The triangle law makes successive lifts agree with the direct lift, so the projection
is an order covering. A path lifts between two given points exactly when its holonomy
is the quotient of their coordinates. Thus surjective holonomy gives a path connected
cover, and the loops upstairs are the kernel of the holonomy downstairs.

The construction and the lifting criterion are adapted from `FiniteT0Voltage`, written by
Codex (OpenAI's AI model) working under the direction of Deklan Webster.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.EdgePath

universe u v

variable {X : Type u} [PartialOrder X] {G : Type v} [Group G] {L : Edge X → G}

/-- Points in the covering associated to a cocycle. -/
@[ext]
structure LabelledCover (hL : IsCocycle L) where
  /-- Projection to the base poset. -/
  proj : X
  /-- Coordinate in the fibre. -/
  coord : G

namespace LabelledCover

variable (hL : IsCocycle L)

noncomputable instance : PartialOrder (LabelledCover hL) where
  le p q := p.proj ≤ q.proj ∧ p.coord * eps L p.proj q.proj = q.coord
  le_refl p := ⟨le_rfl, by simp⟩
  le_trans p q r hpq hqr := ⟨hpq.1.trans hqr.1, by
    rw [← eps_mul hL hpq.1 hqr.1, ← mul_assoc, hpq.2, hqr.2]⟩
  le_antisymm p q hpq hqp := by
    have h := le_antisymm hpq.1 hqp.1
    exact LabelledCover.ext h (by simpa only [h, eps_self, mul_one] using hpq.2)

noncomputable instance : TopologicalSpace (LabelledCover hL) := Topology.upperSet _
instance : Topology.IsUpperSet (LabelledCover hL) := ⟨rfl⟩

theorem le_iff (p q : LabelledCover hL) :
    p ≤ q ↔ p.proj ≤ q.proj ∧ p.coord * eps L p.proj q.proj = q.coord := Iff.rfl

/-- The triangle law gives order reflection above each point, and cancellation gives
uniqueness of downward lifts. -/
theorem isOrderCovering : IsOrderCovering (proj (hL := hL)) := by
  refine ⟨fun _ _ h ↦ h.1, ?_, ?_, ?_, ?_⟩
  · intro a x y hx hy hxy
    exact ⟨hxy, by rw [← hx.2, mul_assoc, eps_mul hL hx.1 hxy, hy.2]⟩
  · intro a x hx
    exact ⟨⟨x, a.coord * eps L a.proj x⟩, ⟨hx, rfl⟩, rfl⟩
  · intro a x y hx hy hxy
    refine LabelledCover.ext hxy (mul_right_cancel (b := eps L y.proj a.proj) ?_)
    rw [← hxy, hx.2, hxy, hy.2]
  · intro a x hx
    exact ⟨⟨x, a.coord * (eps L x a.proj)⁻¹⟩, ⟨hx, inv_mul_cancel_right _ _⟩, rfl⟩

/-- Projection is a topological covering for the upper-set topologies. -/
theorem isCoveringMap [TopologicalSpace X] [Topology.IsUpperSet X] :
    IsCoveringMap (proj (hL := hL)) :=
  (isOrderCovering hL).isCoveringMap

open CategoryTheory Set

variable [TopologicalSpace X] [Topology.IsUpperSet X]

/-- The projected holonomy of a path upstairs is determined by its endpoint coordinates. -/
theorem holonomy_proj {p q : LabelledCover hL} (γ : Path.Homotopic.Quotient p q) :
    ((holonomy hL).map (FundamentalGroupoid.fromPath
      (γ.map ⟨proj, (isCoveringMap hL).continuous⟩)) : G) = q.coord⁻¹ * p.coord := by
  let F := FundamentalGroupoid.map (⟨proj, (isCoveringMap hL).continuous⟩ :
    C(LabelledCover hL, X)) ⋙ holonomy hL
  refine fundamentalGroupoid_openCover_induction (fun p : LabelledCover hL ↦ Ici p)
    isOpen_Ici' iUnion_Ici (fun {x y} f ↦ (F.map f : G) = y.as.coord⁻¹ * x.as.coord)
    ?_ ?_ ?_ (FundamentalGroupoid.fromPath γ)
  · intro x
    rw [F.map_id, inv_mul_cancel]
    rfl
  · intro x y z f g hf hg
    rw [F.map_comp, SingleObj.comp_as_mul, hf, hg]
    group
  · intro i a b δ hδ
    have ha : i ≤ a := hδ ⟨0, δ.source⟩
    have hb : i ≤ b := hδ ⟨1, δ.target⟩
    have hr : range (δ.map (isCoveringMap hL).continuous) ⊆ Ici i.proj := by
      rintro _ ⟨t, rfl⟩
      exact (show i ≤ δ t from hδ (mem_range_self t)).1
    exact (holonomy_map_fromPath hL _ _ hr).trans (by rw [← ha.2, ← hb.2]; group)

/-- Transport multiplies the initial coordinate on the right by the inverse holonomy. -/
theorem monodromy_coord {x y : X} (γ : Path.Homotopic.Quotient x y)
    (p : proj (hL := hL) ⁻¹' {x}) :
    ((isCoveringMap hL).monodromy γ p).val.coord =
      p.val.coord * ((holonomy hL).map (FundamentalGroupoid.fromPath γ) : G)⁻¹ := by
  have h := holonomy_proj hL ((isCoveringMap hL).liftPathQuotient γ p)
  rw [IsCoveringMap.map_liftPathQuotient] at h
  generalize (isCoveringMap hL).monodromy γ p = q at *
  rcases p with ⟨p, rfl : p.proj = x⟩
  rcases q with ⟨q, rfl : q.proj = y⟩
  rw [Path.Homotopic.Quotient.cast_rfl_rfl] at h
  change ((holonomy hL).map (FundamentalGroupoid.fromPath γ) : G) = q.coord⁻¹ * p.coord at h
  rw [h]
  group

/-- The endpoint constraint on a lift is exactly one equation in the labelling group. -/
theorem exists_lift_iff (p q : LabelledCover hL) (γ : Path.Homotopic.Quotient p.proj q.proj) :
    (∃ δ : Path.Homotopic.Quotient p q,
      δ.map ⟨proj, (isCoveringMap hL).continuous⟩ = γ) ↔
    ((holonomy hL).map (FundamentalGroupoid.fromPath γ) : G) = q.coord⁻¹ * p.coord := by
  constructor
  · rintro ⟨δ, rfl⟩
    exact holonomy_proj hL δ
  · intro h
    let e : proj (hL := hL) ⁻¹' {p.proj} := ⟨p, rfl⟩
    have he : (isCoveringMap hL).monodromy γ e = ⟨q, rfl⟩ := by
      refine Subtype.ext (LabelledCover.ext ((isCoveringMap hL).monodromy γ e).property ?_)
      rw [monodromy_coord, h]
      change p.coord * (q.coord⁻¹ * p.coord)⁻¹ = q.coord
      group
    have hδ := (isCoveringMap hL).map_liftPathQuotient γ e
    generalize (isCoveringMap hL).liftPathQuotient γ e = δ at hδ
    revert δ
    rw [he]
    intro δ hδ
    exact ⟨δ, hδ.trans (Path.Homotopic.Quotient.cast_rfl_rfl _)⟩

/-- Surjective holonomy makes the covering path connected. -/
theorem pathConnectedSpace [PathConnectedSpace X]
    (h : ∀ x, Function.Surjective (AsphericalUnion.loopHom (holonomy hL) x)) :
    PathConnectedSpace (LabelledCover hL) := by
  refine ⟨‹PathConnectedSpace X›.nonempty.map fun x ↦ ⟨x, 1⟩, fun p q ↦ ?_⟩
  let γ : FundamentalGroupoid.mk p.proj ⟶ FundamentalGroupoid.mk q.proj :=
    FundamentalGroupoid.fromPath (.mk (PathConnectedSpace.somePath p.proj q.proj))
  obtain ⟨g, hg⟩ := h p.proj ((((holonomy hL).map γ : G))⁻¹ * (q.coord⁻¹ * p.coord))
  have hh : ((holonomy hL).map (g.asHom ≫ γ) : G) = q.coord⁻¹ * p.coord := by
    rw [Functor.map_comp, SingleObj.comp_as_mul]
    change ((holonomy hL).map γ : G) * AsphericalUnion.loopHom (holonomy hL) p.proj g = _
    rw [hg, mul_inv_cancel_left]
  let ζ : FundamentalGroupoid.mk p.proj ⟶ FundamentalGroupoid.mk q.proj := g.asHom ≫ γ
  let ε : Path.Homotopic.Quotient p.proj q.proj := ζ
  obtain ⟨⟨δ⟩, -⟩ := (exists_lift_iff hL p q ε).mpr hh
  exact ⟨δ⟩

/-- Projection to the base as a continuous map. -/
def projMap : C(LabelledCover hL, X) := ⟨proj, (isCoveringMap hL).continuous⟩

theorem projMap_injective (p : LabelledCover hL) :
    Function.Injective (FundamentalGroup.map (projMap hL) p) := fun _ _ h ↦
  congrArg FundamentalGroup.fromPath ((isCoveringMap hL).injective_path_homotopic_map p p
    (congrArg FundamentalGroup.toPath h))

/-- The loops upstairs are precisely those downstairs with trivial holonomy. -/
theorem range_projMap (p : LabelledCover hL) :
    (FundamentalGroup.map (projMap hL) p).range =
      (AsphericalUnion.loopHom (holonomy hL) p.proj).ker := by
  ext γ
  have h := exists_lift_iff hL p p γ.toPath
  rw [inv_mul_cancel] at h
  constructor
  · rintro ⟨δ, rfl⟩
    exact h.mp ⟨δ.toPath, rfl⟩
  · intro hγ
    obtain ⟨δ, hδ⟩ := h.mpr hγ
    exact ⟨FundamentalGroup.fromPath δ, congrArg FundamentalGroup.fromPath hδ⟩

end LabelledCover

end TopologyByExample.FinitePoset.EdgePath
