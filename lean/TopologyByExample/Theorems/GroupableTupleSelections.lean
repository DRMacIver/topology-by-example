/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.Theorems.GroupableHurewicz
import all TopologyByExample.Theorems.CompactTupleSelections
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.HurewiczGroupable

/-!
# Rothberger selection for tuples using clopen partitions

In a zero-dimensional ω-Menger space with groupable ω-subcovers, each sequence
of ω-covers admits finite clopen refinements that eventually cover each finite set.
If the space is Rothberger, one can match the cells of the resulting partitions
on a prescribed tuple of points in arbitrarily late rounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample.CoverGames

open SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

private theorem match_neighbourhoods (hr : Wins .point .one .sequence X)
    (hb : BoundedCovers X) (hne : Nonempty X) (r : ℕ) (W : ℕ → X → Set X)
    (ho : ∀ n x, IsOpen (W n x)) (hx : ∀ n x, x ∈ W n x) :
    ∃ q : ℕ → Fin r → X, ∀ t : Fin r → X, ∀ m : ℕ, ∃ n ≥ m, ∀ i, t i ∈ W n (q n i) := by
  induction r generalizing W with
  | zero => exact ⟨fun _ ↦ Fin.elim0, fun _ m ↦ ⟨m, le_rfl, fun i ↦ Fin.elim0 i⟩⟩
  | succ r ih =>
    choose f hf using fun n ↦ point_indices hr hne (fun i ↦ W (Nat.pair n i))
      (fun _ ↦ ho _) (fun _ ↦ hx _)
    obtain ⟨b, hbound⟩ := hb (fun n i ↦ W (Nat.pair n i) (f n i))
      (fun _ _ ↦ ho _ _) hf
    let V (n : ℕ) (x : X) := ⋂ i ≤ b n, W (Nat.pair n i) x
    obtain ⟨p, hp⟩ := ih V (fun n _ ↦ (finite_Iic (b n)).isOpen_biInter fun _ _ ↦ ho _ _)
      (fun _ _ ↦ mem_iInter₂.mpr fun _ _ ↦ hx _ _)
    refine ⟨fun j ↦ Fin.cons (f j.unpair.1 j.unpair.2) (p j.unpair.1), fun t m ↦ ?_⟩
    obtain ⟨k, hk⟩ := eventually_atTop.mp (hbound (t 0))
    obtain ⟨n, hn, ht⟩ := hp (fun i ↦ t i.succ) (max k m)
    obtain ⟨j, hj, hmem⟩ := hk n ((le_max_left _ _).trans hn)
    refine ⟨Nat.pair n j, ((le_max_right _ _).trans hn).trans (Nat.left_le_pair _ _), ?_⟩
    simp only [Nat.unpair_pair]
    refine Fin.cases ?_ fun i ↦ ?_
    · exact hmem
    · exact mem_iInter₂.mp (ht i) j hj

variable [ZeroDimensionalSpace X]

