/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchCubeLindelof
public import TopologyByExample.Cardinals.RankedCube

/-!
# Lindelöfness of the ranked cube

Use countably many cylinders to cover the finite-support part. Outside them a
point must have infinite support even on the countably many named coordinates.
The reflection hypothesis confines all these remaining points to a countable
subcube. There the cube topology has a countable basis. For each basic set,
a single cover member suffices from the least possible rank onwards.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.Cardinals.RankedCube

variable {κ : Cardinal.{0}}

/-- A countable subcube remains Lindelöf after refining by the rank tails. -/
theorem isLindelof_supported (s : Scheme κ) {S : Set s.J} (hS : S.Countable) :
    IsLindelof {x : Point s | {j | eval x j = true} ⊆ S} := by
  classical
  let A := {x : Point s | {j | eval x j = true} ⊆ S}
  let res (x : Point s) (j : S) := eval x j.val
  let extend (f : S → Bool) (j : s.J) := if h : j ∈ S then f ⟨j, h⟩ else false
  have hext : Continuous extend := by
    apply continuous_pi
    intro j
    by_cases hj : j ∈ S
    · simpa only [extend, dite_eq_left hj] using (continuous_apply (⟨j, hj⟩ : S) :
        Continuous fun f : S → Bool ↦ f ⟨j, hj⟩)
    · simpa only [extend, dite_eq_right hj] using
        (continuous_const : Continuous fun _ : S → Bool ↦ false)
  have hinv (x : Point s) (hx : x ∈ A) : extend (res x) = eval x := by
    funext j
    by_cases hj : j ∈ S
    · simp [extend, hj, res]
    · have hfalse : eval x j ≠ true := fun h ↦ hj (hx h)
      simp [extend, hj, hfalse]
  have : Countable S := hS.to_subtype
  obtain ⟨B, hB, _, hbase⟩ := exists_countable_basis (S → Bool)
  have : Countable B := hB.to_subtype
  apply isLindelof_of_countable_subcover
  intro ι U hU hcov
  let R (b : B) : Set (WithBot (SuccOrdIdx κ)) :=
    {a | ∃ i, ∀ y ∈ A, a ≤ rank y → res y ∈ b.val → y ∈ U i}
  have hpick (b : {b : B // (R b).Nonempty}) :
      ∃ i, ∀ a ∈ R b.val, ∀ y ∈ A, a ≤ rank y → res y ∈ b.val.val → y ∈ U i := by
    obtain ⟨i, hi⟩ := WellFounded.min_mem wellFounded_lt (R b.val) b.property
    refine ⟨i, fun a ha y hy hay hby ↦ hi y hy ?_ hby⟩
    exact le_trans (not_lt.mp (WellFounded.not_lt_min wellFounded_lt (R b.val) ha)) hay
  choose pick hpick using hpick
  refine ⟨range pick, countable_range _, ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨V, hV, hxV, hsub⟩ := isOpen_iff.mp (hU i) x hi
  have hxext : res x ∈ extend ⁻¹' V := by rwa [mem_preimage, hinv x hx]
  obtain ⟨b, hb, hxb, hbV⟩ := hbase.mem_nhds_iff.mp ((hV.preimage hext).mem_nhds hxext)
  have hR : rank x ∈ R ⟨b, hb⟩ := by
    refine ⟨i, fun y hy hxy hyb ↦ hsub y hxy ?_⟩
    rw [← hinv y hy]
    exact hbV hyb
  let Bx : {b : B // (R b).Nonempty} := ⟨⟨b, hb⟩, rank x, hR⟩
  exact mem_biUnion (mem_range_self Bx) (hpick Bx (rank x) hR x hx le_rfl hxb)

/-- A countable part of any open cover contains all points whose support meets
a certain countable coordinate set in only finitely many points. -/
private theorem cover_finite_trace (s : Scheme κ) {ι : Type} (U : ι → Set (Point s))
    (hU : ∀ i, IsOpen (U i)) (hcov : univ ⊆ ⋃ i, U i) :
    ∃ t : Set ι, t.Countable ∧ ∃ C : Set s.J, C.Countable ∧
      ∀ x : Point s, ({j | eval x j = true} ∩ C).Finite → x ∈ ⋃ i ∈ t, U i := by
  classical
  have hcyl (y : BranchCube.finSupp s.J) :
      ∃ (i : ι) (V : Set (s.J → Bool)), IsOpen V ∧ y.val ∈ V ∧
        ∀ x : Point s, eval x ∈ V → x ∈ U i := by
    let p : Point s := ⟨.inl y⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
    obtain ⟨V, hV, hy, hsub⟩ := isOpen_iff.mp (hU i) p hi
    exact ⟨i, V, hV, hy, fun x ↦ hsub x bot_le⟩
  choose i V hV hmem hsub using hcyl
  have hcover : BranchCube.finSupp s.J ⊆ ⋃ y, V y :=
    fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hmem _⟩
  obtain ⟨T, hT, C, hC, hTC⟩ := BranchCube.cover_on_coordinates
    (BranchCube.isSigmaCompact_finSupp s.J).isLindelof V hV hcover
  refine ⟨i '' T, hT.image _, C, hC, ?_⟩
  intro x hx
  let y (j : s.J) := if j ∈ C then eval x j else false
  have hy : y ∈ BranchCube.finSupp s.J := by
    refine hx.subset ?_
    intro j hj
    by_cases hjC : j ∈ C
    · exact ⟨by simpa [y, hjC] using hj, hjC⟩
    · simp [y, hjC] at hj
  have heq : EqOn (eval x) y C := fun j hj ↦ (ite_eq_left hj).symm
  obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp (hTC y hy (eval x) heq)
  exact mem_biUnion (mem_image_of_mem i hp) (hsub p x hxp)

/-- The ranked cube is Lindelöf. -/
theorem lindelof (s : Scheme κ) : LindelofSpace (Point s) := by
  apply isLindelof_univ_iff.mp
  apply isLindelof_of_countable_subcover
  intro ι U hU hcov
  obtain ⟨t, ht, C, hC, htrace⟩ := cover_finite_trace s U hU hcov
  obtain ⟨S, hS, hreflect⟩ := s.reflect C hC
  obtain ⟨r, hr, hrcov⟩ := (isLindelof_supported s hS).elim_countable_subcover U hU
    (subset_univ _ |>.trans hcov)
  refine ⟨t ∪ r, ht.union hr, ?_⟩
  intro x _
  by_cases hx : ({j | eval x j = true} ∩ C).Finite
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (htrace x hx)
    exact mem_biUnion (Or.inl hi : i ∈ t ∪ r) hxi
  · have hxs : {j | eval x j = true} ⊆ S := by
      obtain ⟨y | z⟩ := x
      · exact (hx (y.property.inter_of_left C)).elim
      · exact hreflect z hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hrcov hxs)
    exact mem_biUnion (Or.inr hi : i ∈ t ∪ r) hxi

end TopologyByExample.Cardinals.RankedCube
