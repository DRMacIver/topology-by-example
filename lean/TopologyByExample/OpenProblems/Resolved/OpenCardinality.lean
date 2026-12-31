/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
import TopologyByExample.Theorems.NumberOfOpenSets.Directed

/-!
# Countable powers of open-set counts under GCH

If the count increases on taking its countable power, GCH forces it to be
a strong limit. A maximal disjoint family of smaller open sets then has
dense union. Packing the products of their individual open-set counts
bounds the countable power of the size of that union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.OpenCardinality

open ShelahOpenCount

private theorem strong {κ : Cardinal.{0}} (hg : Cardinals.GCH.{0}) (hw : ℵ₀ < κ)
    (hbad : κ < κ ^ ℵ₀) : IsStrongPrelimit κ := by
  intro μ hμ
  let b := max ℵ₀ μ
  have hb : b < κ := max_lt hw hμ
  have hi : ℵ₀ ≤ b := le_max_left _ _
  refine (power_le_power_left two_ne_zero (le_max_right ℵ₀ μ)).trans_lt ?_
  have he : (2 : Cardinal) ^ b ≤ κ := by
    rw [hg b hi]
    exact Order.succ_le_of_lt hb
  refine lt_of_le_of_ne he fun h ↦ ?_
  rw [← h, ← power_mul, mul_aleph0_eq hi] at hbad
  exact lt_irrefl _ hbad

variable {X : Type} [TopologicalSpace X] [T2Space X]

private theorem lower (u : O X) : #u.val ≤ #(inside u) := by
  let f (x : u.val) : inside u :=
    ⟨⟨u.val \ {x.val}, u.property.sdiff isClosed_singleton⟩, sdiff_subset⟩
  refine mk_le_of_injective (f := f) fun x y he ↦ Subtype.ext ?_
  by_contra h
  have hx : x.val ∈ (f y).val.val := ⟨x.property, h⟩
  rw [← he] at hx
  exact hx.2 rfl

omit [T2Space X] in
private theorem upper (u : O X) : #(inside u) ≤ (2 : Cardinal) ^ #u.val := by
  let f (v : inside u) : Set u.val := Subtype.val ⁻¹' v.val.val
  rw [← mk_set]
  refine mk_le_of_injective (f := f) fun v w he ↦ Subtype.ext (Subtype.ext ?_)
  ext x
  constructor
  · intro hx
    have : (⟨x, v.property hx⟩ : u.val) ∈ f v := hx
    exact (show (⟨x, v.property hx⟩ : u.val) ∈ f w from he ▸ this)
  intro hx
  have : (⟨x, w.property hx⟩ : u.val) ∈ f w := hx
  exact (show (⟨x, w.property hx⟩ : u.val) ∈ f v from he.symm ▸ this)

