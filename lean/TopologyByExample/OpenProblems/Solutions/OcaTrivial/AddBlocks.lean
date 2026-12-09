/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Basic

/-!
# Approximate homomorphisms in block form are almost completely additive

This file contains the combinatorial half of the proof that a continuous lifting of a lifted
endomorphism of `P(ℕ)/Fin` on `P(A)` can be replaced by a completely additive one
(`Jcont Φ ⊆ Jca Φ`, proved in `TopologyByExample.OpenProblems.Solutions.OcaTrivial.Add`).

* `ApproxHom Ψ`: `Ψ : Set ℕ → Set ℕ` preserves binary unions and intersections modulo finite sets
  and sends finite sets to finite sets; `ApproxHom.restrict` produces one from a lifting of a
  lifted endomorphism on `P(A)`.
* `exists_addMap_of_blocks`: if `Θ` preserves binary unions modulo finite sets and, for pairwise
  disjoint finite input blocks `B i` and pairwise disjoint finite output blocks `O i` covering a
  final segment of `ℕ`, the part of `Θ X` in `O i` depends only on `X ∩ B i`, then
  `Θ X =* Θ ∅ ∪ ⋃ m ∈ X, g m` for some finite-valued `g` vanishing off the input blocks. All but
  finitely many blocks are exactly additive: infinitely many failures glue into a single pair of
  sets on which `Θ` fails to preserve the union modulo finite sets.
* `mem_Jca_of_addMap`: a completely additive lifting with finite values on `P(A)` can be made to
  vanish off `A` and to have pairwise disjoint values, by removing from each value the points
  already used by smaller indices.

The surrounding argument (continuous liftings are completely additive) is the result that
B. De Bondt, I. Farah and A. Vignati, *Trivial isomorphisms between reduced products*,
arXiv:2307.06731 (preprint), and I. Farah, *Biba's trick, with applications*, arXiv:2412.09716
(preprint), quote from the literature (Veličković; Farah). The proof given here is our own
elementary argument, written without consulting those sources; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-! ### Small facts about almost equality -/

/-- A set almost equal to a finite set is finite. -/
lemma AlmostEq.finite_of_finite {X Y : Set ℕ} (h : X =* Y) (hY : Y.Finite) : X.Finite :=
  (hY.union h).subset fun p hp => by
    by_cases hpY : p ∈ Y
    · exact Or.inl hpY
    · exact Or.inr (Or.inl ⟨hp, hpY⟩)

/-- Sets whose symmetric difference lies in a finite set are almost equal. -/
lemma AlmostEq.of_symmDiff_subset {X Y Z : Set ℕ} (hZ : Z.Finite) (h : symmDiff X Y ⊆ Z) :
    X =* Y :=
  hZ.subset h

/-! ### Approximate homomorphisms -/

/-- `Ψ` preserves binary unions and intersections modulo finite sets and maps finite sets to
finite sets. -/
structure ApproxHom (Ψ : Set ℕ → Set ℕ) : Prop where
  /-- Binary unions are preserved modulo finite sets. -/
  union : ∀ X Y, Ψ (X ∪ Y) =* Ψ X ∪ Ψ Y
  /-- Binary intersections are preserved modulo finite sets. -/
  inter : ∀ X Y, Ψ (X ∩ Y) =* Ψ X ∩ Ψ Y
  /-- Finite sets are sent to finite sets. -/
  finite : ∀ X, X.Finite → (Ψ X).Finite

namespace ApproxHom

variable {Ψ : Set ℕ → Set ℕ}

/-- Adding a finite set to the argument changes an approximate homomorphism only finitely. -/
lemma union_finite (hΨ : ApproxHom Ψ) (X : Set ℕ) {w : Set ℕ} (hw : w.Finite) :
    Ψ (X ∪ w) =* Ψ X := by
  have h := (hΨ.union X w).trans
    ((AlmostEq.refl (Ψ X)).union (AlmostEq.of_finite (hΨ.finite w hw) finite_empty))
  simpa using h

