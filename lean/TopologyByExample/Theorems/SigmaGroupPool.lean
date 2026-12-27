/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupBlock
public import TopologyByExample.Theorems.SigmaGroupRows

/-!
# A reusable supply of disjoint petals

The supply is fixed before the forbidden set is specified. This makes
it possible to choose many blocks with pairwise disjoint coordinates
without recursion on their root neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open Cardinal Cardinals

variable {G I J : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Select up to κ scales from a regular uncountable block. -/
theorem pool (p : Presentation G I) (U : J → Set G) (hU : ∀ j, U j ∈ 𝓝 (1 : G))
    {κ : Cardinal.{0}} (hk : ℵ₀ < κ) (hr : κ.IsRegular) (hg : κ ≤ localCharacter G 1)
    {C : Set J} (hc : #C ≤ κ) :
    ∃ S : Set I, #S ≤ κ ∧ ∀ H : Set I, #H < κ →
      ∃ b : Block p U C, ∀ j, b.cost j ⊆ S \ H := by
  obtain ⟨e⟩ : Nonempty (C ↪ κ.ord.ToType) := hc.trans_eq (mk_ord_toType _).symm
  obtain ⟨r⟩ := rooted p (fun j : C ↦ U j) e (fun j ↦ hU j) hk hr hg
  refine ⟨⋃ i, r.petal i, ?_, ?_⟩
  · exact (mk_iUnion_le r.petal).trans
      (mul_le_of_le hk.le (mk_ord_toType _).le
        (ciSup_le' fun i ↦ (r.finite i).countable.le_aleph0.trans hk.le))
  intro H hh
  obtain ⟨V, hv, hf, hd, he⟩ := rows hk hc r.large r.disjoint hh
  let A (j) := ⋃ i ∈ V j, r.root.val \ closure (p.full (r.pattern i)).val
  let L (j) := ⋃ i ∈ V j, r.petal i
  have ha (j) : IsOpen (A j) :=
    isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ r.isOpen.sdiff isClosed_closure
  have hl : Pairwise fun j k ↦ Disjoint (L j) (L k) := by
    intro j k hjk
    apply disjoint_left.mpr
    intro z hz hz'
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hz
    obtain ⟨i', hi', hzi'⟩ := mem_iUnion₂.mp hz'
    have hne : i ≠ i' := fun h ↦ disjoint_left.mp (hd hjk) hi (h.symm ▸ hi')
    exact disjoint_left.mp (r.disjoint (hv j hi) (hv k hi') hne) hzi hzi'
  refine ⟨⟨r.root, r.isOpen, A, ha, L, hl, ?_, ?_⟩, ?_⟩
  · intro j x hx hn
    obtain ⟨i, hi, hx', hfail⟩ := mem_iUnion₂.mp hx
    have hm : r.petal i ⊆ L j := subset_iUnion₂_of_subset i hi Subset.rfl
    exact hfail (subset_closure (r.passes i (hv _ hi) x hx' (hn.mono_left hm)))
  · intro x hx j hj n hstep
    obtain ⟨i, hi, hm, hp⟩ :=
      he j hj (max r.start (e ⟨j, hj⟩)) _ (p.countable x)
    obtain ⟨hs, hj'⟩ := max_lt_iff.mp hm
    obtain ⟨y, hy, hfail⟩ := r.escapes i (hv _ hi) hs ⟨j, hj⟩ hj' n
    have hx' := r.passes i (hv _ hi) x hx hp
    exact ⟨y, hy, mem_iUnion₂.mpr ⟨i, hi, hstep y hy.2, hfail x hx'⟩⟩
  intro j z hz
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hz
  exact ⟨mem_iUnion.mpr ⟨i, hzi⟩, disjoint_left.mp (hf j i hi) hzi⟩

end TopologyByExample.SigmaGroup
