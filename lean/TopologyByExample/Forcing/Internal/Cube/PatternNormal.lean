/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Separation
public import TopologyByExample.Forcing.Internal.Cube.PatternSeparation
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Separating by increasing finite supports

Once the two sides can be distinguished on a common countable set of coordinates,
test those coordinates in order. A point is assigned to a side if some initial
segment meets that side alone. The two open sets are disjoint because the tests
are nested.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {Γ D r δ e Y Z x : ZFSet.{u}}

/-- One side of the separation, formed in the ambient cube. -/
def side (M : Set ZFSet.{u}) [TransitiveModel M] (δ e Y Z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega,
    Hit Y (segment δ e n) x ∧ ¬ Hit Z (segment δ e n) x)
    (powersetIn M (aleph1In M))

derive_zf side

private theorem hit_transport {F G y : ZFSet.{u}} (h : Hit Y F x) (hs : G ⊆ F)
    (ha : Agrees G y x) : Hit Y G y := by
  obtain ⟨z, hz, he⟩ := h
  exact ⟨z, hz, (he.mono hs).trans ha.symm⟩

theorem side_open (hδ : δ ∈ aleph1In M) (he : e ∈ M) (hi : IsInjection δ ZFSet.omega e)
    (hY : Y ∈ M) (hZ : Z ∈ M) : side M δ e Y Z ∈ opens M (aleph1In M) := by
  have hδM := trans aleph1In_mem hδ
  refine (mem_opens aleph1In_mem).mpr ⟨⟨by in_model, ZFSet.sep_subset⟩, fun x hx ↦ ?_⟩
  obtain ⟨-, n, hn, hhit, hmiss⟩ := ZFSet.mem_sep.mp hx
  have hf := finSubsets_mono hδM aleph1In_mem (isOrdinal_aleph1In.subset_of_mem hδ)
    (segment_mem hδM hi hn)
  exact ⟨_, hf, fun y hy ha ↦ ZFSet.mem_sep.mpr ⟨hy, n, hn,
    hit_transport hhit subset_rfl ha, fun h ↦ hmiss (hit_transport h subset_rfl ha.symm)⟩⟩

theorem side_disjoint (h : x ∈ side M δ e Y Z) : x ∉ side M δ e Z Y := by
  intro h'
  obtain ⟨-, n, hn, hy, hz⟩ := ZFSet.mem_sep.mp h
  obtain ⟨-, m, hm, hz', hy'⟩ := ZFSet.mem_sep.mp h'
  rcases (isOrdinal_omega.mem hn).mem_trichotomous (isOrdinal_omega.mem hm) with h | rfl | h
  · exact hz (hit_transport hz' (segment_mono ((isOrdinal_omega.mem hm).subset_of_mem h))
      (fun _ _ ↦ Iff.rfl))
  · exact hz hz'
  · exact hy' (hit_transport hy (segment_mono ((isOrdinal_omega.mem hn).subset_of_mem h))
      (fun _ _ ↦ Iff.rfl))

theorem Avoids.mem_side (h : Avoids M δ Z Y) (hδ : δ ∈ M) (hi : IsInjection δ ZFSet.omega e)
    (hx : x ∈ Y) (hx' : x ∈ powersetIn M (aleph1In M)) : x ∈ side M δ e Y Z := by
  obtain ⟨F, hF, hmiss⟩ := h x hx
  obtain ⟨n, hn, hs⟩ := (onTail_subset_segment hδ hi hF).exists isInfinite_omega
  exact ZFSet.mem_sep.mpr ⟨hx', n, hn, ⟨x, hx, fun _ _ ↦ Iff.rfl⟩,
    fun h ↦ hmiss (hit_transport h hs (fun _ _ ↦ Iff.rfl))⟩

/-- The countable coordinate test gives an internal separation of two sets. -/
theorem separates_of_mutual_avoidance (S : (ambient M).Part)
    (hY : Y ∈ powersetIn M S.val) (hZ : Z ∈ powersetIn M S.val)
    (hδ : δ ∈ aleph1In M) (hy : Avoids M δ Z Y) (hz : Avoids M δ Y Z) :
    Separates S.traces Y Z := by
  obtain ⟨hY, sy⟩ := (mem_powersetIn S.mem).mp hY
  obtain ⟨hZ, sz⟩ := (mem_powersetIn S.mem).mp hZ
  have hδM := trans aleph1In_mem hδ
  obtain ⟨e, he, hi⟩ := isCountableIn_of_mem_aleph1In hδ
  exact ⟨_, S.trace_open (side_open hδ he hi hY hZ),
    _, S.trace_open (side_open hδ he hi hZ hY),
    fun _ h ↦ ZFSet.mem_inter.mpr ⟨hy.mem_side hδM hi h (S.subset (sy h)), sy h⟩,
    fun _ h ↦ ZFSet.mem_inter.mpr ⟨hz.mem_side hδM hi h (S.subset (sz h)), sz h⟩,
    fun _ h h' ↦ side_disjoint (ZFSet.mem_inter.mp h).1 (ZFSet.mem_inter.mp h').1⟩

/-- The row closure is completely normal in the model. -/
theorem Run.completelyNormal (h : Run M Γ D r) (hp : Predicts M Γ) (d : Rows M r) :
    CompletelyNormal M d.compactum.val d.compactum.traces := by
  intro Y hY Z hZ hz hy
  obtain ⟨δ, hδ, h₁, h₂⟩ := h.mutual_avoidance hp d hY hZ hy hz
  exact separates_of_mutual_avoidance d.compactum hY hZ hδ h₂ h₁

end TopologyByExample.Forcing.InternalCube.Binary
