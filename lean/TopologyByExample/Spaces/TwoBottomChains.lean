/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# A hereditarily paracompact meagre space that is not coherent

The witness is a countable Alexandrov space: two points `a` and `b` lie below every point of
countably many disjoint chains `c i 0 < c i 1 < ⋯`, and the open sets are the upward closed sets.

* A subspace containing `a` or `b` is compact. A subspace containing neither is the disjoint union
  of its traces on the chains; each trace is open and is contained in every open set containing
  its least element, so the traces form a locally finite open refinement of any open cover.
* No point is open-dense: every nonempty open set contains chain points of arbitrarily large
  height, which are not in the closure of a given point. So every singleton is nowhere dense and
  the countable space is meagre.
* The open sets `{b}ᶜ` and `{a}ᶜ` are saturated and compact (every open set containing `a`
  contains `{b}ᶜ`), but their intersection is the union of the chains, an infinite disjoint union
  of open sets, which is not compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.TwoBottomChains

/-- The points: two bottom points and the points `c i j` of countably many chains. -/
inductive Pt : Type
  | a
  | b
  | c (i j : ℕ)
  deriving DecidableEq

/-- A set is upward closed: it contains every chain point once it contains a bottom point, and it
is closed upwards along each chain. -/
def IsUp (U : Set Pt) : Prop :=
  (Pt.a ∈ U → ∀ i j, Pt.c i j ∈ U) ∧ (Pt.b ∈ U → ∀ i j, Pt.c i j ∈ U) ∧
    ∀ i j, Pt.c i j ∈ U → Pt.c i (j + 1) ∈ U

/-- The Alexandrov topology whose open sets are the upward closed sets. -/
instance : TopologicalSpace Pt where
  IsOpen := IsUp
  isOpen_univ := ⟨fun _ _ _ ↦ trivial, fun _ _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter s t hs ht :=
    ⟨fun h i j ↦ ⟨hs.1 h.1 i j, ht.1 h.2 i j⟩, fun h i j ↦ ⟨hs.2.1 h.1 i j, ht.2.1 h.2 i j⟩,
      fun i j h ↦ ⟨hs.2.2 i j h.1, ht.2.2 i j h.2⟩⟩
  isOpen_sUnion F hF := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨U, hU, ha⟩ i j
      exact ⟨U, hU, (hF U hU).1 ha i j⟩
    · rintro ⟨U, hU, hb⟩ i j
      exact ⟨U, hU, (hF U hU).2.1 hb i j⟩
    · rintro i j ⟨U, hU, h⟩
      exact ⟨U, hU, (hF U hU).2.2 i j h⟩

/-- Open sets are exactly the upward closed sets. -/
theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ IsUp U := Iff.rfl

/-- The points form a countable type. -/
instance : Countable Pt := by
  let f : Pt → Option (Option (ℕ × ℕ)) := fun
    | .a => none
    | .b => some none
    | .c i j => some (some (i, j))
  refine Function.Injective.countable (f := f) ?_
  rintro (_ | _ | ⟨i, j⟩) (_ | _ | ⟨i', j'⟩) h <;> simp_all [f]

/-- Open sets are closed upwards along chains. -/
theorem chain_mem {U : Set Pt} (hU : IsOpen U) {i j k : ℕ} (h : Pt.c i j ∈ U) (hjk : j ≤ k) :
    Pt.c i k ∈ U := by
  induction hjk with
  | refl => exact h
  | step _ ih => exact hU.2.2 _ _ ih

/-- The height of a point: zero for the bottom points and `j` for `c i j`. -/
def height : Pt → ℕ
  | .a => 0
  | .b => 0
  | .c _ j => j

/-- The final segment of the chain `i` from height `n` on. -/
def tail (i n : ℕ) : Set Pt := {x | ∃ j, n ≤ j ∧ x = Pt.c i j}

/-- Final segments of chains are open. -/
theorem isOpen_tail (i n : ℕ) : IsOpen (tail i n) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨j, -, h⟩
    cases h
  · rintro ⟨j, -, h⟩
    cases h
  · rintro i' j ⟨k, hk, h⟩
    injection h with h1 h2
    subst h1 h2
    exact ⟨j + 1, by omega, rfl⟩

/-- Every nonempty open set contains a chain point. -/
theorem exists_c_mem {U : Set Pt} (hU : IsOpen U) {x : Pt} (hx : x ∈ U) :
    ∃ i j, Pt.c i j ∈ U := by
  cases x with
  | a => exact ⟨0, 0, hU.1 hx 0 0⟩
  | b => exact ⟨0, 0, hU.2.1 hx 0 0⟩
  | c i j => exact ⟨i, j, hx⟩