private theorem small_open {κ : Cardinal.{0}} (hw : ℵ₀ < κ) (hκ : κ = openSetCount X)
    (hbad : κ < κ ^ ℵ₀) (V : Set X) (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ u : O X, u.val ⊆ V ∧ u.val.Nonempty ∧ #u.val < κ := by
  by_contra! h
  have : Infinite V := aleph0_le_mk_iff.mp (hw.le.trans (h ⟨V, hv⟩ Subset.rfl hne))
  obtain ⟨U, hi, ho, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint V
  let u (i : ℕ) : O X := ⟨Subtype.val '' U i, hv.isOpenMap_subtypeVal _ (ho i)⟩
  have hu (i : ℕ) : κ ≤ #(inside (u i)) := by
    refine (h _ ?_ ((hi i).nonempty.image _)).trans (lower (u i))
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have hp : Pairwise fun i j ↦ Disjoint (u i).val (u j).val :=
    fun _ _ h ↦ disjoint_image_of_injective Subtype.val_injective (hd h)
  apply hbad.not_ge
  calc
    κ ^ ℵ₀ = prod (fun _ : ℕ ↦ κ) := by simp
    _ ≤ _ := prod_le_prod _ _ hu
    _ ≤ openSetCount X := prod_open_le u hp
    _ = κ := hκ.symm

private theorem dense_pack {κ : Cardinal.{0}} (hw : ℵ₀ < κ) (hκ : κ = openSetCount X)
    (hbad : κ < κ ^ ℵ₀) :
    ∃ S : Set (O X), (∀ u ∈ S, #u.val < κ) ∧
      S.Pairwise (fun u v ↦ Disjoint u.val v.val) ∧ Dense (⋃ u ∈ S, u.val) := by
  let P (S : Set (O X)) := (∀ u ∈ S, #u.val < κ) ∧
    S.Pairwise (fun u v ↦ Disjoint u.val v.val)
  obtain ⟨S, hs, hmax⟩ := zorn_subset {S | P S} fun c hc hd ↦ by
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
    · rintro u ⟨A, ha, hu⟩
      exact (hc ha).1 _ hu
    rintro u ⟨A, ha, hu⟩ v ⟨B, hb, hv⟩ hne
    obtain ⟨C, hC, hA, hB⟩ := hd.directedOn _ ha _ hb
    exact (hc hC).2 (hA hu) (hB hv) hne
  refine ⟨S, hs.1, hs.2, dense_iff_inter_open.mpr ?_⟩
  intro V hv hne
  obtain ⟨u, hu, ⟨x, hx⟩, hsize⟩ := small_open hw hκ hbad V hv hne
  by_contra hempty
  have hd (v : O X) (h : v ∈ S) : Disjoint u.val v.val :=
    disjoint_left.mpr fun _ h₁ h₂ ↦ hempty ⟨_, hu h₁, mem_iUnion₂.mpr ⟨v, h, h₂⟩⟩
  have hnew : P (insert u S) := by
    constructor
    · rintro v (rfl | h)
      · exact hsize
      exact hs.1 _ h
    rintro v (rfl | h) w (rfl | k) hne
    · exact (hne rfl).elim
    · exact hd _ k
    · exact (hd _ h).symm
    exact hs.2 h k hne
  have hmem := hmax hnew (subset_insert _ _) (mem_insert _ _)
  exact disjoint_left.mp (hd _ hmem) hx hx

private theorem union_le_product (S : Set (O X)) :
    #(⋃ u ∈ S, u.val) ≤ #(∀ u : S, inside u.val) := by
  let D := ⋃ u ∈ S, u.val
  let f (x : D) (u : S) : inside u.val :=
    ⟨⟨u.val.val \ {x.val}, u.val.property.sdiff isClosed_singleton⟩, sdiff_subset⟩
  refine mk_le_of_injective (f := f) fun x y he ↦ Subtype.ext ?_
  by_contra h
  obtain ⟨u, hu, hx⟩ := mem_iUnion₂.mp x.property
  have hx' : x.val ∈ (f y ⟨u, hu⟩).val.val := ⟨hx, h⟩
  rw [← he] at hx'
  exact hx'.2 rfl

/-- TBE-OP-0254 holds under the generalized continuum hypothesis. -/
public theorem of_gch (hg : Cardinals.GCH.{0}) :
    CardinalInvariantsAndPartitions.DeGrootOpenSetCountPowerOmegaHausdorff := by
  intro X _ _ _
  apply le_antisymm _ (self_le_power _ one_le_aleph0)
  by_contra! hbad
  let κ := openSetCount X
  have hw : ℵ₀ < κ :=
    aleph0_lt_continuum.trans_le (aleph0_power_aleph0.symm.le.trans (continuum_bound X))
  have hl : IsStrongPrelimit κ := strong hg hw hbad
  obtain ⟨S, hs, hd, hdense⟩ := dense_pack (X := X) hw rfl hbad
  let A (u : S) := inside u.val
  have hn (u : S) : Nonempty (A u) := ⟨u.val, Subset.rfl⟩
  have hf (u : S) : #(A u) ^ ℵ₀ ≤ κ := by
    let μ := max ℵ₀ #u.val.val
    have hμ : μ < κ := max_lt hw (hs _ u.property)
    have hi : ℵ₀ ≤ μ := le_max_left _ _
    calc
      #(A u) ^ ℵ₀ ≤ ((2 : Cardinal) ^ μ) ^ ℵ₀ :=
        power_le_power_right ((upper _).trans (power_le_power_left two_ne_zero (le_max_right _ _)))
      _ = (2 : Cardinal) ^ μ := by rw [← power_mul, mul_aleph0_eq hi]
      _ ≤ κ := (hl hμ).le
  have hp : #(∀ u, A u) ≤ κ := by
    rw [mk_pi]
    exact prod_open_le (fun u : S ↦ u.val) fun i j h ↦
      hd i.property j.property (Subtype.coe_ne_coe.mpr h)
  have hsmall : #(⋃ u ∈ S, u.val) < κ := by
    by_contra! h
    exact hbad.not_ge ((power_le_power_right (h.trans (union_le_product S))).trans
      (ShelahProducts.pack_product_power A hw.le hn hf hp))
  have hD := (Cardinals.density_le_of_dense hdense).trans_lt (max_lt hw hsmall)
  have hx := ((Cardinals.mk_le_card X).trans
    (Cardinals.card_le_two_pow_two_pow_density X)).trans_lt (hl (hl hD))
  exact (hl hx).not_ge ((mk_set_le {U : Set X | IsOpen U}).trans_eq mk_set)

end TopologyByExample.OpenProblems.Resolved.OpenCardinality
