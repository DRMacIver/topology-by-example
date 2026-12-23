/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL.Grid
public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.SetTheory.Ordinal.Family

/-!
# Simultaneous limits on finite grids

A decision certifies a colour on a box. Any box can be refined to decide some
colour, and a decision persists under further refinement. A single limit
operation lets us realise finitely many decisions at the same index, with
one extension per input node in each factor. We use this operation at every
rank, encoding a predecessor choice for each positive ordinal in the index.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.ParameterizedHL

open Set

/-- A persistent colour certificate on a dense family of boxes. -/
structure Decision (d : ℕ) (D : Type) where
  /-- The colour certified on a box. -/
  holds : Box d → D → Prop
  /-- Every box admits a refinement deciding some colour. -/
  dense : ∀ p, ∃ q ≤ p, ∃ e, holds q e
  /-- A certificate remains valid on subboxes. -/
  mono : ∀ {p q e}, holds p e → q ≤ p → holds q e

variable {d : ℕ} {D : Type} {I : Type*}

/-- A limit that can be realised on every finite grid, for any finite list
of families of decisions, with one index and one refinement for all entries. -/
structure JointLimit (d : ℕ) (D : Type) (I : Type*) [Preorder I] where
  /-- The limit of a family of decisions. -/
  lim : (I → Decision d D) → Decision d D
  /-- Simultaneous realisation of the limit decisions. -/
  realise : ∀ (a : I) (s : Finset ((I → Decision d D) × Box d)), ∃ i ≥ a,
    ∃ φ : Refinement d, ∀ p ∈ s, ∀ e, (lim p.1).holds p.2 e → (p.1 i).holds (φ.run p.2) e

private theorem refine_entries {J : Type*} (f : J → Decision d D)
    (s : Finset (J × Box d)) :
    ∃ φ : Refinement d, ∀ p ∈ s, ∃ e, (f p.1).holds (φ.run p.2) e := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨idle d, fun _ hp ↦ (Finset.notMem_empty _ hp).elim⟩
  | @insert a s _ ih =>
    obtain ⟨φ, hφ⟩ := ih
    obtain ⟨v, hv, e, he⟩ := (f a.1).dense (φ.run a.2)
    let ψ : Refinement d := ⟨fun j u ↦ if u = a.2 j then v j else φ.act j u, by
      intro j u
      split
      · subst u
        exact (hv j).trans (φ.le j _)
      · exact φ.le j _⟩
    refine ⟨ψ, fun p hp ↦ ?_⟩
    rcases Finset.mem_insert.mp hp with rfl | h
    · have hval : ψ.run p.2 = v := funext fun _ ↦ ite_eq_left rfl
      exact ⟨e, hval.symm ▸ he⟩
    · obtain ⟨c, hc⟩ := hφ p h
      refine ⟨c, (f p.1).mono hc ?_⟩
      intro j
      change (if p.2 j = a.2 j then v j else φ.act j (p.2 j)) ≤ φ.act j (p.2 j)
      split
      · rename_i h
        rw [h]
        exact hv j
      · exact le_rfl

/-- Simultaneous limits exist for an arbitrary directed index with binary suprema. -/
theorem exists_jointLimit (d : ℕ) (D : Type) [Finite D] [Nonempty D]
    (I : Type*) [SemilatticeSup I] [Nonempty I] : Nonempty (JointLimit d D I) := by
  let R := fun (i : I) (f : I → Decision d D) ↦ (f i).holds
  obtain ⟨H, hH, hdec⟩ := exists_table (grid d D) R
    (fun i s ↦ refine_entries (fun f ↦ f i) s)
  let L (f : I → Decision d D) : Decision d D :=
    ⟨Decides (fun u ↦ H (f, u)), hdec f, fun h h' ↦ h.mono h'⟩
  refine ⟨L, fun a s ↦ ?_⟩
  obtain ⟨i, hi, φ, hφ⟩ := hH a s
  refine ⟨i, hi, φ, fun p hp e he ↦ ?_⟩
  have hh : H p = e := he p.2 le_rfl
  rw [← hh]
  exact hφ p hp

