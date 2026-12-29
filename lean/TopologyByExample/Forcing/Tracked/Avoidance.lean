/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.LineCover
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Tracked.Saturation
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Tracks avoiding a closed set of branches

Follow a line that avoids the given closed set from a countable height on,
holding the first point fixed until that height. The track eventually agrees
with its original branch in every countable projection. Saturation therefore
ensures eventual adherence to each countable set of ends adhering to the
original branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H G p a i t : ZFSet.{u}}

private theorem Avoids.choose (ht : Avoids V G p a i) :
    ∃ t ∈ V, ZFSet.IsFunc (aleph1In V) (branches V) t ∧ ∀ c ∈ aleph1In V,
      c ∈ a ∧ apply t c = mark p a i ∨ a ⊆ c ∧ apply t c = mark p c i := by
  have hp := (nodes_path ht.node).mem
  have ha := trans aleph1In_mem ht.height
  have hi := trans (omega_mem (M := V)) ht.value
  have hd : Definable2 V fun c x ↦
      c ∈ a ∧ x = mark p a i ∨ a ⊆ c ∧ x = mark p c i := by
    unfold mark
    zfdef
  refine exists_selector_of_definable aleph1In_mem branches_mem hd fun c hc ↦ ?_
  have ho := isOrdinal_aleph1In.mem hc
  rcases ho.mem_trichotomous (isOrdinal_aleph1In.mem ht.height) with hca | rfl | hac
  · exact ⟨_, ht.branch ht.height (fun _ h ↦ h), .inl ⟨hca, rfl⟩⟩
  · exact ⟨_, ht.branch hc (fun _ h ↦ h), .inr ⟨fun _ h ↦ h, rfl⟩⟩
  · exact ⟨_, ht.branch hc (ho.subset_of_mem hac), .inr ⟨ho.subset_of_mem hac, rfl⟩⟩

private theorem Avoids.adheres (ht : Avoids V G p a i) (hs : Saturated V H)
    (h : Splits V H (aleph1In V)) (hf : ZFSet.IsFunc (aleph1In V) (branches V) t)
    (he : ∀ c ∈ aleph1In V, c ∈ a ∧ apply t c = mark p a i ∨
      a ⊆ c ∧ apply t c = mark p c i)
    (D) (hD : D ∈ V) (hd : D ⊆ ends V) (hc : IsCountableIn V D) (hp : (space V H).Adh D p) :
    ∃ b ∈ aleph1In V, ∀ c ∈ aleph1In V, b ∈ c → (space V H).Adh D (apply t c) := by
  obtain ⟨u, hu, hcl⟩ := hs D hD hd hc
  obtain ⟨b, hb, hab, hub⟩ := exists_mem_aleph1In_above ht.height hu
  have ho := isOrdinal_aleph1In (M := V)
  have hm := trans aleph1In_mem hu
  have hu' := ho.subset_of_mem hu
  have hp' : Near V H u D p := near_down h.mem hm aleph1In_mem hu' hp
  refine ⟨b, hb, fun c hc hbc ↦ ?_⟩
  have ht' := mem_paths.mpr (mem_branches.mp (apply_mem_codomain hf hc)).1
  refine hcl _ ht' (near_congr (h.sub hu') hm (ho.mem hu)
    (mem_paths.mpr (nodes_path ht.node)) ht' ?_ hp')
  have hoc := ho.mem hc
  have e := ((he c hc).resolve_left fun h ↦ ZFSet.mem_asymm (hoc.mem_trans hab hbc) h.1).2
  rw [e, mark_restrict (ZFSet.mem_asymm (hoc.mem_trans hub hbc))]

/-- At every point of a closed set of branches, there is an avoiding track
whose bounded parts can be separated from the closed set by clopens. -/
theorem Lines.track (hl : Lines V H (aleph1In V)) (hs : Saturated V H)
    (h : Splits V H (aleph1In V)) :
    ∀ G ∈ V, (space V H).Closed G → G ⊆ (space V H).R → ∀ p ∈ G,
      ∃ t ∈ V, ZFSet.IsFunc (aleph1In V) (space V H).R t ∧
        (∀ D ∈ V, D ⊆ (space V H).X → IsCountableIn V D → (space V H).Adh D p →
          ∃ a ∈ aleph1In V, ∀ c ∈ aleph1In V, a ∈ c → (space V H).Adh D (apply t c)) ∧
        ∀ d ∈ aleph1In V, ∃ W ∈ V, (space V H).Clopen W ∧ (∀ x ∈ W, x ∉ G) ∧
          ∀ c ∈ d, apply t c ∈ W := by
  intro G hG hg hr p hp
  obtain ⟨a, i, ht⟩ := hl.exists_avoiding h hG hg hr (hr hp)
  obtain ⟨t, hm, hf, he⟩ := ht.choose
  refine ⟨t, hm, hf, ht.adheres hs h hf he, fun d hd ↦ ?_⟩
  obtain ⟨W, hw, hw', hwg, hwx, hcover⟩ := ht.cover hl h hg d hd
  refine ⟨W, hw, hw', hwg, fun c hc ↦ ?_⟩
  rcases he c (mem_aleph1_trans hc hd) with ⟨_, e⟩ | ⟨hac, e⟩
  · exact e.symm ▸ hwx
  · exact e.symm ▸ hcover c (ZFSet.mem_insert_of_mem _ hc) hac

end TopologyByExample.Forcing.Tracked