private theorem clopen_blocks (hm : Wins .omega .fin .sequence X) (hg : OmegaChooseGroupable X)
    (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .omega (U n)) :
    ∃ B : ℕ → Set (Set X), (∀ n, (B n).Finite) ∧
      (∀ n, ∀ v ∈ B n, IsClopen v ∧ ∃ u ∈ U n, v ⊆ u) ∧
      ∀ s : Finset X, ∀ᶠ n in atTop, ∃ v ∈ B n, (s : Set X) ⊆ v := by
  classical
  let V (n : ℕ) := {v : Set X | IsClopen v ∧ ∀ i ≤ n, ∃ u ∈ U i, v ⊆ u}
  have hv (n) : Legal .omega (V n) := by
    have hc : Covers .omega (V n) := by
      intro s hs
      change s.Finite at hs
      choose u hmem hsu using fun i ↦ (hu i).2.2.2 s hs
      have ho : IsOpen (⋂ i ≤ n, u i) :=
        (finite_Iic n).isOpen_biInter fun i _ ↦ (hu i).2.1 _ (hmem i)
      choose! W hw hx hsub using fun x (h : x ∈ s) ↦
        exists_isClopen_mem_of_isOpen ho (mem_iInter₂.mpr fun i _ ↦ hsu i h)
      refine ⟨⋃ x ∈ s, W x, ⟨hs.isClopen_biUnion hw, fun i hi ↦ ⟨u i, hmem i, ?_⟩⟩,
        fun x h ↦ mem_iUnion₂.mpr ⟨x, h, hx x h⟩⟩
      exact iUnion₂_subset fun x h y hy ↦ mem_iInter₂.mp (hsub x h hy) i hi
    obtain ⟨v, hv, -⟩ := hc ∅ finite_empty
    refine ⟨⟨v, hv⟩, fun _ h ↦ h.1.isOpen, fun h hn ↦ ?_, hc⟩
    obtain ⟨u, hu', hsub⟩ := hn.2 n le_rfl
    exact (hu n).2.2.1 h ((univ_subset_iff.mp hsub) ▸ hu')
  obtain ⟨F, -, hF⟩ := hm.out
  obtain ⟨hf, hcov⟩ := hF V hv
  have hlegal : Legal .omega (⋃ n, F V n) := by
    obtain ⟨v, hvv, -⟩ := hcov ∅ finite_empty
    refine ⟨⟨v, hvv⟩, fun u h ↦ ?_, fun he h ↦ ?_, hcov⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact ((hf n).1 hn).1.isOpen
    · obtain ⟨n, hn⟩ := mem_iUnion.mp h
      exact (hv n).2.2.1 he ((hf n).1 hn)
  obtain ⟨A, hA, -, B, hB, hd, hBA, he⟩ := hg _ (legal_omega hlegal)
  have late (m : ℕ) : ∃ n ≥ m, B n ⊆ V m := by
    have hfin : (⋃ i ∈ Iio m, F V i).Finite :=
      (finite_Iio m).biUnion fun i _ ↦ (hf i).2
    have hev : ∀ᶠ n in atTop, ∀ u ∈ ⋃ i ∈ Iio m, F V i, u ∉ B n := by
      refine (eventually_all_finite hfin).mpr fun u _ ↦ ?_
      by_cases h : ∃ n, u ∈ B n
      · obtain ⟨n, hn⟩ := h
        filter_upwards [eventually_gt_atTop n] with k hk hku
        exact disjoint_left.mp (hd hk.ne) hn hku
      exact Eventually.of_forall fun n hn ↦ h ⟨n, hn⟩
    obtain ⟨n, hn, hmn⟩ := (hev.and (eventually_ge_atTop m)).exists
    refine ⟨n, hmn, fun u h ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hA (hBA ▸ mem_iUnion.mpr ⟨n, h⟩))
    have hmi : m ≤ i := not_lt.mp fun hi' ↦ hn u (mem_iUnion₂.mpr ⟨i, hi', hi⟩) h
    exact ⟨((hf i).1 hi).1, fun j hj ↦ ((hf i).1 hi).2 j (hj.trans hmi)⟩
  choose k hk hsub using late
  refine ⟨fun n ↦ B (k n), fun n ↦ (hB _).1, fun n v hv ↦
    ⟨(hsub n hv).1, (hsub n hv).2 n le_rfl⟩, fun s ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he s)
  exact eventually_atTop.mpr ⟨N, fun n hn ↦ hN _ (hn.trans (hk n))⟩

