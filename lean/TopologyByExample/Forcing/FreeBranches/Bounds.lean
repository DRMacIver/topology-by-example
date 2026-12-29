/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Responses
import TopologyByExample.Forcing.FreeBranches.Clusters
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Bounding the cost of a response

Fix a stem and a definable family of possible responses, each with a natural number
as its cost. If every finite family of promises admits a response, the costs needed
for families of a fixed length are bounded. Otherwise the cluster of a sequence
of counterexamples admits a response which also works for some late term.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S P e D δ s w : ZFSet.{u}}

/-- A finite bound, uniform in the list of promises of length w. -/
theorem finite_choices (hS : S ∈ V) (hP : P ∈ V) (he : e ∈ V) (hD : D ∈ V)
    (hδ : δ ∈ V) (hs : s ∈ freeParts V S) (hw : w ∈ ZFSet.omega)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hgood : ∀ F ∈ promises V S, ∃ k ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
      R k j ∧ Offers V S P e D δ s F j) :
    ∃ n ∈ ZFSet.omega, ∀ t ∈ finSeqs (boundedSets V S), dom t = w →
      ∃ k ∈ n, ∃ j ∈ ZFSet.omega, R k j ∧ Offers V S P e D δ s (ran t) j := by
  have hω := omega_mem (M := V)
  have hwV := trans hω hw
  have hB := boundedSets_mem hS
  have hT := finSeqs_mem_of_mem hB
  have hF := freeParts_mem hS
  have hPr := promises_mem hS
  have hsV := trans hF hs
  by_contra! hno
  let Bad (n t : ZFSet.{u}) := dom t = w ∧ ∀ k ∈ n, ∀ j ∈ ZFSet.omega, R k j →
    ¬ Offers V S P e D δ s (ran t) j
  have hBad : Definable2 V Bad := by
    unfold Bad Offers
    zfdef [hR]
  obtain ⟨G, hG, hf, hg⟩ := exists_selector_of_definable hω hT hBad fun n hn ↦ by
    obtain ⟨t, ht, hw', hbad⟩ := hno n hn
    exact ⟨t, ht, hw', hbad⟩
  obtain ⟨F, hF', hcl⟩ := exists_cluster hS hw hG hf fun n hn ↦ (hg n hn).1
  obtain ⟨k, hk, j, hj, hkj, a, ha, haj, v, hv, H, hH, hav, hvδ, hHδ, hv', hh, havoid⟩ :=
    hgood F hF'
  obtain ⟨-, hvW, hvf, -⟩ := mem_freeParts.mp hv
  obtain ⟨n, hn, hkn, hn'⟩ := hcl _ (hvf.sep (· ∉ s)) (fun _ h ↦ hvW h.1)
    (fun α h ↦ havoid α h.1 h.2) k hk
  exact (hg n hn).2 k hkn j hj hkj ⟨a, ha, haj, v, hv, H, hH, hav, hvδ, hHδ, hv', hh,
    fun α hα hαs ↦ hn' α ⟨hα, hαs⟩⟩

end TopologyByExample.Forcing.FreeBranches
