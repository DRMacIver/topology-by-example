/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.PatternLift
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Countably many coordinates distinguish separated sets

A point outside the closure of a set has a projected neighborhood meeting at most
one point of that set. If necessary, remove the exceptional point by a further
finite test, also on the chosen countable set of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {Γ D r Y Z : ZFSet.{u}}

/-- Each point of `Z` can be separated from `Y` using only coordinates from `δ`. -/
def Avoids (M : Set ZFSet.{u}) [TransitiveModel M] (δ Y Z : ZFSet.{u}) : Prop :=
  ∀ z ∈ Z, ∃ F ∈ finSubsetsIn M δ, ¬ Hit Y F z

theorem Avoids.mono {δ γ : ZFSet.{u}} (h : Avoids M δ Y Z) (hδ : δ ∈ M) (hγ : γ ∈ M)
    (hs : δ ⊆ γ) : Avoids M γ Y Z := by
  intro z hz
  obtain ⟨F, hF, hn⟩ := h z hz
  exact ⟨F, finSubsets_mono hδ hγ hs hF, hn⟩

/-- Countably many coordinates suffice in one direction. -/
theorem Run.avoids (h : Run M Γ D r) (hp : Predicts M Γ) (d : Rows M r)
    (hY : Y ∈ powersetIn M d.compactum.val) (hZ : Z ∈ powersetIn M d.compactum.val)
    (hy : ∀ y ∈ Y, ¬ Adherent d.compactum.traces Z y)
    (hz : ∀ z ∈ Z, ¬ Adherent d.compactum.traces Y z) :
    ∃ δ ∈ aleph1In M, Avoids M δ Y Z := by
  obtain ⟨hY, sy⟩ := (mem_powersetIn d.compactum.mem).mp hY
  obtain ⟨hZ, sz⟩ := (mem_powersetIn d.compactum.mem).mp hZ
  have he : Avoids M (aleph1In M) Z Y := by
    intro y hy'
    by_contra! hn
    exact hy y hy' ((d.adherent_iff (sy hy') sz).mpr hn)
  obtain ⟨δ, hδ⟩ := hp.exists_projection hY hZ (fun _ h ↦ d.compactum.subset (sy h)) he
  have hδM := trans aleph1In_mem hδ.countable
  refine ⟨δ, hδ.countable, fun z hz' ↦ ?_⟩
  rcases hδ.dichotomy h d (sz hz') with ⟨F, hF, hu⟩ | hr
  · by_cases hn : Hit Y F z
    · obtain ⟨y, hy, ha⟩ := hn
      obtain ⟨huniq, E, hE, he⟩ := hu y hy ha
      refine ⟨F ∪ E, union_mem_finSubsetsIn hδM hF hE, fun ⟨w, hw, heq⟩ ↦ ?_⟩
      obtain rfl := huniq w hw (heq.mono fun _ hi ↦ ZFSet.mem_union.mpr (.inl hi))
      exact he ⟨z, hz', heq.symm.mono (fun _ hi ↦ ZFSet.mem_union.mpr (.inr hi))⟩
    · exact ⟨F, hF, hn⟩
  · exact (hz z hz' (hδ.adherent d (sz hz') hr sy (fun _ _ _ _ h ↦ h))).elim

/-- One countable initial segment works in both directions. -/
theorem Run.mutual_avoidance (h : Run M Γ D r) (hp : Predicts M Γ) (d : Rows M r)
    (hY : Y ∈ powersetIn M d.compactum.val) (hZ : Z ∈ powersetIn M d.compactum.val)
    (hy : ∀ y ∈ Y, ¬ Adherent d.compactum.traces Z y)
    (hz : ∀ z ∈ Z, ¬ Adherent d.compactum.traces Y z) :
    ∃ δ ∈ aleph1In M, Avoids M δ Y Z ∧ Avoids M δ Z Y := by
  obtain ⟨α, ha, h₁⟩ := h.avoids hp d hY hZ hy hz
  obtain ⟨β, hb, h₂⟩ := h.avoids hp d hZ hY hz hy
  obtain ⟨δ, hδ, hα, hβ⟩ := exists_mem_aleph1In_above ha hb
  have hδM := trans aleph1In_mem hδ
  have ho := isOrdinal_aleph1In.mem hδ
  exact ⟨δ, hδ, h₁.mono (trans aleph1In_mem ha) hδM (ho.subset_of_mem hα),
    h₂.mono (trans aleph1In_mem hb) hδM (ho.subset_of_mem hβ)⟩

end TopologyByExample.Forcing.InternalCube.Binary
