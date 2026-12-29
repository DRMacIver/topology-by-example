/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTree.Nodes
public import TopologyByExample.Forcing.OrbitTree.Permutation
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading the generic branch

Each bit can be read on any condition in the filter high enough to decide it.
Finite changes translate the branch in the same way they translate conditions,
and every proper initial segment of the changed branch is still a ground node.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTree

open TransitiveModel SouslinPair Orbit

/-- The pairs of a label and a coordinate at which the corresponding node has bit one. -/
def table (W e : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i ξ ↦ ZFSet.pair ξ (zfNat 1) ∈ apply e i) W W

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T c e π i ξ g F F' : ZFSet.{u}}

theorem table_mem (he : e ∈ V) : table (aleph1In V) e ∈ V := by
  have h1 := zfNat_mem (M := V) 1
  exact pairSep_mem (by zfdef) aleph1In_mem aleph1In_mem

namespace Codes

variable (h : Codes V T c e) (hf : Hechler.IsGenericSet V (aleph1In V) (order (aleph1In V) e) F)

include h hf

theorem above (hξ : ξ ∈ aleph1In V) : ∃ i ∈ F, ξ ∈ dom (apply e i) := by
  have hv := trans aleph1In_mem hξ
  have he := h.decoding
  let D := ZFSet.sep (fun i ↦ ξ ∈ dom (apply e i)) (aleph1In V)
  have hd : D ∈ V := sep_mem_of_definable (by zfdef) aleph1In_mem
  have hdense (i) (hi : i ∈ aleph1In V) : ∃ j ∈ D, ZFSet.pair j i ∈ order (aleph1In V) e := by
    have ht := apply_mem_codomain h.func hi
    obtain ⟨γ, hγ, hdγ, hξγ⟩ := exists_mem_aleph1In_above (h.level ht).1 hξ
    obtain ⟨u, hu, hdu, htu⟩ := (isBinarySouslinTreeIn_iff.mp h.tree).1.2.2.2.2
      _ ht _ hγ ((isOrdinal_aleph1In.mem hγ).isTransitive _ hdγ)
    refine ⟨code c u, ZFSet.mem_sep.mpr ⟨h.code_mem hu, ?_⟩,
      pair_order.mpr ⟨h.code_mem hu, hi, ?_⟩⟩
    · rwa [h.dec _ hu, hdu]
    rwa [h.dec _ hu]
  obtain ⟨i, hi, hh⟩ := hf.meets D hd hdense
  exact ⟨i, hi, (ZFSet.mem_sep.mp hh).2⟩

theorem reads (hi : i ∈ F) (hξ : ξ ∈ dom (apply e i)) :
    ξ ∈ branch (aleph1In V) (table (aleph1In V) e) F ↔ ZFSet.pair ξ (zfNat 1) ∈ apply e i := by
  have hb := h.level (apply_mem_codomain h.func (hf.sub hi))
  have hw := isOrdinal_aleph1In.isTransitive _ hb.1 hξ
  constructor
  · intro hx
    obtain ⟨-, k, hk, hb'⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨j, hj, hji, hjk⟩ := hf.dir i hi k hk
    exact hb.2.mem_of_subset (h.level (apply_mem_codomain h.func (hf.sub hj))).2
      (pair_order.mp hji).2.2 hξ ((pair_order.mp hjk).2.2 (pair_mem_pairSep.mp hb').2.2)
  exact fun hx ↦ ZFSet.mem_sep.mpr ⟨hw, i, hi, pair_mem_pairSep.mpr ⟨hf.sub hi, hw, hx⟩⟩

theorem reads_flip (hi : i ∈ F) (hξ : ξ ∈ dom (apply e i)) :
    ξ ∈ add (branch (aleph1In V) (table (aleph1In V) e) F) g ↔
      ZFSet.pair ξ (zfNat 1) ∈ flip g (apply e i) := by
  rw [mem_add, h.reads hf hi hξ, one_flip hξ]
  tauto

theorem node_mem (hg : g ∈ finSubsetsIn V (aleph1In V)) (hξ : ξ ∈ aleph1In V) :
    node (add (branch (aleph1In V) (table (aleph1In V) e) F) g) ξ ∈ nodes V T := by
  obtain ⟨i, hi, hξi⟩ := h.above hf hξ
  let s := flip g (apply e i)
  have hs : s ∈ T := h.flip_finite (apply_mem_codomain h.func (hf.sub hi))
    (finite_of_mem_finSubsetsIn aleph1In_mem hg)
  have hd : dom s = dom (apply e i) := dom_flip
  have hξs : ξ ∈ dom s := hd.symm ▸ hξi
  have ho := isOrdinal_aleph1In.mem (h.level hs).1
  have hc : ∃ u ∈ T, dom u = insert ξ ξ ∧ u ⊆ s := by
    by_cases hh : insert ξ ξ ∈ dom s
    · exact ⟨_, (isBinarySouslinTreeIn_iff.mp h.tree).1.2.2.1 _ hs _ hh,
        Bin.dom_eq (restrictBin_isFunc (ho.isTransitive _ hh) (h.level hs).2),
        restrictBin_subset _ _⟩
    exact ⟨s, hs, (eq_succ_of_notMem ho hξs hh).symm, fun _ hx ↦ hx⟩
  obtain ⟨u, hu, hdu, hus⟩ := hc
  apply Prefix.pair_mem _ h.mem hu hξ
  refine ⟨hdu, fun _ hx ↦ hdu.symm ▸ (ZFSet.mem_inter.mp hx).2, ?_⟩
  intro η hη
  have hηs : η ∈ dom s := by
    rw [hdu] at hη
    exact (ZFSet.mem_insert_iff.mp hη).elim (fun he ↦ he.symm ▸ hξs)
      (fun hh ↦ ho.isTransitive _ hξs hh)
  rw [ZFSet.mem_inter, and_iff_left (show η ∈ insert ξ ξ from hdu ▸ hη),
    h.reads_flip hf hi (show η ∈ dom (apply e i) from hd ▸ hηs)]
  exact ⟨fun hx ↦ (h.level hu).2.mem_of_subset (h.level hs).2 hus hη hx, fun hx ↦ hus hx⟩

end Codes

theorem Action.branch_flip (a : Action V T c e π) (hg : g ∈ finSubsetsIn V (aleph1In V))
    (hf : Hechler.IsGenericSet V (aleph1In V) (order (aleph1In V) e) F)
    (hf' : Hechler.IsGenericSet V (aleph1In V) (order (aleph1In V) e) F')
    (hh : ∀ i ∈ aleph1In V, i ∈ F ↔ apply (apply π g) i ∈ F') :
    branch (aleph1In V) (table (aleph1In V) e) F' =
      add (branch (aleph1In V) (table (aleph1In V) e) F) g := by
  refine ZFSet.ext fun ξ ↦ ?_
  by_cases hξ : ξ ∈ aleph1In V
  · obtain ⟨i, hi, hx⟩ := a.above hf hξ
    have hi' := (hh i (hf.sub hi)).mp hi
    have hξ' : ξ ∈ dom (apply e (apply (apply π g) i)) := by
      rwa [a.decode hg (hf.sub hi), dom_flip]
    rw [a.reads hf' hi' hξ', a.decode hg (hf.sub hi), a.reads_flip hf hi hx]
  exact iff_of_false (fun hx ↦ hξ (ZFSet.sep_subset hx)) fun hx ↦
    hξ (add_sub ZFSet.sep_subset (subset_of_mem_finSubsetsIn aleph1In_mem hg) hx)

end TopologyByExample.Forcing.OrbitTree
