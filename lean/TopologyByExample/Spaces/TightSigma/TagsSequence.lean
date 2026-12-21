/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TightSigma.Tags
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Sequences at incidence tags

The neighbourhood filter at a tag is the supremum of the pure filter
at that tag and the neighbourhood filters at its direct successors.
This describes both convergence to a tag and the restriction of its
neighbourhood filter to a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.TightTags

variable {X : Type} [o : LinearOrder X] [TopologicalSpace X]

local notation "P" => Point X o
local notation "ι" => Point.old (o := o)
local notation "a" => Point.a (o := o)
local notation "b" => Point.b (o := o)
local notation "c" => Point.c (o := o)

private theorem step_nhds (p q r : P) (hq : q ⤳ p) (hr : r ⤳ p)
    (ho : ∀ U : Set P, IsOpen U → q ∈ U → r ∈ U → IsOpen (insert p U)) :
    𝓝 p = pure p ⊔ (𝓝 q ⊔ 𝓝 r) := by
  refine le_antisymm ?_ (sup_le (pure_le_nhds p) (sup_le hq hr))
  intro U hU
  obtain ⟨hp, hq', hr'⟩ := hU
  obtain ⟨V, hV, hv, hqv⟩ := mem_nhds_iff.mp hq'
  obtain ⟨W, hW, hw, hrw⟩ := mem_nhds_iff.mp hr'
  exact mem_of_superset
    ((ho _ (hv.union hw) (.inl hqv) (.inr hrw)).mem_nhds (mem_insert _ _))
    (insert_subset hp (union_subset hV hW))

private theorem nhds_a (x : X) : 𝓝 (a x) = pure (a x) ⊔ 𝓝 (ι x) := by
  rw [step_nhds (a x) _ _ (old_a x) (old_a x) ?_, sup_idem]
  intro U hu hx _
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [show ι ⁻¹' insert (a x) U = ι ⁻¹' U by ext; simp]
    exact hu.1
  · intro y hy
    rcases hy with h | h
    · exact .inr (Point.a.inj h ▸ hx)
    · exact .inr (hu.2.1 y h)
  · exact fun y h ↦ .inr (hu.2.2.1 y (h.resolve_left (by simp)))
  · intro z hz
    obtain ⟨h₁, h₂⟩ := hu.2.2.2 z (hz.resolve_left (by simp))
    exact ⟨.inr h₁, .inr h₂⟩

private theorem nhds_b (x : X) : 𝓝 (b x) = pure (b x) ⊔ 𝓝 (a x) := by
  rw [step_nhds (b x) _ _ (a_b x) (a_b x) ?_, sup_idem]
  intro U hu hx _
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [show ι ⁻¹' insert (b x) U = ι ⁻¹' U by ext; simp]
    exact hu.1
  · exact fun y h ↦ .inr (hu.2.1 y (h.resolve_left (by simp)))
  · intro y hy
    rcases hy with h | h
    · exact .inr (Point.b.inj h ▸ hx)
    · exact .inr (hu.2.2.1 y h)
  · intro z hz
    obtain ⟨h₁, h₂⟩ := hu.2.2.2 z (hz.resolve_left (by simp))
    exact ⟨.inr h₁, .inr h₂⟩

private theorem nhds_c (z : Edge X) :
    𝓝 (c z) = pure (c z) ⊔ (𝓝 (a z.val.1) ⊔ 𝓝 (b z.val.2)) := by
  refine step_nhds (c z) _ _ (left z) (right z) ?_
  intro U hu hx hy
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [show ι ⁻¹' insert (c z) U = ι ⁻¹' U by ext; simp]
    exact hu.1
  · exact fun y h ↦ .inr (hu.2.1 y (h.resolve_left (by simp)))
  · exact fun y h ↦ .inr (hu.2.2.1 y (h.resolve_left (by simp)))
  · intro w hw
    rcases hw with h | h
    · obtain rfl := Point.c.inj h
      exact ⟨.inr hx, .inr hy⟩
    · exact ⟨.inr (hu.2.2.2 w h).1, .inr (hu.2.2.2 w h).2⟩

