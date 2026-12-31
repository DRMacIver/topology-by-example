/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.SouslinPair.Diamond
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The two halves of a binary sequence

A binary sequence of length `2·α` yields one of length `α` by taking the odd digits.
Doubling fixes limit ordinals, so that this projection preserves each limit height.
We record the formula for the projection and how it interacts with extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}

private theorem eq_subs (h : x ⊆ y) (g : y ⊆ x) : x = y :=
  ZFSet.ext fun _ ↦ ⟨fun hp ↦ h hp, fun hp ↦ g hp⟩

/-- The countable ordinals are closed under successors. -/
theorem succ_mem (hα : α ∈ aleph1In M) : insert α α ∈ aleph1In M :=
  isLimitOrdinal_aleph1In.2.2 _ hα

/-- The empty ordinal is countable. -/
theorem zero_mem : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero

/-- A countable ordinal either is closed under successors or is a successor. -/
theorem closed_or_succ (hα : α ∈ aleph1In M) :
    (∀ β ∈ α, insert β β ∈ α) ∨ ∃ β ∈ α, insert β β = α := by
  by_cases h : ∀ β ∈ α, insert β β ∈ α
  · exact .inl h
  push Not at h
  obtain ⟨β, hβ, h⟩ := h
  exact .inr ⟨β, hβ, eq_succ_of_notMem (isOrdinal_aleph1In.mem hα) hβ h⟩

/-- Doubling never shortens an ordinal. -/
theorem subset_double (hα : α ∈ aleph1In M) : α ⊆ double M α := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    intro β hβ
    have ho := isOrdinal_aleph1In (M := M)
    have hd := double_lt hα hβ
    have hb := ih β hβ (ho.isTransitive.mem_trans hβ hα)
    rcases (ho.mem (ho.isTransitive.mem_trans hβ hα)).mem_trichotomous
        (ho.mem (double_mem (ho.isTransitive.mem_trans hβ hα))) with h | h | h
    · exact (ho.mem (double_mem hα)).isTransitive.mem_trans h hd
    · exact h.symm ▸ hd
    exact (ZFSet.mem_irrefl _ (hb h)).elim

/-- Doubling preserves the segment below each limit. -/
theorem double_below (hδ : δ ∈ aleph1In M) (hl : IsLimitOrdinal δ) (hα : α ∈ δ) :
    double M α ∈ δ := by
  have ho := isOrdinal_aleph1In (M := M)
  induction α using ZFSet.inductionOn generalizing δ with
  | _ α ih =>
    have ha := ho.isTransitive.mem_trans hα hδ
    rcases closed_or_succ ha with hc | ⟨β, hβ, rfl⟩
    · have hs : double M α ⊆ α := by
        intro z hz
        obtain ⟨β, hβ, rfl | rfl⟩ := double_cases ha hz
        · exact ih β hβ ha ⟨ho.mem ha, fun he ↦ ZFSet.notMem_empty _ (he ▸ hβ), hc⟩ hβ
        exact hc _ (ih β hβ ha ⟨ho.mem ha, fun he ↦ ZFSet.notMem_empty _ (he ▸ hβ), hc⟩ hβ)
      rwa [eq_subs hs (subset_double ha)]
    rw [double_succ (ho.isTransitive.mem_trans hβ ha)]
    exact hl.2.2 _ (hl.2.2 _ (ih β hβ hδ hl (hl.1.isTransitive.mem_trans hβ hα)))

/-- Doubling fixes an ordinal closed under successors. -/
theorem double_eq (hα : α ∈ aleph1In M) (hc : ∀ β ∈ α, insert β β ∈ α) :
    double M α = α := by
  refine eq_subs (fun z hz ↦ ?_) (subset_double hα)
  obtain ⟨β, hβ, h⟩ := double_cases hα hz
  have hd := double_below hα
    ⟨isOrdinal_aleph1In.mem hα, fun he ↦ ZFSet.notMem_empty _ (he ▸ hβ), hc⟩ hβ
  rcases h with rfl | rfl
  · exact hd
  exact hc _ hd

