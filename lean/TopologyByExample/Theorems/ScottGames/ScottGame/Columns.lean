/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.LuzinExample
public import TopologyByExample.Theorems.ScottGames.ScottGame.LocalGame

/-!
# Complete lattices of profiles

These give two additional examples for the study. Even the Scott topology
of a compact, sober and coherent complete lattice can be W without being
first countable. We give an unconditional example and, assuming a Luzin
set, an example with local compactness as well.

The order is increasing in the height and decreasing in the set of tokens.
Height zero is reserved for the least element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.SequentialScott.Tokens

namespace TopologyByExample.ScottGame.Columns

/-- The difference between the two examples lies in the restrictions
on which sets of tokens can occur at a given height. -/
structure System where
  /-- Presence of an ordinal forces presence of each listed ordinal. -/
  req : OmegaOne → ℕ → OmegaOne := fun a _ ↦ a
  /-- Admissible supports at a rational threshold. -/
  allow : ℚ → Set OmegaOne → Prop
  restrict : ∀ {s t D E}, s ≤ t → D ⊆ E → allow t E → allow s D
  one : ∀ s a, allow s {a}
  small : ∀ {s D}, allow s D → D.Countable
  tails : ∀ {s t : ℚ}, s < t → s < 1 → ∀ {ι : Type} (f : Ultrafilter ι)
    (E : ι → Set OmegaOne), (∀ i, allow t (E i)) → (limSet f E).Countable →
      ∃ (e : ℕ → ι) (B : ℕ → Set OmegaOne), (∀ n, allow s (B n)) ∧
        Antitone B ∧ (∀ n, E (e n) ⊆ B n) ∧ (∀ a, (∀ n, a ∈ B n) ↔ a ∈ limSet f E)

/-- An unrestricted system has no dependencies between distinct ordinals. -/
class Free (P : System) : Prop where
  /-- Each ordinal requires only itself. -/
  trivial_rule : ∀ a j, P.req a j = a

/-- Compactness of the permitted families in the cube. -/
def Stable (P : System) :=
  ∀ {s} {ι : Type} (f : Ultrafilter ι) (E : ι → Set OmegaOne),
    (∀ i, P.allow s (E i)) → P.allow s (limSet f E)

/-- A height in the unit interval with an admissible support. -/
@[ext]
structure X (P : System) where
  /-- Height in the unit interval. -/
  ht : ℝ
  /-- The set of occupied ordinals. -/
  E : Set OmegaOne
  pos : 0 ≤ ht
  bound : ht ≤ 1
  zero : ht = 0 → E = univ
  fit : ∀ t : ℚ, 0 < (t : ℝ) → (t : ℝ) < ht → P.allow t E
  deps : ∀ a ∈ E, ∀ j, P.req a j ∈ E

variable {P : System}

theorem X.countable (x : X P) (h : 0 < x.ht) : x.E.Countable := by
  obtain ⟨t, ht, he⟩ := exists_rat_btwn h
  exact P.small (x.fit t ht he)

instance : PartialOrder (X P) where
  le x y := x.ht ≤ y.ht ∧ y.E ⊆ x.E
  le_refl _ := ⟨le_rfl, Subset.rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, k.2.trans h.2⟩
  le_antisymm _ _ h k := X.ext (h.1.antisymm k.1) (k.2.antisymm h.2)

theorem X.le_iff {x y : X P} : x ≤ y ↔ x.ht ≤ y.ht ∧ y.E ⊆ x.E := Iff.rfl

theorem above {D : Set (X P)} {r : ℝ} (hr : 0 ≤ r) (h : r < sSup (X.ht '' D)) :
    ∃ x ∈ D, r < x.ht := by
  by_contra! he
  exact h.not_ge (Real.sSup_le (by rintro _ ⟨x, hx, rfl⟩; exact he x hx) hr)

theorem bound {D : Set (X P)} {x} (hx : x ∈ D) : x.ht ≤ sSup (X.ht '' D) :=
  le_csSup (show BddAbove (X.ht '' D) from ⟨1, by rintro _ ⟨y, _, rfl⟩; exact y.bound⟩)
    (mem_image_of_mem _ hx)

/-- Take the supremum of heights and the intersection of supports. -/
def join (D : Set (X P)) : X P where
  ht := sSup (X.ht '' D)
  E := {a | ∀ y ∈ D, a ∈ y.E}
  pos := Real.sSup_nonneg (by rintro _ ⟨y, _, rfl⟩; exact y.pos)
  bound := Real.sSup_le (by rintro _ ⟨y, _, rfl⟩; exact y.bound) zero_le_one
  zero he := by
    apply eq_univ_of_forall
    intro a y hy
    rw [y.zero ((bound hy).trans_eq he |>.antisymm y.pos)]
    trivial
  fit t ht h := by
    obtain ⟨x, hx, he⟩ := above ht.le h
    exact P.restrict le_rfl (fun _ ha ↦ ha x hx) (x.fit t ht he)
  deps a ha j y hy := y.deps a (ha y hy) j

instance : SupSet (X P) := ⟨join⟩

instance : CompleteLattice (X P) := by
  apply completeLatticeOfSup
  intro D
  refine ⟨fun x hx ↦ ⟨bound hx, fun _ h ↦ h x hx⟩, ?_⟩
  intro z hz
  refine ⟨Real.sSup_le ?_ z.pos, fun _ h y hy ↦ (hz hy).2 h⟩
  rintro _ ⟨y, hy, rfl⟩
  exact (hz hy).1

instance : TopologicalSpace (X P) := scott (X P) univ

instance : IsScott (X P) univ := ⟨rfl⟩

instance : ScottTopologySpace (X P) := FirstCountableScott.scottTopologySpace

instance : DSpace (X P) := FirstCountableScott.dSpace fun _ _ _ ↦ ⟨_, isLUB_sSup _⟩

theorem scott_open {U : Set (X P)} : IsOpen U ↔ IsUpperSet U ∧ DirSupInacc U := by
  rw [IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]

/-- The open set strictly above a rational height. -/
def high (P : System) (s : ℚ) := {x : X P | (s : ℝ) < x.ht}

/-- The open set omitting an ordinal from the support. -/
def miss (P : System) (a : OmegaOne) := {x : X P | a ∉ x.E}

theorem open_high (P : System) (s : ℚ) (hs : 0 ≤ (s : ℝ)) : IsOpen (high P s) := by
  refine scott_open.mpr ⟨fun _ _ h hy ↦ lt_of_lt_of_le hy h.1, ?_⟩
  intro D _ _ x hx he
  obtain rfl := hx.unique (isLUB_sSup D)
  exact above hs he

theorem open_miss (P : System) (a : OmegaOne) : IsOpen (miss P a) := by
  refine scott_open.mpr ⟨fun _ _ h hy hz ↦ hy (h.2 hz), ?_⟩
  intro D _ _ x hx he
  obtain rfl := hx.unique (isLUB_sSup D)
  by_contra hn
  exact he (fun y hy ↦ by_contra fun hm ↦ hn ⟨y, hy, hm⟩)

theorem least {x : X P} (h : x.ht = 0) (y : X P) : x ≤ y :=
  ⟨h.trans_le y.pos, by rw [x.zero h]; exact subset_univ _⟩

end TopologyByExample.ScottGame.Columns
