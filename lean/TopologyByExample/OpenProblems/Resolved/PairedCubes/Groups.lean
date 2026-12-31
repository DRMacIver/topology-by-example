/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PairedCubes.Guesses
public import TopologyByExample.Theorems.CompactnessVariants
public import Mathlib.Topology.Algebra.Group.Subgroup
import Mathlib.Topology.Sequences

/-!
# The two pseudocompact Fréchet–Urysohn groups

The groups are ranges of the two column maps. Realizing all adherent
families gives the Fréchet–Urysohn property, while realizing all
countable prescriptions gives pseudocompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.PairedCubes

open OrdinalCombinatorics

/-- One of the two subgroups of the cube. -/
def group (R : Seeds) (A : I → Col) (s : Bool) : AddSubgroup Cube := (read R A s).range

variable {R : Seeds} {A : I → Col} {s : Bool}

/-- One distinguished element per row. -/
def row (R : Seeds) (A : I → Col) (s : Bool) (i : I) : group R A s :=
  ⟨read R A s (Finsupp.single i 1), Finsupp.single i 1, rfl⟩

/-- A generating row reads the individual entries. -/
theorem row_apply (R : Seeds) (A : I → Col) (s : Bool) (i : I) (p : Coord) :
    (row R A s i).val p = column R A s p i := by
  change test _ (Finsupp.single i 1) = _
  simp [test, Finsupp.linearCombination_single]

/-- Each row retains all prescribed coordinates before its index. -/
theorem row_early (R : Seeds) (A : I → Col) (s : Bool) (i : I) (p : Coord) (h : p.1 < i) :
    (row R A s i).val p = R i p := by
  rw [row_apply]
  rcases p with ⟨j, _ | _⟩
  · change j < i at h
    simp [column, mark, h.not_gt, h.ne']
  · change j < i at h
    simp [column, h.not_gt]

/-- Full prescriptions yield full countable projections. -/
theorem Full.projects (h : Full R) (A : I → Col) (s : Bool) (D : Set Coord)
    (hd : D.Countable) (q : Cube) : ∃ y : group R A s, ∀ p ∈ D, y.val p = q p := by
  obtain ⟨b, hb⟩ := exists_bound_of_countable (hd.image Prod.fst)
  obtain ⟨i, hi, he⟩ := h b q
  refine ⟨row R A s i, fun p hp ↦ ?_⟩
  have hj : p.1 < b := hb (mem_image_of_mem _ hp)
  exact (row_early R A s i p (hj.trans hi)).trans (he p hj)

/-- A neighborhood in any subgroup of the cube contains a finite cylinder. -/
theorem cylinder {H : AddSubgroup Cube} (x : H) {U : Set H} (hu : U ∈ 𝓝 x) :
    ∃ F : Finset Coord, ∀ y : H, (∀ p ∈ F, y.val p = x.val p) → y ∈ U := by
  rw [nhds_subtype_eq_comap] at hu
  obtain ⟨V, hv, hsub⟩ := mem_comap.mp hu
  obtain ⟨F, W, hw, hw'⟩ := isOpen_pi_iff.mp isOpen_interior x.val
    (mem_interior_iff_mem_nhds.mpr hv)
  refine ⟨F, fun y hy ↦ hsub (show y.val ∈ V from interior_subset (hw' ?_))⟩
  exact fun p hp ↦ (hy p hp).symm ▸ (hw p hp).2

/-- A subgroup of the product realizing all countable patterns is
pseudocompact. Indeed, unboundedness would be witnessed on countably many
coordinates. Take a cluster point there and use one extra finite test at
its lift to bound the continuous function. -/
theorem pseudocompact (H : AddSubgroup Cube)
    (h : ∀ D : Set Coord, D.Countable → ∀ q : Cube, ∃ y : H, ∀ p ∈ D, y.val p = q p) :
    PseudocompactSpace H := by
  classical
  constructor
  intro f
  suffices hb : ∃ b, ∀ x, |f x| ≤ b by
    obtain ⟨b, hb⟩ := hb
    exact ⟨⟨b, by rintro _ ⟨x, rfl⟩; exact (abs_le.mp (hb x)).2⟩,
      ⟨-b, by rintro _ ⟨x, rfl⟩; exact (abs_le.mp (hb x)).1⟩⟩
  by_contra! hn
  choose x hx using fun n : ℕ ↦ hn n
  choose F hf using fun n ↦ cylinder (x n)
    ((isOpen_lt continuous_const f.continuous.abs).mem_nhds (hx n))
  let D : Set Coord := ⋃ n, ↑(F n)
  have hd : D.Countable := countable_iUnion fun n ↦ (F n).countable_toSet
  have := hd.to_subtype
  let z (n : ℕ) (p : D) := (x n).val p.val
  obtain ⟨w, φ, hφ, hw⟩ := CompactSpace.tendsto_subseq z
  obtain ⟨y, hy⟩ := h D hd (fun p ↦ if hp : p ∈ D then w ⟨p, hp⟩ else 0)
  let b := |f y| + 1
  obtain ⟨E, he⟩ := cylinder y ((isOpen_lt f.continuous.abs continuous_const).mem_nhds
    (show |f y| < b from lt_add_one _))
  have ht : ∀ᶠ n in atTop, ∀ p ∈ E, p ∈ D → (x (φ n)).val p = y.val p := by
    refine (eventually_all_finite E.finite_toSet).mpr fun p _ ↦ ?_
    by_cases hp : p ∈ D
    · have ht' := tendsto_pi_nhds.mp hw ⟨p, hp⟩
      filter_upwards [ht'.eventually ((isOpen_discrete {w ⟨p, hp⟩}).mem_nhds
        (mem_singleton _))] with n hn'
      intro _
      rw [hy p hp, dite_eq_left hp]
      exact hn'
    · exact Eventually.of_forall fun _ hx ↦ (hp hx).elim
  obtain ⟨n, hn', hbn⟩ := (ht.and (hφ.tendsto_atTop.eventually
    (tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop b)))).exists
  obtain ⟨t, hte⟩ := h (D ∪ ↑E) (hd.union E.countable_toSet)
    fun p ↦ if p ∈ D then (x (φ n)).val p else y.val p
  have h1 : (φ n : ℝ) < |f t| := by
    apply hf (φ n) t
    intro p hp
    have hpd : p ∈ D := mem_iUnion.mpr ⟨φ n, hp⟩
    rw [hte p (.inl hpd), ite_eq_left hpd]
  have h2 : |f t| < b := by
    apply he t
    intro p hp
    rw [hte p (.inr hp)]
    split
    · exact hn' p hp ‹_›
    · rfl
  exact hbn.not_gt (h1.trans h2)

