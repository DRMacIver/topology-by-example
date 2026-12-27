/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedUnions
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.Decomposition
import TopologyByExample.OpenProblems.Resolved.Splits
import TopologyByExample.OpenProblems.Resolved.StackSmall
import TopologyByExample.OpenProblems.Resolved.Bridge
import TopologyByExample.OpenProblems.Resolved.TrLDim
import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import Mathlib.Topology.Instances.CantorSet
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic

/-!
# Continuous images of the interval which contain a given compactum

Every nonempty compact metrizable space of dimension at most `d`, where `d ≥ 1`, is embedded in a
continuous image of the interval of dimension at most `d`. We map the Cantor set onto the space
and extend this map to the interval in a product of lines; two more coordinates make the extension
injective outside the Cantor set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.PeanoHull

open ClosedUnions GeneralPosition

/-- A compact metrizable space in a continuous image of the interval. -/
theorem exists_hull {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
    [Nonempty X] {d : ℕ} (hX : Cut (d + 2) (univ : Set X)) :
    ∃ (B : Type) (_ : TopologicalSpace B) (_ : CompactSpace B) (_ : MetrizableSpace B)
      (e : X → B) (p : I → B), IsClosedEmbedding e ∧ Continuous p ∧ Function.Surjective p ∧
        Cut (d + 2) (univ : Set B) := by
  classical
  let _ := metrizableSpaceMetric X
  obtain ⟨f, hf, -⟩ := Decomposition.exists_embedding (X := X) (n := d + 1) (by
    have h1 := (cut_iff_covering isClosed_univ).1 hX
    exact DimBasic.coveringDimLe_iff.1 (DimBasic.coveringDimLe_of_isClosedEmbedding
      (Homeomorph.Set.univ X).symm.isClosedEmbedding (DimBasic.coveringDimLe_iff.2 h1)))
  obtain ⟨q₀, hq₀, hqs₀⟩ := exists_nat_bool_continuous_surjective_of_compact X
  let C : Set I := Subtype.val ⁻¹' cantorSet
  have hC : IsClosed C := isClosed_cantorSet.preimage continuous_subtypeVal
  let q : C → X := fun t ↦ q₀ (cantorSetHomeomorphNatToBool ⟨t.val.val, t.property⟩)
  have hq : Continuous q := hq₀.comp (cantorSetHomeomorphNatToBool.continuous.comp
    ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _))
  have hqs : Function.Surjective q := fun x ↦ by
    obtain ⟨a, rfl⟩ := hqs₀ x
    let c := cantorSetHomeomorphNatToBool.symm a
    refine ⟨⟨⟨c.val, cantorSet_subset_unitInterval c.property⟩, c.property⟩, ?_⟩
    change q₀ (cantorSetHomeomorphNatToBool c) = _
    rw [Homeomorph.apply_symm_apply]
  have hCne : C.Nonempty := ⟨_, (hqs (Classical.arbitrary X)).choose.property⟩
  obtain ⟨Q, hQ⟩ := ContinuousMap.exists_restrict_eq hC ⟨f ∘ q, hf.continuous.comp hq⟩
  have hQC : ∀ t : C, Q t = f (q t) := fun t ↦ DFunLike.congr_fun hQ t
  let δ : I → ℝ := fun t ↦ Metric.infDist t C
  have hδ : Continuous δ := Metric.continuous_infDist_pt C
  have hδ0 : ∀ t, δ t = 0 ↔ t ∈ C := fun t ↦ (hC.mem_iff_infDist_zero hCne).symm
  let P : I → (ℕ → ℝ) × ℝ × ℝ := fun t ↦ (Q t, δ t, δ t * t)
  have hP : Continuous P := by fun_prop
  have hcomp : CompactSpace (range P) := isCompact_iff_compactSpace.1 (isCompact_range hP)
  have hPC : ∀ t : C, P t = (f (q t), 0, 0) := fun t ↦ by
    have h0 := (hδ0 t).2 t.property
    exact Prod.ext (hQC t) (Prod.ext h0 (by change δ t * _ = 0; rw [h0, zero_mul]))
  have hPinj : ∀ s t, P s = P t → s ∉ C → s = t := fun s t h hs ↦ by
    have h1 : δ s = δ t := congrArg (fun p ↦ p.2.1) h
    have h2 : δ s * s = δ t * t := congrArg (fun p ↦ p.2.2) h
    rw [← h1] at h2
    exact Subtype.ext (mul_left_cancel₀ (fun h0 ↦ hs ((hδ0 s).1 h0)) h2)
  let e : X → range P := fun x ↦ ⟨(f x, 0, 0), by
    obtain ⟨t, rfl⟩ := hqs x
    exact ⟨t, hPC t⟩⟩
  have he : IsClosedEmbedding e := by
    refine Continuous.isClosedEmbedding ((hf.continuous.prodMk continuous_const).subtype_mk _)
      fun x y h ↦ hf.injective ?_
    exact congrArg (fun z : range P ↦ z.val.1) h
  have hp : Continuous (rangeFactorization P) := hP.subtype_mk _
  refine ⟨range P, inferInstance, hcomp, inferInstance, e, rangeFactorization P, he, hp,
    rangeFactorization_surjective, ?_⟩
  obtain ⟨G, hG, hGC, hGU, -⟩ := hC.isOpen_compl.exists_iUnion_isClosed
  have hI : Cut 2 (univ : Set I) := Splits.cut_two_of_small
    (Decomposition.coveringDimLe_iff_small.1 CircleExtensor.coveringDimLe_interval)
  have hinj : ∀ n, InjOn (rangeFactorization P) (G n) := fun n s hs t _ h ↦
    hPinj s t (congrArg Subtype.val h) (hGC n hs)
  refine cut_of_iUnion isClosed_univ
    (F := fun n ↦ Nat.casesOn n (e '' univ) fun n ↦ rangeFactorization P '' G n) ?_ ?_ ?_
  · rintro (_ | n)
    exacts [he.isClosedMap _ isClosed_univ, ((hG n).isCompact.image hp).isClosed]
  · rintro (_ | n)
    · exact Splits.cut_image he hX
    · exact cut_le (Nat.le_add_left 2 d)
        (Splits.cut_image_injOn hp (hG n) (hinj n) (hI.mono (subset_univ _)))
  · rintro ⟨_, t, rfl⟩ -
    by_cases ht : t ∈ C
    · exact mem_iUnion.2 ⟨0, q ⟨t, ht⟩, mem_univ _, Subtype.ext (hPC ⟨t, ht⟩).symm⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 (hGU.ge ht)
      exact mem_iUnion.2 ⟨n + 1, t, hn, rfl⟩

end TopologyByExample.OpenProblems.Resolved.PeanoHull
