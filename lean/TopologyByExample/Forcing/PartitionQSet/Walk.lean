/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Switch

/-!
# Trees of walks through states

A state consists of the number of a partial function from the natural numbers and a finite set of
numbers at which this function stays undefined. We consider trees of nodes whose labels record a
walk through states. The functions become larger along the walk, the marks are added to the finite
sets if possible, and the labels bound the new points of the domains in a given set of numbers. Such
trees are positive if the states can be extended.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open PartitionTight Encodable

/-- The number of a function, and a finite set of numbers. -/
abbrev St := ℕ × List ℕ

/-- The state recorded by a label. -/
def st (x : ℕ) : St := (decode (extra x).unpair.1).getD (0, [])

/-- The recorded state is a primitive recursive function of the label. -/
theorem primrec_st : Primrec st :=
  Primrec.option_getD.comp (Primrec.decode.comp (Primrec.fst.comp (Primrec.unpair.comp
    primrec_extra))) (Primrec.const _)

/-- The state at the end of a node, where `s` is the state at level `n`. -/
def cur (s : St) (n : ℕ) (u : Node) : St :=
  if u.length ≤ n then s else st ((u[u.length - 1]?).getD 0)

/-- The state at the end is a primitive recursive function. -/
theorem primrec_cur : Primrec (fun p : (St × ℕ) × Node ↦ cur p.1.1 p.1.2 p.2) :=
  Primrec.ite (Primrec.nat_le.comp (Primrec.list_length.comp .snd) (Primrec.snd.comp .fst))
    (Primrec.fst.comp .fst) (primrec_st.comp (Primrec.option_getD.comp
      (Primrec.list_getElem?.comp .snd (Primrec.nat_sub.comp (Primrec.list_length.comp .snd)
        (.const 1))) (.const 0)))

variable {s : St} {n m k x y : ℕ} {u v w w₀ : Node}

/-- The state at the root. -/
theorem cur_of_le (h : u.length ≤ n) : cur s n u = s := ite_eq_left h

/-- The state after adding a label. -/
theorem cur_append (h : n ≤ u.length) : cur s n (u ++ [x]) = st x := by
  rw [cur, ite_eq_right (by simp; omega)]
  simp

/-- The relations between functions given by numbers: extension of functions, the domains, and a
set of numbers. -/
structure Sys where
  /-- The first function extends the second one. -/
  le : ℕ → ℕ → Prop
  /-- The function is defined at the second number. -/
  dom : ℕ → ℕ → Prop
  /-- The set of numbers. -/
  row : ℕ → Prop

variable {Q : Sys} {dec : St → Node → Prop}

/-- The label `x` at the end of `u` leads from the state `s` to its state. -/
structure Move (Q : Sys) (dec : St → Node → Prop) (s : St) (x : ℕ) (u : Node) : Prop where
  /-- The new function extends the old one. -/
  le : Q.le (st x).1 s.1
  /-- The finite set grows. -/
  sub : s.2 ⊆ (st x).2
  /-- The new function is not defined on the new finite set. -/
  free : ∀ k ∈ (st x).2, ¬ Q.dom (st x).1 k
  /-- The mark is in the finite set, or in the old domain, or not in the set of numbers. -/
  mark : mark x ∈ (st x).2 ∨ Q.dom s.1 (mark x) ∨ ¬ Q.row (mark x)
  /-- The part of the new domain in the set of numbers is bounded by the label. -/
  bound : ∀ k, Q.dom (st x).1 k → Q.row k → k ≤ x
  /-- The new state decides the node. -/
  dec : dec (st x) u

/-- The tree of walks above `w₀` which start in the state `s`. -/
def walk (Q : Sys) (dec : St → Node → Prop) (s : St) (w₀ : Node) : Set Node :=
  {u | w₀ <+: u ∧ ∀ v x, w₀ <+: v → v ++ [x] <+: u → Move Q dec (cur s w₀.length v) x (v ++ [x])}

/-- Walks can be shortened. -/
theorem walk_prefix (h : u ∈ walk Q dec s w₀) (hv : v <+: u) (h0 : w₀ <+: v) :
    v ∈ walk Q dec s w₀ :=
  ⟨h0, fun v' x h1 h2 ↦ h.2 v' x h1 (h2.trans hv)⟩

/-- Extending a walk by one label. -/
theorem walk_append (h : u ∈ walk Q dec s w₀) (hx : Move Q dec (cur s w₀.length u) x (u ++ [x])) :
    u ++ [x] ∈ walk Q dec s w₀ := by
  refine ⟨h.1.trans (List.prefix_append _ _), fun v y h1 h2 ↦ ?_⟩
  rcases List.prefix_concat_iff.mp h2 with h3 | h3
  · obtain ⟨rfl, h4⟩ := List.append_inj' h3 rfl
    obtain rfl : y = x := by simpa using h4
    exact hx
  · exact h.2 v y h1 h3

