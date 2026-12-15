/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.IncidenceRealisation
public import TopologyByExample.Theorems.BooleanIncidenceFactor
public import TopologyByExample.Theorems.OmegaIncidenceFactor
public import TopologyByExample.Theorems.FanLabels
public import TopologyByExample.Theorems.SiblingCompact
public import TopologyByExample.Theorems.SiblingComposition
public import TopologyByExample.Theorems.TreeTranslations
public import TopologyByExample.Theorems.SharpTranslationGroups
public import TopologyByExample.Theorems.SplitHomeomorphisms

/-!
# Compact uniquely homogeneous spaces with discontinuous composition

Take finitely supported tuples on a binary tree. Each coordinate has its
own incidence labels, so every homeomorphism acts by translation. A proper
closed set is closed in the ambient product and supported on finitely many
paths. This ensures compactness and makes translations along any path
converge to the identity in the compact-open topology.

Choose a nonidentity translation at each node. The inverse products on pairs
of siblings form a compact set K missing the identity element. Every pair of
neighbourhoods of the identity homeomorphism contains a pair of sibling
translations. Their composition sends a point of K to the identity element.
This contradicts continuity of composition, even on taking a product with
a second space.

The uncountable versions take a product with a compact Boolean incidence factor,
which splits every homeomorphism. For a nonseparable factor there is no
countable dense set and countable dense homogeneity holds vacuously.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

open HomeoGroups Axes

/-- The space of finitely supported tuples on the binary tree, labelled by the pairwise
nonhomeomorphic models built from `M`. -/
abbrev FanSpace (M : Model) := GroupOf (FanLabels.models M)

/-- The homeomorphism group of a tree incidence space does not have continuous operations in the
compact-open topology, even after taking a product with any nonempty T₁ space. -/
theorem not_compactOpenHomeoGroup_tree (M : ℕ → Model) :
    ¬ CompactOpenHomeoGroup (GroupOf M) ∧
    ∀ (Y : Type) [TopologicalSpace Y] [T1Space Y] [Nonempty Y],
      ¬ CompactOpenHomeoGroup (Y × GroupOf M) := by
  choose a ha using fun i ↦ exists_ne (1 : (M i).G)
  let f := fun i ↦ translate M (put i (a i))
  have hb (i j : ℕ) (h : (i, j) ∈ Spaces.Incidence.Tree.Bad) :
      ((f i).trans (f j)).symm 1 ∈ bad M a := by
    refine ⟨(i, j), h, ?_⟩
    change _ = (put (M := M) i (a i))⁻¹ * ((put j (a j))⁻¹ * 1)
    rw [mul_one]
  have hk := bad_compact M a ha
  have hn := one_not_bad M a ha
  exact ⟨notCog_of_siblings 1 _ hk hn f (path_continuous M a) hb,
    fun Y _ _ _ ↦ notCog_of_siblings_prod 1 _ hk hn f (path_continuous M a) hb Y⟩

/-- Every homeomorphism of a fan space is a left translation. -/
theorem fanSpace_shift (M : Model) (f : FanSpace M ≃ₜ FanSpace M) :
    ∃ g, ∀ x, f x = g * x :=
  shift _ (FanLabels.distinct M) f

/-- A fan space is uniquely homogeneous. -/
instance fanSpace_uniquelyHomogeneous (M : Model) : UniquelyHomogeneousSpace (FanSpace M) :=
  sharp_of_translations (translate _) (fun _ _ ↦ rfl) (fanSpace_shift M)

/-- There is a compact, uniquely homogeneous, non-Hausdorff T₁ space sharing with the fan space
of `M` commutativity and torsion of the homeomorphism group and bihomogeneity, whose
homeomorphism group fails to have continuous operations in the compact-open topology, is
countable exactly when `small`, and which is countable dense homogeneous exactly when `cdh`. -/
def CompactTreeProfile (M : Model) (small cdh : Prop) : Prop :=
  ∃ (Z : Type) (_ : TopologicalSpace Z), UniquelyHomogeneousSpace Z ∧
    CompactSpace Z ∧ ¬ T2Space Z ∧ T1Space Z ∧
    (CountableHomeomorphismGroup Z ↔ small) ∧
    (AbelianHomeomorphismGroup Z ↔ AbelianHomeomorphismGroup (FanSpace M)) ∧
    (TorsionHomeomorphismGroup Z ↔ TorsionHomeomorphismGroup (FanSpace M)) ∧
    (BihomogeneousSpace Z ↔ BihomogeneousSpace (FanSpace M)) ∧
    ¬ CompactOpenHomeoGroup Z ∧ (CountableDenseHomogeneousSpace Z ↔ cdh)

/-- The fan space itself realises the profile with a countable homeomorphism group. -/
theorem compactTreeProfile_countable (M : Model) : CompactTreeProfile M True False := by
  have ht := notT2 (FanLabels.models M)
  exact ⟨FanSpace M, inferInstance, inferInstance, inferInstance, ht, inferInstance,
    iff_true_intro (countable_of_translations (fanSpace_shift M)), Iff.rfl, Iff.rfl, Iff.rfl,
    (not_compactOpenHomeoGroup_tree _).1, iff_false_intro (not_cdh_of_separable_of_not_t2 ht)⟩

