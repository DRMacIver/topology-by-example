/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.QuaternionSquares
public import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017
import TopologyByExample.Theorems.Consolidated.GeneralLayer030
import TopologyByExample.Theorems.SigmaPowers

/-!
# Countably compact groups need not be retracts of countably compact minimal groups

Map a countably compact minimal group densely into a power of the unit
quaternions. In the compact closure of the graph over a compact completion
there is a central involution over the constant minus one tuple. Minimality
forces this involution into the graph itself by the essentiality criterion.
Thus the countable-support subgroup of an uncountable power cannot even
be a continuous homomorphic image of such a group.

This answers Dikranjan and Megrelishvili, *Minimality Conditions in Topological
Groups*, Question 8.22(3), p. 311, for retractions from minimal groups.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.MinimalRetracts

private theorem hit_involution {M K : Type} [Group M] [TopologicalSpace M]
    [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [T2Space K]
    (f : M →* K) (hf : Continuous f) (hd : DenseRange f) (hi : Injective f)
    (hmin : IsMinimalGroup M)
    {c : K} (h2 : c ^ 2 = 1) (hc : ∀ x, Commute x c) : c ∈ range f := by
  by_cases h1 : c = 1
  · exact ⟨1, (map_one f).trans h1.symm⟩
  have hsq : c * c = 1 := by rwa [← sq]
  let N : Subgroup K :=
    { carrier := {1, c}
      one_mem' := Or.inl rfl
      mul_mem' := by
        rintro x y (rfl | rfl) (rfl | rfl)
        · exact Or.inl (one_mul 1)
        · exact Or.inr (one_mul _)
        · exact Or.inr (mul_one _)
        · exact Or.inl hsq
      inv_mem' := by
        rintro x (rfl | rfl)
        · exact Or.inl inv_one
        · exact Or.inr (inv_eq_of_mul_eq_one_right hsq) }
  have : N.Normal := by
    refine ⟨fun x hx g ↦ ?_⟩
    rcases hx with rfl | rfl
    · exact Or.inl (by rw [mul_one, mul_inv_cancel])
    · exact Or.inr (by rw [(hc g).eq, mul_inv_cancel_right]; rfl)
  have hne : N ≠ ⊥ := by
    intro he
    have hm : c ∈ N := Or.inr rfl
    rw [he] at hm
    exact h1 hm
  by_contra h
  refine Solutions.TbeOp1153.not_isMinimalGroup_of_closedSubgroup f hf hd N
    ((finite_singleton c).insert 1).isClosed hne ?_ hmin
  intro d hd'
  rcases hd' with he | he
  · exact hi (Eq.trans he (map_one f).symm)
  · exact (h ⟨d, he⟩).elim

/-- A dense homomorphism of a countably compact minimal group into a power of
the unit quaternions hits the constant minus one tuple. -/
public theorem hits_antipode {M I : Type} [Group M] [TopologicalSpace M]
    [CountablyCompactSpace M] (hmin : IsMinimalGroup M) (g : M →* (I → ThreeSphere))
    (hg : Continuous g) (hd : DenseRange g) : (fun _ ↦ -1) ∈ range g := by
  have : IsTopologicalGroup M := hmin.1
  have : T2Space M := hmin.2.1
  obtain ⟨K, _, _, _, _, _, e, he, -⟩ := Solutions.TbeOp0898.exists_compact_completion M
  let f := e.prod g
  let W := f.range.topologicalClosure
  have : CompactSpace W :=
    isCompact_iff_compactSpace.mp f.range.isClosed_topologicalClosure.isCompact
  let j : M →* W := f.codRestrict W (fun m ↦
    subset_closure (show f m ∈ (f.range : Set _) from ⟨m, rfl⟩))
  have hj : Continuous j := (he.continuous.prodMk hg).subtype_mk _
  have hji : Injective j := fun _ _ h ↦ he.injective (congrArg (fun x : W ↦ x.val.1) h)
  have hjd : DenseRange j := by
    intro x
    rw [Topology.IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, mem_preimage]
    apply closure_mono _ (show x.val ∈ closure (f.range : Set _) from x.property)
    rintro _ ⟨m, rfl⟩
    exact ⟨j m, ⟨m, rfl⟩, rfl⟩
  let p := (MonoidHom.snd K (I → ThreeSphere)).comp W.subtype
  have hp : Continuous p := continuous_subtypeVal.snd
  have hs : Surjective p := by
    intro x
    have h : range g ⊆ range p := by
      rintro _ ⟨m, rfl⟩
      exact ⟨j m, rfl⟩
    exact closure_minimal h (isCompact_range hp).isClosed (hd x)
  obtain ⟨c, hc, h2, hz⟩ := central_minus_one p hp hs
  obtain ⟨m, hm⟩ := hit_involution j hj hjd hji hmin h2 hz
  exact ⟨m, (congrArg p hm).trans hc⟩

/-- TBE-OP-2864 fails for the Σ-power of the unit quaternion group on the reals. -/
public theorem op2864 :
    ¬ RecentProgress3Part1.CountablyCompactGroupRetractOfCountablyCompactMinimal := by
  intro h
  let G := sigmaProduct ℝ ThreeSphere
  obtain ⟨M, _, _, hcc, hmin, i, r, -, hr, hir⟩ :=
    h G inferInstance inferInstance inferInstance
  let g := G.subtype.comp r
  have hd : DenseRange g := by
    intro x
    apply closure_mono _ (SigmaPowers.dense (I := ℝ) (M := ThreeSphere) x)
    exact fun y hy ↦ ⟨i ⟨y, hy⟩, congrArg G.subtype (hir ⟨y, hy⟩)⟩
  obtain ⟨m, hm⟩ := hits_antipode hmin g (continuous_subtypeVal.comp hr) hd
  have hs : {i : ℝ | g m i ≠ 1}.Countable := (r m).property
  rw [hm] at hs
  have hu : {_i : ℝ | (-1 : ThreeSphere) ≠ 1} = univ :=
    eq_univ_of_forall fun _ ↦ threeSphere_one_ne_neg_one.symm
  rw [hu] at hs
  exact not_countable_univ hs

end TopologyByExample.OpenProblems.Resolved.MinimalRetracts
