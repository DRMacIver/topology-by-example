/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Spaces.DoubleUltrafilter
import Mathlib.Topology.Ultrafilter

/-!
# A countable normal space outside all Hausdorff sequential spaces

Hrušák and Shibakov, *Convergent sequences in groups and ideals*, QAGT 41 (2023),
p. 41, Question 20(a,b) ask for a countable regular space, respectively a normal space,
that cannot embed in a sequential group. We treat the two stated conditions together.
The witness is the classical non-subsequential space recorded by T. Nogura,
*Ultrafilters in a product of spaces*, J. Math. Soc. Japan 34 (1982),
p. 213, Lemma 3-4, citing his 1979 paper. We give a direct proof.
Unlike Example 39 in Hrušák and Shibakov, this space is not Fréchet.

In βℕ take the naturals together with one free ultrafilter p. Suppose this space
embeds into a Hausdorff sequential space. In the closure of the image of the
naturals the image of p is nonisolated. By sequentiality it is the limit of a
sequence of other points of that closure. Each of these points is the limit of
the embedded naturals along some ultrafilter. These ultrafilters converge to p
in βℕ because every set belonging to p cuts out a neighborhood in the subspace.
But βℕ admits no nontrivial convergent sequences.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section
open Filter Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.UltrafilterLift
open QagtPartQ3 DoubleUltrafilter

private abbrev X := ↥(insert point (range (pure : ℕ → Ultrafilter ℕ)))

private instance : Countable X := ((countable_range _).insert point).to_subtype

private def apex : X := ⟨point, mem_insert _ _⟩

private def natPt (n : ℕ) : X := ⟨pure n, mem_insert_of_mem _ (mem_range_self n)⟩

private theorem no_embedding {Y : Type} [TopologicalSpace Y] [T2Space Y] [SequentialSpace Y]
    (e : X → Y) (he : IsEmbedding e) : False := by
  let f := e ∘ natPt
  have hp : Tendsto f point (𝓝 (e apex)) :=
    (he.continuous.tendsto _).comp (tendsto_subtype_rng.mpr point.tendsto_pure_self :
      Tendsto natPt point (𝓝 apex))
  have hclosed : IsClosed (closure (range f) \ {e apex}) := by
    apply IsSeqClosed.isClosed
    intro y z hy hz
    refine ⟨isClosed_closure.isSeqClosed (fun n ↦ (hy n).1) hz, ?_⟩
    intro heq
    rw [mem_singleton_iff] at heq
    subst z
    have hlim (n : ℕ) : ∃ u : Ultrafilter ℕ, Tendsto f u (𝓝 (y n)) := by
      have hc : MapClusterPt (y n) ⊤ f := by
        rw [MapClusterPt, Filter.map_top]
        exact mem_closure_iff_clusterPt.mp (hy n).1
      obtain ⟨u, -, hu⟩ := mapClusterPt_iff_ultrafilter.mp hc
      exact ⟨u, hu⟩
    choose u hu using hlim
    have ht : Tendsto u atTop (𝓝 point) := by
      intro V hV
      obtain ⟨_, ⟨A, rfl⟩, hA, hAV⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hV
      have ho := (ultrafilter_isOpen_basic A).preimage
        (continuous_subtypeVal (p := fun t ↦ t ∈ insert point (range (pure : ℕ → Ultrafilter ℕ))))
      obtain ⟨W, hW, hw⟩ := he.isInducing.isOpen_iff.mp ho
      have hw' : e apex ∈ W := show apex ∈ e ⁻¹' W by rw [hw]; exact hA
      change ∀ᶠ n in atTop, u n ∈ V
      filter_upwards [hz.eventually (hW.mem_nhds hw')] with n hn
      apply hAV
      have hmem : f ⁻¹' W ∈ (u n : Filter ℕ) := hu n (hW.mem_nhds hn)
      apply mem_of_superset hmem
      intro k hk
      have hk' : natPt k ∈ e ⁻¹' W := hk
      rw [hw] at hk'
      exact hk'
    have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
    have : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
      SequentiallyDiscreteSpace.of_extremallyDisconnected
    obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ht).exists
    have h := hu n
    rw [hn] at h
    exact (hy n).2 (tendsto_nhds_unique h hp)
  have hsub : range f ⊆ closure (range f) \ {e apex} := by
    rintro _ ⟨n, rfl⟩
    exact ⟨subset_closure (mem_range_self n), fun hn ↦
      point_notMem_range_pure ⟨n, congrArg Subtype.val (he.injective hn)⟩⟩
  exact (hclosed.mem_of_tendsto hp (Eventually.of_forall fun n ↦ hsub (mem_range_self n))).2 rfl

/-- TBE-OP-1167. The source is countable and regular. -/
public theorem op1167 : HrusakShibakovCountableRegularNotEmbedInSeqGroupZfc := by
  refine ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩
  rintro ⟨G, _, _, e, _, _, _, he⟩
  exact no_embedding e he

/-- TBE-OP-0892. This same countable space is normal. -/
public theorem op0892 : HrusakShibakovNormalNotEmbedInSeqGroupZfc := by
  refine ⟨X, inferInstance, inferInstance, inferInstance, ?_⟩
  rintro ⟨G, _, _, e, _, _, _, he⟩
  exact no_embedding e he

end TopologyByExample.OpenProblems.Solutions.UltrafilterLift
