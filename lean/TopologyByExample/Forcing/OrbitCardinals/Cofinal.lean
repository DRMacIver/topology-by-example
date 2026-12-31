/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitCardinals.Reals
import TopologyByExample.Forcing.Iteration.CaptureFamilies
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.QSetIteration.Hit

/-!
# Cofinal occurrences of factors

A family of at most ℵ₁ subsets of a countable ground set appears at a proper
stage. The reals added by the factors at later stages therefore suffice to
increase the bounding, meagre covering and splitting numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitCardinals

open TransitiveModel OrbitChoice

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}

local notation "κ" => aleph2In M.carrier

/-- Over arbitrarily late intermediate models there is a generic filter in the
final extension on an order of the prescribed kind. -/
@[expose] def CofinalKind (hg : IsGeneric (B.poset B.index_top) G) (j : ZFSet.{u}) : Prop :=
  ∀ β ∈ κ, ∃ α, ∃ hα : α ∈ κ, β ∈ α ∧
    ∃ hk : IsGeneric (B.poset (B.index_lt hα)) (B.res G α),
      ∃ x R, Kind (M.extend _ hk).carrier j x R ∧ ∃ H ∈ (M.extend _ hg).carrier,
        Hechler.IsGenericSet (M.extend _ hk).carrier (aleph1In (M.extend _ hk).carrier) R H

namespace CofinalKind

variable {hg : IsGeneric (B.poset B.index_top) G}

/-- Cofinally many Hechler factors suffice for large bounding and covering numbers. -/
theorem hechler (h : CofinalKind hg ∅) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hg).carrier ∧
    ¬ MeagreCoveringEqAleph1In (M.extend _ hg).carrier := by
  refine Hechler.not_bounding_and_not_meagreCovering_of_reals M B.mem B.func hg ?_
  intro β hβ
  obtain ⟨α, hα, hβα, hk, x, R, hc, H, hh, hf⟩ := h β hβ
  have hi := B.index_lt hα
  have hm := Book.extend_mono B.index_top hi (B.index_subset hi) hg hk
  exact ⟨α, hα, (isOrdinal_aleph2In.mem hα).isTransitive _ hβα, fun _ ↦ reals hc hm hh hf⟩

/-- Cofinally many Laver–Prikry factors suffice for a large splitting number. -/
theorem prikry (h : CofinalKind hg (zfNat 1)) :
    ¬ SplittingNumberEqAleph1In (M.extend _ hg).carrier := by
  rintro ⟨F, hF, hs, hi, hu⟩
  obtain ⟨β, hβ, hFβ⟩ := fsIter_aleph1_subset_stage M B.mem B.func omega_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) hg hF
    (fun X hx ↦ (mem_powersetIn omega_mem).mpr ⟨trans hF hx, (hs X hx).1⟩) hi
  obtain ⟨α, hα, hβα, hk, x, R, hc, H, hh, hf⟩ := h β hβ
  have ha := B.index_lt hα
  have hb := B.index_lt hβ
  have hm := Book.extend_mono B.index_top ha (B.index_subset ha) hg hk
  obtain ⟨X, hx, hx', hn⟩ := unsplit hc hm hh hf
  obtain ⟨Y, hy, hy'⟩ := hu X hx hx'
  have hkb := Book.res_generic B.index_top hb (B.index_subset hb) hg
  have hm' := Book.stage_mono ha hb ((isOrdinal_aleph2In.mem hα).isTransitive _ hβα) hk hkb
  exact hn Y (hm' (hFβ Y hy)) hy'

end CofinalKind

end TopologyByExample.Forcing.OrbitCardinals
