/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Window
public import TopologyByExample.Forcing.SplittingLimit.Accumulation

/-!
# Attainment near a point of the forcing family

A test is attained near a point if it is possible in every box containing that
point. We consider the tests indexed by finite families of cylinders meeting a
given plate, and those meeting a given fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint

open TransitiveModel PPointLimit PointProduct PointProduct.Single SplittingLimit.Frame
open FarRelationRows (fst snd)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {H J K θ p x j C y b a f : ZFSet.{u}} {A : Diagram Q} {E : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A test has a witness for each box containing the point. -/
def Near (A : Diagram Q) (p y : ZFSet.{u}) (F : ZFSet.{u} → Prop) : Prop :=
  ∀ b ∈ bxs V {∅}, InBox V {∅} y b →
    ∃ q ∈ Q.P, ZFSet.pair b q ∈ (window A p).moves ∧ F q

/-- Every test on cylinders meeting the designated plate is attainable near the point. -/
def NearPlate (A : Diagram Q) (H p : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → Prop)
    (j y : ZFSet.{u}) : Prop :=
  ∀ C ∈ finSubsetsIn V (basic V (aleph1In V)), (∀ U ∈ C, Meets V H j U) → Near A p y (E C)

/-- Every test on cylinders meeting the fibre over a branch is attainable near the point. -/
def NearFibre (A : Diagram Q) (H p x : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → Prop)
    (a y : ZFSet.{u}) : Prop :=
  ∀ C ∈ finSubsetsIn V (basic V (aleph1In V)),
    (∀ U ∈ C, ∃ z ∈ fibre V H a (x ∩ a), Hits z U) → Near A p y (E C)

theorem near_definable (hm : (window A p).moves ∈ V) (he : Definable2 V E) :
    Definable2 V fun C y ↦ Near A p y (E C) := by
  have hb := bxs_mem A.single.fams.index_mem
  have hi := definable_inBox A.single.fams.index_mem
  have hq := Q.P_mem
  unfold Near
  zfdef [hi, he]

theorem nearPlate_definable (hm : (window A p).moves ∈ V) (he : Definable2 V E)
    (hH : H ∈ V) : Definable2 V (NearPlate A H p E) := by
  have hc := finSubsetsIn_mem (basic_mem (aleph1In_mem (M := V)))
  have hn := near_definable hm he
  unfold NearPlate
  zfdef [hn, definable_meets]

theorem nearFibre_definable (hm : (window A p).moves ∈ V) (he : Definable2 V E)
    (hH : H ∈ V) (hx : x ∈ V) : Definable2 V (NearFibre A H p x E) := by
  have hc := finSubsetsIn_mem (basic_mem (aleph1In_mem (M := V)))
  have hn := near_definable hm he
  have hb := branches_mem hH
  unfold NearFibre fibre
  zfdef [hn, definable_hits]

theorem nearFibre_of_reaches {g : ZFSet.{u}}
    (hr : Reaches V H a (x ∩ a) f) (h : ∀ n ∈ ZFSet.omega, NearPlate A H p E
      (apply f n) (apply g n)) (hc : ConvOn g b y {∅}) (hi : IsInfiniteSubOmega b) :
    NearFibre A H p x E a y := by
  intro C hC hh B hB hy
  have hf := (mem_finSubsetsIn_iff (basic_mem aleph1In_mem)).mp hC
  obtain ⟨k, hk, hl⟩ := hr.common hf.2 (fun _ hu ↦ hf.1 hu) hh
  have hX := A.single.fams.index_mem
  obtain ⟨m, hm, hm'⟩ := hc.inBox hi.1 hX hX hB (fun _ h _ _ _ ↦ h) hy
  obtain ⟨r, hr, hkr, hmr⟩ := Fams.max_omega hk hm
  obtain ⟨n, hn, hrn⟩ := hi.2 r hr
  have hs := (isOrdinal_omega.mem (hi.1 hn)).isTransitive _ hrn
  exact h n (hi.1 hn) _ hC (hl n (hi.1 hn) (hkr.elim (· ▸ hrn) (fun h ↦ hs h)))
    B hB (hm' n hn (hmr.elim (· ▸ hrn) (fun h ↦ hs h)))

end TopologyByExample.Forcing.SplittingLimit.AtPoint
