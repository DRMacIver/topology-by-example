/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Prism

/-!
# Boundaries of products of hemispheres

The boundary in coordinate `j` consists of two copies of the chain one
dimension lower, interchanged by the antipodal involution. Taking a second
boundary in the same factor gives zero. Terms involving two distinct factors
cancel in pairs because the involutions commute.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {n : ℕ}

/-- The total dimension of a product cell. -/
def weight (I : Degree n) : ℕ := ∑ j, I j

/-- Lowering a positive entry reduces the total dimension by one. -/
theorem weight_dec (I : Degree n) (j : Fin n) (hj : 0 < I j) :
    weight (dec I j) + 1 = weight I := by
  have e (i : Fin n) : dec I j i + (if i = j then 1 else 0) = I i := by
    by_cases h : i = j
    · subst i; simp [dec, Nat.sub_add_cancel hj]
    · simp [dec, h]
  simpa [weight, Finset.sum_add_distrib] using
    Finset.sum_congr (s₁ := Finset.univ) rfl (fun i _ ↦ e i)

/-- Only the origin has total dimension zero. -/
theorem weight_eq_zero (I : Degree n) : weight I = 0 ↔ I = 0 := by
  simp [weight, funext_iff]

/-- Ordered chains in the product, one per multi-index. -/
abbrev Chains (n : ℕ) := Degree n → List (List (Block n))

/-- The prescribed boundary of a product cell. -/
noncomputable def shell (c : Chains n) (I : Degree n) : List (List (Block n)) :=
  (Finset.univ : Finset (Fin n)).toList.flatMap fun j ↦
    if 0 < I j then c (dec I j) ++ (c (dec I j)).map (List.map (flip j)) else []

/-- Evaluate the boundary as a sum over the sphere factors. -/
theorem pair_shell (c : Chains n) (I : Degree n) (h : List (Block n) → ZMod 2) :
    pair (shell c I) h = ∑ j : Fin n,
      if 0 < I j then pair (c (dec I j)) h +
        pair (c (dec I j)) (fun l ↦ h (l.map (flip j))) else 0 := by
  rw [shell, pair_flat, ← List.sum_toFinset _ (Finset.nodup_toList _), Finset.toList_toFinset]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  split
  · rw [pair_append, pair_map]
  · rfl

/-- Only the chains in codimension one affect the boundary formula. -/
theorem pair_shell_eq {c d : Chains n} (I : Degree n)
    (he : ∀ j, 0 < I j → c (dec I j) = d (dec I j)) (h : List (Block n) → ZMod 2) :
    pair (shell c I) h = pair (shell d I) h := by
  rw [pair_shell, pair_shell]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  split
  · rw [he j (by assumption)]
  · rfl

private theorem dec_comm (I : Degree n) (i j : Fin n) :
    dec (dec I i) j = dec (dec I j) i := by
  funext k
  simp only [dec]
  split_ifs <;> rfl

private theorem flip_comm (i j : Fin n) :
    (flip i ∘ flip j : Block n → Block n) = flip j ∘ flip i := by
  funext x k
  simp only [flip, Function.comp_apply]
  split_ifs <;> rfl

private theorem flip_twice (i : Fin n) : (flip i ∘ flip i : Block n → Block n) = id := by
  funext x k
  simp only [flip, Function.comp_apply, id_eq]
  split_ifs <;> simp

private theorem symmetric_zero {α : Type} [Fintype α] (F : α → α → ZMod 2)
    (hs : ∀ i j, F i j = F j i) (hd : ∀ i, F i i = 0) :
    ∑ i, ∑ j, F i j = 0 := by
  rw [← Fintype.sum_prod_type' F]
  apply Finset.sum_involution (fun p _ ↦ p.swap)
  · rintro ⟨i, j⟩ _
    exact (congrArg (F i j + ·) (hs j i)).trans (ZModModule.add_self _)
  · rintro ⟨i, j⟩ _ h he
    have e : j = i := congrArg Prod.fst he
    subst j
    exact h (hd i)
  · exact fun _ _ ↦ rfl
  · exact fun _ _ ↦ Finset.mem_univ _

private def tile (c : Chains n) (I : Degree n) (h : List (Block n) → ZMod 2) (i j : Fin n) :
    ZMod 2 :=
  if 0 < I i then
    if 0 < dec I i j then
      let d := c (dec (dec I i) j)
      pair d h + pair d (fun l ↦ h (l.map (flip j))) +
        (pair d (fun l ↦ h (l.map (flip i))) +
          pair d (fun l ↦ h ((l.map (flip j)).map (flip i))))
    else 0
  else 0

private theorem tile_symmetric (c : Chains n) (I : Degree n) (h : List (Block n) → ZMod 2)
    (i j : Fin n) : tile c I h i j = tile c I h j i := by
  by_cases he : i = j
  · rw [he]
  have hd : dec I i j = I j := by simp [dec, Ne.symm he]
  have hd' : dec I j i = I i := by simp [dec, he]
  simp only [tile, hd, hd', dec_comm I i j, List.map_map, flip_comm i j]
  split_ifs <;> abel

private theorem tile_diag (c : Chains n) (I : Degree n) (h : List (Block n) → ZMod 2)
    (i : Fin n) : tile c I h i i = 0 := by
  simp only [tile, List.map_map, flip_twice, List.map_id]
  split_ifs
  · rw [add_comm (pair _ (fun l ↦ h (l.map (flip i)))), ZModModule.add_self]
  all_goals rfl

/-- If the chains in the previous dimension have the prescribed boundaries,
then the proposed boundary is a cycle. -/
theorem shell_cycle {c : Chains n} (I : Degree n) (hc : c 0 = [[default]])
    (hb : ∀ i, 0 < I i → dec I i ≠ 0 → ∀ h,
      pair (c (dec I i)) (cob h) = pair (shell c (dec I i)) h)
    (h : List (Block n) → ZMod 2) : pair (shell c I) (cob h) = 0 := by
  rw [pair_shell]
  refine Eq.trans ?_ (symmetric_zero (tile c I h) (tile_symmetric c I h) (tile_diag c I h))
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  by_cases hi : 0 < I i
  · rw [ite_eq_left hi]
    simp_rw [cob_map]
    by_cases hz : dec I i = 0
    · simp [hz, hc, tile, cob, pair, faces, ZModModule.add_self]
    rw [hb i hi hz, hb i hi hz, pair_shell, pair_shell, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    simp only [tile, ite_eq_left hi]
    split <;> simp
  · simp [tile, hi]

end TopologyByExample.OpenProblems.Solutions.CantorOrbit
