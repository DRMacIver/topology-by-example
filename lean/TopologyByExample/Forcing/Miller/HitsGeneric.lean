/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.HitsGenericActive
public import TopologyByExample.Forcing.Miller.HitsGenericAvoid

/-!
# The generic Miller branch and uniform membership at a coordinate

Avoid an internal set of conditions which cannot be strengthened by a
prefix replacement to force the given child present. Density then makes
every stronger condition force membership for its own tree name.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

attribute [local instance] millerTreeIteration

namespace MillerApprox.Site

variable (a : Site.{u}) {G : Set ZFSet.{u}}

/-- A child on the generic Miller branch is forced present by every
strengthening of a suitable full generic condition. -/
theorem hits_generic (hG : IsGeneric a.R G) {H : Set ZFSet.{u}}
    (hH : IsGeneric (millerPoset (a.M.extend _ (a.cut_generic hG)).carrier) H)
    (hact : ∀ p ∈ G, a.α ∈ dom p → val (a.cut G) (apply p a.α) ∈ H)
    {s i : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega) (hi : i ∈ ZFSet.omega)
    (hsi : snoc s i ⊆ val H (millerRealName (a.M.extend _ (a.cut_generic hG)).carrier)) :
    ∃ v ∈ G, ∀ w, a.R.Le w v → a.Hits s i (restrict w a.δ) := by
  have hm := a.M.model.trans (finSeqs_mem_of_mem omega_mem) (snoc_mem_finSeqs hs hi)
  have hc := check_mem a.P.one_mem hm
  have hmiss := a.misses_none hG hc (isName_check a.P.one_mem_P _) fun w hw ha ↦ by
    rw [val_check (a.cut_generic hG).one_mem]
    exact miller_prefix_mem hH (hact w hw ha) (snoc_mem_finSeqs hs hi) hsi
  obtain ⟨p, hp, ha⟩ := a.exists_active hG
  obtain ⟨v, hv, hvp, hav⟩ := TreeIterLocal.avoid hG hp (a.misses_mem hc) hmiss
  exact ⟨v, hv, fun _ hw ↦ a.hits_of_avoid (active hvp ha) hav hw⟩

end MillerApprox.Site

end TopologyByExample.Forcing
