/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.SortedBook
public import TopologyByExample.Forcing.QSetIteration.Lift
public import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.Sorted.Encoding

/-!
# Transferring the splitting iteration to a larger ground model

The setup and the Cohen stages require only that the first two uncountable
cardinals are preserved. The sorting test transfers when the order stays ccc,
since it is about finite sequences. Avoiding orders only need preservation of
the reals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample

open Forcing Forcing.TransitiveModel

namespace IndependentSplitting

variable {M N : CTM.{u}}

/-- Reuse the old codes, blocks and bookkeeping sequence. -/
def Setup.over (S : Setup M) (hs : M.carrier ⊆ N.carrier)
    (h1 : aleph1In N.carrier = aleph1In M.carrier)
    (h2 : aleph2In N.carrier = aleph2In M.carrier) : Setup N where
  e := S.e
  d := S.d
  c := S.c
  raw := S.raw
  x := S.x
  i := S.i
  fam := S.fam
  e_mem := hs S.e_mem
  indexing := h1.symm ▸ S.indexing
  blocks := ⟨hs S.blocks.mem, by rw [h1]; exact S.blocks.func, S.blocks.inj⟩
  code := ⟨hs S.code.mem, by rw [h1, cohen_eq h1]; exact S.code.total,
    by rw [h1, cohen_eq h1]; exact S.code.surj⟩
  code_unique := S.code_unique
  code_zero := S.code_zero
  raw_mem := hs S.raw_mem
  raw_func := h2.symm ▸ isFunc_mono S.raw_func (fsNicePreorders_mono hs h1 h2)
  codes := by
    refine ⟨hs S.codes.x_mem, hs S.codes.i_mem, hs S.codes.B_mem, ?_, h1.symm ▸ S.codes.inj,
      S.codes.num, S.codes.num_inj, h1.symm ▸ S.codes.mem_iff⟩
    rw [h1]
    refine isFunc_mono S.codes.func fun x hx ↦ ?_
    exact mem_cantorRealsIn.mpr ⟨hs (mem_cantorRealsIn.mp hx).1, (mem_cantorRealsIn.mp hx).2⟩

end IndependentSplitting

namespace Forcing

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {R O : ZFSet.{u}}

/-- The countable chain condition bounds all antichains on `ω₁`. -/
theorem Book.IsCccOrder.boundedPreorder (h : Book.IsCccOrder W (aleph1In W) R) :
    BoundedPreorder W (aleph1In W) R := by
  refine ⟨h.refl, h.top, fun x _ y _ z _ ↦ h.trans x y z, fun A hA ha ↦ ?_⟩
  have hs : A ⊆ aleph1In W := fun x hx ↦ (ha x hx).1
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hA hs
    (h.ccc A hA hs fun x hx ↦ (ha x hx).2)
  exact ⟨β, hβ, fun x hx ↦ ZFSet.mem_asymm (hb x hx)⟩

/-- A slim sorted order remains so in any extension preserving its chain condition and `ω₁`. -/
theorem Sorted.withSort_over (hs : V ⊆ W) (ho : O ∈ V) (h1 : aleph1In W = O)
    (hc : Book.IsCccOrder W O R)
    (h : SomeSet Sorted.WithSort V (FSBook.env R O ZFSet.omega)) :
    SomeSet Sorted.WithSort W (FSBook.env R O ZFSet.omega) := by
  subst O
  obtain ⟨Y, hY, h, z, hz, rfl, hcode⟩ := h
  have ht : Sorted.SortCode V ZFSet.omega (aleph1In W) R Y ∅ := hcode
  obtain ⟨_, _, _, hsort⟩ := ht.isSortedOfMem ho (hs hY) hc.ccc
  obtain ⟨Y', hY', -, hc'⟩ := hsort.exists_sortCode
  exact ⟨Y', hY', ⟨hc.boundedPreorder, h.traces⟩, _, hz, rfl, hc'⟩

/-- The side conditions of Laver-Prikry forcing are coded by reals. -/
theorem souslinTree_assignments_eq (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (ht : IsBinarySouslinTreeIn M.carrier S) {b : Set ZFSet.{u}}
    (hb : IsGeneric (souslinTreePoset S hS ht) b) :
    powersetIn (M.extend _ hb).carrier (ZFSet.prod Hechler.FS ZFSet.omega) =
      powersetIn M.carrier (ZFSet.prod Hechler.FS ZFSet.omega) := by
  have hw := prod_mem (M := M.carrier) Hechler.FS_mem omega_mem
  have hc := isCountableIn_prod Hechler.FS_mem omega_mem
    (isCountableIn_finSeqs_omega (M := M.carrier)) isCountableIn_omega
  ext x
  have hW : ZFSet.prod Hechler.FS ZFSet.omega ∈ (M.extend _ hb).carrier :=
    subset_genericExtension _ hb.one_mem hw
  rw [mem_powersetIn hW, mem_powersetIn hw]
  exact ⟨fun ⟨hx, hs⟩ ↦ ⟨souslinTree_subset_mem M hS ht hb hx hw hc hs, hs⟩,
    fun ⟨hx, hs⟩ ↦ ⟨subset_genericExtension _ hb.one_mem hx, hs⟩⟩

/-- Avoiding forcing is unchanged in the extension. -/
theorem Avoid.small_souslinTree (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (ht : IsBinarySouslinTreeIn M.carrier S) {b : Set ZFSet.{u}}
    (hb : IsGeneric (souslinTreePoset S hS ht) b) (D X : ZFSet.{u}) :
    Avoid.small (M.extend _ hb).carrier D X = Avoid.small M.carrier D X := by
  unfold Avoid.small
  rw [souslinTree_assignments_eq M hS ht hb, souslinTree_powersetIn_omega_eq M hS ht hb]

/-- The dual forcing of an old filter base is unchanged in the extension. -/
theorem Tower.dual_souslinTree (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (ht : IsBinarySouslinTreeIn M.carrier S) {b : Set ZFSet.{u}}
    (hb : IsGeneric (souslinTreePoset S hS ht) b) (U : ZFSet.{u}) :
    Tower.dual (M.extend _ hb).carrier U = Tower.dual M.carrier U := by
  unfold Tower.dual
  rw [souslinTree_assignments_eq M hS ht hb]

end Forcing
end TopologyByExample
