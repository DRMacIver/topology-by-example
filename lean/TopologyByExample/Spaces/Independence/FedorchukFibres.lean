/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.Captures
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
import all TopologyByExample.Spaces.CompactHausdorffFedorchuk
import TopologyByExample.Theorems.ProductStages

/-!
# Closed fibres at accumulation points of Fedorchuk's compactum

Use the diamond splitting lemma at a stage at which the projection of
the accumulation point is distinct from the projections of a countable
set witnessing accumulation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open Fedorchuk OrdinalCombinatorics ProductStages

private theorem fibre_in_closure (D : FedorchukData) (p : XSet D) {C : Set (XSet D)}
    (hc : C.Countable) (hp : p ∈ closure C) (hn : p ∉ C) :
    ∃ i : Stage, {x : XSet D | Agree i x.val p.val} ⊆ closure C := by
  have diff (x : C) : ∃ j : Stage, x.val.val j ≠ p.val j := by
    by_contra! he
    exact hn ((show x.val = p from Subtype.ext (funext he)) ▸ x.property)
  choose sep hs using diff
  have : Countable C := hc.to_subtype
  obtain ⟨μ, hμ⟩ := exists_bound_of_countable (countable_range sep)
  have hne : C.Nonempty := closure_nonempty_iff.mp ⟨p, hp⟩
  obtain ⟨i, hμi, -, hdec⟩ := D.d.guess_countable_set D.code.toEmbedding false
    (hc.image Subtype.val) (hne.image Subtype.val) μ
  have hcode : ∀ z ∈ decodeSet D false i ∩ XStage D i, ∃ x ∈ C, Agree i z x.val := by
    rintro z ⟨hz, -⟩
    rw [decodeSet, hdec] at hz
    obtain ⟨_, ⟨x, hx, rfl⟩, he⟩ := hz
    exact ⟨x, hx, he⟩
  refine ⟨i, fiber_subset_closure_of_decode D hcode (XSet_subset_XStage D i p.property) ?_⟩
  intro U ho _ hu
  obtain ⟨x, hx, hxc⟩ := mem_closure_iff.mp hp _ (ho.preimage continuous_subtypeVal) hu
  refine ⟨x.val, ⟨hx, ?_, XSet_subset_XStage D i x.property⟩, ?_⟩
  · rw [decodeSet, hdec]
    exact ⟨x.val, ⟨x, hxc, rfl⟩, agree_refl _ _⟩
  exact fun he ↦ hs ⟨x, hxc⟩ (he _ ((hμ (mem_range_self _)).trans hμi))

/-- The projection fibres through any point of Fedorchuk's compactum refine
all its neighbourhoods and capture every set accumulating there. Each fibre
has at least two to the continuum many points. -/
theorem fedorchuk_fibres {d : Diamond} (p : Fedorchuk.Space d) :
    ∃ E : Stage → Set (Fedorchuk.Space d), Captures p E ∧ ∀ i, 2 ^ 𝔠 ≤ #(E i) := by
  let D := chosenData d
  let z : XSet D := p
  let E (i : Stage) := {x : XSet D | Agree i x.val z.val}
  have large (i : Stage) : 2 ^ 𝔠 ≤ #(E i) := by
    rw [Diamond.continuum_hypothesis d]
    exact two_pow_aleph_one_le_mk_fiber D (XSet_subset_XStage D i z.property)
      (fun h ↦ False.elim (Bool.false_ne_true h))
  have hm (i : Stage) : z ∈ E i := agree_refl _ _
  refine ⟨E, ⟨fun i ↦ (isClosed_agree i z.val).preimage continuous_subtypeVal,
    fun _ _ hij _ he ↦ agree_mono hij he, hm, ?_, ?_, ?_⟩, large⟩
  · intro i
    by_contra! no
    have hsub : E i ⊆ {z} := fun x hx ↦ no x hx
    have he := (large i).trans ((mk_le_mk_of_subset hsub).trans_eq (mk_singleton _))
    exact (cantor 𝔠).not_ge (he.trans (one_le_aleph0.trans aleph0_le_continuum))
  · change ∀ U : Set (XSet D), IsOpen U → z ∈ U → ∃ i, E i ⊆ U
    intro U ho hu
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
    obtain ⟨F, hf⟩ := exists_clopen_cyl_subset hv (show z.val ∈ V from hu)
    obtain ⟨i, hi⟩ := exists_bound_of_countable (F.countable_toSet.image Prod.fst)
    exact ⟨i, fun x hx ↦ hf fun a ha ↦ congrFun (hx _ (hi (mem_image_of_mem _ ha))) _⟩
  intro A ha hna
  obtain ⟨C, hca, hc, hpc⟩ := (Fedorchuk.countablyTightSpace d).out A p ha
  obtain ⟨i, hi⟩ := fibre_in_closure D z hc hpc (fun h ↦ hna (hca h))
  exact ⟨i, hi.trans (closure_mono hca)⟩

end TopologyByExample.Independence
