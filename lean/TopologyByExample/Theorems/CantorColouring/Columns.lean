/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorColouring.Matrix
public import TopologyByExample.Theorems.CantorColouring.Cuts

/-!
# Capturing limits from countably many columns

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CantorColouring

open Set Filter Topology TopologicalSpace Cardinal
open Order

variable {X L : Type} [TopologicalSpace X] [LinearOrder L] {μ : Cardinal.{0}}

/-- A bound on the ranks of all sequential limits from each column associated
with a given small set of indices. -/
def Controls (μ : Cardinal) (r : X → L) (E : L → ℕ → Set X) (F : Set L → L) : Prop :=
  ∀ V : Set L, #V < μ → ∀ n, ∀ D ⊆ ⋃ j ∈ V, E j n, ∀ x ∈ seqClosure D, r x ≤ F V

theorem exists_control [T2Space X] (r : X → Idx (succ μ)) (hm : ℵ₀ ≤ μ)
    (hp : ∀ ν < μ, ν ^ ℵ₀ ≤ μ) (E : Idx (succ μ) → ℕ → Set X)
    (hb : ∀ n, ∃ κ < μ, ∀ i, #(E i n) ≤ κ) :
    ∃ F, Controls μ r E F := by
  have hc := cof_next hm
  have hn : ℵ₀ < Order.cof (Idx (succ μ)) := (hm.trans_lt (lt_succ _)).trans_eq hc.symm
  have hg (V : Set (Idx (succ μ))) (n : ℕ) :
      ∃ i, #V < μ → ∀ x ∈ seqClosure (⋃ j ∈ V, E j n), r x < i := by
    by_cases hv : #V < μ
    · let P := ⋃ j ∈ V, E j n
      have h := (mk_seq P).trans (hp _ (mk_columns hm E hb V hv n))
      obtain ⟨i, hi⟩ := above (h.trans_lt ((lt_succ _).trans_eq hc.symm))
        (fun x : seqClosure P ↦ r x.val)
      exact ⟨i, fun _ x hx ↦ hi ⟨x, hx⟩⟩
    have : Nonempty (Idx (succ μ)) := mk_ne_zero_iff.mp (by rw [mk_idx]; exact
      (aleph0_pos.trans_le hm |>.trans (lt_succ _)).ne')
    exact ⟨Classical.arbitrary _, fun h ↦ (hv h).elim⟩
  choose g hg using hg
  choose F hF using fun V ↦ above (mk_nat.trans_lt hn) (g V)
  refine ⟨F, fun V hv n D hd x hx ↦ ?_⟩
  obtain ⟨s, hs, ht⟩ := hx
  exact ((hg V n hv x ⟨s, fun k ↦ hd (hs k), ht⟩).trans (hF V n)).le

theorem of_approached {a : L} {F : Set L → L} (hm : ℵ₀ ≤ μ)
    (h : Approached μ F a) (hc : ∀ b < a, F {b} < a)
    {r : X → L} {E : L → ℕ → Set X} (he : ∀ x i, r x ≤ i → ∃ n, x ∈ E i n)
    (hb : Controls μ r E F) : GoodCut r a := by
  intro U hs hu
  obtain ⟨S, ha, hd⟩ := h
  have hp (x) (hx : x ∈ U) : ∃ j : S, ∃ n, x ∈ E j n := by
    obtain ⟨j, hj, hi⟩ := ha.2 _ (hs _ hx)
    exact ⟨⟨j, hj⟩, he _ _ hi⟩
  rcases hd with hd | hd
  · have : Countable S := hd.to_subtype
    obtain ⟨⟨j, n⟩, hn⟩ := uncountable_piece (fun p : S × ℕ ↦ E p.1 p.2) hu
      (fun x hx ↦ by
        obtain ⟨j, n, h⟩ := hp x hx
        exact ⟨(j, n), h⟩)
    have hj : #({j.val} : Set L) < μ := (mk_singleton _).trans_lt (one_lt_aleph0.trans_le hm)
    refine ⟨_, inter_subset_left, hn, fun D h _ ↦ ⟨_, hc _ (ha.1 j.property),
      hb _ hj n D ?_⟩⟩
    exact fun x hx ↦ mem_iUnion₂.mpr ⟨_, mem_singleton _, (h hx).2⟩
  · obtain ⟨n, hn⟩ := uncountable_piece (fun n ↦ ⋃ j ∈ S, E j n) hu (fun x hx ↦ by
      obtain ⟨j, n, h⟩ := hp x hx
      exact ⟨n, mem_iUnion₂.mpr ⟨_, j.property, h⟩⟩)
    refine ⟨_, inter_subset_left, hn, fun D h hc ↦ ?_⟩
    have : Countable D := hc.to_subtype
    choose j hj hjx using fun x : D ↦ mem_iUnion₂.mp (h x.property).2
    obtain ⟨V, hv, hm, hf⟩ := hd (range j) (range_subset_iff.mpr hj) (countable_range _)
    refine ⟨_, hf, hb V hm n D ?_⟩
    exact fun x hx ↦ mem_iUnion₂.mpr ⟨_, hv (mem_range_self (⟨x, hx⟩ : D)), hjx ⟨x, hx⟩⟩

end TopologyByExample.CantorColouring
