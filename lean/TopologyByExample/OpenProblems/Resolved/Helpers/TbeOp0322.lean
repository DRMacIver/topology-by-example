/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.Topology.Algebra.Group.Quotient
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.Consolidated.TbeOp0322

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0322`

Consolidated from 3 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0322/Coarsening.lean
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TbeOp0322/Cyclic.lean
section _Consolidated_002

/-!
# Compact cyclic closures forced by minimality

For each character we use the whole orbit function on the acting group, with its compact-open
topology. This gives an equivariant map even when individual characters do not have open
stabilizers. For a fixed element each orbit function is locally constant, so its powers lie
in a compact set of functions obtained by arbitrary substitutions of its values.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

variable {M A : Type*} [Group M] [TopologicalSpace M] [IsTopologicalGroup M]
    [Group A] [TopologicalSpace A]

/-- A locally compact subgroup of a Hausdorff group is closed. -/
theorem isClosedEmbedding_of_locallyCompact [T2Space M] [LocallyCompactSpace A]
    (f : A →* M) (h : IsEmbedding f) : IsClosedEmbedding f := by
  obtain ⟨K, hc, hn⟩ := exists_compact_mem_nhds (1 : A)
  have hK : f '' K ∈ 𝓝[range f] f 1 := h.isInducing.map_nhds_eq 1 ▸ image_mem_map hn
  obtain ⟨U, hu, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hK
  refine ⟨h, f.range.isClosed_of_isLocallyClosedAt (x := f 1) ⟨1, rfl⟩
    ⟨U, hu, f '' K, (hc.image h.continuous).isClosed, ?_⟩⟩
  exact Subset.antisymm (subset_inter inter_subset_left hs)
    (inter_subset_inter_right _ (image_subset_range _ _))

omit [Group M] [IsTopologicalGroup M] in
private theorem compact_values (g : C(M, Circle)) (hg : IsLocallyConstant g) :
    ∃ K : Set C(M, Circle), IsCompact K ∧ ∀ n : ℤ, g ^ n ∈ K := by
  let F : (Circle → Circle) → C(M, Circle) := fun u => ⟨u ∘ g, (hg.comp u).continuous⟩
  have hf : Continuous F := by
    apply ContinuousMap.continuous_of_continuous_uncurry
    apply continuous_iff_continuousAt.mpr
    intro p
    apply ((continuous_apply (g p.2)).comp
      (continuous_fst (Y := M) (X := Circle → Circle))).continuousAt.congr_of_eventuallyEq
    filter_upwards [continuous_snd.continuousAt
      ((IsLocallyConstant.iff_eventually_eq _).mp hg p.2)] with q hq
    exact congrArg q.1 hq
  exact ⟨range F, isCompact_range hf, fun n => ⟨fun z => z ^ n, by ext; rfl⟩⟩

private noncomputable def shift (m : M) (f : C(M, Circle)) : C(M, Circle) :=
  f.comp ⟨fun u => u * m, continuous_mul_const m⟩

private theorem continuous_shift [LocallyCompactSpace M] :
    Continuous (fun p : M × C(M, Circle) => shift p.1 p.2) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact continuous_fst.snd.eval (continuous_snd.mul continuous_fst.fst)

variable (B : Subgroup M) [B.Normal]

private theorem continuous_conjugation :
    Continuous (fun p : M × B => MulAut.conjNormal p.1 p.2) := by
  apply continuous_induced_rng.mpr
  exact (continuous_fst.mul (continuous_subtypeVal.comp continuous_snd)).mul continuous_fst.inv

private noncomputable def orbitMap : B →* (ContinuousMonoidHom B Circle → C(M, Circle)) where
  toFun x χ := ⟨fun m => χ (MulAut.conjNormal m x), χ.continuous.comp
    ((continuous_conjugation B).comp (continuous_id.prodMk continuous_const))⟩
  map_one' := by
    ext χ m : 2
    change χ (MulAut.conjNormal m 1) = 1
    rw [map_one, map_one]
  map_mul' x y := by
    ext χ m : 2
    change χ (MulAut.conjNormal m (x * y)) = χ (MulAut.conjNormal m x) *
      χ (MulAut.conjNormal m y)
    rw [map_mul, map_mul]

variable [LocallyCompactSpace M]

private theorem embedding_orbitMap (hM : IsMinimalGroup M) (hc : IsClosed (B : Set M))
    (hs : ∀ x : B, x ≠ 1 → ∃ χ : ContinuousMonoidHom B Circle, χ x ≠ 1) :
    IsEmbedding (orbitMap B) := by
  refine isEmbedding_of_equivariant B (orbitMap B) hM hc ?_ ?_
    (fun m f χ => shift m (f χ)) ?_ ?_
  · refine continuous_pi fun χ => ContinuousMap.continuous_of_continuous_uncurry _ ?_
    exact χ.continuous.comp ((continuous_conjugation B).comp continuous_swap)
  · rw [injective_iff_map_eq_one]
    intro x hx
    by_contra h
    obtain ⟨χ, hχ⟩ := hs x h
    have he : χ (MulAut.conjNormal (1 : M) x) = 1 :=
      congrArg (fun f : ContinuousMonoidHom B Circle → C(M, Circle) => f χ 1) hx
    exact hχ (by simpa using he)
  · refine continuous_pi fun χ => ?_
    exact continuous_shift.comp (continuous_fst.prodMk ((continuous_apply χ).comp continuous_snd))
  · intro m x
    ext χ u : 2
    change χ (MulAut.conjNormal u (MulAut.conjNormal m x)) = χ (MulAut.conjNormal (u * m) x)
    rw [map_mul, MulAut.mul_apply]

/-- In a locally compact minimal group, let `B` be a closed normal subgroup centralized
by the identity component. If characters separate points of `B`, then each of its cyclic
subgroups is relatively compact. -/
theorem compact_zpowers_of_characters (hM : IsMinimalGroup M) (hc : IsClosed (B : Set M))
    (h₀ : ∀ m ∈ connectedComponent (1 : M), ∀ a : B, MulAut.conjNormal m a = a)
    (hs : ∀ x : B, x ≠ 1 → ∃ χ : ContinuousMonoidHom B Circle, χ x ≠ 1)
    (x : M) (hx : x ∈ B) : IsCompact (closure (Subgroup.zpowers x : Set M)) := by
  have : LocallyCompactSpace B := hc.locallyCompactSpace
  let a : B := ⟨x, hx⟩
  have he := isClosedEmbedding_of_locallyCompact (orbitMap B) (embedding_orbitMap B hM hc hs)
  have hl (χ : ContinuousMonoidHom B Circle) : IsLocallyConstant (orbitMap B a χ) :=
    locallyConstant_orbit MulAut.conjNormal (continuous_conjugation B) h₀ χ a
  choose K hK hp using fun χ => compact_values _ (hl χ)
  have hcl := (he.isCompact_preimage (isCompact_pi_infinite hK)).image
    (continuous_subtypeVal (p := fun y => y ∈ B))
  refine hcl.closure_of_subset ?_
  intro y hy
  obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
  refine ⟨a ^ n, ?_, Subgroup.coe_zpow B a n⟩
  rw [mem_preimage, map_zpow]
  exact fun χ => hp χ n

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_002

-- Source: TbeOp0322/Periodic.lean
section _Consolidated_003

/-!
# The centre of the identity component of a locally compact minimal group

Every element of this centre generates a subgroup with compact closure. We do not need
compact generation of the centre or any description of its factors.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped IsMulCommutative

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a locally compact minimal group, cyclic subgroups of the centre of the identity
component have compact closure. -/
theorem compact_zpowers_of_central [LocallyCompactSpace G] [T2Space G] (hG : IsMinimalGroup G)
    (x : G) (hx : x ∈ connectedComponent (1 : G))
    (he : ∀ m ∈ connectedComponent (1 : G), x * m = m * x) :
    IsCompact (closure (Subgroup.zpowers x : Set G)) := by
  let H := Subgroup.connectedComponentOfOne G
  have : H.Normal := normal_component
  let B := H ⊓ Subgroup.centralizer (H : Set G)
  have : B.Normal := by infer_instance
  have : IsMulCommutative B := ⟨⟨fun a b => Subtype.ext
    ((Subgroup.mem_centralizer_iff.mp b.property.2) a.val a.property.1)⟩⟩
  have hB : IsClosed (B : Set G) := isClosed_connectedComponent.inter
    (isClosed_centralizer (H : Set G))
  have : LocallyCompactSpace B := hB.locallyCompactSpace
  have hc (m : G) (hm : m ∈ connectedComponent (1 : G)) (a : B) :
      MulAut.conjNormal m a = a := by
    apply Subtype.ext
    rw [MulAut.conjNormal_apply, Subgroup.mem_centralizer_iff.mp a.property.2 m hm,
      mul_inv_cancel_right]
  exact compact_zpowers_of_characters B hG hB hc characters_separate x
    ⟨hx, Subgroup.mem_centralizer_iff.mpr (fun m hm => (he m hm).symm)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_003
