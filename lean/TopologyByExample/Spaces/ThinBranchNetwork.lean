/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchFinite
public import TopologyByExample.Cardinals.Inequalities

/-!
# Cardinality and network weight of branch groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP Cardinals

variable {I A : Type} [Nonempty I] {B : Set (ℕ → I)}

/-- The support of each member distinguishes it from the other members. -/
def Separated (u : A → Space B) : Prop :=
  ∀ a b, (u a).val ⊆ (u b).val → a = b

theorem atom_separated (B : Set (ℕ → I)) : Separated (atom B) :=
  fun a _ h ↦ h (show a ∈ ({a} : Set (Node I)) from rfl)

theorem branch_separated : Separated (branch (B := B)) :=
  fun _ _ h ↦ Subtype.ext (path_sub h)

theorem Separated.inj {u : A → Space B} (h : Separated u) : Function.Injective u :=
  fun a b he ↦ h a b (congrArg Row.val he).subset

theorem Separated.test {u : A → Space B} (h : Separated u) (a b : A)
    (hb : u b ∈ box (u a) (u a).val) : a = b :=
  h a b fun i hi ↦ (hb i hi).mpr hi

theorem Separated.bound {u : A → Space B} (h : Separated u) : #A ≤ networkWeight (Space B) := by
  obtain ⟨N, hn, hs⟩ := exists_network_mk_le_networkWeight (Space B)
  choose f hf hm ht using fun a ↦ hn (u a) _
    (box_clopen _ (countable_support (u a))).isOpen mem_box
  let g (a : A) : N := ⟨f a, hf a⟩
  have hi : Function.Injective g := by
    intro a b he
    have he' : f b = f a := congrArg Subtype.val he.symm
    exact h.test a b (ht a (he' ▸ hm b))
  exact (mk_le_of_injective hi).trans hs

theorem card_upper (B : Set (ℕ → I)) [Infinite I] :
    #(Space B) ≤ max #I #B := by
  have h : #(Row (chains B)) ≤ #(chains B) :=
    mk_le_of_injective (f := fun t ↦ (⟨t.val, t.mem⟩ : chains B))
      (fun _ _ he ↦ Row.ext (congrArg Subtype.val he))
  have hk := (aleph0_le_mk I).trans (le_max_left #I #B)
  apply span_card.trans (max_le hk (h.trans ?_))
  exact (mk_union_le _ _).trans ((add_le_add
    (mk_range_le.trans ((node_size I).trans_le (le_max_left _ _)))
    (mk_image_le.trans (le_max_right _ _))).trans_eq (add_eq_self hk))

theorem size (B : Set (ℕ → I)) [Infinite I] : #(Space B) = max #I #B :=
  le_antisymm (card_upper B) (max_le
    ((node_size I).symm.trans_le (mk_le_of_injective (atom_separated B).inj))
    (mk_le_of_injective branch_separated.inj))

theorem network (B : Set (ℕ → I)) [Infinite I] : networkWeight (Space B) = max #I #B :=
  le_antisymm ((networkWeight_le_card _).trans (max_le ((aleph0_le_mk I).trans
    (le_max_left _ _)) (card_upper B)))
    (max_le ((node_size I).symm.trans_le (atom_separated B).bound) branch_separated.bound)

end TopologyByExample.ThinBranch
