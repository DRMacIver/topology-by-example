/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Source
import TopologyByExample.Forcing.CreatureModel.Covering
import TopologyByExample.Forcing.CreatureQSet.AvoidingFamily
import all TopologyByExample.Forcing.CreatureQSet.Params

/-!
# Applying localization to the graph parameters and the covering number

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

open PartitionForcing CreatureQSet

variable {W : Set ZFSet.{u}} [TransitiveModel W]

/-- Localization for the ground bounds keeps the parameters valid for later coding. -/
theorem valid (P : Params V) (hv : V ⊆ W) (h₁ : aleph1In W = aleph1In V)
    (hl : LocalizesIn (widths V) (Bound V) V W) : P.Valid W := by
  obtain ⟨π, hπ⟩ := (bound_P (M := V)).1
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := V) Num.primrec_s'
  exact ⟨h₁, P.avoiding.extend P.family hπ (fun _ h ↦ h) hv h₁ hl (fun _ h ↦ h.pow)
    bound_P hσ grows_s' (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n))
    wide_s' hσ fun n ↦ (Num.s'_mul n).le⟩

/-- The same localization suffices for a small meagre covering even in the
absence of coding tasks. -/
theorem covering (hCH : CHIn V) (hv : V ⊆ W) (h₁ : aleph1In W = aleph1In V)
    (hl : LocalizesIn (widths V) (Bound V) V W) : MeagreCoveringEqAleph1In W := by
  obtain ⟨P⟩ := exists_params hCH
  have h := valid P hv h₁ hl
  refine h.avoiding.meagreCoveringEqAleph1In
    (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n)) (hv P.family.mem) fun l hl j ↦ ?_
  obtain ⟨a, -, ha⟩ := P.family.val l (h₁ ▸ hl) j
  exact ⟨a, (ha _).mpr rfl⟩

/-- Application to a localized generic extension of a coherent iteration. -/
theorem Iter.covering {M : CTM.{u}} {C : Plan M.carrier} {G : Set ZFSet.{u}}
    (I : C.Iter f i) (hCH : CHIn M.carrier)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) (hG : IsGeneric I.poset G)
    (hl : LocalizesIn (widths M.carrier) (Bound M.carrier) M.carrier
      (M.extend _ hG).carrier) : MeagreCoveringEqAleph1In (M.extend _ hG).carrier :=
  Plan.covering hCH (subset_genericExtension _ hG.one_mem)
    (ccc_aleph1In_eq _ _ (I.ccc hc) hG) hl

end Plan

end TopologyByExample.Forcing.CaptureIteration
