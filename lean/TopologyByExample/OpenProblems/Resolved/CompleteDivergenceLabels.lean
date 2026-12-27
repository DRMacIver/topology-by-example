/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceSchedule
public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceSlots
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Labeling a binary tree by reserved slots

For the construction of A. Dow, *Compact C-closed spaces need not be sequential*,
the first request whose branch matches a node gives its label. This rule is local
to the initial segment ending at that split. The slots of the proper prefixes of
a node are earlier, even when they come from other requests.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Iteration.Schedule

open TopologyByExample.Forcing TransitiveModel Slots

variable {M : CTM.{u}} (S : Schedule M) (B : Book M) {G : Set ZFSet.{u}}
  {a b i j r s d Y : ZFSet.{u}}

/-- The request at index b, interpreted on the filter through b. -/
def entry (G : Set ZFSet.{u}) (b : ZFSet.{u}) :=
  fsEvalRel M.carrier (apply S.f b)
    (ZFSet.sep (· ∈ B.res G b) (fsDomain M.carrier b))

/-- The first column of the request describes its branch. -/
def branch (G : Set ZFSet.{u}) (b : ZFSet.{u}) :=
  ZFSet.sep (fun x ↦ ZFSet.pair x ∅ ∈ S.entry B G b) (aleph1In M.carrier)

/-- Use a singleton second column to declare the requested bound. -/
def Bound (G : Set ZFSet.{u}) (b d : ZFSet.{u}) :=
  d ∈ aleph1In M.carrier ∧ ∀ x ∈ aleph1In M.carrier,
    ZFSet.pair x (zfNat 1) ∈ S.entry B G b ↔ x = d

/-- A request for a particular branch and bound occurs after any given stage,
with any one prescribed subset of ω₁ already available. -/
theorem branch_often (hG : IsGeneric (B.poset B.index_top) G)
    (hr : r ∈ (M.extend _ hG).carrier) (hrs : r ⊆ aleph1In M.carrier)
    (hd : d ∈ aleph1In M.carrier) (hy : Y ∈ (M.extend _ hG).carrier)
    (hys : Y ⊆ aleph1In M.carrier) (ha : a ∈ aleph2In M.carrier) :
    ∃ b, ∃ hb : b ∈ aleph2In M.carrier, a ∈ b ∧ S.branch B G b = r ∧ S.Bound B G b d ∧
      ∀ hK : IsGeneric (B.poset (B.index_lt hb)) (B.res G b), Y ∈ (M.extend _ hK).carrier := by
  let V := (M.extend _ hG).carrier
  have hs : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have ho : aleph1In M.carrier ∈ V := hs aleph1In_mem
  have hz : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have h1 : zfNat 1 ∈ aleph1In M.carrier := omega_subset_aleph1In (zfNat_mem_omega 1)
  have hn : zfNat.{u} 1 ≠ ∅ := by
    intro h
    have hh : zfNat.{u} 0 ∈ zfNat 1 := zfNat_mem_iff.mpr Nat.zero_lt_one
    rw [h] at hh
    exact ZFSet.notMem_empty _ hh
  let X := insert (ZFSet.pair d (zfNat 1)) (ZFSet.prod r {∅})
  have hx : X ∈ V := insert_mem (pair_mem (trans ho hd) (trans ho h1))
    (prod_mem hr (singleton_mem (empty_mem _)))
  have hsub : X ⊆ grid M.carrier := by
    intro x hx'
    rcases ZFSet.mem_insert_iff.mp hx' with rfl | h'
    · exact ZFSet.pair_mem_prod.mpr ⟨hd, h1⟩
    obtain ⟨y, hy', z, hz', rfl⟩ := ZFSet.mem_prod.mp h'
    exact ZFSet.pair_mem_prod.mpr ⟨hrs hy', (ZFSet.mem_singleton.mp hz').symm ▸ hz⟩
  obtain ⟨b, hb, hab, he, hY⟩ := S.often hG hx hsub hy hys ha
  change S.entry B G b = X at he
  refine ⟨b, hb, hab, ?_, ⟨hd, ?_⟩, hY⟩
  · ext x
    rw [branch, ZFSet.mem_sep, he]
    simp only [X, ZFSet.mem_insert_iff, ZFSet.pair_inj, Ne.symm hn, and_false, false_or,
      ZFSet.pair_mem_prod, ZFSet.mem_singleton, and_true]
    exact and_iff_right_of_imp (fun h ↦ hrs h)
  · intro x _
    rw [he]
    simp only [X, ZFSet.mem_insert_iff, ZFSet.pair_inj, and_true,
      ZFSet.pair_mem_prod, ZFSet.mem_singleton, hn, and_false, or_false]

