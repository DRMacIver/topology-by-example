/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CylinderTietze
public import TopologyByExample.Theorems.NormalANR
public import TopologyByExample.Theorems.TinyBundle027
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Extending a homotopy from a closed subspace of a normal space

A partial extension near the base and sides suffices. For an absolute
neighbourhood retract among normal spaces, one may first factor the
given map through a closed subspace of a normal space to which maps
from the base and sides always extend.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology unitInterval

namespace TopologyByExample.NormalHomotopy

universe u

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [NormalSpace X] {A : Set X}

/-- A neighbourhood of the base and sides receives a map from the whole
cylinder fixing these faces pointwise. -/
theorem shrink (hA : IsClosed A) {U : Set (X × I)} (ho : IsOpen U)
    (hs : face A (0 : I) ⊆ U) :
    ∃ q : C(X × I, U), ∀ a : face A (0 : I), (q a).val = a.val := by
  have hd : Disjoint (Prod.fst '' Uᶜ) A := by
    apply disjoint_left.mpr
    rintro _ ⟨z, hz, rfl⟩ h
    exact hz (hs (mem_face.mpr (.inl h)))
  obtain ⟨g, h₀, h₁, hg⟩ := exists_continuous_zero_one_of_isClosed
    (isClosedMap_fst_of_compactSpace _ ho.isClosed_compl) hA hd
  let w : C(X, I) := ⟨_, g.continuous.codRestrict hg⟩
  let F (z : X × I) := (z.1, w z.1 * z.2)
  have hu (z : X × I) : F z ∈ U := by
    by_contra hn
    have he : w z.1 = 0 := Subtype.ext (h₀ ⟨F z, hn, rfl⟩)
    exact hn (hs (mem_face.mpr (.inr (by simp [F, he]))))
  refine ⟨⟨_, (show Continuous F by unfold F; fun_prop).codRestrict hu⟩, fun a ↦ ?_⟩
  change F a = a.val
  rcases mem_face.mp a.property with ha | ha
  · have he : w a.val.1 = 1 := Subtype.ext (h₁ ha)
    simp [F, he]
  exact Prod.ext rfl (show w a.val.1 * a.val.2 = a.val.2 by rw [ha, mul_zero])

/-- An extension on an open neighbourhood of the base and sides gives
an extension over the whole cylinder. -/
theorem of_neighbourhood (hA : IsClosed A) {f : C(face A (0 : I), Y)}
    {U : Set (X × I)} (ho : IsOpen U) (hs : face A (0 : I) ⊆ U) (g : C(U, Y))
    (hg : ∀ a : face A (0 : I), g ⟨a.val, hs a.property⟩ = f a) :
    ∃ G : C(X × I, Y), ∀ a : face A (0 : I), G a = f a := by
  obtain ⟨q, hq⟩ := shrink hA ho hs
  exact ⟨g.comp q, fun a ↦ (congrArg g (Subtype.ext (hq a))).trans (hg a)⟩

section ANR

variable {T Z : Type u} [TopologicalSpace T] [TopologicalSpace Z]
  {B : Type u} [TopologicalSpace B]

/-- An extension into a normal ambient space containing an embedded
copy of the intermediate space suffices for homotopy extension. -/
theorem of_factor [NormalSpace T] [T1Space T] (hA : IsClosed A) (hB : IsNormalANR B)
    {e : Z → T} (he : IsClosedEmbedding e) (p : C(face A (0 : I), Z)) (q : C(Z, B))
    (G : C(X × I, T)) (hG : ∀ a : face A (0 : I), G a = e (p a)) :
    ∃ F : C(X × I, B), ∀ a : face A (0 : I), F a = q (p a) := by
  obtain ⟨U, ho, hu, g, hg⟩ := hB.toANE.2.2.2 he q
  have hs : face A (0 : I) ⊆ G ⁻¹' U := fun a ha ↦ hu ⟨p ⟨a, ha⟩, (hG ⟨a, ha⟩).symm⟩
  let r : C(↥(G ⁻¹' U), U) := ⟨_, G.continuous.restrictPreimage⟩
  refine of_neighbourhood (f := q.comp p) hA (ho.preimage G.continuous) hs (g.comp r) ?_
  exact fun a ↦ (congrArg g (Subtype.ext (hG a))).trans (hg (p a) (hu (mem_range_self _)))

end ANR

variable {Z B : Type u} [TopologicalSpace Z] [NormalSpace Z] [T1Space Z]
  [TopologicalSpace B]

/-- Countable paracompactness of the normal T₁ source suffices for
homotopy extension into any absolute neighbourhood retract for normal spaces. -/
theorem of_countablyParacompact [CountablyParacompactSpace Z]
    {D : Set Z} (hD : IsClosed D) (hB : IsNormalANR B) (f : C(face D (0 : I), B)) :
    ∃ F : C(Z × I, B), ∀ a : face D (0 : I), F a = f a := by
  have : NormalSpace (Z × I) := normalSpace_prod_of_countablyParacompactSpace
  exact of_factor hD hB (isClosed_face hD _).isClosedEmbedding_subtypeVal
    (ContinuousMap.id _) f (ContinuousMap.id _) (fun _ ↦ rfl)

end TopologyByExample.NormalHomotopy
