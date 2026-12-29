/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PowerSpectrum.Thin

/-!
# Selective ultrafilters covering all infinite sets

For each positive integer and each infinite set of indices we need a
selective ultrafilter containing that set. The ultrafilters for distinct
requests can be taken pairwise inequivalent under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.WideGroups

open PowerSpectrum SelectiveLimits

/-- A positive denominator, coded by its predecessor, and an injection. -/
abbrev Label := ℕ × (ℕ ↪ ℕ)

theorem labels_card : #Label ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id, mk_nat]
  refine mul_le_of_le aleph0_le_continuum aleph0_le_continuum
    ((mk_embedding_le_arrow ℕ ℕ).trans ?_)
  rw [mk_arrow, lift_id, mk_nat]
  exact (power_le_power_right aleph0_le_continuum).trans_eq continuum_power_aleph0

/-- Every infinite set gets a label with every prescribed denominator. -/
def Covers (P : Labels Label) : Prop :=
  ∀ m : ℕ, 0 < m → ∀ S : Set ℕ, S.Infinite → ∃ i, i.1 + 1 = m ∧ S ∈ P.p i

theorem labels (h : 𝔠 = (ℵ₁ : Cardinal.{0})) : ∃ P : Labels Label, Covers P := by
  obtain ⟨D, hd, hsel, hsep⟩ := exists_many h
  obtain ⟨e⟩ : Nonempty (Label ↪ D) := (Cardinal.le_def _ _).mp
    (labels_card.trans ((Cardinal.cantor _).le.trans_eq hd.symm))
  let p (i : Label) := (e i).val.map i.2
  have hf (i : Label) : (p i : Filter ℕ) ≤ cofinite :=
    i.2.injective.tendsto_cofinite.mono_left (hsel _ (e i).property).1
  have hs (i : Label) := selective_map (f := i.2) (hsel _ (e i).property).2 rfl (hf i)
  let P : Labels Label := {
    p := p
    free := hf
    sel := fun i ↦ (hs i).1
    apart := fun {i j} he ↦ e.injective (Subtype.ext
      (hsep _ (e i).property _ (e j).property (((hs i).2.trans he).trans (hs j).2.symm))) }
  refine ⟨P, fun m hm S hS ↦ ?_⟩
  let f := (hS.natEmbedding S).trans (Embedding.subtype _)
  exact ⟨(m - 1, f), Nat.sub_add_cancel hm, Ultrafilter.mem_map.mpr
    (Eventually.of_forall fun n ↦ (hS.natEmbedding S n).property)⟩

theorem infinite_mem {I : Type} (P : Labels I) (i : I) {S : Set ℕ}
    (hs : S ∈ P.p i) : S.Infinite := by
  intro hf
  exact (Filter.nonempty_of_mem (inter_mem hs (P.free i hf.compl_mem_cofinite))).elim
    fun _ hx ↦ hx.2 hx.1

end TopologyByExample.OpenProblems.Resolved.WideGroups
