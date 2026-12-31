/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Cardinals.Inequalities

/-!
# Hereditarily paracompact branch spaces under GCH

For the full binary tree of height κ, give the branches the topology of agreement
on initial segments. Every cover of every subspace admits a partition into open
sets refining it. GCH ensures that the basic open sets number at most κ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.BinaryBranches

private def Branch (I : Type) := I → Bool

variable {I : Type} [LinearOrder I]

private def ball (x : Branch I) (i : I) : Set (Branch I) := {y | ∀ j ≤ i, y j = x j}

private theorem center (x : Branch I) (i : I) : x ∈ ball x i := fun _ _ ↦ rfl

private theorem nested {x y z : Branch I} {i j : I} (hij : i ≤ j)
    (hx : z ∈ ball x i) (hy : z ∈ ball y j) : ball y j ⊆ ball x i := by
  intro w hw k hk
  exact (hw k (hk.trans hij)).trans ((hy k (hk.trans hij)).symm.trans (hx k hk))

variable [Nonempty I]

private instance : TopologicalSpace (Branch I) where
  IsOpen U := ∀ x ∈ U, ∃ i, ball x i ⊆ U
  isOpen_univ x _ := ⟨Classical.arbitrary I, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨i, hi⟩ := hu x hx.1
    obtain ⟨j, hj⟩ := hv x hx.2
    exact ⟨max i j, subset_inter
      ((nested (le_max_left i j) (center x i) (center x _)).trans hi)
      ((nested (le_max_right i j) (center x j) (center x _)).trans hj)⟩
  isOpen_sUnion U hu x hx := by
    obtain ⟨V, hv, hx⟩ := hx
    obtain ⟨i, hi⟩ := hu V hv x hx
    exact ⟨i, hi.trans (subset_sUnion_of_mem hv)⟩

private theorem open_ball (x : Branch I) (i : I) : IsOpen (ball x i) :=
  fun y hy ↦ ⟨i, nested le_rfl hy (center y _)⟩

private instance : T2Space (Branch I) where
  t2 x y h := by
    obtain ⟨i, hi⟩ : ∃ i, x i ≠ y i := by
      by_contra! he
      exact h (funext he)
    refine ⟨ball x i, ball y i, open_ball x i, open_ball y i, center x i, center y i,
      disjoint_left.mpr ?_⟩
    exact fun _ hx hy ↦ hi ((hx i le_rfl).symm.trans (hy i le_rfl))

private theorem hereditary [WellFoundedLT I] : HereditarilyParacompactSpace (Branch I) := by
  refine ⟨fun S ↦ ⟨fun α U ho hcov ↦ ?_⟩⟩
  let B (x : S) (i : I) : Set S := Subtype.val ⁻¹' ball x.val i
  let P (x : S) (i : I) := ∃ a, B x i ⊆ U a
  have hP (x : S) : {i | P x i}.Nonempty := by
    obtain ⟨a, ha⟩ := iUnion_eq_univ_iff.mp hcov x
    obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (ho a)
    rw [← he] at ha
    obtain ⟨i, hi⟩ := hv x.val ha
    exact ⟨i, a, he ▸ preimage_mono hi⟩
  let level (x : S) := wellFounded_lt.min _ (hP x)
  have hlevel (x : S) : P x (level x) := wellFounded_lt.min_mem _ (hP x)
  let V (x : S) := B x (level x)
  have hv (x : S) : IsOpen (V x) := (open_ball _ _).preimage continuous_subtypeVal
  have hc (x : S) : x ∈ V x := center _ _
  have hsub {x y z : S} (hx : z ∈ V x) (hy : z ∈ V y) : V y ⊆ V x := by
    by_cases h : level x ≤ level y
    · exact preimage_mono (nested h hx hy)
    have he : B x (level y) ⊆ V y := preimage_mono
      (nested le_rfl hy (fun k hk ↦ hx k (hk.trans (le_of_not_ge h))))
    obtain ⟨a, ha⟩ := hlevel y
    exact (wellFounded_lt.not_lt_min _ (show P x (level y) from ⟨a, he.trans ha⟩)
      (lt_of_not_ge h)).elim
  refine ⟨range V, Subtype.val, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro ⟨_, x, rfl⟩
    exact hv x
  · exact fun x ↦ mem_iUnion.mpr ⟨⟨V x, mem_range_self x⟩, hc x⟩
  · intro x
    refine ⟨V x, (hv x).mem_nhds (hc x), (finite_singleton
      (⟨V x, mem_range_self x⟩ : range V)).subset ?_⟩
    rintro ⟨_, y, rfl⟩ ⟨z, hy, hx⟩
    exact Subtype.ext (Subset.antisymm (hsub hx hy) (hsub hy hx))
  · rintro ⟨_, x, rfl⟩
    exact hlevel x

