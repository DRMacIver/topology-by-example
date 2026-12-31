/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Sections

/-!
# Projections corresponding to neighbourhoods of the missing point

For each neighbourhood take the closure of the projection of the
corresponding part of the relation. The section at the missing point is
the intersection of this directed family. By compactness any closed set
disjoint from the section already misses one of these closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {E F H A B b z p t r d c : ZFSet.{u}}

namespace Track

/-- The projection of the part of the relation where the second point contains `W`. -/
def projection (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u}) (k E W : ZFSet.{u}) :=
  ZFSet.sep (fun y ↦ ∃ η ∈ aleph1In V, In k η W ∧ ZFSet.pair y η ∈ E) T.X

/-- Adherence to this projection. -/
def Sees (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u}) (k E W x : ZFSet.{u}) : Prop :=
  ∀ b ∈ T.B, x ∈ b →
    ∃ y ∈ T.X, ∃ η ∈ aleph1In V, y ∈ b ∧ In k η W ∧ ZFSet.pair y η ∈ E

theorem sees_iff : Sees V T k E W x ↔ T.Adh (projection V T k E W) x := by
  constructor
  · intro h b hb hxb
    obtain ⟨y, hy, η, hη, hyb, hi, he⟩ := h b hb hxb
    exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, η, hη, hi, he⟩, hyb⟩
  · intro h b hb hxb
    obtain ⟨y, hy, hyb⟩ := h b hb hxb
    obtain ⟨hy, η, hη, hi, he⟩ := ZFSet.mem_sep.mp hy
    exact ⟨y, hy, η, hη, hyb, hi, he⟩

theorem definable_sees (hT : T.Internal V) (S : PointList V R k) (hE : E ∈ V) :
    Definable2 V (Sees V T k E) := by
  have hB := hT.b_mem
  have hX := hT.x_mem
  have h1 := aleph1In_mem (M := V)
  have hk := S.filt_mem
  unfold Sees In
  zfdef

theorem projection_mem (hT : T.Internal V) (S : PointList V R k) (hE : E ∈ V)
    (hW : W ∈ realsIn V) : projection V T k E W ∈ V := by
  have h1 := aleph1In_mem (M := V)
  have hk := S.filt_mem
  have hW' := trans realsIn_mem hW
  exact sep_mem_of_definable (by unfold In; zfdef) hT.x_mem

theorem projection_mono (S : PointList V R k) (hW : W ∈ realsIn V) (hs : U ⊆ W) :
    projection V T k E U ⊆ projection V T k E W := by
  intro y hy
  obtain ⟨hy, η, hη, hi, he⟩ := ZFSet.mem_sep.mp hy
  exact ZFSet.mem_sep.mpr ⟨hy, η, hη, (S.isUltra hη).up hi hW hs, he⟩

theorem miss_projection (hT : T.Good V) (S : PointList V R k) (hz : z ∈ V)
    (hzu : IsUltra V (· ∈ z)) (hE : E ∈ V) (hA : A ∈ V) (hcl : T.Closed A)
    (hm : ∀ x ∈ A, x ∉ sectionAt V T R k z E) :
    ∃ W ∈ realsIn V, Around V R z W ∧ ∀ x ∈ A, ¬ Sees V T k E W x := by
  have hK := hT.k_mem
  have hr := realsIn_mem (V := V)
  let C := ZFSet.sep (fun D ↦ ∃ W ∈ realsIn V, Around V R z W ∧
    ∀ x ∈ T.K, x ∈ D ↔ Sees V T k E W x) (powersetIn V T.K)
  have hC : C ∈ V := sep_mem_of_definable (by
    zfdef [definable_around S.toFarRel hz, definable_sees hT.toInternal S hE]) (powersetIn_mem hK)
  have mem W (hW : W ∈ realsIn V) (hi : Around V R z W) :
      T.closure (projection V T k E W) ∈ C := ZFSet.mem_sep.mpr ⟨(mem_powersetIn hK).mpr
    ⟨Space.closure_mem hT.toInternal (projection_mem hT.toInternal S hE hW), ZFSet.sep_subset⟩,
    W, hW, hi, fun x hx ↦ by rw [Space.mem_closure, and_iff_right hx, sees_iff]⟩
  have rep D (hD : D ∈ C) : ∃ W ∈ realsIn V, Around V R z W ∧
      D = T.closure (projection V T k E W) := by
    obtain ⟨hs, W, hW, hi, he⟩ := ZFSet.mem_sep.mp hD
    refine ⟨W, hW, hi, ?_⟩
    ext x
    rw [Space.mem_closure, ← sees_iff]
    exact ⟨fun hx ↦ ⟨((mem_powersetIn hK).mp hs).2 hx,
      (he x (((mem_powersetIn hK).mp hs).2 hx)).mp hx⟩, fun ⟨hx, hh⟩ ↦ (he x hx).mpr hh⟩
  have hc D (hD : D ∈ C) : T.Closed D := by
    obtain ⟨_, -, -, rfl⟩ := rep D hD
    exact T.closed_closure _
  have mono {U W} (hW : W ∈ realsIn V) (hs : U ⊆ W) :
      T.closure (projection V T k E U) ⊆ T.closure (projection V T k E W) := by
    intro x hx
    obtain ⟨hx, ha⟩ := Space.mem_closure.mp hx
    exact Space.mem_closure.mpr ⟨hx, ha.mono (projection_mono S hW hs)⟩
  have hd D (hD : D ∈ C) F (hF : F ∈ C) : ∃ J ∈ C, J ⊆ D ∧ J ⊆ F := by
    obtain ⟨W, hW, hi, rfl⟩ := rep D hD
    obtain ⟨U, hU, hj, rfl⟩ := rep F hF
    have hh := Around.inter S.toFarRel (fun _ h _ h' ↦ hzu.inter h h') hW hU hi hj
    exact ⟨_, mem _ (inter_reals hW hU) hh, mono hW (fun _ h ↦ (ZFSet.mem_inter.mp h).1),
      mono hU (fun _ h ↦ (ZFSet.mem_inter.mp h).2)⟩
  by_contra! hn
  obtain ⟨x, hx, hh⟩ := Space.directed_compact hT hA hcl hC hc
    ⟨_, mem _ omega_reals (around_omega S hzu)⟩ hd fun D hD ↦ by
      obtain ⟨W, hW, hi, rfl⟩ := rep D hD
      obtain ⟨y, hy, hy'⟩ := hn W hW hi
      exact ⟨y, hy, Space.mem_closure.mpr ⟨hcl.1 hy, sees_iff.mp hy'⟩⟩
  exact hm x hx (ZFSet.mem_sep.mpr ⟨hcl.1 hx, fun b hb hxb W hW hi ↦
    sees_iff.mpr (Space.mem_closure.mp (hh _ (mem W hW hi))).2 b hb hxb⟩)

end Track

end TopologyByExample.Forcing.Tracked
