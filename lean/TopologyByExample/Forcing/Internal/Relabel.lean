/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.RelabelFunctions
public import TopologyByExample.Forcing.Internal.Basic

/-!
# Relabelling a space inside a model

A copy of the topology consists of exactly the images of the open sets.
Only internal families are used to check the union axiom and compactness.
Several tests also make sense for families which are not themselves topologies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Relabel

open TransitiveModel Internal

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ A B U V x y f : ZFSet.{u}} (e : Relabel M X)

/-- Apply the change of coordinates to every member of a family of subsets. -/
def family (τ : ZFSet.{u}) := e.power.image τ

theorem forall_family {P : ZFSet.{u} → Prop} :
    (∀ V ∈ e.family τ, P V) ↔ ∀ U ∈ τ, P (e.image U) :=
  e.power.forall_image

theorem exists_family {P : ZFSet.{u} → Prop} :
    (∃ V ∈ e.family τ, P V) ↔ ∃ U ∈ τ, P (e.image U) :=
  e.power.exists_image

include e in
theorem subpart (ha : A ∈ powersetIn M X) (hb : B ∈ powersetIn M A) :
    B ∈ powersetIn M X :=
  (mem_powersetIn e.mem).mpr ⟨((e.part ha).part hb).mem, fun _ h ↦ e.sub ha ((e.part ha).sub hb h)⟩

include e in
theorem sequence_point (hf : f ∈ funsIn M ZFSet.omega X) (hx : x ∈ ZFSet.omega) :
    apply f x ∈ X := apply_mem_codomain ((mem_funsIn omega_mem e.mem).mp hf).2 hx

include e in
theorem is_family (ht : τ ∈ M) (ho : IsTopology M X τ) : τ ∈ powersetIn M (powersetIn M X) :=
  (mem_powersetIn e.power.mem).mpr ⟨ht, fun _ hu ↦
    (mem_powersetIn e.mem).mpr ⟨trans ht hu, ho.subset hu⟩⟩

variable (h : τ ∈ powersetIn M (powersetIn M X))
include h

theorem family_mem : e.family τ ∈ M := e.power.image_mem (e.power.part h).mem

theorem mem_family (ha : A ∈ powersetIn M X) : e.image A ∈ e.family τ ↔ A ∈ τ :=
  e.power.label_part ha h

theorem forall_families {P : ZFSet.{u} → Prop} :
    (∀ B ∈ powersetIn M (e.family τ), P B) ↔ ∀ A ∈ powersetIn M τ, P (e.family A) :=
  e.power.forall_subsets h

theorem exists_families {P : ZFSet.{u} → Prop} :
    (∃ B ∈ powersetIn M (e.family τ), P B) ↔ ∃ A ∈ powersetIn M τ, P (e.family A) :=
  e.power.exists_subsets h

theorem topology (ho : IsTopology M X τ) : IsTopology M (e.image X) (e.family τ) := by
  refine ⟨e.forall_family.mpr (fun _ hu ↦ e.mono (ho.subset hu)),
    e.power.maps ho.univ_open, e.forall_family.mpr ?_, (e.forall_families h).mpr ?_⟩
  · intro U hu
    refine e.forall_family.mpr fun V hv ↦ ?_
    rw [e.inter (ho.subset hu) (ho.subset hv)]
    exact e.power.maps (ho.inter hu hv)
  · intro A ha
    unfold family
    rw [e.sUnion]
    exact e.power.maps (ho.sUnion ha)

theorem covers : Covers (e.image X) (e.family τ) ↔ Covers X τ := by
  rw [Covers, Covers, e.forall_image]
  refine forall₂_congr fun x hx ↦ e.exists_family.trans <| exists_congr fun U ↦
    and_congr_right fun hu ↦ e.label_part hx (e.power.sub h hu)