/-- Every singleton is nowhere dense. -/
theorem isNowhereDense_singleton (x : Pt) : IsNowhereDense ({x} : Set Pt) := by
  refine eq_empty_iff_forall_notMem.2 fun y hy ↦ ?_
  obtain ⟨i, j, hij⟩ := exists_c_mem isOpen_interior hy
  have hz : Pt.c i (j + height x + 1) ∈ interior (closure ({x} : Set Pt)) :=
    chain_mem isOpen_interior hij (by omega)
  obtain ⟨w, hw, rfl⟩ := mem_closure_iff.1 (interior_subset hz) (tail i (j + height x + 1))
    (isOpen_tail _ _) ⟨_, le_rfl, rfl⟩
  obtain ⟨k, hk, rfl⟩ := hw
  simp [height] at hk

/-- The space is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set Pt) := by
  have : (univ : Set Pt) = ⋃ x : Pt, {x} := by ext; simp
  rw [this]
  exact isMeagre_iUnion fun x ↦ (isNowhereDense_singleton x).isMeagre

/-- A set containing a point all of whose open neighbourhoods contain the set is compact. -/
theorem isCompact_of_forall_isOpen {X : Type*} [TopologicalSpace X] {S : Set X} {x : X}
    (hx : x ∈ S) (h : ∀ U : Set X, IsOpen U → x ∈ U → S ⊆ U) : IsCompact S := by
  intro f hf hfS
  refine ⟨x, hx, ?_⟩
  have hle : f ≤ 𝓝 x := (nhds_basis_opens x).ge_iff.2 fun U hU ↦
    mem_of_superset (le_principal_iff.1 hfS) (h U hU.2 hU.1)
  rw [ClusterPt, inf_eq_right.2 hle]
  exact hf

/-- Every subset not containing `b` but containing `a` is compact. -/
theorem isCompact_diff_b {S : Set Pt} (ha : Pt.a ∈ S) : IsCompact (S \ {Pt.b}) := by
  refine isCompact_of_forall_isOpen (x := Pt.a) ⟨ha, by simp⟩ fun U hU haU y hy ↦ ?_
  rcases y with _ | _ | ⟨i, j⟩
  · exact haU
  · exact (hy.2 rfl).elim
  · exact hU.1 haU i j

/-- Every subset not containing `a` but containing `b` is compact. -/
theorem isCompact_diff_a {S : Set Pt} (hb : Pt.b ∈ S) : IsCompact (S \ {Pt.a}) := by
  refine isCompact_of_forall_isOpen (x := Pt.b) ⟨hb, by simp⟩ fun U hU hbU y hy ↦ ?_
  rcases y with _ | _ | ⟨i, j⟩
  · exact (hy.2 rfl).elim
  · exact hbU
  · exact hU.2.1 hbU i j

/-- A subset containing a bottom point is compact. -/
theorem isCompact_of_bottom_mem {S : Set Pt} (h : Pt.a ∈ S ∨ Pt.b ∈ S) : IsCompact S := by
  rcases h with ha | hb
  · rw [← sdiff_union_inter S {Pt.b}]
    exact (isCompact_diff_b ha).union ((finite_singleton _).subset inter_subset_right).isCompact
  · rw [← sdiff_union_inter S {Pt.a}]
    exact (isCompact_diff_a hb).union ((finite_singleton _).subset inter_subset_right).isCompact

/-- The chain `i`. -/
def chain (i : ℕ) : Set Pt := tail i 0