/-- The odd positions. -/
@[expose] def odd (M : Set ZFSet.{u}) [TransitiveModel M] (α : ZFSet.{u}) : ZFSet.{u} :=
  insert (double M α) (double M α)

/-- The sequence `x` is the full half of `y` selected by `h`. -/
@[expose] def Half (M : Set ZFSet.{u}) [TransitiveModel M] (h : ZFSet.{u} → ZFSet.{u})
    (x y : ZFSet.{u}) : Prop :=
  ∃ α ∈ aleph1In M, Bin α x ∧ Bin (double M α) y ∧ Proj h x y

/-- The sequence `x` is the odd half of `y`. -/
abbrev Reads (M : Set ZFSet.{u}) [TransitiveModel M] (x y : ZFSet.{u}) :=
  Half M (odd M) x y

/-- Binary sequences of variable length are definable. -/
theorem definable_bin : Definable2 M Bin := bin_def 0 1

/-- Taking a full half is definable. -/
theorem definable_half {h} (H : Track M h) : Definable2 M (Half M h) := by
  have hd := doubleGraph_mem (M := M)
  have h1 := aleph1In_mem (M := M)
  have hb := definable_bin (M := M)
  have hL := lies_def H
  have hd' : Definable2 M fun x y ↦ Lies M h x y ∧ ∃ α ∈ aleph1In M, ∃ β ∈ aleph1In M,
      ZFSet.pair α β ∈ doubleGraph M ∧ Bin α x ∧ Bin β y := by zfdef [hL, hb]
  apply hd'.of_iff
  intro ρ _
  constructor
  · rintro ⟨⟨_, -, _, -, -, -, -, hp⟩, α, hα, β, -, he, hx, hy⟩
    exact ⟨α, hα, hx, (mem_doubleGraph hα).mp he ▸ hy, hp⟩
  rintro ⟨α, hα, hx, hy, hp⟩
  exact ⟨⟨α, hα, α, hα, subset_rfl, hy, hx, hp⟩, α, hα, _, double_mem hα,
    (mem_doubleGraph hα).mpr rfl, hx, hy⟩

/-- The odd-half relation is definable. -/
theorem definable_reads : Definable2 M (Reads M) := definable_half track_odd

/-- Projection respects extension. -/
theorem Half.mono {h} (hx : Half M h x y) (ht : Half M h t s) (hys : y ⊆ s) : x ⊆ t := by
  obtain ⟨α, hα, hb, hy, hp⟩ := hx
  obtain ⟨β, hβ, ht, hs, hq⟩ := ht
  exact proj_subset hb ht hs (subset_of_double_subset hβ hα (hy.dom_subset hs hys)) hp hq hys

/-- A node determines its half uniquely. -/
theorem Half.unique {h} (hx : Half M h x y) (ht : Half M h t y) : x = t :=
  eq_subs (hx.mono ht subset_rfl) (ht.mono hx subset_rfl)

/-- Binary sequences of equal length related by inclusion coincide. -/
theorem eq_of_sub (hx : Bin α x) (hy : Bin α y) (h : x ⊆ y) : x = y :=
  (restrictBin_of_subset hx hy h).symm.trans (restrictBin_eq_self hy)

/-- Sequences below a common upper bound are comparable in order of their lengths. -/
theorem sub_of_common (hx : Bin α x) (hy : Bin β y) (hz : Bin γ z) (h : α ⊆ β)
    (hxz : x ⊆ z) (hyz : y ⊆ z) : x ⊆ y := by
  intro p hp
  obtain ⟨ξ, hξ, b, -, rfl⟩ := hx.cases hp
  exact hy.mem_of_subset hz hyz (h hξ) (hxz hp)

end TopologyByExample.Forcing.SelfTree
