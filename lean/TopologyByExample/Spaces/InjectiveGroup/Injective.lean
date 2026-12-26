/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.GroupTopology
public import TopologyByExample.Spaces.InjectiveGroup.Retraction

/-!
# Uniform injectivity for the semidirect product

Each factor admits uniform extension. Since the product uniformity is the
left uniformity, the same holds for the semidirect product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

namespace UniformInjective

theorem prod {Y Z : Type*} [UniformSpace Y] [UniformSpace Z]
    (h : UniformInjective Y) (k : UniformInjective Z) : UniformInjective (Y × Z) := by
  intro X _ A f hf
  obtain ⟨g, hg, he⟩ := h X A _ (uniformContinuous_fst.comp hf)
  obtain ⟨p, hp, hq⟩ := k X A _ (uniformContinuous_snd.comp hf)
  exact ⟨_, hg.prodMk hp, fun a ↦ Prod.ext (he a) (hq a)⟩

theorem pi {ι : Type*} {Y : ι → Type*} [∀ i, UniformSpace (Y i)]
    (h : ∀ i, UniformInjective (Y i)) : UniformInjective (∀ i, Y i) := by
  intro X _ A f hf
  choose g hg he using fun i ↦ h i X A _ (uniformContinuous_pi.mp hf i)
  exact ⟨fun x i ↦ g i x, uniformContinuous_pi.mpr hg, fun a ↦ funext fun i ↦ he i a⟩

end UniformInjective

/-- The semidirect product has injective left uniformity. -/
theorem G.uniformInjective (B : Base) : UniformInjective (G B) :=
  (EventGroup.uniformInjective B.extend).prod (UniformInjective.pi
    (Y := fun _ : ℕ ↦ EventGroup B) (fun _ ↦ EventGroup.uniformInjective B))

end TopologyByExample.InjectiveGroup
