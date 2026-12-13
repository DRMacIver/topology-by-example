/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Power

/-!
# Stationary labels and countable roots

In the Ulam matrix at a successor κ⁺ each column enumerates an initial
segment using κ codes. For each element one code occurs stationarily often,
and a common code works for κ⁺ many elements. This yields the labels used
on both levels of the walk construction.

The definition of `code` generalizes the one in `Theorems.DowkerAlephTwo.Ordinals`,
written by Claude (Anthropic's AI model) under the direction of Lucas Wiman.
This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section
open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

variable {κ : Cardinal.{0}} [Large κ]

/-- An injective enumeration of an initial segment by elements of κ. -/
def code (y : Ix (succ κ)) : Iio y ↪ Ix κ :=
  ((Cardinal.le_def _ _).mp ((mk_Iio_succ_le y).trans_eq (mk_ix κ).symm)).some

/-- A stationary subset of a regular cardinal has full size. -/
theorem full_size {S : Set (Ix κ)} (hs : IsStationary S) : #S = κ :=
  le_antisymm ((mk_subtype_le _).trans_eq (mk_ix κ))
    ((cof_ix Large.regular).symm.trans_le (cof_le hs.isCofinal))

/-- Every label in a prescribed set of size at most κ⁺ occurs stationarily
often among the points of cofinality κ below κ⁺. -/
theorem stationary_labels {D : Type} [Nonempty D] (hD : #D ≤ succ κ) :
    ∃ h : Ix (succ κ) → D, ∀ i, IsStationary (E κ ∩ h ⁻¹' {i}) := by
  classical
  let f (x y : Ix (succ κ)) := if h : x < y then code y ⟨x, h⟩ else Classical.arbitrary (Ix κ)
  have lt : #(Ix κ) < succ κ := (mk_ix κ).trans_lt (lt_succ _)
  choose g hg using fun x ↦
    stationary_fiber (restrict_club stationary_E (isClub_Ioi x)) lt (f x)
  obtain ⟨k, hk⟩ := stationary_fiber stationary_E lt g
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hD.trans_eq (full_size hk).symm)
  let b (i : D) := (e i).val
  let C (i) := (E κ ∩ Ioi (b i)) ∩ f (b i) ⁻¹' {k}
  have hu {y} {i j : D} (hi : y ∈ C i) (hj : y ∈ C j) : i = j := by
    have he : f (b i) y = f (b j) y :=
      (show f (b i) y = k from hi.2).trans (show f (b j) y = k from hj.2).symm
    have hi' : b i < y := hi.1.2
    have hj' : b j < y := hj.1.2
    simp only [f, dite_eq_left hi', dite_eq_left hj'] at he
    have hb := congrArg Subtype.val ((code y).injective he)
    exact e.injective (Subtype.ext hb)
  let label (y) := if h : ∃ i, y ∈ C i then h.choose else Classical.arbitrary D
  refine ⟨label, fun i ↦ ?_⟩
  have hi : IsStationary (C i) := by
    have hk' : g (b i) = k := (e i).property.2
    simpa only [hk', C] using hg (b i)
  apply hi.mono
  intro y hy
  have h : ∃ i, y ∈ C i := ⟨i, hy⟩
  refine ⟨hy.1.1, ?_⟩
  change label y = i
  rw [show label y = h.choose from dite_eq_left h]
  exact hu h.choose_spec hy

/-- On a stationary subfamily, all initial sections coincide. -/
theorem stationary_root (hp : κ ^ ℵ₀ = κ)
    (F : Ix (succ κ) → Set (Ix (succ κ))) (hf : ∀ i, (F i).Countable)
    {S : Set (Ix (succ κ))} (hs : IsStationary S) (he : S ⊆ E κ) :
    ∃ T ⊆ S, IsStationary T ∧ ∃ R, R.Countable ∧ ∀ i ∈ T, F i ∩ Iio i = R := by
  classical
  choose! f hlt hle using fun i (hi : i ∈ S) ↦ countable_bound_E (he hi)
    ((hf i).mono (inter_subset_left (t := Iio i))) (fun _ hx ↦ hx.2)
  obtain ⟨b, hb⟩ := exists_isStationary_preimage_singleton high_cof.ne' hs hlt
  let D := {R : Set (Ix (succ κ)) // R ⊆ Iio b ∧ R.Countable}
  have hd : #D < succ κ := (countable_subsets Large.uncountable.le hp
    (mk_Iio_succ_le b)).trans_lt (lt_succ _)
  let g (i : Ix (succ κ)) : D :=
    ⟨F i ∩ Iio i ∩ Iio b, inter_subset_right,
      (hf i).mono (inter_subset_left.trans inter_subset_left)⟩
  obtain ⟨r, hr⟩ := stationary_fiber hb hd g
  refine ⟨_, inter_subset_left.trans inter_subset_left, hr, r.val, r.property.2, ?_⟩
  rintro i ⟨⟨hi, hbi⟩, hgi⟩
  have h : F i ∩ Iio i ⊆ Iio b := fun x hx ↦
    (hle i hi x hx).trans_eq (show f i = b from hbi)
  exact (inter_eq_left.mpr h).symm.trans (congrArg Subtype.val (show g i = r from hgi))

/-- There is a member of a stationary set which is a limit of members of the
same set and is closed under the preceding supports. -/
theorem closed_member {S : Set (Ix κ)} (hs : IsStationary S)
    (F : Ix κ → Set (Ix κ)) (hf : ∀ i, (F i).Countable) :
    ∃ j ∈ S, (∀ i < j, ∀ x ∈ F i, x < j) ∧ ∀ x < j, ∃ i ∈ S, x < i ∧ i < j := by
  choose f h using fun i ↦ gt_countable (hf i)
  have aux (x : Ix κ) : ∃ i ∈ S, x < i := by
    obtain ⟨x', hx⟩ := exists_gt x
    obtain ⟨i, hi, hi'⟩ := hs.isCofinal x'
    exact ⟨i, hi, hx.trans_le hi'⟩
  choose g hg hgt using aux
  obtain ⟨j, hj, hf', hg'⟩ := hs
    (IsClub.inter high_cof.ne' (closed_under f) (closed_under g))
  exact ⟨j, hj, fun i hi x hx ↦ (h i x hx).trans (hf' i hi),
    fun x hx ↦ ⟨g x, hg x, hgt x, hg' x hx⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
