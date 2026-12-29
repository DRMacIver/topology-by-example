/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.Waerden.Branches

/-!
# A van der Waerden ideal ultrafilter with long progressions in its images

Take sets that have large projections at all finite levels of the tower.
An arbitrary natural-valued map either has infinite range over sufficiently
many fibres or, after restriction, is bounded by a function of a fixed
level. In the latter case, reduce to that level one finite stage at a time,
then diagonalize all the reductions using the common first coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Waerden

open Set Filter

open Cardinal

namespace Tower

variable {t : Tower} {A : Set ℕ}

private theorem locality (i : ℕ) (A B : Set ℕ) (x : ℕ) (hx : x ∈ coord i '' A)
    (hp : ∀ y ∈ A, coord 0 y = pred^[i] x → y ∈ B) : x ∈ coord i '' B := by
  obtain ⟨y, hy, rfl⟩ := hx
  exact ⟨y, hp y hy (coord_zero i y), rfl⟩

private theorem thin_bounded (ha : t.Large A) (n) (b f : ℕ → ℕ)
    (hf : ∀ y ∈ A, f y ≤ b (coord n y)) :
    ∃ B ⊆ A, t.Large B ∧ Sparse (f '' B) := by
  choose g hg using fun m ↦ t.choose_bounded (le_max_left n m) ha b f hf
  let a (m : ℕ) := {y ∈ A | f y = g m (coord n y)}
  have hp (m i : ℕ) (hi : i ≤ m) : coord i '' a m ∈ (t.u i : Filter ℕ) :=
    t.descend (hi.trans (le_max_right n m)) (hg m)
  obtain ⟨q, _, hs⟩ := simultaneous (coord 0) t.u (fun i ↦ pred^[i]) t.stage
    (fun i D ↦ coord i '' D) locality a hp
  let G (x : ℕ) := g (q (pred^[n] x)) x
  obtain ⟨D, hd, hd'⟩ := (t.stage n).thin G
  refine ⟨_, ?_, t.restrict hs hd, hd'.mono ?_⟩
  · exact fun _ hy ↦ hy.1.1
  rintro _ ⟨y, ⟨hy, hD⟩, rfl⟩
  refine ⟨coord n y, hD, ?_⟩
  unfold G
  rw [← coord_zero]
  exact hy.2.symm

private theorem thin (ha : t.Large A) (f : ℕ → ℕ) :
    ∃ B ⊆ A, t.Large B ∧ Sparse (f '' B) := by
  let T (n x : ℕ) := {y ∈ A | coord n y = x}
  by_cases h : ∀ n, ∀ᶠ x in (t.u n), (f '' T n x).Infinite
  · let J := {p : ℕ × ℕ | (f '' T p.1 p.2).Infinite}
    obtain ⟨B, hb, hs, hh⟩ := select (fun j : J ↦ T j.val.1 j.val.2) f fun j ↦ j.prop
    refine ⟨B, hb.trans (iUnion_subset fun _ _ hy ↦ hy.1), ?_, hs⟩
    intro n
    filter_upwards [h n] with x hx
    obtain ⟨y, hy, _, he⟩ := hh ⟨(n, x), hx⟩
    exact ⟨y, hy, he⟩
  · obtain ⟨n, hn⟩ := not_forall.mp h
    have hb : ∀ᶠ x in (t.u n), (f '' T n x).Finite :=
      (Ultrafilter.eventually_not.mpr hn).mono fun _ hx ↦ not_infinite.mp hx
    have h₁ (x : ℕ) (hx : (f '' T n x).Finite) : ∃ m, ∀ y ∈ T n x, f y ≤ m := by
      obtain ⟨m, hm⟩ := hx.bddAbove
      exact ⟨m, fun y hy ↦ hm (mem_image_of_mem f hy)⟩
    choose! b hbound using h₁
    obtain ⟨B, hs, hB, hsp⟩ := thin_bounded (t.restrict ha hb) n b f
      (fun y hy ↦ hbound _ hy.2 y ⟨hy.1, rfl⟩)
    exact ⟨B, fun x hx ↦ (hs hx).1, hB, hsp⟩

private theorem system (t : Tower) : System (coord 0) t.Large where
  full := fun n ↦ by
    rw [image_univ, (coord_surjective n).range_eq]
    exact univ_mem
  nonempty := by
    intro A ha
    obtain ⟨_, x, hx, _⟩ := Filter.nonempty_of_mem (ha 0)
    exact ⟨x, hx⟩
  mono := by
    rintro A B ha ⟨N, hn⟩ i
    apply (t.stage i).up (ha i)
    refine ⟨N, ?_⟩
    rintro _ ⟨x, hx, rfl⟩ ht
    exact ⟨x, hn x hx (by rw [coord_zero i]; exact ht), rfl⟩
  split := by
    intro A ha B
    refine or_iff_not_imp_left.mpr fun h n ↦ ?_
    obtain ⟨i, hi⟩ := not_forall.mp (show ¬ ∀ i, coord i '' (A ∩ B) ∈ (t.u i : Filter ℕ) from h)
    let m := max i n
    have hm : coord m '' (A ∩ B) ∉ (t.u m : Filter ℕ) :=
      fun hh ↦ hi (t.descend (le_max_left i n) hh)
    apply t.descend (le_max_right i n)
    filter_upwards [ha m, Ultrafilter.compl_mem_iff_notMem.mpr hm] with x hx hy
    obtain ⟨y, hy', rfl⟩ := hx
    exact ⟨y, ⟨hy', fun hb ↦ hy ⟨y, ⟨hy', hb⟩, rfl⟩⟩, rfl⟩
  diagonal := diagonal_projections (coord 0) t.u _ t.stage (fun i D ↦ coord i '' D) locality
  thin := thin

theorem limit (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ u, Stage (coord 0) u ∧ ∀ k, Length k u := by
  obtain ⟨t⟩ := exists_tower ch
  obtain ⟨u, hu, hp⟩ := t.system.build ch
  refine ⟨u, hu, fun k ↦ ?_⟩
  obtain ⟨g, hg⟩ := t.length k
  refine ⟨g ∘ coord (k + 1), fun A ha ↦ ?_⟩
  rw [image_comp]
  exact hg _ (hp A ha (k + 1))

end Tower

end TopologyByExample.OpenProblems.Resolved.Waerden
