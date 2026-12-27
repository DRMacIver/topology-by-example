/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductSupports
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Bases

/-!
# Uncountably many nontrivial factors force uncountable pseudocharacter and density

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable [Uncountable I] [∀ i, Nontrivial (X i)]

theorem outside {S : Set I} (h : S.Countable) : ∃ i, i ∉ S :=
  nonempty_compl.mpr fun he ↦ not_countable_univ (α := I) (he ▸ h)

theorem no_gdelta (x : Space b) : ¬ IsGδ ({x} : Set (Space b)) := by
  intro h
  obtain ⟨U, ho, hu⟩ := h.eq_iInter_nat
  choose S hs V _ hm he using fun n ↦
    cylinder ((ho n).mem_nhds (mem_iInter.mp (hu ▸ mem_singleton x) n))
  obtain ⟨i, hi⟩ := outside (countable_iUnion fun n ↦ (hs n).countable)
  choose v hv using fun i ↦ exists_ne (x.val i)
  let y := replaceAt x {i} (finite_singleton i) v
  have hy : y ∈ ({x} : Set (Space b)) := by
    rw [hu]
    refine mem_iInter.mpr fun n ↦ he _ y fun j hj ↦ ?_
    have hn : j ∉ ({i} : Set I) := fun hj' ↦
      hi (mem_iUnion.mpr ⟨n, (show j = i from hj') ▸ hj⟩)
    rw [show y.val j = x.val j from replaceAt_out x _ v hn]
    exact hm n j
  exact hv i ((replaceAt_in x (finite_singleton i) v (mem_singleton i)).symm.trans
    (congrArg (fun z : Space b ↦ z.val i) (show y = x from hy)))

theorem not_separable [∀ i, T1Space (X i)] : ¬ SeparableSpace (Space b) := by
  intro h
  obtain ⟨D, hc, hd⟩ := h.exists_countable_dense
  obtain ⟨i, hi⟩ := outside (hc.biUnion fun x _ ↦ (supp_finite x).countable)
  have hs : D ⊆ {x : Space b | x.val i = b i} :=
    fun x hx ↦ not_not.mp fun h' ↦ hi (mem_iUnion₂.mpr ⟨x, hx, h'⟩)
  obtain ⟨v, hv⟩ := exists_ne (b i)
  obtain ⟨x, hx⟩ := coord_surjective (b := b) i v
  exact hv (hx.symm.trans (closure_minimal hs
    (isClosed_singleton.preimage (continuous_coord i)) (hd x)))

end TopologyByExample.WeakProduct
