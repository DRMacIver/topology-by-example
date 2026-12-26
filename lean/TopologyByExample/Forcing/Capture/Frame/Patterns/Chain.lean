/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Preparation
import TopologyByExample.Forcing.TreePoset.Iso
import all TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# The chain condition of the preparation

For two isomorphic countable elementary submodels that agree on their
intersection, a family in the first and its image in the second have
identical values on the common coordinates. Their union is therefore
a condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

open ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E X a b s t e i j θ K L h : ZFSet.{u}}

variable {wide : Bool}

private theorem iso_compat {hD : D ∈ V} (H : IsoPair V θ K L h)
    (hfix : ∀ x ∈ K, x ∈ L → apply h x = x) (ha : a ∈ (prep hD wide).P)
    (haK : a ∈ K) (hb : apply h a ∈ (prep hD wide).P) : (prep hD wide).Compat a (apply h a) := by
  obtain ⟨-, hs, hc, hcoh⟩ := mem_prep.mp ha
  obtain ⟨-, ht, hc', -⟩ := mem_prep.mp hb
  refine (prep_compat ha hb).mpr ?_
  intro s hsa t htb
  have htL := H.model₂.countable_subset (H.image haK) hc' htb
  obtain ⟨r, hra, rfl⟩ := (H.mem_image haK hc).mp htb
  have hsc := ((mem_assignments hD).mp (hs hsa)).2.2.2
  have hsK := H.model₁.countable_subset haK hc hsa
  have hrK := H.model₁.countable_subset haK hc hra
  obtain ⟨-, htp, htf, htc⟩ := (mem_assignments hD).mp (ht htb)
  refine (hcoh _ hsa _ hra).subset ?_
  rintro x ⟨y, z, hxy, hxz, hyz⟩
  have hxK := H.model₁.countable_subset (TreePoset.model_dom_mem H.model₁ hsK) hsc
    (mem_dom.mpr ⟨y, hxy⟩)
  have hxL := H.model₂.countable_subset (TreePoset.model_dom_mem H.model₂ htL) htc
    (mem_dom.mpr ⟨z, hxz⟩)
  have hz := (ZFSet.pair_mem_prod.mp (htp hxz)).2
  have hzL : z ∈ L := apply_eq_of_mem htf hxz ▸
    elemSubmodel_apply_mem H.mem H.regular H.right.2.2 htL hxL htf (mem_dom.mpr ⟨_, hxz⟩)
  have hzK := H.mem_left hzL (ordinal_mem_heredCardLtIn aleph1In_mem
    isCardinalIn_aleph1In (letters_subset hz))
  have he := H.map_pair hxK hzK
  rw [hfix x hxK hxL, hfix z hzK hzL] at he
  exact ⟨y, z, hxy, (H.mem_iff (H.model₁.pair hxK hzK) hrK).mpr (he.symm ▸ hxz), hyz⟩

/-- Under CH the preparation on any set of coordinates satisfies the `ℵ₂`-chain condition. -/
theorem prep_cc (hCH : CHIn V) (hD : D ∈ V) (wide : Bool := false) :
    HasAleph2CC V (prep hD wide) := by
  intro A hA hanti
  by_contra hn
  obtain ⟨e, he, hi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hA aleph1In_mem hn
  have h2 : aleph2In V ∈ V := aleph2In_mem
  obtain ⟨θ, hθ, hr, h₁, hH⟩ := exists_regular_uncountable_cardinal_with (upair_mem he h2)
  have htr := heredCardLtIn_isTransitive hθ hr.1
  have heH := htr _ hH (ZFSet.mem_insert _ _)
  have h2H := htr _ hH (ZFSet.mem_insert_of_mem e (ZFSet.mem_singleton.mpr rfl))
  have hes : ({e} : ZFSet.{u}) ⊆ heredCardLtIn V θ :=
    fun _ h ↦ ZFSet.mem_singleton.mp h ▸ heH
  obtain ⟨i, hix, j, hjx, hij, K, -, L, -, h, hh, hK, hL, hs, ht, hiK, -, hiso, hmap, hfix, -⟩ :=
    exists_isomorphic_submodels_of_ch hCH hθ (singleton_mem he) hes (isCountableIn_singleton he)
      ⟨e, ZFSet.mem_singleton.mpr rfl⟩ (fun _ h ↦ htr _ h2H h)
  have H : IsoPair V θ K L h := ⟨hθ, hr, h₁, hK, hL, hh, hiso⟩
  have heK := hs (ZFSet.mem_singleton.mpr rfl)
  have heL := ht (ZFSet.mem_singleton.mpr rfl)
  have hf := isFunction_of_isFunc hi.1
  have hd : dom e = aleph2In V := dom_eq_of_isFunc hi.1
  have hep := pair_apply_mem hf (hd.symm ▸ hix : i ∈ dom e)
  have heq := pair_apply_mem hf (hd.symm ▸ hjx : j ∈ dom e)
  have ha := apply_mem_codomain hi.1 hix
  have hb := apply_mem_codomain hi.1 hjx
  have haK := elemSubmodel_apply_mem H.mem H.regular H.left.2.2 heK hiK hf (hd.symm ▸ hix)
  have hm := (H.mem_iff (H.model₁.pair hiK haK) heK).mp hep
  rw [H.map_pair hiK haK, hmap, hfix _ heK heL] at hm
  have hE := (apply_eq_of_mem hf hm).symm
  have hne : apply e i ≠ apply e j := fun h ↦
    ZFSet.mem_irrefl j ((hi.2 i hix j hjx _ hb (h ▸ hep) heq) ▸ hij)
  apply hanti.2 _ ha _ hb hne
  rw [← hE]
  exact iso_compat H hfix (hanti.1 ha) haK (hE.symm ▸ hanti.1 hb)

end TopologyByExample.Forcing.CapturePatterns
