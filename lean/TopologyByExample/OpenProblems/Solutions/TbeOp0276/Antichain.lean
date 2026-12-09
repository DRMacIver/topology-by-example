/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0276.Incomparable
public import TopologyByExample.Theorems.WeakPPoints
public import TopologyByExample.OpenProblems.Definitions

/-!
# Finite Rudin–Keisler antichains of weak P-points on `ℕ`

An OK ultrafilter indexed by an uncountable set is a weak P-point in the combinatorial sense: for
every countable family of free ultrafilters different from it there is one of its members that
belongs to none of them. This is Kunen's observation that OK points are weak P-points (K. Kunen,
*Weak P-points in N\**, 1980, not read), proved here directly for ultrafilters. Transporting the
incomparable OK ultrafilters of `Incomparable` to `ℕ` gives, for every `n`, `n` free weak P-points
on `ℕ` that are pairwise Rudin–Keisler incomparable (a finite case of a theorem of Simon, which we
have not read; the argument is our own).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0276

open TopologyByExample.LinkedFilters TopologyByExample.OpenProblems TopologyByExample.SetTheory

/-- An OK ultrafilter over an uncountable index set avoids every countable family of other free
ultrafilters: some member of it belongs to none of them. -/
theorem IsOKUltrafilter.exists_mem_not_mem {ι α : Type} [Uncountable ι] {u : Ultrafilter α}
    (hu : IsOKUltrafilter ι u) (h : ℕ → Ultrafilter α)
    (hh : ∀ k, (h k : Filter α) ≤ cofinite ∧ h k ≠ u) : ∃ S ∈ u, ∀ k, S ∉ h k := by
  classical
  have hU (k : ℕ) : ∃ U ∈ u, U ∉ h k := by
    by_contra hc
    push Not at hc
    exact (hh k).2 (Ultrafilter.eq_of_le fun s hs ↦ hc s hs)
  choose U hUu hUh using hU
  obtain ⟨V, hV, hVW⟩ := hu (decreasingSequence U) (decreasingSequence_mem hUu)
  have hbad (k : ℕ) : {x : ι | V x ∈ h k}.Finite := by
    by_contra hinf
    obtain ⟨E, hEsub, hEcard⟩ := Set.Infinite.exists_subset_card_eq hinf (k + 1)
    have hE : E.Nonempty := Finset.card_pos.mp (by omega)
    have hmem : finiteIntersection V E ∈ h k :=
      (biInter_finset_mem E).mpr fun x hx ↦ hEsub hx
    have hfin := hVW E hE
    have hW : decreasingSequence U E.card ∈ h k := by
      apply mem_of_superset (inter_mem hmem ((hh k).1 hfin.compl_mem_cofinite))
      intro z hz
      by_contra hzW
      exact hz.2 ⟨hz.1, hzW⟩
    rw [hEcard] at hW
    exact hUh k (mem_of_superset hW fun z hz ↦
      decreasingSequence_subset U k (decreasingSequence_antitone U (Nat.le_succ k) hz))
  have hcount : (⋃ k, {x : ι | V x ∈ h k}).Countable :=
    Set.countable_iUnion fun k ↦ (hbad k).countable
  obtain ⟨x, hx⟩ : (⋃ k, {x : ι | V x ∈ h k})ᶜ.Nonempty := by
    by_contra hne
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hne
    exact not_countable_univ (hne ▸ hcount)
  refine ⟨V x, hV x, fun k hk ↦ hx (mem_iUnion.mpr ⟨k, hk⟩)⟩

/-- For every `n` there are `n` free weak P-points on `ℕ` that are pairwise Rudin–Keisler
incomparable. -/
theorem exists_weakP_rk_antichain (n : ℕ) :
    ∃ w : Fin n → Ultrafilter ℕ, (∀ i, IsFreeUltrafilter (w i) ∧
      ∀ h : ℕ → Ultrafilter ℕ, (∀ k, IsFreeUltrafilter (h k) ∧ h k ≠ w i) →
        ∃ S ∈ w i, ∀ k, S ∉ h k) ∧
      ∀ i j, IsRudinKeislerBelow (w i) (w j) → i = j := by
  classical
  obtain ⟨u, huF, hOK, hinc⟩ := exists_ok_incomparable LinkedMatrix.rowEntry
    (fun x y _ _ h ↦ LinkedMatrix.rowEntry_mono x y h)
    LinkedMatrix.row_finite_excess_intersection LinkedMatrix.rowFilter
    LinkedMatrix.row_matrix_independent LinkedMatrix.rowFilter_le_cofinite
    LinkedMatrix.cardinal_index n
  let e : LinkedMatrix.Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((Cardinal.mk_eq_aleph0 LinkedMatrix.Ground).trans Cardinal.mk_nat.symm))
  have : Uncountable LinkedMatrix.Index := Cardinal.aleph0_lt_mk_iff.mp
    (by rw [LinkedMatrix.cardinal_index]; exact Cardinal.aleph0_lt_continuum)
  refine ⟨fun i ↦ (u i).map e, fun i ↦ ⟨?_, fun h hh ↦ ?_⟩, fun i j ⟨f, hf⟩ ↦ ?_⟩
  · intro s hs
    change e ⁻¹' s ∈ u i
    apply huF i
    apply LinkedMatrix.rowFilter_le_cofinite
    exact mem_cofinite.mpr (by
      simpa only [preimage_compl] using (mem_cofinite.mp hs).preimage e.injective.injOn)
  · exact IsOKUltrafilter.exists_mem_not_mem ((hOK i).map_equiv e) h hh
  · by_contra hij
    apply hinc i j hij (e.symm ∘ f ∘ e)
    have h1 : ((u j).map (e.symm ∘ f ∘ e)) = (((u j).map e).map f).map e.symm := by
      simp only [Ultrafilter.map_map]
    rw [h1, hf, Ultrafilter.map_map, Equiv.symm_comp_self]
    exact Ultrafilter.map_id _

end TopologyByExample.OpenProblems.Solutions.TbeOp0276
