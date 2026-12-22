/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBottomSphere
public import TopologyByExample.Theorems.ProjectionStar
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Open extension of the weak star

A weak star with continuum many spokes has size continuum, but greater
weight. Its failure of the third α-property persists on adjoining the
focal point and on attaching a sphere at that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal

namespace TopologyByExample.IndependentProjection

namespace Bottom

open OpenExtension

variable {X : Type} [TopologicalSpace X]

/-- Arcs to the added point may be built from any nonconstant arc
starting at the specified old point. -/
theorem extensionArcs [Nontrivial X] [InjectivelyPathConnectedSpace X]
    [LocallyInjectivelyPathConnectedSpace X] :
    LocallyInjectivelyPathConnectedSpace (OpenExtension X) := by
  have toPt (x : X) : ∃ q : Path (OpenExtension.some x) point, Function.Injective q := by
    obtain ⟨y, hy⟩ := exists_ne x
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hy.symm
    obtain ⟨q, hq, _⟩ := jump hp
    exact ⟨q, hq⟩
  apply localArcs
  constructor
  intro x y hxy
  cases x with
  | point =>
    cases y with
    | point => exact (hxy rfl).elim
    | coe y =>
      obtain ⟨p, hp⟩ := toPt y
      exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective⟩
  | coe x =>
    cases y with
    | point => exact toPt x
    | coe y =>
      obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y
        (fun h ↦ hxy (congrArg OpenExtension.some h))
      exact ⟨p.map continuous_some, some_injective.comp hp⟩

open CWComplexes

/-- The underlying set is small enough regardless of the choice of
neighbourhoods of the centre. -/
theorem star_size : #(CWStar ℝ) ≤ 𝔠 := by
  let f : CWStar ℝ → Option (ℝ × ℝ)
    | .center => none
    | .pt i r => Option.some (i, r.val)
  have hf : Function.Injective f := by
    rintro (_ | ⟨i, r⟩) (_ | ⟨j, u⟩) h
    · rfl
    · contradiction
    · contradiction
    have e : (i, r.val) = (j, u.val) := Option.some.inj h
    exact CWStar.pt.injEq .. |>.mpr ⟨congrArg Prod.fst e, Subtype.ext (congrArg Prod.snd e)⟩
  apply (mk_le_of_injective hf).trans
  rw [mk_option, mk_prod, lift_id, mk_real,
    Cardinal.mul_eq_self aleph0_le_continuum, add_one_eq aleph0_le_continuum]

/-- The weak star satisfies all the required conditions before either
choice at the bottom point. -/
theorem star (k : ℕ) (hk : k = 14 ∨ k = 23) : Base (CWStar ℝ) [5, 12, k, 17] := by
  have := CWStar.cwComplexSpace (ι := ℝ)
  have := CWStar.dimAtMostOneSpace (ι := ℝ)
  have := CWStar.nontrivial (ι := ℝ)
  have := CWStar.contractibleSpace (ι := ℝ)
  have := star_frechet (ι := ℝ)
  have := cw_perfectlyNormal (X := CWStar ℝ)
  have := cw_locallyPathConnected (X := CWStar ℝ)
  have := PolishSpaces.dimAtMostOne_finiteDimensional (X := CWStar ℝ)
  have := locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected (X := CWStar ℝ)
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := CWStar ℝ)
  refine ⟨iff_of_true extensionArcs ?_, CompactHausdorff.frechetUrysohn_radial,
    iff_of_false (fun _ : Alpha.Space .three (OpenExtension (CWStar ℝ)) ↦
      Star.not_alpha (ι := ℝ) (Alpha.of_embedding isEmbedding_some)) (by simp),
    iff_of_true (star_size.trans_lt (cantor _)) ?_, iff_of_false Star.not_weight (by simp),
    cw_finiteDimensional_baire, iff_of_true Star.pi ?_, inferInstance,
    CWComplexes.countableDimensional, CWStar.compactOpenHomeoGroup⟩
  all_goals simp; omega

end Bottom

/-- Open extension of the real-indexed weak star. -/
theorem inputs_bottomStar : Inputs (Generators.changes [5, 12, 14, 17]) := by
  have := CWStar.nonempty (ι := ℝ)
  exact (Bottom.star 14 (.inl rfl)).openInputs (by decide) (by decide) (by simp)

/-- A sphere at the focal point of the extended real-indexed weak star. -/
theorem inputs_bottomStarSphere : Inputs (Generators.changes [5, 12, 17, 23]) := by
  have := CWStar.nonempty (ι := ℝ)
  rw [show Generators.changes [5, 12, 17, 23] = Generators.changes [5, 12, 23, 17] by
    funext i; simp [Generators.changes, or_comm]]
  exact (Bottom.star 23 (.inr rfl)).tagInputs (by decide) (by decide) (by simp)

end TopologyByExample.IndependentProjection
