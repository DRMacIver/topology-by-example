/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Layout
public import TopologyByExample.Forcing.Cichon.Thinning.Delta
public import Mathlib.Data.Finset.Max

/-!
# Matrix schedules and finite roots

The dependencies of a coordinate are all earlier rounds up to its row.
Many tasks can run in parallel in each cell. To project a large family of
conditions to an earlier window, expose its latest shared coordinates.
Outside these and the earlier window the remaining supports are disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation

/-- The two indices of every coordinate. -/
structure Schedule (I A R : Type u) where
  /-- The round at which the coordinate is added. -/
  age : I → A
  /-- The row from which the coordinate is visible. -/
  row : I → R

namespace Schedule

variable {I A R L ι : Type u} [LinearOrder A] [WellFoundedLT A] [LinearOrder R]
variable [Zero L] (D : Schedule I A R)

/-- Each instruction sees earlier rounds on its own and all lower rows. -/
def layout (D : Schedule I A R) : Layout I where
  past i := {j | D.age j < D.age i ∧ D.row j ≤ D.row i}
  wf := Subrelation.wf (fun h => h.1) (InvImage.wf D.age wellFounded_lt)
  down hi _ hj := ⟨hj.1.trans hi.1, hj.2.trans hi.2⟩

/-- The rounds strictly before a specified time. -/
def early (a : A) : Window D.layout :=
  ⟨{i | D.age i < a}, fun hi _ hj => hj.1.trans hi⟩

/-- The rows strictly below a specified row. -/
def left (r : R) : Window D.layout :=
  ⟨{i | D.row i < r}, fun hi _ hj => lt_of_le_of_lt hj.2 hi⟩

/-- Both indices cut off, as at an instruction. -/
def box (a : A) (r : R) : Window D.layout :=
  ⟨{i | D.age i < a ∧ D.row i ≤ r}, fun hi _ hj => ⟨hj.1.trans hi.1, hj.2.trans hi.2⟩⟩

theorem box_eq_before (i : I) :
    D.box (D.age i) (D.row i) = D.layout.before i := rfl

variable {D}

/-- An earlier window relative to a fixed starting window s. -/
def Earlier (s v t : Window D.layout) : Prop :=
  ∃ i ∈ t, i ∉ s ∧ ∀ j ∈ v, j ∉ s → D.age j < D.age i

/-- Induction by removing a last shared round. The initial window may itself
contain coordinates of any age. -/
theorem window_induction (s : Window D.layout) (P : Window D.layout → Prop)
    (h : ∀ t, s ≤ t → (∀ v, s ≤ v → Earlier s v t → P v) → P t)
    (t : Window D.layout) (ht : s ≤ t) : P t := by
  have aux (i : I) : ∀ v, s ≤ v → (∀ j ∈ v, j ∉ s → D.age j < D.age i) → P v := by
    induction i using (InvImage.wf D.age wellFounded_lt).induction with
    | h i ih =>
      intro v hv hlt
      refine h _ hv ?_
      rintro w hw ⟨j, hj, hjs, hjw⟩
      exact ih j (hlt j hj hjs) w hw hjw
  refine h _ ht ?_
  rintro v hv ⟨i, _, _, hi⟩
  exact aux i v hv hi

end Schedule

variable {I L ι : Type u} [Zero L] {d : Layout I}

/-- Finitely many coordinates depending on the smaller of two windows. -/
structure Band (v t : Window d) (r : Set I) : Prop where
  /-- The earlier coordinates remain available. -/
  le : v ≤ t
  /-- There are only finitely many distinguished coordinates. -/
  finite : r.Finite
  /-- These coordinates occur in the larger window. -/
  here : ∀ i ∈ r, i ∈ t
  /-- They are all new. -/
  outside : ∀ i ∈ r, i ∉ v
  /-- All their dependencies are already present. -/
  before : ∀ i ∈ r, d.before i ≤ v

/-- Outside the earlier window and the root, conditions have disjoint supports. -/
def Separated (v t : Window d) (r : Set I) (p : ι → Assignment I L) (s : Set ι) : Prop :=
  s.Pairwise fun j k => ∀ i ∈ t, i ∉ v → i ∉ r → p j i ≠ 0 → p k i ≠ 0 → False

theorem Separated.mono {v t : Window d} {r : Set I} {p : ι → Assignment I L}
    {s s' : Set ι} (h : Separated v t r p s) (hs : s' ⊆ s) : Separated v t r p s' :=
  Set.Pairwise.mono hs h

namespace Schedule

variable {A R : Type u} [LinearOrder A] [WellFoundedLT A] [LinearOrder R]
variable {D : Schedule I A R} {s t : Window D.layout} {κ : Cardinal.{u}}

/-- Expose the last shared round of a large subfamily, lowering the window
unless one has already reached the starting window. -/
theorem peel (hle : s ≤ t) (hκ : κ.IsRegular) (hu : ℵ₀ < κ) (hsize : κ ≤ #ι)
    (p : ι → Assignment I L) :
    ∃ (v : Window D.layout) (r : Set I) (a : Set ι),
      s ≤ v ∧ (v = s ∨ Earlier s v t) ∧ Band v t r ∧ κ ≤ #a ∧ Separated v t r p a := by
  classical
  let f (j : ι) := (p j).supp ∩ ((↑t : Set I) \ s)
  obtain ⟨a, _, ha, u, hu', _, hd⟩ := Thinning.delta_system hκ hu
    (s := Set.univ) (by simpa only [mk_univ] using hsize) f
    (fun j _ => (p j).supp_finite.subset Set.inter_subset_left)
  let b := u ∩ ((↑t : Set I) \ s)
  have hb : b.Finite := hu'.subset Set.inter_subset_left
  by_cases he : b.Nonempty
  · obtain ⟨i, hi, hi'⟩ := hb.toFinset.exists_max_image D.age (by
      obtain ⟨j, hj⟩ := he
      exact ⟨j, hb.mem_toFinset.mpr hj⟩)
    have hi₀ := hb.mem_toFinset.mp hi
    let v := s ⊔ (t ⊓ D.early (D.age i))
    let r := b \ (↑v : Set I)
    refine ⟨v, r, a, le_sup_left, Or.inr ⟨i, hi₀.2.1, hi₀.2.2, ?_⟩,
      ⟨sup_le hle inf_le_left, hb.subset Set.sdiff_subset, fun _ hj => hj.1.2.1,
       fun _ hj => hj.2, ?_⟩, ha, ?_⟩
    · intro j hj hjs
      exact (hj.resolve_left hjs).2
    · intro j hj k hk
      exact Or.inr ⟨t.down hj.1.2.1 hk,
        lt_of_lt_of_le hk.1 (hi' _ (hb.mem_toFinset.mpr hj.1))⟩
    · intro j hj k hk hjk l hlt hlv hlr hlj hlk
      have hl : l ∈ (↑t : Set I) \ s := ⟨hlt, fun hls => hlv (Or.inl hls)⟩
      exact hlr ⟨⟨hd hj hk hjk ⟨⟨hlj, hl⟩, hlk, hl⟩, hl⟩, hlv⟩
  · refine ⟨s, ∅, a, le_rfl, Or.inl rfl,
      ⟨hle, Set.finite_empty, by simp, by simp, by simp⟩, ha, ?_⟩
    intro j hj k hk hjk l hlt hls _ hlj hlk
    have hl : l ∈ (↑t : Set I) \ s := ⟨hlt, hls⟩
    exact he ⟨l, hd hj hk hjk ⟨⟨hlj, hl⟩, hlk, hl⟩, hl⟩

end Schedule

end TopologyByExample.Forcing.Preparation
