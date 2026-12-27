/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerWitness
public import TopologyByExample.Theorems.CantorCopies
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.MetricSpace.Perfect

/-!
# A Cantor set avoiding the split bases

The complement of a λ′-set contains a dense Gδ subspace of
Cantor space. This is an uncountable Polish space, hence contains
a compact copy of Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower OpenProblems.Solutions.TbeOp0149

theorem dense_complement (D : Set Cantor) (h : D.Countable) :
    IsGδ Dᶜ ∧ Dense Dᶜ := by
  have : Countable D := h.to_subtype
  have he : Dᶜ = ⋂ d : D, ({d.val}ᶜ : Set Cantor) := by
    ext x
    simp only [mem_compl_iff, mem_iInter, mem_singleton_iff]
    exact ⟨fun h d e ↦ h (e.symm ▸ d.property), fun h hx ↦ h ⟨x, hx⟩ rfl⟩
  rw [he]
  refine ⟨IsGδ.iInter_of_isOpen fun d ↦ isOpen_compl_singleton,
    dense_iInter_of_isOpen (fun d ↦ isOpen_compl_singleton) fun d ↦ ?_⟩
  have : NeBot (𝓝[≠] d.val) :=
    perfectSpace_iff_forall_not_isolated.mp (inferInstance : PerfectSpace Cantor) _
  exact dense_compl_singleton _

theorem avoid (A : SplitSet) :
    ∃ Z : Set Cantor, IsGδ Z ∧ Dense Z ∧ Z ⊆ A.Yᶜ := by
  obtain ⟨d, hd⟩ := exists_dense_seq Cantor
  obtain ⟨F, hf, hs, hy⟩ := A.lambda (range d) (countable_range _)
  let V := ⋂ n, (F n)ᶜ
  have hv : IsGδ V := IsGδ.iInter_of_isOpen fun n ↦ (hf n).isOpen_compl
  have hd' : Dense V :=
    hd.mono fun _ hx ↦ mem_iInter.mpr fun n ↦ disjoint_right.mp (hs n) hx
  obtain ⟨hg, h⟩ := dense_complement (range d) (countable_range _)
  refine ⟨V ∩ (range d)ᶜ, hv.inter hg, hd'.inter_of_Gδ hv hg h, fun x hx hx' ↦ ?_⟩
  obtain ⟨n, hn⟩ := hy x hx' hx.2
  exact mem_iInter.mp hx.1 n hn

theorem cantor_avoids (A : SplitSet) :
    ∃ f : Cantor → Cantor, Continuous f ∧ Injective f ∧ ∀ x, f x ∉ A.Y := by
  obtain ⟨Z, hz, hd, hs⟩ := avoid A
  have : PolishSpace Cantor := {}
  have : PolishSpace Z := hz.polishSpace
  have hn : ¬(univ : Set Z).Countable := by
    intro hu
    have h := countable_univ_iff.mp hu
    obtain ⟨hg, hc⟩ := dense_complement Z h
    obtain ⟨_, hx, hy⟩ := (hd.inter_of_Gδ hz hg hc).nonempty
    exact hy hx
  obtain ⟨f, _, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hn
  exact ⟨Subtype.val ∘ f, continuous_subtypeVal.comp hf, Subtype.val_injective.comp hi,
    fun x ↦ hs (f x).property⟩

end TopologyByExample.MartinPower
