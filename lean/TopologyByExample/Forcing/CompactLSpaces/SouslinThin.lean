/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.CompactLSpaces.Incomparable
public import TopologyByExample.Forcing.Model.FunctionValues
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.Souslin.Levels
import TopologyByExample.Forcing.TreePoset.Nodes

/-!
# Souslin trees as thin trees

Inclusion orders every subset of a Souslin tree as a thin tree. The nodes which take the value `1`
at a finite place form a part of the tree in which no finite set decides everything: for each finite
set of such nodes and each countable set there is another node outside the countable set which is
incomparable with all of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T S R x y : ZFSet.{u}}

/-- The set of all pairs of elements of `S` of which the first is contained in the second. -/
noncomputable def incl (S : ZFSet.{u}) : ZFSet.{u} := ZFSet.pairSep (· ⊆ ·) S S

theorem mem_incl : ZFSet.pair x y ∈ incl S ↔ x ∈ S ∧ y ∈ S ∧ x ⊆ y := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨ha, hb, h⟩ ↦ ⟨x, ha, y, hb, rfl, h⟩⟩
  rintro ⟨_, ha, _, hb, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hb, h⟩

theorem incl_mem (hS : S ∈ V) : incl S ∈ V := pairSep_mem (by zfdef) hS hS

/-- A thin tree in which each finite set has incomparable elements outside each countable set. -/
structure IsRoomy (V : Set ZFSet.{u}) [TransitiveModel V] (T R : ZFSet.{u}) : Prop
    extends IsThinTree V T R where
  room : ∀ Q ∈ V, IsCountableIn V Q → ∀ F : Set ZFSet.{u}, F.Finite → (∀ y ∈ F, y ∈ T) →
    ∃ x ∈ T, x ∉ Q ∧ ∀ y ∈ F, ZFSet.pair x y ∉ R ∧ ZFSet.pair y x ∉ R

