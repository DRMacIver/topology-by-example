/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Clopen
public import TopologyByExample.Theorems.CompactBlockers
import all TopologyByExample.Theorems.CompactBlockers

/-!
# Finite transversals in the absence of Cantor quotients of closed subsets

The blocker argument of TopologyByExample.Theorems.CompactBlockers
only needs that no closed subspace maps onto Cantor space. For the
unranked case we use the proof from CompactAntichainSize, reproduced
here to avoid importing OpenProblemTheorems for a private lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample

namespace CompactBlockers

universe u

variable {X : Type u} [TopologicalSpace X] [CompactSpace X]

/-- The left and right children at each level separate the branches
by relatively clopen sets on a common closed subspace. -/
private theorem closed_cantor_of_unranked (s : Large X) :
    ∃ F : Set X, IsClosed F ∧ ∃ f : F → ℕ → Bool, Continuous f ∧ Function.Surjective f := by
  choose child sub apart using split (X := X)
  let level : ℕ → Set (Large X) :=
    Nat.rec {s} fun _ L ↦ ⋃ t ∈ L, range (child t)
  have fin (n : ℕ) : (level n).Finite := by
    induction n with
    | zero => exact finite_singleton _
    | succ n ih => exact ih.biUnion fun _ _ ↦ finite_range _
  have agree (t : Large X) (i j : Bool) {x : X}
      (hi : x ∈ (child t i).val) (hj : x ∈ (child t j).val) : i = j := by
    cases i <;> cases j
    · rfl
    · exact (disjoint_left.mp (apart t) hi hj).elim
    · exact (disjoint_left.mp (apart t) hj hi).elim
    · rfl
  have unique (n : ℕ) {x : X} {t u : Large X} (ht : t ∈ level n) (hu : u ∈ level n)
      (hx : x ∈ t.val) (hy : x ∈ u.val) : t = u := by
    induction n generalizing t u with
    | zero => exact (mem_singleton_iff.mp ht).trans (mem_singleton_iff.mp hu).symm
    | succ n ih =>
      obtain ⟨a, ha, i, rfl⟩ := mem_iUnion₂.mp ht
      obtain ⟨b, hb, j, rfl⟩ := mem_iUnion₂.mp hu
      obtain rfl := ih ha hb (sub a i hx) (sub b j hy)
      rw [agree a i j hx hy]
  let side (n : ℕ) (b : Bool) := ⋃ t ∈ level n, (child t b).val
  have closed (n b) : IsClosed (side n b) :=
    (fin n).isClosed_biUnion fun t _ ↦ (child t b).property.1
  have dis (n : ℕ) : Disjoint (side n false) (side n true) := by
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.mp hx
    obtain ⟨u, hu, hyu⟩ := mem_iUnion₂.mp hy
    obtain rfl := unique n ht hu (sub t false hxt) (sub u true hyu)
    exact disjoint_left.mp (apart t) hxt hyu
  let F := ⋂ n, side n false ∪ side n true
  let U (n : ℕ) := (Subtype.val : F → X) ⁻¹' side n true
  have clopen (n) : IsClopen (U n) := by
    have eq : U n = ((Subtype.val : F → X) ⁻¹' side n false)ᶜ := by
      ext x
      exact ⟨fun hx hy ↦ disjoint_left.mp (dis n) hy hx,
        fun hx ↦ (mem_iInter.mp x.property n).resolve_left hx⟩
    exact ⟨(closed n true).preimage continuous_subtypeVal,
      eq.symm ▸ ((closed n false).preimage continuous_subtypeVal).isOpen_compl⟩
  let f (x : F) (i : ℕ) := (U i).boolIndicator x
  refine ⟨F, isClosed_iInter fun n ↦ (closed n false).union (closed n true), f,
    continuous_pi fun n ↦ (continuous_boolIndicator_iff_isClopen _).mpr (clopen n), ?_⟩
  intro a
  let path : ℕ → Large X := Nat.rec s fun n t ↦ child t (a n)
  have mem (n : ℕ) : path n ∈ level n := by
    induction n with
    | zero => exact mem_singleton _
    | succ n ih => exact mem_iUnion₂.mpr ⟨path n, ih, a n, rfl⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (path n).val) (fun n ↦ sub (path n) (a n))
    (fun n ↦ unranked_nonempty (path n).property.2) s.property.1.isCompact
    (fun n ↦ (path n).property.1)
  have hit (n : ℕ) : x ∈ side n (a n) :=
    mem_iUnion₂.mpr ⟨path n, mem n, mem_iInter.mp hx (n + 1)⟩
  have hxF : x ∈ F := mem_iInter.mpr fun n ↦ by
    cases h : a n with
    | false => exact .inl (h ▸ hit n)
    | true => exact .inr (h ▸ hit n)
  refine ⟨⟨x, hxF⟩, funext fun n ↦ ?_⟩
  rw [Bool.eq_iff_iff]
  refine ((U n).mem_iff_boolIndicator ⟨x, hxF⟩).symm.trans ?_
  change x ∈ side n true ↔ a n = true
  refine ⟨fun ht ↦ ?_, fun h ↦ h ▸ hit n⟩
  exact (Bool.eq_false_or_eq_true (a n)).resolve_right
    fun h ↦ disjoint_left.mp (dis n) (h ▸ hit n) ht