/-- A split product of an uncountable compact factor with the fan space realises the profile
with an uncountable homeomorphism group, with countable dense homogeneity equivalent to
nonseparability of the factor. -/
theorem compactTreeProfile_of_splits (M : Model) {X : Type} [TopologicalSpace X] [Uncountable X]
    [CompactSpace X] [T1Space X] [UniquelyHomogeneousSpace X] [AbelianHomeomorphismGroup X]
    [TorsionHomeomorphismGroup X] [BihomogeneousSpace X] (h : SplitsProduct X (FanSpace M)) :
    CompactTreeProfile M False (¬ SeparableSpace X) := by
  have := h.sharp
  have ht : ¬ T2Space (X × FanSpace M) := not_t2Space_prod_of_right (notT2 (FanLabels.models M))
  refine ⟨X × FanSpace M, inferInstance, h.sharp, inferInstance, ht, inferInstance,
    iff_false_intro not_countableHomeomorphismGroup_prod, h.abelian_iff, h.torsion_iff,
    h.bihomogeneous_iff, (not_compactOpenHomeoGroup_tree _).2 X, ?_,
    cdh_prod_of_not_separable_left⟩
  intro hd hs
  exact not_cdh_of_separable_of_not_t2 ht hd

/-- A product with the separable compact Boolean factor realises the profile with an
uncountable homeomorphism group and without countable dense homogeneity. -/
theorem compactTreeProfile_separable (M : Model) : CompactTreeProfile M False False := by
  have he : (¬ SeparableSpace BooleanFactor.X) = False :=
    propext (iff_false_intro (fun h ↦ h inferInstance))
  have h := compactTreeProfile_of_splits M (BooleanFactor.split (FanSpace M))
  rwa [he] at h

/-- A product with the nonseparable chain factor realises the profile with an uncountable
homeomorphism group and with countable dense homogeneity. -/
theorem compactTreeProfile_nonseparable (M : Model) : CompactTreeProfile M False True := by
  have he : (¬ SeparableSpace OmegaFactor.X) = True :=
    propext (iff_true_intro (AxisChain.notSeparable Axes.Omega.chain))
  exact he ▸ compactTreeProfile_of_splits M (OmegaFactor.split (FanSpace M))

/-- The homeomorphism group of the mixed fan space is not abelian. -/
theorem fanSpace_mixed_not_abelian : ¬ AbelianHomeomorphismGroup (FanSpace mixed) :=
  noncomm_of_translations (translate (FanLabels.models mixed)) (fun _ _ ↦ rfl)
    (FanLabels.noncomm mixed mixed_noncomm)

/-- The homeomorphism group of the mixed fan space is not torsion. -/
theorem fanSpace_mixed_not_torsion : ¬ TorsionHomeomorphismGroup (FanSpace mixed) :=
  aperiodic_of_translations (translate (FanLabels.models mixed)) (fun _ _ ↦ rfl)
    (FanLabels.aperiodic mixed mixed_order)

/-- The homeomorphism group of the periodic fan space is not abelian. -/
theorem fanSpace_periodic_not_abelian : ¬ AbelianHomeomorphismGroup (FanSpace periodic) :=
  noncomm_of_translations (translate (FanLabels.models periodic)) (fun _ _ ↦ rfl)
    (FanLabels.noncomm periodic periodic_noncomm)

/-- The homeomorphism group of the periodic fan space is torsion. -/
theorem fanSpace_periodic_torsion : TorsionHomeomorphismGroup (FanSpace periodic) :=
  torsion_of_translations (fanSpace_shift periodic)
    (FanLabels.torsion periodic periodic_order)

/-- The homeomorphism group of the cyclic fan space is abelian. -/
theorem fanSpace_cyclic_abelian : AbelianHomeomorphismGroup (FanSpace cyclic) :=
  comm_of_translations (fanSpace_shift cyclic)
    (FanLabels.comm cyclic cyclic_comm)

/-- The homeomorphism group of the cyclic fan space is not torsion. -/
theorem fanSpace_cyclic_not_torsion : ¬ TorsionHomeomorphismGroup (FanSpace cyclic) :=
  aperiodic_of_translations (translate (FanLabels.models cyclic)) (fun _ _ ↦ rfl)
    (FanLabels.aperiodic cyclic cyclic_order)

/-- The homeomorphism group of the ternary fan space is abelian. -/
theorem fanSpace_ternary_abelian : AbelianHomeomorphismGroup (FanSpace ternary) :=
  comm_of_translations (fanSpace_shift ternary)
    (FanLabels.comm ternary ternary_comm)

/-- The homeomorphism group of the ternary fan space is torsion. -/
theorem fanSpace_ternary_torsion : TorsionHomeomorphismGroup (FanSpace ternary) :=
  torsion_of_translations (fanSpace_shift ternary)
    (FanLabels.torsion ternary ternary_torsion)

/-- The ternary fan space is not bihomogeneous. -/
theorem fanSpace_ternary_not_bihomogeneous : ¬ BihomogeneousSpace (FanSpace ternary) :=
  nonbool_of_translations (fanSpace_shift ternary) (FanLabels.nonbool ternary ternary_nonbool)

/-- The homeomorphism group of the Boolean fan space is abelian. -/
theorem fanSpace_boolean_abelian : AbelianHomeomorphismGroup (FanSpace boolean) :=
  comm_of_translations (fanSpace_shift boolean)
    (FanLabels.comm boolean (mul_comm (G := V 2)))

/-- The homeomorphism group of the Boolean fan space is torsion. -/
theorem fanSpace_boolean_torsion : TorsionHomeomorphismGroup (FanSpace boolean) :=
  torsion_of_translations (fanSpace_shift boolean)
    (FanLabels.torsion boolean boolean_torsion)

/-- The Boolean fan space is bihomogeneous. -/
theorem fanSpace_boolean_bihomogeneous : BihomogeneousSpace (FanSpace boolean) :=
  bi_of_translations (translate (FanLabels.models boolean)) (fun _ _ ↦ rfl)
    (FanLabels.boolean boolean boolean_inv)

end TopologyByExample.Spaces.Incidence.BoundedAxes
