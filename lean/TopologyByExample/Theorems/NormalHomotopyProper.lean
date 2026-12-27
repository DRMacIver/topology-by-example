/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalHomotopyExtension
import TopologyByExample.Theorems.SparseTwin013

/-!
# Homotopy extension through a proper map

Given prescribed data in an intermediate space mapping properly
to a paracompact Hausdorff space, it suffices to extend the projected
data. A compact cube supplies the other coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample

/-- The map on a binary topological sum given by proper maps
on both summands is proper. -/
theorem isProperMap_sumElim {X Y Z : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [TopologicalSpace Z] {f : X → Z} {g : Y → Z}
    (hf : IsProperMap f) (hg : IsProperMap g) : IsProperMap (Sum.elim f g) := by
  refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨hf.continuous.sumElim hg.continuous, hf.isClosedMap.sumElim hg.isClosedMap, fun z ↦ ?_⟩
  rw [preimage_sumElim]
  exact ((hf.isCompact_preimage isCompact_singleton).image continuous_inl).union
    ((hg.isCompact_preimage isCompact_singleton).image continuous_inr)

namespace NormalHomotopy

universe u

variable {X : Type*} [TopologicalSpace X] [NormalSpace X] {A : Set X}
  {Y B Z : Type u} [TopologicalSpace Y] [TopologicalSpace B] [TopologicalSpace Z]

/-- If a proper map admits a family of coordinates separating points
in each fibre, extending the projected map suffices provided that the
product of the base and the compact cube is normal. -/
theorem of_proper_coordinates [T2Space B] {J : Type u} [NormalSpace (B × (J → I))]
    (hA : IsClosed A) (hY : IsNormalANR Y) (p : C(face A (0 : I), Z)) (q : C(Z, Y))
    {r : Z → B} (hr : IsProperMap r) (e : C(Z, J → I))
    (he : ∀ z z', r z = r z' → e z = e z' → z = z')
    (G : C(X × I, B)) (hG : ∀ a : face A (0 : I), G a = r (p a)) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = q (p a) := by
  let j (z : Z) := (r z, e z)
  have hc : Continuous j := hr.continuous.prodMk e.continuous
  have hp : IsProperMap j := isProperMap_of_comp_of_t2 hc continuous_fst hr
  have hj : IsClosedEmbedding j :=
    IsClosedEmbedding.of_continuous_injective_isClosedMap hc
      (fun z z' h ↦ he z z' (congrArg Prod.fst h) (congrArg Prod.snd h)) hp.isClosedMap
  obtain ⟨k, hk⟩ := extend_cube hA (e.comp p)
  exact of_factor hA hY hj p q (G.prodMk k) fun a ↦ Prod.ext (hG a) (hk a)

open StoneCechConstruction in
/-- For a proper map from a Tychonoff space to a paracompact Hausdorff
space, it suffices to extend the projection of the prescribed map.
The conclusion holds after composing with any continuous map into
an absolute neighbourhood retract for normal spaces. -/
theorem of_proper_factor [T35Space Z] [T2Space B] [ParacompactSpace B]
    (hA : IsClosed A) (hY : IsNormalANR Y) (p : C(face A (0 : I), Z)) (q : C(Z, Y))
    {r : Z → B} (hr : IsProperMap r)
    (G : C(X × I, B)) (hG : ∀ a : face A (0 : I), G a = r (p a)) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = q (p a) :=
  of_proper_coordinates hA hY p q hr ⟨evaluation Z, continuous_evaluation Z⟩
    (fun _ _ _ he ↦ (isDenseEmbedding_unit Z).injective (Subtype.ext he)) G hG

/-- The initial values of the given homotopy. -/
@[expose] noncomputable def start (f : C(face A (0 : I), Y)) : C(X, Y) :=
  ⟨fun x ↦ f ⟨(x, 0), mem_face.mpr (.inr rfl)⟩, by fun_prop⟩

/-- A proper relation controlling the pairs of initial and current
values suffices when the target is paracompact. -/
theorem of_relation [ParacompactSpace Y] (hA : IsClosed A) (hY : IsNormalANR Y)
    (f : C(face A (0 : I), Y)) {D : Set (Y × Y)}
    (hD : IsProperMap fun d : D ↦ d.val.1)
    (hf : ∀ a : face A (0 : I), (start f a.val.1, f a) ∈ D) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = f a := by
  have := hY.1
  have := hY.2.1
  have : T4Space Y := ⟨⟩
  let G := (start f).comp (ContinuousMap.fst : C(X × I, X))
  let p : C(face A (0 : I), D) :=
    ⟨_, ((G.continuous.comp continuous_subtypeVal).prodMk f.continuous).codRestrict hf⟩
  exact of_proper_factor hA hY p ⟨_, continuous_subtypeVal.snd⟩ hD G fun _ ↦ rfl

end NormalHomotopy

end TopologyByExample
