/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Theorems.SparseTwin003
import TopologyByExample.Theorems.TinyBundle058

/-!
# Order-four autohomeomorphisms of the Stone–Čech remainder

Two fixed-point-free maps can be distinguished by the fixed points of their
squares. We use rotations of blocks of four, inserting infinitely many blocks of
two in the second permutation. This obstruction applies to arbitrary conjugacies.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter TopologyByExample.BlockPerm TopologyByExample.BetaNatPerm
open scoped Fin.NatCast Cardinal

namespace TopologyByExample.OpenProblems.Resolved.OrderFourConjugacy

private def mixed (m : ℕ) := if m % 2 = 0 then 3 else 1

private theorem four {l : ℕ → ℕ} (hl : ∀ m, l m = 3 ∨ l m = 1)
    (he : ∀ n, l (2 * n) = 3) :
    QagtPartQ3.HasExactOrderHomeo 4 (permHomeo (blockPerm l)) := by
  refine ⟨by decide, ?_, ?_⟩
  · intro p
    have hp : (⇑(blockPerm l))^[4] = id := by
      funext n
      obtain ⟨m, i, rfl⟩ := exists_enc (l := l) n
      have hz : (↑(4 : ℕ) : Fin (l m + 1)) = 0 := by
        apply Fin.natCast_eq_zero.mpr
        rcases hl m with h | h <;> rw [h]
        decide
      rw [blockPerm_iter, hz, add_zero, id]
    apply Subtype.ext
    rw [permHomeo_iterate_val, hp, Ultrafilter.map_id]
  · intro k hk hk'
    have hm : {n | (⇑(blockPerm l))^[k] n ≠ n}.Infinite := by
      apply infinite_moved (M := range (fun n : ℕ => 2 * n))
      · exact infinite_range_of_injective (fun a b h => by simpa using h)
      · rintro _ ⟨n, rfl⟩ hd
        rw [he n] at hd
        exact hk'.not_ge (Nat.le_of_dvd hk hd)
    by_contra! hn
    apply hm
    apply finite_ne_of_map_eq (f' := id)
    intro p
    rw [Ultrafilter.map_id, ← permHomeo_iterate_val, hn p]

private theorem noFixed {l : ℕ → ℕ} (hl : ∀ m, l m = 3 ∨ l m = 1)
    (p : BetaNatRemainder) : permHomeo (blockPerm l) p ≠ p := by
  let c : ℕ → Fin 3 := fun n =>
    ⟨((enc l).symm n).2.val % 2, by omega⟩
  have hchange (m : ℕ) (i : Fin (m + 1)) (h : m = 3 ∨ m = 1) :
      (i + 1).val % 2 ≠ i.val % 2 := by
    rcases h with rfl | rfl <;> revert i <;> decide
  intro hp
  refine map_ne_self_of_coloring (σ := blockPerm l) c ?_ p.val (congrArg Subtype.val hp)
  intro n
  obtain ⟨m, i, rfl⟩ := exists_enc (l := l) n
  rw [blockPerm_enc]
  intro h
  apply hchange _ i (hl m)
  have heq (j : Fin (l m + 1)) : ((enc l).symm (enc l ⟨m, j⟩)).2.val = j.val :=
    congrArg (fun p : Blk l => p.2.val) ((enc l).symm_apply_apply ⟨m, j⟩)
  simpa only [c, heq] using congrArg Fin.val h

private theorem noFixedSquare (p : BetaNatRemainder) :
    permHomeo (blockPerm fun _ => 3) (permHomeo (blockPerm fun _ => 3) p) ≠ p := by
  let l := fun _ : ℕ => 3
  let c : ℕ → Fin 3 := fun n =>
    ⟨((enc l).symm n).2.val / 2, by have := ((enc l).symm n).2.isLt; unfold l at *; omega⟩
  intro hp
  have he := congrArg Subtype.val hp
  rw [permHomeo_val, permHomeo_val, Ultrafilter.map_map] at he
  refine map_ne_self_of_coloring c ?_ p.val he
  intro n
  obtain ⟨m, i, rfl⟩ := exists_enc (l := l) n
  change c (blockPerm l (blockPerm l _)) ≠ _
  rw [blockPerm_enc, blockPerm_enc]
  intro h
  have hne : ∀ j : Fin 4, (j + 1 + 1).val / 2 ≠ j.val / 2 := by decide
  apply hne i
  have heq (j : Fin (l m + 1)) : ((enc l).symm (enc l ⟨m, j⟩)).2.val = j.val :=
    congrArg (fun p : Blk l => p.2.val) ((enc l).symm_apply_apply ⟨m, j⟩)
  simpa only [c, heq] using congrArg Fin.val h

private theorem fixedSquare :
    ∃ p : BetaNatRemainder, permHomeo (blockPerm mixed) (permHomeo (blockPerm mixed) p) = p := by
  let f (n : ℕ) := enc mixed ⟨2 * n + 1, 0⟩
  have hf : Function.Injective f := by
    intro a b h
    have : 2 * a + 1 = 2 * b + 1 := congrArg Sigma.fst ((enc mixed).injective h)
    omega
  obtain ⟨p, hp⟩ := exists_mem_of_infinite (infinite_range_of_injective hf)
  refine ⟨p, Subtype.ext ?_⟩
  rw [permHomeo_val, permHomeo_val, Ultrafilter.map_map]
  apply Ultrafilter.coe_injective
  rw [Ultrafilter.coe_map, ← Filter.map_id (f := (p.val : Filter ℕ))]
  apply Filter.map_congr
  refine Filter.mem_of_superset hp ?_
  rintro _ ⟨n, rfl⟩
  change blockPerm mixed (blockPerm mixed (enc mixed ⟨2 * n + 1, 0⟩)) = _
  rw [blockPerm_enc, blockPerm_enc]
  have hz : (0 + 1 + 1 : Fin (mixed (2 * n + 1) + 1)) = 0 := by
    have h : mixed (2 * n + 1) = 1 := by simp [mixed]
    rw [h]
    decide
  rw [hz]
  rfl

/-- Fixed points of the square distinguish two fixed-point-free homeomorphisms
of the remainder of exact order four. -/
public theorem notConjugate :
    ¬ QagtPartQ3.HartVanMillSameFixedSetFiniteOrderConjugateCh := by
  intro h
  let f := permHomeo (blockPerm fun _ => 3)
  let g := permHomeo (blockPerm mixed)
  have h₁ : ∀ m : ℕ, (fun _ : ℕ => 3) m = 3 ∨ (fun _ : ℕ => 3) m = 1 :=
    fun _ => Or.inl rfl
  have h₂ : ∀ m, mixed m = 3 ∨ mixed m = 1 := by
    intro m
    unfold mixed
    split <;> simp
  have hs : {p | f p = p} = {p | g p = p} := by
    ext p
    exact ⟨fun he => (noFixed h₁ p he).elim, fun he => (noFixed h₂ p he).elim⟩
  obtain ⟨k, hk⟩ := h 4 f g (four h₁ fun _ => rfl)
    (four h₂ fun n => by simp [mixed]) hs
  have he (p : BetaNatRemainder) : f (k.symm p) = k.symm (g p) := by
    rw [← hk]
    simp
  obtain ⟨p, hp⟩ := fixedSquare
  change g (g p) = p at hp
  apply noFixedSquare (k.symm p)
  change f (f (k.symm p)) = k.symm p
  rw [he, he, hp]

/-- The same order-four obstruction works under the continuum hypothesis. -/
public theorem notConjugateOfCH (h : Cardinal.continuum.{0} = ℵ₁) :
    ¬ QagtPartQ3.HartVanMillSameFixedSetFiniteOrderConjugateChConditional :=
  fun hc => notConjugate (hc h)

end TopologyByExample.OpenProblems.Resolved.OrderFourConjugacy
