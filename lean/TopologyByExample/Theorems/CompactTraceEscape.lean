/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Escaping compact sets along a tree

At every node, label the outgoing edges by a sequence visiting each compact
set only finitely often. In a compactly coherent k-Menger space some branch
has labels escaping every common compact bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] [CompactlyCoherentSpace X]

private theorem finite_visits_open {f : ℕ → X}
    (hf : ∀ K : Set X, IsCompact K → {i | f i ∈ K}.Finite) {K : Set X} (hk : IsCompact K) :
    ∃ V : Set X, IsOpen V ∧ K ⊆ V ∧ ∃ b : ℕ, ∀ i, f i ∈ V → i ≤ b := by
  obtain ⟨b, hb⟩ := (hf _ (IsCompact.saturation hk)).bddAbove
  let D := ⋃ i ∈ Ioi b, closure ({f i} : Set X)
  have hd : IsClosed D := by
    refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun C hc ↦ ?_
    let T := {i | f i ∈ saturation C} ∩ Ioi b
    have ht : T.Finite := (hf _ (IsCompact.saturation hc)).inter_of_left _
    have heq : (Subtype.val : C → X) ⁻¹' D =
        Subtype.val ⁻¹' (⋃ i ∈ T, closure ({f i} : Set X)) := by
      ext x
      constructor
      · intro h
        obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (show x.val ∈ D from h)
        exact mem_iUnion₂.mpr ⟨i, ⟨mem_saturation_iff.mpr ⟨x, x.property, hx⟩, hi⟩, hx⟩
      · intro h
        obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp
          (show x.val ∈ ⋃ i ∈ T, closure ({f i} : Set X) from h)
        exact mem_iUnion₂.mpr ⟨i, hi.2, hx⟩
    rw [heq]
    exact (ht.isClosed_biUnion fun _ _ ↦ isClosed_closure).preimage continuous_subtypeVal
  refine ⟨Dᶜ, hd.isOpen_compl, ?_, b, ?_⟩
  · intro x hx h
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (show x ∈ D from h)
    exact (not_lt_of_ge (hb (mem_saturation_iff.mpr ⟨x, hx, hxi⟩))) hi
  · intro i hi
    exact le_of_not_gt fun h ↦ hi (mem_iUnion₂.mpr ⟨i, h, subset_closure rfl⟩)

private theorem branch_digit_bound (x : List ℕ → ℕ → X)
    (hx : ∀ s (K : Set X), IsCompact K → {i | x s i ∈ K}.Finite)
    {K : Set X} (hk : IsCompact K) (s : List ℕ) (n : ℕ) :
    ∃ V : Set X, IsOpen V ∧ K ⊆ V ∧ ∃ b : ℕ, ∀ p : ℕ → ℕ,
      (∀ i, x (s ++ (List.range i).map p) (p i) ∈ V) → p n ≤ b := by
  induction n generalizing s with
  | zero =>
    obtain ⟨V, ho, hv, b, hb⟩ := finite_visits_open (hx s) hk
    refine ⟨V, ho, hv, b, fun p hp ↦ hb (p 0) ?_⟩
    simpa only [List.range_zero, List.map_nil, List.append_nil] using hp 0
  | succ n ih =>
    obtain ⟨V, ho, hv, b, hb⟩ := finite_visits_open (hx s) hk
    choose U hu hs a ha using fun i : ℕ ↦ ih (s ++ [i])
    obtain ⟨c, hc⟩ := ((finite_Iic b).image a).bddAbove
    refine ⟨V ∩ ⋂ i ∈ Iic b, U i, ho.inter ((finite_Iic b).isOpen_biInter fun i _ ↦ hu i),
      subset_inter hv (subset_iInter₂ fun i _ ↦ hs i), c, ?_⟩
    intro p hp
    have h0 : p 0 ∈ Iic b := hb _ (by
      simpa only [List.range_zero, List.map_nil, List.append_nil] using (hp 0).1)
    refine le_trans (ha (p 0) (p ∘ Nat.succ) ?_) (hc (mem_image_of_mem a h0))
    intro i
    have h := mem_iInter₂.mp (hp (i + 1)).2 (p 0) h0
    simpa only [List.range_succ_eq_map, List.map_cons, List.map_map, List.append_assoc,
      List.cons_append, List.nil_append, Function.comp_apply] using h

/-- For each finite string let its successors be labelled by a sequence meeting each
compact set only finitely often. Some infinite path has labels in no single compact set. -/
theorem exists_escaping_path (h : Wins .compact .fin .sequence X)
    (x : List ℕ → ℕ → X) (hx : ∀ s (K : Set X), IsCompact K → {i | x s i ∈ K}.Finite) :
    ∃ p : ℕ → ℕ, ¬ ∃ K : Set X, IsCompact K ∧ ∀ n : ℕ, x ((List.range n).map p) (p n) ∈ K := by
  classical
  let U (n : ℕ) := {V : Set X | IsOpen V ∧ ∃ b : ℕ, ∀ p : ℕ → ℕ,
    (∀ i, x ((List.range i).map p) (p i) ∈ V) → p n ≤ b}
  have legal (n : ℕ) : Legal .compact (U n) := by
    have covers : Covers .compact (U n) := by
      intro K hk
      obtain ⟨V, ho, hv, b, hb⟩ := branch_digit_bound x hx hk [] n
      exact ⟨V, ⟨ho, b, hb⟩, hv⟩
    obtain ⟨V, hv, -⟩ := covers _ isCompact_empty
    refine ⟨⟨V, hv⟩, fun _ hV ↦ hV.1, ?_, covers⟩
    rintro _ ⟨-, b, hb⟩
    exact Nat.not_succ_le_self b (hb (fun _ ↦ b + 1) fun _ ↦ mem_univ _)
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hr, hc⟩ := hw U legal
  have escape (n : ℕ) : ∃ d : ℕ, ∀ V ∈ F U n, ∀ p : ℕ → ℕ,
      (∀ i, x ((List.range i).map p) (p i) ∈ V) → p n < d := by
    have := (show (F U n).Finite from (hr n).2).to_subtype
    choose b hb using fun V : F U n ↦ ((hr n).1 V.property).2
    obtain ⟨c, hbound⟩ := (finite_range b).bddAbove
    exact ⟨c + 1, fun V hv p hp ↦ Nat.lt_succ_of_le
      ((hb ⟨V, hv⟩ p hp).trans (hbound (mem_range_self _)))⟩
  choose p hp using escape
  refine ⟨p, ?_⟩
  rintro ⟨K, hk, hs⟩
  obtain ⟨V, hv, hsub⟩ := hc K hk
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact lt_irrefl _ (hp n V hn p fun i ↦ hsub (hs i))

end TopologyByExample.CoverGames
