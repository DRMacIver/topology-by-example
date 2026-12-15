/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Spaces.RigidTreeExamples
import TopologyByExample.Spaces.MADPsiSpace
import TopologyByExample.Spaces.MillerCorkscrewAttachments
import TopologyByExample.Spaces.IrrationalSlope
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.FullNormality

/-!
# Realcompactness and separation for rigid tree attachments

Attaching the rigid tree to Z gives a closed subspace of the product of
Z with the same attachment to a singleton. Over the base point of the
second factor we keep the entire first factor. Over each tree point we
keep only its prescribed approximation in Z. This preserves regularity
and realcompactness. The closed copy of Z also detects failures of
realcompactness, separation and covering properties.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.RigidReal

open RigidTreeAttachment RigidTreeAttachment.Space S2MillerRefinements

attribute [local instance] NaturalsContinuumPower.separableSpace

noncomputable section

variable {Z : Type} [TopologicalSpace Z] [SeparableSpace Z] [Nonempty Z]

private def collapse : Space Z → Space Unit
  | base _ => base ()
  | tree t => tree t

private theorem collapse_continuous : Continuous (collapse : Space Z → Space Unit) := by
  refine continuous_def.mpr fun S h ↦ ⟨h.1, ?_⟩
  intro z hz
  obtain ⟨U, -, hu, n, hn⟩ := h.2 () hz
  refine ⟨univ, isOpen_univ, trivial, n, ?_⟩
  rintro (x | t) ⟨-, ht⟩
  · exact hz
  · exact hn ⟨show proj (tree t : Space Unit) ∈ U from
      (Subsingleton.elim () _ : () = proj (tree t : Space Unit)) ▸ hu, ht⟩

private def pair (x : Space Z) := (proj x, collapse x)

