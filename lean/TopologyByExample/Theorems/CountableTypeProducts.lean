/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter
import Mathlib.Tactic.TypeStar

/-!
# Products of compact sets of countable character

The neighbourhood filter of a product of compact sets is the product
of their neighbourhood filters. This yields countable product theorems
without separation hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]
  {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- For an arbitrary family of compact sets, taking neighbourhood filters
commutes with taking the product. -/
theorem nhdsSet_pi_of_isCompact {K : ∀ i, Set (A i)} (hk : ∀ i, IsCompact (K i)) :
    𝓝ˢ (univ.pi K) = Filter.pi (fun i ↦ 𝓝ˢ (K i)) := by
  refine le_antisymm (nhdsSet_le.mpr fun x hx ↦ ?_) (le_iff_ultrafilter.mpr fun F hf ↦ ?_)
  · rw [nhds_pi]
    exact Filter.pi_mono fun i ↦ nhds_le_nhdsSet (hx i trivial)
  have h (i : ι) : ∃ x ∈ K i, ↑(F.map (Function.eval i)) ≤ 𝓝 x := by
    by_contra! hnone
    have hd := (hk i).disjoint_nhdsSet_right.mpr fun x hx ↦
      Ultrafilter.disjoint_iff_not_le.mpr (hnone x hx)
    exact Ultrafilter.disjoint_iff_not_le.mp hd (Filter.le_pi.mp hf i)
  choose x hx hlim using h
  have hfx : ↑F ≤ 𝓝 x := by
    rw [nhds_pi]
    exact Filter.le_pi.mpr hlim
  exact hfx.trans (nhds_le_nhdsSet (fun i _ ↦ hx i))

/-- Products of countably many compact sets of countable outer character
again have countable outer character. -/
theorem countableCharacter_pi [Countable ι] {K : ∀ i, Set (A i)} (hk : ∀ i, IsCompact (K i))
    (hb : ∀ i, (𝓝ˢ (K i)).IsCountablyGenerated) : (𝓝ˢ (univ.pi K)).IsCountablyGenerated := by
  rw [nhdsSet_pi_of_isCompact hk]
  infer_instance

namespace CountableTypeSpace

/-- Countable products preserve countable type. -/
theorem pi [Countable ι] (h : ∀ i, CountableTypeSpace (A i)) : CountableTypeSpace (∀ i, A i) := by
  intro K hk
  choose L hs hl hb using fun i ↦ h i _ (hk.image (continuous_apply i))
  exact ⟨univ.pi L, fun x hx i _ ↦ hs i (mem_image_of_mem _ hx),
    isCompact_univ_pi hl, countableCharacter_pi hl hb⟩

/-- A countable power has countable type exactly when its base does. -/
theorem power_iff : CountableTypeSpace (ℕ → X) ↔ CountableTypeSpace X :=
  ⟨fun h ↦ h.retract (continuous_apply 0) (isOpenMap_eval 0)
    (g := fun x _ ↦ x) (continuous_pi fun _ ↦ continuous_id) (fun _ ↦ rfl),
   fun h ↦ pi fun _ ↦ h⟩

/-- Products of two spaces of countable type have countable type. -/
theorem prod (hx : CountableTypeSpace X) (hy : CountableTypeSpace Y) :
    CountableTypeSpace (X × Y) := by
  intro K hk
  obtain ⟨L, hs, hl, hb⟩ := hx _ (hk.image continuous_fst)
  obtain ⟨M, ht, hm, hc⟩ := hy _ (hk.image continuous_snd)
  refine ⟨L ×ˢ M, fun z hz ↦ ⟨hs (mem_image_of_mem _ hz), ht (mem_image_of_mem _ hz)⟩,
    hl.prod hm, ?_⟩
  rw [hl.nhdsSet_prod_eq hm]
  infer_instance

/-- Nonempty products reflect countable type in both factors. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    CountableTypeSpace (X × Y) ↔ CountableTypeSpace X ∧ CountableTypeSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact ⟨fun h ↦ ⟨h.retract continuous_fst isOpenMap_fst
    (g := fun z ↦ (z, y)) (continuous_id.prodMk continuous_const) (fun _ ↦ rfl),
    h.retract continuous_snd isOpenMap_snd
      (g := fun z ↦ (x, z)) (continuous_const.prodMk continuous_id) (fun _ ↦ rfl)⟩,
    fun h ↦ h.1.prod h.2⟩

end CountableTypeSpace

namespace HasCompactSetOfCountableCharacter

/-- A countable product of nonempty compact witnesses is another such witness. -/
theorem pi [Countable ι] (h : ∀ i, HasCompactSetOfCountableCharacter (A i)) :
    HasCompactSetOfCountableCharacter (∀ i, A i) := by
  choose K hn hk hb using h
  choose x hx using hn
  exact ⟨univ.pi K, ⟨x, fun i _ ↦ hx i⟩, isCompact_univ_pi hk, countableCharacter_pi hk hb⟩

/-- A countable power has a nonempty compact witness exactly when its base does. -/
theorem power_iff :
    HasCompactSetOfCountableCharacter (ℕ → X) ↔ HasCompactSetOfCountableCharacter X :=
  ⟨fun h ↦ h.image (continuous_apply 0) (isOpenMap_eval 0), fun h ↦ pi fun _ ↦ h⟩

/-- Existence in a product needs no nonemptiness conditions on the factors. -/
theorem prod_iff : HasCompactSetOfCountableCharacter (X × Y) ↔
    HasCompactSetOfCountableCharacter X ∧ HasCompactSetOfCountableCharacter Y := by
  refine ⟨fun h ↦ ⟨h.image continuous_fst isOpenMap_fst, h.image continuous_snd isOpenMap_snd⟩, ?_⟩
  rintro ⟨⟨K, hn, hk, hb⟩, ⟨L, hm, hl, hc⟩⟩
  refine ⟨K ×ˢ L, hn.prod hm, hk.prod hl, ?_⟩
  rw [hk.nhdsSet_prod_eq hl]
  infer_instance

end HasCompactSetOfCountableCharacter
end TopologyByExample
