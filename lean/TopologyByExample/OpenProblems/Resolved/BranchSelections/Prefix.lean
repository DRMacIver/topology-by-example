/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchSelections.Select
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005

/-!
# A family space for recording sequences of tests

A branch is approached by the codes of its finite prefixes. Reading any
particular entry of a word, including whether that entry is present, is
locally constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchSelections

open RecentProgress3Part2 Sum


namespace Prefix

open TopologyByExample.PsiSpace

/-- Code a finite word by a natural number. -/
def code : List ℕ ≃ ℕ := Denumerable.eqv _

/-- The word recording the first `n` entries. -/
def words (f : ℕ → ℕ) (n : ℕ) : List ℕ := (List.range n).map f

@[simp] theorem length_words (f : ℕ → ℕ) (n : ℕ) : (words f n).length = n := by
  simp [words]

theorem entry {f : ℕ → ℕ} {n i : ℕ} (hi : i < n) :
    (words f n)[i]? = some (f i) := by simp [words, List.getElem?_range hi]

/-- The set of codes along an infinite branch. -/
def trace (f : ℕ → ℕ) : Set ℕ := range fun n => code (words f n)

theorem trace_infinite (f : ℕ → ℕ) : (trace f).Infinite := by
  refine infinite_range_of_injective ?_
  intro i j hij
  simpa using congrArg List.length (code.injective hij)

/-- The spaces are made from the branches in `S`. -/
abbrev Tree (S : Set (ℕ → ℕ)) := PsiSpace (trace '' S)

theorem trace_injective : Injective trace := by
  intro f g he
  funext n
  obtain ⟨k, hk⟩ := show code (words f (n+1)) ∈ trace g from he ▸ mem_range_self _
  have ek : k = n+1 := by simpa using congrArg List.length (code.injective hk)
  subst k
  have ha := congrArg (fun w : List ℕ => w[n]?) (code.injective hk)
  simpa only [entry (Nat.lt_succ_self _), Option.some.injEq] using ha.symm

variable {S : Set (ℕ → ℕ)}

/-- The point at the end of a branch. -/
def tip (s : S) : Tree S := point ⟨trace s.val, mem_image_of_mem _ s.property⟩

theorem cases_tree (z : Tree S) : (∃ n, z = nat n) ∨ ∃ s, z = tip s := by
  rcases z with n | ⟨_, f, hf, rfl⟩
  · exact Or.inl ⟨n, rfl⟩
  · exact Or.inr ⟨⟨f, hf⟩, rfl⟩

theorem tip_injective : Injective (tip (S := S)) :=
  fun _ _ h => Subtype.ext (trace_injective (congrArg Subtype.val (point.inj h)))

theorem tail (s : S) {P : Tree S → Prop} (h : P (tip s))
    (hs : ∀ᶠ n in atTop, P (nat (code (words s.val n)))) :
    ∀ᶠ z in 𝓝 (tip s), P z := by
  obtain ⟨m, hm⟩ := eventually_atTop.mp hs
  let K := (finite_Iio m).image fun n => code (words s.val n)
  apply mem_nhds_point_iff.mpr
  refine ⟨K.toFinset, ?_⟩
  rintro (a | b) hz
  · obtain ⟨⟨k, rfl⟩, hk⟩ := inl_mem_basic_iff.mp hz
    exact hm k (le_of_not_gt fun h => hk (K.mem_toFinset.mpr ⟨k, h, rfl⟩))
  · rw [inr_mem_basic_iff.mp hz]
    exact h

/-- The entry observed at coordinate `n` of a finite or infinite word. -/
def read : Tree S → ℕ → Option ℕ
  | .nat k, n => (code.symm k)[n]?
  | .point a, n => some (a.property.choose n)

@[simp] theorem read_tip (s : S) (n : ℕ) : read (tip s) n = some (s.val n) := by
  let a : trace '' S := ⟨trace s.val, mem_image_of_mem _ s.property⟩
  change some (a.property.choose n) = _
  rw [show a.property.choose = s.val from trace_injective a.property.choose_spec.2]

theorem stable (z : Tree S) (n : ℕ) : ∀ᶠ w in 𝓝 z, read w n = read z n := by
  rcases cases_tree z with ⟨m, rfl⟩ | ⟨s, rfl⟩
  · filter_upwards [(isOpen_singleton_nat m).mem_nhds rfl] with u hu
    rw [mem_singleton_iff.mp hu]
  refine tail s rfl ?_
  filter_upwards [eventually_gt_atTop n] with k hk
  rw [read_tip, read, Equiv.symm_apply_apply, entry hk]

theorem distinguishes : Injective (read (S := S)) := by
  have mixed (m : ℕ) (s : S) : read (S := S) (nat m) ≠ read (tip s) := by
    intro h
    have h' := congrFun h (code.symm m).length
    rw [read_tip, read, List.getElem?_eq_none le_rfl] at h'
    contradiction
  intro x y h
  rcases cases_tree x with ⟨k, rfl⟩ | ⟨s, rfl⟩ <;>
    rcases cases_tree y with ⟨m, rfl⟩ | ⟨t, rfl⟩
  · exact congrArg nat (code.symm.injective (List.ext_getElem? (fun n => congrFun h n)))
  · exact (mixed k t h).elim
  · exact (mixed m s h.symm).elim
  · have he : s.val = t.val := by
      funext n
      simpa using congrFun h n
    exact congrArg tip (Subtype.ext he)

/-- The prefix space is Hausdorff by its locally constant readings. -/
theorem hausdorff (S : Set (ℕ → ℕ)) : T2Space (Tree S) := by
  constructor
  intro x y hxy
  obtain ⟨i, hi⟩ := Function.ne_iff.mp (distinguishes.ne hxy)
  obtain ⟨U, hu, hU, hx⟩ := mem_nhds_iff.mp (stable x i)
  obtain ⟨V, hv, hV, hy⟩ := mem_nhds_iff.mp (stable y i)
  exact ⟨U, V, hU, hV, hx, hy, disjoint_left.mpr fun z h1 h2 =>
    hi ((show read z i = read x i from hu h1).symm.trans (hv h2))⟩

/-- The finite words are countable and dense. -/
theorem separable (S : Set (ℕ → ℕ)) : TopologicalSpace.SeparableSpace (Tree S) := by
  apply PsiSpace.separableSpace
  rintro _ ⟨f, -, rfl⟩
  exact trace_infinite _

end Prefix

end TopologyByExample.OpenProblems.Resolved.BranchSelections
