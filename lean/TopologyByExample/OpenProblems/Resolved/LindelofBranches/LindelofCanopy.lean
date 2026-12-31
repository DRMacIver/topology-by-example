/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofBranches.Tournament

/-!
# The Lindelöf property of the branch space and its square

An open cover of the square first covers the square of the ordinary graph. Second
countability reduces the corresponding open cover in label space to a countable family.
All the remaining pairs lie on countably many rows or columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LindelofBranches

open TopologicalSpace

namespace Canopy

variable {P : Palette} {x y : Canopy P}

/-- Countably many branches, together with the words, give a countable set. -/
theorem small (D : Set Bits) (hd : D.Countable) :
    {x : Canopy P | x ∈ range word ∨ (tag x).1 ∈ D}.Countable := by
  have hg : Injective (fun q : P.base => q.val.1) :=
    fun q r h => Subtype.ext (P.graph q.property r.property h)
  refine ((countable_range word).union
    (((hd.preimage P.inj).image2 countable_univ tip).union
      ((hd.preimage hg).image plain))).mono ?_
  rintro (_ | _ | _) h
  · exact Or.inl ⟨_, rfl⟩
  · exact Or.inr (Or.inl ⟨_, h.resolve_left (by rintro ⟨w, hw⟩; cases hw),
      _, trivial, rfl⟩)
  · exact Or.inr (Or.inr ⟨_, h.resolve_left (by rintro ⟨w, hw⟩; cases hw), rfl⟩)

private theorem compatible (hx : x ∉ range word) (hy : y ∉ range word) :
    Compatible (tag x, tag y) := by
  intro h
  by_cases he : x = y
  · exact congrArg tag he
  obtain ⟨r, b, c, rfl, rfl, _⟩ :=
    same_branch (fun w e => hx ⟨w, e.symm⟩) (fun w e => hy ⟨w, e.symm⟩) he h
  rfl

private theorem window_base {U : Set (Canopy P)} {q : P.base} (ho : IsOpen U)
    (hq : plain q ∈ U) : ∃ V : Set Label, IsOpen V ∧ q.val ∈ V ∧
      ∀ x : Canopy P, x ∉ range word → tag x ∈ V → x ∈ U := by
  obtain ⟨W, hw, N, ha⟩ := plain_open ho hq
  refine ⟨interior W, isOpen_interior, mem_interior_iff_mem_nhds.mpr hw, ?_⟩
  intro x hx h
  refine ha _ (interior_subset h) ?_
  cases x with
  | word _ => exact (hx (mem_range_self _)).elim
  | _ => trivial