private theorem nhds_property (Q : Filter P → Prop) (hp : ∀ p, Q (pure p))
    (hs : ∀ F G, Q F → Q G → Q (F ⊔ G)) (ho : ∀ x, Q (map ι (𝓝 x))) (z : P) :
    Q (𝓝 z) := by
  have hOld (x : X) : Q (𝓝 (ι x)) := oldEmbedding.map_nhds_eq x ▸ ho x
  have hA (x : X) : Q (𝓝 (a x)) := by rw [nhds_a]; exact hs _ _ (hp _) (hOld x)
  have hB (x : X) : Q (𝓝 (b x)) := by rw [nhds_b]; exact hs _ _ (hp _) (hA x)
  rcases z with x | x | x | w
  · exact hOld x
  · exact hA x
  · exact hB x
  · rw [nhds_c]
    exact hs _ _ (hp _) (hs _ _ (hA _) (hB _))

/-- Adding the incidence tags preserves the Fréchet–Urysohn property. -/
theorem frechet [FrechetUrysohnSpace X] : FrechetUrysohnSpace P := by
  constructor
  intro A p h
  let Q (F : Filter P) := (F ⊓ 𝓟 A).NeBot →
    ∃ u : ℕ → P, (∀ n, u n ∈ A) ∧ Tendsto u atTop F
  refine nhds_property Q ?_ ?_ ?_ p (mem_closure_iff_nhdsWithin_neBot.mp h)
  · intro z hz
    have hm : {z} ∩ A ∈ (pure z ⊓ 𝓟 A : Filter P) :=
      inter_mem (mem_inf_of_left (mem_pure.mpr rfl))
        (mem_inf_of_right (mem_principal.mpr Subset.rfl))
    obtain ⟨y, hy, hya⟩ := Filter.nonempty_of_mem hm
    have hza : z ∈ A := (mem_singleton_iff.mp hy) ▸ hya
    exact ⟨fun _ ↦ z, fun _ ↦ hza, tendsto_const_pure⟩
  · intro F G hf hg hfg
    rw [inf_sup_right, sup_neBot] at hfg
    rcases hfg with h | h
    · obtain ⟨u, hu, ht⟩ := hf h
      exact ⟨u, hu, ht.mono_right le_sup_left⟩
    · obtain ⟨u, hu, ht⟩ := hg h
      exact ⟨u, hu, ht.mono_right le_sup_right⟩
  · intro x hx
    rw [← map_inf_principal_preimage, map_neBot_iff] at hx
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp
      (mem_closure_iff_nhdsWithin_neBot.mpr (show (𝓝[ι ⁻¹' A] x).NeBot from hx))
    exact ⟨ι ∘ u, hu, tendsto_map.comp ht⟩

/-- Countable generation of neighbourhoods relative to countable subsets
passes through both tag levels and the comparison points. -/
theorem countablyGenerated
    (h : ∀ (x : X) (s : Set X), s.Countable → (𝓝[s] x).IsCountablyGenerated)
    (z : P) (A : Set P) (ha : A.Countable) : (𝓝[A] z).IsCountablyGenerated := by
  let Q (F : Filter P) := (F ⊓ 𝓟 A).IsCountablyGenerated
  refine nhds_property Q ?_ ?_ ?_ z
  · intro p
    unfold Q
    infer_instance
  · intro F G hf hg
    unfold Q at *
    rw [inf_sup_right]
    infer_instance
  · intro x
    have := h x _ (ha.preimage oldEmbedding.injective)
    unfold Q
    rw [← map_inf_principal_preimage]
    exact inferInstanceAs (map ι (𝓝[ι ⁻¹' A] x)).IsCountablyGenerated

/-- The countably generated relative neighbourhood filters give α₁ on the
tagged space. -/
theorem alpha (h : ∀ (x : X) (s : Set X), s.Countable → (𝓝[s] x).IsCountablyGenerated) :
    Alpha.Space .one P :=
  Alpha.of_countably_generated (countablyGenerated h)

end TopologyByExample.TightTags
