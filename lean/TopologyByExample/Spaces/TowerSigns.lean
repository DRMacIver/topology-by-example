/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TowerLocal
import all TopologyByExample.Spaces.TowerLocal
public import TopologyByExample.Theorems.CoherentLimits

/-!
# Coherence and the infinite branches of the circle tower

Two limits on the same level coincide, and each limit specializes to a
limit on every later level. This gives coherence. A full branch, however,
is an irreducible closed set with no generic point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CircleTower

/-- Open initial segments force specializations to move forwards. -/
theorem spec_index {x y : Space} (h : x ⤳ y) : x.index ≤ y.index := by
  have ho : IsOpen {z : Space | z.index ≤ y.index} := by
    constructor
    · intro i
      by_cases hi : i ≤ y.index <;> simp [preimage, hi]
    · intro i a
      change i + 1 ≤ y.index → i ≤ y.index
      omega
  exact h.mem_open ho (le_refl y.index)

/-- The points on a coherent branch specialize in increasing order of levels. -/
theorem along {f : ℤ → Circle} (hf : ∀ k : ℤ, f (k + 1) = f k ^ 2)
    {i j : ℤ} (h : i ≤ j) : level i (f i) ⤳ level j (f j) := by
  obtain ⟨n, rfl⟩ : ∃ n : ℕ, j = i + n := ⟨(j - i).toNat, by omega⟩
  clear h
  induction n with
  | zero => simpa only [Nat.cast_zero, add_zero] using (specializes_rfl (x := level i (f i)))
  | succ n ih =>
    rw [Nat.cast_succ, ← add_assoc, hf]
    exact ih.trans (specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.2 _ _ hx)

/-- Every point specializes to a point on each later circle. -/
theorem forward (x : Space) {j : ℤ} (h : x.index ≤ j) : ∃ y : Circle, x ⤳ level j y := by
  obtain ⟨f, he, hf⟩ := rotations x.index 1 x.point
  rw [mul_one] at he
  have hs := along hf h
  rw [he] at hs
  exact ⟨_, hs⟩

private theorem sat_disjoint (i : ℤ) {U V : Set Circle} (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) : Disjoint (sat i U) (sat i V) := by
  rw [sat_eq i hu, sat_eq i hv]
  apply disjoint_left.mpr
  rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩ ⟨_, ⟨y, hy, rfl⟩, he⟩
  have h : y = x := Subtype.ext ((translate i).injective he)
  subst y
  exact disjoint_left.mp hd hx hy

private theorem unique_level {f : Filter Space} [f.NeBot] {i : ℤ} {x y : Circle}
    (hx : f ≤ 𝓝 (level i x)) (hy : f ≤ 𝓝 (level i y)) : x = y := by
  by_contra h
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := t2_separation h
  obtain ⟨z, hz, hz'⟩ := Filter.nonempty_of_mem (inter_mem
    (hx (sat_nhds i (hu.mem_nhds hxu))) (hy (sat_nhds i (hv.mem_nhds hyv))))
  exact disjoint_left.mp (sat_disjoint i hu hv hd) hz hz'

private theorem compare_limits {f : Filter Space} [f.NeBot] {x y : Space}
    (hx : f ≤ 𝓝 x) (hy : f ≤ 𝓝 y) (h : x.index ≤ y.index) : x ⤳ y := by
  obtain ⟨p, hp⟩ := forward x h
  have he : p = y.point := unique_level (hx.trans hp.nhds_le_nhds) hy
  rw [he] at hp
  exact hp

/-- Of two ultrafilter limits, the earlier one is a common generalization. -/
theorem coherent : CoherentSpace Space := by
  apply DirectedUltrafilterLimits.coherentSpace
  intro f x y hx hy
  rcases le_total x.index y.index with h | h
  · exact ⟨x, hx, specLE_iff_specializes.mpr specializes_rfl,
      specLE_iff_specializes.mpr (compare_limits hx hy h)⟩
  · exact ⟨y, hy, specLE_iff_specializes.mpr (compare_limits hy hx h),
      specLE_iff_specializes.mpr specializes_rfl⟩

private def branch : Set Space := {z | z.point = 1}

private theorem branch_closed : IsClosed branch := by
  apply isOpen_compl_iff.mp
  constructor
  · intro i
    exact (isClosed_singleton (x := (1 : Circle))).isOpen_compl
  · intro i a
    change a ^ 2 ≠ 1 → a ≠ 1
    exact fun h ha ↦ h (by rw [ha, one_pow])

private theorem branch_irreducible : IsIrreducible branch := by
  refine ⟨⟨level 0 1, rfl⟩, ?_⟩
  rintro U V hu hv ⟨⟨i, a⟩, ha, hx⟩ ⟨⟨j, b⟩, hb, hy⟩
  change a = 1 at ha
  change b = 1 at hb
  subst a b
  have h : ∀ _k : ℤ, (1 : Circle) = 1 ^ 2 := fun _ ↦ (one_pow _).symm
  refine ⟨level (min i j) 1, rfl, ?_, ?_⟩
  · exact (along (f := fun _ ↦ 1) h (min_le_left i j)).mem_open hu hx
  · exact (along (f := fun _ ↦ 1) h (min_le_right i j)).mem_open hv hy

/-- No point can specialize to every point on the constant branch. -/
theorem not_quasiSober : ¬QuasiSober Space := by
  intro h
  obtain ⟨x, hx⟩ := QuasiSober.sober branch_irreducible branch_closed
  have he := spec_index (hx.specializes (show level (x.index - 1) 1 ∈ branch from rfl))
  change x.index ≤ x.index - 1 at he
  omega

/-- A locally compact well-filtered space would be quasi-sober. -/
theorem not_wellFiltered : ¬WellFilteredSpace Space := by
  intro h
  have := locallyCompact
  exact not_quasiSober quasiSober_of_wellFiltered_of_locallyCompact

end TopologyByExample.CircleTower
