/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Interpret

/-!
# Quantifiers for changing representation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

variable {a b : Obj M} {P : Obj M → Prop} {Q : ZFSet.{u} → Prop}
  {D : ZFSet.{u}} {R : Obj M → Prop}

theorem all {P : Obj M → Prop} {Q : ZFSet.{u} → Prop} (h : ∀ x, P x ↔ Q x.val) :
    (∀ x, P x) ↔ ∀ x ∈ M, Q x :=
  ⟨fun g x hx ↦ (h ⟨x, hx⟩).mp (g _), fun g x ↦ (h x).mpr (g _ x.property)⟩

theorem ex {P : Obj M → Prop} {Q : ZFSet.{u} → Prop} (h : ∀ x, P x ↔ Q x.val) :
    (∃ x, P x) ↔ ∃ x ∈ M, Q x :=
  ⟨fun ⟨x, hx⟩ ↦ ⟨_, x.property, (h _).mp hx⟩,
    fun ⟨x, hx, hg⟩ ↦ ⟨⟨x, hx⟩, (h _).mpr hg⟩⟩

theorem all_in (hd : D ∈ M) (he : ∀ x : Obj M, R x ↔ x.val ∈ D)
    (h : ∀ x, R x → (P x ↔ Q x.val)) :
    (∀ x, R x → P x) ↔ ∀ x ∈ D, Q x := by
  constructor
  · intro g x hx
    let y : Obj M := ⟨x, trans hd hx⟩
    have hr := (he y).mpr hx
    exact (h _ hr).mp (g _ hr)
  exact fun g x hr ↦ (h x hr).mpr (g _ ((he _).mp hr))

theorem ex_in (hd : D ∈ M) (he : ∀ x : Obj M, R x ↔ x.val ∈ D)
    (h : ∀ x, R x → (P x ↔ Q x.val)) :
    (∃ x, R x ∧ P x) ↔ ∃ x ∈ D, Q x := by
  constructor
  · rintro ⟨x, hr, hx⟩
    exact ⟨_, (he x).mp hr, (h _ hr).mp hx⟩
  rintro ⟨x, hx, hq⟩
  let y : Obj M := ⟨x, trans hd hx⟩
  have hr := (he y).mpr hx
  exact ⟨y, hr, (h _ hr).mpr hq⟩

theorem all_mem (h : ∀ x ∈ a, P x ↔ Q x.val) :
    (∀ x ∈ a, P x) ↔ ∀ x ∈ a.val, Q x :=
  all_in a.property (fun _ ↦ mem) h

theorem ex_mem (h : ∀ x ∈ a, P x ↔ Q x.val) :
    (∃ x ∈ a, P x) ↔ ∃ x ∈ a.val, Q x :=
  ex_in a.property (fun _ ↦ mem) h

theorem sub_iff {x : Obj M} : x ⊆ a ↔ x.val ∈ powersetIn M a.val :=
  included.trans ((mem_powersetIn a.property).trans (and_iff_right x.property)).symm

theorem all_sub (h : ∀ x, x ⊆ a → (P x ↔ Q x.val)) :
    (∀ x, x ⊆ a → P x) ↔ ∀ x ∈ powersetIn M a.val, Q x :=
  all_in (powersetIn_mem a.property) (fun _ ↦ sub_iff) h

theorem ex_sub (h : ∀ x, x ⊆ a → (P x ↔ Q x.val)) :
    (∃ x, x ⊆ a ∧ P x) ↔ ∃ x ∈ powersetIn M a.val, Q x :=
  ex_in (powersetIn_mem a.property) (fun _ ↦ sub_iff) h

theorem fun_iff {f : Obj M} :
    (view M).Maps a b f ↔ f.val ∈ funsIn M a.val b.val :=
  maps.trans ((mem_funsIn a.property b.property).trans (and_iff_right f.property)).symm

theorem all_maps (h : ∀ f, (view M).Maps a b f → (P f ↔ Q f.val)) :
    (∀ f, (view M).Maps a b f → P f) ↔ ∀ f ∈ funsIn M a.val b.val, Q f :=
  all_in (funsIn_mem a.property b.property) (fun _ ↦ fun_iff) h

theorem ex_maps (h : ∀ f, (view M).Maps a b f → (P f ↔ Q f.val)) :
    (∃ f, (view M).Maps a b f ∧ P f) ↔ ∃ f ∈ funsIn M a.val b.val, Q f :=
  ex_in (funsIn_mem a.property b.property) (fun _ ↦ fun_iff) h

end TopologyByExample.Forcing.Language
