/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupSingular

/-!
# Choosing blocks with disjoint coordinates

Along a cofinal sequence each stage has fewer predecessors than the
cofinality. Thus their combined charges still use fewer coordinates
than the singular cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open Cardinal Cardinals

variable {G I J M : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [LinearOrder M] [WellFoundedLT M]

theorem disjoint_blocks (p : Presentation G I) (U : J → Set G)
    (hU : ∀ j, U j ∈ 𝓝 (1 : G)) {κ : Cardinal.{0}} (hk : ℵ₀ < κ)
    (hs : κ.ord.cof < κ) (hg : κ ≤ localCharacter G 1)
    (hm : ∀ m : M, #(Iio m) < κ.ord.cof)
    {C : M → Set J} (hc : ∀ m, #(C m) < κ) :
    ∃ b : ∀ m, Block p U (C m), Pairwise fun m n ↦ Disjoint (b m).used (b n).used := by
  let B (m : M) := {b : Block p U (C m) // #b.used < κ}
  let earlier (m : M) (a : ∀ t, t < m → B t) :=
    ⋃ t : Iio m, (a t.val t.property).val.used
  have pick (m : M) (a : ∀ t, t < m → B t) :
      ∃ b : B m, Disjoint b.val.used (earlier m a) := by
    have he : #(earlier m a) < κ :=
      (mk_iUnion_le _).trans_lt (mul_lt_of_lt hk.le ((hm m).trans hs)
        (iSup_lt_of_lt_cof_ord (hm m) fun t ↦ (a t.val t.property).property))
    obtain ⟨b, hb, hd⟩ := add_block p U hU hk hs hg (hc m) he
    exact ⟨⟨b, hb⟩, hd⟩
  let next (m : M) (a : ∀ t, t < m → B t) := (pick m a).choose
  let f := (wellFounded_lt (α := M)).fix next
  have hd (m n : M) (h : n < m) : Disjoint (f m).val.used (f n).val.used := by
    have he : f m = next m (fun t _ ↦ f t) := WellFounded.fix_eq _ _ _
    rw [he]
    exact (pick m (fun t _ ↦ f t)).choose_spec.mono_right
      (subset_iUnion (fun t : Iio m ↦ (f t.val).val.used) ⟨n, h⟩)
  refine ⟨fun m ↦ (f m).val, ?_⟩
  intro m n h
  exact (lt_or_gt_of_ne h).elim (fun h' ↦ (hd n m h').symm) (hd m n)

end TopologyByExample.SigmaGroup
