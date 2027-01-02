/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Finite
public import TopologyByExample.Theorems.Transversal.Paths.Intersection
import TopologyByExample.Theorems.Transversal.Coordinates
import all TopologyByExample.Theorems.Transversal.Paths.Basic
import all TopologyByExample.Theorems.TinyBundle002
import all TopologyByExample.Theorems.TinyBundle051

/-!
# Encoding cone tests in the countable power

The path of all ones is forbidden in the second space. By mapping
the grid to prefixes of this path, one copy of the second space
can test avoidance of any given path. Countably many copies suffice
to test all paths of finite support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics

open ScaleSets

variable {f : BoundingIndex → ℕ → ℕ}

private theorem forbidden (hf : Scale f) :
    (fun _ ↦ true) ∉ ScaleSets.finiteSupport ∪ range (code f) := by
  rintro (h | ⟨i, hi⟩)
  · exact (infinite_univ (α := ℕ)) ((show (ScaleSets.support (fun _ ↦ true)).Finite
      from h).subset (fun _ _ ↦ rfl))
  have hz : 0 ∈ ScaleSets.support (code f i) := by rw [hi]; exact rfl
  rw [code, support_rangeCode] at hz
  obtain ⟨n, hn⟩ := hz
  exact ((hf.pos i).trans_le ((hf.strict i).monotone (Nat.zero_le n))).ne' hn

private theorem missing (z : Path) (d : D) : ∃ k, d ∉ cone z k :=
  ⟨d.1.1 + 1, fun h ↦ Nat.not_succ_le_self _ h.1⟩

open Classical in
private noncomputable def depth (z : Path) (d : D) := Nat.find (missing z d)

private theorem depth_iff {z : Path} {d : D} {k : ℕ} : k < depth z d ↔ d ∈ cone z k := by
  classical
  refine ⟨fun h ↦ not_not.mp (Nat.find_min (missing z d) h), fun h ↦ ?_⟩
  exact lt_of_not_ge fun he ↦ Nat.find_spec (missing z d) (cone_anti z he h)

private noncomputable def entry (u : D → ℕ) (j : Option ↥ScaleSets.finiteSupport) (d : D) :
    D :=
  match j with
  | none => d
  | some z => (word (fun _ ↦ true) (depth z d), u d)

private theorem entry_injective {u : D → ℕ} (hu : Injective u)
    (j : Option ↥ScaleSets.finiteSupport) : Injective (entry u j) := by
  cases j with
  | none => exact injective_id
  | some z => exact fun _ _ h ↦ hu (congrArg Prod.snd h)

private theorem entry_iff (hf : Scale f) (u : D → ℕ) (z : ↥ScaleSets.finiteSupport)
    (A : Set D) : Bounded f (entry u (some z) '' A) ↔ ∃ k, Disjoint A (cone z k) := by
  constructor
  · intro h
    obtain ⟨k, hk⟩ := h.1 _ (forbidden hf)
    refine ⟨k, disjoint_left.mpr fun d hd he ↦ ?_⟩
    exact disjoint_left.mp hk (mem_image_of_mem _ hd)
      (word_mem _ k (depth z d) (u d) (depth_iff.mpr he).le)
  rintro ⟨k, hk⟩
  have h (w : Path) : Disjoint (entry u (some z) '' A) (cone w (k + 1)) := by
    apply disjoint_left.mpr
    rintro _ ⟨d, hd, rfl⟩ he
    exact disjoint_left.mp hk hd (depth_iff.mp he.1)
  exact ⟨fun w _ ↦ ⟨_, h w⟩, fun i ↦ ⟨k + 1, fun _ hd he ↦
    (disjoint_left.mp (h _) hd he).elim⟩⟩

/-- The countable power of the second space fails the partial dichotomy
at the constant origin. -/
theorem countable_obstruction (hf : Scale f) :
    ¬@PartialAt (ℕ → D) (power f ℕ) (fun _ ↦ origin) := by
  let := second f
  have : Countable ↥ScaleSets.finiteSupport := countable_finiteSupport.to_subtype
  obtain ⟨u, hu⟩ := Countable.exists_injective_nat D
  obtain ⟨g, hg⟩ := exists_surjective_nat (Option ↥ScaleSets.finiteSupport)
  let e (i : ℕ) := entry u (g i)
  have he (i) : Injective (e i) := entry_injective hu _
  let p (d : D) (i : ℕ) := e i d
  have hp : Injective p := fun _ _ h ↦ he 0 (congrFun h 0)
  apply obstruction (x := fun _ : ℕ ↦ origin) hf hp
  intro A
  rw [show p = (fun d i ↦ e i d) from rfl, converges_coordinates _ he]
  constructor
  · intro h
    have hb (j) : Bounded f (entry u j '' A) := by
      obtain ⟨i, rfl⟩ := hg j
      exact second_iff.mp (h i)
    refine ⟨fun z hz ↦ (entry_iff hf u ⟨z, hz⟩ A).mp (hb _), ?_⟩
    simpa only [show entry u none = id from rfl, image_id] using hb none
  rintro ⟨hc, hb⟩ i
  apply second_iff.mpr
  unfold e
  cases g i with
  | none => rwa [show entry u none = id from rfl, image_id]
  | some z => exact (entry_iff hf u z A).mpr (hc _ z.property)

end TopologyByExample.Alpha.Transversal.Paths
