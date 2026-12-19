/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DispersionCycleBase
public import TopologyByExample.Operators.DispersionApex
public import TopologyByExample.Operators.DispersionSite
public import TopologyByExample.Operators.WedgeCutPoint
import TopologyByExample.Operators.WedgeRigidity
import TopologyByExample.Theorems.PolishSpacesAtlasBase

/-!
# A third copy attached to a cycle at one junction

The junction separates the third copy from the cycle. Within the cycle the second copy
minus that junction is still connected, since the mark deleted is distinct from the
dispersion point. This leaves a nondegenerate connected subset disjoint from the third
copy. A fixed-point-free map comes from the cycle by retraction. If the third copy is
attached at its dispersion point, every homeomorphism of that copy fixes the attaching
point and extends by the identity on the cycle.

Delete both junctions and the two dispersion points from the cycle. The remaining parts
of the two closed copies are disjoint and relatively clopen, so any connected subset lies
in just one part and has at most one point. The resulting finite dispersion set also
ensures punctiformity in the Hausdorff case. Both properties pass to the wedge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.DispersionCycle.Pair

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {a b p : X} {f g : X → Y}

/-- Removing the two junctions and both apices leaves a totally disconnected set. -/
public theorem finite_dispersion (h : Pair a b f g) (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) :
    ∃ D : Set Y, D.Finite ∧ IsTotallyDisconnected Dᶜ := by
  let D : Set Y := {f p, g p, f a, f b}
  refine ⟨D, by simp [D], ?_⟩
  intro S hs hc
  have hd : Disjoint (range f)ᶜ (range g)ᶜ := by
    rw [disjoint_iff_inter_eq_empty, ← compl_union, h.cover, compl_univ]
  have hcov : S ⊆ (range f)ᶜ ∪ (range g)ᶜ := by
    intro z hz
    by_cases hzf : z ∈ range f
    · refine Or.inr fun hzg ↦ hs hz ?_
      obtain ⟨x, rfl⟩ := hzf
      obtain ⟨y, hy⟩ := hzg
      rcases (h.cross x y).mp hy.symm with ⟨rfl, -⟩ | ⟨rfl, -⟩ <;> simp [D]
    exact Or.inl hzf
  rcases hc.subset_or_subset h.left.isClosed_range.isOpen_compl
      h.right.isClosed_range.isOpen_compl hd hcov with hsf | hsg
  · refine h.right.isEmbedding.isTotallyDisconnected_image.mpr hp S ?_ hc
    intro z hz
    obtain ⟨x, rfl⟩ := (h.cover.symm.subset (mem_univ z)).resolve_left (hsf hz)
    exact ⟨x, fun he ↦ hs hz (by rw [mem_singleton_iff.mp he]; simp [D]), rfl⟩
  · refine h.left.isEmbedding.isTotallyDisconnected_image.mpr hp S ?_ hc
    intro z hz
    obtain ⟨x, rfl⟩ := (h.cover.symm.subset (mem_univ z)).resolve_right (hsg hz)
    exact ⟨x, fun he ↦ hs hz (by rw [mem_singleton_iff.mp he]; simp [D]), rfl⟩

/-- The junction where the third copy is attached is a cut point. -/
public theorem wedge_cut [T1Space X] [T1Space Y] [PreconnectedSpace X] [Nontrivial X]
    (h : Pair a b f g) (c : X) : HasCutPoint (WedgeAt Y X (f a) c) := by
  have : Nontrivial Y := h.left.injective.nontrivial
  have : PreconnectedSpace Y := by
    rw [preconnectedSpace_iff_univ, ← h.cover]
    exact (isPreconnected_range h.left.continuous).union (f a) (mem_range_self _)
      ⟨b, ((h.cross a b).mpr (Or.inl ⟨rfl, rfl⟩)).symm⟩ (isPreconnected_range h.right.continuous)
  exact
    { toPreconnectedSpace := WedgeAt.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩
      exists_point := ⟨WedgeAt.glue, WedgeAt.not_isPreconnected_compl_glue
        isClosed_singleton isClosed_singleton⟩ }

/-- The punctured second copy and the third copy witness failure of biconnectedness. -/
public theorem wedge_not_biconnected [PreconnectedSpace X] [Nontrivial X]
    (h : Pair a b f g) (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (ha : a ≠ p) (hb : b ≠ p) (hab : a ≠ b) (c : X) :
    ¬BiconnectedSpace (WedgeAt Y X (f a) c) := by
  apply WedgeAt.not_biconnectedSpace_of_not_dispersion_left
  intro ht
  have hc := preconnected_compl_of_finite hp (finite_singleton b) hb.symm
  have hs : g '' ({b}ᶜ : Set X) ⊆ {f a}ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ he
    rcases (h.cross a x).mp (mem_singleton_iff.mp he).symm with h₁ | h₂
    · exact hx h₁.2
    · exact hab h₂.1
  exact ha (h.right.injective (ht _ hs (hc.image _ h.right.continuous.continuousOn)
    ⟨a, hab, rfl⟩ ⟨p, hb.symm, rfl⟩))

/-- The cycle is a retract without the fixed-point property. -/
public theorem wedge_not_fixed (h : Pair a b f g) (hab : a ≠ b) (c : X) :
    ¬FixedPointProperty (WedgeAt Y X (f a) c) :=
  fun hf ↦ h.not_fixed hab (PolishSpaces.wedgeAt_fixedPointProperty_iff.mp hf).1

/-- At an apex attachment a nonidentity symmetry of the third copy extends to the wedge. -/
public theorem wedge_not_rigid [T1Space X] [PreconnectedSpace X] (_h : Pair a b f g)
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (hn : ¬RigidSpace X) :
    ¬RigidSpace (WedgeAt Y X (f a) p) := by
  obtain ⟨φ, hφ⟩ : ∃ φ : X ≃ₜ X, φ ≠ Homeomorph.refl X := by
    by_contra! he
    exact hn ⟨he⟩
  have he := ClosedPointWedge.homeomorph_apply_eq_of_isTotallyDisconnected_compl hp φ
  exact fun hr ↦ WedgeAt.not_rigidSpace_of_fix_left φ he hφ
    (Homeomorph.rigidSpace_iff WedgeAt.swapHomeomorph |>.mp hr)

/-- The cycle with a third copy attached has a countable dispersion set. -/
public theorem wedge_dispersion [T1Space X] [T1Space Y] (h : Pair a b f g)
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (c : X) : HasCountableDispersionSet (WedgeAt Y X (f a) c) := by
  obtain ⟨D, hD, ht⟩ := h.finite_dispersion hp
  exact (PolishSpaces.wedgeAt_hasCountableDispersionSet_iff isClosed_singleton
    isClosed_singleton).mpr ⟨⟨D, hD.countable, ht⟩, ⟨{p}, countable_singleton p, hp⟩⟩

/-- A Hausdorff cycle with a third copy attached is punctiform. -/
public theorem wedge_punctiform [T2Space Y] (h : Pair a b f g)
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (c : X) : PunctiformSpace (WedgeAt Y X (f a) c) := by
  obtain ⟨D, hD, ht⟩ := h.finite_dispersion hp
  have : T2Space X := h.left.isEmbedding.t2Space
  exact PolishSpaces.wedgeAt_punctiform_iff.mpr
    ⟨punctiform_of_finite hD ht, punctiform_of_finite (finite_singleton p) hp⟩

end TopologyByExample.DispersionCycle.Pair
