/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalHomotopyExtension
public import TopologyByExample.Theorems.CechCompleteCoordinates
import TopologyByExample.Theorems.Consolidated.Dimension

/-!
# Homotopies factoring through Lindelöf Čech-complete spaces

A closed embedding in the product of a countable real power and
a compact cube characterises the Lindelöf Čech-complete spaces.
Apply the cylinder extension theorem in that product, then the
neighbourhood extension property of the target.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample

universe u

/-- Every Lindelöf subset of a Čech-complete space lies in a
Lindelöf Čech-complete subspace. -/
theorem CechCompleteSpace.exists_lindelof_superset {Z : Type*} [TopologicalSpace Z]
    [CechCompleteSpace Z] {S : Set Z} (hs : IsLindelof S) :
    ∃ T : Set Z, S ⊆ T ∧ LindelofSpace T ∧ CechCompleteSpace T := by
  have := CechCompleteSpace.t35 (X := Z)
  let e := (stoneCechUnit : Z → StoneCech Z)
  have he : IsDenseEmbedding e := isDenseEmbedding_stoneCechUnit
  obtain ⟨U, hu, heq⟩ := (CechCompleteSpace.isGδ_range he).eq_iInter_nat
  choose V hv h₁ h₂ using fun n ↦ exists_cozero_of_lindelof (hs.image he.continuous)
    (hu n) ((image_subset_range e S).trans (heq.subset.trans (iInter_subset U n)))
  let T := e ⁻¹' ⋂ n, V n
  let i := e ∘ (Subtype.val : T → Z)
  have hi : IsEmbedding i := he.isEmbedding.comp IsEmbedding.subtypeVal
  have hr : range i = ⋂ n, V n := by
    rw [show i = e ∘ (Subtype.val : T → Z) from rfl, range_comp, Subtype.range_coe]
    exact image_preimage_eq_of_subset ((iInter_mono h₂).trans heq.symm.subset)
  have hg : IsGδ (range i) := hr.symm ▸ IsGδ.iInter_of_isOpen fun n ↦ (hv n).isOpen
  refine ⟨T, fun x hx ↦ mem_iInter.mpr fun n ↦ h₁ n (mem_image_of_mem _ hx),
    ⟨?_⟩, CechCompleteSpace.of_isGδ_range hi hg⟩
  obtain ⟨g, hg⟩ := CechCompleteSpace.closedEmbedding_of_cozero_inter hi hv hr
  have : LindelofSpace ((ℕ → ℝ) × StoneCech Z) :=
    Dimension.lindelofSpace_prod_of_sigmaCompactSpace
  rw [hg.isInducing.isLindelof_iff, image_univ]
  exact hg.isClosed_range.isLindelof

/-- A space is Lindelöf and Čech complete precisely when it is
homeomorphic to a closed subspace of the product of a countable
power of the line and a compact cube. -/
theorem lindelof_cechComplete_iff_closedEmbedding (Z : Type u) [TopologicalSpace Z] :
    LindelofSpace Z ∧ CechCompleteSpace Z ↔
      ∃ (J : Type u) (e : Z → (ℕ → ℝ) × (J → I)), IsClosedEmbedding e := by
  constructor
  · rintro ⟨_, _⟩
    exact ⟨_, CechCompleteSpace.exists_closedEmbedding Z⟩
  rintro ⟨J, e, he⟩
  have : LindelofSpace ((ℕ → ℝ) × (J → I)) :=
    Dimension.lindelofSpace_prod_of_sigmaCompactSpace
  have : CechCompleteSpace (ℕ → ℝ) := CechCompleteSpace.of_completelyMetrizable
  have : CechCompleteSpace (J → I) := CechCompleteSpace.of_weaklyLocallyCompact
  have : CechCompleteSpace ((ℕ → ℝ) × (J → I)) := CechCompleteSpace.prod
  refine ⟨⟨?_⟩, CechCompleteSpace.of_closedEmbedding he⟩
  rw [he.isInducing.isLindelof_iff, image_univ]
  exact he.isClosed_range.isLindelof

namespace NormalHomotopy

