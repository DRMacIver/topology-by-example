/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import TopologyByExample.Theorems.Pracompactness
import TopologyByExample.Theorems.SparseTwin001

/-!
# A compact common-trace topology on the ultrafilters

Keep the Stone–Čech open sets with trace belonging to a fixed free
ultrafilter, along with the empty set. This preserves compactness
while making all nonempty open sets dense. Selections from tails
of the principal points still have no convergent subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.CompactTrace

/-- All ultrafilters, with a coarsening of their Stone–Čech topology. -/
structure Space where
  /-- The underlying ultrafilter. -/
  point : Ultrafilter ℕ

/-- The principal points. -/
def nat (n : ℕ) : Space := ⟨pure n⟩

private theorem nat_injective : Function.Injective nat := fun _ _ e ↦
  Ultrafilter.pure_injective (congrArg Space.point e)

instance : Nontrivial Space := nat_injective.nontrivial

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (Space.mk ⁻¹' U) ∧ (U.Nonempty → nat ⁻¹' U ∈ hyperfilter ℕ)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ univ_mem⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun h ↦
    inter_mem (hu.2 (h.mono inter_subset_left)) (hv.2 (h.mono inter_subset_right))⟩
  isOpen_sUnion _ h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    rintro ⟨x, hx⟩
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp hx
    exact mem_of_superset ((h U hu).2 ⟨x, hm⟩) (preimage_mono (subset_sUnion_of_mem hu))

instance : CompactSpace Space := by
  have hs : Function.Surjective Space.mk := fun p ↦ ⟨p.point, rfl⟩
  exact hs.compactSpace ⟨fun _ h ↦ h.1⟩

instance : T1Space Space where
  t1 p := by
    refine isOpen_compl_iff.mp ⟨?_, fun _ ↦
      ((finite_singleton p).preimage nat_injective.injOn).compl_mem_hyperfilter⟩
    have hi : Function.Injective Space.mk := fun _ _ e ↦ congrArg Space.point e
    exact ((finite_singleton p).preimage hi.injOn).isClosed.isOpen_compl

instance : PreirreducibleSpace Space where
  isPreirreducible_univ _ _ hu hv ha hb := by
    obtain ⟨n, hn, hm⟩ := Filter.nonempty_of_mem (inter_mem
      (hu.2 (ha.mono inter_subset_right)) (hv.2 (hb.mono inter_subset_right)))
    exact ⟨nat n, mem_univ _, hn, hm⟩

theorem cardinality : #Space = 2 ^ 𝔠 := by
  let e : Space ≃ Ultrafilter ℕ := ⟨Space.point, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]

private theorem open_tail (n : ℕ) : IsOpen (nat '' Ici n) := by
  constructor
  · refine isOpen_iff_forall_mem_open.mpr ?_
    rintro p ⟨m, hm, he⟩
    have he' : pure m = p := congrArg Space.point he
    subst p
    refine ⟨_, ?_, ultrafilter_isOpen_basic {m}, Ultrafilter.mem_pure.mpr rfl⟩
    intro q hq
    obtain ⟨k, hk, h⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton m) hq
    obtain rfl : k = m := hk
    exact ⟨k, hm, congrArg Space.mk h.symm⟩
  intro _
  rw [nat_injective.preimage_image]
  exact Nat.hyperfilter_le_atTop (Ici_mem_atTop n)

theorem not_baire : ¬ BaireSpace Space := by
  intro h
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen open_tail fun n ↦
    (open_tail n).dense ⟨nat n, n, self_mem_Ici, rfl⟩).nonempty
  obtain ⟨n, _, rfl⟩ := mem_iInter.mp hx 0
  obtain ⟨m, hm, he⟩ := mem_iInter.mp hx (n + 1)
  exact Nat.not_succ_le_self n ((show n + 1 ≤ m from hm).trans_eq (nat_injective he))

private theorem avoids {f : ℕ → ℕ} (hf : ∀ n, n ≤ f n) (p : Space) :
    ¬ Tendsto (nat ∘ f) atTop (𝓝 p) := by
  intro ht
  have hi : (range f).Infinite := by
    intro h
    obtain ⟨m, hm⟩ := h.bddAbove
    exact Nat.not_succ_le_self m ((hf (m + 1)).trans (hm (mem_range_self _)))
  obtain ⟨B, hs, hb, hF, hp⟩ :=
    InfiniteThinning.exists_infinite_subset_notMem₂ hi (hyperfilter ℕ) p.point
  let W := {q : Space | Bᶜ ∈ q.point}
  have hw : IsOpen W := ⟨ultrafilter_isOpen_basic _, fun _ ↦
    Ultrafilter.compl_mem_iff_notMem.mpr hF⟩
  obtain ⟨N, hn⟩ := eventually_atTop.mp
    (ht.eventually (hw.mem_nhds (Ultrafilter.compl_mem_iff_notMem.mpr hp)))
  refine hb (((finite_Iio N).image f).subset fun n hn' ↦ ?_)
  obtain ⟨m, rfl⟩ := hs hn'
  exact ⟨m, lt_of_not_ge fun he ↦ Ultrafilter.mem_pure.mp (hn m he) hn', rfl⟩

theorem not_selectivelySequential : ¬ SelectivelySequentiallyPseudocompactSpace Space := by
  intro h
  obtain ⟨u, hu, p, φ, hφ, ht⟩ := h _ open_tail fun n ↦ ⟨nat n, n, self_mem_Ici, rfl⟩
  choose f hf he using hu
  have he' : u = nat ∘ f := (funext he).symm
  rw [he'] at ht
  exact avoids (f := f ∘ φ) (fun n ↦ (hφ.id_le n).trans (hf _)) p ht

end TopologyByExample.CompactTrace
