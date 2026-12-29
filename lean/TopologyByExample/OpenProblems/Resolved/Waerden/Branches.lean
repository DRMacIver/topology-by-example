/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.Waerden.Fibres

/-!
# A countable tower of coordinate projections

Each level has a distinguished coordinate whose image sees progressions
of a prescribed length. A function bounded by a function of an earlier
coordinate is itself a function of that coordinate on a large set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Waerden

open Set Filter

open Cardinal Function

theorem Projects.pre {v u : Ultrafilter ℕ} {p : ℕ → ℕ} (hp : Projects p v u)
    {A : Set ℕ} (ha : A ∈ (u : Filter ℕ)) : p ⁻¹' A ∈ (v : Filter ℕ) := by
  by_contra hn
  have hh := hp _ (Ultrafilter.compl_mem_iff_notMem.mpr hn)
  obtain ⟨_, ⟨x, hx, rfl⟩, hx'⟩ := Filter.nonempty_of_mem (inter_mem hh ha)
  exact hx hx'

/-- A sequence of projecting ultrafilters with increasing progression requirements. -/
structure Tower where
  /-- The ultrafilter at each level of the tower. -/
  u : ℕ → Ultrafilter ℕ
  stage : ∀ n, Stage pred^[n] (u n)
  projects : ∀ n, Projects pred (u (n + 1)) (u n)
  length : ∀ n, Length n (u (n + 1))
  constant : ∀ n, ConstantOnFibres (u (n + 1))

