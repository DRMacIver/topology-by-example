/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchCube

/-!
# The labelled branch space is Lindelöf

Use induction on the cut to cover the union of all levels up to that cut.
A countable cover of the last level by basic cylinders mentions only countably
many branches. For each pair separated at the cut with equal labels, mark
one coordinate where they differ. Induction handles the initial segments
through the marked coordinates. On the remaining levels the named branches
induce the same partition as at the last level, so the cylinders still cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.BranchCube

variable {K I J : Type} [LinearOrder I]

/-- Reindex the finite-support points of a cardinal cube to any given index set. -/
theorem isSigmaCompact_finSupp (J : Type) : IsSigmaCompact (finSupp J) := by
  let e : (#J).out ≃ J := Cardinal.outMkEquiv
  let F : SigmaZero (#J) → J → Bool := fun x j ↦ x.val (e.symm j)
  have hF : Continuous F := continuous_pi fun j ↦
    (continuous_apply (e.symm j)).comp continuous_subtypeVal
  have hr : range F = finSupp J := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact y.property.preimage e.symm.injective.injOn
    · intro hx
      have hf : {j | x j = true}.Finite := hx
      refine ⟨⟨x ∘ e, hf.preimage e.injective.injOn⟩, ?_⟩
      funext i
      simp [F]
  rw [← hr]
  exact isSigmaCompact_range hF

/-- A level is the continuous image of its finite-support cube. -/
theorem isSigmaCompact_level (K : Type) (a : WithTop I) : IsSigmaCompact (level K a) :=
  (isSigmaCompact_finSupp (Node K a)).image
    (continuous_pi fun x ↦ continuous_apply (proj a x))

/-- A countable family of basic cylinders refining a cover mentions only countably
many coordinates. Consequently it covers all points agreeing on those coordinates
with some point of the given Lindelöf set. -/
private theorem cover_on_coordinates {ι : Type} {s : Set (J → Bool)} (hs : IsLindelof s)
    (U : ι → Set (J → Bool)) (hU : ∀ i, IsOpen (U i)) (hcov : s ⊆ ⋃ i, U i) :
    ∃ t : Set ι, t.Countable ∧ ∃ S : Set J, S.Countable ∧
      ∀ x ∈ s, ∀ y, EqOn y x S → y ∈ ⋃ i ∈ t, U i := by
  have hcyl (x : s) : ∃ (i : ι) (F : Finset J), ∀ y, EqOn y x.val (F : Set J) → y ∈ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov x.property)
    obtain ⟨F, V, hV, hsub⟩ := isOpen_pi_iff.mp (hU i) x.val hi
    refine ⟨i, F, fun y hy ↦ hsub fun j hj ↦ ?_⟩
    rw [hy hj]
    exact (hV j hj).2
  choose i F hF using hcyl
  let C (x : s) := ⋂ j ∈ F x, {y : J → Bool | y j = x.val j}
  have hop (x : s) : IsOpen (C x) := isOpen_biInter_finset fun j _ ↦
    (isOpen_discrete ({x.val j} : Set Bool)).preimage
      (show Continuous (fun y : J → Bool ↦ y j) from continuous_apply j)
  have hsub : s ⊆ ⋃ x, C x := fun x hx ↦ mem_iUnion.mpr
    ⟨⟨x, hx⟩, mem_iInter₂.mpr fun _ _ ↦ rfl⟩
  obtain ⟨T, hT, hcover⟩ := hs.elim_countable_subcover C hop hsub
  refine ⟨i '' T, hT.image _, ⋃ x ∈ T, (F x : Set J),
    hT.biUnion (fun x _ ↦ (F x).finite_toSet.countable), ?_⟩
  intro x hx y hy
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (hcover hx)
  refine mem_biUnion (mem_image_of_mem i hz) (hF z y ?_)
  intro j hj
  exact (hy (mem_biUnion hz hj)).trans (mem_iInter₂.mp hxz j hj)

/-- For countably many branches, countably many coordinates suffice to
distinguish every pair separated by the given cut. -/
private theorem separating_cuts (a : WithTop I) {S : Set (Branch K I)} (hS : S.Countable) :
    ∃ E : Set (WithTop I), E.Countable ∧ (∀ e ∈ E, e < a) ∧
      ∀ b : WithTop I, (∀ e ∈ E, e < b) →
        ∀ x ∈ S, ∀ y ∈ S, proj b x = proj b y → proj a x = proj a y := by
  have : Countable S := hS.to_subtype
  let P := {p : S × S // p.1.val.1 = p.2.val.1 ∧ proj a p.1.val ≠ proj a p.2.val}
  have hdiff (p : P) : ∃ i : {i : I // (i : WithTop I) < a},
      p.val.1.val.2 i ≠ p.val.2.val.2 i := by
    by_contra! h
    exact p.property.2 (Prod.ext p.property.1 (funext h))
  choose i hi using hdiff
  let cut (p : P) : WithTop I := (i p).val
  refine ⟨range cut, countable_range _, ?_, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (i p).property
  · intro b hb x hx y hy hxy
    by_contra hne
    have hfst := congrArg Prod.fst hxy
    let p : P := ⟨(⟨x, hx⟩, ⟨y, hy⟩), hfst, hne⟩
    exact hi p (congrFun (congrArg Prod.snd hxy) ⟨(i p).val, hb _ (mem_range_self p)⟩)

/-- If two cuts induce the same partition on the named branches, any point
from the earlier level can be matched on those branches at the later level. -/
private theorem match_on {a b : WithTop I} (hba : b ≤ a) {S : Set (Branch K I)}
    (hpart : ∀ x ∈ S, ∀ y ∈ S, proj b x = proj b y → proj a x = proj a y)
    {y : Branch K I → Bool} (hy : y ∈ level K b) :
    ∃ x ∈ level K a, EqOn y x S := by
  classical
  obtain ⟨f, hf, rfl⟩ := hy
  let D := proj a '' {x ∈ S | f (proj b x) = true}
  let truncate : Node K a → Node K b :=
    fun p ↦ (p.1, fun i ↦ p.2 ⟨i.val, i.property.trans_le hba⟩)
  have hD : D.Finite := by
    have him : (truncate '' D).Finite := by
      refine (show {z | f z = true}.Finite from hf).subset ?_
      rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
      exact hx.2
    apply him.of_finite_image
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ h
    exact hpart x hx.1 y hy.1 h
  let g (z : Node K a) := decide (z ∈ D)
  have hg : g ∈ finSupp (Node K a) := by
    simpa only [finSupp, mem_ofPred_eq, g, decide_eq_true_eq, ofPred_mem_eq] using hD
  refine ⟨g ∘ proj a, mem_image_of_mem _ hg, ?_⟩
  intro x hx
  change f (proj b x) = decide (proj a x ∈ D)
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_eq]
  constructor
  · intro h
    exact ⟨x, ⟨hx, h⟩, rfl⟩
  · rintro ⟨y, hy, heq⟩
    rw [← proj_eq_of_le hba heq]
    exact hy.2

/-- Over any well-ordered set of coordinates, the union of all levels is Lindelöf. -/
theorem lindelof (K I : Type) [LinearOrder I] [WellFoundedLT I] :
    IsLindelof (carrier K I) := by
  let A (a : WithTop I) := ⋃ b ≤ a, level K b
  suffices hall : ∀ a, IsLindelof (A a) by simpa [carrier, A] using hall ⊤
  intro a
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    apply isLindelof_of_countable_subcover
    intro ι U hU hcov
    have hlast : level K a ⊆ A a := fun _ hy ↦ mem_iUnion₂.mpr ⟨a, le_rfl, hy⟩
    obtain ⟨t, ht, S, hS, htS⟩ := cover_on_coordinates
      (isSigmaCompact_level K a).isLindelof U hU (hlast.trans hcov)
    obtain ⟨E, hE, hlt, hpart⟩ := separating_cuts a hS
    have hprev : IsLindelof (⋃ e ∈ E, A e) :=
      hE.isLindelof_biUnion fun e he ↦ ih e (hlt e he)
    have hsub : (⋃ e ∈ E, A e) ⊆ A a := by
      intro y hy
      obtain ⟨e, he, hye⟩ := mem_iUnion₂.mp hy
      obtain ⟨b, hbe, hyb⟩ := mem_iUnion₂.mp hye
      exact mem_iUnion₂.mpr ⟨b, hbe.trans (hlt e he).le, hyb⟩
    obtain ⟨r, hr, hrcov⟩ := hprev.elim_countable_subcover U hU (hsub.trans hcov)
    refine ⟨t ∪ r, ht.union hr, ?_⟩
    intro y hy
    obtain ⟨b, hba, hyb⟩ := mem_iUnion₂.mp hy
    by_cases hb : ∀ e ∈ E, e < b
    · obtain ⟨x, hx, hyx⟩ := match_on hba (hpart b hb) hyb
      obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (htS x hx y hyx)
      exact mem_biUnion (Or.inl hi : i ∈ t ∪ r) hyi
    · push Not at hb
      obtain ⟨e, he, hbe⟩ := hb
      have hye : y ∈ A e := mem_iUnion₂.mpr ⟨b, hbe, hyb⟩
      obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hrcov (mem_biUnion he hye))
      exact mem_biUnion (Or.inr hi : i ∈ t ∪ r) hyi

end TopologyByExample.Cardinals.BranchCube
