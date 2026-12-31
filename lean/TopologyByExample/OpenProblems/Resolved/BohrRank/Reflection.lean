/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Control
public import Mathlib.Data.Finsupp.Encodable

/-!
# Reflecting finite-index conditions to countable subgroups

If no finite-index subgroup satisfies a condition, each tuple of
characters has a common zero witnessing failure. Compactness reduces
each tuple length to finitely many witnesses, which fit together
inside a countable subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRank

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)
open BohrLocal

variable {D : Type} [AddCommGroup D] {N : ℕ} [NeZero N]

theorem countable_hull {S : Set D} (hs : S.Countable) :
    ∃ L : AddSubgroup D, Countable L ∧ S ⊆ L := by
  have : Countable S := hs.to_subtype
  let f : (S →₀ ℤ) →+ D := Finsupp.liftAddHom (fun x ↦ zmultiplesHom D x.val)
  refine ⟨f.range, (countable_range f).to_subtype, fun x hx ↦ ?_⟩
  exact ⟨Finsupp.single (⟨x, hx⟩ : S) 1, by simp [f]⟩

theorem reflection (hD : ∀ x : D, N • x = 0) (P : D → Prop)
    (h : ∀ L : AddSubgroup D, Countable L →
      ∃ M : AddSubgroup L, M.FiniteIndex ∧ ∀ x ∈ M, P x.val) :
    ∃ M : AddSubgroup D, M.FiniteIndex ∧ ∀ x ∈ M, P x := by
  classical
  by_contra! hn
  have finite (n : ℕ) : ∃ S : Finset D, ∀ y : Fin n → Dual D, ∃ x ∈ S, x ∈ K y ∧ ¬ P x := by
    let V (x : D) := {y : Fin n → Dual D | x ∈ K y ∧ ¬ P x}
    have ho (x) : IsOpen (V x) := by
      rw [isOpen_iff_mem_nhds]
      rintro y ⟨hy, hx⟩
      have he : ∀ᶠ z in 𝓝 y, ∀ i, z i x = 0 := by
        refine Filter.eventually_all.mpr fun i ↦ ?_
        exact (((continuous_apply i).tendsto y).eventually (eval_fixed hD x (y i))).mono
          fun _ e ↦ e.trans (mem_K.mp hy i)
      exact he.mono fun _ e ↦ ⟨mem_K.mpr e, hx⟩
    have hc : Set.univ ⊆ ⋃ x, V x := by
      intro y _
      obtain ⟨x, hx, he⟩ := hn (K y) (index_bound hD y).1
      exact mem_iUnion.mpr ⟨x, hx, he⟩
    obtain ⟨S, hs⟩ := isCompact_univ.elim_finite_subcover V ho hc
    refine ⟨S, fun y ↦ ?_⟩
    obtain ⟨x, hx, he⟩ := mem_iUnion₂.mp (hs (mem_univ y))
    exact ⟨x, hx, he⟩
  choose S hs using finite
  obtain ⟨L, hl, hL⟩ := countable_hull
    (countable_iUnion (fun n ↦ (S n).finite_toSet.countable))
  obtain ⟨M, _, hm⟩ := h L hl
  obtain ⟨n, z, hz⟩ := define_kernel M
  have extend_all (i) : ∃ b : Dual D, ∀ x : L, b x.val = z i x :=
    BohrRetract.extend L.subtype (z i) (by rw [L.ker_subtype]; exact bot_le)
  choose y hy using extend_all
  obtain ⟨x, hx, hk, hp⟩ := hs n y
  have hxl : x ∈ L := hL (mem_iUnion.mpr ⟨n, hx⟩)
  apply hp (hm ⟨x, hxl⟩ ?_)
  rw [← hz]
  exact mem_K.mpr fun i ↦ (hy i _).symm.trans (mem_K.mp hk i)

end TopologyByExample.OpenProblems.Resolved.BohrRank
