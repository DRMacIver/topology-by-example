/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Sequences
public import TopologyByExample.Forcing.PartitionForcing.Width
public import TopologyByExample.Forcing.Proper.LaverSlalomFinite

/-!
# Finite sets in the charts for slaloms and clopens

Represent a finite set of ground objects by the set of their codes. Every
finite set of such codes comes from a finite set of the objects, and the
internal size is the number of objects when their codes are distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open ZFSet PartitionForcing

/-- Image of a finite set under a coding of its elements. -/
def finiteCodes {α : Type} (e : α → ZFSet.{u}) (s : Finset α) : ZFSet.{u} :=
  range fun i : s => e i

variable {α : Type} {e : α → ZFSet.{u}} {s : Finset α} {z : ZFSet.{u}}

theorem mem_finiteCodes : z ∈ finiteCodes e s ↔ ∃ i ∈ s, e i = z := by
  rw [finiteCodes, mem_range]
  exact ⟨fun ⟨i, h⟩ => ⟨i, i.property, h⟩, fun ⟨i, hi, h⟩ => ⟨⟨i, hi⟩, h⟩⟩

theorem mem_finiteCodes_iff (h : Function.Injective e) (i : α) :
    e i ∈ finiteCodes e s ↔ i ∈ s := by
  rw [mem_finiteCodes]
  exact ⟨fun ⟨j, hj, he⟩ => h he ▸ hj, fun hi => ⟨i, hi, rfl⟩⟩

theorem finiteCodes_fixed (h : ∀ i, Fixed (e i)) (s : Finset α) :
    Fixed (finiteCodes e s) :=
  Fixed.range fun _ => h _

theorem finiteCodes_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : ∀ i, e i ∈ N) (s : Finset α) : finiteCodes e s ∈ N :=
  TransitiveModel.finite_range_mem fun _ => h _

theorem size_finiteCodes (h : Function.Injective e) (s : Finset α) :
    size (finiteCodes e s) = s.card := by
  have he : {z | z ∈ finiteCodes e s} = e '' (s : Set α) :=
    Set.ext fun _ => mem_finiteCodes
  rw [size, he, h.encard_image, Set.encard_coe_eq_coe_finsetCard]

theorem finiteCodes_onto (h : Function.Injective e) (hz : size z ≠ ⊤)
    (hs : ∀ x ∈ z, ∃ i, e i = x) : ∃ s, finiteCodes e s = z := by
  have hf : {i | e i ∈ z}.Finite := (Set.encard_ne_top_iff.mp hz).preimage h.injOn
  refine ⟨hf.toFinset, ZFSet.ext fun x => ?_⟩
  rw [mem_finiteCodes]
  constructor
  · rintro ⟨i, hi, rfl⟩
    exact hf.mem_toFinset.mp hi
  · intro hx
    obtain ⟨i, rfl⟩ := hs x hx
    exact ⟨i, hf.mem_toFinset.mpr hx, rfl⟩

theorem nat_injective : Function.Injective zfNat.{u} :=
  fun _ _ h => zfNat_injective h

theorem nat_mem {N : Set ZFSet.{u}} [TransitiveModel N] (n : ℕ) : zfNat n ∈ N :=
  TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)

end TopologyByExample.Forcing.Reflection
