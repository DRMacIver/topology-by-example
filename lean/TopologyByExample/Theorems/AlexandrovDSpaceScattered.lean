/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# Alexandrov $d$-spaces are scattered

Let `X` be an Alexandrov-discrete $d$-space. The specialisation preorder of `X` has no strictly
increasing sequence: the range of such a sequence is directed, so it has a least upper bound in
its closure; in an Alexandrov space the closure of a union is the union of the closures, so the
least upper bound lies below some term, hence below the next term too, a contradiction. Therefore
every nonempty subset `s` has a maximal element `m`, and the smallest open set containing `m`
meets `s` only in `m` (by `T₀`). So `m` is isolated in `s`, and no nonempty subset is preperfect.

Main result: `TopologyByExample.AlexandrovDSpace.scatteredSpace_of_alexandrov_dSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.AlexandrovDSpace

variable {X : Type*} [TopologicalSpace X]

/-- Terms of a sequence increasing for the specialisation preorder lie below later terms. -/
theorem specLE_add {x : ℕ → X} (hx : ∀ n, SpecLE (x n) (x (n + 1))) (m k : ℕ) :
    SpecLE (x m) (x (m + k)) := by
  induction k with
  | zero => exact specLE_refl _
  | succ k ih =>
    rw [specLE_iff_specializes] at ih ⊢
    exact (hx (m + k) |> specLE_iff_specializes.mp).trans ih

/-- An Alexandrov-discrete $d$-space has no sequence strictly increasing for the specialisation
preorder. -/
theorem not_strictMono_spec [AlexandrovDiscrete X] [TopologyByExample.DSpace X] (x : ℕ → X)
    (hx : ∀ n, SpecLE (x n) (x (n + 1))) (hx' : ∀ n, ¬ SpecLE (x (n + 1)) (x n)) : False := by
  have hdir : DirectedOn SpecLE (Set.range x) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    refine ⟨x (max i j), ⟨_, rfl⟩, ?_, ?_⟩
    · have := specLE_add hx i (max i j - i)
      rwa [show i + (max i j - i) = max i j by omega] at this
    · have := specLE_add hx j (max i j - j)
      rwa [show j + (max i j - j) = max i j by omega] at this
  obtain ⟨s, hs, hcl⟩ := TopologyByExample.DSpace.exists_lub_and_mem_closure (Set.range x)
    (Set.range_nonempty x) hdir
  rw [← Set.iUnion_singleton_eq_range, closure_iUnion, Set.mem_iUnion] at hcl
  obtain ⟨n, hn⟩ := hcl
  have h1 : SpecLE (x (n + 1)) s := hs.1 _ ⟨n + 1, rfl⟩
  have h2 : SpecLE s (x n) := hn
  rw [specLE_iff_specializes] at h1 h2
  exact hx' n (specLE_iff_specializes.mpr (h2.trans h1))

/-- In an Alexandrov-discrete $d$-space every nonempty set has a maximal element for the
specialisation preorder. -/
theorem exists_maximal [AlexandrovDiscrete X] [TopologyByExample.DSpace X] {s : Set X}
    (hs : s.Nonempty) : ∃ m ∈ s, ∀ y ∈ s, SpecLE m y → y = m := by
  have : T0Space X := TopologyByExample.DSpace.t0
  by_contra hcon
  push Not at hcon
  have step : ∀ a : s, ∃ b : s, SpecLE (a : X) b ∧ ¬ SpecLE (b : X) a := by
    intro a
    obtain ⟨y, hy, hay, hya⟩ := hcon a a.property
    refine ⟨⟨y, hy⟩, hay, fun h ↦ hya ?_⟩
    rw [specLE_iff_specializes] at hay h
    exact (h.antisymm hay).eq.symm
  choose f hf1 hf2 using step
  let x : ℕ → X := fun n ↦ (f^[n] ⟨hs.some, hs.some_mem⟩ : s)
  have he : ∀ n, x (n + 1) = f (f^[n] ⟨hs.some, hs.some_mem⟩) := fun n ↦ by
    simp only [x, Function.iterate_succ_apply']
  exact not_strictMono_spec x (fun n ↦ by rw [he]; exact hf1 _) (fun n ↦ by rw [he]; exact hf2 _)

/-- An Alexandrov-discrete $d$-space is scattered. -/
theorem scatteredSpace_of_alexandrov_dSpace [AlexandrovDiscrete X] [TopologyByExample.DSpace X] :
    TopologyByExample.ScatteredSpace X where
  eq_empty_of_preperfect s hs := by
    have : T0Space X := TopologyByExample.DSpace.t0
    by_contra hne
    obtain ⟨m, hm, hmax⟩ := exists_maximal (Set.ne_empty_iff_nonempty.mp hne)
    obtain ⟨y, ⟨hyU, hys⟩, hym⟩ := accPt_iff_nhds.mp (hs m hm) (nhdsKer {m})
      (isOpen_nhdsKer.mem_nhds (subset_nhdsKer rfl))
    exact hym (hmax y hys (specLE_iff_specializes.mpr (mem_nhdsKer_singleton.mp hyU)))

end TopologyByExample.AlexandrovDSpace