theorem subcover :
    (∃ B ∈ finSubsetsIn M (e.family τ), Covers (e.image X) B) ↔
      ∃ A ∈ finSubsetsIn M τ, Covers X A := by
  refine (e.power.part h).exists_fin.trans <| exists_congr fun A ↦ and_congr_right fun ha ↦ ?_
  obtain ⟨hm, hs, _⟩ := (mem_finSubsetsIn (e.power.part h).mem).mp ha
  exact e.covers (e.power.subpart h ((mem_powersetIn (e.power.part h).mem).mpr ⟨hm, hs⟩))

theorem compact : Compact M (e.image X) (e.family τ) ↔ Compact M X τ := by
  rw [Compact, Compact, e.forall_families h]
  refine forall₂_congr fun A ha ↦ ?_
  have hu := e.power.subpart h ha
  rw [e.covers hu, e.subcover hu]

theorem countablyCompact :
    CountablyCompact M (e.image X) (e.family τ) ↔ CountablyCompact M X τ := by
  rw [CountablyCompact, CountablyCompact, e.forall_families h]
  refine forall₂_congr fun A ha ↦ ?_
  have hu := e.power.subpart h ha
  rw [e.covers hu, e.subcover hu]
  exact imp_congr (e.power.countable_part hu) Iff.rfl

theorem hausdorff : Hausdorff (e.image X) (e.family τ) ↔ Hausdorff X τ := by
  simp only [Hausdorff, e.forall_image (A := X), e.exists_family]
  refine forall₂_congr fun x hx ↦ forall₂_congr fun y hy ↦
    imp_congr (not_congr (e.label_eq hx hy)) <| exists_congr fun U ↦ and_congr_right fun hu ↦ ?_
  have ha := e.sub (e.power.sub h hu)
  refine and_congr (e.label_mem hx ha) <| exists_congr fun V ↦ and_congr_right fun hv ↦ ?_
  have hb := e.sub (e.power.sub h hv)
  exact and_congr (e.label_mem hy hb) (e.disjoint ha hb)

theorem adherent (ha : A ∈ powersetIn M X) (hx : x ∈ X) :
    Adherent (e.family τ) (e.image A) (e.label x) ↔ Adherent τ A x := by
  rw [Adherent, Adherent, e.forall_family]
  refine forall₂_congr fun U hu ↦ ?_
  have hs := e.sub (e.power.sub h hu)
  refine imp_congr (e.label_mem hx hs) <| e.exists_image.trans <| exists_congr fun y ↦
    and_congr_right fun hy ↦ e.label_mem (e.sub ha hy) hs

theorem tight : CountablyTight M (e.image X) (e.family τ) ↔ CountablyTight M X τ := by
  rw [CountablyTight, CountablyTight, e.forall_power]
  refine forall₂_congr fun A ha ↦ e.forall_image.trans <| forall₂_congr fun x hx ↦
    imp_congr (e.adherent h ha hx) <| (e.exists_subsets ha).trans <| exists_congr fun B ↦
      and_congr_right fun hb ↦ ?_
  have hs := e.subpart ha hb
  rw [e.countable_part hs, e.adherent h hs hx]

theorem separable_part (ha : A ∈ powersetIn M X) :
    Separable M (e.image A) (e.family τ) ↔ Separable M A τ := by
  rw [Separable, Separable, e.exists_subsets ha]
  refine exists_congr fun B ↦ and_congr_right fun hb ↦ ?_
  have hs := e.subpart ha hb
  rw [e.countable_part hs, e.forall_image]
  exact and_congr_right' (forall₂_congr fun x hx ↦ e.adherent h hs (e.sub ha hx))

theorem separable : Separable M (e.image X) (e.family τ) ↔ Separable M X τ :=
  e.separable_part h e.whole

theorem hereditary :
    HereditarilySeparable M (e.image X) (e.family τ) ↔ HereditarilySeparable M X τ :=
  e.forall_power.trans (forall₂_congr fun _ ha ↦ e.separable_part h ha)

end TopologyByExample.Forcing.Relabel