/-- The start of a walk. -/
theorem walk_root : w₀ ∈ walk Q dec s w₀ := by
  refine ⟨List.prefix_rfl, fun v x h1 h2 ↦ ?_⟩
  have h3 := h1.length_le
  have h4 := h2.length_le
  simp at h4
  omega

/-- The states of a walk are decided and undefined on their finite sets. -/
theorem walk_state (h : u ∈ walk Q dec s w₀) (hs : dec s w₀) (hf : ∀ k ∈ s.2, ¬ Q.dom s.1 k) :
    dec (cur s w₀.length u) u ∧ ∀ k ∈ (cur s w₀.length u).2, ¬ Q.dom (cur s w₀.length u).1 k := by
  rcases Nat.lt_or_ge w₀.length u.length with hl | hl
  swap
  · obtain rfl := h.1.eq_of_length_le hl
    rw [cur_of_le le_rfl]
    exact ⟨hs, hf⟩
  obtain ⟨v, x, rfl⟩ : ∃ v x, u = v ++ [x] :=
    ⟨u.dropLast, u.getLast (by rintro rfl; simp at hl), (List.dropLast_append_getLast _).symm⟩
  have hv : w₀.length ≤ v.length := by simp at hl; omega
  have h1 := h.2 v x (List.prefix_of_prefix_length_le h.1 (List.prefix_append _ _) hv)
    List.prefix_rfl
  rw [cur_append hv]
  exact ⟨h1.dec, h1.free⟩

/-- The states of a walk extend the first one. -/
theorem walk_le (h : u ∈ walk Q dec s w₀) (hr : ∀ a, Q.le a a)
    (ht : ∀ a b c, Q.le a b → Q.le b c → Q.le a c) :
    Q.le (cur s w₀.length u).1 s.1 ∧ s.2 ⊆ (cur s w₀.length u).2 := by
  induction u using List.reverseRecOn with
  | nil => rw [cur_of_le (Nat.zero_le _)]; exact ⟨hr _, fun _ h ↦ h⟩
  | append_singleton v x ih =>
    rcases Nat.lt_or_ge v.length w₀.length with hl | hl
    · rw [cur_of_le (by simp; omega)]
      exact ⟨hr _, fun _ h ↦ h⟩
    have hv := List.prefix_of_prefix_length_le h.1 (List.prefix_append _ _) hl
    have h1 := h.2 v x hv List.prefix_rfl
    obtain ⟨h2, h3⟩ := ih (walk_prefix h (List.prefix_append _ _) hv)
    rw [cur_append hl]
    exact ⟨ht _ _ _ h1.le h2, fun _ hk ↦ h1.sub (h3 hk)⟩

variable {C Ω : ZFSet.{u}} {ℓ : Line.{u}}

/-- The conditions under which trees of walks are positive: every state has an extension which
treats a given requirement, and the domains meet the set of numbers in bounded sets. -/
structure Rich (C Ω : ZFSet.{u}) (Q : Sys) (dec : St → Node → Prop) (n : ℕ) : Prop where
  /-- Each requirement can be treated by extending the function outside a finite set. -/
  ext : ∀ s u, n ≤ u.length → dec s u → (∀ k ∈ s.2, ¬ Q.dom s.1 k) → ∀ F, s.2 ⊆ F →
    (∀ k ∈ F, ¬ Q.dom s.1 k) → ∀ b ∈ Ω, ∀ m, ∃ a x, Good C b m x ∧ Q.le a s.1 ∧
      (∀ k ∈ F, ¬ Q.dom a k) ∧ dec (a, F) (u ++ [x])
  /-- The domains meet the set of numbers in bounded sets. -/
  bound : ∀ a, ∃ K, ∀ k, Q.dom a k → Q.row k → k ≤ K
  /-- Labels can be replaced by larger ones. -/
  mono : ∀ s u x y, n ≤ u.length → Part x y → dec s (u ++ [x]) → dec s (u ++ [y])

/-- A label with a given mark above finitely many labels which records a given state. -/
theorem exists_record (C b : ZFSet.{u}) (hx : Good C b m x) (s : St) (K : ℕ) :
    ∃ y, Good C b m y ∧ Part x y ∧ K ≤ y ∧ st y = s := by
  obtain ⟨y, h1, h2, h3, h4⟩ := exists_label m (encode s) [x, label m [] K] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl)
    · exact hx.1
    · simp)
  refine ⟨y, ⟨h1, fun t ht ↦ ?_⟩, h4 x (by simp), ?_, by rw [st, h2, encodek, Option.getD_some]⟩
  · obtain ⟨z, hz, h5⟩ := h3 t ht
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    · exact hx.2 t h5
    · simp at h5
  · exact ((Nat.right_le_pair _ _).trans (Nat.right_le_pair _ _)).trans
      (h4 (label m [] K) (by simp)).le

