/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchCarrier
public import TopologyByExample.Spaces.FibrePatchExceptions

/-!
# Expanding whole label slices

An open set containing one label on the carrier also contains all
nearby labels in each full fibre except at countably many codes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.Carrier

open Set Topology TopologicalSpace Filter

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] [Nontrivial Y]
  (D : Carrier Y)

/-- Except over countably many full fibres, an expanded label slice
meets every open condition whose closure contains that label. -/
theorem expanded (h : D.system.Rich) {G : Set D.Space} (hg : IsOpen G)
    {b : Y} (he : ∀ x : D.Space, D.system.label x.val = b → x ∈ G)
    {U : Set Y} (hb : b ∈ closure U) :
    ∃ E : Set Code, E.Countable ∧ ∀ a ∈ D.system.fullCodes D.region, a ∉ E →
      a ∈ D.system.code '' (Subtype.val '' G ∩ D.system.label ⁻¹' U) := by
  let F := (Subtype.val : D.Space → D.system.Space) '' Gᶜ
  have hf : IsClosed F := D.embedding.isClosedMap _ hg.isClosed_compl
  have hn : ∀ x ∈ F, D.system.label x ≠ b := by
    rintro _ ⟨x, hx, rfl⟩ hx'
    exact hx (he x hx')
  refine ⟨_, h.missing hf hn, fun a ha hh ↦ ?_⟩
  obtain ⟨k, hk⟩ := not_forall.mp fun e ↦ hh (mem_iInter.mpr e)
  obtain ⟨y, hy, hu⟩ := mem_closure_iff.mp hb _ (base_open b k) (base_mem b k)
  let x : D.Space := ⟨D.system.point (a, y), ha y⟩
  have hx : x ∈ G := by
    by_contra hx
    exact hk (subset_closure ⟨x.val, ⟨mem_image_of_mem Subtype.val hx, hy⟩, rfl⟩)
  exact ⟨x.val, ⟨mem_image_of_mem Subtype.val hx, hu⟩, rfl⟩

theorem limit_expanded (h : D.system.Rich) {G : ℕ → Set D.Space}
    (hg : ∀ n, IsOpen (G n)) (ha : Antitone G) {y : Y} {b : ℕ → Y}
    (he : ∀ n, ∀ x : D.Space, D.system.label x.val = b n → x ∈ G n)
    (hb : ∀ n, b n ∈ closure (base y n)) : (⋂ n, closure (G n)).Nonempty := by
  choose E hc hp using fun n ↦ D.expanded h (hg n) (he n) (hb n)
  let A (n : ℕ) := Subtype.val '' G n ∩ D.system.label ⁻¹' base y n
  have hu : ¬(⋂ n, closure (D.system.code '' A n)).Countable := by
    intro hh
    obtain ⟨a, ha, hn⟩ := outside D.many (hh.union (countable_iUnion hc))
    exact hn (Or.inl (mem_iInter.mpr fun n ↦ subset_closure
      (hp n a ha fun hm ↦ hn (Or.inr (mem_iUnion.mpr ⟨n, hm⟩)))))
  obtain ⟨u, a, hm, _, ht⟩ := h.selection (A := A) (y := y) (fun _ _ hx ↦ hx.2) hu
  choose v hv hv' using fun n ↦ (hm n).1
  have hi : D.system.point (a, y) ∈ D.region :=
    D.closed.mem_of_tendsto ht (Eventually.of_forall fun n ↦ hv' n ▸ (v n).property)
  let x : D.Space := ⟨_, hi⟩
  have hvx : Tendsto v atTop (𝓝 x) := by
    rw [D.embedding.isInducing.tendsto_nhds_iff, show Subtype.val ∘ v = u from funext hv']
    exact ht
  refine ⟨x, mem_iInter.mpr fun n ↦ ?_⟩
  exact isClosed_closure.mem_of_tendsto hvx ((eventually_ge_atTop n).mono fun k hk ↦
    subset_closure (ha hk (hv k)))

end TopologyByExample.FibrePatches.Carrier