open Filter in
/-- For a prescribed ultrafilter on any index type, the indices admitting one
common refinement of all the requested decisions form a member of the ultrafilter. -/
theorem ultrafilter_jointLimit (d : ℕ) (D : Type) [Finite D] [Nonempty D]
    (E : Ultrafilter I) :
    ∃ L : (I → Decision d D) → Decision d D,
      ∀ s : Finset ((I → Decision d D) × Box d), ∀ᶠ i in E,
        ∃ φ : Refinement d, ∀ p ∈ s, ∀ e, (L p.1).holds p.2 e → (p.1 i).holds (φ.run p.2) e := by
  classical
  let A := Finset {U : Set I // U ∈ E}
  have hmeet (a : A) : (⋂ U ∈ a, U.val) ∈ (E : Filter I) :=
    (biInter_finset_mem a).mpr fun U _ ↦ U.property
  choose x hx using fun a ↦ Filter.nonempty_of_mem (hmeet a)
  obtain ⟨L⟩ := exists_jointLimit d D A
  let f (p : (I → Decision d D) × Box d) := (p.1 ∘ x, p.2)
  refine ⟨fun c ↦ L.lim (c ∘ x), fun s ↦ ?_⟩
  apply Ultrafilter.frequently_iff_eventually.mp
  apply Filter.frequently_iff.mpr
  intro U hU
  let V : {U : Set I // U ∈ E} := ⟨U, hU⟩
  obtain ⟨a, ha, φ, hφ⟩ := L.realise {V} (s.image f)
  have hmem : V ∈ a := ha (Finset.mem_singleton_self V)
  exact ⟨x a, mem_iInter₂.mp (hx a) V hmem, φ,
    fun p hp ↦ hφ (f p) (Finset.mem_image_of_mem _ hp)⟩

/-- The rank type is larger than the type of all rows of decisions. -/
abbrev Rank := Ordinal.{0}

/-- Each index prescribes a natural number and a smaller ordinal for each
positive rank. At zero we just use the dummy value zero. -/
abbrev Index := ℕ × ((α : Rank) → Iio (if α = 0 then 1 else α))

/-- The chosen rank at a given step. -/
def lower (i : Index) (α : Rank) : Rank := (i.2 α).val

theorem lower_lt (i : Index) {α : Rank} (ha : α ≠ 0) : lower i α < α := by
  have h : lower i α < (if α = 0 then 1 else α) := (i.2 α).property
  simpa only [ha, ↓reduceIte] using h

/-- A lower bound on the common level and all the predecessor choices. -/
def bound (N : ℕ) (η : Rank) : Index :=
  (N, fun α ↦ ⟨if η < α then η else 0, by
    rw [mem_Iio]
    by_cases h : α = 0
    · subst α
      have hg : ¬ η < 0 := not_lt_of_ge (show (0 : Rank) ≤ η from bot_le)
      simp only [hg, ↓reduceIte, zero_lt_one]
    · simp only [h, ↓reduceIte]
      split
      · assumption
      · exact bot_lt_iff_ne_bot.mpr h⟩)

instance : Nonempty Index := ⟨bound 0 0⟩

theorem bound_le_lower {i : Index} {N : ℕ} {η α : Rank} (hi : bound N η ≤ i)
    (ha : η < α) : η ≤ lower i α := by
  have h : (if η < α then η else 0) ≤ lower i α := hi.2 α
  rwa [ite_eq_left ha] at h

/-- The basic colour decisions at a given level and history. -/
abbrev Levels (d : ℕ) (D : Type) := ℕ → Finset ℕ → Decision d D

/-- Common limit operation used for every rank. -/
abbrev Limit (d : ℕ) (D : Type) := JointLimit d D Index

variable (L : Limit d D) (G : Levels d D)

/-- The transfinite recursion. A zero rank calls for an actual level, and a
positive rank passes to a smaller rank after extending the history. -/
def row : Rank → Finset ℕ → Decision d D :=
  wellFounded_lt.fix fun α rec t ↦ L.lim fun i ↦
    if h : α = 0 then G i.1 t
    else rec (lower i α) (lower_lt i h) (insert i.1 t)

/-- The family whose limit defines a particular entry of the table. -/
def inputs (α : Rank) (t : Finset ℕ) (i : Index) : Decision d D :=
  if α = 0 then G i.1 t else row L G (lower i α) (insert i.1 t)

theorem row_eq (α : Rank) (t : Finset ℕ) : row L G α t = L.lim (inputs L G α t) := by
  rw [row, WellFounded.fix_eq]
  apply congrArg L.lim
  funext i
  unfold inputs
  split
  · rfl
  · rfl

/-- Equal rows give the two ranks between which the construction can restart. -/
theorem repeat_row : ∃ η σ : Rank, η < σ ∧ row L G η = row L G σ := by
  obtain ⟨a, b, hab, hne⟩ := Function.not_injective_iff.mp (not_injective_of_ordinal (row L G))
  rcases lt_or_gt_of_ne hne with h | h
  · exact ⟨a, b, h, hab⟩
  · exact ⟨b, a, h, hab.symm⟩

/-- A request to continue at a given rank with a given finite history. -/
abbrev Request := Rank × Finset ℕ

/-- All requests on the current grid are realised using a common level,
a common function of ranks, and a common coordinatewise refinement. -/
theorem row_step (s : Finset Request) (V : Finset (Box d)) (e : D)
    (hs : ∀ a ∈ s, ∀ u ∈ V, (row L G a.1 a.2).holds u e) (N : ℕ) (η : Rank) :
    ∃ i ≥ bound N η, ∃ φ : Refinement d,
      ∀ a ∈ s, ∀ u ∈ V, (inputs L G a.1 a.2 i).holds (φ.run u) e := by
  classical
  let f := fun p : Request × Box d ↦ (inputs L G p.1.1 p.1.2, p.2)
  obtain ⟨i, hi, φ, hφ⟩ := L.realise (bound N η) ((s ×ˢ V).image f)
  refine ⟨i, hi, φ, fun a ha u hu ↦ ?_⟩
  have h := hs a ha u hu
  rw [row_eq] at h
  exact hφ (f (a, u)) (Finset.mem_image_of_mem _ (Finset.mem_product.mpr ⟨ha, hu⟩)) e h

end TopologyByExample.ParameterizedHL
