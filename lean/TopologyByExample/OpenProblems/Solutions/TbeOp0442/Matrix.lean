/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Interface
import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Blocks

/-!
# Matrix coloring at the second uncountable ordinal

Embed the ordinals in a Boolean cube with ℵ₁ coordinates. For each tuple,
finitely many bits distinguish its entries. Code the chosen coordinates and
a table of outputs on pairs of bit strings by a countable ordinal. The
constant-block coloring then realizes every finite matrix of natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo MooreLSpace

/-- Coordinate sets equipped with countably many choices of payload for each set. -/
private theorem small_sigma (D : Finset Ω → Type) [∀ s, Countable (D s)] :
    #(Σ s : Finset Ω, D s) ≤ #Ω := by
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans (mul_le_of_le (aleph0_le_mk _)
    (mk_finset_of_infinite Ω).le ?_)
  exact ciSup_le' fun _ ↦ mk_le_aleph0.trans (aleph0_le_mk _)

private abbrev Table := Σ s : Finset Ω, ((↥s → Bool) × (↥s → Bool) → ℕ)

private abbrev Scheme (k : ℕ) := Σ s : Finset Ω, (Fin k → ↥s → Bool)

private def bits (z : Omega2 ↪ (Ω → Bool)) (s : Finset Ω) (x : Omega2) (t : s) :=
  z x t.val

private theorem scheme_exists (z : Omega2 ↪ (Ω → Bool)) {k : ℕ} (a : Fin k → Omega2)
    (ha : Function.Injective a) :
    ∃ q : Scheme k, Function.Injective q.2 ∧ ∀ i, bits z q.1 (a i) = q.2 i := by
  classical
  have aux (p : Fin k × Fin k) : ∃ t : Ω, p.1 ≠ p.2 → z (a p.1) t ≠ z (a p.2) t := by
    by_cases h : p.1 = p.2
    · exact ⟨⊥, fun hn ↦ (hn h).elim⟩
    obtain ⟨t, ht⟩ := Function.ne_iff.mp (z.injective.ne (ha.ne h))
    exact ⟨t, fun _ ↦ ht⟩
  choose f hf using aux
  let s := Finset.univ.image f
  refine ⟨⟨s, bits z s ∘ a⟩, ?_, fun _ ↦ rfl⟩
  intro i j h
  by_contra hn
  exact hf (i, j) hn (congrFun h ⟨_, Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩)

private theorem high_fiber {D : Type} (hD : #D ≤ #Ω) (f : Omega2 → D) :
    ∃ q, ∀ ξ, ∃ η, ξ < η ∧ f η = q := by
  have lt : lift.{0} #D < lift.{0} (cof Omega2) := by
    rw [lift_id, lift_id, cof_omega2]
    exact hD.trans_lt (by rw [mk_countable_ordinals]; exact lt_succ _)
  have hs : IsStationary (⋃ q, f ⁻¹' {q}) :=
    IsStationary.univ.mono fun x _ ↦ mem_iUnion.mpr ⟨f x, rfl⟩
  obtain ⟨q, hq⟩ := (isStationary_iUnion_iff aleph0_lt_cof_omega2.ne' lt).mp hs
  refine ⟨q, fun ξ ↦ ?_⟩
  obtain ⟨ξ', hξ⟩ := exists_gt ξ
  obtain ⟨η, he, hη⟩ := hq.isCofinal ξ'
  exact ⟨η, hξ.trans_le hη, he⟩

/-- The finite matrix coloring on the second uncountable ordinal. -/
public theorem exists_matrixColor : ∃ c, MatrixColor c := by
  classical
  obtain ⟨z⟩ : Nonempty (Omega2 ↪ (Ω → Bool)) := by
    apply (Cardinal.le_def _ _).mp
    rw [mk_omega2, ← Cardinal.power_def, mk_bool, mk_countable_ordinals]
    exact succ_le_of_lt (cantor _)
  obtain ⟨g, hg⟩ := exists_block_color
  obtain ⟨e⟩ : Nonempty (Table ↪ Ω) :=
    (Cardinal.le_def _ _).mp (small_sigma fun s ↦ (↥s → Bool) × (↥s → Bool) → ℕ)
  have : Nonempty Table := ⟨⟨∅, fun _ ↦ 0⟩⟩
  let val (t : Table) (x y : Omega2) := t.2 (bits z t.1 x, bits z t.1 y)
  refine ⟨fun x y ↦ val (Function.invFun e (g x y)) x y, ?_⟩
  intro k S a high inj H
  choose b hb hξ ht using high
  choose q hq hbits using fun ξ ↦ scheme_exists z (a (b ξ)) (inj _ (hb ξ))
  obtain ⟨⟨s, u⟩, hu⟩ := high_fiber (small_sigma fun s ↦ Fin k → ↥s → Bool) q
  have spec (ξ) (he : q ξ = ⟨s, u⟩) : Function.Injective u ∧
      ∀ i, bits z s (a (b ξ) i) = u i := by
    have h : Function.Injective (q ξ).2 ∧ ∀ i, bits z (q ξ).1 (a (b ξ) i) = (q ξ).2 i :=
      ⟨hq ξ, hbits ξ⟩
    rw [he] at h
    exact h
  obtain ⟨ξ, -, he⟩ := hu (Classical.arbitrary _)
  have hinj := (spec ξ he).1
  let w (p : Fin k × Fin k) := (u p.1, u p.2)
  have hw : Function.Injective w := fun _ _ h ↦
    Prod.ext (hinj (congrArg Prod.fst h)) (hinj (congrArg Prod.snd h))
  let t : Table := ⟨s, Function.extend w (Function.uncurry H) (fun _ ↦ 0)⟩
  let R (B : Finset Omega2) := ∃ ξ, q ξ = ⟨s, u⟩ ∧ b ξ ∈ B ∧ ∀ i, a (b ξ) i ∈ B
  have hR (ξ) : ∃ B, R B ∧ ∀ y ∈ B, ξ < y := by
    obtain ⟨η, hη, huη⟩ := hu ξ
    refine ⟨insert (b η) (Finset.univ.image (a (b η))), ⟨η, huη, by simp,
      fun i ↦ Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ i))⟩, ?_⟩
    intro y hy
    rcases Finset.mem_insert.mp hy with rfl | hy
    · exact hη.trans (hξ η)
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hy
    exact hη.trans (ht η i)
  obtain ⟨A, B, ⟨α, hα, ha, ha'⟩, ⟨β, hβ, hb', hb''⟩, hG⟩ := hg R hR (e t)
  refine ⟨b α, hb α, b β, hb β, (hG _ ha _ hb').1,
    fun i j ↦ (hG _ (ha' i) _ (hb'' j)).1, fun i j ↦ ?_⟩
  change val (Function.invFun e (g _ _)) (a (b α) i) (a (b β) j) = H i j
  rw [(hG _ (ha' i) _ (hb'' j)).2, Function.leftInverse_invFun e.injective t]
  change t.2 (bits z s (a (b α) i), bits z s (a (b β) j)) = H i j
  rw [(spec α hα).2, (spec β hβ).2]
  exact hw.extend_apply (Function.uncurry H) (fun _ ↦ 0) (i, j)

end TopologyByExample.OpenProblems.Solutions.TbeOp0442
