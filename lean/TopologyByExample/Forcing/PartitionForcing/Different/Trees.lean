/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Nodes

/-!
# Trees with growing splitting

A wide tree is a tree of nodes without maximal nodes in which the number of immediate successors
of a node tends to infinity with the length of the node. The nodes of a wide tree which are
comparable with a given one form a wide tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s t v x S T U : ZFSet.{u}} {k m n : ℕ}

/-- The node `s` has at least `k` immediate successors in `T`. -/
def Splits (k : ℕ) (T s : ZFSet.{u}) : Prop := (k : ℕ∞) ≤ size (succs T s)

/-- A tree of nodes without maximal nodes, whose splitting tends to infinity. -/
structure IsWide (V : Set ZFSet.{u}) (T : ZFSet.{u}) : Prop where
  mem : T ∈ V
  sub : T ⊆ full.{u}
  ne : ∃ s, s ∈ T
  down : ∀ t ∈ T, ∀ s ∈ Seqs.{u}, s ⊆ t → s ∈ T
  next : ∀ s ∈ T, ∃ t, t ∈ succs T s
  wide : ∀ k : ℕ, ∃ m : ℕ, ∀ s ∈ T, m ≤ lh s → Splits k T s

/-- The set of immediate successors belongs to the model. -/
theorem succs_mem (hT : T ∈ V) (hs : s ∈ V) : succs T s ∈ V := sep_mem_of_definable (by zfdef) hT

/-- The set of immediate successors is a definable term. -/
theorem _root_.TopologyByExample.Forcing.DefTerm.succs
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V (fun ρ ↦ succs (t ρ) (s ρ)) := by
  refine .app2 ?_ (fun _ ha _ hb ↦ succs_mem ha hb) ht hs
  have h : Definable3 V fun y T s ↦ (∀ x ∈ y, x ∈ T ∧ s ⊆ x ∧ dom x = insert (dom s) (dom s)) ∧
      ∀ x ∈ T, s ⊆ x → dom x = insert (dom s) (dom s) → x ∈ y := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ZFSet.ext fun z ↦ ?_, fun h ↦ ?_⟩
  · rw [Different.succs, ZFSet.mem_sep]
    exact ⟨h₁ z, fun h ↦ h₂ z h.1 h.2.1 h.2.2⟩
  · rw [h]
    exact ⟨fun z hz ↦ ZFSet.mem_sep.mp hz, fun z h h' h'' ↦ ZFSet.mem_sep.mpr ⟨h, h', h''⟩⟩

/-- Splitting in terms of injections of the model. -/
theorem splits_iff (hT : T ∈ V) (hs : s ∈ V) (hTs : T ⊆ full.{u}) (hsf : s ∈ full.{u}) :
    Splits k T s ↔ HasInjectionIn V (zfNat k) (succs T s) := by
  rw [hasInjectionIn_iff_size (trans omega_mem (zfNat_mem_omega k)) (succs_mem hT hs)
    (Set.encard_ne_top_iff.mpr (finite_succs hTs hsf)), size_zfNat, Splits]

/-- Larger splitting implies smaller splitting. -/
theorem Splits.mono (h : Splits n T s) (hk : k ≤ n) : Splits k T s :=
  (Nat.cast_le.mpr hk).trans h

