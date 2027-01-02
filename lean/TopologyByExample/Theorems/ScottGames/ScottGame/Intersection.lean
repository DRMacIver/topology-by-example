/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Negative

/-!
# A winning play and a bad compact intersection

In each principal ideal of the thin example choose the target and the marks
before the strategy is given. After seeing any strategy there is a decreasing
sequence of compact sets, relatively closed in the first, passing even all
moves on histories of marks above the target. Its sole intersection point
is incomparable with the target. This isolates the use of countable
neighbourhood tests. There is no claim here that these sets are tree pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.ScottGame

open SequentialScott He HeDcpo

variable {X : Set HeDcpo}

private theorem descending (sel : Selected X) (b : X) {t : ℚ} (ht : t < b.val.ht) :
    ∃ m : ℕ → X, m 0 = b ∧ StrictAnti m ∧ ∀ n, t < (m n).val.ht := by
  let Y := {y : X // t < y.val.ht}
  have step (x : Y) : ∃ y : Y, y.val < x.val := by
    obtain ⟨s, hs, hs'⟩ := exists_between x.property
    obtain ⟨v, hv⟩ := Param.above x.val.val hs'
    obtain ⟨y, hy, a, h⟩ := sel.label v
      (fun _ he ↦ sel.upper (hv ▸ he : _ ∈ Ici x.val.val) x.val.property)
    refine ⟨⟨⟨y, hy⟩, hs.trans_eq h.height.symm⟩, ?_⟩
    exact lt_of_le_not_ge ((h.cone _).mpr (Or.inr (hv.symm ▸ self_mem_Ici)))
      (fun he ↦ hs'.not_ge ((ht_mono he).trans_eq h.height))
  choose g hg using step
  let f : ℕ → Y := Nat.rec ⟨b, ht⟩ fun _ ↦ g
  exact ⟨fun n ↦ (f n).val, rfl, strictAnti_nat_of_succ_lt fun n ↦ hg (f n),
    fun n ↦ (f n).property⟩

private theorem parameter (sel : Selected X) {t : ℚ} {m : ℕ → X}
    (hm : Antitone m) (ht : ∀ n, t < (m n).val.ht) :
    ∃ v : Param t, v.E ⊆ X ∧ ∀ n, (m n).val ∈ v.E := by
  choose v hv using fun n ↦ Param.above _ (ht n)
  let f := Ultrafilter.of (atTop : Filter ℕ)
  refine ⟨Param.lim f v, fun y h ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨n, hn⟩ := ((Param.lim_E f v y).mp h).exists
    exact sel.upper (hv n ▸ hn : y ∈ Ici (m n).val) (m n).property
  apply (Param.lim_E _ _ _).mpr
  apply Eventually.filter_mono (Ultrafilter.of_le _)
  filter_upwards [eventually_ge_atTop n] with k hk
  rw [hv]
  exact hm hk

private theorem basic {x : X} {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ s F, x.val ∈ W s F ∧ (Subtype.val ⁻¹' W s F : Set X) ⊆ U := by
  obtain ⟨O, hs, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨s, F, hw, hsub⟩ := refine_nhds (hv.mem_nhds (show x.val ∈ V from hx))
  exact ⟨s, F, hw, (preimage_mono hsub).trans hs⟩

/-- A later copy of the same strict upper set passes every test. -/
private theorem sibling (sel : Selected X) {t : ℚ} {v : Param t} (hv : v.E ⊆ X)
    {a : Rank} {x : X} (hx : Label t a v.E x.val) (U : ℕ → Set X)
    (hu : ∀ n, U n ∈ 𝓝 x) :
    ∃ y : X, ¬SpecLE x y ∧ ¬SpecLE y x ∧ (∀ w ∈ v.E, y.val ≤ w) ∧ ∀ n, y ∈ U n := by
  classical
  choose s F hw hs using fun n ↦ basic (hu n)
  let D := fun n ↦ (insert x.val (F n)).image rk
  have hD (n) : (D n).Nonempty := ⟨_, Finset.mem_image_of_mem _ (Finset.mem_insert_self _ _)⟩
  obtain ⟨r, hr⟩ := later fun n ↦ (D n).max' (hD n)
  have he (n) (y) (hy : y ∈ insert x.val (F n)) : y.rk < r :=
    (Finset.le_max' _ _ (Finset.mem_image_of_mem _ hy)).trans_lt (hr n)
  obtain ⟨y, hy, b, hb, hl⟩ := sel.cofinal v hv r
  have hn : ¬x.val ≤ y := fun h ↦
    ((he 0 _ (Finset.mem_insert_self _ _)).trans hb).not_ge (hl.rank.symm.le.trans (rk_anti h))
  refine ⟨⟨y, hy⟩, fun h ↦ hn (spec_sub.mp h), fun h ↦ ?_,
    fun w h ↦ (hl.cone _).mpr (Or.inr h), fun n ↦ hs n ⟨?_, ?_⟩⟩
  · rcases (hl.cone _).mp (spec_sub.mp h) with he | he
    · exact hn he.ge
    exact (v.good.height _ he).ne hx.height.symm
  · exact (hw n).1.trans_eq (hx.height.trans hl.height.symm)
  intro w hw' h
  rcases (hl.cone _).mp h with rfl | h'
  · exact (he n y (Finset.mem_insert_of_mem hw')).not_ge (hb.le.trans_eq hl.rank.symm)
  exact (hw n).2 w hw' ((hx.cone _).mpr (Or.inr h'))

private theorem compact_with_least {Y : Type*} [TopologicalSpace Y] {K : Set Y}
    {y : Y} (hy : y ∈ K) (hle : ∀ z ∈ K, SpecLE y z) : IsCompact K := by
  apply isCompact_of_finite_subcover
  intro I U ho hs
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs hy)
  exact ⟨{i}, fun z hz ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _,
    (specLE_iff_specializes.mp (hle z hz)).mem_open (ho i) hi⟩⟩

private theorem contains {Y : Type*} [TopologicalSpace Y] {x y : Y}
    (h : SpecLE x y) {U : Set Y} (hu : U ∈ 𝓝 x) : y ∈ U :=
  interior_subset ((specLE_iff_specializes.mp h).mem_open isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hu))

/-- All the marks are above x, so they give a legal play against *any*
neighbourhood strategy at x. Even testing on every history consisting
of points above x, together with an arbitrary countable pool of other
replies, permits compact sets whose unique intersection point misses x. -/
theorem bad_intersection (sel : Selected X) (b : X) :
    ∃ (x : X) (m : ℕ → X), m 0 = b ∧ StrictAnti m ∧ (∀ n, SpecLE x (m n)) ∧
    ∀ u : Moves X, (∀ n h, u n h ∈ 𝓝 x) → ∀ D : Set X, D.Countable →
      ∃ (y : X) (K : ℕ → Set X), ¬SpecLE x y ∧ ¬SpecLE y x ∧
        (∀ i : Hist (D ∪ {z | SpecLE x z}), K 0 ⊆ playAt u i) ∧
        Antitone K ∧ (∀ n, IsCompact (K n) ∧ m n ∈ K n ∧ K n = K 0 ∩ closure {m n}) ∧
        (⋂ n, K n) = {y} := by
  obtain ⟨t, ht⟩ := exists_lt b.val.ht
  obtain ⟨m, hm, ha, hh⟩ := descending sel b ht
  obtain ⟨v, hv, hv'⟩ := parameter sel ha.antitone hh
  obtain ⟨x, hx, a, hl⟩ := sel.label v hv
  let z : X := ⟨x, hx⟩
  have hzm (n) : SpecLE z (m n) := spec_sub.mpr ((hl.cone _).mpr (Or.inr (hv' n)))
  refine ⟨z, m, hm, ha, hzm, fun u hu D hD ↦ ?_⟩
  let I := Hist (D ∪ {w | SpecLE z w})
  have := (hD.union (sel.countable_up z)).to_subtype
  have : Nonempty I := ⟨⟨0, Fin.elim0⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat I
  obtain ⟨y, hy, hy', hle, hi⟩ := sibling sel hv (x := z) hl
    (fun n ↦ playAt u (e n)) (fun _ ↦ hu _ _)
  have hym (n) : SpecLE y (m n) := spec_sub.mpr (hle _ (hv' n))
  let A := insert y (range m)
  let K := fun n ↦ A ∩ closure {m n}
  have hKy (n) : y ∈ K n := ⟨mem_insert _ _, hym n⟩
  have hK : Antitone K := by
    intro j k hj w hw
    exact ⟨hw.1, SpecLE.trans hw.2 (spec_sub.mpr (ha.antitone hj))⟩
  refine ⟨y, K, hy, hy', fun i w hw ↦ ?_, hK, fun n ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rcases hw.1 with rfl | ⟨n, rfl⟩
    · obtain ⟨j, rfl⟩ := he i
      exact hi j
    exact contains (hzm n) (hu _ _)
  · apply compact_with_least (hKy n)
    intro w hw
    rcases hw.1 with rfl | ⟨k, rfl⟩
    · exact specLE_refl _
    exact hym k
  · exact ⟨mem_insert_of_mem _ (mem_range_self n), subset_closure (mem_singleton _)⟩
  · exact Set.Subset.antisymm (fun _ h ↦ ⟨hK n.zero_le h, h.2⟩) fun _ h ↦ ⟨h.1.1, h.2⟩
  apply Set.Subset.antisymm _ (singleton_subset_iff.mpr (mem_iInter.mpr hKy))
  intro w hw
  rcases (mem_iInter.mp hw 0).1 with rfl | ⟨n, rfl⟩
  · exact mem_singleton _
  exact ((ha (Nat.lt_succ_self n)).not_ge
    (spec_sub.mp (mem_iInter.mp hw (n + 1)).2)).elim

end TopologyByExample.ScottGame
