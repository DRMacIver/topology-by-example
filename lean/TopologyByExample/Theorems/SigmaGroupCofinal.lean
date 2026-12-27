/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupDisjoint
public import TopologyByExample.Theorems.SigmaGroupUncountable
public import TopologyByExample.Theorems.SigmaGroupLayers

/-!
# All scales at singular local character

Choose cofinal stages in the initial order of the local character.
Each stage covers all scales through its own index. Countably many
stages use the translated layers, while uncountably many use local
intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open Cardinal Cardinals OrdinalFunction

variable {G I : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

theorem singular_marks (h : SigmaEmbedding G) (p : Presentation G I)
    {κ : Cardinal.{0}} (U : κ.ord.ToType → Set G) (hU : ∀ j, U j ∈ 𝓝 (1 : G))
    (hk : ℵ₀ < κ) (hs : κ.ord.cof < κ) (hg : κ ≤ localCharacter G 1) :
    LocallyMarked U := by
  obtain ⟨S, hS, ht⟩ := Ordinal.exists_ord_cof_eq κ.ord.ToType
  rw [Ordinal.cof_toType] at ht
  have hsize : #S = κ.ord.cof := by simpa using congrArg Ordinal.card ht
  have hm (m : S) : #(Iio m) < κ.ord.cof :=
    (mk_Iio_lt m (by rw [hsize, ht])).trans_eq hsize
  let C (m : S) := Iic m.val
  have hc (m) : #(C m) < κ :=
    (mk_Iic_lt m.val (by simp) (by simpa using hk.le)).trans_eq (mk_ord_toType _)
  obtain ⟨b, hd⟩ := disjoint_blocks p U hU hk hs hg hm hc
  have hcover (j) : ∃ m, j ∈ C m := by
    obtain ⟨m, hm', hj⟩ := hS j
    exact ⟨⟨m, hm'⟩, hj⟩
  rcases le_or_gt κ.ord.cof ℵ₀ with hθ | hθ
  · have : Countable S := (le_aleph0_iff_set_countable.mp (hsize.le.trans hθ)).to_subtype
    exact countable_blocks b hcover
  apply combine h (isRegular_cof (isSuccLimit_ord hk.le)) hθ hsize.ge b hd
  intro j
  obtain ⟨m, hmem⟩ := hcover j
  refine (mk_le_mk_of_subset ?_).trans_lt (hm m)
  intro n hn
  change n.val < m.val
  exact (lt_of_not_ge (show ¬ j ≤ n.val from hn)).trans_le hmem

end TopologyByExample.SigmaGroup
