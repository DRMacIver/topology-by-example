/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.KIndStep
import TopologyByExample.OpenProblems.Resolved.Thresholds
import TopologyByExample.OpenProblems.Resolved.ClassIndex
import TopologyByExample.OpenProblems.Resolved.SystemExtensor
import TopologyByExample.OpenProblems.Resolved.PolyhedronFibre
import TopologyByExample.OpenProblems.Resolved.JoinSpace
import TopologyByExample.OpenProblems.Resolved.Circle
import TopologyByExample.OpenProblems.Resolved.PlankExtensor
import TopologyByExample.OpenProblems.Resolved.Separators
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import Mathlib.Tactic

/-!
# Compact spaces of dimension two and large inductive dimension `n` modulo a complex

Let `K` be a finite simplicial complex for which the join of two copies of the realization is not
contractible, and let `n ≥ 3`. There is a compact Hausdorff space of dimension two modulo `K` with
large inductive dimension `n` modulo `K`. One summand is a compact metrizable space of dimension
two modulo `K`, whose inductive dimension is at most two. The other summand is a closed subset of
a space which is obtained from a point in finitely many steps, each of which raises the inductive
dimension modulo `K` and keeps the join of three copies of the realization an absolute extensor.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ComplexInd

open QagtPartQ1 ClosedUnions Polyhedron JoinRaise JoinCoord JoinDim NbhdExtensor

