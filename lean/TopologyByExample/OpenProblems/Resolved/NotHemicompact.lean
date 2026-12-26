/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.OpenProblems.Resolved.CubeMatch
import TopologyByExample.OpenProblems.Resolved.PointFilterSpace

/-!
# A space which is `t`-equivalent to a convergent sequence and not hemicompact

Let `X` be the metric fan together with a sequence which converges to its vertex: a countable
metrizable space with one point which is not isolated. Then `C_p(X)` is homeomorphic to `C_p(K)`,
where `K` is a convergent sequence, but `X` is not hemicompact. Both function spaces are products of
the real line and a space of sequences which tend to zero along a filter. After a change of the
coordinates the latter spaces are subsets of the Hilbert cube, and there is a homeomorphism of the
Hilbert cube which exchanges them.

This is a special case of a theorem of T. Dobrowolski, S. P. Gul'ko and J. Mogilski (*Function
spaces homeomorphic to the countable product of ℓ₂^f*, Topology Appl. 34 (1990), 153–160), by
which the spaces `C_p(X)` for countable metrizable spaces `X` that are not discrete are
homeomorphic. It answers a question of Arhangel'skii.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.NotHemicompact

open CubeMatch PointFilterSpace

/-- The filter which is defined by a function on the coordinates. -/
private abbrev fil (p : ℕ → ℕ) : Filter ℕ := comap p atTop

private theorem fil_le (p : ℕ → ℕ) : fil p ≤ cofinite := by
  refine le_cofinite_iff_compl_singleton_mem.2 fun j ↦ ?_
  exact mem_of_superset (preimage_mem_comap (Ioi_mem_atTop (p j)))
    fun i (hi : p j < p i) h ↦ hi.ne (congrArg p h).symm

private theorem mem_good_iff {p : ℕ → ℕ} {x : Cube} :
    x ∈ Good p ↔ (∀ j, Inner (x j)) ∧ Tendsto x (fil p) (𝓝 mid) := by
  refine and_congr_right fun _ ↦ ?_
  rw [Metric.tendsto_nhds]
  have h (j : ℕ) : dist (x j) mid = |(x j : ℝ)| := by
    rw [Subtype.dist_eq, Real.dist_eq]
    simp [mid]
  simp only [h, eventually_comap, eventually_atTop]
  constructor
  · intro h ε hε
    obtain ⟨n, hn⟩ := h (ε / 2) (half_pos hε)
    exact ⟨n, fun _ hb j hj ↦ (hn j (hj ▸ hb)).trans_lt (half_lt_self hε)⟩
  · intro h ε hε
    obtain ⟨n, hn⟩ := h ε hε
    exact ⟨n, fun j hj ↦ (hn _ hj j rfl).le⟩

private theorem continuous_shift : Continuous fun t : ℝ ↦ add t mid :=
  continuous_add.comp (f := fun t : ℝ ↦ (t, mid)) (continuous_id.prodMk continuous_const)

