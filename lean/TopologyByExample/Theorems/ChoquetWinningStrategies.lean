/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetSelectionRegions
public import TopologyByExample.Theorems.ParacompactStrategy
public import TopologyByExample.Theorems.CollectionwiseGameBounds
public import TopologyByExample.Theorems.Metacompactness
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CollectionwisePairs

/-!
# Getting a covering strategy from relatively open pieces

Suppose every nonempty closed subset contains a nonempty relatively open
part that can be covered in one turn against any open cover. In a Lindelöf
countably metacompact space this gives a winning covering strategy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] {r : Size}

private def Winnable (r : Size) (S : Set X) : Prop :=
  ∃ F : (ℕ → Set (Set X)) → ℕ → Set (Set X),
    (∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n) ∧
    ∀ U, (∀ n, Legal .point (U n)) →
      (∀ n, F U n ⊆ U n ∧ r.allows (F U n)) ∧
      ∀ x ∈ S, ∃ n, x ∈ ⋃₀ F U n

private theorem winnable_empty : Winnable r (∅ : Set X) := by
  classical
  choose! f hf using fun (U : Set (Set X)) (hu : Legal .point U) ↦ hu.1
  refine ⟨fun U n ↦ {f (U n)}, fun U V n h ↦ by simp only [h n le_rfl], fun U hu ↦
    ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf _ (hu n)), ?_⟩, fun _ h ↦ False.elim h⟩⟩
  cases r
  · exact ⟨_, rfl⟩
  · exact finite_singleton _

private theorem winnable_union {S : Set X} {C : ℕ → Set X}
    (hw : ∀ i, Winnable r (C i)) (hc : ∀ x ∈ S, ∃ i, x ∈ C i) : Winnable r S := by
  choose F hF hwin using hw
  let play (U : ℕ → Set (Set X)) (i j : ℕ) := U (Nat.pair i j)
  let R (U : ℕ → Set (Set X)) (n : ℕ) := F n.unpair.1 (play U n.unpair.1) n.unpair.2
  refine ⟨R, fun U V n he ↦ hF _ _ _ _ fun j hj ↦ ?_, fun U hu ↦ ?_⟩
  · have hmono : Monotone (Nat.pair n.unpair.1) :=
      (strictMono_nat_of_lt_succ fun k ↦
        Nat.pair_lt_pair_right n.unpair.1 (Nat.lt_succ_self k)).monotone
    exact he _ (by simpa only [Nat.pair_unpair] using hmono hj)
  have h (i : ℕ) := hwin i (play U i) fun _ ↦ hu _
  refine ⟨fun n ↦ ?_, fun x hx ↦ ?_⟩
  · simpa only [R, play, Nat.pair_unpair] using (h n.unpair.1).1 n.unpair.2
  obtain ⟨i, hi⟩ := hc x hx
  obtain ⟨j, hj⟩ := (h i).2 x hi
  exact ⟨Nat.pair i j, by simpa only [R, Nat.unpair_pair] using hj⟩

private theorem winnable_step {S : Set X}
    (h : ∀ U : Set (Set X), Legal .point U →
      ∃ D ⊆ U, r.allows D ∧ Winnable r (S \ ⋃₀ D)) : Winnable r S := by
  classical
  choose! D hd hr hw using h
  choose! F hF hwin using hw
  let next (U : ℕ → Set (Set X)) := fun n ↦ U (n + 1)
  let R (U : ℕ → Set (Set X)) (n : ℕ) :=
    match n with
    | 0 => D (U 0)
    | k + 1 => if Legal .point (U 0) then F (U 0) (next U) k else ∅
  refine ⟨R, fun U V n he ↦ ?_, fun U hu ↦ ?_⟩
  · cases n with
    | zero => simp only [R, he 0 le_rfl]
    | succ k =>
      by_cases hl : Legal .point (U 0)
      · simp only [R, ← he 0 (Nat.zero_le _), ite_eq_left hl]
        exact hF _ hl _ _ _ fun i hi ↦ he _ (Nat.succ_le_succ hi)
      simp only [R, ← he 0 (Nat.zero_le _), ite_eq_right hl]
  have h := hwin _ (hu 0) (next U) fun _ ↦ hu _
  refine ⟨fun n ↦ ?_, fun x hx ↦ ?_⟩
  · cases n with
    | zero => exact ⟨hd _ (hu 0), hr _ (hu 0)⟩
    | succ k => simp only [R, ite_eq_left (hu 0)]; exact h.1 k
  by_cases hx' : x ∈ ⋃₀ D (U 0)
  · exact ⟨0, hx'⟩
  obtain ⟨n, hn⟩ := h.2 x ⟨hx, hx'⟩
  exact ⟨n + 1, by simpa only [R, ite_eq_left (hu 0)] using hn⟩

