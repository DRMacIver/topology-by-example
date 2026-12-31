/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupCharacter
public import TopologyByExample.Spaces.AlphaTwoGroupRefine

/-!
# Responding to sets and arrays

At each stage every old character vanishes cofinitely on every
old protected set. Three successive extensions target one set for a
negative test, the same set for a Fréchet sequence and an arbitrary
array for an above-diagonal selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.RamseyGroup

/-- The commitments recorded so far, fewer than 𝔭 of each kind. -/
structure Stage where
  /-- Sets that must converge cofinitely to zero. -/
  sets : Set (Set V)
  /-- The continuous characters required so far. -/
  chars : Set C
  small_sets : Small sets
  small_chars : Small chars
  rows : ∀ n, row n ∈ sets
  coords : ∀ t, coord t ∈ chars
  good : Good sets
  respect : ∀ c ∈ chars, ∀ P ∈ sets, Null c P

namespace Stage

instance : Preorder Stage where
  le s t := s.sets ⊆ t.sets ∧ s.chars ⊆ t.chars
  le_refl _ := ⟨Subset.rfl, Subset.rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, h.2.trans k.2⟩

/-- The initial commitments. -/
def seed : Stage where
  sets := range row
  chars := range coord
  small_sets := .of_countable (countable_range _)
  small_chars := .of_countable (countable_range _)
  rows := mem_range_self
  coords := mem_range_self
  good := good_rows
  respect := by
    rintro _ ⟨t, rfl⟩ _ ⟨n, rfl⟩
    exact coord_null_row t n

variable (s : Stage)

private theorem block {T : Set V} (ht : ¬Controlled s.sets T) :
    ∃ t ≥ s, ∃ c ∈ t.chars, ¬Null c T := by
  obtain ⟨c, hc, he⟩ := prevent s.small_sets
    (fun P hp i ↦ s.respect _ (s.coords i) P hp) ht
  let t : Stage := { s with
    chars := insert c s.chars
    small_chars := s.small_chars.insert c
    coords := fun i ↦ mem_insert_of_mem _ (s.coords i)
    respect := by
      rintro d (rfl | hd)
      · exact hc
      exact s.respect _ hd }
  exact ⟨t, ⟨Subset.rfl, subset_insert _ _⟩, c, mem_insert _ _, he⟩

private theorem protect (P : Set V) (hg : Good (insert P s.sets))
    (h : ∀ c ∈ s.chars, Null c P) : ∃ t ≥ s, P ∈ t.sets := by
  let t : Stage := { s with
    sets := insert P s.sets
    small_sets := s.small_sets.insert P
    rows := fun n ↦ mem_insert_of_mem _ (s.rows n)
    good := hg
    respect := by
      rintro c hc Q (rfl | hq)
      · exact h c hc
      exact s.respect c hc Q hq }
  exact ⟨t, ⟨subset_insert _ _, Subset.rfl⟩, mem_insert _ _⟩

/-- The set is either blocked or misses some row. -/
def Tested (T : Set V) : Prop :=
  (∀ c ∈ s.chars, Null c T) → ∃ n, Disjoint T (row n)

/-- A set in whose closure zero persists gets a protected sequence. -/
def Sequence (T : Set V) : Prop :=
  Adherent s.chars T → ∃ v : ℕ → V, (∀ i, v i ∈ T) ∧ range v ∈ s.sets ∧
    ∀ t, ∀ᶠ i in atTop, coord t (v i) = 0

/-- An array whose rows persistently converge gets a protected triangle
that is coordinatewise null by columns. -/
def Array (x : ℕ → ℕ → V) : Prop :=
  (∀ c ∈ s.chars, ∀ i, ∀ᶠ j in atTop, c (x i j) = 0) →
    ∃ M : Set ℕ, M.Infinite ∧ triangle x M ∈ s.sets ∧ ∀ t, ByColumn x M (coord t)

private theorem check_set (T : Set V) : ∃ t ≥ s, t.Tested T := by
  by_cases h : Controlled s.sets T
  · exact ⟨s, le_rfl, fun _ ↦ (s.good _ h).misses_row⟩
  obtain ⟨t, ht, c, hc, he⟩ := s.block h
  exact ⟨t, ht, fun h ↦ (he (h c hc)).elim⟩

private theorem choose_sequence (T : Set V) : ∃ t ≥ s, t.Sequence T := by
  by_cases h : Adherent s.chars T
  swap
  · exact ⟨s, le_rfl, fun he ↦ (h he).elim⟩
  obtain ⟨v, hv, hg, hn⟩ := fuse_sequence s.small_sets s.good s.small_chars s.coords h
  obtain ⟨t, ht, he⟩ := s.protect _ hg (fun c hc ↦ null_range (hn c hc))
  exact ⟨t, ht, fun _ ↦ ⟨v, hv, he, fun i ↦ hn _ (s.coords i)⟩⟩

private theorem choose_triangle (x : ℕ → ℕ → V) : ∃ t ≥ s, t.Array x := by
  by_cases h : ∀ c ∈ s.chars, ∀ i, ∀ᶠ j in atTop, c (x i j) = 0
  swap
  · exact ⟨s, le_rfl, fun he ↦ (h he).elim⟩
  by_cases hc : ∀ i, Controlled s.sets (range (x i))
  · obtain ⟨M, hm, hg, hn⟩ := fuse_triangle s.small_sets s.good s.small_chars s.coords h hc
    obtain ⟨t, ht, he⟩ := s.protect _ hg (fun c hc ↦ (hn c hc).null)
    exact ⟨t, ht, fun _ ↦ ⟨M, hm, he, fun i ↦ hn _ (s.coords i)⟩⟩
  obtain ⟨i, hi⟩ := not_forall.mp hc
  obtain ⟨t, ht, c, hc, he⟩ := s.block hi
  exact ⟨t, ht, fun hn ↦ (he (null_range (hn c hc i))).elim⟩

/-- Each stage settles all three requirements for its scheduled inputs. -/
theorem advance (T : Set V) (x : ℕ → ℕ → V) :
    ∃ t ≥ s, t.Tested T ∧ t.Sequence T ∧ t.Array x := by
  obtain ⟨u, hu, ht⟩ := s.check_set T
  obtain ⟨v, hv, hs⟩ := u.choose_sequence T
  obtain ⟨w, hw, ha⟩ := v.choose_triangle x
  refine ⟨w, hu.trans (hv.trans hw), fun h ↦ ht (fun c hc ↦ h c (hw.2 (hv.2 hc))), ?_, ha⟩
  intro h
  obtain ⟨f, hf, he, hn⟩ := hs fun S he ↦ h S (he.trans hw.2)
  exact ⟨f, hf, hw.1 he, hn⟩

end Stage

end TopologyByExample.Alpha.RamseyGroup
