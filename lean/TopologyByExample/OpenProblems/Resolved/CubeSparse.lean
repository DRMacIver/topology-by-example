/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeRamsey
public import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Set.Finite.Basic

/-!
# A homogeneous copy with no unexpected dependencies

Give each tuple a color and a finite set of dependencies. We homogenize
lists up to one entry longer than the tuple, recording whether the extra
entry is a dependency. Each index has infinitely many possible copies.
Varying only the extra entry shows that its membership would contradict
finiteness.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Function Set

namespace TopologyByExample.OpenProblems.Resolved.Cube

private def lookup {K : Type} [Inhabited K] (l : List K) (i : ℕ) : K := l[i]?.getD default

private theorem locate {A K : Type} [Inhabited K] {x : A} {l : List A} {i : ℕ}
    (f : A → K) (h : l[i]? = some x) : lookup (l.map f) i = f x := by
  simp [lookup, h]

/-- Obtain uniform colors on increasing tuples, with all the coordinates
of the copy outside each tuple avoiding its finite dependency set. -/
public theorem sparse (A J C : Type) [LinearOrder A] [Finite A] [LinearOrder J]
    [WellFoundedLT J] [Nonempty J] [Nonempty C] :
    ∃ K : Type, ∀ (c : (A → K) → C) (D : (A → K) → Finset K),
      ∃ s : J → K, Injective s ∧
        (∀ a b : A → J, StrictMono a → StrictMono b → c (s ∘ a) = c (s ∘ b)) ∧
        ∀ (a : A → J) (i : J), i ∉ range a → s i ∉ D (s ∘ a) := by
  classical
  let : Fintype A := Fintype.ofFinite A
  let B := ((A → ℕ) → C) × ((A → ℕ) → ℕ → Prop)
  obtain ⟨K, hK, hw, hp⟩ := partition B (J ×ₗ ℕ) (Fintype.card A + 1)
  refine ⟨K, ?_⟩
  intro c D
  let b : B := (fun _ ↦ Classical.arbitrary C, fun _ _ ↦ False)
  obtain ⟨x, _⟩ := hp (fun _ ↦ b)
  let : Inhabited K := ⟨x (toLex (Classical.arbitrary J, 0))⟩
  let col (l : List K) : B :=
    (fun p ↦ c (lookup l ∘ p), fun p i ↦ lookup l i ∈ D (lookup l ∘ p))
  obtain ⟨t, ht, hh⟩ := hp col
  let u (v : J → ℕ) (i : J) := t (toLex (i, v i))
  let s := u (fun _ ↦ 0)
  have hu (v : J → ℕ) : StrictMono (fun i ↦ toLex (i, v i)) :=
    fun _ _ h ↦ Prod.Lex.lt_iff.mpr (.inl h)
  refine ⟨s, (ht.comp (hu _)).injective, ?_, ?_⟩
  · intro a b ha hb
    let L := (Finset.univ : Finset A).sort (· ≥ ·)
    have hL : L.Pairwise (· > ·) := Finset.univ.sortedGT_sort.pairwise
    have hl : L.length = Fintype.card A := Finset.length_sort _
    choose p hp' using fun i : A ↦ List.mem_iff_getElem?.mp
      (show i ∈ L by simp [L])
    let v (i : J) := toLex (i, (0 : ℕ))
    have h₁ : (L.map (v ∘ a)).Pairwise (· > ·) :=
      hL.map _ (fun i j (h : i > j) ↦ (hu (fun _ ↦ 0)) (ha h))
    have h₂ : (L.map (v ∘ b)).Pairwise (· > ·) :=
      hL.map _ (fun i j (h : i > j) ↦ (hu (fun _ ↦ 0)) (hb h))
    have he := hh _ _ h₁ h₂ (by simp) (by simp [hl])
    rw [List.map_map, List.map_map] at he
    have he' := congrFun (congrArg Prod.fst he) p
    change c (lookup (L.map (s ∘ a)) ∘ p) = c (lookup (L.map (s ∘ b)) ∘ p) at he'
    rwa [show lookup (L.map (s ∘ a)) ∘ p = s ∘ a from funext fun i ↦ locate _ (hp' i),
      show lookup (L.map (s ∘ b)) ∘ p = s ∘ b from funext fun i ↦ locate _ (hp' i)] at he'
  · intro a i hi hD
    let R := insert i (Finset.univ.image a)
    let L := R.sort (· ≥ ·)
    have hL : L.Pairwise (· > ·) := R.sortedGT_sort.pairwise
    have hl : L.length ≤ Fintype.card A + 1 := by
      rw [Finset.length_sort]
      exact (Finset.card_insert_le _ _).trans (Nat.add_le_add_right Finset.card_image_le 1)
    choose p hp' using fun j : A ↦ List.mem_iff_getElem?.mp
      (show a j ∈ L by simp [L, R])
    obtain ⟨q, hq⟩ := List.mem_iff_getElem?.mp (show i ∈ L by simp [L, R])
    let v (m : ℕ) (j : J) := if j = i then m else 0
    have hit (m : ℕ) : t (toLex (i, m)) ∈ D (s ∘ a) := by
      let e (v : J → ℕ) (j : J) := toLex (j, v j)
      have h₁ : (L.map (e (fun _ ↦ 0))).Pairwise (· > ·) :=
        hL.map _ (fun i j (h : i > j) ↦ hu (fun _ ↦ 0) h)
      have h₂ : (L.map (e (v m))).Pairwise (· > ·) :=
        hL.map _ (fun i j (h : i > j) ↦ hu (v m) h)
      have he := hh _ _ h₁ h₂ (by simp) (by simpa using hl)
      rw [List.map_map, List.map_map] at he
      have he' := congrFun (congrFun (congrArg Prod.snd he) p) q
      change (lookup (L.map s) q ∈ D (lookup (L.map s) ∘ p)) =
        (lookup (L.map (u (v m))) q ∈ D (lookup (L.map (u (v m))) ∘ p)) at he'
      have ha : lookup (L.map (u (v m))) ∘ p = s ∘ a := by
        funext j
        have hne : a j ≠ i := fun h ↦ hi ⟨j, h⟩
        exact (locate _ (hp' j)).trans (by simp [u, v, hne, s])
      rw [ha, locate _ hq, locate _ hq,
        show lookup (L.map s) ∘ p = s ∘ a from funext fun j ↦ locate _ (hp' j)] at he'
      simpa [u, v] using he'.mp hD
    have hf : (range (fun m : ℕ ↦ t (toLex (i, m)))).Finite :=
      (D (s ∘ a)).finite_toSet.subset (range_subset_iff.mpr hit)
    exact infinite_range_of_injective (f := fun m : ℕ ↦ t (toLex (i, m))) (fun _ _ h ↦
      congrArg (fun z : J ×ₗ ℕ ↦ (ofLex z).2) (ht.injective h)) hf

end TopologyByExample.OpenProblems.Resolved.Cube
