/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarCores
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# The dense set of cofinite arrays

Finitely many changes to the all-one array suffice to meet every
nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable (p : Ultrafilter ℕ) (J : Type)

/-- Points with only finitely many zeros in the whole array. -/
def cofiniteArrays : Set (Power p J) :=
  {x | {d : J × ℕ | (x d.1).val d.2 ≠ true}.Finite}

/-- The full set of columns is a pseudointersection for every cofinite array. -/
theorem cofinite_thick {x : Power p J} (hx : x ∈ cofiniteArrays p J) :
    Thick univ x := by
  intro j
  have hf : {d : J × ℕ | (x d.1).val d.2 ≠ true}.Finite := hx
  exact (hf.image Prod.snd).subset fun k hk ↦ ⟨(j, k), hk.2, rfl⟩

variable [Countable J]

/-- The cofinite arrays form a countable set. -/
theorem countable_cofinite : (cofiniteArrays p J).Countable := by
  let E (x : cofiniteArrays p J) : Finset (J × ℕ) :=
    (show {d : J × ℕ | (x.val d.1).val d.2 ≠ true}.Finite from x.property).toFinset
  apply Injective.countable (f := E)
  intro x y h
  refine Subtype.ext (funext fun j ↦ Subtype.ext (funext fun k ↦ ?_))
  have he : (j,k) ∈ E x ↔ (j,k) ∈ E y := by rw [h]
  apply Bool.eq_iff_iff.mpr
  simpa [E] using he

/-- The cofinite arrays are dense. -/
theorem dense_cofinite : Dense (cofiniteArrays p J) := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨n, hn⟩ := box_inside hu hx
  let f (j : J) (k : ℕ) := if row j ≤ n ∧ k ≤ n then (x j).val k else true
  have hm (j) : ones (f j) ∈ p.toFilter := by
    apply mem_of_superset (show ones (x j).val ∈ p.toFilter from (x j).property)
    intro k hk
    change (x j).val k = true at hk
    simp [ones, f, hk]
  let y : Power p J := fun j ↦ ⟨f j, hm j⟩
  refine ⟨y, hn ?_, ?_⟩
  · exact fun j hj k hk ↦ by simp [y, f, hj, hk]
  · apply ((finite_rows (J := J) n).prod (finite_Iic n)).subset
    rintro ⟨j, k⟩ h
    change f j k ≠ true at h
    by_contra hne
    exact h (ite_eq_right hne)

end TopologyByExample.Canjar