private theorem pair_inducing : IsInducing (pair (Z := Z)) := by
  apply isInducing_iff_nhds.mpr
  intro x
  refine le_antisymm (map_le_iff_le_comap.mp
    ((continuous_proj.prodMk collapse_continuous).tendsto x)) ?_
  intro S hS
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hS
  cases x with
  | base z =>
    obtain ⟨V, hv, hz, n, hn⟩ := ho.2 z hx
    exact ⟨V ×ˢ tailSet Unit n, (hv.prod (tail_clopen n).2).mem_nhds ⟨hz, trivial⟩,
      by rintro (y | t) ⟨h, ht⟩ <;> exact hu (hn ⟨h, ht⟩)⟩
  | tree t =>
    have hv := (tree_openEmbedding (Z := Unit)).isOpenMap _ ho.1
    refine ⟨univ ×ˢ (tree '' (tree ⁻¹' U)), (isOpen_univ.prod hv).mem_nhds
      ⟨trivial, t, hx, rfl⟩, ?_⟩
    rintro (z | s) ⟨-, r, hr, e⟩
    · cases e
    · obtain rfl := tree.inj e
      exact hu hr

private theorem pair_closed [T2Space Z] : IsClosedEmbedding (pair (Z := Z)) := by
  refine ⟨⟨pair_inducing, ?_⟩, ?_⟩
  · rintro (x | x) (y | y) h
    · exact congrArg base (congrArg Prod.fst h)
    · cases congrArg Prod.snd h
    · cases congrArg Prod.snd h
    · exact congrArg tree (tree.inj (congrArg Prod.snd h))
  · let A : Set (Z × Tree) := {p | p.1 ≠ proj (tree p.2 : Space Z)}
    have ho : IsOpen A := isOpen_ne_fun continuous_fst
      (continuous_proj.comp (tree_openEmbedding.continuous.comp continuous_snd))
    have he : (range (pair (Z := Z)))ᶜ = Prod.map id tree '' A := by
      ext ⟨z, x⟩
      constructor
      · intro h
        cases x with
        | base u => exact (h ⟨base z, rfl⟩).elim
        | tree t => exact ⟨(z, t), fun e ↦ h ⟨tree t, Prod.ext e.symm rfl⟩, rfl⟩
      · rintro ⟨⟨y, t⟩, ht, e⟩ ⟨s, hs⟩
        have h := hs.trans e.symm
        cases s with
        | base u => cases congrArg Prod.snd h
        | tree r =>
          obtain rfl := tree.inj (congrArg Prod.snd h)
          exact ht (congrArg Prod.fst h.symm)
    apply isOpen_compl_iff.mp
    rw [he]
    exact ((Homeomorph.refl Z).isOpenMap.prodMap tree_openEmbedding.isOpenMap) _ ho


private instance : RealcompactSpace Power := by
  let : Countable (Space Unit) :=
    Function.Surjective.countable (f := Sum.elim (base : Unit → Space Unit) tree)
      (by rintro (x | t)
          · exact ⟨.inl x, rfl⟩
          · exact ⟨.inr t, rfl⟩)
  have : RealcompactSpace (Space Unit) := realcompactSpace_of_lindelofSpace
  have : RealcompactSpace ℕ := realcompactSpace_of_lindelofSpace
  exact .of_closedEmbedding pair_closed

private instance : Nonempty MADPsiSpace := ⟨PsiSpace.nat 0⟩

private theorem mad_nonreal : ¬RealcompactSpace (Space MADPsiSpace) :=
  fun _ ↦ MADPsiSpace.not_realcompactSpace (.of_closedEmbedding base_closedEmbedding)

private instance : Nonempty RatNiemytzkiCorkscrew := ⟨.neg⟩

private abbrev Screw := Space RatNiemytzkiCorkscrew

private instance : RegularSpace Screw := pair_inducing.regularSpace

private theorem nonfunctional : ¬FunctionallyHausdorffSpace Screw :=
  fun _ ↦ RatNiemytzkiCorkscrew.not_functionallyHausdorffSpace
    (.of_injective_continuous base_closedEmbedding.injective continuous_base)

end

open FrontierMined

public section

/-- TBE-OP-6921. A rigid zero-dimensional space failing realcompactness. -/
theorem op6921 : Curated100Frontier6921 :=
  ⟨Space MADPsiSpace, inferInstance, inferInstance, inferInstance, mad_nonreal⟩

/-- TBE-OP-7259. A realcompact rigid space failing full normality. -/
theorem op7259 : Curated100Frontier7259 :=
  ⟨Power, inferInstance, inferInstance, inferInstance,
    fun h ↦ Power.not_normal (normalSpace_of_fullyNormalSpace h)⟩

/-- TBE-OP-7329. A realcompact rigid space failing countable metacompactness. -/
theorem op7329 : Curated100Frontier7329 :=
  ⟨Power, inferInstance, inferInstance, inferInstance, Power.not_countablyMetacompact⟩

/-- TBE-OP-7340. A regular rigid space failing complete regularity. -/
theorem op7340 : Curated100Frontier7340 :=
  ⟨Screw, inferInstance, inferInstance, inferInstance, fun _ ↦ nonfunctional inferInstance⟩

/-- TBE-OP-7465. A regular rigid space failing functional Hausdorff separation. -/
theorem op7465 : Curated100Frontier7465 :=
  ⟨Screw, inferInstance, inferInstance, inferInstance, nonfunctional⟩

/-- TBE-OP-7468. A realcompact rigid space failing normality. -/
theorem op7468 : Curated100Frontier7468 :=
  ⟨Power, inferInstance, inferInstance, inferInstance, Power.not_normal⟩

/-- TBE-OP-7473. A realcompact rigid space failing countable paracompactness. -/
theorem op7473 : Curated100Frontier7473 :=
  ⟨Power, inferInstance, inferInstance, inferInstance,
    fun _ ↦ Power.not_countablyMetacompact inferInstance⟩

/-- TBE-OP-7474. A realcompact rigid space failing metacompactness. -/
theorem op7474 : Curated100Frontier7474 :=
  ⟨Power, inferInstance, inferInstance, inferInstance,
    fun _ ↦ Power.not_countablyMetacompact inferInstance⟩

/-- TBE-OP-7481. A rigid Urysohn space failing functional Hausdorff separation. -/
theorem op7481 : Curated100Frontier7481 :=
  ⟨Screw, inferInstance, inferInstance, inferInstance, nonfunctional⟩

/-- TBE-OP-7492. A rigid Hausdorff space failing functional Hausdorff separation. -/
theorem op7492 : Curated100Frontier7492 :=
  ⟨Screw, inferInstance, inferInstance, inferInstance, nonfunctional⟩

/-- TBE-OP-7751. A rigid Hausdorff space failing Urysohn separation. -/
theorem op7751 : Curated100Frontier7751 :=
  ⟨Space IrrationalSlope, inferInstance, inferInstance, inferInstance,
    fun _ ↦ IrrationalSlope.not_t25Space base_closedEmbedding.isEmbedding.t25Space⟩

/-- TBE-OP-7988. A completely regular rigid space failing realcompactness. -/
theorem op7988 : Curated100Frontier7988 :=
  ⟨Space MADPsiSpace, inferInstance, inferInstance, inferInstance, mad_nonreal⟩

/-- TBE-OP-8941. A regular rigid space failing realcompactness. -/
theorem op8941 : Curated100Frontier8941 :=
  ⟨Space MADPsiSpace, inferInstance, inferInstance, inferInstance, mad_nonreal⟩

end

end TopologyByExample.OpenProblems.Solutions.RigidReal
