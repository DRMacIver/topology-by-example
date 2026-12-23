/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.PerfectDiagonal
public import TopologyByExample.Theorems.GridProperties

/-!
# Closed sets in a countably paracompact hereditarily Lindelöf space

Use the countable family of closed sets separating ordered pairs from
David R. MacIver's PerfectDiagonal. Given a point x of an open set U,
countable paracompactness gives a neighbourhood whose closure stays in U
after intersection with finitely many of those closed sets containing x.
For each finite intersection separately, hereditary Lindelöfness reduces
the neighbourhoods to a countable family. This yields a countable closed
cover of U without assuming Hausdorff separation.

This file was written by Codex (OpenAI GPT-6) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.GDeltaSpace

variable {X : Type*} [TopologicalSpace X] [CountablyParacompactSpace X]

/-- Finitely many closed tests suffice on the closure of a neighbourhood. -/
private theorem closed_tests_near {B : Set (Set X)} (hb : B.Countable) (hu : univ ∈ B)
    (hc : ∀ b ∈ B, IsClosed b) (hs : ∀ x y : X, x ≠ y → ∃ b ∈ B, x ∈ b ∧ y ∉ b)
    {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ (s : Finset B) (V : Set X), IsOpen V ∧ x ∈ V ∧ x ∈ ⋂ b ∈ s, (b : Set X) ∧
      closure V ∩ (⋂ b ∈ s, (b : Set X)) ⊆ U := by
  classical
  have : Countable B := hb
  let I := {b : B // x ∈ b.val}
  let W (i : I) := U ∪ i.val.valᶜ
  have hcov : ⋃₀ range W = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ U
    · let i : I := ⟨⟨univ, hu⟩, mem_univ x⟩
      exact mem_sUnion.mpr ⟨_, mem_range_self i, Or.inl hy⟩
    obtain ⟨b, hB, hxb, hyb⟩ := hs x y (fun e ↦ hy (e ▸ hx))
    let i : I := ⟨⟨b, hB⟩, hxb⟩
    exact mem_sUnion.mpr ⟨_, mem_range_self i, Or.inr hyb⟩
  obtain ⟨A, ha, hA, hlf, href⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range W) (countable_range W)
    (forall_mem_range.mpr fun i ↦ ho.union (hc _ i.val.property).isOpen_compl) hcov
  have hindex (a : A) : ∃ i : I, a.val ⊆ W i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := href _ a.property
    exact ⟨i, hi⟩
  choose f hf using hindex
  obtain ⟨N, hn, hfin⟩ := hlf x
  obtain ⟨V, hsub, hopen, hxv⟩ := mem_nhds_iff.mp hn
  let s := hfin.toFinset.image fun a ↦ (f a).val
  refine ⟨s, V, hopen, hxv, mem_iInter₂.mpr ?_, fun y hy ↦ ?_⟩
  · intro b h
    obtain ⟨a, -, rfl⟩ := Finset.mem_image.mp h
    exact (f a).property
  obtain ⟨a, ham, hya⟩ := mem_sUnion.mp (hA.ge (mem_univ y))
  obtain ⟨z, hza, hzv⟩ := mem_closure_iff.mp hy.1 a (ha a ham) hya
  let i : A := ⟨a, ham⟩
  have hi : i ∈ hfin.toFinset := hfin.mem_toFinset.mpr ⟨z, hza, hsub hzv⟩
  have hm : (f i).val ∈ s := Finset.mem_image_of_mem _ hi
  exact (hf i hya).resolve_right fun h ↦ h (mem_iInter₂.mp hy.2 _ hm)

/-- In a countably paracompact hereditarily Lindelöf space with a Gδ diagonal,
every closed set is a Gδ. -/
theorem of_hereditarilyLindelof_diagonal [HereditarilyLindelofSpace X]
    (hd : IsGδ (diagonal X)) : GDeltaSpace X := by
  classical
  obtain ⟨B₀, hb, hc, hs⟩ := closed_separating hd
  let B := insert univ B₀
  have hB : B.Countable := hb.insert _
  have : Countable B := hB
  have hcl : ∀ b ∈ B, IsClosed b := forall_mem_insert.mpr ⟨isClosed_univ, hc⟩
  have hsep (x y : X) (h : x ≠ y) : ∃ b ∈ B, x ∈ b ∧ y ∉ b := by
    obtain ⟨b, hmem, hxy⟩ := hs x y h
    exact ⟨b, mem_insert_of_mem _ hmem, hxy⟩
  constructor
  intro F hF
  let C (s : Finset B) := ⋂ b ∈ s, (b : Set X)
  have hC (s : Finset B) : IsClosed (C s) := isClosed_biInter fun b _ ↦ hcl _ b.property
  let D (s : Finset B) := {V : Set X | IsOpen V ∧ closure V ∩ C s ⊆ Fᶜ}
  choose T ht he using fun s ↦
    eq_open_union_countable (fun v : D s ↦ v.val) fun v ↦ v.property.1
  have hrepr : F = ⋂ s, ⋂ v ∈ T s, (closure v.val ∩ C s)ᶜ := by
    ext x
    refine ⟨fun hx ↦ mem_iInter.mpr fun _ ↦ mem_iInter₂.mpr fun v _ hy ↦
      v.property.2 hy hx, fun hx ↦ ?_⟩
    by_contra h
    obtain ⟨s, V, hv, hxv, hxc, hsub⟩ :=
      closed_tests_near hB (mem_insert _ _) hcl hsep hF.isOpen_compl h
    have hxD : x ∈ ⋃ v : D s, v.val := mem_iUnion.mpr ⟨⟨V, hv, hsub⟩, hxv⟩
    rw [← he s] at hxD
    obtain ⟨v, hvT, hxv'⟩ := mem_iUnion₂.mp hxD
    exact mem_iInter₂.mp (mem_iInter.mp hx s) v hvT ⟨subset_closure hxv', hxc⟩
  rw [hrepr]
  exact IsGδ.iInter fun s ↦ IsGδ.biInter_of_isOpen (ht s) fun _ _ ↦
    (isClosed_closure.inter (hC s)).isOpen_compl

end TopologyByExample.GDeltaSpace
