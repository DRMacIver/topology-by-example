/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Spaces.BernsteinSet

/-!
# A nonmetrizable Lindelöf ordered space with a countable rectangle cover off the diagonal

Let `A` be a Bernstein set of real numbers. Replace every point of `A` by a copy of the integers,
and give the resulting linear order its order topology. The points of the copies of `ℤ` are
isolated, and a point outside `A` has the neighbourhoods given by rational intervals. A closed set
of reals contained in `A` is countable, so the space is Lindelöf; it has uncountably many isolated
points, so it is not metrizable. Two points with different real parts are separated by a rational
number, and two points of the same copy of `ℤ` are separated by the open sets of all points of a
given integral height. So the complement of the diagonal is a countable union of open rectangles.
This settles TBE-OP-1818, a question of Bennett and Lutzer.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RectangleCover

variable {A : Set ℝ}

/-- The real line with every point of `A` replaced by a copy of the integers. -/
private def Line (A : Set ℝ) : Type := {p : ℝ ×ₗ ℤ // (ofLex p).1 ∉ A → (ofLex p).2 = 0}

private noncomputable instance : LinearOrder (Line A) :=
  inferInstanceAs (LinearOrder {p : ℝ ×ₗ ℤ // (ofLex p).1 ∉ A → (ofLex p).2 = 0})

private noncomputable instance : TopologicalSpace (Line A) := Preorder.topology _

private instance : OrderTopology (Line A) := ⟨rfl⟩

private def real (p : Line A) : ℝ := (ofLex p.val).1

private def height (p : Line A) : ℤ := (ofLex p.val).2

private theorem height_eq (p : Line A) (h : real p ∉ A) : height p = 0 := p.property h

private noncomputable def mk (x : ℝ) (n : ℤ) (h : x ∉ A → n = 0) : Line A := ⟨toLex (x, n), h⟩

private theorem lt_iff {p q : Line A} :
    p < q ↔ real p < real q ∨ real p = real q ∧ height p < height q :=
  Prod.Lex.lt_iff

private theorem ext' {p q : Line A} (h : real p = real q) (h' : height p = height q) : p = q :=
  Subtype.ext (congrArg toLex (Prod.ext h h'))

private theorem real_mono : Monotone (real : Line A → ℝ) := by
  intro p q h
  rcases h.lt_or_eq with h | rfl
  · rcases lt_iff.mp h with h | h
    exacts [h.le, h.1.le]
  · exact le_rfl

private theorem continuous_real : Continuous (real : Line A → ℝ) :=
  real_mono.continuous_of_surjective fun x => ⟨mk x 0 fun _ => rfl, rfl⟩

private instance : NoMaxOrder (Line A) where
  exists_gt p := ⟨mk (real p + 1) 0 fun _ => rfl, lt_iff.mpr (Or.inl (lt_add_one (real p)))⟩

private instance : NoMinOrder (Line A) where
  exists_lt p := ⟨mk (real p - 1) 0 fun _ => rfl, lt_iff.mpr (Or.inl (sub_one_lt (real p)))⟩

private theorem isOpen_singleton (p : Line A) (h : real p ∈ A) : IsOpen {p} := by
  let l : Line A := mk (real p) (height p - 1) fun h' => (h' h).elim
  let u : Line A := mk (real p) (height p + 1) fun h' => (h' h).elim
  have he : {p} = Ioo l u := by
    ext q
    constructor
    · rintro rfl
      exact ⟨lt_iff.mpr (Or.inr ⟨rfl, sub_one_lt (height q)⟩),
        lt_iff.mpr (Or.inr ⟨rfl, lt_add_one (height q)⟩)⟩
    · rintro ⟨h1, h2⟩
      have h1' : real p < real q ∨ real p = real q ∧ height p - 1 < height q := lt_iff.mp h1
      have h2' : real q < real p ∨ real q = real p ∧ height q < height p + 1 := lt_iff.mp h2
      rcases h1' with h1 | ⟨h0, h1⟩ <;> rcases h2' with h2 | ⟨h0', h2⟩
      · exact absurd h1 h2.not_gt
      · linarith
      · linarith
      · exact ext' h0.symm (by lia)
  rw [he]
  exact isOpen_Ioo

private theorem exists_rat {p : Line A} (hp : real p ∉ A) {U : Set (Line A)} (hU : IsOpen U)
    (hpU : p ∈ U) : ∃ a b : ℚ, (a : ℝ) < real p ∧ real p < b ∧ real ⁻¹' Ioo (a : ℝ) b ⊆ U := by
  obtain ⟨l, u, ⟨hl, hu⟩, hlu⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hU.mem_nhds hpU)
  have hne {q : Line A} (hq : q ≠ p) : real q ≠ real p := fun h => hq (ext' h (by
    rw [height_eq p hp, height_eq q (h ▸ hp)]))
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn ((real_mono hl.le).lt_of_ne (hne hl.ne))
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn ((real_mono hu.le).lt_of_ne (hne hu.ne').symm)
  refine ⟨a, b, ha', hb, fun q hq => hlu ⟨?_, ?_⟩⟩
  · exact lt_iff.mpr (Or.inl (ha.trans hq.1))
  · exact lt_iff.mpr (Or.inl (hq.2.trans hb'))

private theorem lindelof (hA : ∀ C : Set ℝ, IsClosed C → C ⊆ A → C.Countable) :
    LindelofSpace (Line A) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcov => ?_⟩
  let J : Set (ℚ × ℚ) := {r | ∃ i, real ⁻¹' Ioo (r.1 : ℝ) r.2 ⊆ U i}
  have hJ (r : J) : ∃ i, real ⁻¹' Ioo (r.val.1 : ℝ) r.val.2 ⊆ U i := r.property
  choose f hf using hJ
  let G : Set ℝ := ⋃ r : J, Ioo (r.val.1 : ℝ) r.val.2
  have hG : IsOpen G := isOpen_iUnion fun _ => isOpen_Ioo
  have hGA : Gᶜ ⊆ A := by
    intro x hx
    by_contra hxA
    let p : Line A := mk x 0 fun _ => rfl
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
    obtain ⟨a, b, ha, hb, hab⟩ := exists_rat (p := p) hxA (hU i) hi
    exact hx (mem_iUnion.mpr ⟨(⟨(a, b), i, hab⟩ : J), (⟨ha, hb⟩ : x ∈ Ioo (a : ℝ) b)⟩)
  have hR : (real ⁻¹' Gᶜ : Set (Line A)).Countable := by
    have h : ((Gᶜ : Set ℝ) ×ˢ (univ : Set ℤ)).Countable :=
      (hA _ hG.isClosed_compl hGA).prod countable_univ
    refine (h.preimage_of_injOn (f := fun p : Line A => (real p, height p)) ?_).mono
      fun p hp => (⟨hp, mem_univ _⟩ : (real p, height p) ∈ (Gᶜ : Set ℝ) ×ˢ (univ : Set ℤ))
    exact fun p _ q _ h => ext' (Prod.mk.inj h).1 (Prod.mk.inj h).2
  have hg (p : Line A) : ∃ i, p ∈ U i := mem_iUnion.mp (hcov (mem_univ p))
  choose g hg using hg
  refine ⟨range f ∪ g '' (real ⁻¹' Gᶜ), (countable_range f).union (hR.image g), fun p _ => ?_⟩
  by_cases hp : real p ∈ G
  · obtain ⟨r, hr⟩ := mem_iUnion.mp hp
    exact mem_iUnion₂.mpr ⟨f r, Or.inl ⟨r, rfl⟩, hf r hr⟩
  · exact mem_iUnion₂.mpr ⟨g p, Or.inr ⟨p, hp, rfl⟩, hg p⟩

private theorem not_metrizable (hA : ∀ C : Set ℝ, IsClosed C → C ⊆ A → C.Countable)
    (hu : ¬ A.Countable) : ¬ MetrizableSpace (Line A) := by
  intro h
  have := lindelof hA
  have : SecondCountableTopology (Line A) := inferInstance
  have hc : (range fun x : A => (mk x.val 0 fun _ => rfl : Line A)).Countable := by
    refine PairwiseDisjoint.countable_of_isOpen (s := fun p => {p}) ?_ ?_ ?_
    · exact fun p _ q _ hpq => disjoint_singleton.mpr hpq
    · rintro _ ⟨x, rfl⟩
      exact isOpen_singleton _ x.property
    · exact fun p _ => singleton_nonempty p
  refine hu ?_
  have := hc.to_subtype
  refine countable_coe_iff.mp (Function.Injective.countable
    (f := rangeFactorization fun x : A => (mk x.val 0 fun _ => rfl : Line A)) fun x y hxy => ?_)
  exact Subtype.ext (congrArg real (congrArg Subtype.val hxy))

private def cover (A : Set ℝ) : (Bool × ℚ) ⊕ (ℤ × ℤ) → Set (Line A) × Set (Line A)
  | .inl (false, r) => (real ⁻¹' Iio (r : ℝ), real ⁻¹' Ioi (r : ℝ))
  | .inl (true, r) => (real ⁻¹' Ioi (r : ℝ), real ⁻¹' Iio (r : ℝ))
  | .inr (m, n) => ({p | real p ∈ A ∧ height p = m}, {p | real p ∈ A ∧ height p = n ∧ m ≠ n})

private theorem isOpen_of_real {S : Set (Line A)} (h : ∀ p ∈ S, real p ∈ A) : IsOpen S := by
  rw [← biUnion_of_singleton S]
  exact isOpen_biUnion fun p hp => isOpen_singleton p (h p hp)

private theorem cover_open (i) : IsOpen (cover A i).1 ∧ IsOpen (cover A i).2 := by
  rcases i with ⟨_ | _, r⟩ | ⟨m, n⟩
  · exact ⟨isOpen_Iio.preimage continuous_real, isOpen_Ioi.preimage continuous_real⟩
  · exact ⟨isOpen_Ioi.preimage continuous_real, isOpen_Iio.preimage continuous_real⟩
  · exact ⟨isOpen_of_real fun p hp => hp.1, isOpen_of_real fun p hp => hp.1⟩

private theorem cover_union :
    (⋃ i, (cover A i).1 ×ˢ (cover A i).2) = {p : Line A × Line A | p.1 ≠ p.2} := by
  ext ⟨p, q⟩
  constructor
  · intro h he
    obtain ⟨i, h1, h2⟩ := mem_iUnion.mp h
    change p = q at he
    subst he
    rcases i with ⟨_ | _, r⟩ | ⟨m, n⟩
    · exact lt_asymm (show real p < r from h1) h2
    · exact lt_asymm (show real p < r from h2) h1
    · exact h2.2.2 (h1.2.symm.trans h2.2.1)
  · intro hpq
    refine mem_iUnion.mpr ?_
    rcases lt_trichotomy (real p) (real q) with h | h | h
    · obtain ⟨r, hr, hr'⟩ := exists_rat_btwn h
      exact ⟨.inl (false, r), hr, hr'⟩
    · have hA : real p ∈ A := by
        by_contra hA
        exact hpq (ext' h (by rw [height_eq p hA, height_eq q (h ▸ hA)]))
      exact ⟨.inr (height p, height q), ⟨hA, rfl⟩, h ▸ hA, rfl, fun h' => hpq (ext' h h')⟩
    · obtain ⟨r, hr, hr'⟩ := exists_rat_btwn h
      exact ⟨.inl (true, r), hr', hr⟩

/-- There is a nonmetrizable Lindelöf linearly ordered space whose square minus the diagonal is a
countable union of open rectangles. -/
theorem op1818 : Opit2Ch01To17.BennettLutzerZfcNonmetrizableLindelofLOTSCountableRectCover := by
  let A : Set ℝ := BernsteinUncountableClosed.bern
  have hA : ∀ C : Set ℝ, IsClosed C → C ⊆ A → C.Countable := by
    intro C hC hCA
    by_contra hu
    obtain ⟨x, hx, hx'⟩ := BernsteinSet.hits_compl C hC hu
    exact hx' (hCA hx)
  obtain ⟨e, he⟩ := exists_surjective_nat ((Bool × ℚ) ⊕ (ℤ × ℤ))
  refine ⟨Line A, inferInstance, ⟨inferInstance, inferInstance⟩, lindelof hA,
    not_metrizable hA BernsteinUncountableClosed.not_countable_bern,
    fun n => (cover A (e n)).1, fun n => (cover A (e n)).2, fun n => cover_open (e n), ?_⟩
  rw [← cover_union]
  exact he.iUnion_comp fun i => (cover A i).1 ×ˢ (cover A i).2

end TopologyByExample.OpenProblems.Resolved.RectangleCover
