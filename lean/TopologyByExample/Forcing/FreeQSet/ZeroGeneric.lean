/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.ZeroOrder
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.HechlerSplitting.Shift

/-!
# The Cohen filter on the first coordinate

A generic for the induced order projects to a generic for Cohen forcing. The resulting
extension is contained in the extension at stage one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {M : CTM.{u}} {R e g : ZFSet.{u}}

/-- The image of a set of condition numbers. -/
@[expose] def cohenFilter (e g : ZFSet.{u}) : Set ZFSet.{u} := {p | ∃ i ∈ g, apply e i = p}

private theorem image_generic (h : CohenCopy M R e) {V : Set ZFSet.{u}} (hv : M.carrier ⊆ V)
    (hg : Hechler.IsGenericSet V (aleph1In M.carrier) R g) :
    IsGeneric (zeroPoset M) (cohenFilter e g) := by
  refine ⟨⟨?_, ⟨∅, hg.zero, h.top⟩, ?_, ?_⟩, ?_⟩
  · rintro p ⟨i, hi, rfl⟩
    exact apply_mem_codomain h.func (hg.sub hi)
  · rintro p q ⟨i, hi, rfl⟩ hq hpq
    obtain ⟨j, hj, rfl⟩ := h.onto q hq
    exact ⟨j, hg.up _ hi j ((h.le_iff (hg.sub hi) hj).mpr hpq), rfl⟩
  · rintro p q ⟨i, hi, rfl⟩ ⟨j, hj, rfl⟩
    obtain ⟨k, hk, hk₁, hk₂⟩ := hg.dir _ hi _ hj
    exact ⟨_, ⟨k, hk, rfl⟩, (h.le_iff (hg.sub hk) (hg.sub hi)).mp hk₁,
      (h.le_iff (hg.sub hk) (hg.sub hj)).mp hk₂⟩
  intro D hD hd
  have he := h.mem
  let E := ZFSet.sep (fun i ↦ apply e i ∈ D) (aleph1In M.carrier)
  have hE : E ∈ M.carrier := sep_mem_of_definable (by zfdef) aleph1In_mem
  have hpre (i) (hi : i ∈ aleph1In M.carrier) : ∃ j ∈ E, ZFSet.pair j i ∈ R := by
    obtain ⟨p, hp, hl⟩ := hd _ (apply_mem_codomain h.func hi)
    obtain ⟨j, hj, rfl⟩ := h.onto _ hl.mem_left
    exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, hp⟩, (h.le_iff hj hi).mpr hl⟩
  obtain ⟨i, hi, hi'⟩ := hg.meets E (hv hE) hpre
  exact ⟨_, ⟨i, hi, rfl⟩, (ZFSet.mem_sep.mp hi').2⟩

variable {B : Book M} {h₁ : B.Index (insert ∅ ∅)} {G : Set ZFSet.{u}}

/-- The first coordinate gives a generic for the original order. -/
theorem CohenCopy.generic (h : CohenCopy M R e) (hb : B.Good ∅) (hf : First B R)
    (hG : IsGeneric (B.poset h₁) G) :
    IsGeneric (zeroPoset M) (cohenFilter e (B.coord G ∅)) := by
  have h0 : ∅ ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 ZFSet.omega_zero
  have hk := Book.res_generic h₁ (B.index_lt h0) (ZFSet.empty_subset _) hG
  have hg := Book.coord_isGenericSet h0 hb hG
  rw [hf h0 _ hk] at hg
  exact image_generic h (Book.subset_ext _ hk) hg

/-- The extension by the Cohen filter is included in the one-stage extension. -/
theorem CohenCopy.subset (h : CohenCopy M R e) (hG : IsGeneric (B.poset h₁) G)
    (hk : IsGeneric (zeroPoset M) (cohenFilter e (B.coord G ∅))) :
    (M.extend _ hk).carrier ⊆ (M.extend _ hG).carrier := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := Book.subset_ext _ hG
  have hc : B.coord G ∅ ∈ (M.extend _ hG).carrier := Book.coord_mem_ext h₁ hG (ZFSet.mem_insert _ _)
  have he := hs h.mem
  refine genericExtension_subset_of_mem (zeroPoset M) hk.subset hs ?_
  exact sep_mem_of_definable (P := fun p ↦ ∃ i ∈ B.coord G ∅, apply e i = p)
    (by zfdef) (hs (zeroPoset M).P_mem)

end TopologyByExample.Forcing.FreeQSet
