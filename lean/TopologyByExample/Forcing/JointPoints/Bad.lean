/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Ideal

/-!
# Bad points of a promise

For a positive family of opens on a fixed finite set of coordinates, a point
is bad if the subfamily containing that point is small. The bad points are
closed by countable tightness. If they could not be covered by one member of
the ideal, a sequence of bad points would violate countable compactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J P T U W x y v A B C : ZFSet.{u}}

/-- A promise is a family of open sets with a common finite support
whose union is outside the ideal. -/
def Promises (V : Set ZFSet.{u}) [TransitiveModel V] (I J v P : ZFSet.{u}) :=
  v ∈ finSubsetsIn V I ∧ P ∈ V ∧ P ⊆ opens V I v ∧ ZFSet.sUnion P ∉ J

/-- Members of the promise containing the specified tuple. -/
def through (P x : ZFSet.{u}) := ZFSet.sep (fun W ↦ x ∈ W) P

theorem mem_through : W ∈ through P x ↔ W ∈ P ∧ x ∈ W := ZFSet.mem_sep

theorem through_mem (hp : P ∈ V) (hx : x ∈ V) : through P x ∈ V :=
  sep_mem_of_definable (by zfdef) hp

theorem eq_sUnion_iff : W = ZFSet.sUnion P ↔
    (∀ x ∈ W, ∃ U ∈ P, x ∈ U) ∧ ∀ U ∈ P, U ⊆ W := by
  constructor
  · rintro rfl
    exact ⟨fun _ h ↦ ZFSet.mem_sUnion.mp h, fun _ hu _ h ↦ ZFSet.mem_sUnion.mpr ⟨_, hu, h⟩⟩
  · rintro ⟨h, h'⟩
    refine ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_sUnion.mpr (h x hx), fun h ↦ ?_⟩
    obtain ⟨U, hu, hx⟩ := ZFSet.mem_sUnion.mp h
    exact h' U hu hx

theorem definable_sUnion_eq : Definable2 V fun W P ↦ W = ZFSet.sUnion P := by
  simp only [eq_sUnion_iff]
  zfdef

theorem eq_union_through_iff : W = ZFSet.sUnion (through P x) ↔
    (∀ y ∈ W, ∃ U ∈ P, x ∈ U ∧ y ∈ U) ∧ ∀ U ∈ P, x ∈ U → U ⊆ W := by
  rw [eq_sUnion_iff]
  constructor
  · rintro ⟨h, h'⟩
    refine ⟨fun y hy ↦ ?_, fun U hu hx ↦ h' U (mem_through.mpr ⟨hu, hx⟩)⟩
    obtain ⟨U, hu, h⟩ := h y hy
    exact ⟨U, (mem_through.mp hu).1, (mem_through.mp hu).2, h⟩
  · rintro ⟨h, h'⟩
    refine ⟨fun y hy ↦ ?_, fun U hu ↦ h' U (mem_through.mp hu).1 (mem_through.mp hu).2⟩
    obtain ⟨U, hu, hx, h⟩ := h y hy
    exact ⟨U, mem_through.mpr ⟨hu, hx⟩, h⟩

theorem definable_union_through : Definable3 V fun P x W ↦ W = ZFSet.sUnion (through P x) := by
  simp only [eq_union_through_iff]
  zfdef

/-- Points where restricting the family to sets through the point loses positivity. -/
def bad (V : Set ZFSet.{u}) [TransitiveModel V] (I J P : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ∃ W ∈ J, W = ZFSet.sUnion (through P x)) (tuples V I)

theorem mem_bad : x ∈ bad V I J P ↔ x ∈ tuples V I ∧ ZFSet.sUnion (through P x) ∈ J := by
  simp [bad, ZFSet.mem_sep]

theorem bad_mem (hI : I ∈ V) (hj : J ∈ V) (hp : P ∈ V) : bad V I J P ∈ V :=
  sep_mem_of_definable (by zfdef [definable_union_through]) (tuples_mem hI)

namespace Ideal

variable (H : Ideal V I J)
include H