private def Good (r : Size) (U : Set X) : Prop :=
  IsOpen U ∧ ∀ S ⊆ U, IsClosed S → Winnable r S

private theorem good_sUnion [CountablyMetacompactSpace X] [LindelofSpace X]
    {C : Set (Set X)} (hc : ∀ U ∈ C, Good r U) (hchain : IsChain (· ⊆ ·) C) :
    Good r (⋃₀ C) := by
  classical
  refine ⟨isOpen_sUnion fun U hu ↦ (hc U hu).1, fun S hs hclosed ↦ ?_⟩
  rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact winnable_empty
  obtain ⟨U, hu, -⟩ := mem_sUnion.mp (hs hx)
  have : Nonempty C := ⟨⟨U, hu⟩⟩
  obtain ⟨f, hf⟩ := hclosed.isLindelof.indexed_countable_subcover (fun u : C ↦ u.val)
    (fun u ↦ (hc _ u.property).1) (by simpa only [sUnion_eq_iUnion] using hs)
  let D (n : ℕ) := (f n).val ∪ Sᶜ
  have hd : ⋃₀ range D = univ := by
    refine eq_univ_of_forall fun y ↦ mem_sUnion.mpr ?_
    by_cases hy : y ∈ S
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hf hy)
      exact ⟨_, mem_range_self i, Or.inl hi⟩
    exact ⟨_, mem_range_self 0, Or.inr hy⟩
  obtain ⟨V, hv, hvc, hfin, href⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (range D) (countable_range _) (forall_mem_range.mpr fun i ↦
      (hc _ (f i).property).1.union hclosed.isOpen_compl) hd
  have hsub (v : V) : ∃ i, v.val ⊆ D i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := href _ v.property
    exact ⟨i, hi⟩
  choose i hi using hsub
  let F (n : ℕ) := S \ ⋃ v : V, ⋃ _ : n < i v, v.val
  have hupper (n : ℕ) : ∃ U ∈ C, ∀ k ≤ n, (f k).val ⊆ U := by
    induction n with
    | zero => exact ⟨_, (f 0).property, fun k h ↦ by rw [Nat.eq_zero_of_le_zero h]⟩
    | succ n ih =>
      obtain ⟨T, ht, h⟩ := ih
      obtain ⟨Z, hz, h₁, h₂⟩ := hchain.directedOn T ht _ (f (n + 1)).property
      refine ⟨Z, hz, fun k hk ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp (Nat.lt_succ_of_le hk) with hlt | rfl
      · exact (h k (Nat.le_of_lt_succ hlt)).trans h₁
      exact h₂
  refine winnable_union (C := F) (fun n ↦ ?_) fun y hy ↦ ?_
  · obtain ⟨T, ht, hupp⟩ := hupper n
    refine (hc _ ht).2 (F n) ?_ (hclosed.sdiff (isOpen_iUnion fun v ↦
      isOpen_iUnion fun _ ↦ hv _ v.property))
    rintro y ⟨hy, hny⟩
    obtain ⟨v, hv', hy'⟩ := mem_sUnion.mp (hvc.ge (mem_univ y))
    have hle : i ⟨v, hv'⟩ ≤ n :=
      le_of_not_gt fun hgt ↦ hny (mem_iUnion₂.mpr ⟨⟨v, hv'⟩, hgt, hy'⟩)
    exact hupp _ hle ((hi ⟨v, hv'⟩ hy').resolve_right (not_not.mpr hy))
  obtain ⟨n, hn⟩ := ((hfin y).image i).bddAbove
  refine ⟨n, hy, fun h ↦ ?_⟩
  obtain ⟨v, hv', hy'⟩ := mem_iUnion₂.mp h
  exact hv'.not_ge (hn (mem_image_of_mem _ (show v ∈ {w : V | y ∈ w.val} from hy')))

