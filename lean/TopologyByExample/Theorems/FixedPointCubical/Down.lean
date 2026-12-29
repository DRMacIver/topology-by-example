/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Double
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Realising descent in a finite family of charts

At each stage the graph of selected lifts embeds in the double cover.
An odd wall at the top consequently gives an odd wall in the union of
the original open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {c : ι → ι → Bit} {L : ι × Bit → Set X} {d : A.Cycle c}

variable {Y : Type*} [MetricSpace Y] {ρ : Y → Pt} {W : ι → Set Y}

theorem Atlas.down (h : Atlas π (U ∘ Prod.fst) (Nerve.double d) L) (k : Atlas ρ U A W)
    (ha : Fresh a) (ho : OddWall π a) : OddWall ρ a := by
  obtain ⟨j, hj, hz⟩ := h.mirror
  obtain ⟨g, hg, he⟩ := h.relabel k (f := Prod.fst) (fun _ ↦ subset_rfl)
    (fun _ _ hh ↦ hh.1)
  apply hj.descend h.sheet ha k.sheet hg _ ho
  intro x y hxy
  obtain ⟨u, hu⟩ := h.cover x
  obtain ⟨v, hv⟩ := h.cover y
  have ha' := k.edge (he u hu) (show g x ∈ W v.1 from hxy.symm ▸ he v hv)
  have hb' : π x = π y := by rw [← hg.coord, ← hg.coord, hxy]
  rcases twist_split d u v ha' with e | e
  · exact Or.inl ((h.eq hu hv hb').mpr e)
  exact Or.inr ((h.eq hu (hz v hv) (hb'.trans (hj.coord y).symm)).mpr e)

theorem Atlas.selection {p : ι → Bit}
    (h : Atlas π (U ∘ Prod.fst) (Nerve.double d) L)
    (k : Atlas ρ U (Nerve.retain d p) W) (ho : OddWall ρ a) : OddWall π a := by
  let f : ι → ι × Bit := fun i ↦ (i, p i)
  obtain ⟨g, hg, he⟩ := k.relabel h (f := f) (fun _ ↦ subset_rfl) (fun _ _ hh ↦ hh)
  exact hg.wall k.sheet h.sheet (k.injective h (f := f) (fun _ _ hh ↦ hh) hg he) ho

theorem id_sheet : Sheet (id : Pt → Pt) :=
  fun _ ↦ ⟨1, one_pos, fun _ _ _ _ ↦ rfl, fun _ hx ↦ ⟨_, hx, rfl⟩⟩

variable {B C : Nerve ι}

theorem coherent_of_sheets (hu : ∀ i, IsOpen (U i))
    (hv : ∀ ⦃x i j⦄, x ∈ U i → x ∈ U j → B.edge i j) (hc : B.Sheets C) :
    Coherent U C :=
  ⟨hu, fun _ _ _ _ hi _ hk e f ↦ hc.2 e f (hv hi hk)⟩

theorem descend_charts [Fintype ι] (ha : Fresh a) (hs : A.Splits) (he : A ≤ B)
    (hu : ∀ i, IsOpen (U i)) (hv : ∀ ⦃x i j⦄, x ∈ U i → x ∈ U j → B.edge i j)
    (ht : ∀ C, B.Sheets C → A ≤ C → C.Splits → OddWall (@project ι U C) a) :
    ∃ S, Sphere id S ∧ parity id a S ≠ 0 ∧ S ⊆ ⋃ i, U i := by
  have hw : OddWall (@project ι U B) a := by
    apply Nerve.descent hs he (P := fun C ↦ OddWall (@project ι U C) a) ht
    intro C hc _ c d p _ ho
    have h := coherent_of_sheets hu hv hc
    have hg := (h.double d).atlas
    have hk := coherent_of_sheets hu hv (hc.trans (Nerve.retain_sheets d p))
    exact hg.down h.atlas ha (hg.selection hk.atlas ho)
  have h := (coherent_of_sheets hu hv (Nerve.sheets_self B)).atlas
  have hi : Function.Injective (@project ι U B) := by
    intro x y heq
    obtain ⟨i, hi⟩ := h.cover x
    obtain ⟨j, hj⟩ := h.cover y
    exact (h.eq hi hj heq).mpr (hv (h.maps hi) (heq.symm ▸ h.maps hj))
  obtain ⟨Q, hq, hn⟩ := hw
  have hf : Over project id (@project ι U B) := ⟨h.sheet.continuous, fun _ ↦ rfl⟩
  refine ⟨_, hf.sphere h.sheet id_sheet hi.injOn hq, (hf.parity hi.injOn a).trans_ne hn, ?_⟩
  rintro _ ⟨x, -, rfl⟩
  obtain ⟨i, hx⟩ := h.cover x
  exact mem_iUnion.mpr ⟨_, h.maps hx⟩

assert_standard_axioms descend_charts

end TopologyByExample.FixedPointIndex.Cubical