/-- A subspace avoiding both bottom points is paracompact. -/
theorem paracompactSpace_of_chains {S : Set Pt} (ha : Pt.a ∉ S) (hb : Pt.b ∉ S) :
    ParacompactSpace S := by
  classical
  refine ⟨fun α s hso hsU ↦ ?_⟩
  let P : ℕ → Set S := fun i ↦ Subtype.val ⁻¹' chain i
  have hPo : ∀ i, IsOpen (P i) := fun i ↦ (isOpen_tail i 0).preimage continuous_subtypeVal
  have hmem : ∀ x : S, ∃ i j, x.val = Pt.c i j := by
    rintro ⟨_ | _ | ⟨i, j⟩, hx⟩
    · exact (ha hx).elim
    · exact (hb hx).elim
    · exact ⟨i, j, rfl⟩
  have hdisj : ∀ {i i' : ℕ} {x : S}, x ∈ P i → x ∈ P i' → i = i' := by
    rintro i i' x ⟨j, -, hj⟩ ⟨j', -, hj'⟩
    rw [hj] at hj'
    cases hj'
    rfl
  refine ⟨{i : ℕ // (P i).Nonempty}, fun i ↦ P i, fun i ↦ hPo i, ?_, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, j, hx⟩ := hmem x
    exact mem_iUnion.2 ⟨⟨i, x, j, Nat.zero_le _, hx⟩, j, Nat.zero_le _, hx⟩
  · intro x
    obtain ⟨i, j, hx⟩ := hmem x
    have hxi : x ∈ P i := ⟨j, Nat.zero_le _, hx⟩
    refine ⟨P i, (hPo i).mem_nhds hxi, ?_⟩
    refine Subsingleton.finite fun k hk l hl ↦ ?_
    obtain ⟨y, hyk, hyi⟩ := hk
    obtain ⟨z, hzl, hzi⟩ := hl
    exact Subtype.ext ((hdisj hyk hyi).trans (hdisj hzl hzi).symm)
  · rintro ⟨i, hne⟩
    have hex : ∃ j, Pt.c i j ∈ S := by
      obtain ⟨⟨_, hy⟩, j, -, rfl⟩ := hne
      exact ⟨j, hy⟩
    let m : S := ⟨Pt.c i (Nat.find hex), Nat.find_spec hex⟩
    obtain ⟨a, ham⟩ := mem_iUnion.1 (hsU.symm ▸ mem_univ m : m ∈ ⋃ a, s a)
    refine ⟨a, ?_⟩
    obtain ⟨W, hW, hWs⟩ := isOpen_induced_iff.1 (hso a)
    rintro ⟨y, hy⟩ ⟨j, -, hyj⟩
    simp only at hyj
    subst hyj
    have hmW : Pt.c i (Nat.find hex) ∈ W := by
      have : m ∈ Subtype.val ⁻¹' W := hWs ▸ ham
      exact this
    have : Pt.c i j ∈ W := chain_mem hW hmW (Nat.find_min' hex hy)
    have : (⟨Pt.c i j, hy⟩ : S) ∈ Subtype.val ⁻¹' W := this
    rwa [hWs] at this

/-- The space is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace Pt := by
  refine ⟨fun S ↦ ?_⟩
  by_cases h : Pt.a ∈ S ∨ Pt.b ∈ S
  · have : CompactSpace S := isCompact_iff_compactSpace.1 (isCompact_of_bottom_mem h)
    infer_instance
  · push Not at h
    exact paracompactSpace_of_chains h.1 h.2

/-- The space is not coherent: `{b}ᶜ` and `{a}ᶜ` are compact and saturated, but their
intersection, the union of the chains, is not compact. -/
theorem not_coherentSpace : ¬ CoherentSpace Pt := by
  intro h
  have hopen1 : IsOpen ({Pt.b}ᶜ : Set Pt) := by
    refine ⟨fun _ _ _ ↦ by simp, fun h ↦ (h rfl).elim, fun _ _ _ ↦ by simp⟩
  have hopen2 : IsOpen ({Pt.a}ᶜ : Set Pt) := by
    refine ⟨fun h ↦ (h rfl).elim, fun _ _ _ ↦ by simp, fun _ _ _ ↦ by simp⟩
  have hc1 : IsCompact ({Pt.b}ᶜ : Set Pt) := by
    simpa [compl_eq_univ_sdiff] using isCompact_diff_b (S := univ) (mem_univ _)
  have hc2 : IsCompact ({Pt.a}ᶜ : Set Pt) := by
    simpa [compl_eq_univ_sdiff] using isCompact_diff_a (S := univ) (mem_univ _)
  have hK := h.isCompact_inter _ _ hc1 (TopologyByExample.IsOpen.isSaturated hopen1) hc2
    (TopologyByExample.IsOpen.isSaturated hopen2)
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun i ↦ chain i) (fun i ↦ isOpen_tail i 0)
    (by
      rintro (_ | _ | ⟨i, j⟩) hx
      · exact (hx.2 rfl).elim
      · exact (hx.1 rfl).elim
      · exact mem_iUnion.2 ⟨i, j, Nat.zero_le _, rfl⟩)
  have hmem : Pt.c (t.sup id + 1) 0 ∈ ({Pt.b}ᶜ ∩ {Pt.a}ᶜ : Set Pt) := by simp
  obtain ⟨i, hi, hci⟩ := mem_iUnion₂.1 (ht hmem)
  obtain ⟨j, -, hj⟩ := hci
  cases hj
  have : t.sup id + 1 ≤ t.sup id := Finset.le_sup (f := id) hi
  omega

end TopologyByExample.TwoBottomChains