/-- A covering strategy from relatively open pieces. It suffices that every
nonempty closed set has a nonempty relatively open part coverable in one inning. -/
theorem strategic_of_relative_selections [CountablyMetacompactSpace X] [LindelofSpace X]
    (h : ∀ A : Set X, IsClosed A → A.Nonempty →
      ∃ W : Set X, IsOpen W ∧ (W ∩ A).Nonempty ∧ ∀ U : Set (Set X), Legal .point U →
        ∃ D ⊆ U, r.allows D ∧ W ∩ A ⊆ ⋃₀ D) :
    Wins .point r .history X := by
  obtain ⟨U, hu⟩ := zorn_subset {U : Set X | Good r U} fun C hc hchain ↦
    ⟨⋃₀ C, good_sUnion (fun _ h ↦ hc h) hchain, fun _ h ↦ subset_sUnion_of_mem h⟩
  have hg : Good r U := hu.prop
  have he : U = univ := by
    by_contra hne
    obtain ⟨W, hw, ⟨x, hx, hnx⟩, hsel⟩ := h _ hg.1.isClosed_compl (nonempty_compl.mpr hne)
    have hmore : Good r (U ∪ W) := by
      refine ⟨hg.1.union hw, fun S hs hc ↦ winnable_step fun V hv ↦ ?_⟩
      obtain ⟨D, hd, hr, hcov⟩ := hsel V hv
      refine ⟨D, hd, hr, hg.2 _ ?_ (hc.sdiff (isOpen_sUnion fun u h ↦ hv.2.1 u (hd h)))⟩
      rintro y ⟨hy, hy'⟩
      by_contra hn
      exact hy' (hcov ⟨(hs hy).resolve_left hn, hn⟩)
    exact hnx (hu.2 hmore subset_union_left (Or.inr hx))
  obtain ⟨F, hf, hwin⟩ := hg.2 univ he.ge isClosed_univ
  refine ⟨F, hf, fun V hv ↦ ⟨(hwin V hv).1, ?_⟩⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := (hwin V hv).2 x trivial
  obtain ⟨u, hum, hxu⟩ := mem_sUnion.mp hn
  exact ⟨u, mem_iUnion.mpr ⟨n, hum⟩, singleton_subset_iff.mpr hxu⟩

variable [StronglyChoquetSpace X]

private theorem strategic_of_compact_regions [CountablyMetacompactSpace X]
    (hw : Wins .point .fin .sequence X)
    (hk : ∀ C : Set X, IsClosed C → (∀ U : Set (Set X), Legal .point U →
      ∃ D ⊆ U, D.Finite ∧ C ⊆ closure (⋃₀ D)) → IsCompact C) :
    Wins .point .fin .history X := by
  have : LindelofSpace X := menger_lindelof hw
  refine strategic_of_relative_selections fun A _ ha ↦ ?_
  obtain ⟨W, ho, hn, hcov⟩ := SatE.exists_relative_dense_of_choquet hw ha
  have hcomp : IsCompact (closure (W ∩ A)) := by
    refine hk _ isClosed_closure fun U hu ↦ ?_
    obtain ⟨D, hd, hf, hcl⟩ := hcov U hu
    exact ⟨D, hd, hf, closure_minimal hcl isClosed_closure⟩
  refine ⟨W, ho, hn, fun U hu ↦ ?_⟩
  have hc : closure (W ∩ A) ⊆ ⋃ u ∈ U, u := by
    intro x _
    obtain ⟨u, h, hx⟩ := pick x U hu
    exact mem_iUnion₂.mpr ⟨u, h, hx⟩
  obtain ⟨D, hd, hf, hs⟩ := hcomp.elim_finite_subcover_image (c := id) hu.2.1 hc
  exact ⟨D, hd, hf, subset_closure.trans (by simpa only [id_eq, sUnion_eq_biUnion] using hs)⟩

