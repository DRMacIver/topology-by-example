/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PSpaceCovers
import all TopologyByExample.Theorems.PSpaceCovers
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.RetractGames
import TopologyByExample.Theorems.TargetSumsTransfers

/-!
# Cover selection in products with a Lindelöf P-space

Let `Y` be a Lindelöf P-space. The ω- and compact-cover versions of the Menger, Rothberger and
countable subcover properties pass from `X` to `X × Y` and to `X ⊕ Y`. For a finite set `T` in `Y`
the open sets of `X` which form a box in the cover with some neighbourhood of `T` are again a cover.
A selection from these covers uses countably many neighbourhoods of `T`, whose intersection is open,
and countably many such intersections capture all finite and all compact subsets of `Y`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PSpace

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind} {r : Size}

/-- The open sets of the first factor which, with some neighbourhood of `T`, form a box in `U`. -/
private def slice (U : Set (Set (X × Y))) (T : Set Y) : Set (Set X) :=
  {v | IsOpen v ∧ ∃ u ∈ U, ∃ W, IsOpen W ∧ T ⊆ W ∧ v ×ˢ W ⊆ u}

private theorem isCompact_of_target {s : Set X} (hs : k.target s) : IsCompact s := by
  cases k with
  | point => obtain ⟨x, rfl⟩ := hs; exact isCompact_singleton
  | omega => exact Set.Finite.isCompact hs
  | compact => exact hs

private theorem target_prod (hk : k ≠ .point) {s : Set X} (hs : k.target s) {T : Set Y}
    (hT : T.Finite) : k.target (s ×ˢ T) := by
  cases k with
  | point => exact (hk rfl).elim
  | omega => exact Set.Finite.prod hs hT
  | compact => exact IsCompact.prod hs hT.isCompact

private theorem target_empty (hk : k ≠ .point) : k.target (∅ : Set X) := by
  cases k with
  | point => exact (hk rfl).elim
  | omega => exact finite_empty
  | compact => exact isCompact_empty

private theorem legal_slice (hk : k ≠ .point) {U : Set (Set (X × Y))} (hU : Legal k U) {T : Set Y}
    (hT : T.Finite) (hu : univ ∉ slice U T) : Legal k (slice U T) := by
  have hcov : Covers k (slice U T) := fun s hs ↦ by
    obtain ⟨u, hu, hsu⟩ := hU.2.2.2 _ (target_prod hk hs hT)
    obtain ⟨V, W, hV, hW, hsV, hTW, hVW⟩ :=
      generalized_tube_lemma (isCompact_of_target hs) hT.isCompact (hU.2.1 u hu) hsu
    exact ⟨V, ⟨hV, u, hu, W, hW, hTW, hVW⟩, hsV⟩
  obtain ⟨v, hv, -⟩ := hcov _ (target_empty hk)
  exact ⟨⟨v, hv⟩, fun _ h ↦ h.1, fun _ ↦ hu, hcov⟩

