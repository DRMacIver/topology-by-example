/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTestsWithOrigins
public import TopologyByExample.Theorems.KCSquare

/-!
# A doubled corner of a countable-support cube

Add the all-ones corner to a countable-support cube. A diagonal argument shows that every
compact subset isolates the corner, even though the corner is a limit of finite-support points.
Splitting it in two preserves Hausdorffness on compact sets and gives a nonclosed retract.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.DoubledSigmaCorner

/-- The coordinates form a power set so that a diagonal coordinate is available. -/
abbrev Index := Set (Finset ℝ × ℕ)

/-- The countable-support subspace of a cube together with its opposite corner. -/
abbrev Base :=
  {x : Index → Bool // {i | x i = true}.Countable ∨ x = fun _ ↦ true}

/-- The all-ones corner. -/
def corner : Base := ⟨fun _ ↦ true, Or.inr rfl⟩

/-- Two copies of the corner and one copy of every countably supported point. -/
abbrev Space := WithOrigins Base corner Bool

private def mark (r : ℝ) : Index := {({r}, 0)}

private theorem mark_injective : Function.Injective mark := by
  intro r s h
  simpa [mark] using h

private theorem small {x : Base} (h : x ≠ corner) : {i | x.val i = true}.Countable :=
  x.property.resolve_right fun e ↦ h (Subtype.ext e)

private theorem missing {x : Base} (h : {i | x.val i = true}.Countable) :
    ∃ r : ℝ, x.val (mark r) ≠ true := by
  by_contra! he
  exact not_countable_univ ((h.preimage mark_injective).mono fun r _ ↦ he r)

private theorem nonisolated : (𝓝[≠] corner).NeBot := by
  classical
  by_contra h
  rw [not_neBot, ← isOpen_singleton_iff_punctured_nhds] at h
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp h
  have hp : corner.val ∈ U := show corner ∈ Subtype.val ⁻¹' U by rw [he]; exact rfl
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hu _ hp
  let y : Base := ⟨fun i ↦ decide (i ∈ F), Or.inl (F.countable_toSet.mono fun _ hi ↦
    of_decide_eq_true hi)⟩
  have hy : {i | y.val i = true}.Countable :=
    F.countable_toSet.mono fun _ hi ↦ of_decide_eq_true hi
  have hyU : y ∈ Subtype.val ⁻¹' U := hs fun i hi ↦ by
    have : y.val i = corner.val i := decide_eq_true hi
    exact this.symm ▸ (hv i hi).2
  rw [he, mem_singleton_iff] at hyU
  obtain ⟨r, hr⟩ := missing hy
  exact hr (congrArg (fun z : Base ↦ z.val (mark r)) hyU)

/-- A countable collection of countably supported points lies in a compact subcube. -/
private theorem compact_closure (s : Set Base) (hs : s.Countable) :
    IsCompact (closure s) := by
  classical
  let J := ⋃ x ∈ s \ {corner}, {i | x.val i = true}
  have hj : J.Countable := (hs.mono sdiff_subset).biUnion fun x hx ↦ small hx.2
  let f (z : Index → Bool) : Base :=
    ⟨fun i ↦ if i ∈ J then z i else false, Or.inl (hj.mono fun i hi ↦ by
      by_contra hn
      simp [hn] at hi)⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    by_cases hi : i ∈ J
    · simpa only [ite_eq_left hi] using (continuous_apply i : Continuous fun z : Index → Bool ↦ z i)
    · simp only [ite_eq_right hi]
      exact continuous_const
  have hk := (isCompact_range hf).insert corner
  refine hk.of_isClosed_subset isClosed_closure (closure_minimal ?_ hk.isClosed)
  intro x hx
  by_cases hp : x = corner
  · exact Or.inl hp
  refine Or.inr ⟨x.val, Subtype.ext (funext fun i ↦ ?_)⟩
  change (if i ∈ J then x.val i else false) = x.val i
  split
  · rfl
  · rename_i hi
    exact (Bool.eq_false_iff.mpr fun h ↦ hi (mem_biUnion ⟨hx, hp⟩ h)).symm

private theorem coordinate (i : Index) : Continuous (fun x : Base ↦ x.val i) :=
  (continuous_apply i).comp continuous_subtypeVal

/-- A single coordinate can be chosen outside a continuum-indexed family of countable
supports. -/
private theorem diagonal (x : Finset ℝ → Base) (hx : ∀ F, x F ≠ corner) :
    ∃ d : Index, ∀ F, (x F).val d ≠ true := by
  have ha (F : Finset ℝ) :=
    ((small (hx F)).insert (∅ : Index)).exists_eq_range (insert_nonempty _ _)
  choose u hu using ha
  let d : Index := {z | z ∉ u z.1 z.2}
  refine ⟨d, fun F h ↦ ?_⟩
  have hm : d ∈ range (u F) := by rw [← hu]; exact Or.inr h
  obtain ⟨n, hn⟩ := hm
  have he : (F, n) ∈ d ↔ (F, n) ∉ d := by
    change (F, n) ∉ u F n ↔ _
    rw [hn]
  exact iff_not_self he

/-- A compact set cannot approach the corner. Otherwise it has a compact part away from the
corner meeting all the cylinders supported on finitely many marked coordinates. -/
private theorem isolates (K : Set Base) (hk : IsCompact K) :
    ∃ U, IsOpen U ∧ corner ∈ U ∧ ∀ x ∈ K, x ∈ U → x = corner := by
  by_contra h
  have he (F : Finset ℝ) : ∃ x ∈ K, x ≠ corner ∧ ∀ r ∈ F, x.val (mark r) = true := by
    by_contra! hn
    refine h ⟨⋂ r ∈ F, {x : Base | x.val (mark r) = true}, ?_, ?_, ?_⟩
    · exact isOpen_biInter_finset fun r _ ↦
        (isOpen_discrete ({true} : Set Bool)).preimage (coordinate (mark r))
    · exact mem_iInter₂.mpr fun _ _ ↦ rfl
    intro x hx hm
    by_contra hne
    obtain ⟨r, hr, hxr⟩ := hn x hx hne
    exact hxr (mem_iInter₂.mp hm r hr)
  choose x hx hp hxF using he
  obtain ⟨d, hd⟩ := diagonal x hp
  let C : Set Base := {z | z.val d ≠ true}
  have hc : IsCompact (K ∩ C) := hk.inter_right
    ((isOpen_discrete ({true} : Set Bool)).preimage (coordinate d)).isClosed_compl
  let V (r : ℝ) : Set Base := {z | z.val (mark r) ≠ true}
  have hv (r : ℝ) : IsOpen (V r) :=
    isClosed_singleton.isOpen_compl.preimage (coordinate (mark r))
  have hcov : K ∩ C ⊆ ⋃ r, V r := by
    intro z hz
    apply mem_iUnion.mpr
    exact missing (small (x := z) (by rintro rfl; exact hz.2 rfl))
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover V hv hcov
  obtain ⟨r, hr, hxr⟩ := mem_iUnion₂.mp (hF ⟨hx F, hd F⟩)
  exact hxr (hxF F r hr)

/-- Every countable set has compact closure. -/
theorem omegaBounded (s : Set Space) (hs : s.Countable) : IsCompact (closure s) :=
  WithOrigins.omegaBounded compact_closure s hs

/-- Compact subspaces are Hausdorff, since their projections isolate the corner. -/
theorem kOneHausdorff : CompactTests.KOneHausdorff Space :=
  WithOrigins.kOneHausdorff isolates

/-- Every compact subset of the square is closed. -/
theorem kcSquare : KCSquare Space := by
  let := kOneHausdorff
  exact kcSquare_iff.mpr fun K hk ↦
    ⟨CompactTests.k1h_kc.isClosed_of_isCompact K hk, kOneHausdorff.out K hk⟩

/-- Each sheet is a nonclosed retract. -/
theorem not_closedRetracts : ¬ClosedRetracts Space := by
  let := nonisolated
  exact WithOrigins.not_closedRetracts

end TopologyByExample.DoubledSigmaCorner