private theorem tendsto_shift_iff {l : Filter ℕ} {x : ℕ → Seg} (hx : ∀ j, Inner (x j)) :
    Tendsto (fun j ↦ val (x j)) l (𝓝 0) ↔ Tendsto x l (𝓝 mid) := by
  constructor
  · intro h
    have h1 := (continuous_shift.tendsto 0).comp h
    rw [CubeMatch.add_zero] at h1
    exact h1.congr fun j ↦ add_val (hx j)
  · intro h
    have h1 : Continuous fun y : {y : Seg // Inner y} ↦ val y :=
      continuous_val continuous_subtypeVal fun y ↦ y.property
    have h2 : Tendsto (fun j ↦ (⟨x j, hx j⟩ : {y : Seg // Inner y})) l (𝓝 ⟨mid, inner_mid⟩) :=
      tendsto_subtype_rng.2 h
    have h3 : val mid = 0 := by
      have := val_add 0
      rwa [CubeMatch.add_zero] at this
    exact h3 ▸ (h1.tendsto ⟨mid, inner_mid⟩).comp h2

/-- The function space is a product of the real line and a subset of the Hilbert cube. -/
private noncomputable def chart (p : ℕ → ℕ) : CpSpace (Pt (fil p)) ≃ₜ ℝ × Good p where
  toFun f := (f.val infty, ⟨fun j ↦ add (f.val (pt j) - f.val infty) mid, by
    refine mem_good_iff.2 ⟨fun j ↦ inner_add inner_mid, (tendsto_shift_iff fun j ↦
      inner_add inner_mid).1 ?_⟩
    simp only [val_add]
    have h := (continuous_iff.1 f.property).sub_const (f.val infty)
    rwa [sub_self] at h⟩)
  invFun q := ⟨fun x : Option ℕ ↦ x.elim q.1 fun j ↦ val (q.2.val j) + q.1, by
    refine continuous_iff.2 ?_
    have h := ((tendsto_shift_iff (mem_good_iff.1 q.2.property).1).2
      (mem_good_iff.1 q.2.property).2).add_const q.1
    rw [zero_add] at h
    exact h⟩
  left_inv f := Subtype.ext (funext fun x ↦ by
    rcases PointFilterSpace.cases x with rfl | ⟨j, rfl⟩
    · rfl
    · change val (add (f.val (pt j) - f.val infty) mid) + f.val infty = f.val (pt j)
      rw [val_add, sub_add_cancel])
  right_inv q := by
    refine Prod.ext rfl (Subtype.ext (funext fun j ↦ ?_))
    change add (val (q.2.val j) + q.1 - q.1) mid = q.2.val j
    rw [add_sub_cancel_right, add_val (q.2.property.1 j)]
  continuous_toFun := by
    have h (x : Pt (fil p)) : Continuous fun f : CpSpace (Pt (fil p)) ↦ f.val x :=
      (continuous_apply x).comp continuous_subtypeVal
    exact (h infty).prodMk (Continuous.subtype_mk (continuous_pi fun j ↦
      continuous_shift.comp ((h (pt j)).sub (h infty))) _)
  continuous_invFun := by
    have h : Continuous fun (q : ℝ × Good p) (x : Option ℕ) ↦
        x.elim q.1 fun j ↦ val (q.2.val j) + q.1 := by
      refine continuous_pi fun x ↦ ?_
      rcases x with _ | j
      · exact continuous_fst
      · exact (continuous_val ((continuous_apply j).comp (continuous_subtypeVal.comp
          continuous_snd)) fun q ↦ q.2.property.1 j).add continuous_fst
    exact Continuous.subtype_mk h _

/-- The number of the leg of the fan on the first row, the number of the coordinate elsewhere. -/
private def leg (j : ℕ) : ℕ := if row j = 0 then j.unpair.2.unpair.1 else j

private theorem leg_pair (a b : ℕ) : leg (Nat.pair 0 (Nat.pair a b)) = a := by
  simp only [leg, row, Nat.unpair_pair, ite_true]

private theorem tendsto_pt {p : ℕ → ℕ} {u : ℕ → ℕ} (hu : Tendsto (p ∘ u) atTop atTop) :
    Tendsto (fun n ↦ (pt (u n) : Pt (fil p))) atTop (𝓝 infty) :=
  tendsto_nhds.2 fun _ hU hx ↦ tendsto_comap_iff.2 hu (isOpen_iff.1 hU hx)

private theorem compactSpace_sequence : CompactSpace (Pt (fil id)) := by
  have h := (tendsto_pt (p := id) (u := id) tendsto_id).isCompact_insert_range
  refine ⟨h.of_isClosed_subset isClosed_univ fun x _ ↦ ?_⟩
  rcases PointFilterSpace.cases x with rfl | ⟨j, rfl⟩
  · exact mem_insert _ _
  · exact .inr ⟨j, rfl⟩

private theorem not_isHemicompact : ¬ TkachukCpVol4.IsHemicompact (Pt (fil leg)) := by
  rintro ⟨K, hK, hcof⟩
  have h1 (n : ℕ) : ∃ b, (pt (Nat.pair 0 (Nat.pair n b)) : Pt (fil leg)) ∉ K n := by
    by_contra! h
    let S : Set (Pt (fil leg)) := range fun b ↦ pt (Nat.pair 0 (Nat.pair n b))
    have hS : IsClosed S := by
      refine (isClosed_iff_of_notMem ?_).2 ?_
      · rintro ⟨b, hb⟩
        exact pt_ne_infty _ hb
      · refine mem_of_superset (preimage_mem_comap (Ioi_mem_atTop n)) ?_
        rintro j (hj : n < leg j) ⟨b, hb⟩
        rw [← pt_injective hb, leg_pair] at hj
        exact lt_irrefl _ hj
    have hS' : IsCompact S := (hK n).of_isClosed_subset hS (range_subset_iff.2 h)
    obtain ⟨t, ht⟩ := hS'.elim_finite_subcover (fun j : ℕ ↦ {(pt j : Pt (fil leg))})
      (fun j ↦ isOpen_of_notMem fun h ↦ pt_ne_infty j (mem_singleton_iff.1 h).symm) (by
        rintro _ ⟨b, rfl⟩
        exact mem_iUnion.2 ⟨_, rfl⟩)
    refine infinite_range_of_injective (f := fun b ↦ Nat.pair 0 (Nat.pair n b)) (fun a b hab ↦
      (Nat.pair_eq_pair.1 (Nat.pair_eq_pair.1 hab).2).2) (t.finite_toSet.subset ?_)
    rintro _ ⟨b, rfl⟩
    obtain ⟨j, hj, hbj⟩ := mem_iUnion₂.1 (ht ⟨b, rfl⟩)
    change Nat.pair 0 (Nat.pair n b) ∈ (t : Set ℕ)
    rwa [pt_injective (mem_singleton_iff.1 hbj)]
  choose b hb using h1
  have h2 : Tendsto (fun n ↦ (pt (Nat.pair 0 (Nat.pair n (b n))) : Pt (fil leg))) atTop
      (𝓝 infty) :=
    tendsto_pt (u := fun n ↦ Nat.pair 0 (Nat.pair n (b n)))
      (tendsto_id.congr fun n ↦ (leg_pair n (b n)).symm)
  obtain ⟨n, hn⟩ := hcof _ h2.isCompact_insert_range
  exact hb n (hn (.inr ⟨n, rfl⟩))

/-- **TBE-OP-2330**, negative answer. -/
theorem op2330 : ¬ TkachukCpVol4.TEquivToCompactIsHemicompact := by
  intro h
  have h1 := t35Space (fil_le leg)
  have h2 := t35Space (fil_le id)
  have h3 := compactSpace_sequence
  obtain ⟨H, hH⟩ := exists_match (p := leg) (p' := id)
    (fun j hj ↦ ite_eq_right (Nat.one_le_iff_ne_zero.1 hj)) fun _ _ ↦ rfl
  have hG : Good leg = H ⁻¹' Good id := ext hH
  let e : Good leg ≃ₜ Good id := H.sets hG
  exact not_isHemicompact (h _ _ h1 h2 h3 inferInstance
    ⟨(chart leg).trans (((Homeomorph.refl ℝ).prodCongr e).trans (chart id).symm)⟩)

end TopologyByExample.OpenProblems.Resolved.NotHemicompact

end
