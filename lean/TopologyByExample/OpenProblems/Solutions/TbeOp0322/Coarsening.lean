/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.GroupTheory.SemidirectProduct

/-!
# Normal subgroups of minimal groups

A closed normal subgroup of a minimal group admits no strictly coarser Hausdorff group topology
making the ambient conjugation action jointly continuous. We use the semidirect product of the
subgroup with its ambient group and divide by the kernel of multiplication. This argument
requires neither minimality of an open subgroup nor centrality in the ambient group.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open SemidirectProduct

variable {M K : Type*} [Group M] [t : TopologicalSpace M]

/-- Continuous injective homomorphisms from minimal groups into Hausdorff topological groups
are topological embeddings. -/
theorem isEmbedding_of_minimal [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [T2Space K]
    (hM : IsMinimalGroup M) (f : M →* K) (hc : Continuous f) (hi : Injective f) :
    IsEmbedding f := by
  have ht : @T2Space M (TopologicalSpace.induced f inferInstance) := by
    let : TopologicalSpace M := TopologicalSpace.induced f inferInstance
    exact (IsEmbedding.mk (IsInducing.induced f) hi).t2Space
  exact ⟨⟨(hM.2.2 _ (continuous_iff_le_induced.mp hc)
    (isTopologicalGroup_induced f) ht).symm⟩, hi⟩

variable [IsTopologicalGroup M] [TopologicalSpace K] [Group K] [IsTopologicalGroup K]
    (A : Subgroup M) [A.Normal] (f : A →* K)

private abbrev extension (A : Subgroup M) [A.Normal] := A ⋊[MulAut.conjNormal] M

private def coordinates (p : extension A) : K × M := (f p.left, p.right)

private def multiply : extension A →* M :=
  lift A.subtype (MonoidHom.id M) fun _ => rfl

private theorem topological_extension (act : M → K → K)
    (hact : Continuous fun p : M × K => act p.1 p.2)
    (h : ∀ (m : M) (a : A), f (MulAut.conjNormal m a) = act m (f a)) :
    @IsTopologicalGroup (extension A) (TopologicalSpace.induced (coordinates A f)
      inferInstance) _ := by
  let : TopologicalSpace (extension A) := TopologicalSpace.induced (coordinates A f) inferInstance
  have hc : Continuous (coordinates A f) := continuous_induced_dom
  have hl : Continuous fun p : extension A => f p.left := hc.fst
  have hr : Continuous fun p : extension A => p.right := hc.snd
  refine { continuous_mul := continuous_induced_rng.mpr ?_,
           continuous_inv := continuous_induced_rng.mpr ?_ }
  · simp only [comp_def, coordinates, mul_left, mul_right, map_mul, h]
    exact ((hl.comp continuous_fst).mul (hact.comp
      ((hr.comp continuous_fst).prodMk (hl.comp continuous_snd)))).prodMk
      ((hr.comp continuous_fst).mul (hr.comp continuous_snd))
  · simp only [comp_def, coordinates, inv_left, inv_right, h, map_inv f]
    exact (hact.comp (hr.inv.prodMk hl.inv)).prodMk hr.inv

omit [IsTopologicalGroup K] in
private theorem closed_kernel [T2Space K] (hA : IsClosed (A : Set M))
    (hc : Continuous f) (hi : Injective f) :
    @IsClosed (extension A) (TopologicalSpace.induced (coordinates A f) inferInstance)
      ((multiply A).ker : Set (extension A)) := by
  let : TopologicalSpace (extension A) := TopologicalSpace.induced (coordinates A f) inferInstance
  have hgraph : IsClosed {p : K × A | p.1 = f p.2⁻¹} :=
    isClosed_eq continuous_fst (hc.comp continuous_snd.inv)
  have hcl := (IsClosedEmbedding.id.prodMap hA.isClosedEmbedding_subtypeVal).isClosedMap _ hgraph
  convert hcl.preimage (show Continuous (coordinates A f) from continuous_induced_dom) using 1
  ext p
  change (p.left : M) * p.right = 1 ↔
    ∃ q : K × A, q.1 = f q.2⁻¹ ∧ (q.1, (q.2 : M)) = (f p.left, p.right)
  constructor
  · intro hp
    exact ⟨(f p.left, p.left⁻¹), by simp, Prod.ext rfl (inv_eq_of_mul_eq_one_right hp)⟩
  · rintro ⟨⟨k, a⟩, hka, he⟩
    have ha : p.left = a⁻¹ := hi ((congrArg Prod.fst he).symm.trans hka)
    rw [ha, ← (show (a : M) = p.right from congrArg Prod.snd he)]
    exact inv_mul_cancel _

/-- Suppose a closed normal subgroup `A` of a minimal group `M` admits a continuous injective
homomorphism `f` into a Hausdorff topological group. If conjugation on `A` extends to a jointly
continuous action on the codomain, then `f` is a topological embedding. -/
theorem isEmbedding_of_equivariant [T2Space K] (hM : IsMinimalGroup M)
    (hA : IsClosed (A : Set M)) (hc : Continuous f) (hi : Injective f)
    (act : M → K → K) (hact : Continuous fun p : M × K => act p.1 p.2)
    (h : ∀ (m : M) (a : A), f (MulAut.conjNormal m a) = act m (f a)) :
    IsEmbedding f := by
  let : TopologicalSpace (extension A) := TopologicalSpace.induced (coordinates A f) inferInstance
  have : IsTopologicalGroup (extension A) := topological_extension A f act hact h
  let D := (multiply A).ker
  have : IsClosed (D : Set (extension A)) := closed_kernel A f hA hc hi
  let π := QuotientGroup.mk' D
  have hπ : Continuous π := QuotientGroup.continuous_mk
  let g := π.comp (inr : M →* extension A)
  have hinr : Continuous (inr : M → extension A) :=
    continuous_induced_rng.mpr ((continuous_const (y := f 1)).prodMk continuous_id)
  have hg : IsEmbedding g := by
    refine isEmbedding_of_minimal hM g (hπ.comp hinr) ?_
    rw [injective_iff_map_eq_one]
    intro m hm
    have he : multiply A (inr m) = 1 := (QuotientGroup.eq_one_iff _).mp hm
    change (1 : M) * m = 1 at he
    simpa using he
  have he : g ∘ (Subtype.val : A → M) = π ∘ (inl : A → extension A) := by
    ext a
    apply QuotientGroup.eq.mpr
    change multiply A ((inr (a : M))⁻¹ * inl a) = 1
    rw [map_mul, map_inv]
    change ((1 : M) * (a : M))⁻¹ * ((a : M) * 1) = 1
    simp
  have hcomp := hg.isInducing.comp (IsInducing.subtypeVal (t := (A : Set M)))
  change IsInducing (g ∘ (Subtype.val : A → M)) at hcomp
  rw [he] at hcomp
  have hinl : Continuous (inl : A → extension A) :=
    continuous_induced_rng.mpr (hc.prodMk continuous_const)
  have hl := IsInducing.of_comp hinl hπ hcomp
  refine ⟨⟨le_antisymm (continuous_iff_le_induced.mp hc) ?_⟩, hi⟩
  have hle := hl.eq_induced
  change _ = TopologicalSpace.induced _ (TopologicalSpace.induced _ _) at hle
  rw [induced_compose] at hle
  exact le_trans (induced_mono (g := f) (continuous_iff_le_induced.mp
    (show Continuous fun k : K => (k, (1 : M)) from continuous_id.prodMk continuous_const)))
    (by rw [induced_compose]; exact hle.ge)

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
