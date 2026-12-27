/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Chart

/-!
# The countable support of a regular open hull

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups

variable {X : Type} [TopologicalSpace X] {d : ℕ → Coordinate → X} {D : Set (Set X)}

/-- The open hull encoded by a set of indices in the dense sequence. -/
@[expose] def hull (d : ℕ → Coordinate → X) (a : Set ℕ) := interior (closure (d '' a))

theorem hull_support (hd : DenseRange d) (a : Set ℕ) :
    ∃ J : Set Coordinate, J.Countable ∧ ∀ x y : Coordinate → X, EqOn x y J →
      (x ∈ hull d a ↔ y ∈ hull d a) := by
  by_cases he : (hull d a).Nonempty
  · by_cases hc : (closure (hull d a))ᶜ.Nonempty
    · let C : Cut Coordinate X := ⟨(hull d a, (closure (hull d a))ᶜ),
        by simp [hull], rfl, he, hc⟩
      exact ⟨_, C.essential_countable hd, fun _ _ h ↦
        ⟨fun hx ↦ C.left_mem hx h, fun hy ↦ C.left_mem hy h.symm⟩⟩
    · have hall : closure (hull d a) = Set.univ := by
        apply compl_injective
        rw [compl_univ, not_nonempty_iff_eq_empty.mp hc]
      have h : hull d a = Set.univ := by
        simpa [hull] using congrArg interior hall
      exact ⟨∅, countable_empty, by simp [h]⟩
  · exact ⟨∅, countable_empty, by simp [not_nonempty_iff_eq_empty.mp he]⟩

variable {G : Set (Coordinate → X)} {e : ℕ → G} {g : G → X}

/-- The trace of an open preimage on the seed determines a larger open
set in the product. At every point of the subgroup in this hull the value
still belongs to the closure of the original open set. -/
theorem hull_image (hd : DenseRange d) (he : ∀ n, (e n).val = d n)
    (hg : Continuous g) {U : Set X} (hu : IsOpen U) (x : G) :
    (g x ∈ U → x.val ∈ hull d {n | g (e n) ∈ U}) ∧
    (x.val ∈ hull d {n | g (e n) ∈ U} → g x ∈ closure U) := by
  obtain ⟨V, hv, heq⟩ := isOpen_induced_iff.mp (hu.preimage hg)
  have hh (y : G) : y.val ∈ V ↔ g y ∈ U := Set.ext_iff.mp heq y
  constructor
  · intro hx
    refine mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset
      (hv.mem_nhds ((hh x).mpr hx)) fun y hy ↦ ?_)
    rw [mem_closure_iff]
    intro W hw hyw
    obtain ⟨n, hn, hn'⟩ := hd.exists_mem_open (hv.inter hw) ⟨_, hy, hyw⟩
    exact ⟨_, hn', n, (hh _).mp (by rwa [he]), rfl⟩
  · intro hx
    rw [mem_closure_iff]
    intro W hw hy
    obtain ⟨T, ht, ht'⟩ := isOpen_induced_iff.mp (hw.preimage hg)
    have hT (y : G) : y.val ∈ T ↔ g y ∈ W := Set.ext_iff.mp ht' y
    obtain ⟨_, hn, n, hn', rfl⟩ := mem_closure_iff.mp (interior_subset hx) T ht ((hT x).mpr hy)
    exact ⟨_, (hT (e n)).mp (by rwa [he]), hn'⟩

end TopologyByExample.BooleanLipham