theorem exists_tower (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : Nonempty Tower := by
  obtain ⟨u₀, hu₀⟩ := exists_initial ch
  let D (n) := {u : Ultrafilter ℕ // Stage pred^[n] u}
  have hstep (n) (u : D n) :
      ∃ v : D (n + 1), Projects pred v.val u.val ∧ Length n v.val ∧ ConstantOnFibres v.val := by
    obtain ⟨v, hv, hp, hl⟩ := u.prop.extend ch n
    exact ⟨⟨v, hv⟩, hp, hl⟩
  choose t ht using hstep
  let w : ∀ n, D n := Nat.rec ⟨u₀, hu₀⟩ t
  exact ⟨⟨fun n ↦ (w n).val, fun n ↦ (w n).prop, fun n ↦ (ht n (w n)).1,
    fun n ↦ (ht n (w n)).2.1, fun n ↦ (ht n (w n)).2.2⟩⟩

/-- Extend the finite branch ending at the second member of an encoded
pair by zeros. The first member is the level of the last prescribed value. -/
def coord (n y : ℕ) :=
  if n ≤ pred y then pred^[pred y - n] (digit y)
  else (fun a ↦ Nat.pair a 0)^[n - pred y] (digit y)

theorem coord_surjective (n) : Surjective (coord n) :=
  fun x ↦ ⟨Nat.pair n x, by simp [coord, pred, digit]⟩

theorem coord_succ (n y) : pred (coord (n + 1) y) = coord n y := by
  unfold coord
  split_ifs with h h' h'
  · rw [show pred y - n = (pred y - (n + 1)) + 1 by omega, iterate_succ_apply']
  · omega
  · rw [show pred y - n = 0 by omega, show n + 1 - pred y = 1 by omega]
    simp [pred]
  · rw [show n + 1 - pred y = (n - pred y) + 1 by omega, iterate_succ_apply']
    simp only [pred, Nat.unpair_pair]

theorem coord_le {n m} (hnm : n ≤ m) (y) :
    pred^[m - n] (coord m y) = coord n y := by
  induction m, hnm using Nat.le_induction with
  | base => simp
  | succ m h ih =>
    rw [show m + 1 - n = m - n + 1 by omega, iterate_succ_apply, coord_succ, ih]

theorem coord_zero (n y) : coord 0 y = pred^[n] (coord n y) :=
  (coord_le (Nat.zero_le n) y).symm

namespace Tower

variable (t : Tower) {n m : ℕ} {A : Set ℕ}

theorem factor (hn : n ≤ m) (b f : ℕ → ℕ) (hf : ∀ x, f x ≤ b (pred^[m - n] x)) :
    ∃ g : ℕ → ℕ, ∀ᶠ x in (t.u m), f x = g (pred^[m - n] x) := by
  induction m, hn using Nat.le_induction generalizing f with
  | base => exact ⟨f, by simp⟩
  | succ m h ih =>
    rw [show m + 1 - n = m - n + 1 by omega, iterate_succ] at hf ⊢
    obtain ⟨g, hg⟩ := t.constant m f (fun x ↦
      ⟨b (pred^[m - n] x), fun y ↦ by simpa [pred] using hf (Nat.pair x y)⟩)
    obtain ⟨a, ha⟩ := ih (fun x ↦ min (g x) (b (pred^[m - n] x))) (fun _ ↦ min_le_right ..)
    refine ⟨a, ?_⟩
    filter_upwards [hg, (t.projects m).pre ha] with x hx hy
    change min (g (pred x)) (b (pred^[m - n] (pred x))) = _ at hy
    rw [← hx] at hy
    exact (min_eq_left (hf x)).symm.trans hy

/-- A set of branches is large if its image belongs to every level ultrafilter. -/
def Large (t : Tower) (A : Set ℕ) : Prop :=
  ∀ n, coord n '' A ∈ (t.u n : Filter ℕ)

theorem descend (hn : n ≤ m) (hm : coord m '' A ∈ (t.u m : Filter ℕ)) :
    coord n '' A ∈ (t.u n : Filter ℕ) := by
  induction m, hn using Nat.le_induction with
  | base => exact hm
  | succ m _ ih =>
    apply ih
    apply Filter.mem_of_superset (t.projects m _ hm)
    rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    exact ⟨x, hx, (coord_succ _ _).symm⟩

theorem restrict (ha : t.Large A) {D : Set ℕ} (hd : D ∈ (t.u n : Filter ℕ)) :
    t.Large {y ∈ A | coord n y ∈ D} := by
  have hp (m : ℕ) (hm : n ≤ m) :
      {x | pred^[m - n] x ∈ D} ∈ (t.u m : Filter ℕ) := by
    induction m, hm using Nat.le_induction with
    | base => simpa using hd
    | succ m h ih =>
      rw [show m + 1 - n = m - n + 1 by omega, iterate_succ]
      exact (t.projects m).pre ih
  intro i
  apply t.descend (le_max_right n i)
  filter_upwards [ha (max n i), hp _ (le_max_left ..)] with x hx hy
  obtain ⟨y, hy', rfl⟩ := hx
  exact ⟨y, ⟨hy', coord_le (le_max_left n i) y ▸ hy⟩, rfl⟩

theorem choose_bounded (hn : n ≤ m) (ha : t.Large A)
    (b f : ℕ → ℕ) (hf : ∀ y ∈ A, f y ≤ b (coord n y)) :
    ∃ g : ℕ → ℕ, coord m '' {y ∈ A | f y = g (coord n y)} ∈ (t.u m : Filter ℕ) := by
  have hh (x : ℕ) : ∃ z, z ≤ b (pred^[m - n] x) ∧
      (x ∈ coord m '' A → ∃ y ∈ A, coord m y = x ∧ f y = z) := by
    by_cases hx : x ∈ coord m '' A
    · obtain ⟨y, hy, rfl⟩ := hx
      exact ⟨f y, by rw [coord_le hn]; exact hf y hy, fun _ ↦ ⟨y, hy, rfl, rfl⟩⟩
    · exact ⟨0, Nat.zero_le _, fun hx' ↦ (hx hx').elim⟩
  choose r hr hr' using hh
  obtain ⟨g, hg⟩ := t.factor hn b r hr
  refine ⟨g, ?_⟩
  filter_upwards [ha m, hg] with x hx he
  obtain ⟨y, hy, rfl, hfy⟩ := hr' x hx
  rw [coord_le hn] at he
  exact ⟨y, ⟨hy, hfy.trans he⟩, rfl⟩

end Tower

end TopologyByExample.OpenProblems.Resolved.Waerden
