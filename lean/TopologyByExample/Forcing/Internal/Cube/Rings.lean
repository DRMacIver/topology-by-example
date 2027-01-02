/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.BinaryPatterns
public import TopologyByExample.Forcing.Internal.Compacta.Growing
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Coloring successive differences of shrinking cylinders

A finite initial segment of the coordinates defines a cylinder around a fixed
point. A row in the difference of two successive cylinders has a prescribed
color. At every other point than the center, some finite support determines the
color of all matching rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {α r e p x c L i j n m l : ZFSet.{u}}

/-- A row agrees with the center through the smaller support, but not the larger. -/
def InRing (α r e p m l n : ZFSet.{u}) : Prop :=
  Reads r n (segment α e m) p ∧ ¬ Reads r n (segment α e l) p

derive_zf InRing

/-- The new column consists of rows in the selected rings. -/
def colored (α r e p c L : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n ↦ ∃ i ∈ L, InRing α r e p (apply c i) (apply c (insert i i)) n) ZFSet.omega

derive_zf colored

theorem colored_mem (hα : α ∈ M) (hr : r ∈ M) (he : e ∈ M) (hp : p ∈ M)
    (hc : c ∈ M) (hL : L ∈ M) : colored α r e p c L ∈ powersetIn M ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨by in_model, ZFSet.sep_subset⟩

private theorem rings_disjoint (hc : CutPoints c) (hj : j ∈ ZFSet.omega) (hi : i ∈ j)
    (h₁ : InRing α r e p (apply c i) (apply c (insert i i)) n)
    (h₂ : InRing α r e p (apply c j) (apply c (insert j j)) n) : False :=
  h₁.2 (h₂.1.mono (segment_mono (hc.succ_le hj hi)))

/-- The color of an individual ring is unambiguous. -/
theorem InRing.colored_iff (h : InRing α r e p (apply c i) (apply c (insert i i)) n)
    (hc : CutPoints c) (hL : L ⊆ ZFSet.omega) (hi : i ∈ ZFSet.omega)
    (hn : n ∈ ZFSet.omega) : n ∈ colored α r e p c L ↔ i ∈ L := by
  refine ⟨fun h' ↦ ?_, fun h' ↦ ZFSet.mem_sep.mpr ⟨hn, i, h', h⟩⟩
  obtain ⟨-, j, hj, hj'⟩ := ZFSet.mem_sep.mp h'
  rcases (isOrdinal_omega.mem hi).mem_trichotomous (isOrdinal_omega.mem (hL hj)) with
    hij | rfl | hji
  · exact (rings_disjoint hc (hL hj) hij h hj').elim
  · exact hj
  · exact (rings_disjoint hc hi hji hj' h).elim

/-- At a point different from the center, all matching rows on one finite support
belong to a single ring. -/
theorem exists_ring (hα : α ∈ M) (he : IsInjection α ZFSet.omega e)
    (hc : CutPoints c) (hd : ¬ Agrees α x p) :
    ∃ i ∈ ZFSet.omega, ∃ E ∈ finSubsetsIn M α,
      ∀ n ∈ ZFSet.omega, Reads r n E x →
        InRing α r e p (apply c i) (apply c (insert i i)) n := by
  let P (i : ZFSet.{u}) := Agrees (segment α e (apply c i)) x p
  have h₀ : P ∅ := by
    unfold P
    rw [hc.zero]
    exact fun _ hi ↦ (ZFSet.notMem_empty _ (mem_segment.mp hi).2).elim
  have hn : ∃ i ∈ ZFSet.omega, ¬ P i := by
    obtain ⟨j, hj, hne⟩ := exists_difference hd
    obtain ⟨i, hi, hji⟩ := (hc.onTail (onTail_mem_segment he hj)).exists isInfinite_omega
    exact ⟨i, hi, fun h ↦ hne (h j hji)⟩
  obtain ⟨i, hi, hP, hno⟩ := exists_falling_step h₀ hn
  refine ⟨i, hi, _, segment_mem hα he (hc.mem (ZFSet.omega_succ hi)), fun n _ hr ↦ ?_⟩
  have hs := (isOrdinal_omega.mem (hc.mem (ZFSet.omega_succ hi))).subset_of_mem (hc.step i hi)
  exact ⟨(hr.mono (segment_mono hs)).trans hP, fun h ↦ hno (hr.agrees h)⟩

/-- Away from the center there is only one compatible color. -/
theorem exists_color_support (hα : α ∈ M) (he : IsInjection α ZFSet.omega e)
    (hc : CutPoints c) (hL : L ⊆ ZFSet.omega) (hd : ¬ Agrees α x p)
    (hx : Compatible M α r x (colored α r e p c L)) :
    ∃ E ∈ finSubsetsIn M α,
      ∀ n ∈ ZFSet.omega, Reads r n E x → (n ∈ colored α r e p c L ↔ α ∈ x) := by
  obtain ⟨i, hi, E, hE, hr⟩ := exists_ring (r := r) hα he hc hd
  obtain ⟨m, hm, hmr, hmx⟩ := hx E hE
  exact ⟨E, hE, fun n hn hnr ↦ ((hr n hn hnr).colored_iff hc hL hi hn).trans
    (((hr m hm hmr).colored_iff hc hL hi hm).symm.trans hmx)⟩

end TopologyByExample.Forcing.InternalCube.Binary