variable {X : Type*} [TopologicalSpace X] [NormalSpace X] {A : Set X}
  {Z Y : Type u} [TopologicalSpace Z] [TopologicalSpace Y]

/-- If the prescribed map factors through a Lindelöf Čech-complete
space, it extends over the cylinder. Only the final target is required
to be an absolute neighbourhood retract for normal spaces. -/
theorem of_lindelof_cechComplete_factor [LindelofSpace Z] [CechCompleteSpace Z]
    (hA : IsClosed A) (hY : IsNormalANR Y) (p : C(face A (0 : I), Z)) (q : C(Z, Y)) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = q (p a) := by
  obtain ⟨J, e, he⟩ := (lindelof_cechComplete_iff_closedEmbedding Z).mp
    ⟨inferInstance, inferInstance⟩
  have : LindelofSpace ((ℕ → ℝ) × (J → I)) :=
    Dimension.lindelofSpace_prod_of_sigmaCompactSpace
  let f : C(face A (0 : I), (ℕ → ℝ) × (J → I)) := ⟨_, he.continuous.comp p.continuous⟩
  obtain ⟨g, hg⟩ := extend_power hA (ContinuousMap.fst.comp f)
  obtain ⟨k, hk⟩ := extend_cube hA (ContinuousMap.snd.comp f)
  exact of_factor hA hY he p q (g.prodMk k) fun a ↦ Prod.ext (hg a) (hk a)

/-- It suffices for the prescribed values to lie in a Lindelöf
Čech-complete subspace, with no closedness or retract assumption on it. -/
theorem of_subspace (hA : IsClosed A) (hY : IsNormalANR Y)
    {S : Set Y} [LindelofSpace S] [CechCompleteSpace S] (f : C(face A (0 : I), Y))
    (hf : ∀ a, f a ∈ S) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = f a :=
  of_lindelof_cechComplete_factor hA hY (⟨_, f.continuous.codRestrict hf⟩ : C(_, S))
    ⟨_, continuous_subtypeVal⟩

/-- A Čech-complete target only needs a Lindelöf range for the
prescribed portion of the homotopy. -/
theorem of_lindelof_range [CechCompleteSpace Y]
    (hA : IsClosed A) (hY : IsNormalANR Y) (f : C(face A (0 : I), Y))
    (hf : IsLindelof (range f)) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = f a := by
  obtain ⟨S, hs, _, _⟩ := CechCompleteSpace.exists_lindelof_superset hf
  exact of_subspace hA hY (S := S) f fun a ↦ hs (mem_range_self a)

/-- Homotopy extension from closed subspaces of normal spaces for
Lindelöf Čech-complete absolute neighbourhood retracts for normal spaces. -/
theorem of_lindelof_cechComplete [LindelofSpace Y] [CechCompleteSpace Y]
    (hA : IsClosed A) (hY : IsNormalANR Y) (f : C(face A (0 : I), Y)) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = f a :=
  of_lindelof_cechComplete_factor hA hY f (ContinuousMap.id _)

/-- The compact target case. -/
theorem of_compact [CompactSpace Y] (hA : IsClosed A)
    (hY : IsNormalANR Y) (f : C(face A (0 : I), Y)) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = f a := by
  have := hY.1
  have := hY.2.1
  have : T4Space Y := ⟨⟩
  have : CechCompleteSpace Y := CechCompleteSpace.of_weaklyLocallyCompact
  exact of_lindelof_cechComplete hA hY f

/-- The Polish target case. -/
theorem of_polish [SeparableSpace Y] [IsCompletelyMetrizableSpace Y] (hA : IsClosed A)
    (hY : IsNormalANR Y) (f : C(face A (0 : I), Y)) :
    ∃ F : C(X × I, Y), ∀ a : face A (0 : I), F a = f a := by
  let := metrizableSpaceMetric Y
  have : SecondCountableTopology Y := UniformSpace.secondCountable_of_separable Y
  have : CechCompleteSpace Y := CechCompleteSpace.of_completelyMetrizable
  exact of_lindelof_cechComplete hA hY f

end NormalHomotopy

end TopologyByExample
