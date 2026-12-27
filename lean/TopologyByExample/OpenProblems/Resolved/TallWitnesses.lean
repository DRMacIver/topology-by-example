/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# Small families of normality witnesses

We prove Tall's Theorem D.1(a) in *Open Problems in Topology* (1990), Chapter 3,
page 27. If no separation exists, each basic function has a conflicting pair
outside any given countable set. Choose such a pair for each basic function in
turn, using fresh points each time. The cut between the first and second members
of all pairs defeats every witness.

As observed in issue #46, Question D4 on that page uses a strict inequality.
Thus when the continuum is ℵ₂, the separation assertion holds while CH fails.
The question with *at most* continuum many witnesses would be different.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

open Set Cardinal
open TopologyByExample.OpenProblems.Opit1SetTheoretic

namespace TopologyByExample.OpenProblems.Resolved.TallWitnesses

/-- Each relation has an edge outside any countable set. One cut splits an
edge of every relation, provided there are at most ℵ₁ relations. -/
private theorem common_cut {Y I : Type} (R : I → Y → Y → Prop) (hi : #I ≤ ℵ₁)
    (fresh : ∀ i (E : Set Y), E.Countable →
      ∃ y ∉ E, ∃ z ∉ E, y ≠ z ∧ R i y z) :
    ∃ Z : Set Y, ∀ i, ∃ y ∈ Z, ∃ z ∈ Zᶜ, R i y z := by
  classical
  let J := (#I).ord.ToType
  let f : J ≃ I := Classical.choice (Cardinal.eq.mp (by simp [J]))
  have step (i : J) (g : ∀ j : J, j < i → Y × Y) :
      ∃ w : Y × Y, w.1 ≠ w.2 ∧ R (f i) w.1 w.2 ∧
        (∀ j h, w.1 ≠ (g j h).2) ∧ (∀ j h, w.2 ≠ (g j h).1) := by
    have hio : #(Iio i) < #I := by simpa [J] using mk_Iio_lt i (by simp [J])
    have : Countable (Iio i) := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp (hio.trans_le hi))
    let l (j : Iio i) := (g j.val j.property).1
    let r (j : Iio i) := (g j.val j.property).2
    obtain ⟨y, hy, z, hz, hn, hr⟩ := fresh (f i) (range l ∪ range r)
      ((countable_range l).union (countable_range r))
    exact ⟨(y, z), hn, hr, fun j h he ↦ hy (.inr ⟨⟨j, h⟩, he.symm⟩),
      fun j h he ↦ hz (.inl ⟨⟨j, h⟩, he.symm⟩)⟩
  choose pick hp using step
  let p := WellFoundedLT.fix (motive := fun _ ↦ Y × Y) pick
  have h (i : J) : (p i).1 ≠ (p i).2 ∧ R (f i) (p i).1 (p i).2 ∧
      (∀ j < i, (p i).1 ≠ (p j).2) ∧ (∀ j < i, (p i).2 ≠ (p j).1) := by
    rw [show p i = pick i (fun j _ ↦ p j) from WellFoundedLT.fix_eq _ i]
    exact hp i (fun j _ ↦ p j)
  refine ⟨range (fun i ↦ (p i).1), fun a ↦ ?_⟩
  obtain ⟨i, rfl⟩ := f.surjective a
  refine ⟨_, ⟨i, rfl⟩, (p i).2, ?_, (h i).2.1⟩
  rintro ⟨j, he⟩
  rcases lt_trichotomy i j with hij | rfl | hji
  · exact (h j).2.2.1 i hij he
  · exact (h i).1 he
  · exact (h i).2.2.2 j hji he.symm

/-- Tall's Theorem D.1(a). The witness conditions suffice even without a
cardinality restriction on the distinguished set. -/
theorem separated {X : Type} [TopologicalSpace X] (Y : Set X)
    (F : Set (Y → Set X)) (hsmall : #F ≤ ℵ₁)
    (hbasic : ∀ f ∈ F, ∀ y : Y, IsOpen (f y) ∧ f y ∩ Y = {y.val})
    (hcut : ∀ Z : Set Y, ∃ f ∈ F, Disjoint (⋃ y ∈ Z, f y) (⋃ y ∈ Zᶜ, f y)) :
    ∃ U : Y → Set X, (∀ y : Y, IsOpen (U y) ∧ y.val ∈ U y) ∧
      Pairwise (fun y z ↦ Disjoint (U y) (U z)) := by
  classical
  choose g hg hd using hcut
  have cut {Z : Set Y} {y z : Y} (hy : y ∈ Z) (hz : z ∉ Z) :
      Disjoint (g Z y) (g Z z) :=
    (hd Z).mono (subset_biUnion_of_mem hy) (subset_biUnion_of_mem (mem_compl hz))
  have nbhd (f : Y → Set X) (hf : f ∈ F) (y : Y) : IsOpen (f y) ∧ y.val ∈ f y := by
    have h : y.val ∈ f y ∩ Y := by rw [(hbasic f hf y).2]; exact rfl
    exact ⟨(hbasic f hf y).1, h.1⟩
  by_contra hsep
  have fresh (f : F) (E : Set Y) (hE : E.Countable) :
      ∃ y ∉ E, ∃ z ∉ E, y ≠ z ∧ ¬ Disjoint (f.val y) (f.val z) := by
    by_contra! hf
    have : Countable E := hE.to_subtype
    obtain ⟨m, hm⟩ := Countable.exists_injective_nat E
    let e (y : Y) := if h : y ∈ E then m ⟨y, h⟩ else 0
    have he : InjOn e E := by
      intro y hy z hz heq
      simp only [e, dite_eq_left hy, dite_eq_left hz] at heq
      exact congrArg Subtype.val (hm heq)
    let Z (n : ℕ) := {y : Y | e y = n}
    let U (y : Y) := g E y ∩ f.val y ∩ ⋂ n ∈ Finset.range (e y + 1), g (Z n) y
    apply hsep
    refine ⟨U, fun y ↦ ⟨?_, ?_⟩, ?_⟩
    · exact ((nbhd _ (hg E) y).1.inter (nbhd _ f.property y).1).inter
        (isOpen_biInter_finset fun n _ ↦ (nbhd _ (hg (Z n)) y).1)
    · exact ⟨⟨(nbhd _ (hg E) y).2, (nbhd _ f.property y).2⟩,
        mem_iInter₂.mpr fun n _ ↦ (nbhd _ (hg (Z n)) y).2⟩
    have sub (y : Y) : U y ⊆ g E y := fun _ hx ↦ hx.1.1
    have aux {y z : Y} (hy : y ∈ E) (hz : z ∈ E) (hne : y ≠ z) (hle : e y ≤ e z) :
        Disjoint (U y) (U z) := by
      have hz' : z ∉ Z (e y) := fun h ↦ hne (he hy hz (Eq.symm h))
      refine (cut (show y ∈ Z (e y) from rfl) hz').mono ?_ ?_
      · exact fun _ hx ↦ mem_iInter₂.mp hx.2 _ (Finset.mem_range.mpr (Nat.lt_succ_self _))
      · exact fun _ hx ↦ mem_iInter₂.mp hx.2 _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hle))
    intro y z hne
    by_cases hy : y ∈ E
    · by_cases hz : z ∈ E
      · rcases le_total (e y) (e z) with h | h
        · exact aux hy hz hne h
        · exact (aux hz hy hne.symm h).symm
      · exact (cut hy hz).mono (sub y) (sub z)
    · by_cases hz : z ∈ E
      · exact (cut hz hy).symm.mono (sub y) (sub z)
      · exact (hf y hy z hz hne).mono (fun _ h ↦ h.1.2) (fun _ h ↦ h.1.2)
  obtain ⟨Z, hZ⟩ := common_cut (fun f : F ↦ fun y z ↦ ¬ Disjoint (f.val y) (f.val z))
    hsmall fresh
  obtain ⟨y, hy, z, hz, hbad⟩ := hZ ⟨g Z, hg Z⟩
  exact hbad (cut hy hz)

/-- TBE-OP-4718, negative side of Question D4 with the printed strict bound. -/
public theorem not_tall (hc : continuum.{0} = aleph 2) :
    ¬ TallSmallWitnessNormalityEquivCh := by
  intro h
  have hlt : (ℵ₁ : Cardinal.{0}) < aleph 2 := aleph_lt_aleph.mpr one_lt_two
  refine hlt.ne ((h ?_).symm.trans hc)
  rintro X t Y _ _ _ _ _ ⟨F, hs, hb, hw⟩
  rw [hc, show (aleph 2 : Cardinal.{0}) = Order.succ ℵ₁ by
    rw [succ_aleph, one_add_one_eq_two], Order.lt_succ_iff] at hs
  exact separated Y F hs hb hw

end TopologyByExample.OpenProblems.Resolved.TallWitnesses
