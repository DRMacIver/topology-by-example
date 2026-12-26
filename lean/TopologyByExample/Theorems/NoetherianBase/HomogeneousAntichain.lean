/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.DisjointRefinement
public import TopologyByExample.Theorems.NoetherianBase.Homogeneous
public import TopologyByExample.Theorems.NoetherianBase.SizeLabels

/-!
# An antichain encoding all regular open sets of a homogeneous region

Inside any subregion reserve one patch for the cardinality of a disjoint family,
and a second for a list of the π-base members forming that family. Each entry of
the list is read from an antichain in its own smaller region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X : Type} [TopologicalSpace X] [RegularSpace X] [T1Space X] {U V : Set X}

theorem Homogeneous.antichain (h : Homogeneous U) (hv : Region V) (hs : V ⊆ U) :
    HasAntichain V (RO U) := by
  obtain ⟨A, B, ha, hb, hav, hbv, hd⟩ :=
    split_regions hv.1.isOpen (h.infinite V hv hs).nontrivial
  obtain ⟨D, hD, he⟩ := pi_base U
  obtain ⟨F, hf, hp⟩ := hD.encode
  have hinf : ℵ₀ ≤ #D := (infinite_piSize h.region.1.isOpen
    (h.infinite _ h.region subset_rfl)).trans_eq he.symm
  obtain ⟨e⟩ := size_labels D hinf
  let S := {κ : Iic #D // Packs U κ.val.ord.ToType}
  let n (W : RO U) : S :=
    ⟨⟨#(F W), mk_le_mk_of_subset (hp W).1⟩, (hp W).2.smaller (mk_ord_toType _).le⟩
  have hn (W) : Nonempty ((n W).val.val.ord.ToType ≃ F W) :=
    Cardinal.eq.mp (mk_ord_toType _)
  let enum (W) := (hn W).some
  let seq (W : RO U) (i : (n W).val.val.ord.ToType) : D :=
    ⟨(enum W i).val, (hp W).1 (enum W i).property⟩
  have hseq (W) : Subtype.val '' range (seq W) = F W := by
    ext T
    constructor
    · rintro ⟨_, ⟨i, rfl⟩, rfl⟩
      exact (enum W i).property
    · intro ht
      obtain ⟨i, hi⟩ := (enum W).surjective ⟨T, ht⟩
      exact ⟨_, mem_range_self i, congrArg Subtype.val hi⟩
  obtain ⟨f, hfa, hfi⟩ := h.small_antichain ha (hav.trans hs) D he.le
  choose g hgb hgi using fun s : S ↦
    h.power_antichain hb (hbv.trans hs) _ D s.property he.le
  have eq_range (p q : S) (x : p.val.val.ord.ToType → D) (y : q.val.val.ord.ToType → D)
      (he : p = q) (hx : g p x ⊆ g q y) : range x = range y := by
    subst q
    exact congrArg range (hgi p x y hx)
  let L (W : RO U) := f (e (n W).val)
  let R (W : RO U) := g (n W) (seq W)
  have hL (W) : L W ∈ RO A := hfa _
  have hR (W) : R W ∈ RO B := hgb _ _
  refine ⟨fun W ↦ interior (closure (L W ∪ R W)), fun W ↦ combine_mem hv.1
    ((hL W).2.trans hav) ((hR W).2.trans hbv), fun W Z hwz ↦ ?_⟩
  have hnz : n W = n Z := Subtype.ext (e.injective (hfi _ _
    (combine_subset ha.1.isOpen hd (hL W) (hL Z) (hR Z).2 hwz)))
  dsimp only at hwz
  rw [union_comm (L W), union_comm (L Z)] at hwz
  have heq := eq_range _ _ (seq W) (seq Z) hnz
    (combine_subset hb.1.isOpen hd.symm (hR W) (hR Z) (hL Z).2 hwz)
  apply hf
  rw [← hseq W, ← hseq Z, heq]

end TopologyByExample.NoetherianBase
