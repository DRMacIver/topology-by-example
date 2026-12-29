/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary.Representation
import TopologyByExample.Forcing.Tracked.Compact

/-!
# From saturation in the completion to saturation of hit codes

Suppose all compact subsets of the remainder are contained in exceptional
sets. A closed set reaching a branch outside the exceptions must reach
it by terminal points. Countable tightness and saturation then give the
desired fibre, and taking traces returns to the original hit code.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel

/-- Agreement of the remainder, the basic sets and the fibre tests
between the original space and a completion. -/
structure Lifting (A : Boundary.{u}) (T : Space.{u}) : Prop where
  rem : T.R = A.T.R
  oldR : A.T.R ⊆ A.T.K
  oldX : A.T.X ⊆ A.T.K
  trace : ∀ U ∈ T.B, U ∩ A.T.K ∈ A.T.B
  lift : ∀ b ∈ A.T.B, ∃ U ∈ T.B, U ∩ A.T.K = b
  mono : ∀ U ∈ T.B, ∀ U' ∈ T.B, U ∩ A.T.K ⊆ U' ∩ A.T.K → U ⊆ U'
  fibre : ∀ {p a x}, A.T.At p a x → T.At p a x

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A : Boundary.{u}} {T : Space.{u}}
  {E F p : ZFSet.{u}}

theorem Lifting.refl (h : A.T.Good V) : A.Lifting A.T := by
  have eq (b) (hb : b ∈ A.T.B) : b ∩ A.T.K = b :=
    ZFSet.ext fun _ ↦ ⟨fun hx ↦ (ZFSet.mem_inter.mp hx).1,
      fun hx ↦ ZFSet.mem_inter.mpr ⟨hx, (h.clopen _ hb).1.1 hx⟩⟩
  refine ⟨rfl, fun _ hx ↦ (ZFSet.mem_sdiff.mp (h.rem ▸ hx)).1, h.x_sub,
    fun b hb ↦ (eq b hb).symm ▸ hb, fun b hb ↦ ⟨b, hb, eq b hb⟩, ?_, fun h ↦ h⟩
  intro U hU B hB hs
  rwa [eq U hU, eq B hB] at hs

private theorem adh_of_reaches (h : T.Good V) (hl : A.Lifting T)
    (hj : ∀ J ∈ A.J, J ⊆ T.R)
    (hc : ∀ G ∈ V, T.Closed G → G ⊆ T.R → ∃ J ∈ A.J, G ⊆ J)
    (he : A.Hit E) (hF : F ∈ V) (hf : T.Closed F)
    (ht : ∀ U ∈ T.B, U ∩ A.T.K ∈ E ↔ ∃ x ∈ F, x ∈ U)
    (hp : p ∈ A.T.R) (hr : A.Reaches p E) : T.Adh (F ∩ T.X) p := by
  intro U hU hpU
  by_contra hn
  have hs : F ∩ U ⊆ T.R := by
    rw [h.rem]
    intro x hx
    obtain ⟨hxF, hxU⟩ := ZFSet.mem_inter.mp hx
    exact ZFSet.mem_sdiff.mpr ⟨hf.1 hxF,
      fun hxX ↦ hn ⟨x, ZFSet.mem_inter.mpr ⟨hxF, hxX⟩, hxU⟩⟩
  obtain ⟨J, hJ, hg⟩ := hc _ (inter_mem hF (trans h.b_mem hU))
    (hf.inter (h.clopen _ hU).1) hs
  obtain ⟨b, hb, hbj⟩ := hr _ (hl.trace _ hU) (ZFSet.mem_inter.mpr ⟨hpU, hl.oldR hp⟩) J hJ
  obtain ⟨B, hB, rfl⟩ := hl.lift _ (he.1 hb)
  have hbu := hl.mono _ hB _ hU fun _ hy ↦ (ZFSet.mem_sdiff.mp (hbj hy)).1
  obtain ⟨x, hxF, hxB⟩ := (ht _ hB).mp hb
  have hxJ := hg (ZFSet.mem_inter.mpr ⟨hxF, hbu hxB⟩)
  have hxK := hl.oldR (hl.rem ▸ hj J hJ hxJ)
  exact (ZFSet.mem_sdiff.mp (hbj (ZFSet.mem_inter.mpr ⟨hxB, hxK⟩))).2 hxJ

/-- The closure condition implies saturation of the old hit codes. -/
theorem holds_of_close (hA : A.T.Internal V) (h : T.Good V) (hl : A.Lifting T)
    (hj : ∀ J ∈ A.J, J ⊆ T.R) (hcl : T.Close V)
    (hc : ∀ G ∈ V, T.Closed G → G ⊆ T.R → ∃ J ∈ A.J, G ⊆ J) : A.Holds V := by
  intro E hE he p hp hr
  obtain ⟨F, hF, hf, ht⟩ := represent_hit hA h hl.trace E hE he
  have ha := adh_of_reaches h hl hj hc he hF hf ht hp hr
  obtain ⟨D, hD, hs, hd, hh⟩ := Space.tight_of_close h hcl (inter_mem hF h.x_mem)
    (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2) ha
  obtain ⟨a, ha', hu⟩ := h.sat D hD (fun _ hx ↦ (ZFSet.mem_inter.mp (hs hx)).2)
    hd p (hl.rem.symm ▸ hp) hh
  refine ⟨a, ha', fun x _ hx b hb hxb ↦ ?_⟩
  have hx' := hl.fibre hx
  have hxX := (h.at_sub hx').2.2
  have hxF := hf.2 x (h.x_sub hxX)
    ((hu x hxX hx').mono fun _ hy ↦ (ZFSet.mem_inter.mp (hs hy)).1)
  obtain ⟨B, hB, rfl⟩ := hl.lift b hb
  exact (ht B hB).mpr ⟨x, hxF, (ZFSet.mem_inter.mp hxb).1⟩

end TopologyByExample.Forcing.Tracked.Boundary
