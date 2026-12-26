/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TransitionExtension
public import TopologyByExample.Theorems.FundamentalGroupMaps
import TopologyByExample.Spaces.Presentation.FiveCone

/-!
# Adjoining a simply connected open set along a simply connected intersection

A path-connected locally path-connected space covered by simply connected
open sets admits a transition system whose holonomy distinguishes path
classes. Add a simply connected overlap to the atlas. Extending across the
other open set preserves this holonomy, so no element of the fundamental
group is killed. If the other open set is itself simply connected, we get
an isomorphism by the usual path detour argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory Function Set Topology

namespace TopologyByExample

/-- Bijectivity of the induced homomorphism on fundamental groups is a
property of the path component of the base point. -/
theorem bijective_fundamentalGroup_map_of_joined {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y)) {x y : X} (h : Joined x y)
    (hb : Bijective (FundamentalGroup.map f x)) : Bijective (FundamentalGroup.map f y) := by
  let a : FundamentalGroupoid.mk x ≅ FundamentalGroupoid.mk y :=
    (Groupoid.isoEquivHom ..).symm ⟦h.somePath⟧
  let F := FundamentalGroupoid.map f
  have eq : FundamentalGroup.map f y ∘ a.conj =
      (F.mapIso a).conj ∘ FundamentalGroup.map f x := by
    funext p
    exact congrArg End.of (F.map_conj a p)
  apply (Bijective.of_comp_iff _ a.conj.bijective).mp
  rw [eq]
  exact (F.mapIso a).conj.bijective.comp hb

namespace SimplyConnectedAttachment

open FinitePoset

variable {X ι : Type*} [TopologicalSpace X] {U V : Set X}
  (A : SimplyConnectedAtlas U ι) (hu : IsOpen U) (hv : IsOpen V)
  (hc : U ∪ V = univ) (hi : IsSimplyConnected (U ∩ V))

/-- Add the overlap to a simply connected atlas of the first open set. -/
def augment : SimplyConnectedAtlas U (Option ι) where
  chart
    | none => Subtype.val ⁻¹' V
    | some i => A.chart i
  open_chart
    | none => hv.preimage continuous_subtypeVal
    | some i => A.open_chart i
  simplyConnected_chart
    | none => by
      change IsSimplyConnected ((Subtype.val : U → X) ⁻¹' V)
      rw [← IsEmbedding.subtypeVal.isSimplyConnected_image, image_preimage_eq_inter_range,
        Subtype.range_val, inter_comm]
      exact hi
    | some i => A.simplyConnected_chart i
  index x := some (A.index x)
  mem_chart_index := A.mem_chart_index

variable [PathConnectedSpace U] [LocallyPathConnectedSpace U] (x : U)

include A hu hv hc hi in
/-- Adjoining an open set along a simply connected overlap preserves
distinct loop classes at every old base point. -/
theorem injective :
    Injective (FundamentalGroup.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X)) x) := by
  let _ : TopologicalSpace (FundamentalGroup U x) := ⊥
  let _ : DiscreteTopology (FundamentalGroup U x) := ⟨rfl⟩
  let B := augment A hv hi
  let T := B.transitionSystem x
  let S := T.extend hu hv hc rfl
  let i : C(U, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hol : FundamentalGroupoid.map i ⋙ S.holonomy = B.pathHolonomy x :=
    (T.holonomy_extension hu hv hc rfl).trans (B.holonomy_eq_pathHolonomy x)
  intro g k he
  have hp := congrArg (fun p : FundamentalGroup X x.val ↦
    (S.holonomy.map p.asHom : FundamentalGroup U x)) he
  change ((FundamentalGroupoid.map i ⋙ S.holonomy).map g.asHom : FundamentalGroup U x) =
    (FundamentalGroupoid.map i ⋙ S.holonomy).map k.asHom at hp
  rw [hol] at hp
  have h := congrArg (fun p : FundamentalGroup U x ↦ p.asHom) hp
  apply End.ext
  apply (cancel_mono (Groupoid.inv (B.route x x))).mp
  apply (cancel_epi (B.route x x)).mp
  exact h

include A hu hv hc hi in
/-- When the second open set is also simply connected, inclusion is bijective
on fundamental groups. -/
theorem bijective [SimplyConnectedSpace V] :
    Bijective (FundamentalGroup.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X)) x) :=
  ⟨injective A hu hv hc hi x, Presentation.MapCone.cover_surjective hu hv hc
    hi.isPathConnected x⟩

/-- The isomorphism on fundamental groups induced by inclusion. -/
def equiv [SimplyConnectedSpace V] : FundamentalGroup U x ≃* FundamentalGroup X x.val :=
  MulEquiv.ofBijective _ (bijective A hu hv hc hi x)

end SimplyConnectedAttachment

end TopologyByExample
