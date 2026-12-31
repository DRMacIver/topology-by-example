/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Loci

/-!
# Attainment inside successive row neighbourhoods

When a point avoids a countable model's small sets, every available test in
the model can be met in the model inside each of its row neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint

open TransitiveModel PPointLimit TreePoset PointProduct PointProduct.Single

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {A : Diagram Q} {H J R K θ B p q r y t m n : ZFSet.{u}}

/-- An extension keeping the new support inside a fixed row neighbourhood. -/
def Close (A : Diagram Q) (t m p q : ZFSet.{u}) : Prop :=
  Q.Le q p ∧ PointProduct.Single.Within V ∅ (Single.row t m) (apply A.π p) (apply A.π q)

theorem Close.trans (h : Close A t m p q) (h' : Close A t m q r) : Close A t m p r :=
  ⟨h'.1.trans h.1, h.2.trans h'.2⟩

theorem Close.mono (h : Close A t m p q) (ht : t ∈ A.points)
    (hm : m ∈ ZFSet.omega) (hn : n = m ∨ n ∈ m) : Close A t n p q :=
  ⟨h.1, h.2.mono (A.single.row_mono ht hm hn)⟩

theorem close_definable (A : Diagram Q) (ht : t ∈ V) : Definable3 V (Close A t) := by
  have hπ := A.copy.mem
  have hl := Q.le_mem
  have hr := rlsq_mem (V := V)
  have hd : Definable3 V fun m p q ↦ Q.Le q p ∧ ∀ s ∈ rlsq V,
      ZFSet.pair ∅ s ∈ sup (apply A.π q) → ZFSet.pair ∅ s ∉ sup (apply A.π p) →
        NearIn s (fun i ↦ ZFSet.pair m i ∈ t) := by
    unfold ForcingPoset.Le NearIn
    zfdef [definable_sup] <;> exact fun _ ↦ sup_mem
  exact hd.of_iff fun _ _ ↦ and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦
    imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ near_row_iff.symm

/-- An elementary submodel with one test cylinder, a condition and a point
avoiding the small sets of the model. -/
structure RowModel (A : Diagram Q) (H J R θ K B p y t : ZFSet.{u}) : Prop
    extends Frame H J Q R θ K where
  cylinder : B ∈ basic V (aleph1In V)
  cylinder_mem : B ∈ K
  condition : p ∈ Q.P
  condition_mem : p ∈ K
  avoids : PointProduct.Avoids V {∅} A.τ A.J K y
  point : t ∈ A.points
  picks : Picks y ∅ t

namespace RowModel

variable (h : RowModel A H J R θ K B p y t)
include h

theorem point_mem : t ∈ V := trans A.single.points_mem h.point

theorem enter {F : ZFSet.{u} → Prop} (hq : q ∈ Q.P) (hqK : q ∈ K)
    (hF : ZFSet.sep F Q.P ∈ K) (ha : (window A q).Available F) (hm : m ∈ ZFSet.omega) :
    ∃ r ∈ K, Close A t m q r ∧ F r := by
  have hl := (A.data h.model h.conditions).order
  have hi := A.image_model h.model h.conditions hF
  have hw := (available_iff A hq (h.model.trans hF) ZFSet.sep_subset).mp
    ((window A q).available_sep.mpr ha)
  obtain ⟨s, hs, hsK, hsq, hc⟩ := A.single.enter_row h.model hl (A.copy.map_mem hq)
    (A.map_model h.model h.conditions hq hqK) hi ZFSet.sep_subset hw h.avoids h.picks h.point hm
  obtain ⟨r, hr, hrK, rfl⟩ := A.preimage h.model h.conditions hF ZFSet.sep_subset hs hsK
  obtain ⟨hr, hr'⟩ := ZFSet.mem_sep.mp hr
  exact ⟨r, hrK, ⟨(A.copy.le_iff _ hr _ hq).mpr hsq, hc⟩, hr'⟩

theorem near {F : ZFSet.{u} → Prop}
    (hh : ∀ n ∈ ZFSet.omega, ∃ q, Close A t n p q ∧ F q) : Near A p y F := by
  intro b hb hy
  obtain ⟨n, hn, hr⟩ := A.single.refines h.point hb ((A.single.boxes_iff h.picks).mp hy)
  obtain ⟨q, hq, hf⟩ := hh n hn
  refine ⟨q, hq.1.mem_left, (moves_iff A hb hq.1.mem_left).mpr ⟨hq.1, ?_⟩, hf⟩
  intro i hi C hC hic s hs hs' hs''
  obtain rfl := A.single.eq hi
  exact hr s (near_row_iff.mp (hq.2 s hs hs' hs'')) C hC hic

end RowModel

end TopologyByExample.Forcing.SplittingLimit.AtPoint