/-- A lifting of a lifted endomorphism on `P(A)`, precomposed with `X ↦ X ∩ A`, is an
approximate homomorphism. -/
lemma restrict {Φ F : Set ℕ → Set ℕ} {A : Set ℕ} (hΦ : LiftedHom Φ) (hF : LiftsOn Φ F A) :
    ApproxHom fun X => F (X ∩ A) where
  union X Y := by
    have h1 := hF ((X ∪ Y) ∩ A) inter_subset_right
    have h2 := (hF (X ∩ A) inter_subset_right).union (hF (Y ∩ A) inter_subset_right)
    rw [union_inter_distrib_right] at h1 ⊢
    exact h1.trans ((hΦ.union _ _).trans h2.symm)
  inter X Y := by
    have h1 := hF ((X ∩ Y) ∩ A) inter_subset_right
    have h2 := (hF (X ∩ A) inter_subset_right).inter (hF (Y ∩ A) inter_subset_right)
    have hXY : (X ∩ Y) ∩ A = (X ∩ A) ∩ (Y ∩ A) := by
      ext p; simp only [mem_inter_iff]; tauto
    rw [hXY] at h1 ⊢
    exact h1.trans ((hΦ.inter _ _).trans h2.symm)
  finite X hX :=
    (hF (X ∩ A) inter_subset_right).finite_of_finite
      (hΦ.finite _ (hX.subset inter_subset_left))

end ApproxHom

/-! ### The block lemma -/

/-- The block `(B, O)` of `Θ` is good when `Θ`, cut down to `O`, is exactly additive on
subsets of `B`. -/
def BlockGood (Θ : Set ℕ → Set ℕ) (B O : Set ℕ) : Prop :=
  ∀ x y, x ⊆ B → y ⊆ B → Θ (x ∪ y) ∩ O = (Θ x ∪ Θ y) ∩ O

/-- On a good finite block, `Θ x` cut down to the output block is `Θ ∅` together with the
values on the singletons of `x`. -/
lemma BlockGood.eq_iUnion {Θ : Set ℕ → Set ℕ} {B O : Set ℕ} (hg : BlockGood Θ B O)
    (hB : B.Finite) {x : Set ℕ} (hx : x ⊆ B) :
    Θ x ∩ O = (Θ ∅ ∪ ⋃ m ∈ x, Θ {m}) ∩ O := by
  induction x, hB.subset hx using Set.Finite.induction_on with
  | empty => simp
  | @insert a s _ _ ih =>
    have hs : s ⊆ B := (subset_insert a s).trans hx
    have ha : {a} ⊆ B := singleton_subset_iff.2 (hx (mem_insert a s))
    rw [insert_eq, hg _ _ ha hs, union_inter_distrib_right, ih hs, biUnion_union,
      biUnion_singleton]
    ext p
    simp only [mem_inter_iff, mem_union]
    tauto

/-- **Gluing.** Only finitely many blocks of an approximate union homomorphism in block form
are bad. -/
lemma finite_not_blockGood {Θ : Set ℕ → Set ℕ} (hΘ : ∀ X Y, Θ (X ∪ Y) =* Θ X ∪ Θ Y)
    {B O : ℕ → Set ℕ} (hBd : Pairwise (Disjoint on B)) (hOd : Pairwise (Disjoint on O))
    (hdep : ∀ i X, Θ X ∩ O i = Θ (X ∩ B i) ∩ O i) :
    {i | ¬ BlockGood Θ (B i) (O i)}.Finite := by
  classical
  set S := {i | ¬ BlockGood Θ (B i) (O i)} with hS
  have hex : ∀ i ∈ S, ∃ x y, x ⊆ B i ∧ y ⊆ B i ∧
      Θ (x ∪ y) ∩ O i ≠ (Θ x ∪ Θ y) ∩ O i := by
    intro i hi
    simpa [S, BlockGood] using hi
  choose! x y hxB hyB hne using hex
  have hcut : ∀ (z : ℕ → Set ℕ), (∀ i ∈ S, z i ⊆ B i) →
      ∀ i ∈ S, (⋃ j ∈ S, z j) ∩ B i = z i := by
    intro z hz i hi
    ext p
    simp only [mem_inter_iff, mem_iUnion, exists_prop]
    constructor
    · rintro ⟨⟨j, hj, hpj⟩, hpB⟩
      by_cases hji : j = i
      · exact hji ▸ hpj
      · exact absurd hpB (disjoint_left.mp (hBd hji) (hz j hj hpj))
    · intro hp
      exact ⟨⟨i, hi, hp⟩, hz i hi hp⟩
  set X := ⋃ j ∈ S, x j
  set Y := ⋃ j ∈ S, y j
  set D := symmDiff (Θ (X ∪ Y)) (Θ X ∪ Θ Y) with hD
  have hDf : D.Finite := hΘ X Y
  have hmeet : ∀ i ∈ S, (D ∩ O i).Nonempty := by
    intro i hi
    have hXY : (X ∪ Y) ∩ B i = x i ∪ y i := by
      rw [union_inter_distrib_right, hcut x hxB i hi, hcut y hyB i hi]
    have h1 : Θ (X ∪ Y) ∩ O i = Θ (x i ∪ y i) ∩ O i := by rw [hdep, hXY]
    have h2 : (Θ X ∪ Θ Y) ∩ O i = (Θ (x i) ∪ Θ (y i)) ∩ O i := by
      rw [union_inter_distrib_right, union_inter_distrib_right, hdep i X, hdep i Y,
        hcut x hxB i hi, hcut y hyB i hi]
    rw [hD, inf_symmDiff_distrib_right]
    change (symmDiff (Θ (X ∪ Y) ∩ O i) ((Θ X ∪ Θ Y) ∩ O i)).Nonempty
    rw [h1, h2, ← ne_empty_iff_nonempty]
    intro hempty
    exact hne i hi (symmDiff_eq_bot.mp hempty)
  refine (hDf.biUnion (t := fun p => {i | p ∈ O i}) fun p _ => Subsingleton.finite ?_).subset ?_
  · intro i hi j hj
    by_contra hij
    exact disjoint_left.mp (hOd hij) hi hj
  · intro i hi
    obtain ⟨p, hpD, hpO⟩ := hmeet i hi
    exact mem_biUnion hpD hpO

