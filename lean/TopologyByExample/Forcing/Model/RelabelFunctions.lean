/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.RelabelSets
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Transport of internal relations and functions

A graph changes by changing both coordinates of every ordered pair. This
works for families indexed by a moving subspace as well as for sequences,
where only the values change.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Relabel

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X Y A B x y : ZFSet.{u}} (e : Relabel M X)

/-- Keep one coordinate unchanged, for example the index of a sequence. -/
def fixed (hx : X ∈ M) : Relabel M X where
  mem := hx
  label := id
  term := .var 0
  inj _ _ _ _ h := h

theorem fixed_image (hx : X ∈ M) : (fixed hx).image A = A := by
  ext x
  rw [(fixed hx).mem_image]
  exact ⟨fun ⟨y, hy, h⟩ ↦ h.symm ▸ hy, fun h ↦ ⟨x, h, rfl⟩⟩

variable (d : Relabel M Y) {f : ZFSet.{u}}

/-- Relabel the two coordinates independently. -/
def prod : Relabel M (ZFSet.prod X Y) where
  mem := prod_mem e.mem d.mem
  label p := ZFSet.pair (e.label (pairLeft p)) (d.label (pairRight p))
  term := .pair (e.term.substitute (.last (.left (.var 0))))
    (d.term.substitute (.last (.right (.var 0))))
  inj := by
    intro p hp q hq h
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨x', hx', y', hy', rfl⟩ := ZFSet.mem_prod.mp hq
    simp only [pairLeft_pair, pairRight_pair, ZFSet.pair_inj] at h
    exact ZFSet.pair_inj.mpr ⟨e.inj hx hx' h.1, d.inj hy hy' h.2⟩

theorem prod_pair : (e.prod d).label (ZFSet.pair x y) = ZFSet.pair (e.label x) (d.label y) := by
  simp only [prod, pairLeft_pair, pairRight_pair]

theorem prod_image :
    ZFSet.prod (e.image X) (d.image Y) = (e.prod d).image (ZFSet.prod X Y) := by
  ext p
  rw [ZFSet.mem_prod, (e.prod d).mem_image]
  constructor
  · rintro ⟨x, hx, y, hy, rfl⟩
    obtain ⟨x, hu, rfl⟩ := e.mem_image.mp hx
    obtain ⟨y, hv, rfl⟩ := d.mem_image.mp hy
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩, (e.prod_pair d).symm⟩
  · rintro ⟨q, hq, rfl⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hq
    exact ⟨_, e.maps hx, _, d.maps hy, e.prod_pair d⟩

theorem pair_mem (hs : f ⊆ ZFSet.prod X Y) (hx : x ∈ X) (hy : y ∈ Y) :
    ZFSet.pair (e.label x) (d.label y) ∈ (e.prod d).image f ↔ ZFSet.pair x y ∈ f := by
  rw [← e.prod_pair d]
  exact (e.prod d).label_mem (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩) hs

private theorem func_iff (hs : f ⊆ ZFSet.prod X Y) :
    ZFSet.IsFunc X Y f ↔ ∀ x ∈ X, ∃ y ∈ Y, ZFSet.pair x y ∈ f ∧
      ∀ z ∈ Y, ZFSet.pair x z ∈ f → z = y := by
  constructor
  · intro h x hx
    obtain ⟨y, hy, he⟩ := h.2 x hx
    exact ⟨y, (ZFSet.pair_mem_prod.mp (hs hy)).2, hy, fun z _ ↦ he z⟩
  · refine fun h ↦ ⟨hs, fun x hx ↦ ?_⟩
    obtain ⟨y, _, hy, he⟩ := h x hx
    exact ⟨y, hy, fun z hz ↦ he z (ZFSet.pair_mem_prod.mp (hs hz)).2 hz⟩