/-- Countably many neighbourhoods of finite sets capture all finite and all compact sets. -/
private theorem thin [PSpace Y] [LindelofSpace Y] (hk : k ≠ .point)
    {W : {T : Set Y // T.Finite} → Set Y}
    (ho : ∀ T, IsOpen (W T)) (hW : ∀ T, T.val ⊆ W T) :
    ∃ e : ℕ → {T : Set Y // T.Finite}, ∀ s : Set Y, k.target s → ∃ j, s ⊆ W (e j) := by
  obtain ⟨J, hc, hcov⟩ := (omegaLindelof (X := Y)).thin_omega W ho
    fun s h ↦ ⟨⟨s, h⟩, hW ⟨s, h⟩⟩
  obtain ⟨j, hj, -⟩ := hcov ∅ finite_empty
  obtain ⟨e, rfl⟩ := hc.exists_eq_range ⟨j, hj⟩
  have hω : Covers .omega (range fun j ↦ W (e j)) := fun s h ↦ by
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hcov s h
    exact ⟨_, mem_range_self n, hs⟩
  have h : Covers k (range fun j ↦ W (e j)) := by
    cases k with
    | point => exact (hk rfl).elim
    | omega => exact hω
    | compact => exact coverCompact (countable_range _) (forall_mem_range.mpr fun j ↦ ho _) hω
  refine ⟨e, fun s hs ↦ ?_⟩
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := h s hs
  exact ⟨j, hj⟩

private theorem allows_image {α β : Type*} {s : Set α} (h : r.allows s) (f : α → β) :
    r.allows (f '' s) := by
  cases r with
  | one => obtain ⟨a, rfl⟩ := h; exact ⟨f a, image_singleton⟩
  | fin => exact Set.Finite.image f h

private theorem allows_singleton {α : Type*} (a : α) : r.allows ({a} : Set α) := by
  cases r with
  | one => exact ⟨a, rfl⟩
  | fin => exact finite_singleton a

private theorem allows_countable {α : Type*} {s : Set α} (h : r.allows s) : s.Countable := by
  cases r with
  | one => obtain ⟨a, rfl⟩ := h; exact countable_singleton a
  | fin => exact Set.Finite.countable h

/-- A selection from a sequence of covers which works on a strip over a neighbourhood of `T`. -/
private theorem strip [PSpace Y] (hk : k ≠ .point) (h : Wins k r .sequence X)
    {U : ℕ → Set (Set (X × Y))} (hU : ∀ n, Legal k (U n)) {T : Set Y} (hT : T.Finite) :
    ∃ W, IsOpen W ∧ T ⊆ W ∧ ∃ G : ℕ → Set (Set (X × Y)), (∀ n, G n ⊆ U n ∧ r.allows (G n)) ∧
      ∀ s : Set X, k.target s → ∃ n, ∃ u ∈ G n, s ×ˢ W ⊆ u := by
  classical
  by_cases hu : ∃ n, univ ∈ slice (U n) T
  · obtain ⟨n, -, u, hu, W, hW, hTW, hsub⟩ := hu
    choose d hd using fun n ↦ (hU n).1
    refine ⟨W, hW, hTW, fun m ↦ {if m = n then u else d m}, fun m ↦ ⟨?_, allows_singleton _⟩,
      fun s _ ↦ ⟨n, u, by simp, (prod_mono_left (subset_univ s)).trans hsub⟩⟩
    dsimp only
    split_ifs with hm
    · exact singleton_subset_iff.mpr (hm ▸ hu)
    · exact singleton_subset_iff.mpr (hd m)
  obtain ⟨F, -, hF⟩ := h.out
  obtain ⟨hF, hcov⟩ := hF (fun n ↦ slice (U n) T)
    fun n ↦ legal_slice hk (hU n) hT fun h ↦ hu ⟨n, h⟩
  let S (n : ℕ) := F (fun n ↦ slice (U n) T) n
  choose! g hg W hW hTW hsub using fun n v (hv : v ∈ S n) ↦ ((hF n).1 hv).2
  have hc (n : ℕ) : Countable (S n) := (allows_countable (hF n).2).to_subtype
  refine ⟨⋂ q : Σ n, S n, W q.1 q.2, PSpace.isOpen_iInter _ fun q ↦ hW _ _ q.2.property,
    subset_iInter fun q ↦ hTW _ _ q.2.property, fun n ↦ g n '' S n,
    fun n ↦ ⟨image_subset_iff.mpr fun v hv ↦ hg n v hv, allows_image (hF n).2 _⟩, fun s hs ↦ ?_⟩
  obtain ⟨v, hv, hsv⟩ := hcov s hs
  obtain ⟨n, hv⟩ := mem_iUnion.mp hv
  exact ⟨n, _, mem_image_of_mem _ hv, (prod_mono hsv
    (iInter_subset (fun q : Σ n, S n ↦ W q.1 q.2) ⟨n, v, hv⟩)).trans (hsub n v hv)⟩

/-- A Lindelöf P-space factor preserves selection for finite and for compact sets. -/
theorem wins_prod [PSpace Y] [LindelofSpace Y] (hk : k ≠ .point) (h : Wins k r .sequence X) :
    Wins k r .sequence (X × Y) := by
  classical
  have select (U : ℕ → Set (Set (X × Y))) (hU : ∀ n, Legal k (U n)) :
      ∃ G : ℕ → Set (Set (X × Y)), (∀ n, G n ⊆ U n ∧ r.allows (G n)) ∧ Covers k (⋃ n, G n) := by
    have hstrip (T : {T : Set Y // T.Finite}) (j : ℕ) :=
      strip hk h (fun i ↦ hU (Nat.pair j i)) T.property
    choose W hW hTW G hG hcov using hstrip
    have hW' (T) : IsOpen (⋂ j, W T j) := PSpace.isOpen_iInter _ fun j ↦ hW T j
    obtain ⟨e, he⟩ := thin hk hW' fun T ↦ subset_iInter fun j ↦ hTW T j
    refine ⟨fun n ↦ G (e n.unpair.1) n.unpair.1 n.unpair.2, fun n ↦ ?_, fun s hs ↦ ?_⟩
    · simpa only [Nat.pair_unpair] using hG (e n.unpair.1) n.unpair.1 n.unpair.2
    obtain ⟨j, hj⟩ := he _ (Kind.target_image continuous_snd hs)
    obtain ⟨i, u, hu, hsub⟩ := hcov (e j) j _ (Kind.target_image continuous_fst hs)
    refine ⟨u, mem_iUnion.mpr ⟨Nat.pair j i, by simpa only [Nat.unpair_pair] using hu⟩,
      fun p hp ↦ hsub ⟨mem_image_of_mem _ hp, ?_⟩⟩
    exact mem_iInter.mp (hj (mem_image_of_mem _ hp)) j
  refine ⟨fun U n ↦ if hU : ∀ n, Legal k (U n) then (select U hU).choose n else ∅,
    fun U V n hUV ↦ ?_, fun U hU ↦ ?_⟩
  · rw [funext fun i ↦ hUV i trivial]
  · simpa only [dite_eq_left hU] using (select U hU).choose_spec

/-- A Lindelöf P-space factor preserves countable subcovers for finite and for compact sets. -/
theorem countableSubcover_prod [PSpace Y] [LindelofSpace Y] (hk : k ≠ .point)
    (h : CountableSubcover k X) : CountableSubcover k (X × Y) := by
  classical
  refine ⟨fun U hU ↦ ?_⟩
  have hstrip (T : {T : Set Y // T.Finite}) : ∃ W, IsOpen W ∧ T.val ⊆ W ∧ ∃ G ⊆ U, G.Countable ∧
      ∀ s : Set X, k.target s → ∃ u ∈ G, s ×ˢ W ⊆ u := by
    by_cases hu : univ ∈ slice U T.val
    · obtain ⟨-, u, hu, W, hW, hTW, hsub⟩ := hu
      exact ⟨W, hW, hTW, {u}, singleton_subset_iff.mpr hu, countable_singleton u,
        fun s _ ↦ ⟨u, rfl, (prod_mono_left (subset_univ s)).trans hsub⟩⟩
    obtain ⟨S, hS, hc, hcov⟩ := h.out _ (legal_slice hk hU T.property hu)
    choose! g hg W hW hTW hsub using fun v (hv : v ∈ S) ↦ (hS hv).2
    have := hc.to_subtype
    refine ⟨⋂ v : S, W v, PSpace.isOpen_iInter _ fun v ↦ hW _ v.property,
      subset_iInter fun v ↦ hTW _ v.property, g '' S,
      image_subset_iff.mpr fun v hv ↦ hg v hv, hc.image g, fun s hs ↦ ?_⟩
    obtain ⟨v, hv, hsv⟩ := hcov s hs
    exact ⟨_, mem_image_of_mem _ hv,
      (prod_mono hsv (iInter_subset (fun v : S ↦ W v) ⟨v, hv⟩)).trans (hsub v hv)⟩
  choose W hW hTW G hG hc hcov using hstrip
  obtain ⟨e, he⟩ := thin hk hW hTW
  refine ⟨⋃ j, G (e j), iUnion_subset fun j ↦ hG _, countable_iUnion fun j ↦ hc _, fun s hs ↦ ?_⟩
  obtain ⟨j, hj⟩ := he _ (Kind.target_image continuous_snd hs)
  obtain ⟨u, hu, hsub⟩ := hcov (e j) _ (Kind.target_image continuous_fst hs)
  exact ⟨u, mem_iUnion.mpr ⟨j, hu⟩,
    fun p hp ↦ hsub ⟨mem_image_of_mem _ hp, hj (mem_image_of_mem _ hp)⟩⟩

/-- A retraction of the product of two sums onto the sum of the first two summands. -/
private def collapse (a : X ⊕ Y) (q : (X ⊕ PUnit.{1}) × (Y ⊕ PUnit.{1})) : X ⊕ Y :=
  Sum.elim (Sum.inl ∘ Prod.fst) (Sum.elim Sum.inr (fun _ ↦ a) ∘ Prod.snd)
    (Homeomorph.sumProdDistrib q)

private theorem continuous_collapse (a : X ⊕ Y) : Continuous (collapse a) :=
  Continuous.comp ((continuous_inl.comp continuous_fst).sumElim
    ((continuous_inr.sumElim continuous_const).comp continuous_snd))
    Homeomorph.sumProdDistrib.continuous

private def place : X ⊕ Y → (X ⊕ PUnit.{1}) × (Y ⊕ PUnit.{1}) :=
  Sum.elim (fun x ↦ (.inl x, .inr ⟨⟩)) fun y ↦ (.inr ⟨⟩, .inl y)

private theorem continuous_place : Continuous (place (X := X) (Y := Y)) :=
  (continuous_inl.prodMk continuous_const).sumElim (continuous_const.prodMk continuous_inl)

private theorem collapse_place (a : X ⊕ Y) : Function.LeftInverse (collapse a) place := by
  rintro (x | y) <;> rfl

private theorem not_legal_of_isEmpty [IsEmpty X] (hk : k ≠ .point) {U : Set (Set X)} :
    ¬Legal k U := fun h ↦ by
  obtain ⟨u, hu⟩ := h.1
  exact h.2.2.1 hk (Subsingleton.elim u univ ▸ hu)

private theorem pUnit_strategy : Wins .point r .history PUnit.{1} := by
  refine ⟨fun U n ↦ {univ}, fun _ _ _ _ ↦ rfl, fun U hU ↦ ⟨fun n ↦ ⟨?_, allows_singleton _⟩,
    fun s _ ↦ ⟨univ, mem_iUnion.mpr ⟨0, rfl⟩, subset_univ s⟩⟩⟩
  obtain ⟨u, hu, hs⟩ := (hU n).2.2.2 {⟨⟩} ⟨_, rfl⟩
  exact singleton_subset_iff.mpr (eq_univ_of_forall (fun _ ↦ hs rfl) ▸ hu)

private theorem pUnit_compact : Wins .compact r .history PUnit.{1} := by
  refine ⟨fun U n ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hU ↦ ?_⟩
  obtain ⟨u, hu, hs⟩ := (hU 0).2.2.2 univ isCompact_univ
  exact ((hU 0).2.2.1 (by simp) (univ_subset_iff.mp hs ▸ hu)).elim

/-- A Lindelöf P-space summand preserves selection for finite and for compact sets. -/
theorem wins_sum [PSpace Y] [LindelofSpace Y] (hk : k ≠ .point) (h : Wins k r .sequence X) :
    Wins k r .sequence (X ⊕ Y) := by
  rcases isEmpty_or_nonempty (X ⊕ Y) with _ | ⟨⟨a⟩⟩
  · exact ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hU ↦ (not_legal_of_isEmpty hk (hU 0)).elim⟩
  have h' : Wins k r .sequence (X ⊕ PUnit.{1}) := by
    have : Wins k r .sequence (PUnit.{1} ⊕ X) := by
      cases k with
      | point => exact (hk rfl).elim
      | omega => exact TargetTransfers.sum_omega pUnit_strategy h
      | compact => exact TargetTransfers.sum_selection pUnit_compact h
    exact this.of_retract (Homeomorph.sumComm X PUnit.{1}).continuous
      (Homeomorph.sumComm X PUnit.{1}).symm.continuous (Homeomorph.sumComm _ _).left_inv
  exact (wins_prod hk h' (Y := Y ⊕ PUnit.{1})).of_retract continuous_place
    (continuous_collapse a) (collapse_place a)

/-- A Lindelöf P-space summand preserves countable subcovers for finite and for compact sets. -/
theorem countableSubcover_sum [PSpace Y] [LindelofSpace Y] (hk : k ≠ .point)
    (h : CountableSubcover k X) : CountableSubcover k (X ⊕ Y) := by
  rcases isEmpty_or_nonempty (X ⊕ Y) with _ | ⟨⟨a⟩⟩
  · exact ⟨fun U hU ↦ (not_legal_of_isEmpty hk hU).elim⟩
  have h' : CountableSubcover k (X ⊕ PUnit.{1}) := by
    have : CountableSubcover k (PUnit.{1} ⊕ X) := by
      cases k with
      | point => exact (hk rfl).elim
      | omega => exact TargetTransfers.sum_omega_countable pUnit_strategy h
      | compact => exact TargetTransfers.sum_countable pUnit_compact h
    exact this.of_retract (Homeomorph.sumComm X PUnit.{1}).continuous
      (Homeomorph.sumComm X PUnit.{1}).symm.continuous (Homeomorph.sumComm _ _).left_inv
  exact (countableSubcover_prod hk h' (Y := Y ⊕ PUnit.{1})).of_retract continuous_place
    (continuous_collapse a) (collapse_place a)

/-- The product with a Lindelöf P-space on the left. -/
theorem prod_wins [PSpace Y] [LindelofSpace Y] (hk : k ≠ .point) (h : Wins k r .sequence X) :
    Wins k r .sequence (Y × X) :=
  (wins_prod hk h (Y := Y)).of_retract (Homeomorph.prodComm Y X).continuous
    (Homeomorph.prodComm Y X).symm.continuous (Homeomorph.prodComm Y X).left_inv

/-- Countable subcovers of the product with a Lindelöf P-space on the left. -/
theorem prod_countableSubcover [PSpace Y] [LindelofSpace Y] (hk : k ≠ .point)
    (h : CountableSubcover k X) : CountableSubcover k (Y × X) :=
  (countableSubcover_prod hk h (Y := Y)).of_retract (Homeomorph.prodComm Y X).continuous
    (Homeomorph.prodComm Y X).symm.continuous (Homeomorph.prodComm Y X).left_inv

/-- The disjoint sum with a Lindelöf P-space on the left. -/
theorem sum_wins [PSpace Y] [LindelofSpace Y] (hk : k ≠ .point) (h : Wins k r .sequence X) :
    Wins k r .sequence (Y ⊕ X) :=
  (wins_sum hk h (Y := Y)).of_retract (Homeomorph.sumComm Y X).continuous
    (Homeomorph.sumComm Y X).symm.continuous (Homeomorph.sumComm Y X).left_inv

/-- Countable subcovers of the disjoint sum with a Lindelöf P-space on the left. -/
theorem sum_countableSubcover [PSpace Y] [LindelofSpace Y] (hk : k ≠ .point)
    (h : CountableSubcover k X) : CountableSubcover k (Y ⊕ X) :=
  (countableSubcover_sum hk h (Y := Y)).of_retract (Homeomorph.sumComm Y X).continuous
    (Homeomorph.sumComm Y X).symm.continuous (Homeomorph.sumComm Y X).left_inv

end TopologyByExample.PSpace
