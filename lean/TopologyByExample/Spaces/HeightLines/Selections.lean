/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeightLines.Basic
import Mathlib.Basic.Countable.Basic
import Mathlib.Data.Set.Countable
import Mathlib.Data.Fintype.Pi

/-!
# Transversals to countably many upper sides

Each injective sequence of labels specifies one point per upper side. Record the
initial square of the array of labels in the index of the chosen point. Two
different sequences then give almost disjoint sets of points, even if they
list the same labels in a different order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.HeightLines

open SplitBranch

/-- The possible additional parts of supports at a given height. -/
structure Eligible (t : Cut) (A : Set Point) : Prop where
  /-- The part to be added is countable. -/
  small : A.Countable
  /-- Only infinite sets need be considered. -/
  infinite : A.Infinite
  /-- The origin is excluded. -/
  positive : ∀ x ∈ A, 0 < height x
  /-- The heights approach the given cut. -/
  approach : Approaches t A
  /-- Each upper side contributes at most finitely many points. -/
  finite : ∀ i, (A ∩ upper t i).Finite

/-- The index of the point in the upper side carrying a record of the initial square. -/
def position (f : ℕ ↪ Label) (n : ℕ) : ℕ :=
  Nat.pair n ((Countable.exists_injective_nat (Fin n → Fin n → ℕ)).choose
    fun i j ↦ f i.val j.val)

theorem position_ge (f : ℕ ↪ Label) (n : ℕ) : n ≤ position f n :=
  Nat.left_le_pair _ _

theorem position_eq {f g : ℕ ↪ Label} {n m : ℕ} (h : position f n = position g m) :
    n = m := (Nat.pair_eq_pair.mp h).1

theorem position_agree {f g : ℕ ↪ Label} {n : ℕ} (h : position f n = position g n)
    (i j : ℕ) (hi : i < n) (hj : j < n) : f i j = g i j := by
  have he := (Countable.exists_injective_nat (Fin n → Fin n → ℕ)).choose_spec
    (Nat.pair_eq_pair.mp h).2
  exact congrFun (congrFun he ⟨i, hi⟩) ⟨j, hj⟩

/-- The countable set meeting each upper side in the list. -/
def transversal (t : Cut) (f : ℕ ↪ Label) : Set Point :=
  range fun n ↦ above t (f n) (position f n)

theorem transversal_hits (t : Cut) (f : ℕ ↪ Label) (n : ℕ) :
    (transversal t f ∩ upper t (f n)).Nonempty :=
  ⟨_, ⟨n, rfl⟩, ⟨position f n, rfl⟩⟩

theorem eligible_transversal (t : Cut) (f : ℕ ↪ Label) : Eligible t (transversal t f) := by
  refine ⟨countable_range _, infinite_range_of_injective (fun i j h ↦ ?_), ?_, ?_, ?_⟩
  · exact f.injective (above_eq h).1
  · rintro _ ⟨n, rfl⟩
    exact t.property.trans_lt (lt_above t _ _)
  · apply approaches_range
    intro a ha b hb
    obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_above t ha hb)
    filter_upwards [eventually_ge_atTop N] with n hn
    exact hN _ (hn.trans (position_ge f n)) _
  · intro i
    apply Set.Subsingleton.finite
    rintro _ ⟨⟨n, rfl⟩, ⟨l, hl⟩⟩ _ ⟨⟨m, rfl⟩, ⟨k, hk⟩⟩
    have h := f.injective ((above_eq hl).1.symm.trans (above_eq hk).1)
    rw [h]

theorem transversal_finite {t : Cut} {f g : ℕ ↪ Label} (hne : f ≠ g) :
    (transversal t f ∩ transversal t g).Finite := by
  have hex : ∃ i j : ℕ, f i j ≠ g i j := by
    by_contra! h
    exact hne (Function.Embedding.ext fun i ↦ funext (h i))
  obtain ⟨i, j, hij⟩ := hex
  refine ((finite_le_nat (max i j)).image (fun n ↦ above t (f n) (position f n))).subset ?_
  rintro _ ⟨⟨n, rfl⟩, ⟨m, he⟩⟩
  have hp := (above_eq he).2
  obtain rfl := position_eq hp
  refine mem_image_of_mem _ (show m ≤ max i j from ?_)
  by_contra! h
  exact hij (position_agree hp.symm i j (max_lt_iff.mp h).1 (max_lt_iff.mp h).2)

end TopologyByExample.HeightLines
