/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideTable
public import TopologyByExample.Forcing.Internal.Choose

/-!
# Presenting a guide family by a relation

A definable relation on indices and conditions gives an internal
family of sets. A single bound on the size of the order then supplies
the bound needed to enumerate each row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CapturePatterns


variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {D S d : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The sets at the given indices are exactly the sections of a relation. -/
def GuideRows (D S : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ ⦃d⦄, d ∈ D → ∀ ⦃p⦄, p ∈ apply S d ↔ R d p

/-- Assemble the sections of a definable guide relation. -/
theorem GuideRows.exists (hD : D ∈ V) (hr : Definable2 V R)
    (hb : ∀ ⦃d p⦄, d ∈ D → R d p → p ∈ Q.P) : ∃ S ∈ V, GuideRows D S R := by
  let T (d A : ZFSet.{u}) := ∀ p ∈ V, p ∈ A ↔ R d p
  have ht : Definable2 V T := by unfold T; zfdef [hr]
  have hall (d) (hd : d ∈ D) : ∃ A ∈ V, T d A := by
    have hd' := trans hD hd
    have hu : Definable1 V (R d) := by zfdef [hr]
    refine ⟨_, sep_mem_of_definable hu Q.P_mem, fun p _ ↦ ?_⟩
    exact ZFSet.mem_sep.trans ⟨And.right, fun hp ↦ ⟨hb hd hp, hp⟩⟩
  obtain ⟨S, hs, _, _, _, he⟩ := exists_selector_in_model hD ht hall
  refine ⟨S, hs, fun d hd p ↦ ?_⟩
  exact ⟨fun hp ↦ (he d hd p (trans (apply_mem hs (trans hD hd)) hp)).mp hp,
    fun hp ↦ (he d hd p (trans Q.P_mem (hb hd hp))).mpr hp⟩

/-- Verify the cover using the original presentation. -/
theorem GuideRows.cover (h : GuideRows D S R) (ho : Q.SetOrder)
    (hb : ∀ ⦃d p⦄, d ∈ D → R d p → p ∈ Q.P)
    (hi : ∀ ⦃d p q⦄, d ∈ D → R d p → R d q → R d (p ∩ q))
    (hc : ∀ ⦃p⦄, p ∈ Q.P → ∃ d ∈ D, R d p) : GuideCover Q D S where
  order := ho
  subset := fun _ hd _ hp ↦ hb hd ((h hd).mp hp)
  meet := fun _ _ _ hd hp hq ↦ (h hd).mpr (hi hd ((h hd).mp hp) ((h hd).mp hq))
  cover := by
    intro p hp
    obtain ⟨d, hd, hr⟩ := hc hp
    exact ⟨d, hd, (h hd).mpr hr⟩

/-- Restrict a real coding of the whole order to one guide. -/
theorem GuideCover.small (h : GuideCover Q D S) (hs : S ∈ V) (hd : d ∈ D)
    (hd' : d ∈ V) (hb : HasInjectionIn V Q.P (powersetIn V ZFSet.omega)) :
    HasInjectionIn V (apply S d) (powersetIn V ZFSet.omega) :=
  hasInjectionIn_trans (apply_mem hs hd') Q.P_mem (powersetIn_mem omega_mem)
    (hasInjectionIn_of_subset (apply_mem hs hd') (h.subset hd)) hb

end TopologyByExample.Forcing.CaptureIteration
