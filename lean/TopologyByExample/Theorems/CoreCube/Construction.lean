/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Inseparable
public import Mathlib.Data.Set.Countable

/-!
# Attaching labelled rows and two spaces to a dense base

A row has a spine indexed by the naturals and a single terminal point.
Its point of bifurcation encodes the entire row index. At active base points
neighbourhoods include all sufficiently late rows. Whether this requirement
is locally uniform controls the π-character.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

/-- Parameters of the row construction. -/
structure Design where
  /-- The base. -/
  B : Type
  /-- Topology on the base. -/
  top : TopologicalSpace B
  /-- Points carrying rows. -/
  D : Set B
  /-- The set of sites is countable. -/
  count : D.Countable
  /-- Sites where the tails are compulsory. -/
  active : Set D
  /-- Whether to require locally uniform cutoffs. -/
  uniform : Bool
  /-- Distinct branch heights. -/
  code : D × ℕ ↪ ℕ
  /-- Site of the first attachment. -/
  p : D
  /-- Site of the second attachment. -/
  q : D

attribute [instance] Design.top

/-- The pair of site and row number. -/
abbrev Design.Index (A : Design) := A.D × ℕ

instance (A : Design) : Countable A.D := A.count.to_subtype

/-- The relation on one row, with the extra point denoted by `none`. -/
def Below (k : ℕ) : Option ℕ → Option ℕ → Prop
  | some i, some j => i ≤ j
  | some i, none => i ≤ k
  | none, some _ => False
  | none, none => True

theorem Below.refl {k : ℕ} (i : Option ℕ) : Below k i i := by
  cases i <;> simp [Below]

theorem Below.trans {k : ℕ} {i j l : Option ℕ}
    (h : Below k i j) (g : Below k j l) : Below k i l := by
  cases i <;> cases j <;> cases l <;> simp_all [Below] <;> omega

/-- The base, rows, and two attached spaces. -/
inductive Space (A : Design) (S T : Type)
  | base : A.B → Space A S T
  | row : A.Index → Option ℕ → Space A S T
  | left : S → Space A S T
  | right : T → Space A S T

namespace Space

variable {A : Design} {S T : Type}

/-- Project every attached point to its site. -/
def foot : Space A S T → A.B
  | base b => b
  | row r _ => r.1.val
  | left _ => A.p.val
  | right _ => A.q.val

/-- For pointwise cutoffs the neighbourhood `V` can be the entire base. -/
def Tails (U : Set (Space A S T)) : Prop :=
  ∀ b, base b ∈ U → ∃ V : Set A.B, IsOpen V ∧ b ∈ V ∧
    ∃ n : ℕ, ∀ d ∈ A.active, d.val ∈ V → (A.uniform = true ∨ d.val = b) →
      ∀ j ≥ n, ∀ i, row (d, j) i ∈ U

variable [TopologicalSpace S] [TopologicalSpace T]

/-- Neighbourhood conditions for the row construction. -/
structure Opens (U : Set (Space A S T)) : Prop where
  /-- The trace on the base is open. -/
  trace : IsOpen (base ⁻¹' U)
  /-- The first attachment has open trace. -/
  first : IsOpen (left ⁻¹' U)
  /-- The second attachment has open trace. -/
  second : IsOpen (right ⁻¹' U)
  /-- Every point requires its site. -/
  site : ∀ x ∈ U, base (foot x) ∈ U
  /-- Every row trace is an initial set. -/
  lower : ∀ r i j, Below (A.code r) i j → row r j ∈ U → row r i ∈ U
  /-- Required tails at the active sites. -/
  tails : Tails U

instance : TopologicalSpace (Space A S T) where
  IsOpen := Opens
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, isOpen_univ, fun _ _ ↦ trivial,
    fun _ _ _ _ _ ↦ trivial, fun _ _ ↦
      ⟨univ, isOpen_univ, trivial, 0, fun _ _ _ _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V h g := by
    refine ⟨h.trace.inter g.trace, h.first.inter g.first, h.second.inter g.second,
      fun x hx ↦ ⟨h.site x hx.1, g.site x hx.2⟩,
      fun r i j hij hx ↦ ⟨h.lower r i j hij hx.1, g.lower r i j hij hx.2⟩, ?_⟩
    rintro b ⟨hb, hb'⟩
    obtain ⟨W, hw, hbw, n, hn⟩ := h.tails b hb
    obtain ⟨Z, hz, hbz, m, hm⟩ := g.tails b hb'
    exact ⟨W ∩ Z, hw.inter hz, ⟨hbw, hbz⟩, max n m, fun d hd hdz hu j hj i ↦
      ⟨hn d hd hdz.1 hu j (le_of_max_le_left hj) i,
       hm d hd hdz.2 hu j (le_of_max_le_right hj) i⟩⟩
  isOpen_sUnion F h := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).trace
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).first
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).second
    · rintro x ⟨U, hU, hx⟩
      exact ⟨U, hU, (h U hU).site x hx⟩
    · rintro r i j hij ⟨U, hU, hx⟩
      exact ⟨U, hU, (h U hU).lower r i j hij hx⟩
    · rintro b ⟨U, hU, hb⟩
      obtain ⟨V, hv, hbv, n, hn⟩ := (h U hU).tails b hb
      exact ⟨V, hv, hbv, n, fun d hd hV hu j hj i ↦ ⟨U, hU, hn d hd hV hu j hj i⟩⟩

theorem open_iff {U : Set (Space A S T)} : IsOpen U ↔ Opens U := Iff.rfl

end Space

end TopologyByExample.CoreCube
