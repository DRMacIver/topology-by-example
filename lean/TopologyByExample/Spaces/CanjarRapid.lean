/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarPowers
public import TopologyByExample.Theorems.MengerTree
import TopologyByExample.Theorems.MengerNotHurewicz
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Rapid ultrafilters are not Menger

Rapid ultrafilters have increasing enumerations dominating every
function. Thinning a finite initial segment permits strict pointwise
bounds. The enumeration map is continuous on infinite sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open ReznichenkoUltrafilter CoverGames MengerMore ScaleSets

/-- Increasing enumerations of members can exceed any prescribed bounds. -/
def Rapid (p : Ultrafilter ℕ) : Prop :=
  ∀ g : ℕ → ℕ, ∃ f : ℕ → ℕ, StrictMono f ∧ range f ∈ p ∧ ∀ n, g n < f n

variable {p : Ultrafilter ℕ}

/-- Every member of a free ultrafilter is infinite. -/
theorem infinite_member (hp : p.toFilter ≤ cofinite) {s : Set ℕ} (hs : s ∈ p) :
    s.Infinite := by
  intro h
  obtain ⟨k, hk, hk'⟩ := Filter.nonempty_of_mem
    (inter_mem (f := p.toFilter) hs (hp h.compl_mem_cofinite))
  exact hk' hk

/-- Eventual domination by increasing enumerations is equivalent to pointwise strict
domination, since one may remove any finite initial segment of a member. -/
theorem rapid_iff (hp : p.toFilter ≤ cofinite) : Rapid p ↔
    ∀ g : ℕ → ℕ, ∃ f : ℕ → ℕ, StrictMono f ∧ range f ∈ p ∧ g ≤ᶠ[atTop] f := by
  constructor
  · intro h g
    obtain ⟨f, hf, hs, he⟩ := h g
    exact ⟨f, hf, hs, Eventually.of_forall fun n ↦ (he n).le⟩
  intro h g
  obtain ⟨f, hf, hs, he⟩ := h (fun n ↦ g n + 1)
  obtain ⟨N, hn⟩ := eventually_atTop.mp he
  obtain ⟨M, hm⟩ := ((finite_Iio N).image g).bddAbove
  let a := M + 1
  refine ⟨fun n ↦ f (n + a), fun _ _ h ↦ hf (Nat.add_lt_add_right h _), ?_, fun n ↦ ?_⟩
  · have htail : (f '' Iio a)ᶜ ∈ p.toFilter := hp ((finite_Iio _).image _).compl_mem_cofinite
    apply mem_of_superset (inter_mem hs htail)
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    have ha : a ≤ k := le_of_not_gt fun h ↦ hk (mem_image_of_mem f h)
    exact ⟨k - a, congrArg f (Nat.sub_add_cancel ha)⟩
  rcases lt_or_ge n N with hl | hl
  · exact (hm (mem_image_of_mem g hl)).trans_lt
      (show M < f (n + a) from (show M < n + a by unfold a; omega).trans_le
        (hf.id_le _))
  exact lt_of_lt_of_le (show g n < f n from hn n hl) (hf.monotone (Nat.le_add_right _ _))

/-- Any finite choices from the enumeration covers miss a sufficiently fast member. -/
theorem Rapid.not_menger (h : Rapid p) (hp : p.toFilter ≤ cofinite) :
    ¬ Wins .point .fin .sequence (Space p) := by
  intro hw
  let e (x : Space p) : infiniteSupport :=
    ⟨x.val, infinite_member hp (s := ones x.val) x.property⟩
  have he : Continuous e := continuous_subtypeVal.subtype_mk _
  let V (n : ℕ) : Sweep (Space p) := {
    sets := fun m ↦ {x | supportEnum (e x) n ≤ m}
    opened := fun m ↦ (isOpen_discrete (Iic m)).preimage
      ((continuous_apply n).comp (continuous_supportEnum.comp he))
    mono := fun _ _ h _ hm ↦ le_trans hm h
    full := fun x ↦ ⟨supportEnum (e x) n, le_refl (supportEnum (e x) n)⟩ }
  obtain ⟨g, hg⟩ := bounded V hw
  obtain ⟨f, hf, hs, hfg⟩ := h g
  obtain ⟨x, hx⟩ := point hs
  have hen : supportEnum (e x) = f := by
    apply eq_of_strictMono_of_range_eq (strictMono_supportEnum _) hf
    rw [range_supportEnum]
    exact hx
  obtain ⟨n, hn⟩ := hg x
  change supportEnum (e x) n ≤ g n at hn
  rw [hen] at hn
  exact (hfg n).not_ge hn

end TopologyByExample.Canjar
