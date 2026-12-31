/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MergingFamilies.Poset

/-!
# Merging families given by points

A point outside a countable dense set of natural numbers is represented by the decreasing sequence
of the traces of its basic neighbourhoods. A set of finite sets is near the point if each
neighbourhood contains one of its members. If a family decides finite partitions, and for countably
many members there is a sequence of points near all of them such that all sets near these points
belong to the family, then the family is merging.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller

variable {N : Set ZFSet.{u}} {H : ZFSet.{u}} {B C : Set (Finset ℕ)}

/-- The set `C` has nonempty members in all neighbourhoods of the points given by `Z`, where the
neighbourhood with number `i` of the point with number `j` consists of the `a` with
`((j, i), a) ∈ Z`. -/
def NearAll (Z : Set ((ℕ × ℕ) × ℕ)) (C : Set (Finset ℕ)) : Prop :=
  ∀ j i, ∃ u ∈ C, u.Nonempty ∧ ∀ a ∈ u, ((j, i), a) ∈ Z

/-- The neighbourhoods of each point decrease, and they lie beyond each number. -/
structure IsPointSeq (Z : Set ((ℕ × ℕ) × ℕ)) : Prop where
  /-- The neighbourhoods decrease. -/
  anti : ∀ j i i' a, i ≤ i' → ((j, i'), a) ∈ Z → ((j, i), a) ∈ Z
  /-- The neighbourhoods lie beyond each number. -/
  far : ∀ j m, ∃ i, ∀ a, ((j, i), a) ∈ Z → m ≤ a

/-- A family of sets of finite sets which is given by points. -/
structure HasPoints (N : Set ZFSet.{u}) (H : ZFSet.{u}) : Prop where
  /-- The family belongs to the model. -/
  mem : H ∈ N
  /-- The set of all finite nonempty sets is a member. -/
  top : st {u : Finset ℕ | u.Nonempty} ∈ H
  /-- If a union is a member, one of the two sets is a member. -/
  split : ∀ ⦃B C : Set (Finset ℕ)⦄, Real N B → Real N C → st (B ∪ C) ∈ H → st B ∈ H ∨ st C ∈ H
  /-- Countably many members are near the points of a sequence, and all sets near these points
  are members. -/
  points : ∀ ⦃R : Set (ℕ × Finset ℕ)⦄, Real N R → (∀ k, st {u | (k, u) ∈ R} ∈ H) →
    ∃ Z, Real N Z ∧ IsPointSeq Z ∧ (∀ k, NearAll Z {u | (k, u) ∈ R}) ∧
      ∀ C, Real N C → NearAll Z C → st C ∈ H

/-- A set near a sequence of points has members in the neighbourhoods which lie beyond a given
number. -/
theorem NearAll.exists_far {Z : Set ((ℕ × ℕ) × ℕ)} (h : NearAll Z C) (hZ : IsPointSeq Z)
    (j i m : ℕ) : ∃ u ∈ C, u.Nonempty ∧ (∀ a ∈ u, m ≤ a) ∧ ∀ a ∈ u, ((j, i), a) ∈ Z := by
  obtain ⟨i', hi'⟩ := hZ.far j m
  obtain ⟨u, hu, h0, h⟩ := h j (max i i')
  exact ⟨u, hu, h0, fun a ha ↦ hi' a (hZ.anti _ _ _ _ (le_max_right _ _) (h a ha)),
    fun a ha ↦ hZ.anti _ _ _ _ (le_max_left _ _) (h a ha)⟩

variable [TransitiveModel N]

/-- One member of a family is near the points of a sequence. -/
theorem HasPoints.single (hH : HasPoints N H) (hB : st B ∈ H) :
    ∃ Z, Real N Z ∧ IsPointSeq Z ∧ NearAll Z B ∧ ∀ C, Real N C → NearAll Z C → st C ∈ H := by
  have hBr : Real N B := trans hH.mem hB
  obtain ⟨Z, h1, h2, h3, h4⟩ := hH.points (R := {x | x.2 ∈ B})
    (STerm.real (T := {x : ℕ × Finset ℕ | x.2 ∈ B})
      (show DefinablePred N (fun ρ ↦ (de (ℕ × Finset ℕ) (ρ 0)).2 ∈ B) from
        Term.mem (.snd (.ofDef (.var 0))) (.const hBr))) fun _ ↦ hB
  exact ⟨Z, h1, h2, h3 0, h4⟩

/-- **A family given by points is merging.** -/
theorem HasPoints.merging (hH : HasPoints N H) : Merging N H where
  mem := hH.mem
  top := hH.top
  proper := fun h ↦ by
    obtain ⟨Z, -, -, h, -⟩ := hH.single h
    obtain ⟨u, hu, -⟩ := h 0 0
    exact hu
  up := fun B C hB hC hBC ↦ by
    obtain ⟨Z, -, -, h, h'⟩ := hH.single hB
    exact h' C hC fun j i ↦ let ⟨u, hu, h⟩ := h j i; ⟨u, hBC hu, h⟩
  split := hH.split
  tail := fun B hB m ↦ by
    have hBr : Real N B := trans hH.mem hB
    obtain ⟨Z, -, hZ, h, h'⟩ := hH.single hB
    refine h' _ (STerm.real (T := {u | u ∈ B ∧ u.Nonempty ∧ ∀ a ∈ u, m ≤ a}) (by rdef))
      fun j i ↦ ?_
    obtain ⟨u, hu, h0, h1, h2⟩ := h.exists_far hZ j i m
    exact ⟨u, ⟨hu, h0, h1⟩, h0, h2⟩
  merge := fun B R hB hR hBR ↦ by
    classical
    have hBr : Real N B := trans hH.mem hB
    -- the section of `R` with number `code u`, and `B` for the other numbers
    let R' : Set (ℕ × Finset ℕ) := {x | fs x.1 ∈ B ∧ (fs x.1, x.2) ∈ R ∨ fs x.1 ∉ B ∧ x.2 ∈ B}
    have hsec : ∀ k, st {u | (k, u) ∈ R'} ∈ H := fun k ↦ by
      by_cases hk : fs k ∈ B
      · have : {u | (k, u) ∈ R'} = {v | (fs k, v) ∈ R} := by ext; simp [R', hk]
        exact this ▸ hBR _ hk
      · have : {u | (k, u) ∈ R'} = B := by ext; simp [R', hk]
        exact this ▸ hB
    have hR' : Real N R' := STerm.real (T := R') (by
      have h1 : Term N (fun ρ ↦ fs (de (ℕ × Finset ℕ) (ρ 0)).1) := .fs (.fst (.ofDef (.var 0)))
      have h2 : Term N (fun ρ ↦ (de (ℕ × Finset ℕ) (ρ 0)).2) := .snd (.ofDef (.var 0))
      exact .or (.and (h1.mem (.const hBr)) (Term.mem (.prodMk h1 h2) (.const hR)))
        (.and (h1.mem (.const hBr)).not (h2.mem (.const hBr))))
    have hR'' : Real N {x : ℕ × Finset ℕ | x.1 = 0 ∧ x.2 ∈ B ∨
        ∃ k, x.1 = k + 1 ∧ (k, x.2) ∈ R'} := STerm.real (by
      have h1 : Term N (fun ρ ↦ (de (ℕ × Finset ℕ) (ρ 0)).1) := .fst (.ofDef (.var 0))
      have h2 : Term N (fun ρ ↦ (de (ℕ × Finset ℕ) (ρ 0)).2) := .snd (.ofDef (.var 0))
      exact .or (.and (h1.eq (.const 0)) (h2.mem (.const hBr))) (ex_coded (.and
        (h1.shift.eq (.succ (.ofDef (.var 0)))) (Term.mem (.prodMk (.ofDef (.var 0)) h2.shift)
          (.const hR')))))
    obtain ⟨Z, -, hZ, h, h'⟩ := hH.points hR'' fun k ↦ by
      rcases k with _ | k
      · convert hB using 2
        ext u
        simp
      · convert hsec k using 2
        ext u
        simp
    refine h' _ (STerm.real (T := merged B R) ?_) fun j i ↦ ?_
    · unfold merged
      have h1 : DefinablePred N (fun ρ ↦ (de (Finset ℕ) (ρ 1), de (Finset ℕ) (ρ 0)) ∈ R) :=
        Term.mem (.prodMk (.ofDef (.var 1)) (.ofDef (.var 0))) (.const hR)
      refine ex_coded (.and (Term.mem (.ofDef (.var 0)) (.const hBr)) (ex_coded (.and h1 ?_)))
      exact (Term.ofDef (.var 2)).eq (.union (.ofDef (.var 1)) (.ofDef (.var 0)))
    · obtain ⟨u, hu, h0, h1⟩ := h 0 j i
      have hu : u ∈ B := by simpa using hu
      obtain ⟨v, hv, -, h2⟩ := h (code u + 1) j i
      have hv : (u, v) ∈ R := by simpa [R', hu] using hv
      refine ⟨u ∪ v, ⟨u, hu, v, hv, rfl⟩, h0.mono Finset.subset_union_left, fun a ha ↦ ?_⟩
      exact (Finset.mem_union.mp ha).elim (h1 a) (h2 a)
  choose := fun R hR hRH ↦ by
    obtain ⟨Z, hZr, hZ, h, h'⟩ := hH.points hR hRH
    -- the neighbourhood with number `l`, in the place `(k, l)` of the choice function
    let Q (n c : ℕ) : Prop := (n.unpair.1, fs c) ∈ R ∧ (fs c).Nonempty ∧
      ∀ a ∈ fs c, (n.unpair.2.unpair, a) ∈ Z
    have hQ : DefinablePred N (fun ρ ↦ Q (de ℕ (ρ 0)) (de ℕ (ρ 1))) := by
      have h1 : Term N (fun ρ ↦ (de ℕ (ρ 0)).unpair) := Term.dec (α := ℕ × ℕ) (.ofDef (.var 0))
      have h2 : Term N (fun ρ ↦ (de ℕ (ρ 0)).unpair.2.unpair) := Term.dec (α := ℕ × ℕ) (.snd h1)
      have h3 : Term N (fun ρ ↦ fs (de ℕ (ρ 1))) := .fs (.ofDef (.var 1))
      exact .and (Term.mem (.prodMk (.fst h1) h3) (.const hR)) (.and h3.finNonempty (all_coded
        (.imp (Term.finMem (.ofDef (.var 0)) h3.shift)
          (Term.mem (.prodMk h2.shift (.ofDef (.var 0))) (.const hZr)))))
    obtain ⟨f, hf, hfs⟩ := exists_fn (Q := Q) hQ fun n ↦ by
      obtain ⟨u, hu, h0, h1⟩ := h n.unpair.1 n.unpair.2.unpair.1 n.unpair.2.unpair.2
      exact ⟨code u, by simpa using hu, by simpa using h0, by simpa using h1⟩
    have hv : Fn N (fun x : ℕ × ℕ ↦ fs (f (Nat.pair x.1 x.2))) :=
      .fs (hf.app (.natPair (.fst (.ofDef (.var 0))) (.snd (.ofDef (.var 0)))))
    refine ⟨_, ⟨hv, fun g hg ↦ ?_⟩, fun k l ↦ by simpa using (hfs (Nat.pair k l)).1⟩
    refine h' _ (STerm.real (T := {u | ∃ l, u = fs (f (Nat.pair (g l) l))}) (ex_coded
      ((Term.ofDef (.var 1)).eq (.fs (hf.app (.natPair (hg.app (.ofDef (.var 0)))
        (.ofDef (.var 0)))))))) fun j i ↦ ?_
    obtain ⟨-, h0, h1⟩ := hfs (Nat.pair (g (Nat.pair j i)) (Nat.pair j i))
    exact ⟨_, ⟨Nat.pair j i, rfl⟩, h0, by simpa using h1⟩

end TopologyByExample.Forcing.MergeTree