private theorem choose_clopen_tuples (hr : Wins .point .one .sequence X)
    (hm : Wins .omega .fin .sequence X) (hg : OmegaChooseGroupable X) (r : ℕ)
    (U : ℕ → Set (Set X)) (hu : ∀ n, Legal .omega (U n)) :
    ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ t : Fin r → X, ∃ n, ∀ i, t i ∈ f n := by
  classical
  have hne : Nonempty X := by
    by_contra hn
    obtain ⟨u, hu'⟩ := (hu 0).1
    have he : u = univ := eq_univ_of_forall fun x ↦ (hn ⟨x⟩).elim
    exact (hu 0).2.2.1 (by intro h; cases h) (he ▸ hu')
  obtain ⟨B, hf, hb, he⟩ := clopen_blocks hm hg U hu
  let W (n : ℕ) (x : X) := {y | ∀ v ∈ B n, y ∈ v ↔ x ∈ v}
  have ho (n x) : IsOpen (W n x) := by
    have hw : W n x = ⋂ v ∈ B n, if x ∈ v then v else vᶜ := by
      ext y
      rw [mem_iInter₂]
      refine forall₂_congr fun v _ ↦ ?_
      by_cases h : x ∈ v
      · simp only [h, iff_true, ite_true]
      · simp only [h, iff_false, ite_false, mem_compl_iff]
    rw [hw]
    refine (hf n).isOpen_biInter fun v hv ↦ ?_
    split
    · exact (hb n v hv).1.isOpen
    exact (hb n v hv).1.compl.isOpen
  obtain ⟨q, hq⟩ := match_neighbourhoods hr (hg.boundedCovers hm) hne r W ho
    fun _ _ _ _ ↦ Iff.rfl
  have pick (n) : ∃ u ∈ U n, ∀ t : Fin r → X, (∀ i, t i ∈ W n (q n i)) →
      (∃ v ∈ B n, ∀ i, t i ∈ v) → ∀ i, t i ∈ u := by
    by_cases h : ∃ v ∈ B n, ∀ i, q n i ∈ v
    · obtain ⟨v, hv, hqv⟩ := h
      obtain ⟨u, hu', hsub⟩ := (hb n v hv).2
      exact ⟨u, hu', fun t ht _ i ↦ hsub ((ht i v hv).mpr (hqv i))⟩
    obtain ⟨u, hu'⟩ := (hu n).1
    refine ⟨u, hu', fun t ht ⟨v, hv, htv⟩ ↦ ?_⟩
    exact (h ⟨v, hv, fun i ↦ (ht i v hv).mp (htv i)⟩).elim
  choose f hmem hsel using pick
  refine ⟨f, hmem, fun t ↦ ?_⟩
  obtain ⟨m, hm'⟩ := eventually_atTop.mp (he (Finset.univ.image t))
  obtain ⟨n, hn, ht⟩ := hq t m
  obtain ⟨v, hv, hsub⟩ := hm' n hn
  exact ⟨n, hsel n t ht ⟨v, hv, fun i ↦ hsub (Finset.mem_image_of_mem t (Finset.mem_univ i))⟩⟩

/-- In a zero-dimensional ω-Menger space with groupable ω-subcovers,
Rothberger selection implies ω-Rothberger selection. -/
theorem omegaRothberger_of_zeroDimensional_groupable (hr : Wins .point .one .sequence X)
    (hm : Wins .omega .fin .sequence X) (hg : OmegaChooseGroupable X) :
    Wins .omega .one .sequence X := by
  classical
  apply of_sOne_omega
  intro U hu
  have hl (n) : Legal .omega (U n) := by
    refine ⟨(hu n).1.nonempty, (hu n).1.isOpen, fun _ ↦ (hu n).1.not_univ, fun s hs ↦ ?_⟩
    change s.Finite at hs
    simpa only [hs.coe_toFinset] using (hu n).2.finite_subset hs.toFinset
  choose f hf ht using fun r ↦ choose_clopen_tuples hr hm hg r
    (fun n ↦ U (Nat.pair r n)) (fun _ ↦ hl _)
  refine ⟨fun j ↦ f j.unpair.1 j.unpair.2,
    fun j ↦ by simpa only [Nat.pair_unpair] using hf j.unpair.1 j.unpair.2, ?_⟩
  refine mem_omegaCovers_of_forall_finset_subset (forall_mem_range.mpr fun j ↦ ?_)
    (fun ⟨j, h⟩ ↦ ?_) fun s ↦ ?_
  · exact (hu _).1.isOpen _ (hf j.unpair.1 j.unpair.2)
  · change f j.unpair.1 j.unpair.2 = univ at h
    exact (hu _).1.not_univ (h ▸ hf j.unpair.1 j.unpair.2)
  let e := Fintype.equivFin s
  obtain ⟨n, hn⟩ := ht _ fun i ↦ (e.symm i).val
  refine ⟨_, mem_range_self (Nat.pair (Fintype.card s) n), fun x hx ↦ ?_⟩
  rw [Nat.unpair_pair]
  simpa only [Equiv.symm_apply_apply] using hn (e ⟨x, hx⟩)

end TopologyByExample.CoverGames
