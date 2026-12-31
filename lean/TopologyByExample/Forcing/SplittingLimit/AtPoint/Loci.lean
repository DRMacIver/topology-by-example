/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Near

/-!
# A common adherence point for the attainable plates

For each small set of boxes keep the plates attainable near some point outside
those boxes. Compactness provides a branch near every resulting family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint

open TransitiveModel PPointLimit PointProduct PointProduct.Single
open FarRelationRows (fst snd definable_fst definable_snd fst_mem snd_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {H J K θ p x j y B O : ZFSet.{u}} {A : Diagram Q} {E : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The local statement to be proved for one kind of test. -/
def Local (A : Diagram Q) (H J K p B : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ y, PointProduct.Avoids V {∅} A.τ A.J K y → ∃ j ∈ J, Meets V H j B ∧ NearPlate A H p E j y

/-- The designated plates attainable near some point outside the small set of boxes. -/
def loci (A : Diagram Q) (H J p : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → Prop)
    (O : ZFSet.{u}) :=
  ZFSet.sep (fun j ↦ ∃ y ∈ pts V {∅} A.τ, ¬ InSome V {∅} y O ∧ NearPlate A H p E j y) J

theorem loci_mem (hs : System V H J) (hm : (window A p).moves ∈ V) (he : Definable2 V E)
    (hO : O ∈ A.J) : loci A H J p E O ∈ V := by
  have ho := trans A.single.ideal.mem hO
  have hp := A.single.fams.pts_mem
  have hi := definable_inSome A.single.fams.index_mem
  have hn := nearPlate_definable hm he hs.mem
  exact sep_mem_of_definable (by zfdef [hi, hn]) hs.reg

private theorem avoid_finite (A : Diagram Q) (hk : Model V θ K)
    {S : Set ZFSet.{u}} (hf : S.Finite) (hs : ∀ O ∈ S, O ∈ A.J) :
    ∃ y, PointProduct.Avoids V {∅} A.τ A.J K y ∧ ∀ O ∈ S, ¬ InSome V {∅} y O := by
  have hu : ∃ U ∈ A.J, ∀ O ∈ S, O ⊆ U := by
    induction S, hf using Set.Finite.induction_on with
    | empty => exact ⟨_, A.single.ideal.empty_mem' A.single.fams, fun _ h ↦ h.elim⟩
    | @insert O S _ _ ih =>
      obtain ⟨U, hU, h⟩ := ih fun _ hx ↦ hs _ (.inr hx)
      refine ⟨_, A.single.ideal.union A.single.fams (hs O (.inl rfl)) hU, fun q hq b hb ↦ ?_⟩
      rcases hq with rfl | hq
      exacts [ZFSet.mem_union.mpr (.inl hb), ZFSet.mem_union.mpr (.inr (h q hq hb))]
  obtain ⟨U, hU, hu⟩ := hu
  have hi := inter_mem A.single.ideal.mem hk.elem.1
  have hw := A.single.ideal.sUnion A.single.fams hi
    (isCountableIn_of_subset hi hk.elem.1 (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hk.elem.2.1)
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
  obtain ⟨y, hy, hn⟩ := A.single.ideal.exists_avoid (A.single.ideal.union A.single.fams hw hU)
  refine ⟨y, ⟨hy, fun O ho hoK h ↦ ?_⟩, fun O ho h ↦ ?_⟩
  · obtain ⟨b, hb, h⟩ := h
    exact hn ⟨b, ZFSet.mem_union.mpr (.inl (ZFSet.mem_sUnion.mpr
      ⟨O, ZFSet.mem_inter.mpr ⟨ho, hoK⟩, hb⟩)), h⟩
  obtain ⟨b, hb, h⟩ := h
  exact hn ⟨b, ZFSet.mem_union.mpr (.inr (hu O ho hb)), h⟩

theorem Local.common (hl : Local A H J K p B E) (hs : System V H J)
    (hk : Model V θ K) (hm : (window A p).moves ∈ V) (he : Definable2 V E)
    (hb : B ∈ basic V (aleph1In V)) :
    ∃ x ∈ branches V H, Hits x B ∧ ∀ O ∈ A.J, NearFamily V H (loci A H J p E O) x := by
  let R (O x : ZFSet.{u}) := Hits x B ∧ ∃ j ∈ loci A H J p E O, x ∈ plate V H j
  have hd : Definable2 V R := by
    have hB := trans (basic_mem aleph1In_mem) hb
    have hp := A.single.fams.pts_mem
    have hb := branches_mem hs.mem
    have hJ := hs.reg
    have hi := definable_inSome A.single.fams.index_mem
    have hn := nearPlate_definable hm he hs.mem
    unfold R loci plate
    zfdef [hi, hn, definable_hits, definable_fst, definable_snd] <;>
      first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem
  obtain ⟨x, hx, ha⟩ := hs.closed_branches.clusterFor aleph1In_mem (branches_mem hs.mem)
    A.single.ideal.mem hd fun _ hf hsub ↦ by
      obtain ⟨y, hy, hy'⟩ := avoid_finite A hk hf hsub
      obtain ⟨j, hj, ⟨x, hx, hxb⟩, hnear⟩ := hl y hy
      exact ⟨x, (mem_plate.mp hx).1, fun O ho ↦ ⟨hxb, j,
        ZFSet.mem_sep.mpr ⟨hj, y, hy.1, hy' O ho, hnear⟩, hx⟩⟩
  refine ⟨x, hx, ?_, fun O hO U hu hh ↦ ?_⟩
  · obtain ⟨z, -, hz, hB, -⟩ := ha _ (hood_mem aleph1In_mem (mem_basic hb).2.1) hits_self
      _ (A.single.ideal.empty_mem' A.single.fams)
    exact hB.congr fun i hi ↦ (hits_hood.mp hz i hi).symm
  obtain ⟨z, -, hz, -, j, hj, hjz⟩ := ha U hu hh O hO
  exact ⟨j, hj, z, hjz, hz⟩

end TopologyByExample.Forcing.SplittingLimit.AtPoint