private theorem lower : #I ≤ topWeight (Branch I) := by
  let x (i : I) : Branch I := fun j ↦ decide (i = j)
  refine le_csInf ⟨_, {U | IsOpen U}, isTopologicalBasis_opens, rfl⟩ ?_
  rintro _ ⟨B, hb, rfl⟩
  choose V hv hc hsub using fun i ↦
    hb.exists_subset_of_mem_open (center (x i) i) (open_ball _ _)
  have hinj : Function.Injective V := by
    intro i j he
    rcases le_total i j with h | h
    · have hmem := hsub j (he ▸ hc i)
      have eq := hmem i h
      simpa [x, eq_comm] using eq
    · have hmem := hsub i (he.symm ▸ hc j)
      have eq := hmem j h
      simpa [x, eq_comm] using eq
  exact mk_le_of_injective (f := fun i ↦ (⟨V i, hv i⟩ : B)) fun _ _ h ↦
    hinj (congrArg Subtype.val h)

private theorem upper (hI : ℵ₀ ≤ #I) (hpow : ∀ i : I, (2 : Cardinal.{0}) ^ #(Iic i) ≤ #I) :
    topWeight (Branch I) ≤ #I := by
  let D := Σ i : I, Iic i → Bool
  let U (d : D) : Set (Branch I) := {x | ∀ j (h : j ≤ d.1), x j = d.2 ⟨j, h⟩}
  have hb : IsTopologicalBasis (range U) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨d, rfl⟩ x hx
      exact ⟨d.1, fun _ hy j hj ↦ (hy j hj).trans (hx j hj)⟩
    · intro x V hx hv
      obtain ⟨i, hi⟩ := hv x hx
      exact ⟨_, mem_range_self (f := U) ⟨i, fun j ↦ x j⟩, center x i, hi⟩
  refine le_trans (csInf_le' ⟨range U, hb, rfl⟩) (mk_range_le.trans ?_)
  change #(Σ i : I, Iic i → Bool) ≤ #I
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans ((mul_le_mul' le_rfl ?_).trans (mul_eq_self hI).le)
  exact ciSup_le fun i ↦ by simpa using hpow i

/-- Under GCH every infinite weight κ occurs for a hereditarily paracompact Hausdorff
space of cardinality 2^κ, giving the positive consistency direction of TBE-OP-4069. -/
public theorem of_gch (hgch : Cardinals.GCH.{0}) :
    PearlTopologyProceedings1.PearlA15HereditarilyParacompactWeightKappaCardExp := by
  intro κ hk
  let I := κ.ord.ToType
  have hi : #I = κ := mk_ord_toType _
  have hi' : ℵ₀ ≤ #I := hi.symm ▸ hk
  have : Nonempty I := Cardinal.mk_ne_zero_iff.mp (aleph0_pos.trans_le hi').ne'
  refine ⟨Branch I, inferInstance, inferInstance, hereditary, ?_, ?_⟩
  · refine (le_antisymm (upper hi' ?_) lower).trans hi
    intro i
    have hl := mk_Iic_lt i (by rw [hi]; exact (Ordinal.type_toType _).symm) hi'
    rcases lt_or_ge #(Iic i) ℵ₀ with h | h
    · exact (power_lt_aleph0 (by simp) h).le.trans hi'
    rw [hgch _ h]
    exact Order.succ_le_of_lt hl
  · change #(I → Bool) = _
    simp [hi]

end TopologyByExample.OpenProblems.Resolved.BinaryBranches