theorem bad_closed (hp : Promises V I J v P) :
    closure V I v (bad V I J P) ⊆ bad V I J P := by
  intro x hx
  obtain ⟨hv, hp, hs, -⟩ := hp
  have hb := bad_mem H.mem H.memJ hp
  have hxt := (mem_closure.mp hx).1
  obtain ⟨C, hc, h⟩ := H.tight hv hb hx
  obtain ⟨hc, hb', hcc⟩ := (mem_ctbl hb).mp hc
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hc H.memJ
    (P := fun y W ↦ W = ZFSet.sUnion (through P y))
    (by zfdef [definable_union_through]) fun _ hy ↦ ⟨_, (mem_bad.mp (hb' hy)).2, rfl⟩
  have hu := opens_sUnion H.mem (through_mem hp (trans (tuples_mem H.mem) hxt))
    (v := v) fun _ h ↦ hs (mem_through.mp h).1
  refine mem_bad.mpr ⟨hxt, H.of_covered ((mem_basis H.mem).mpr ⟨_, hv, hu⟩)
    ((mem_ctbl H.memJ).mpr ⟨ran_mem hf, ran_subset_of_isFunc hff,
      isCountableIn_ran hc hcc hf hff⟩) fun z hz ↦ ?_⟩
  obtain ⟨U, hu, hzu⟩ := ZFSet.mem_sUnion.mp hz
  obtain ⟨hu, hxu⟩ := mem_through.mp hu
  obtain ⟨y, hy, hyu⟩ := (mem_closure.mp h).2 _ (hs hu) hxu
  refine ZFSet.mem_sUnion.mpr ⟨_, (in_range hff).mpr ⟨y, hy, rfl⟩, ?_⟩
  rw [he y hy]
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_through.mpr ⟨hu, hyu⟩, hzu⟩

/-- One member of the ideal covers all the bad points of a promise. -/
theorem covers_bad (hp : Promises V I J v P) : ∃ W ∈ J, bad V I J P ⊆ W := by
  have hb := H.bad_closed hp
  obtain ⟨hv, hp, hs, hn⟩ := hp
  have hvV := mem_of_mem_finSubsetsIn H.mem hv
  have hX := tuples_mem H.mem
  have hP := opens_sUnion H.mem hp hs
  obtain ⟨W, hw, hW⟩ := H.compl ((mem_basis H.mem).mpr ⟨_, hv, hP⟩) hn
  let U := tuples V I \ closure V I v (bad V I J P)
  have hu : U ∈ opens V I v := opens_compl_closure H.mem hvV (bad_mem H.mem H.memJ hp)
  suffices U ∉ J by
    obtain ⟨Z, hz, h⟩ := H.compl ((mem_basis H.mem).mpr ⟨_, hv, hu⟩) this
    refine ⟨Z, hz, fun x hx ↦ Classical.byContradiction fun hn ↦ ?_⟩
    exact (ZFSet.mem_sdiff.mp (h x (mem_bad.mp hx).1 hn)).2
      (subset_closure (fun _ h ↦ (mem_bad.mp h).1) hx)
  intro huJ
  let Step (n r x : ZFSet.{u}) := x ∉ W ∧ x ∉ U ∧
    ∀ k ∈ n, ∀ B ∈ P, apply r k ∈ B → x ∉ B
  have hwV := trans H.memJ hw
  have huV := trans H.memJ huJ
  have hd : Definable3 V Step := by zfdef
  obtain ⟨x₀, hx₀⟩ := exists_tuple H.mem
  obtain ⟨σ, hσ, he⟩ := exists_ord_seq_of_step omega_mem isOrdinal_omega hX hx₀ hd
    fun n hn r hr hrf hprev ↦ by
      have hnV := trans (omega_mem (M := V)) hn
      obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hnV H.memJ
        (P := fun k Z ↦ Z = ZFSet.sUnion (through P (apply r k)))
        (by zfdef [definable_union_through]) fun k hk ↦ by
          have hx := apply_mem_codomain hrf hk
          have h : apply r k ∈ closure V I v (bad V I J P) := Classical.byContradiction
            fun h ↦ (hprev k hk).2.1 (ZFSet.mem_sdiff.mpr ⟨hx, h⟩)
          exact ⟨_, (mem_bad.mp (hb h)).2, rfl⟩
      have hc := isCountableIn_of_finite hnV (finite_of_mem_omega hn)
      obtain ⟨x, hx, h⟩ := H.avoid (ctbl_insert H.memJ (H.union hw huJ)
        ((mem_ctbl H.memJ).mpr ⟨ran_mem hf, ran_subset_of_isFunc hff,
          isCountableIn_ran hnV hc hf hff⟩))
      have hn := h _ (ZFSet.mem_insert _ _)
      refine ⟨x, hx, (fun hw ↦ hn (ZFSet.mem_union.mpr (.inl hw))),
        (fun hu ↦ hn (ZFSet.mem_union.mpr (.inr hu))), fun k hk _ hp hk' hx ↦ ?_⟩
      refine h _ (ZFSet.mem_insert_iff.mpr (.inr ((in_range hff).mpr ⟨k, hk, rfl⟩))) ?_
      rw [he k hk]
      exact ZFSet.mem_sUnion.mpr ⟨_, mem_through.mpr ⟨hp, hk'⟩, hx⟩
  obtain ⟨hσ, hσf⟩ := (mem_funsIn omega_mem hX).mp hσ
  obtain ⟨w, hw, ho⟩ := (mem_basis H.mem).mp (H.sub hw)
  obtain ⟨ht, ht', hc⟩ := (mem_ctbl H.mem).mp (ctbl_finite H.mem
    (union_mem_finSubsetsIn H.mem hv hw))
  obtain ⟨x, hx, h⟩ := H.cluster hσ hσf ht ht' hc
  have hn : x ∉ W := by
    intro hx
    obtain ⟨k, hk, -, h⟩ := h _ (opens_mono
      (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) ho) hx _ ZFSet.omega_zero
    exact (he k hk).1 h
  obtain ⟨B, hb, hx⟩ := ZFSet.mem_sUnion.mp (hW x hx hn)
  have ho := h _ (opens_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) (hs hb)) hx
  obtain ⟨k, hk, -, hk'⟩ := ho _ ZFSet.omega_zero
  obtain ⟨l, hl, hkl, hl'⟩ := ho k hk
  refine (he l hl).2.2 k hkl B hb ?_ hl'
  rwa [apply_restrict (isFunction_of_isFunc hσf) ((dom_eq_of_isFunc hσf).symm ▸ hk) hkl]

end Ideal

end TopologyByExample.Forcing.CompactPoints.Joint