/-- **Block lemma.** An approximate union homomorphism whose output on each of a sequence of
disjoint finite output blocks (covering a final segment) depends only on the input in a
corresponding disjoint finite input block is, modulo finite sets, `Θ ∅` together with a
completely additive map with finite values. -/
theorem exists_addMap_of_blocks {Θ : Set ℕ → Set ℕ} (hΘ : ∀ X Y, Θ (X ∪ Y) =* Θ X ∪ Θ Y)
    {B O : ℕ → Set ℕ} (hB : ∀ i, (B i).Finite) (hO : ∀ i, (O i).Finite)
    (hBd : Pairwise (Disjoint on B)) (hOd : Pairwise (Disjoint on O)) {M : ℕ}
    (hcov : ∀ p, M ≤ p → ∃ i, p ∈ O i) (hdep : ∀ i X, Θ X ∩ O i = Θ (X ∩ B i) ∩ O i) :
    ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ (∀ m, (∀ i, m ∉ B i) → g m = ∅) ∧
      ∀ X, Θ X =* Θ ∅ ∪ addMap g X := by
  classical
  set g : ℕ → Set ℕ := fun m =>
    {p | ∃ i, BlockGood Θ (B i) (O i) ∧ m ∈ B i ∧ p ∈ Θ {m} ∧ p ∈ O i} with hg
  have hgB : ∀ m i, m ∈ B i → g m ⊆ O i := by
    rintro m i hmi p ⟨j, -, hmj, -, hpj⟩
    by_cases hji : j = i
    · exact hji ▸ hpj
    · exact absurd hmi (disjoint_left.mp (hBd hji) hmj)
  have hgnil : ∀ m, (∀ i, m ∉ B i) → g m = ∅ := by
    intro m hm
    ext p
    simp only [hg, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_exists, not_and]
    exact fun i _ hmi => absurd hmi (hm i)
  refine ⟨g, fun m => ?_, hgnil, fun X => ?_⟩
  · by_cases h : ∃ i, m ∈ B i
    · obtain ⟨i, hi⟩ := h
      exact (hO i).subset (hgB m i hi)
    · rw [hgnil m (by simpa using h)]
      exact finite_empty
  · have hbad := finite_not_blockGood hΘ hBd hOd hdep
    refine AlmostEq.of_symmDiff_subset
      ((finite_Iio M).union (hbad.biUnion fun i _ => hO i)) fun p hp => ?_
    by_contra hcon
    simp only [mem_union, mem_Iio, mem_iUnion, mem_ofPred_eq, exists_prop, not_or, not_lt,
      not_exists, not_and] at hcon
    obtain ⟨hMp, hbadp⟩ := hcon
    obtain ⟨i, hpO⟩ := hcov p hMp
    have hgood : BlockGood Θ (B i) (O i) := by
      by_contra h
      exact hbadp i h hpO
    have h1 : p ∈ Θ X ↔ p ∈ Θ ∅ ∨ ∃ m ∈ X ∩ B i, p ∈ Θ {m} := by
      have := congrArg (p ∈ ·) ((hdep i X).trans
        (hgood.eq_iUnion (hB i) inter_subset_right))
      simpa [hpO] using this
    have h2 : p ∈ addMap g X ↔ ∃ m ∈ X ∩ B i, p ∈ Θ {m} := by
      simp only [addMap, mem_iUnion, exists_prop, hg, mem_ofPred_eq]
      constructor
      · rintro ⟨m, hmX, j, -, hmj, hpm, hpj⟩
        by_cases hji : j = i
        · subst hji
          exact ⟨m, ⟨hmX, hmj⟩, hpm⟩
        · exact absurd hpO (disjoint_left.mp (hOd hji) hpj)
      · rintro ⟨m, ⟨hmX, hmB⟩, hpm⟩
        exact ⟨m, hmX, i, hgood, hmB, hpm, hpO⟩
    rw [mem_symmDiff, mem_union, h1, h2] at hp
    rcases hp with ⟨h, h'⟩ | ⟨h, h'⟩ <;> exact h' h

