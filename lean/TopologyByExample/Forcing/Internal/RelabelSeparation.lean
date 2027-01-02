/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Relabel
public import TopologyByExample.Forcing.Internal.Separation

/-!
# Separation properties on an internal copy

Transport neighbourhood tests, countable bases, and internal assignments
of disjoint open neighbourhoods. The index set of the assignment changes
with the subset it expands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Relabel

open TransitiveModel Internal

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ A B U V x y f : ZFSet.{u}} (e : Relabel M X)
variable (h : τ ∈ powersetIn M (powersetIn M X))
include h

theorem complement_open (ha : A ∈ powersetIn M X) :
    e.image X \ e.image A ∈ e.family τ ↔ X \ A ∈ τ := by
  rw [e.sdiff (fun _ h ↦ h) (e.sub ha)]
  exact e.mem_family h ((mem_powersetIn e.mem).mpr
    ⟨sdiff_mem e.mem (e.part ha).mem, fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1⟩)

theorem separates (ha : A ∈ powersetIn M X) (hb : B ∈ powersetIn M X) :
    Separates (e.family τ) (e.image A) (e.image B) ↔ Separates τ A B := by
  simp only [Separates, e.exists_family]
  refine exists_congr fun U ↦ and_congr_right fun hu ↦ exists_congr fun V ↦
    and_congr_right fun hv ↦ ?_
  have hu' := e.power.sub h hu
  have hv' := e.power.sub h hv
  rw [e.image_subset ha hu', e.image_subset hb hv', e.disjoint (e.sub hu') (e.sub hv')]

theorem normal : Normal M (e.image X) (e.family τ) ↔ Normal M X τ := by
  simp only [Normal, e.forall_power]
  refine forall₂_congr fun A ha ↦ forall₂_congr fun B hb ↦ ?_
  rw [e.complement_open h ha, e.complement_open h hb, e.disjoint (e.sub ha) (e.sub hb),
    e.separates h ha hb]

theorem gDelta (ha : A ∈ powersetIn M X) :
    GDelta M (e.image X) (e.family τ) (e.image A) ↔ GDelta M X τ A := by
  rw [GDelta, GDelta, e.exists_families h]
  refine exists_congr fun B ↦ and_congr_right fun hb ↦
    and_congr (e.power.countable_part (e.power.subpart h hb)) ?_
  rw [e.forall_image]
  refine forall₂_congr fun x hx ↦ ?_
  rw [e.label_part hx ha, e.forall_family]
  exact iff_congr Iff.rfl (forall₂_congr fun U hu ↦
    e.label_part hx (e.power.sub (e.power.subpart h hb) hu))

theorem perfectlyNormal :
    PerfectlyNormal M (e.image X) (e.family τ) ↔ PerfectlyNormal M X τ := by
  rw [PerfectlyNormal, PerfectlyNormal, e.normal h, e.forall_power]
  exact and_congr_right' (forall₂_congr fun _ ha ↦
    imp_congr (e.complement_open h ha) (e.gDelta h ha))

theorem completelyNormal :
    CompletelyNormal M (e.image X) (e.family τ) ↔ CompletelyNormal M X τ := by
  simp only [CompletelyNormal, e.forall_power, e.forall_image]
  refine forall₂_congr fun A ha ↦ forall₂_congr fun B hb ↦ ?_
  exact imp_congr (forall₂_congr fun _ hx ↦ not_congr (e.adherent h ha (e.sub hb hx)))
    (imp_congr (forall₂_congr fun _ hx ↦ not_congr (e.adherent h hb (e.sub ha hx)))
      (e.separates h ha hb))

theorem t1 : T1 (e.image X) (e.family τ) ↔ T1 X τ := by
  simp only [T1, e.forall_image, e.exists_family]
  refine forall₂_congr fun x hx ↦ forall₂_congr fun y hy ↦
    imp_congr (not_congr (e.label_eq hx hy)) <| exists_congr fun U ↦ and_congr_right fun hu ↦ ?_
  have hs := e.power.sub h hu
  rw [e.label_part hx hs, e.label_part hy hs]

theorem refines_at (hb : B ∈ powersetIn M τ) (hx : x ∈ X) :
    (∀ U ∈ e.family τ, e.label x ∈ U → ∃ V ∈ e.family B, V ⊆ U) ↔
      ∀ U ∈ τ, x ∈ U → ∃ V ∈ B, V ⊆ U := by
  simp only [e.forall_family, e.exists_family]
  refine forall₂_congr fun U hu ↦ ?_
  have hs := e.power.sub h hu
  refine imp_congr (e.label_part hx hs) <| exists_congr fun V ↦ and_congr_right fun hv ↦
    e.image_subset (e.power.sub (e.power.subpart h hb) hv) hs

theorem firstCountable :
    FirstCountable M (e.image X) (e.family τ) ↔ FirstCountable M X τ := by
  rw [FirstCountable, FirstCountable, e.forall_image]
  refine forall₂_congr fun x hx ↦ (e.exists_families h).trans <| exists_congr fun B ↦
    and_congr_right fun hb ↦ ?_
  have hs := e.power.subpart h hb
  rw [e.refines_at h hb hx, e.forall_family]
  exact and_congr (e.power.countable_part hs)
    (and_congr_left' (forall₂_congr fun _ hu ↦ e.label_part hx (e.power.sub hs hu)))

theorem discrete (ha : A ∈ powersetIn M X) :
    DiscreteIn (e.family τ) (e.image A) ↔ DiscreteIn τ A := by
  simp only [DiscreteIn, e.forall_image, e.exists_family]
  refine forall₂_congr fun x hx ↦ exists_congr fun U ↦ and_congr_right fun hu ↦ ?_
  have hs := e.power.sub h hu
  have hx' := e.sub ha hx
  rw [e.label_part hx' hs]
  exact and_congr_right' (forall₂_congr fun _ hy ↦
    imp_congr (e.label_part (e.sub ha hy) hs) (e.label_eq (e.sub ha hy) hx'))

theorem expansion (ha : A ∈ powersetIn M X) :
    DisjointExpansion M (e.image X) (e.family τ) (e.image A) ↔ DisjointExpansion M X τ A := by
  rw [DisjointExpansion, DisjointExpansion, e.powerset]
  refine ((e.part ha).exists_functions e.power).trans <| exists_congr fun f ↦
    and_congr_right fun hf ↦ ?_
  have ht := ((mem_funsIn (e.part ha).mem e.power.mem).mp hf).2
  have hs := fun {x} (hx : x ∈ A) ↦ apply_mem_codomain ht hx
  have he {x} (hx : x ∈ A) :
      apply (((e.part ha).prod e.power).image f) (e.label x) = e.image (apply f x) :=
    (e.part ha).value e.power ht hx
  simp only [e.forall_image (A := A)]
  refine and_congr (forall₂_congr fun x hx ↦ ?_) (forall₂_congr fun x hx ↦
    forall₂_congr fun y hy ↦ ?_)
  · rw [he hx, e.mem_family h (hs hx), e.label_part (e.sub ha hx) (hs hx)]
  · rw [he hx, he hy, ne_eq, e.label_eq (e.sub ha hx) (e.sub ha hy),
      e.disjoint (e.sub (hs hx)) (e.sub (hs hy))]

end TopologyByExample.Forcing.Relabel
