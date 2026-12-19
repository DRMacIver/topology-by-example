/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NetworkPairs

/-!
# Closed refinements from a network in a Gδ space

Intersect the closure of each network element with the closed pieces of
a cover member containing it. This allows the network argument to work
without a regularity hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NetworkPairs

variable {X : Type*} [TopologicalSpace X]

/-- A σ-locally finite network in a Gδ space gives subparacompactness. -/
theorem subpara_gdelta [GDeltaSpace X] [SigmaLocallyFiniteNetwork X] :
    SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨N, hN, hl⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  let I (n : ℕ) := {a : N n // ∃ u ∈ U, (a : Set X) ⊆ u}
  choose u hu hs using fun n (i : I n) ↦ i.property
  choose W hw he using fun n (i : I n) ↦
    isGδ_iff_eq_iInter_nat.mp (GDeltaSpace.out (ho _ (hu n i)).isClosed_compl)
  let L (n k : ℕ) (i : I n) := closure i.val.val ∩ (W n i k)ᶜ
  have hL (n k) (i : I n) : IsClosed (L n k i) :=
    isClosed_closure.inter (hw n i k).isClosed_compl
  have lf (n k) : LocallyFinite (L n k) :=
    ((hl n).closure.comp_injective Subtype.val_injective).subset fun _ ↦ inter_subset_left
  have sub (n k) (i : I n) : ∃ v ∈ U, L n k i ⊆ v := by
    refine ⟨_, hu n i, fun x hx ↦ ?_⟩
    by_contra h
    exact hx.2 (mem_iInter.mp ((he n i) ▸ (show x ∈ (u n i)ᶜ from h)) k)
  choose V hv hp using fun n k ↦ separate_layer ho hc (L n k) (lf n k) (sub n k)
    (fun i ↦ (hL n k i).isOpen_compl.isGδ)
    (fun _ ↦ GDeltaSpace.out (((lf n k).comp_injective Subtype.val_injective).isClosed_iUnion
      (fun _ ↦ hL n k _)))
  obtain ⟨e, surj⟩ := exists_surjective_nat (ℕ × ℕ × ℕ)
  refine ⟨fun j ↦ V (e j).1 (e j).2.1 (e j).2.2, fun _ ↦ hv _ _ _, fun x ↦ ?_⟩
  obtain ⟨v, hvU, hx⟩ := Refinements.member hc x
  obtain ⟨a, ha, hxa, hav⟩ := hN x _ (ho v hvU) hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  let i : I n := ⟨⟨a, hn⟩, v, hvU, hav⟩
  have h : x ∉ ⋂ k, W n i k := by rw [← he]; exact notMem_compl_iff.mpr (hs n i hxa)
  obtain ⟨k, hk⟩ := not_forall.mp (mt mem_iInter.mpr h)
  obtain ⟨m, hm⟩ := hp n k x (mem_iUnion.mpr ⟨i, subset_closure hxa, hk⟩)
  obtain ⟨j, hj⟩ := surj (n, k, m)
  exact ⟨j, by simpa only [hj] using hm⟩

end TopologyByExample.NetworkPairs