/-- Splitting passes to larger trees. -/
theorem Splits.enlarge (h : Splits k S s) (hS : S ⊆ T) : Splits k T s :=
  h.trans (size_mono fun _ hx ↦ ZFSet.mem_sep.mpr
    ⟨hS (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2⟩)

/-- A form of the definition of wide trees for the model. -/
theorem isWide_iff (hT : T ∈ V) : IsWide V T ↔ T ⊆ full.{u} ∧ (∃ s ∈ T, s ∈ T) ∧
    (∀ t ∈ T, ∀ s ∈ Seqs.{u}, s ⊆ t → s ∈ T) ∧ (∀ s ∈ T, ∃ t ∈ T, t ∈ succs T s) ∧
      ∀ k ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ∀ s ∈ T, m ⊆ dom s →
        HasInjectionIn V k (succs T s) := by
  constructor
  · rintro ⟨-, h₁, ⟨s, hs⟩, h₂, h₃, h₄⟩
    refine ⟨h₁, ⟨s, hs, hs⟩, h₂, fun s hs ↦ ?_, fun k hk ↦ ?_⟩
    · obtain ⟨t, ht⟩ := h₃ s hs
      exact ⟨t, (ZFSet.mem_sep.mp ht).1, ht⟩
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨m, hm⟩ := h₄ k
      exact ⟨_, zfNat_mem_omega m, fun s hs hms ↦ (splits_iff hT (trans hT hs) h₁ (h₁ hs)).mp
        (hm s hs ((le_lh (full_sub (h₁ hs))).mp hms))⟩
  · rintro ⟨h₁, ⟨s, hs, -⟩, h₂, h₃, h₄⟩
    refine ⟨hT, h₁, ⟨s, hs⟩, h₂, fun s hs ↦ ?_, fun k ↦ ?_⟩
    · obtain ⟨t, -, ht⟩ := h₃ s hs
      exact ⟨t, ht⟩
    · obtain ⟨m, hm, h⟩ := h₄ _ (zfNat_mem_omega k)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact ⟨m, fun s hs hms ↦ (splits_iff hT (trans hT hs) h₁ (h₁ hs)).mpr
        (h s hs ((le_lh (full_sub (h₁ hs))).mpr hms))⟩

/-- Being a wide tree is definable. -/
theorem definable_isWide : Definable1 V (IsWide V) := by
  have hf := full_mem (V := V)
  have hS : Seqs.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hi := definable_hasInjectionIn (V := V)
  have h : Definable1 V fun T ↦ T ⊆ full.{u} ∧ (∃ s ∈ T, s ∈ T) ∧
      (∀ t ∈ T, ∀ s ∈ Seqs.{u}, s ⊆ t → s ∈ T) ∧ (∀ s ∈ T, ∃ t ∈ T, t ∈ succs T s) ∧
      ∀ k ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ∀ s ∈ T, m ⊆ dom s →
        HasInjectionIn V k (succs T s) := by
    zfdef [hi, DefTerm.succs (.var _) (.var _)]
  exact h.of_iff fun ρ hρ ↦ (isWide_iff (hρ 0)).symm

namespace IsWide

omit [TransitiveModel V] in
/-- The nodes of a wide tree are finite sequences. -/
theorem seq (h : IsWide V T) (hs : s ∈ T) : s ∈ Seqs.{u} := full_sub (h.sub hs)

omit [TransitiveModel V] in
/-- Immediate successors in a wide tree. -/
theorem mem_succs (h : IsWide V T) (hs : s ∈ T) :
    t ∈ succs T s ↔ t ∈ T ∧ s ⊆ t ∧ lh t = lh s + 1 :=
  Different.mem_succs h.sub (full_sub (h.sub hs))

omit [TransitiveModel V] in
/-- Every node has extensions of all larger lengths. -/
theorem exists_above (h : IsWide V T) (hs : s ∈ T) (hn : lh s ≤ n) :
    ∃ t ∈ T, s ⊆ t ∧ lh t = n := by
  induction n, hn using Nat.le_induction with
  | base => exact ⟨s, hs, fun _ h ↦ h, rfl⟩
  | succ n _ ih =>
    obtain ⟨t, ht, hst, hl⟩ := ih
    obtain ⟨v, hv⟩ := h.next t ht
    obtain ⟨hv, htv, hl'⟩ := (h.mem_succs ht).mp hv
    exact ⟨v, hv, fun _ h ↦ htv (hst h), by omega⟩

end IsWide

/-- The set of all nodes is a wide tree. -/
theorem isWide_full : IsWide V full.{u} where
  mem := full_mem
  sub := fun _ h ↦ h
  ne := ⟨∅, ZFSet.mem_sep.mpr ⟨empty_mem_finSeqs_omega, fun _ _ _ _ h ↦
    (ZFSet.notMem_empty _ h).elim⟩⟩
  down := fun _ ht _ hs h ↦ full_down ht hs h
  next := fun _ hs ↦ ⟨_, snoc_full hs (Nat.zero_le _)⟩
  wide := fun k ↦ ⟨k, fun _ hs h ↦ (Nat.cast_le.mpr (by omega)).trans (le_succs_full hs)⟩

/-- The nodes of `T` comparable with `t`. -/
noncomputable def cone (T t : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun s ↦ s ⊆ t ∨ t ⊆ s) T

/-- Membership in the set of nodes comparable with `t`. -/
theorem mem_cone : s ∈ cone T t ↔ s ∈ T ∧ (s ⊆ t ∨ t ⊆ s) := ZFSet.mem_sep

/-- The set of nodes comparable with `t` is contained in the tree. -/
theorem cone_sub : cone T t ⊆ T := ZFSet.sep_subset

/-- The set of nodes comparable with a node belongs to the model. -/
theorem cone_mem (hT : T ∈ V) (ht : t ∈ V) : cone T t ∈ V := sep_mem_of_definable (by zfdef) hT

/-- The set of nodes comparable with a given one is a definable term. -/
theorem _root_.TopologyByExample.Forcing.DefTerm.cone
    {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V (fun ρ ↦ cone (t ρ) (s ρ)) := by
  refine .app2 ?_ (fun _ ha _ hb ↦ cone_mem ha hb) ht hs
  have h : Definable3 V fun y T s ↦ (∀ x ∈ y, x ∈ T ∧ (x ⊆ s ∨ s ⊆ x)) ∧
      ∀ x ∈ T, (x ⊆ s ∨ s ⊆ x) → x ∈ y := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ZFSet.ext fun z ↦ ?_, fun h ↦ ?_⟩
  · rw [mem_cone]
    exact ⟨h₁ z, fun h ↦ h₂ z h.1 h.2⟩
  · rw [h]
    exact ⟨fun z hz ↦ mem_cone.mp hz, fun z h h' ↦ mem_cone.mpr ⟨h, h'⟩⟩

/-- Above `t` nothing is removed. -/
theorem succs_cone (h : t ⊆ s) : succs (cone T t) s = succs T s := by
  refine ZFSet.ext fun x ↦ ?_
  rw [succs, succs, ZFSet.mem_sep, ZFSet.mem_sep, mem_cone]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h' ↦ ⟨⟨h'.1, .inr fun _ hx ↦ h'.2.1 (h hx)⟩, h'.2⟩⟩

/-- The nodes comparable with a node of a wide tree form a wide tree. -/
theorem IsWide.cone (h : IsWide V T) (ht : t ∈ T) : IsWide V (cone T t) := by
  have ht' := h.seq ht
  refine ⟨cone_mem h.mem (trans h.mem ht), fun _ hs ↦ h.sub (cone_sub hs),
    ⟨t, mem_cone.mpr ⟨ht, .inl fun _ h ↦ h⟩⟩, fun s hs v hv hvs ↦ ?_, fun s hs ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨hs, hc⟩ := mem_cone.mp hs
    refine mem_cone.mpr ⟨h.down s hs v hv hvs, ?_⟩
    rcases hc with hc | hc
    · exact .inl fun _ h ↦ hc (hvs h)
    · exact finSeqs_prefix_linear hv ht' (h.seq hs) hvs hc
  · obtain ⟨hs, hc⟩ := mem_cone.mp hs
    by_cases hts : t ⊆ s
    · rw [succs_cone hts]
      exact h.next s hs
    · have hst := hc.resolve_right hts
      have hl : lh s < lh t := by
        by_contra hl
        exact hts ((eq_of_lh (h.seq hs) ht' hst (not_lt.mp hl)) ▸ fun _ h ↦ h)
      obtain ⟨v, hv, hsv, hvt, hlv⟩ := exists_between (h.seq hs) ht' hst hl
      have hvT := h.down t ht v hv hvt
      obtain ⟨-, -, hd⟩ := ZFSet.mem_sep.mp ((h.mem_succs hs).mpr ⟨hvT, hsv, hlv⟩)
      exact ⟨v, ZFSet.mem_sep.mpr ⟨mem_cone.mpr ⟨hvT, .inl hvt⟩, hsv, hd⟩⟩
  · obtain ⟨m, hm⟩ := h.wide k
    refine ⟨max m (lh t), fun s hs hl ↦ ?_⟩
    obtain ⟨hs, hc⟩ := mem_cone.mp hs
    rw [Splits, succs_cone (sub_of_comparable ht' (h.seq hs) hc.symm (by omega))]
    exact hm s hs (by omega)

/-- Cones of a smaller tree are smaller. -/
theorem cone_mono (h : S ⊆ T) : cone S t ⊆ cone T t := fun _ hs ↦
  mem_cone.mpr ⟨h (mem_cone.mp hs).1, (mem_cone.mp hs).2⟩

end TopologyByExample.Forcing.PartitionForcing.Different