/-- It suffices to realize every family of words adherent at zero. -/
theorem frechet (h : ∀ B, Adherent R A s B → Realized R A s B) :
    FrechetUrysohnSpace (group R A s) := by
  refine ⟨fun C x hx ↦ ?_⟩
  let B := {v : Word | ∃ y ∈ C, read R A s v = y.val - x.val}
  have ha : Adherent R A s B := by
    intro F
    have hu : {y : group R A s | ∀ p ∈ F, y.val p = x.val p} ∈ 𝓝 x := by
      refine (eventually_all_finite F.finite_toSet).mpr fun p _ ↦ ?_
      exact ((continuous_apply p).comp continuous_subtypeVal).continuousAt
        ((isOpen_discrete {x.val p}).mem_nhds (mem_singleton _))
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp hx _ hu
    obtain ⟨v, hv⟩ := (y - x).property
    change read R A s v = y.val - x.val at hv
    refine ⟨v, ⟨y, hy', hv⟩, fun p hp ↦ ?_⟩
    rw [hv, Pi.sub_apply, hy p hp, sub_self]
  obtain ⟨u, hu, hl⟩ := h B ha
  choose y hy he using hu
  refine ⟨y, hy, tendsto_subtype_rng.mpr ?_⟩
  have ht := hl.add (tendsto_const_nhds (x := x.val))
  rw [zero_add] at ht
  exact ht.congr' (Eventually.of_forall fun n ↦ by
    change read R A s (u n) + x.val = (y n).val
    rw [he n, sub_add_cancel])

end TopologyByExample.OpenProblems.Resolved.PairedCubes
