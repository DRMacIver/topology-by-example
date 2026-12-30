/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.Probe
public import TopologyByExample.Spaces.ClopenRefinementSchedule
public import TopologyByExample.Spaces.OmegaOne

/-!
# An independent family of tests with dense colours

The points are countable sets of ordinal markers carrying codes.
Above any countably many markers one can append a final marker reading
the desired colour and giving the required answers to the other tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open Cardinal hiding univ
open scoped Ordinal

/-- The membership coordinates in the initial space. -/
abbrev Marker := OmegaOne × Code

/-- The underlying set for the base of the graph. -/
abbrev Seed := Thin Marker

/-- The well-ordered indices of the additional tests. -/
abbrev Stage := ClopenRefinement.Index Seed

/-- Both the markers and their countable subsets have size at most continuum. -/
theorem seed_small : #Seed ≤ 𝔠 := by
  apply CompactTraceTests.countable_sets_le
  have ho : #OmegaOne ≤ 𝔠 := by
    change #((ω₁ : Ordinal.{0}).ToType) ≤ 𝔠
    rw [mk_toType, Ordinal.card_omega]
    exact aleph_one_le_continuum
  simp only [Marker, mk_prod, lift_id]
  exact (mul_le_mul' ho code_small).trans_eq continuum_mul_self

/-- Each scheduled stage has its own subset of the real line as query. -/
def query : Stage ↪ Set ℝ :=
  Classical.choice ((le_def _ _).mp (by
    rw [Stage, ClopenRefinement.mk_index, mk_set, mk_real]
    exact power_le_power_left two_ne_zero seed_small))

/-- From some marker on, every marker of the same or higher rank carries the code `c`. -/
def Last (x : Seed) (c : Code) :=
  ∃ i, (i,c) ∈ x.val ∧ ∀ y ∈ x.val, y.1 < i ∨ y.2 = c

private theorem unique_last {x : Seed} {a b : Code} (ha : Last x a) (hb : Last x b) :
    a = b := by
  obtain ⟨i,hi,ha⟩ := ha
  obtain ⟨j,hj,hb⟩ := hb
  exact (hb _ hi).elim (fun h ↦ ((ha _ hj).resolve_left (not_lt_of_ge h.le)).symm) id

open scoped Classical in
/-- Read the code carried by all markers from some rank on, if there is one. -/
def decode (x : Seed) : Code :=
  if h : ∃ c, Last x c then h.choose else (0,⟨∅,countable_empty⟩,⟨∅,countable_empty⟩)

private theorem decode_eq {x : Seed} {c : Code} (hc : Last x c) : decode x = c := by
  rw [decode, dite_eq_left (show ∃ c, Last x c from ⟨c,hc⟩)]
  exact unique_last (Exists.choose_spec _) hc

open scoped Classical in
/-- Initial tests separate the points. -/
def initial (m : Marker) (x : Seed) : Bool := decide (m ∈ x.val)

/-- The test at a scheduled stage before imposing any topological requirements. -/
def raw (j : Stage) (x : Seed) : Bool := read (decode x) (query j)

/-- The colour of a point is the first entry of its decoded label. -/
def colour (x : Seed) : unitInterval := (decode x).1

/-- Membership coordinates distinguish any two points. -/
theorem initial_injective : Injective (fun x : Seed ↦ fun m ↦ initial m x) := by
  intro x y h
  refine Subtype.ext (Set.ext fun m ↦ ?_)
  simpa [initial] using congrFun h m

/-- Simultaneous countable prescriptions on initial and raw coordinates
are realized in every colour. -/
theorem independent {F : Set Marker} {G : Set Stage} (hf : F.Countable) (hg : G.Countable)
    (a : Marker → Bool) (b : Stage → Bool) (t : unitInterval) :
    ∃ x : Seed, colour x = t ∧ (∀ m ∈ F, initial m x = a m) ∧ ∀ j ∈ G, raw j x = b j := by
  obtain ⟨c,hc,hb⟩ := code_exists query hg b t
  obtain ⟨d,hd⟩ := OmegaOne.bddAbove_of_countable (hf.image Prod.fst)
  obtain ⟨i,hi⟩ := exists_gt d
  have hlt (m : Marker) (hm : m ∈ F) : m.1 < i :=
    lt_of_le_of_lt (hd (mem_image_of_mem Prod.fst hm)) hi
  let x : Seed := ⟨insert (i,c) {m ∈ F | a m = true},
    (hf.mono (show {m ∈ F | a m = true} ⊆ F from fun _ h ↦ h.1)).insert _⟩
  have hx : decode x = c := by
    refine decode_eq ⟨i,mem_insert _ _,?_⟩
    rintro y (rfl | hy)
    · exact Or.inr rfl
    exact Or.inl (hlt y hy.1)
  refine ⟨x,by rw [colour,hx,hc],fun m hm ↦ ?_,fun j hj ↦ ?_⟩
  · have hn : m ≠ (i,c) := fun h ↦ (hlt m hm).ne (congrArg Prod.fst h)
    simp [initial,x,hn,hm]
  rw [raw, hx, hb j hj]

end TopologyByExample.ColourGraph