private theorem finite_hit {Y : Type*}
    (hn : ∀ D : Set X, IsClosed D → ∀ f : D → ℕ → Bool, Continuous f → ¬Function.Surjective f)
    (F : Y → Set X) (hclosed : ∀ y, IsClosed (F y))
    (hseq : ∀ s : ℕ → Y, ∃ x, ∃ᶠ n in atTop, x ∈ F (s n)) :
    ∃ T : Set X, T.Finite ∧ ∀ y, ∃ x ∈ T, x ∈ F y := by
  by_contra! h
  have allrank (s : Set X) : Ranked s := by
    by_contra he
    obtain ⟨t, ht, -, -, -, hm⟩ := avoid_finite he finite_empty
    obtain ⟨D, hd, f, hf, hs⟩ := closed_cantor_of_unranked ⟨t, ht, hm⟩
    exact hn D hd f hf hs
  choose B hfin hstep using fun s : Set X ↦ exists_blocker (allrank s)
  let Family := {C : Set (Set X) // C.Finite}
  have miss (C : Family) : ∃ y, ∀ s ∈ C.val, Disjoint (F y) (B s) := by
    obtain ⟨y, hy⟩ := h _ (C.property.biUnion fun s _ ↦ hfin s)
    exact ⟨y, fun s hs ↦ disjoint_left.mpr fun x hx hxs ↦
      hy x (mem_biUnion hs hxs) hx⟩
  choose pick hpick using miss
  let next (C : Family) : Family :=
    ⟨C.val ∪ (fun s ↦ s ∩ F (pick C)) '' C.val,
      C.property.union (C.property.image _)⟩
  let hist : ℕ → Family := Nat.rec ⟨{univ}, finite_singleton _⟩ fun _ C ↦ next C
  have hmono : Monotone fun n ↦ (hist n).val :=
    monotone_nat_of_le_succ fun _ ↦ subset_union_left
  obtain ⟨x, hx⟩ := hseq fun n ↦ pick (hist n)
  let R := {α : Ordinal.{u} | ∃ n, ∃ s ∈ (hist n).val, IsClosed s ∧ x ∈ s ∧ rank s = α}
  have hne : R.Nonempty :=
    ⟨rank (univ : Set X), 0, univ, rfl, isClosed_univ, mem_univ x, rfl⟩
  obtain ⟨n, s, hs, hsc, hxs, hr⟩ := csInf_mem hne
  obtain ⟨j, hj, hxj⟩ := frequently_atTop.mp hx n
  have hsj : s ∈ (hist j).val := hmono hj hs
  have ht : s ∩ F (pick (hist j)) ∈ (hist (j + 1)).val :=
    Or.inr ⟨s, hsj, rfl⟩
  have htc := hsc.inter (hclosed (pick (hist j)))
  have htx : x ∈ s ∩ F (pick (hist j)) := ⟨hxs, hxj⟩
  have hlt := (hstep s _ htc ⟨x, htx⟩ inter_subset_left
    ((hpick _ s hsj).mono_left inter_subset_right)).2
  exact (hlt.trans_eq hr).not_ge (csInf_le' (s := R) ⟨j + 1, _, ht, htc, htx, rfl⟩)

end CompactBlockers

/-- If every sequence of members of a closed family visits some point of K
infinitely often, either a finite subset of K meets them all, or a closed
subset of K maps onto Cantor space. -/
theorem compact_transversal_or_cantor {X Y : Type*} [TopologicalSpace X] {K : Set X}
    (hK : IsCompact K)
    (F : Y → Set X) (hclosed : ∀ y, IsClosed (F y))
    (hseq : ∀ s : ℕ → Y, ∃ x ∈ K, ∃ᶠ n in atTop, x ∈ F (s n)) :
    (∃ T : Set X, T.Finite ∧ T ⊆ K ∧ ∀ y, ∃ x ∈ T, x ∈ F y) ∨
      ∃ D : Set K, IsClosed D ∧ ∃ f : D → ℕ → Bool, Continuous f ∧ Function.Surjective f := by
  apply or_iff_not_imp_right.mpr
  intro hn
  push Not at hn
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  obtain ⟨T, ht, hhit⟩ := CompactBlockers.finite_hit hn
    (fun y ↦ Subtype.val ⁻¹' F y) (fun y ↦ (hclosed y).preimage continuous_subtypeVal)
    (fun s ↦ by
      obtain ⟨x, hx, hxs⟩ := hseq s
      exact ⟨⟨x, hx⟩, hxs⟩)
  refine ⟨Subtype.val '' T, ht.image _, ?_, fun y ↦ ?_⟩
  · rintro _ ⟨x, -, rfl⟩
    exact x.property
  · obtain ⟨x, hx, hxy⟩ := hhit y
    exact ⟨x.val, mem_image_of_mem _ hx, hxy⟩

end TopologyByExample
