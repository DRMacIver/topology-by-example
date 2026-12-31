/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseCubePatches
public import TopologyByExample.Theorems.TinyBundle004
public import Mathlib.Topology.Baire.Lemmas

/-!
# Baire dense subspaces of uncountable cubes fail monotone normality

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DenseCube

noncomputable section

open Cardinal

variable {I D : Type} [TopologicalSpace D] [DiscreteTopology D] [Nontrivial D]
  {S : Set (I → D)} [BaireSpace S]

/-- Baire category supplies a point with infinitely many disagreements
along the indicated coordinates, subject to finitely many constraints. -/
private theorem oscillate (hd : Dense S) (x : S) (R : Finset I) (e : ℕ ↪ I) :
    ∃ y ∈ patch S x.val R, ∀ N, ∃ n ≥ N, y.val (e n) ≠ x.val (e n) := by
  classical
  let U (N : ℕ) := ⋃ n ≥ N, (patch S x.val {e n})ᶜ
  have ho (N) : IsOpen (U N) := by
    exact isOpen_iUnion fun n => isOpen_iUnion fun _ =>
      (clopen (S := S) x.val {e n}).isClosed.isOpen_compl
  have hd' (N) : Dense (U N) := by
    refine dense_iff_inter_open.mpr fun V hv ⟨z, hz⟩ => ?_
    obtain ⟨F, hf⟩ := refine hv hz
    have hfin : (e ⁻¹' (F : Set I)).Finite := F.finite_toSet.preimage e.injective.injOn
    obtain ⟨n, hn, hn'⟩ := (Set.Ici_infinite N).exists_notMem_finite hfin
    obtain ⟨d, hne⟩ := exists_ne (x.val (e n))
    obtain ⟨y, hy, hy'⟩ := overlap hd z.val (fun _ => d) F {e n} (by
      intro i hi he
      rw [Finset.mem_singleton] at he
      exact (hn' (show e n ∈ F from he ▸ hi)).elim)
    exact ⟨y, hf hy, mem_iUnion₂.mpr ⟨n, hn, fun hc =>
      hne ((hy' _ (Finset.mem_singleton_self _)).symm.trans
        (hc _ (Finset.mem_singleton_self _)))⟩⟩
  obtain ⟨y, hy, hy'⟩ := (dense_iInter_of_isOpen_nat ho hd').inter_open_nonempty
    (patch S x.val R) (clopen _ _).2 ⟨x, fun _ _ => rfl⟩
  refine ⟨y, hy, fun N => ?_⟩
  obtain ⟨n, hn, he⟩ := mem_iUnion₂.mp (mem_iInter.mp hy' N)
  exact ⟨n, hn, fun he' => he (by simpa [patch] using he')⟩

/-- For the selected sequence of supports, any finite test eventually meets
the supports only in the root. -/
private theorem thin (hI : ℵ₁ ≤ #I) (F : I → Finset I) :
    ∃ (e : ℕ ↪ I) (R : Finset I), ∀ H : Finset I,
      ∀ᶠ n in atTop, ∀ i ∈ H, i ∈ F (e n) → i ∈ R := by
  classical
  have hu : ℵ₁ ≤ #(↥(univ : Set I)) := by rwa [mk_univ]
  obtain ⟨T, _, ht, R, _, hpair⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one hu F
  have : Uncountable T := aleph0_lt_mk_iff.mp (aleph0_lt_aleph_one.trans_le ht)
  let a := Infinite.natEmbedding T
  refine ⟨a.trans (Function.Embedding.subtype _), R, fun H =>
    (eventually_all_finset H).mpr fun i _ => ?_⟩
  by_cases hr : i ∈ R
  · exact Eventually.of_forall fun _ _ => hr
  by_cases he : ∃ n, i ∈ F (a n).val
  · obtain ⟨m, hm⟩ := he
    filter_upwards [eventually_gt_atTop m] with n hn hi
    exact (Finset.disjoint_left.mp (hpair (a m).property (a n).property
      (fun h => hn.ne (a.injective (Subtype.ext h))))
      (Finset.mem_sdiff.mpr ⟨hm, hr⟩) (Finset.mem_sdiff.mpr ⟨hi, hr⟩)).elim
  exact Eventually.of_forall fun n hi => (he ⟨n, hi⟩).elim

/-- At any point shrink all the one-coordinate neighbourhoods. The Δ-system
lemma and the Baire property prevent the cross membership rule from holding. -/
theorem not_monotonicallyNormal (hI : ℵ₁ ≤ #I) (hd : Dense S) :
    ¬MonotonicallyNormalSpace S := by
  classical
  intro h
  obtain ⟨m, hm, hc⟩ := h.operator
  let U (x : S) (i : I) := patch S x.val {i}
  have hu (x : S) (i : I) : IsOpen (U x i) := (clopen _ _).2
  have hx (x : S) (i : I) : x ∈ U x i := fun _ _ => rfl
  have ht (x : S) (i : I) := hm x _ (hu x i) (hx x i)
  choose F hf using fun (x : S) (i : I) => refine (ht x i).1 (ht x i).2
  obtain ⟨z, hz⟩ := hd.nonempty
  let x : S := ⟨z, hz⟩
  obtain ⟨e, R, he⟩ := thin hI (F x)
  obtain ⟨y, hy, hy'⟩ := oscillate hd x R e
  obtain ⟨j, _, hj⟩ := hy' 0
  obtain ⟨N, hn⟩ := eventually_atTop.1 (he (F y (e j)))
  obtain ⟨n, hN, hne⟩ := hy' N
  obtain ⟨w, hw, hw'⟩ := overlap hd x.val y.val (F x (e n)) (F y (e j))
    (fun i hi hi' => (hy i (hn n hN i hi' hi)).symm)
  rcases hc x _ (hu x (e n)) (hx x _) y _ (hu y (e j)) (hx y _)
      ⟨w, hf _ _ hw, hf _ _ hw'⟩ with hxy | hyx
  · exact hj (hxy _ (Finset.mem_singleton_self _)).symm
  · exact hne (hyx _ (Finset.mem_singleton_self _))

end

end TopologyByExample.DenseCube