theorem func (hs : f ⊆ ZFSet.prod X Y) :
    ZFSet.IsFunc (e.image X) (d.image Y) ((e.prod d).image f) ↔ ZFSet.IsFunc X Y f := by
  have ht := (e.prod d).mono hs
  rw [← e.prod_image d] at ht
  rw [func_iff ht, func_iff hs, e.forall_image]
  refine forall₂_congr fun x hx ↦ d.exists_image.trans <| exists_congr fun y ↦
    and_congr_right fun hy ↦ and_congr (e.pair_mem d hs hx hy) ?_
  rw [d.forall_image]
  exact forall₂_congr fun z hz ↦ imp_congr (e.pair_mem d hs hx hz) (d.label_eq hz hy)

theorem value (hf : ZFSet.IsFunc X Y f) (hx : x ∈ X) :
    apply ((e.prod d).image f) (e.label x) = d.label (apply f x) :=
  (pair_mem_iff_apply_eq ((e.func d hf.1).mpr hf) (e.maps hx)).mp
    ((e.pair_mem d hf.1 hx (apply_mem_codomain hf hx)).mpr (pair_apply_mem_of_isFunc hf hx))

theorem functions :
    funsIn M (e.image X) (d.image Y) = (e.prod d).power.image (funsIn M X Y) := by
  ext g
  rw [mem_funsIn (e.image_mem e.mem) (d.image_mem d.mem), (e.prod d).power.mem_image]
  constructor
  · rintro ⟨hg, ht⟩
    have hp := (mem_powersetIn (prod_mem (e.image_mem e.mem) (d.image_mem d.mem))).mpr ⟨hg, ht.1⟩
    rw [e.prod_image d, (e.prod d).powerset] at hp
    obtain ⟨f, hf, rfl⟩ := (e.prod d).power.mem_image.mp hp
    obtain ⟨hm, hs⟩ := (mem_powersetIn (prod_mem e.mem d.mem)).mp hf
    exact ⟨f, (mem_funsIn e.mem d.mem).mpr ⟨hm, (e.func d hs).mp ht⟩, rfl⟩
  · rintro ⟨f, hf, rfl⟩
    obtain ⟨hm, ht⟩ := (mem_funsIn e.mem d.mem).mp hf
    exact ⟨(e.prod d).image_mem hm, (e.func d ht.1).mpr ht⟩

theorem forall_functions {P : ZFSet.{u} → Prop} :
    (∀ g ∈ funsIn M (e.image X) (d.image Y), P g) ↔
      ∀ f ∈ funsIn M X Y, P ((e.prod d).image f) :=
  (e.functions d).symm ▸ (e.prod d).power.forall_image

theorem exists_functions {P : ZFSet.{u} → Prop} :
    (∃ g ∈ funsIn M (e.image X) (d.image Y), P g) ↔
      ∃ f ∈ funsIn M X Y, P ((e.prod d).image f) :=
  (e.functions d).symm ▸ (e.prod d).power.exists_image

/-- Apply labels to the values of a sequence, leaving its indices unchanged. -/
def sequence (f : ZFSet.{u}) := ((fixed omega_mem).prod e).image f

theorem sequence_apply (hf : f ∈ funsIn M ZFSet.omega X) (hx : x ∈ ZFSet.omega) :
    apply (e.sequence f) x = e.label (apply f x) :=
  (fixed omega_mem).value e ((mem_funsIn omega_mem e.mem).mp hf).2 hx

theorem forall_sequences {P : ZFSet.{u} → Prop} :
    (∀ g ∈ funsIn M ZFSet.omega (e.image X), P g) ↔
      ∀ f ∈ funsIn M ZFSet.omega X, P (e.sequence f) := by
  simpa only [fixed_image, sequence] using (fixed (omega_mem (M := M))).forall_functions e (P := P)

theorem exists_sequences {P : ZFSet.{u} → Prop} :
    (∃ g ∈ funsIn M ZFSet.omega (e.image X), P g) ↔
      ∃ f ∈ funsIn M ZFSet.omega X, P (e.sequence f) := by
  simpa only [fixed_image, sequence] using (fixed (omega_mem (M := M))).exists_functions e (P := P)

end TopologyByExample.Forcing.Relabel