/-- The ordinary graph detects all but countably many branch points. -/
instance : LindelofSpace (Canopy P) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U ho hcov => ?_⟩
  have h (q : P.base) : ∃ (i : ι) (V : Set Label), IsOpen V ∧ q.val ∈ V ∧
      ∀ x : Canopy P, x ∉ range word → tag x ∈ V → x ∈ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (plain q)))
    exact ⟨i, window_base (ho i) hi⟩
  choose i V hv hq ha using h
  obtain ⟨I, hI, he⟩ := isOpen_iUnion_countable V hv
  let W := (⋃ q, V q)ᶜ
  have hc : IsClosed W := (isOpen_iUnion hv).isClosed_compl
  have hd : Disjoint (W ×ˢ W) (P.base ×ˢ P.base) := by
    refine disjoint_left.mpr fun p hp hp' => ?_
    exact hp.1 (mem_iUnion.mpr ⟨⟨p.1, hp'.1⟩, hq _⟩)
  obtain ⟨D, hd, hD⟩ := P.thin _ (hc.prod hc) hd
  obtain ⟨J, hj, hu⟩ := (small (P := P) D hd).isLindelof.elim_countable_subcover U ho
    ((subset_univ _).trans hcov)
  refine ⟨i '' I ∪ J, (hI.image i).union hj, fun x _ => ?_⟩
  by_cases hx : x ∈ range word ∨ (tag x).1 ∈ D
  · obtain ⟨j, h1, h2⟩ := mem_iUnion₂.mp (hu hx)
    exact mem_iUnion₂.mpr ⟨j, Or.inr h1, h2⟩
  have ht : tag x ∈ ⋃ q ∈ I, V q := by
    rw [he]
    by_contra hw
    exact hx (Or.inr ((hD (tag x, tag x) ⟨⟨hw, hw⟩, fun _ => rfl⟩).elim id id))
  obtain ⟨q, h1, h2⟩ := mem_iUnion₂.mp ht
  exact mem_iUnion₂.mpr ⟨i q, Or.inl ⟨q, h1, rfl⟩, ha q x (fun h => hx (Or.inl h)) h2⟩

private theorem lines {X : Type} [TopologicalSpace X] [LindelofSpace X]
    (E : Set X) (h : E.Countable) :
    IsLindelof {p : X × X | p.1 ∈ E ∨ p.2 ∈ E} := by
  have he : {p : X × X | p.1 ∈ E ∨ p.2 ∈ E} =
      ⋃ x ∈ E, (fun y => (x, y)) '' univ ∪ (fun y => (y, x)) '' univ := by
    ext p
    constructor
    · rintro (h1 | h2)
      · exact mem_iUnion₂.mpr ⟨_, h1, Or.inl ⟨_, trivial, rfl⟩⟩
      · exact mem_iUnion₂.mpr ⟨_, h2, Or.inr ⟨_, trivial, rfl⟩⟩
    · intro hp
      obtain ⟨x, hx, ⟨y, _, rfl⟩ | ⟨y, _, rfl⟩⟩ := mem_iUnion₂.mp hp
      · exact Or.inl hx
      · exact Or.inr hx
  rw [he]
  exact h.isLindelof_biUnion fun x _ =>
    (isLindelof_univ.image (continuous_const.prodMk continuous_id)).union
      (isLindelof_univ.image (continuous_id.prodMk continuous_const))

/-- The branch space has Lindelöf square. -/
theorem square (P : Palette) : LindelofSpace (Canopy P × Canopy P) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U ho hcov => ?_⟩
  have h (q : P.base × P.base) : ∃ (i : ι) (V : Set Frame), IsOpen V ∧
      (q.1.val, q.2.val) ∈ V ∧ ∀ x y : Canopy P, x ∉ range word → y ∉ range word →
      (tag x, tag y) ∈ V → (x, y) ∈ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (plain q.1, plain q.2)))
    obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp ((ho i).mem_nhds hi)
    obtain ⟨L, hl, hq, ht⟩ := window_base isOpen_interior (mem_interior_iff_mem_nhds.mpr ha)
    obtain ⟨R, hr, hq', ht'⟩ := window_base isOpen_interior (mem_interior_iff_mem_nhds.mpr hb)
    exact ⟨i, L ×ˢ R, hl.prod hr, ⟨hq, hq'⟩, fun x y hx hy hxy =>
      hs ⟨interior_subset (ht x hx hxy.1), interior_subset (ht' y hy hxy.2)⟩⟩
  choose i V hv hq ha using h
  obtain ⟨I, hI, he⟩ := isOpen_iUnion_countable V hv
  have hd : Disjoint (⋃ q, V q)ᶜ (P.base ×ˢ P.base) :=
    disjoint_left.mpr fun p hp hp' =>
      hp (mem_iUnion.mpr ⟨(⟨p.1, hp'.1⟩, ⟨p.2, hp'.2⟩), hq _⟩)
  obtain ⟨D, hd, hD⟩ := P.thin _ (isOpen_iUnion hv).isClosed_compl hd
  let E := {x : Canopy P | x ∈ range word ∨ (tag x).1 ∈ D}
  obtain ⟨J, hj, hu⟩ := (lines E (small _ hd)).elim_countable_subcover U ho
    ((subset_univ _).trans hcov)
  refine ⟨i '' I ∪ J, (hI.image i).union hj, ?_⟩
  rintro ⟨x, y⟩ _
  by_cases hx : x ∈ E ∨ y ∈ E
  · obtain ⟨j, h1, h2⟩ := mem_iUnion₂.mp (hu (a := (x, y)) hx)
    exact mem_iUnion₂.mpr ⟨j, Or.inr h1, h2⟩
  have hx' : x ∉ range word := fun h => hx (Or.inl (Or.inl h))
  have hy' : y ∉ range word := fun h => hx (Or.inr (Or.inl h))
  have ht : (tag x, tag y) ∈ ⋃ q ∈ I, V q := by
    rw [he]
    by_contra hw
    exact hx ((hD (tag x, tag y) ⟨hw, compatible hx' hy'⟩).imp Or.inr Or.inr)
  obtain ⟨q, h1, h2⟩ := mem_iUnion₂.mp ht
  exact mem_iUnion₂.mpr ⟨i q, Or.inl ⟨q, h1, rfl⟩, ha q x y hx' hy' h2⟩

end Canopy

end TopologyByExample.OpenProblems.Resolved.LindelofBranches