/-! ### Disjointification -/

/-- A completely additive lifting with finite values on `P(A)` yields membership of `A` in
`Jca Φ`: cut the values down to `A` and remove from each value the points already used by
smaller indices. -/
theorem mem_Jca_of_addMap {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {A : Set ℕ}
    {g : ℕ → Set ℕ} (hg : ∀ m, (g m).Finite) (hlift : LiftsOn Φ (addMap g) A) :
    A ∈ Jca Φ := by
  classical
  set h : ℕ → Set ℕ := fun m => {p | m ∈ A ∧ p ∈ g m ∧ ∀ m' < m, m' ∈ A → p ∉ g m'} with hh
  refine ⟨h, fun m => (hg m).subset fun p hp => hp.2.1, fun m hm => ?_, ?_, fun B hB => ?_⟩
  · ext p
    simp [hh, hm]
  · intro m m' hmm'
    refine disjoint_left.mpr fun p hp hp' => ?_
    rcases lt_or_gt_of_ne hmm' with hlt | hlt
    · exact hp'.2.2 m hlt hp.1 hp.2.1
    · exact hp.2.2 m' hlt hp'.1 hp'.2.1
  · -- the points lost by the disjointification lie in two almost disjoint images
    have hsub : addMap h B ⊆ addMap g B := by
      simp only [addMap]
      exact biUnion_mono subset_rfl fun m _ p hp => hp.2.1
    have hloss : addMap g B \ addMap h B ⊆ addMap g B ∩ addMap g (A \ B) := by
      rintro p ⟨hpB, hph⟩
      refine ⟨hpB, ?_⟩
      simp only [addMap, mem_iUnion, exists_prop] at hpB hph ⊢
      obtain ⟨m, hmB, hpm⟩ := hpB
      have hex : ∃ m', m' ∈ A ∧ p ∈ g m' := ⟨m, hB hmB, hpm⟩
      refine ⟨Nat.find hex, ⟨(Nat.find_spec hex).1, fun hfB => hph ⟨Nat.find hex, hfB, ?_⟩⟩,
        (Nat.find_spec hex).2⟩
      exact ⟨(Nat.find_spec hex).1, (Nat.find_spec hex).2,
        fun m' hm' hm'A hpm' => Nat.find_min hex hm' ⟨hm'A, hpm'⟩⟩
    have hfin : (addMap g B ∩ addMap g (A \ B)).Finite := by
      have h1 := (hlift B hB).inter (hlift (A \ B) sdiff_subset)
      have h2 := (hΦ.inter B (A \ B)).symm
      rw [inter_sdiff_self] at h2
      exact (h1.trans h2).finite_of_finite (hΦ.finite ∅ finite_empty)
    have hAE : addMap h B =* addMap g B := by
      rw [almostEq_iff, sdiff_eq_empty.mpr hsub]
      exact ⟨finite_empty, hfin.subset hloss⟩
    exact hAE.trans (hlift B hB)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