/-- A strongly Choquet paracompact Menger space is strategically Menger. -/
theorem strategic_of_choquet_paracompact [ParacompactSpace X]
    (hw : Wins .point .fin .sequence X) : Wins .point .fin .history X :=
  strategic_of_compact_regions hw fun _ ↦ SatE.isCompact_of_finite_dense_of_paracompact

/-- A strongly Choquet countably metacompact collectionwise Hausdorff
van Douwen D-space with the Menger property is strategically Menger. -/
theorem strategic_of_choquet_cwh [CountablyMetacompactSpace X] [CollectionwiseHausdorffSpace X]
    (hd : VanDouwenDSpace X) (hw : Wins .point .fin .sequence X) :
    Wins .point .fin .history X :=
  strategic_of_compact_regions hw fun _ ↦ compact_of_finite_dense hd

/-- In a countably metacompact collectionwise Hausdorff van Douwen D-space,
strong Choquet and Rothberger imply strategic Rothberger. -/
theorem strategic_one_of_choquet_cwh [CountablyMetacompactSpace X]
    [CollectionwiseHausdorffSpace X] (hd : VanDouwenDSpace X)
    (hw : Wins .point .one .sequence X) : Wins .point .one .history X := by
  classical
  have : LindelofSpace X := menger_lindelof hw.finite
  refine strategic_of_relative_selections fun A _ ha ↦ ?_
  obtain ⟨W, ho, hn, hcov⟩ := SatE.exists_relative_dense_of_choquet hw ha
  have hp : ∃ p : X, ∀ U : Set X, IsOpen U → p ∈ U → W ∩ A ⊆ closure U := by
    by_contra! h
    choose N hn' hx hmiss using h
    obtain ⟨D, hd', ⟨u, rfl⟩, hs⟩ := hcov _
      (SatE.legal_range ⟨ha.choose⟩ hn' hx)
    obtain ⟨x, rfl⟩ := hd' (mem_singleton u)
    exact hmiss x (by rwa [sUnion_singleton] at hs)
  obtain ⟨p, hp⟩ := hp
  have pts := (CollectionwiseHausdorffSpace.ClosureCriteria.dSpace hd).pts
  obtain ⟨q, hpq, hq⟩ := pts p
  refine ⟨W, ho, hn, fun U hu ↦ ?_⟩
  obtain ⟨u, hum, hqu⟩ := pick q U hu
  refine ⟨{u}, singleton_subset_iff.mpr hum, ⟨u, rfl⟩, ?_⟩
  rw [sUnion_singleton]
  intro y hy
  obtain ⟨z, hyz, hz⟩ := pts y
  by_cases he : q = z
  · exact (specializes_iff_mem_closure.mpr hyz).mem_open (hu.2.1 u hum) (he ▸ hqu)
  obtain ⟨B, C, hb, hc, hqb, hzc, hd⟩ :=
    CollectionwiseHausdorffSpace.separate hq hz he
  have hpb := (specializes_iff_mem_closure.mpr hpq).mem_open hb hqb
  have hyc := (specializes_iff_mem_closure.mpr hyz).mem_open hc hzc
  obtain ⟨w, hwc, hwb⟩ := mem_closure_iff.mp (hp B hb hpb hy) C hc hyc
  exact (disjoint_left.mp hd hwb hwc).elim

end TopologyByExample.CoverGames
