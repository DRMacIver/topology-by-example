/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GapAvoid
public import TopologyByExample.Theorems.GapThinning
public import TopologyByExample.Theorems.NetworkHemicompact

/-!
# A restriction on convergent sequences of labels

In a k-Menger space the finite coordinate tests in a given colour class
that fit into a compact set account for at most a countable union of
compact sets. At every other point of the class there is a neighbourhood
missed by an injective sequence of approximations in that class. With
thinning these can share a lower label.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.GapFilter

open Cardinal CardinalCharacteristics CoverGames

variable {X : Type*} [TopologicalSpace X] {F : Filter ℕ} {B : X → Set ℕ}

private def test (B : X → Set ℕ) (S : Set X) (t : Finset ℕ) :=
  {x ∈ S | (t : Set ℕ) ⊆ B x}

private theorem missed_infinite (x : X) {T : Set X} (h : ¬∃ K, IsCompact K ∧ T ⊆ K) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (T \ U).Infinite := by
  by_contra! hn
  have ht : Tendsto (Subtype.val : T → X) cofinite (𝓝 x) := by
    intro V hv
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
    exact mem_cofinite.mpr (((hn U ho hx).preimage Subtype.val_injective.injOn).subset
      fun z hz ↦ ⟨z.property, fun hzu ↦ hz (hu hzu)⟩)
  exact h ⟨_, ht.isCompact_insert_range_of_cofinite, fun y hy ↦ .inr ⟨⟨y, hy⟩, rfl⟩⟩

