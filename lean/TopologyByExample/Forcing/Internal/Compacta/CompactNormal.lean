/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Closure
public import TopologyByExample.Forcing.Internal.Separation
public import TopologyByExample.Forcing.Internal.Compacta.Shrink
import TopologyByExample.Forcing.Internal.BasicFormula
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Separating disjoint closed sets in compact Hausdorff spaces

The shrunk neighborhoods whose closures miss the second set cover the first.
A finite selection has union with closure still missing the second set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
  {F x : ZFSet.{u}}

/-- Adherence to a finite union entails adherence to one of its members. -/
theorem Adherent.sUnion (h : Adherent S.opens (ZFSet.sUnion F) x) (hx : x ∈ S.carrier)
    (hf : {U | U ∈ F}.Finite) : ∃ U ∈ F, Adherent S.opens U x := by
  by_contra! hn
  have he (U) (hu : U ∈ F) : ∃ V ∈ S.opens, x ∈ V ∧ ∀ y ∈ V, y ∉ U := by
    have ha := hn U hu
    unfold Adherent at ha
    push Not at ha
    obtain ⟨V, hv, hxv, h⟩ := ha
    exact ⟨V, hv, hxv, fun y hy hy' ↦ h y hy' hy⟩
  obtain ⟨V, hv, hxv, h'⟩ := S.topology.finite_refine hx hf (P := fun U y ↦ y ∉ U) he
  obtain ⟨y, hy, hyv⟩ := h V hv hxv
  obtain ⟨U, hu, hyu⟩ := ZFSet.mem_sUnion.mp hy
  exact h' y hyv U hu hyu

/-- Every compact Hausdorff space of the model is normal there. -/
theorem Compact.normal (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens) :
    Normal M S.carrier S.opens := by
  intro A ha B hb hca hcb hd
  obtain ⟨hA, sa⟩ := (mem_powersetIn S.carrier_mem).mp ha
  obtain ⟨hB, sb⟩ := (mem_powersetIn S.carrier_mem).mp hb
  let 𝒰 := ZFSet.sep (fun U ↦ U = S.carrier \ A ∨ ∀ y ∈ B, ¬ Adherent S.opens U y) S.opens
  have hm : 𝒰 ∈ M := by in_model
  have hcov : Covers S.carrier 𝒰 := by
    intro x hx
    by_cases h : x ∈ A
    · obtain ⟨U, hu, hxU, he⟩ := hc.shrink S.opens_mem S.topology hh hcb
        (ZFSet.mem_sdiff.mpr ⟨hx, hd x h⟩)
      exact ⟨U, ZFSet.mem_sep.mpr ⟨hu, .inr fun y hy h ↦
        (ZFSet.mem_sdiff.mp (he y (sb hy) h)).2 hy⟩, hxU⟩
    · exact ⟨_, ZFSet.mem_sep.mpr ⟨hca, .inl rfl⟩, ZFSet.mem_sdiff.mpr ⟨hx, h⟩⟩
  obtain ⟨F, hF, hcover⟩ := hc _
    ((mem_powersetIn S.opens_mem).mpr ⟨hm, ZFSet.sep_subset⟩) hcov
  let G := ZFSet.sep (fun U ↦ U ≠ S.carrier \ A) F
  have hs : F ⊆ 𝒰 := subset_of_mem_finSubsetsIn hm hF
  have hf : {U | U ∈ G}.Finite :=
    (finite_of_mem_finSubsetsIn hm hF).subset fun _ h ↦ (ZFSet.mem_sep.mp h).1
  have ho : ZFSet.sUnion G ∈ S.opens := S.topology.sUnion ((mem_powersetIn S.opens_mem).mpr
    ⟨by in_model, fun _ h ↦ (ZFSet.mem_sep.mp (hs (ZFSet.mem_sep.mp h).1)).1⟩)
  let U := S.openPart ho
  refine ⟨_, ho, _, U.isClosed_closure, fun x hx ↦ ?_, fun y hy ↦ ?_, ?_⟩
  · obtain ⟨V, hv, hxv⟩ := hcover x (sa hx)
    refine ZFSet.mem_sUnion.mpr ⟨V, ZFSet.mem_sep.mpr ⟨hv, fun e ↦ ?_⟩, hxv⟩
    exact (ZFSet.mem_sdiff.mp (e ▸ hxv)).2 hx
  · refine ZFSet.mem_sdiff.mpr ⟨sb hy, fun h ↦ ?_⟩
    obtain ⟨V, hv, h⟩ := Adherent.sUnion (S := S) (U.mem_closure_val.mp h).2 (sb hy) hf
    obtain ⟨hv, hn⟩ := ZFSet.mem_sep.mp hv
    exact ((ZFSet.mem_sep.mp (hs hv)).2.resolve_left hn) y hy h
  · exact fun _ hx h ↦ (ZFSet.mem_sdiff.mp h).2 (U.subset_closure hx)

end TopologyByExample.Forcing.Internal