/-- Trees of walks are positive. -/
theorem Rich.positive (h : Rich C Ω Q dec n) (hn : n ≤ w₀.length) (hs : dec s w₀)
    (hf : ∀ k ∈ s.2, ¬ Q.dom s.1 k) : Positive C Ω (walk Q dec s w₀) w₀ := by
  classical
  refine ⟨walk_root, fun w x h0 hw ↦ walk_prefix hw (List.prefix_append _ _) h0,
    fun u hu h0 b hb m ↦ ?_⟩
  obtain ⟨h1, h2⟩ := walk_state hu hs hf
  set c := cur s w₀.length u with hc
  obtain ⟨F, hF, hFd, hFm⟩ : ∃ F, c.2 ⊆ F ∧ (∀ k ∈ F, ¬ Q.dom c.1 k) ∧ (m ∈ F ∨ Q.dom c.1 m) := by
    by_cases hm : Q.dom c.1 m
    · exact ⟨c.2, fun _ h ↦ h, h2, .inr hm⟩
    · refine ⟨m :: c.2, List.subset_cons_self _ _, fun k hk ↦ ?_, .inl (by simp)⟩
      rcases List.mem_cons.mp hk with rfl | hk
      exacts [hm, h2 k hk]
  have hl := hn.trans h0.length_le
  obtain ⟨a, x, hx, h3, h4, h5⟩ := h.ext c u hl h1 h2 F hF hFd b hb m
  obtain ⟨K, hK⟩ := h.bound a
  obtain ⟨y, hy, hxy, hKy, hst⟩ := exists_record C b hx (a, F) K
  refine ⟨y, hy, walk_append hu ⟨?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · rwa [hst]
  · rwa [hst]
  · rwa [hst]
  · rw [hst, hy.1, ← hc]
    exact hFm.imp_right .inl
  · rw [hst]
    exact fun k hk hr ↦ (hK k hk hr).trans hKy
  · rw [hst]
    exact h.mono _ _ _ _ hl hxy h5

/-- If a walk lies on a line whose marks belong to the set of numbers, then all these marks are
added to the finite sets. -/
theorem walk_marks (h : u ∈ walk Q dec s w₀) (hon : On C ℓ w₀.length u)
    (hrow : ∀ j, w₀.length ≤ j → Q.row (ℓ.num j)) (hbd : ∀ j, ℓ.bd j < ℓ.num (j + 1))
    (hs : ∀ k, Q.dom s.1 k → Q.row k → k < ℓ.num w₀.length) {j : ℕ} (hj : w₀.length ≤ j)
    (hju : j < u.length) : ℓ.num j ∈ (cur s w₀.length u).2 := by
  suffices ((∀ k, Q.dom (cur s w₀.length u).1 k → Q.row k → k < ℓ.num u.length) ∨
      u.length < w₀.length) ∧ ∀ j, w₀.length ≤ j → j < u.length →
        ℓ.num j ∈ (cur s w₀.length u).2 from this.2 j hj hju
  clear hj hju j
  induction u using List.reverseRecOn with
  | nil =>
    refine ⟨?_, fun j _ h ↦ by simp at h⟩
    rcases Nat.eq_zero_or_pos w₀.length with h0 | h0
    · rw [cur_of_le (Nat.zero_le _)]
      exact .inl (by simpa [h0] using hs)
    · exact .inr h0
  | append_singleton v x ih =>
    rcases Nat.lt_or_ge v.length w₀.length with hl | hl
    · refine ⟨.inl ?_, fun j h1 h2 ↦ by simp at h2; omega⟩
      rw [cur_of_le (by simp; omega), show (v ++ [x]).length = w₀.length from
        le_antisymm (by simp; omega) h.1.length_le]
      exact hs
    have hv := List.prefix_of_prefix_length_le h.1 (List.prefix_append _ _) hl
    have h1 := h.2 v x hv List.prefix_rfl
    obtain ⟨h2, h3⟩ := ih (walk_prefix h (List.prefix_append _ _) hv)
      (hon.prefix (List.prefix_append _ _))
    have h2 := h2.resolve_right (by omega)
    obtain ⟨h4, h5⟩ := hon v.length x hl (by simp)
    rw [cur_append hl]
    refine ⟨.inl fun k hk hr ↦ ?_, fun j hj hjv ↦ ?_⟩
    · simpa using (h1.bound k hk hr).trans_lt (h5.trans_lt (hbd _))
    rcases Nat.lt_or_ge j v.length with h6 | h6
    · exact h1.sub (h3 j hj h6)
    obtain rfl : j = v.length := by simp at hjv; omega
    have h7 := h1.mark
    rw [h4.1] at h7
    rcases h7 with h7 | h7 | h7
    · exact h7
    · exact absurd (h2 _ h7 (hrow _ hl)) (lt_irrefl _)
    · exact absurd (hrow _ hl) h7

end TopologyByExample.Forcing.PartitionQSet