/-- Request data is stable after the reading stage. -/
theorem branch_res (ha : a ∈ aleph2In M.carrier) (hb : b ∈ aleph2In M.carrier)
    (hs : b ⊆ a) : S.branch B (B.res G a) b = S.branch B G b := by
  unfold branch entry
  rw [Book.res_res (B.index_lt ha) (B.index_lt hb) hs]

/-- A matching request has the required bits at all levels below i. -/
def Matches (G : Set ZFSet.{u}) (r i b : ZFSet.{u}) : Prop :=
  ∀ x ∈ i, x ∈ S.branch B G b ↔ x ∈ r

/-- This request is the first one matching the node. -/
def First (G : Set ZFSet.{u}) (r i b : ZFSet.{u}) : Prop :=
  b ∈ aleph2In M.carrier ∧ S.Matches B G r i b ∧ ∀ a ∈ b, ¬ S.Matches B G r i a

/-- A request automatically provides labels for all its prefixes. -/
theorem first_of_match (hb : b ∈ aleph2In M.carrier) (h : S.Matches B G r i b) :
    ∃ a, S.First B G r i a ∧ a ⊆ b := by
  let X := {a | a ∈ aleph2In M.carrier ∧ S.Matches B G r i a}
  obtain ⟨a, ⟨ha, hm⟩, hn⟩ := ZFSet.mem_wf.has_min X ⟨b, hb, h⟩
  refine ⟨a, ⟨ha, hm, fun c hc h' ↦ hn c ⟨isOrdinal_aleph2In.isTransitive _ ha hc, h'⟩ hc⟩, ?_⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem ha) (isOrdinal_aleph2In.mem hb)
    with h' | rfl | h'
  · exact (isOrdinal_aleph2In.mem hb).isTransitive _ h'
  · exact fun _ h'' ↦ h''
  · exact (hn _ ⟨hb, h⟩ h').elim

/-- A later occurrence of a request cannot change the first one. -/
theorem first_res (ha : a ∈ aleph2In M.carrier) (hb : b ∈ aleph2In M.carrier)
    (hs : b ⊆ a) : S.First B (B.res G a) r i b ↔ S.First B G r i b := by
  have h (c) (hc : c ∈ aleph2In M.carrier) (hc' : c ⊆ a) :
      S.Matches B (B.res G a) r i c ↔ S.Matches B G r i c := by
    unfold Matches
    rw [S.branch_res B ha hc hc']
  refine and_congr_right fun _ ↦ and_congr (h b hb hs) ?_
  exact forall_congr' fun c ↦ imp_congr_right fun hcb ↦ not_congr
    (h c (isOrdinal_aleph2In.isTransitive _ hb hcb)
      (fun _ hx ↦ hs ((isOrdinal_aleph2In.mem hb).isTransitive _ hcb hx)))

/-- Uniqueness of the first request depends only on the indicated prefix. -/
theorem first_eq (h : S.First B G r i a) (k : S.First B G s i b)
    (he : ∀ x ∈ i, x ∈ r ↔ x ∈ s) : a = b := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem h.1)
    (isOrdinal_aleph2In.mem k.1) with hab | hab | hba
  · exact (k.2.2 _ hab fun x hx ↦ (h.2.1 x hx).trans (he x hx)).elim
  · exact hab
  · exact (h.2.2 _ hba fun x hx ↦ (k.2.1 x hx).trans (he x hx).symm).elim

/-- The first matching slots increase strictly along a branch. -/
theorem earlier_label (h : S.First B G r i a) (k : S.First B G r j b)
    (hj : j ∈ insert (aleph1In M.carrier) (aleph1In M.carrier)) (hij : i ∈ j) :
    slot (aleph1In M.carrier) a i ∈ slot (aleph1In M.carrier) b j := by
  have ho := ZFSet.isOrdinal_succ (isOrdinal_aleph1In (M := M.carrier))
  have hi := ho.isTransitive _ hj hij
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem h.1)
    (isOrdinal_aleph2In.mem k.1) with hab | rfl | hba
  · exact earlier hab k.1 hi (ho.mem hj)
  · exact increasing (ho.mem hi) (ho.mem hj) hij
  · exact (h.2.2 _ hba fun x hx ↦ k.2.1 _ ((ho.mem hj).isTransitive _ hij hx)).elim

end TopologyByExample.OpenProblems.Resolved.Dow.Iteration.Schedule