private theorem unbounded_approximations (hw : Wins .compact .fin .sequence X)
    {S : Set X} (x : X)
    (h : ∀ t : Finset ℕ, (t : Set ℕ) ⊆ B x → ¬∃ K, IsCompact K ∧ test B S t ⊆ K) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ a : ℕ → X, Function.Injective a ∧
      (∀ n, a n ∈ S \ U) ∧ ∀ i ∈ B x, ∀ᶠ n in atTop, i ∈ B (a n) := by
  classical
  let t (n : ℕ) := (Finset.range n).filter (· ∈ B x)
  have hm (n i : ℕ) : i ∈ t n ↔ i < n ∧ i ∈ B x := by
    simp only [t, Finset.mem_filter, Finset.mem_range]
  have hn : ¬∀ D : ℕ → Set X, (∀ n, (D n).Finite) → (∀ n, D n ⊆ test B S (t n)) →
      ∃ K, IsCompact K ∧ (⋃ n, D n) ⊆ K := by
    intro hb
    obtain ⟨n, hn⟩ := compact_bound_of_finite_blocks hw _ hb
    exact h _ (fun i hi ↦ ((hm n i).mp hi).2) hn
  push Not at hn
  obtain ⟨D, hf, hs, hd⟩ := hn
  obtain ⟨U, hu, hx, hi⟩ := missed_infinite x (T := ⋃ n, D n)
    (fun ⟨K, hk, hK⟩ ↦ hd K hk hK)
  let e := hi.natEmbedding _
  let a : ℕ → X := fun n ↦ (e n).val
  have ha : Function.Injective a := Subtype.val_injective.comp e.injective
  have mem (n : ℕ) : ∃ m, a n ∈ D m := mem_iUnion.mp (e n).property.1
  refine ⟨U, hu, hx, a, ha, fun n ↦ ⟨?_, (e n).property.2⟩, fun i hix ↦ ?_⟩
  · obtain ⟨m, hm⟩ := mem n
    exact (hs m hm).1
  have hfin := (finite_Iic i).biUnion fun m _ ↦ hf m
  have he := (hfin.preimage ha.injOn).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at he
  filter_upwards [he] with n hn
  obtain ⟨m, hm'⟩ := mem n
  have him : i < m := lt_of_not_ge fun hle ↦ hn (mem_iUnion₂.mpr ⟨m, hle, hm'⟩)
  exact (hs m hm').2 ((hm m i).mpr ⟨him, hix⟩)

/-- With fewer than 𝔟 colours, a neighbourhood can miss an injective sequence
of positive approximations of the endpoint's colour sharing a lower label.
The points can all avoid a prescribed small family of compact sets and
realise arbitrarily late gaps for a prescribed function. -/
theorem exists_missed_approximations (hw : Wins .compact .fin .sequence X)
    (hf : CofiniteBasis F) (ht : Thinning F)
    (hm : ∀ x, B x ∈ F) (hb : ∀ A ∈ F, ∃ x, B x ⊆ A) (ho : ∀ i, IsOpen {x | i ∈ B x})
    {ι κ : Type} (K : ι → Set X) (hk : ∀ i, IsCompact (K i)) (hι : #ι < boundingNumber)
    (c : X → κ) (hκ : #κ < boundingNumber) (g : ℕ → ℕ) :
    let S := {x | (∀ i, x ∉ K i) ∧ ∀ k : ℕ, ∃ n ≥ k, Disjoint (B x) (Icc n (g n))}
    ∃ x ∈ S, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ z, B z ⊆ B x ∧
      ∃ y : ℕ → X, Function.Injective y ∧ (∀ n, y n ∈ S \ U ∧ c (y n) = c x) ∧
        (∀ n, B z ⊆ B (y n)) ∧ ∀ i ∈ B x, ∀ᶠ n in atTop, i ∈ B (y n) := by
  classical
  intro S
  let A (p : κ × Finset ℕ) := test B {y ∈ S | c y = p.1} p.2
  have bound (p : κ × Finset ℕ) : ∃ C : Set X, IsCompact C ∧
      ((∃ D, IsCompact D ∧ A p ⊆ D) → A p ⊆ C) := by
    by_cases h : ∃ D, IsCompact D ∧ A p ⊆ D
    · obtain ⟨D, hd, hsub⟩ := h
      exact ⟨D, hd, fun _ ↦ hsub⟩
    exact ⟨∅, isCompact_empty, fun h' ↦ (h h').elim⟩
  choose C hc hsub using bound
  have hcard : #(ι ⊕ κ × Finset ℕ) < boundingNumber := by
    simp only [mk_sum, mk_prod, mk_finset_of_infinite, mk_nat, lift_uzero]
    exact add_lt_of_lt aleph0_lt_boundingNumber.le hι
      (mul_lt_of_lt aleph0_lt_boundingNumber.le hκ aleph0_lt_boundingNumber)
  obtain ⟨x, hx, hgap⟩ := exists_gap_outside_of_small hf (ht.gaps hf.2) hm hb ho
    (Sum.elim K C) (Sum.rec hk hc) (by simpa only [lift_uzero] using hcard) g
  have hxs : x ∈ S := ⟨fun i ↦ hx (.inl i), hgap⟩
  obtain ⟨U, hu, hxu, a, hi, ha, hpos⟩ :=
    unbounded_approximations (B := B) (S := {y ∈ S | c y = c x}) hw x
      (fun t he hd ↦ hx (.inr (c x, t)) (hsub _ hd ⟨⟨hxs, rfl⟩, he⟩))
  obtain ⟨D, hd, hd'⟩ := ht _ (hm x) (B ∘ a) (fun n ↦ hm _) hpos
  obtain ⟨z, hz⟩ := hb _ (inter_mem (hm x) hd)
  obtain ⟨j, hj, hj'⟩ := extraction_of_frequently_atTop (frequently_atTop.mpr hd')
  exact ⟨x, hxs, U, hu, hxu, z, hz.trans inter_subset_left, a ∘ j, hi.comp hj.injective,
    fun n ↦ ⟨⟨(ha _).1.1, (ha _).2⟩, (ha _).1.2⟩,
    fun n ↦ (hz.trans inter_subset_right).trans (hj' n),
    fun i hix ↦ hj.tendsto_atTop.eventually (hpos i hix)⟩

end TopologyByExample.GapFilter