theorem isAbsExtensor_target {X L L' : Type} [TopologicalSpace X] [TopologicalSpace L]
    [TopologicalSpace L'] (e : L ≃ₜ L') (h : IsAbsExtensor X L) : IsAbsExtensor X L' := by
  intro F hF f hf
  obtain ⟨g, hg, hgf⟩ := h F hF (e.symm ∘ f) (e.symm.continuous.comp hf)
  exact ⟨e ∘ g, e.continuous.comp hg, fun x ↦ by simp [hgf]⟩

variable {m : ℕ} {K : Set (Finset (Fin m))}

/-- The realization is a closed subset of a cube. -/
theorem exists_cube_embedding : ∃ e : GeomRealization K → Fin m → unitInterval,
    IsClosedEmbedding e := by
  have h1 : ∀ (x : GeomRealization K) i, x.val i ∈ unitInterval := fun x i ↦
    ⟨x.property.1 i, x.property.2.1 ▸ Finset.single_le_sum (fun j _ ↦ x.property.1 j)
      (Finset.mem_univ i)⟩
  refine ⟨fun x i ↦ ⟨x.val i, h1 x i⟩, Continuous.isClosedEmbedding ?_ fun x y h ↦ ?_⟩
  · exact continuous_pi fun i ↦ ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _
  · exact Subtype.ext (funext fun i ↦ congrArg Subtype.val (congrFun h i))

/-- The first space of the construction. -/
theorem tower_point {L : Type} [TopologicalSpace L] {j : ℕ} (hE : Ext (j + 1) L) :
    Tower K L 0 PUnit where
  compact := inferInstance
  t2 := inferInstance
  dense := ⟨fun _ ↦ PUnit.unit, fun _ ↦ subset_closure ⟨0, rfl⟩, fun _ _ ↦ Joined.refl _⟩
  extensor := hE PUnit (GeneralPosition.cut_le (Nat.succ_le_succ (Nat.zero_le j))
    ((Separators.cut_one_singleton PUnit.unit).mono fun _ _ ↦ rfl))
  finite := ⟨1, (Separators.cut_one_singleton PUnit.unit).mono fun _ _ ↦ rfl⟩
  large := fun h ↦ (h : univ = (∅ : Set PUnit)).subset (mem_univ PUnit.unit)

theorem exists_tower (hK : IsSimplicialComplex m K) {l : ℕ} {P : Set (Finset (Fin l))}
    (hP : IsSimplicialComplex l P) {d : ℕ} (hE : Ext (d + 3) (GeomRealization P))
    (hd : ¬ Ext (d + 2) (GeomRealization K)) (j : ℕ) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Tower K (GeomRealization P) j Y := by
  obtain ⟨X, _, _, _, hX, hXK⟩ := exists_not_isAbsExtensor hd
  obtain ⟨F, hF, hFK, hno⟩ : ∃ F : Fin m → Set X, (∀ i, IsClosed (F i)) ∧
      (∀ s : Finset (Fin m), ∀ y, (∀ i ∈ s, y ∈ F i) → s ∈ K) ∧
      ¬ ∃ U : Fin m → Set X, (∀ i, IsOpen (U i) ∧ F i ⊆ U i) ∧
        (∀ s : Finset (Fin m), ∀ y, (∀ i ∈ s, y ∈ U i) → s ∈ K) ∧ ⋃ i, U i = univ := by
    by_contra hcon
    exact hXK (isAbsExtensor_of_systems hK fun F hF hFK ↦ by
      by_contra h
      exact hcon ⟨F, hF, hFK, h⟩)
  induction j with
  | zero => exact ⟨PUnit, inferInstance, tower_point hE⟩
  | succ j ih =>
    obtain ⟨Y, _, hY⟩ := ih
    exact hY.next hK hP hE hX hF hFK hno

/-- For each complex with noncontractible join and each `n ≥ 3` there is a compact Hausdorff space
of dimension two and large inductive dimension `n` modulo the complex. -/
public theorem op4488 : FedorchukCompactSeparatingKDimTwoFromKIndN := by
  intro m n K hK hn hc
  obtain ⟨n, rfl⟩ : ∃ r, n = r + 1 := ⟨n - 1, by omega⟩
  let L : Type := GeomRealization K
  have : Nonempty L := ⟨vert hK ⟨0, hK.1⟩⟩
  have hL : NbhdExt L := nbhdExt_of_isANRCompact (isANRCompact_geomRealization hK)
  have hL2 : NbhdExt (TopJoin L L) := nbhdExt_join hL hL
  have : Nonempty (TopJoin L L) := ⟨mk (Classical.arbitrary L) (Classical.arbitrary L) 0⟩
  -- the joins are polyhedra
  obtain ⟨e₂⟩ := nonempty_homeomorph_join hK hK (Homeomorph.refl L) (Homeomorph.refl L)
  have hK2 := isSimplicialComplex_joinC hK hK
  obtain ⟨e₃⟩ := nonempty_homeomorph_join hK hK2 (Homeomorph.refl L) e₂
  have hK3 := isSimplicialComplex_joinC hK hK2
  -- the dimensions in which the joins stop being absolute extensors
  have h2 : ¬ ∀ j, Ext j (TopJoin L L) := fun h ↦ by
    obtain ⟨e, he⟩ := exists_cube_embedding (K := joinC K K)
    exact hc (contractible_of_ext (he.comp e₂.isClosedEmbedding) h)
  have h1 : ¬ ∀ j, Ext j L := fun h ↦ h2 fun j ↦ by
    cases j with
    | zero =>
      intro X _ _ _ hX F _ f _
      have : IsEmpty X := univ_eq_empty_iff.1 hX
      exact ⟨isEmptyElim, continuous_of_const isEmptyElim, fun x ↦ isEmptyElim x.val⟩
    | succ j => exact (h j).join hL hL
  obtain ⟨d, hd, hd'⟩ := exists_threshold hL h1
  obtain ⟨q, hq, hq'⟩ := exists_threshold hL2 h2
  have hE : Ext (d + 3) (GeomRealization (joinC K (joinC K K))) := fun X _ _ _ hX ↦
    isAbsExtensor_target e₃ (((hd.join hL hL).join hL hL2) X hX)
  -- the two summands
  obtain ⟨X, _, _, _, hX, hXK⟩ := exists_not_isAbsExtensor hq'
  have hX2 : LDimLe 2 L X := (hq.join hL hL2) X hX
  have hX3 : KCut K 3 (univ : Set X) := kCut_of_lDimLe hK hX2
  obtain ⟨Y, _, hY⟩ := exists_tower hK hK3 hE hd' (n + 1)
  have := hY.compact
  have := hY.t2
  obtain ⟨N, hN⟩ := hY.finite
  obtain ⟨S, hS, hS1, hS2⟩ := exists_closed hY.large N (kCut_of_cut hK isClosed_univ hN)
  have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isCompact
  have hSe := hS.isClosedEmbedding_subtypeVal
  have hS1' : KCut K (n + 1 + 1) (univ : Set S) := KCut.of_image hSe (by
    rwa [image_univ, Subtype.range_coe])
  have hS2' : ¬ KCut K (n + 1) (univ : Set S) := fun h ↦ hS2 (by
    have h3 := h.image hSe
    rwa [image_univ, Subtype.range_coe] at h3)
  have hSd : LDimLe 2 L S := isAbsExtensor_target e₃.symm
    (CircleExtensor.isAbsExtensor_of_isClosedEmbedding hSe hY.extensor)
  refine ⟨S ⊕ X, inferInstance, inferInstance, inferInstance, ?_, fun h ↦ ?_, ?_, fun h ↦ ?_⟩
  · intro F hF f hf
    obtain ⟨g, hg, hgf⟩ := hSd (Sum.inl ⁻¹' F) (hF.preimage continuous_inl)
      (fun x ↦ f ⟨Sum.inl x.val, x.property⟩)
      (hf.comp ((continuous_inl.comp continuous_subtypeVal).subtype_mk _))
    obtain ⟨g', hg', hgf'⟩ := hX2 (Sum.inr ⁻¹' F) (hF.preimage continuous_inr)
      (fun x ↦ f ⟨Sum.inr x.val, x.property⟩)
      (hf.comp ((continuous_inr.comp continuous_subtypeVal).subtype_mk _))
    refine ⟨Sum.elim g g', continuous_sumElim.2 ⟨hg, hg'⟩, ?_⟩
    rintro ⟨x | x, hx⟩
    exacts [hgf ⟨x, hx⟩, hgf' ⟨x, hx⟩]
  · exact hXK (CircleExtensor.isAbsExtensor_of_isClosedEmbedding
      IsClosedEmbedding.inr h)
  · refine (kIndLe_iff hK).2 ?_
    rw [← range_inl_union_range_inr, ← image_univ, ← image_univ]
    refine KCut.disjoint_union (hS1'.image IsClosedEmbedding.inl)
      ((hX3.le (by omega)).image IsClosedEmbedding.inr)
      (IsClosedEmbedding.inl.isClosedMap _ isClosed_univ)
      (IsClosedEmbedding.inr.isClosedMap _ isClosed_univ) ?_
    rw [image_univ, image_univ]
    exact isCompl_range_inl_range_inr.disjoint
  · have h3 := (kIndLe_iff hK).1 h
    rw [Nat.add_sub_cancel] at h3
    exact hS2' (KCut.of_image IsClosedEmbedding.inl (h3.mono
      (IsClosedEmbedding.inl.isClosedMap _ isClosed_univ) (subset_univ _)))

end TopologyByExample.OpenProblems.Resolved.ComplexInd
