/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.OpenProblems.Resolved.TreeDendron
import Mathlib.Data.Nat.Pairing
import Mathlib.Basic.Countable.Basic

/-!
# The arc tree of a binary Souslin tree

We take the nodes of a normal binary Souslin tree whose heights are limit ordinals or zero. Every
such node has infinitely many direct successors among these nodes, which are at the next limit
level. We attach the direct successors to the arc of the node so that every open interval of the arc
contains the positions of infinitely many of them. This gives an uncountable arc tree with countable
antichains.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TreeDendron

open SuslinLine

/-! ### Limit levels -/

/-- A countable ordinal that is zero or a limit. -/
def IsLim (a : OmegaOne) : Prop := ∀ b < a, Order.succ b < a

private theorem exists_forall_lt {S : Set OmegaOne} (hS : S.Countable) : ∃ b, ∀ a ∈ S, a < b := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hS
  exact ⟨Order.succ b, fun a ha ↦ Order.lt_succ_of_le (hb ha)⟩

theorem exists_next (a : OmegaOne) :
    ∃ b, IsLim b ∧ a < b ∧ ∀ c, IsLim c → a < c → b ≤ c := by
  have hne : {b | ∀ n : ℕ, Order.succ^[n] a < b}.Nonempty := by
    obtain ⟨b, hb⟩ := exists_forall_lt
      (countable_range fun n : ℕ ↦ Order.succ^[n] a)
    exact ⟨b, fun n ↦ hb _ (mem_range_self n)⟩
  let wf : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop) := wellFounded_lt
  have hm := wf.min_mem _ hne
  have hmin {c : OmegaOne} (hc : ∀ n : ℕ, Order.succ^[n] a < c) : ¬c < wf.min _ hne :=
    wf.not_lt_min _ hc
  refine ⟨wf.min _ hne, fun b hb ↦ ?_, hm 0, fun c hc hac ↦ ?_⟩
  · have h1 : ¬∀ n : ℕ, Order.succ^[n] a < b := fun h ↦ hmin h hb
    push Not at h1
    obtain ⟨n, hn⟩ := h1
    refine lt_of_le_of_lt (Order.succ_le_succ hn) ?_
    rw [← Function.iterate_succ_apply' Order.succ n a]
    exact hm (n + 1)
  · have h1 (n : ℕ) : Order.succ^[n] a < c := by
      induction n with
      | zero => exact hac
      | succ n ih =>
        rw [Function.iterate_succ_apply']
        exact hc _ ih
    exact not_lt.1 fun h ↦ hmin h1 h

/-- The next limit level. -/
noncomputable def next (a : OmegaOne) : OmegaOne := (exists_next a).choose

private theorem isLim_next (a : OmegaOne) : IsLim (next a) := (exists_next a).choose_spec.1

private theorem lt_next (a : OmegaOne) : a < next a := (exists_next a).choose_spec.2.1

private theorem next_le {a c : OmegaOne} (hc : IsLim c) (h : a < c) : next a ≤ c :=
  (exists_next a).choose_spec.2.2 c hc h

variable (T : BinarySouslinTree)

/-! ### Nodes at limit levels -/

/-- The nodes at limit levels. -/
def LimitNode : Type := {t : T.Node // IsLim (T.height t)}

variable {T}

theorem prefix_eq {s t u : T.Node} (hs : T.Prefix s u) (ht : T.Prefix t u)
    (h : T.height s = T.height t) : s = t := by
  refine Subtype.ext (funext fun a ↦ ?_)
  by_cases ha : a < T.height s
  · exact (hs.2 a ha).trans (ht.2 a (h ▸ ha)).symm
  · exact (T.zero s a (not_lt.1 ha)).trans (T.zero t a (h ▸ not_lt.1 ha)).symm

theorem prefix_of_height_le {s t u : T.Node} (hs : T.Prefix s u) (ht : T.Prefix t u)
    (h : T.height s ≤ T.height t) : T.Prefix s t :=
  ⟨h, fun a ha ↦ (hs.2 a ha).trans (ht.2 a (ha.trans_le h)).symm⟩

instance : PartialOrder (LimitNode T) where
  le s t := T.Prefix s.val t.val
  le_refl s := T.prefix_refl _
  le_trans _ _ _ := T.prefix_trans
  le_antisymm s t h1 h2 := Subtype.ext (prefix_eq h1 (T.prefix_refl _) (h1.1.antisymm h2.1))

/-- The height of a node. -/
def ht (t : LimitNode T) : OmegaOne := T.height t.val

theorem ht_lt {s t : LimitNode T} (h : s < t) : ht s < ht t :=
  lt_of_le_of_ne h.le.1 fun h' ↦ h.ne (Subtype.ext (prefix_eq h.le (T.prefix_refl _) h'))

/-- The direct successors of a node. -/
def Child (s : LimitNode T) : Type := {c : LimitNode T // ht c = next (ht s) ∧ s ≤ c}

theorem countable_of_antichain {A : Set (LimitNode T)}
    (hA : ∀ s ∈ A, ∀ t ∈ A, s ≤ t → s = t) : A.Countable := by
  refine countable_of_injective_of_countable_image (f := Subtype.val)
    Subtype.val_injective.injOn (T.antichains _ ?_)
  rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne h
  exact hne (congrArg Subtype.val (hA s hs t ht h))

private instance (s : LimitNode T) : Countable (Child s) := by
  refine (countable_of_antichain (A := {c | ht c = next (ht s) ∧ s ≤ c}) ?_).to_subtype
  intro c hc d hd h
  exact Subtype.ext (prefix_eq h (T.prefix_refl _) (hc.1.trans hd.1.symm))

private instance (s : LimitNode T) : Infinite (Child s) := by
  classical
  have h1 (G : Finset (Child s)) : ∃ u : T.Node, T.Prefix s.val u ∧ T.height u < next (ht s) ∧
      ∀ g ∈ G, ¬T.Prefix u g.val.val := by
    induction G using Finset.induction_on with
    | empty => exact ⟨s.val, T.prefix_refl _, lt_next _, by simp⟩
    | insert g G _ ih =>
      obtain ⟨u, hsu, hu, h⟩ := ih
      obtain ⟨v, huv, hv, hg⟩ : ∃ v, T.Prefix u v ∧ T.height v < next (ht s) ∧
          ¬T.Prefix v g.val.val := by
        by_cases hl : T.Prefix (T.left u) g.val.val
        · refine ⟨T.right u, T.prefix_right u, ?_, fun hr ↦ ?_⟩
          · rw [T.height_right]
            exact isLim_next _ _ hu
          · have h2 := hl.2 (T.height u) (by rw [T.height_left]; exact Order.lt_succ _)
            have h3 := hr.2 (T.height u) (by rw [T.height_right]; exact Order.lt_succ _)
            rw [T.left_value] at h2
            rw [T.right_value, ← h2] at h3
            norm_num at h3
        · refine ⟨T.left u, T.prefix_left u, ?_, hl⟩
          rw [T.height_left]
          exact isLim_next _ _ hu
      refine ⟨v, T.prefix_trans hsu huv, hv, fun f hf ↦ ?_⟩
      rcases Finset.mem_insert.1 hf with rfl | hf
      · exact hg
      · exact fun h' ↦ h f hf (T.prefix_trans huv h')
  refine Infinite.of_not_fintype fun hfin ↦ ?_
  obtain ⟨u, hsu, hu, h⟩ := h1 Finset.univ
  obtain ⟨c, hc, huc⟩ := T.normal u _ hu.le
  have hlim : IsLim (T.height c) := hc ▸ isLim_next _
  exact h ⟨⟨c, hlim⟩, hc, T.prefix_trans hsu huc⟩ (Finset.mem_univ _) huc

/-- The direct successors can be placed on the arc so that every interval contains infinitely many
of them. -/
theorem exists_position (s : LimitNode T) : ∃ q : Child s → Ioo (0 : ℝ) 1,
    ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ 1 → {c | (q c : ℝ) ∈ Ioo a b}.Infinite := by
  obtain ⟨e⟩ : Nonempty (Child s ≃ ℕ) := nonempty_equiv_of_countable
  have hne : Nonempty (Ioo (0 : ℝ) 1) := ⟨⟨1 / 2, by norm_num, by norm_num⟩⟩
  refine ⟨fun c ↦ denseSeq (Ioo (0 : ℝ) 1) (Nat.unpair (e c)).1, fun a b ha hab hb ↦ ?_⟩
  obtain ⟨n, hn⟩ := (denseRange_denseSeq (Ioo (0 : ℝ) 1)).exists_mem_open
    (isOpen_Ioo.preimage continuous_subtypeVal)
    (show ((↑) ⁻¹' Ioo a b : Set (Ioo (0 : ℝ) 1)).Nonempty from
      ⟨⟨(a + b) / 2, by linarith, by linarith⟩, by change a < (a + b) / 2; linarith,
        by change (a + b) / 2 < b; linarith⟩)
  refine infinite_of_injective_forall_mem (f := fun m : ℕ ↦ e.symm (Nat.pair n m))
    (fun m m' h ↦ ?_) fun m ↦ ?_
  · have := e.symm.injective h
    exact (Nat.pair_eq_pair.1 this).2
  · beta_reduce
    rw [mem_ofPred_eq, e.apply_symm_apply, Nat.unpair_pair]
    exact hn

theorem exists_child {s t : LimitNode T} (h : s < t) : ∃ c : Child s, c.val ≤ t := by
  obtain ⟨u, hu, hut⟩ := T.initial t.val (next (ht s)) (next_le t.property (ht_lt h))
  have hlim : IsLim (T.height u) := hu ▸ isLim_next _
  refine ⟨⟨⟨u, hlim⟩, hu, prefix_of_height_le h.le hut ?_⟩, hut⟩
  exact (lt_next (ht s)).le.trans hu.ge

private theorem child_eq {s t : LimitNode T} {c d : Child s} (hc : c.val ≤ t) (hd : d.val ≤ t) :
    c = d :=
  Subtype.ext (Subtype.ext (prefix_eq hc hd (c.property.1.trans d.property.1.symm)))

open Classical in
/-- The arc tree of the nodes at limit levels. -/
noncomputable def arcTree (T : BinarySouslinTree) : ArcTree (LimitNode T) where
  pos s t := if h : s < t then (exists_position s).choose (exists_child h).choose else 1 / 2
  pos_mem s t := by
    split
    · exact ((exists_position s).choose _).property
    · norm_num
  pos_eq {s t u} hst htu := by
    rw [dite_eq_left hst, dite_eq_left (hst.trans_le htu)]
    refine congrArg (fun c ↦ ((exists_position s).choose c : ℝ)) (child_eq (t := u) ?_ ?_)
    · exact (exists_child hst).choose_spec.trans htu
    · exact (exists_child (hst.trans_le htu)).choose_spec
  total {s t u} hs ht :=
    (le_total (T.height s.val) (T.height t.val)).imp (prefix_of_height_le hs ht)
      (prefix_of_height_le ht hs)
  countable_Iic t := by
    refine countable_of_injective_of_countable_image (f := ht) (fun s hs u hu h ↦ ?_)
      ((OmegaOne.countable_Iic (ht t)).mono ?_)
    · exact Subtype.ext (prefix_eq hs hu h)
    · rintro _ ⟨s, hs, rfl⟩
      exact hs.1
  wf := Subrelation.wf (fun h ↦ ht_lt h) (InvImage.wf ht wellFounded_lt)
  dense s F a b ha hab hb := by
    have h1 := (exists_position s).choose_spec a b ha hab hb
    have h2 : (⋃ f ∈ F, {c : Child s | c.val ≤ f}).Finite :=
      F.finite_toSet.biUnion fun f _ ↦ Set.Subsingleton.finite fun c hc d hd ↦ child_eq hc hd
    obtain ⟨c, hc, hcF⟩ := (h1.sdiff h2).nonempty
    have hsc : s < c.val := lt_of_le_of_ne c.property.2 fun h ↦
      (lt_next (ht s)).ne ((congrArg ht h).trans c.property.1)
    refine ⟨c.val, hsc, ?_, fun f hf ↦ ⟨fun h ↦ hcF (mem_iUnion₂.2 ⟨f, hf, h⟩), fun h ↦ ?_⟩⟩
    · rw [dite_eq_left hsc, child_eq (exists_child hsc).choose_spec (le_refl c.val)]
      exact hc
    · have hne : f ≠ c.val := fun h' ↦ hcF (mem_iUnion₂.2 ⟨f, hf, h'.ge⟩)
      refine prefix_of_height_le h c.property.2 (not_lt.1 fun h' ↦ ?_)
      have h3 := ht_lt (lt_of_le_of_ne h hne)
      rw [c.property.1] at h3
      exact (next_le f.property h').not_gt h3
  antichain _ hA := countable_of_antichain hA

instance (T : BinarySouslinTree) : Uncountable (LimitNode T) := by
  rw [← not_countable_iff]
  intro h
  obtain ⟨b, hb⟩ := exists_forall_lt
    (countable_range (ht : LimitNode T → OmegaOne))
  obtain ⟨t⟩ : Nonempty T.Node := inferInstance
  obtain ⟨u, hu⟩ : ∃ u : T.Node, T.height u = next b := by
    rcases le_total (T.height t) (next b) with h | h
    · obtain ⟨u, hu, -⟩ := T.normal t _ h
      exact ⟨u, hu⟩
    · obtain ⟨u, hu, -⟩ := T.initial t _ h
      exact ⟨u, hu⟩
  have h1 := hb _ (mem_range_self (⟨u, hu ▸ isLim_next b⟩ : LimitNode T))
  exact ((lt_next b).trans_eq hu.symm).not_gt h1

end TopologyByExample.OpenProblems.Resolved.TreeDendron
