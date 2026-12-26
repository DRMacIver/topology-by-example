/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Uniform.Choose

/-!
# Meeting projected sets in a model

If a prefix master belongs to the projection of a set from the model,
refine it to the projection of a single member of that set in the
model. This both restores later tower requirements and permits
choosing a next condition along a limit construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

namespace Equipped

variable (h : Equipped P Q θ N)
include h

/-- A master in the projection of a family can be strengthened into the
projection of a member of that family belonging to the model. -/
theorem choose (hc : Cut P Q) (ha : A ∈ N) (hm : IsNGenericIn V P N p)
    (hp : p ∈ cover P Q A) :
    ∃ r, P.Le r p ∧ ∃ u ∈ N, P.Le r u ∧ ∃ a ∈ A, a ∈ N ∧ u ∈ shadow P Q a := by
  let D := ZFSet.sep (fun u ↦ (∃ a ∈ A, Reduces P Q u a) ∨ ¬Over Q u A) P.P
  have hd : D ∈ N := h.model.sep h.first
    ((PureDelta0.bex 5 (pure_reduction 2 3 4 5 1 0)).or
      (PureDelta0.bex 5 (pure_compatible 4 5 1 0)).not)
    [P.P, P.le, Q.P, Q.le, A] (by simp [h.first, h.le, h.last, h.relation, ha])
      fun _ _ ↦ Iff.rfl
  have hd' : P.IsDense D := by
    intro q hq
    by_cases hh : Over Q q A
    · obtain ⟨a, ha, hh⟩ := hh
      obtain ⟨u, hu, hl, he⟩ := hc.below hq hh
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hu, .inl ⟨_, ha, he⟩⟩, hl⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hq, .inr hh⟩, .refl hq⟩
  obtain ⟨u, hu, r, hr, hrp, hru⟩ := hm.2 D hd ZFSet.sep_subset hd' _ (.refl hm.1)
  obtain ⟨hd, hun⟩ := ZFSet.mem_inter.mp hu
  obtain ⟨hu, hh⟩ := ZFSet.mem_sep.mp hd
  have ho := ((mem_cover.mp hp).2 _ hr hrp).weaken (hc.mono hru)
  obtain ⟨a, han, ha, hh⟩ := h.model.witness ha (P := Reduces P Q u)
    (pure_reduction 1 2 3 4 5 0) [P.P, P.le, Q.P, Q.le, u]
      (by simp [h.first, h.le, h.last, h.relation, hun])
      (fun _ _ ↦ Iff.rfl) (hh.resolve_right (not_not.mpr ho))
  exact ⟨_, hrp, _, hun, hru, _, ha, han, mem_shadow.mpr ⟨hu, hh⟩⟩

/-- If the trace has a lower bound and meets a projection, it sees the
projection of an individual member of the family from the model. -/
theorem pick (hc : Cut P Q) (ha : A ∈ N) (ht : Trace P N g)
    (hb : p ∈ bounds P g) (hh : ∃ u ∈ g, u ∈ cover P Q A) :
    ∃ a ∈ A, a ∈ N ∧ Ready P Q g a := by
  obtain ⟨u, hu, h'⟩ := hh
  obtain ⟨r, hr, v, hv, hv', a, ha, han, hs⟩ :=
    h.choose hc ha (ht.master hb) ((hc.value A).down ((mem_bounds.mp hb).2 _ hu) h')
  have hvg := ht.mem h.model h.first h.le hv fun _ hx ↦
    ⟨_, hr.mem_left, hr.trans ((mem_bounds.mp hb).2 _ hx), hv'⟩
  exact ⟨_, ha, han, _, hvg, hs⟩

/-- An interval master assertion lifts the additional master requirements
through a projected family in the least model. -/
theorem restore (hc : Cut P Q) (ha : A ∈ N) (hv : Value Q A) (hn : N ∈ T)
    (hs : ∀ K ∈ T, N ⊆ K) (hi : Interval P Q T) :
    masters P T ∩ cover P Q A ⊆ cover P Q (masters Q T ∩ A) := by
  intro p hp
  obtain ⟨hm, hp⟩ := ZFSet.mem_inter.mp hp
  refine (hc.value _).dense (mem_masters.mp hm).1 fun q hq hl ↦ ?_
  have hmq := (masters_value P T).down hl hm
  obtain ⟨r, hr, _, -, hl', a, ha, han, hs'⟩ :=
    h.choose hc ha ((mem_masters.mp hmq).2 _ hn) ((hc.value _).down hl hp)
  have hmr := (masters_value P T).down hr hmq
  have hh := hi _ (hv.sub ha) (fun _ hk ↦ hs _ hk han)
    (ZFSet.mem_inter.mpr ⟨hmr, (hc.principal _).down hl' hs'⟩)
  refine ⟨r, cover_mono P Q (fun _ h ↦ ?_) hh, hr⟩
  exact ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp h).1, hv.contains ha (ZFSet.mem_inter.mp h).2⟩

end Equipped

end TopologyByExample.Forcing.CaptureNoNew
