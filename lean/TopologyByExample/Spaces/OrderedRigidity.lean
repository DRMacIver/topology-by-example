/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.OrderedTree
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Rigidity of the ordered tree

A set of size below the label at x can enter child branches of only bounded
rank. An interval between higher-ranked children misses the set away from x.
Conversely the left children, one at each rank, accumulate at x.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal Topology

namespace TopologyByExample.Spaces.OrderedTree

open LotCard LotKey

/-- Labels give lower bounds on the sizes of accumulating sets. -/
theorem lower (x : List J) {S : Set X} (hx : pt x ∉ S) (hc : pt x ∈ closure S) :
    label x ≤ #S := by
  by_contra! h
  let T := {a : A x | ∃ (j : J) (v : List J), pt (x ++ j :: v) ∈ S ∧ LotKey.rank A x j = a}
  have ht : #T ≤ #S := by
    choose j v hv he using fun a : T ↦ a.property
    apply mk_le_of_injective (f := fun a ↦ (⟨_, hv a⟩ : S))
    intro a b hab
    have eq : x ++ j a :: v a = x ++ j b :: v b := congrArg word (congrArg Subtype.val hab)
    have hj := (List.cons.inj (List.append_cancel_left eq)).1
    exact Subtype.ext ((he a).symm.trans ((congrArg (LotKey.rank A x) hj).trans (he b)))
  obtain ⟨a, ha⟩ := small_bounded x T (ht.trans_lt h)
  obtain ⟨y, hy, hs⟩ := mem_closure_iff.mp hc _ isOpen_Ioo
    (show pt x ∈ Ioo (lo x a) (hi x a) from ⟨lo_lt x a, lt_hi x a⟩)
  obtain ⟨u, hu⟩ := interval x (word y) a hy
  have ey : y = pt (x ++ u) := congrArg pt hu.symm
  subst y
  cases u with
  | nil => exact hx (by simpa using hs)
  | cons j v =>
    rcases LotKey.exclude A x a j (ha _ ⟨j, v, hs, rfl⟩) with hl | hr
    · exact hy.1.not_ge (LotOrder.less _ (key_injective A) x j _ v [] hl).le
    · exact hy.2.not_ge (LotOrder.less _ (key_injective A) x _ j [] v hr).le

theorem witness (x : List J) : pt x ∈ closure (range (lo x)) := by
  rw [mem_closure_iff]
  intro U ho hx
  obtain ⟨y, z, ⟨hy, hz⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hx)
  obtain ⟨a, ha⟩ := approach x (word y) hy
  exact ⟨_, hs ⟨ha, (lo_lt x a).trans hz⟩, mem_range_self _⟩

private theorem le_image (e : X ≃ₜ X) (x : X) :
    label (word (e x)) ≤ label (word x) := by
  have hn : e x ∉ e '' range (lo (word x)) := by
    rintro ⟨_, ⟨a, rfl⟩, he⟩
    exact (lo_lt (word x) a).ne (e.injective he)
  have hc := image_closure_subset_closure_image e.continuous
    (mem_image_of_mem e (witness (word x)))
  exact (lower _ hn hc).trans (mk_image_le.trans (mk_range_le.trans (sizeA _).le))

instance : RigidSpace X where
  out e := by
    apply Homeomorph.ext
    intro x
    exact congrArg pt (LotCard.inj (le_antisymm (le_image e x)
      (by simpa using le_image e.symm (e x))))

theorem crowded (x : X) : ¬IsOpen ({x} : Set X) := by
  intro h
  obtain ⟨y, hy, a, rfl⟩ := mem_closure_iff.mp (witness (word x)) _ h (mem_singleton x)
  exact (lo_lt (word x) a).ne hy

theorem closed (S : Set X) (hs : S.Countable) : IsClosed S := by
  apply isClosed_of_closure_subset
  intro x hx
  by_contra hn
  exact (large (word x)).not_ge ((lower (word x) hn hx).trans
    (mk_le_aleph0_iff.mpr hs.to_subtype))

instance : DenselyOrdered X where
  dense y x h := by
    obtain ⟨a, ha⟩ := approach (word x) (word y) h
    exact ⟨_, ha, lo_lt (word x) a⟩

theorem huge : 2 ^ 𝔠 < #X := by
  exact BranchCard.huge.trans_le (size.ge.trans (mk_le_of_injective
    (f := fun i ↦ pt [i]) (fun _ _ he ↦ (List.cons.inj he).1)))

instance : Uncountable X :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans ((Cardinal.cantor _).trans huge))

end TopologyByExample.Spaces.OrderedTree