/-- **Subsets of Souslin trees** are thin trees with respect to inclusion. -/
theorem isThinTree_of_souslin (hT : T ∈ V) (h : IsBinarySouslinTreeIn V T) (hS : S ∈ V)
    (hST : S ⊆ T) : IsThinTree V S (incl S) where
  mem := hS
  rel_mem := incl_mem hS
  refl x hx := mem_incl.mpr ⟨hx, hx, fun _ h ↦ h⟩
  trans x hx y _ z hz hxy hyz :=
    mem_incl.mpr ⟨hx, hz, fun _ hw ↦ (mem_incl.mp hyz).2.2 ((mem_incl.mp hxy).2.2 hw)⟩
  tree x hx y hy z hz hxz hyz := by
    have ho := isOrdinal_aleph1In (M := V)
    have hf := tree_isFunction h (hST hz)
    have hxz := (mem_incl.mp hxz).2.2
    have hyz := (mem_incl.mp hyz).2.2
    have hdx := h.isOrdinal_dom (hST hx)
    have hdy := h.isOrdinal_dom (hST hy)
    rcases (ho.mem hdx).mem_trichotomous (ho.mem hdy) with h' | h' | h'
    · exact .inl (mem_incl.mpr ⟨hx, hy, subset_of_dom_subset hf hxz hyz
        ((ho.mem hdy).isTransitive _ h')⟩)
    · exact .inl (mem_incl.mpr ⟨hx, hy, subset_of_dom_subset hf hxz hyz fun _ h ↦ h' ▸ h⟩)
    · exact .inr (mem_incl.mpr ⟨hy, hx, subset_of_dom_subset hf hyz hxz
        ((ho.mem hdx).isTransitive _ h')⟩)
  below y hy := by
    have ho := isOrdinal_aleph1In (M := V)
    have hf := tree_isFunction h (hST hy)
    have hd := h.isOrdinal_dom (hST hy)
    have hR := incl_mem hS
    have hyV := TransitiveModel.trans hS hy
    have hs : insert (dom y) (dom y) ∈ aleph1In V := isLimitOrdinal_aleph1In.2.2 _ hd
    have hsV := TransitiveModel.trans aleph1In_mem hs
    have hB : ZFSet.sep (fun x ↦ ZFSet.pair x y ∈ incl S) S ∈ V := sep_mem_of_definable (by
      generalize incl S = R at hR ⊢
      zfdef) hS
    refine hasInjectionIn_trans hB hsV omega_mem ⟨ZFSet.pairSep (fun x α ↦ α = dom x) _ _,
      pairSep_mem (by zfdef) hB hsV, ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨dom x, ?_, fun b hb ↦ ?_⟩⟩,
        fun x hx x' hx' α _ h1 h2 ↦ ?_⟩ (isCountableIn_of_mem_aleph1In hs)
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · have hxy := (mem_incl.mp (ZFSet.mem_sep.mp hx).2).2.2
      have hxd := h.isOrdinal_dom (hST (ZFSet.mem_sep.mp hx).1)
      have hss : dom x ⊆ dom y := fun a ha ↦ by
        obtain ⟨b, hb⟩ := mem_dom.mp ha
        exact mem_dom.mpr ⟨b, hxy hb⟩
      refine ZFSet.mem_pairSep.mpr ⟨x, hx, dom x, ZFSet.mem_insert_iff.mpr ?_, rfl, rfl⟩
      rcases (ho.mem hxd).mem_trichotomous (ho.mem hd) with h' | h' | h'
      exacts [.inr h', .inl h', (ZFSet.mem_irrefl _ (hss h')).elim]
    · obtain ⟨_, -, _, -, he, h'⟩ := ZFSet.mem_pairSep.mp hb
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h'
    · obtain ⟨_, -, _, -, he, h1⟩ := ZFSet.mem_pairSep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨_, -, _, -, he, h2⟩ := ZFSet.mem_pairSep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact eq_of_dom hf (mem_incl.mp (ZFSet.mem_sep.mp hx).2).2.2
        (mem_incl.mp (ZFSet.mem_sep.mp hx').2).2.2 (h1.symm.trans h2)
  chain C hC hCS hc := by
    have ho := isOrdinal_aleph1In (M := V)
    have hCT {x} (hx : x ∈ C) : x ∈ T := hST (hCS hx)
    have hc' x (hx : x ∈ C) y (hy : y ∈ C) : x ⊆ y ∨ y ⊆ x :=
      (hc x hx y hy).imp (fun h ↦ (mem_incl.mp h).2.2) fun h ↦ (mem_incl.mp h).2.2
    by_contra hC'
    refine souslinTree_no_filter hT h hC (fun x hx ↦ hCT hx) (fun s hs t ht ↦ ?_) fun α hα ↦ ?_
    · rcases hc' s hs t ht with h' | h'
      exacts [⟨t, ht, h', fun _ h ↦ h⟩, ⟨s, hs, fun _ h ↦ h, h'⟩]
    by_contra hno
    push Not at hno
    have hs : insert α α ∈ aleph1In V := isLimitOrdinal_aleph1In.2.2 _ hα
    have hsV := TransitiveModel.trans aleph1In_mem hs
    refine hC' (hasInjectionIn_trans hC hsV omega_mem ⟨ZFSet.pairSep (fun x α ↦ α = dom x) _ _,
      pairSep_mem (by zfdef) hC hsV, ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨dom x, ?_, fun b hb ↦ ?_⟩⟩,
        fun x hx x' hx' α _ h1 h2 ↦ ?_⟩ (isCountableIn_of_mem_aleph1In hs))
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · have hd := h.isOrdinal_dom (hCT hx)
      refine ZFSet.mem_pairSep.mpr ⟨x, hx, dom x, ZFSet.mem_insert_iff.mpr ?_, rfl, rfl⟩
      rcases (ho.mem hd).mem_trichotomous (ho.mem hα) with h' | h' | h'
      exacts [.inr h', .inl h', (hno x hx h').elim]
    · obtain ⟨_, -, _, -, he, h'⟩ := ZFSet.mem_pairSep.mp hb
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h'
    · obtain ⟨_, -, _, -, he, h1⟩ := ZFSet.mem_pairSep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨_, -, _, -, he, h2⟩ := ZFSet.mem_pairSep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hd := h1.symm.trans h2
      rcases hc' _ hx _ hx' with h' | h'
      · exact eq_of_dom (tree_isFunction h (hCT hx')) h' (fun _ h ↦ h) hd
      · exact eq_of_dom (tree_isFunction h (hCT hx)) (fun _ h ↦ h) h' hd

/-- The nodes of `T` which take the value `1` at a finite place. -/
noncomputable def sideNodes (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair n (zfNat 1) ∈ t) T

theorem sideNodes_mem (hT : T ∈ V) : sideNodes T ∈ V := by
  have h1 : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  exact sep_mem_of_definable (by zfdef) hT

theorem sideNodes_subset : sideNodes T ⊆ T := ZFSet.sep_subset

/-- A Souslin tree has a node which vanishes below `n` and has the value `1` at `n`. -/
private theorem exists_side (h : IsBinarySouslinTreeIn V T) (n : ℕ) :
    ∃ d ∈ T, ZFSet.pair (zfNat n) (zfNat 1) ∈ d ∧
      ∀ i < n, ZFSet.pair (zfNat i) (zfNat 0) ∈ d := by
  have key : ∃ c ∈ T, dom c = zfNat n ∧ ∀ i < n, ZFSet.pair (zfNat i) (zfNat 0) ∈ c := by
    induction n with
    | zero =>
      obtain ⟨t, ht⟩ : ∃ t, t ∈ T := by
        by_contra hno
        exact h.2.1 ((ZFSet.eq_empty _).mpr fun x hx ↦ hno ⟨x, hx⟩)
      obtain ⟨y, hy, hd, -⟩ := exists_restrict h ht (omega_subset_aleph1In ZFSet.omega_zero)
        (ZFSet.empty_subset _)
      exact ⟨y, hy, hd, fun i hi ↦ absurd hi (Nat.not_lt_zero i)⟩
    | succ n ih =>
      obtain ⟨c, hc, hd, h0⟩ := ih
      refine ⟨_, h.2.2.2.1 c hc _ (zfNat_mem_iff.mpr (by decide : 0 < 2)), ?_, fun i hi ↦ ?_⟩
      · rw [hd]
        ext a
        change _ ↔ a ∈ insert (zfNat n) (zfNat n)
        rw [mem_dom, ZFSet.mem_insert_iff, ← hd, mem_dom, hd]
        simp only [ZFSet.mem_insert_iff, ZFSet.pair_inj]
        exact ⟨fun ⟨b, hb⟩ ↦ hb.imp And.left fun h ↦ ⟨b, h⟩, fun h' ↦ h'.elim
          (fun h' ↦ ⟨_, .inl ⟨h', rfl⟩⟩) fun ⟨b, hb⟩ ↦ ⟨b, .inr hb⟩⟩
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
        · exact ZFSet.mem_insert_of_mem _ (h0 i hi)
        · exact hd ▸ ZFSet.mem_insert _ _
  obtain ⟨c, hc, hd, h0⟩ := key
  exact ⟨_, h.2.2.2.1 c hc _ (zfNat_mem_iff.mpr (by decide : 1 < 2)), hd ▸ ZFSet.mem_insert _ _,
    fun i hi ↦ ZFSet.mem_insert_of_mem _ (h0 i hi)⟩

/-- **Room in Souslin trees.** The nodes with the value `1` at a finite place form a thin tree in
which each finite set has incomparable elements outside each countable set. -/
theorem isRoomy_sideNodes (hT : T ∈ V) (h : IsBinarySouslinTreeIn V T) :
    IsRoomy V (sideNodes T) (incl (sideNodes T)) where
  toIsThinTree := isThinTree_of_souslin hT h (sideNodes_mem hT) sideNodes_subset
  room Q hQ hQc F hF hFT := by
    have ho := isOrdinal_aleph1In (M := V)
    -- a height above all nodes in the countable set
    have hQT : ZFSet.sep (· ∈ Q) T ∈ V := sep_mem_of_definable (by zfdef) hT
    obtain ⟨α, hα, hb⟩ := exists_countable_bound hQT (hasInjectionIn_trans hQT hQ omega_mem
      (hasInjectionIn_of_subset hQT fun x hx ↦ (ZFSet.mem_sep.mp hx).2) hQc)
      (R := fun a α ↦ dom a = α) (by zfdef) fun a ha ↦
        ⟨_, h.isOrdinal_dom (ZFSet.mem_sep.mp ha).1, rfl⟩
    -- a number above the places at which the elements of the finite set have the value one
    have hp (y) (hy : y ∈ F) : ∃ n : ℕ, ZFSet.pair (zfNat n) (zfNat 1) ∈ y := by
      obtain ⟨n, hn, h1⟩ := (ZFSet.mem_sep.mp (hFT y hy)).2
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, h1⟩
    choose! p hp using hp
    obtain ⟨m, hm⟩ := (hF.image p).bddAbove
    obtain ⟨d, hd, hd1, hd0⟩ := exists_side h (m + 1)
    obtain ⟨x, hx, hxd, hdx⟩ := h.2.2.2.2.1 d hd (α ∪ dom d)
      (union_mem_of_isOrdinal ho hα (h.isOrdinal_dom hd)) fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
    have hne {y : ZFSet.{u}} (hy : y ∈ F) (hf : IsFunction y ∨ IsFunction x) (hs : x ⊆ y ∨ y ⊆ x) :
        False := by
      have h0 := hdx (hd0 (p y) (Nat.lt_succ_of_le (hm ⟨y, hy, rfl⟩)))
      have h01 : zfNat.{u} 0 = zfNat 1 := by
        rcases hs with hs | hs
        · exact (tree_isFunction h (sideNodes_subset (hFT y hy))).2 _ _ _ (hs h0) (hp y hy)
        · exact (tree_isFunction h hx).2 _ _ _ h0 (hs (hp y hy))
      exact absurd (zfNat_injective h01) (by decide)
    refine ⟨x, ZFSet.mem_sep.mpr ⟨hx, _, zfNat_mem_omega _, hdx hd1⟩, fun hxQ ↦ ?_, fun y hy ↦
      ⟨fun h' ↦ hne hy (.inr (tree_isFunction h hx)) (.inl (mem_incl.mp h').2.2), fun h' ↦
        hne hy (.inr (tree_isFunction h hx)) (.inr (mem_incl.mp h').2.2)⟩⟩
    obtain ⟨γ, hγ, hxγ⟩ := hb x (ZFSet.mem_sep.mpr ⟨hx, hxQ⟩)
    have he : α ∪ dom d = γ := hxd.symm.trans hxγ
    have hγ' : γ ∈ α ∪ dom d := ZFSet.mem_union.mpr (.inl hγ)
    rw [he] at hγ'
    exact ZFSet.mem_irrefl γ hγ'

end TopologyByExample.Forcing.CompactLSpaces
