/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.MooreLSpace.Interface
import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Blocks
import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
import TopologyByExample.Spaces.MooreLSpace.Space
import Mathlib.Topology.NatEmbedding

/-!
# A diagonal coloring on the countable ordinals

We use the finite block oscillation theorem from TBE-OP-0326.
See J. T. Moore, *A solution to the L space problem*, J. Amer. Math. Soc.
19 (2006), 717–736, Theorem 4.3 in the author's manuscript
(https://pi.math.cornell.edu/~justin/Ftp/Lspace.pdf).
In each column a countable palette suffices to code all earlier ordinals.
Only paired entries of the two blocks have to realize the requested color.
Thus a single frequency for each row suffices, regardless of block size.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open MooreLSpace

/-- Diagonal entries between two sufficiently high tuples can all have any one
prescribed color. The positions need not enumerate the tuple in increasing order. -/
public theorem exists_diagonal :
    ∃ d : Ω → Ω → Ω, ∀ (k : ℕ) (A : Set (Fin k → Ω)),
      (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ a ∈ A, Function.Injective a) →
      ∀ γ, ∃ a ∈ A, ∃ b ∈ A, (∀ i j, a i < b j) ∧ ∀ i, d (a i) (b i) = γ := by
  classical
  obtain ⟨z, hz⟩ := exists_linearIndependent_omegaOne
  obtain ⟨o, ho⟩ := TbeOp0326.exists_blockOsc
  obtain ⟨U, hU, hopen, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint UnitAddCircle
  choose e he using fun β : Ω ↦ (OmegaOne.countable_Iic β).exists_eq_range nonempty_Iic
  let tag (x : UnitAddCircle) := if h : ∃ n, x ∈ U n then h.choose else 0
  have htag {n : ℕ} {x : UnitAddCircle} (hx : x ∈ U n) : tag x = n := by
    have h : ∃ t, x ∈ U t := ⟨n, hx⟩
    rw [show tag x = h.choose from dite_eq_left h]
    exact hd.eq (not_disjoint_iff.mpr ⟨x, h.choose_spec, hx⟩)
  refine ⟨fun α β ↦ e β (tag (o α β • z α)), ?_⟩
  intro k A hA hinj γ
  choose b hb hgt using fun ξ ↦ hA (max γ ξ)
  have aux (ξ : Ω) (i : Fin k) : ∃ m, e (b ξ i) m = γ := by
    change γ ∈ range (e (b ξ i))
    rw [← he]
    exact (le_max_left _ _).trans (hgt ξ i).le
  choose t ht using aux
  obtain ⟨v, hv⟩ := exists_not_bddAbove_fiber (S := univ) not_bddAbove_univ t
  let B := b '' (univ ∩ t ⁻¹' {v})
  have hB (ξ : Ω) : ∃ a ∈ B, ∀ i, ξ < a i := by
    obtain ⟨η, hη, hlt⟩ := not_bddAbove_iff.mp hv ξ
    exact ⟨b η, ⟨η, hη, rfl⟩, fun i ↦ hlt.trans_le ((le_max_right _ _).trans (hgt η i).le)⟩
  let V := Set.pi univ (fun i ↦ U (v i))
  have hV : IsOpen V := isOpen_set_pi (Set.toFinite _) fun _ _ ↦ hopen _
  have hn : V.Nonempty := ⟨fun i ↦ (hU (v i)).nonempty.choose,
    fun i _ ↦ (hU (v i)).nonempty.choose_spec⟩
  choose N hN using fun ξ ↦ uniformKronecker k (z ∘ b ξ)
    (hz.comp _ (hinj _ (hb ξ))) V hV hn
  obtain ⟨n, h⟩ := exists_not_bddAbove_fiber (S := univ) not_bddAbove_univ N
  have hC (ξ : Ω) : ∃ a ∈ b '' (univ ∩ N ⁻¹' {n}), ∀ i, ξ < a i := by
    obtain ⟨η, hη, hlt⟩ := not_bddAbove_iff.mp h ξ
    exact ⟨b η, ⟨η, hη, rfl⟩, fun i ↦ hlt.trans_le ((le_max_right _ _).trans (hgt η i).le)⟩
  obtain ⟨_, ⟨ξ, hξ, rfl⟩, a, ha, hlt, hs⟩ := ho k k _ _ hC hB n
  obtain ⟨m, hm, hmem⟩ := hN ξ fun i ↦ o (b ξ i) (a 0 i) • z (b ξ i)
  rw [show N ξ = n from hξ.2] at hm
  let r : Fin (n + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  obtain ⟨η, hη, heq⟩ := ha r
  refine ⟨b ξ, hb ξ, a r, heq ▸ hb η, fun i j ↦ hlt i j r, fun i ↦ ?_⟩
  change e (a r i) (tag (o (b ξ i) (a r i) • z (b ξ i))) = γ
  have hmi : o (b ξ i) (a 0 i) • z (b ξ i) + r.val • z (b ξ i) ∈ U (v i) :=
    hmem i (mem_univ _)
  rw [hs, add_smul, htag hmi, ← heq, ← show t η = v from hη.2]
  exact ht η i

end TopologyByExample.OpenProblems.Solutions.TbeOp0442
