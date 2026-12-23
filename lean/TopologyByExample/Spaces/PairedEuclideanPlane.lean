/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PairedSpace
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Complex.Cardinality
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Pairs of points of the plane

We choose an involution of the plane that moves only countably many points and such that the pairs
of a point and its partner are dense in the square of the plane. The space of its orbits is second
countable, strongly connected, path connected and locally path connected. It is of the second
category, and it is neither σ-compact nor countably metacompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace Cardinal

namespace TopologyByExample.PairedEuclideanPlane

/-- A pairing of the plane that moves only countably many points. -/
noncomputable def pairing : Pairing ℂ := Paired.exists_countable_pairing.choose

/-- The points that are moved. -/
def moved : Set ℂ := {z | pairing.partner z ≠ z}

theorem countable_moved : moved.Countable := Paired.exists_countable_pairing.choose_spec

/-- The space of orbits of the pairing. -/
abbrev Pairs := Paired pairing

theorem mk_pairs : #Pairs = 𝔠 := Paired.mk_eq_continuum mk_complex

instance : Nonempty Pairs := ⟨Paired.mk pairing 0⟩

instance : Nontrivial Pairs := by
  rw [← one_lt_iff_nontrivial, mk_pairs]
  exact one_lt_aleph0.trans aleph0_lt_continuum

/-! ### Paths -/

theorem one_lt_rank : 1 < Module.rank ℝ ℂ := by
  rw [Complex.rank_real_complex]
  exact Nat.one_lt_ofNat

theorem isPathConnected_ball_diff (c : ℂ) {r : ℝ} (hr : 0 < r) {S : Set ℂ} (hS : S.Countable) :
    IsPathConnected (Metric.ball c r \ S) := by
  let e := OpenPartialHomeomorph.univBall c r
  have hi : InjOn e univ := by
    rw [← OpenPartialHomeomorph.univBall_source c r]
    exact e.injOn
  have h := (Set.Countable.isPathConnected_compl_of_one_lt_rank one_lt_rank
    (hS.preimage_of_injOn (f := e) (hi.mono (subset_univ _)))).image
      (OpenPartialHomeomorph.continuous_univBall c r)
  convert h using 1
  have hb : e '' univ = Metric.ball c r := by
    rw [← OpenPartialHomeomorph.univBall_source c r, e.image_source_eq_target,
      OpenPartialHomeomorph.univBall_target c hr]
  ext z
  constructor
  · rintro ⟨hz, hzS⟩
    obtain ⟨w, -, rfl⟩ := hb ▸ hz
    exact ⟨w, hzS, rfl⟩
  · rintro ⟨w, hw, rfl⟩
    exact ⟨hb ▸ mem_image_of_mem _ (mem_univ w), hw⟩

/-- The quotient map is continuous on the set of all fixed points with one further point. -/
theorem continuousOn_mk (z : ℂ) : ContinuousOn (Paired.mk pairing) (insert z movedᶜ) := by
  intro w hw A hA
  change ∀ᶠ y in 𝓝[insert z movedᶜ] w, Paired.mk pairing y ∈ A
  obtain ⟨U, hU, hwU, hUA⟩ := Paired.mem_nhds_iff.1 hA
  have hw' := Paired.mk_mem_inside.1 hwU
  have key : ∀ y ∈ U, y ∉ moved → Paired.mk pairing y ∈ A := fun y hy hm ↦
    hUA (Paired.mk_mem_inside.2 ⟨hy, (not_not.1 hm : pairing.partner y = y).symm ▸ hy⟩)
  by_cases hwz : w = z
  · subst hwz
    filter_upwards [mem_nhdsWithin_of_mem_nhds (hU.mem_nhds hw'.1), self_mem_nhdsWithin]
      with y hy hy'
    rcases hy' with rfl | hy'
    exacts [hUA hwU, key y hy hy']
  · filter_upwards [mem_nhdsWithin_of_mem_nhds
      ((hU.inter isOpen_compl_singleton).mem_nhds ⟨hw'.1, hwz⟩), self_mem_nhdsWithin] with y hy hy'
    exact key y hy.1 (hy'.resolve_left hy.2)

/-- Inside a ball every orbit is joined to the orbits of the fixed points. -/
theorem joinedIn_ball {c : ℂ} {r : ℝ} {z w : ℂ} (hz : z ∈ Metric.ball c r)
    (hw : w ∈ Metric.ball c r) (hwm : w ∉ moved) :
    JoinedIn (insert (Paired.mk pairing z) (Paired.inside pairing (Metric.ball c r)))
      (Paired.mk pairing z) (Paired.mk pairing w) := by
  have hr : 0 < r := dist_nonneg.trans_lt hz
  have hp := isPathConnected_ball_diff c hr (countable_moved.mono
    (sdiff_subset : moved \ {z} ⊆ moved))
  have hs : Metric.ball c r \ (moved \ {z}) ⊆ insert z movedᶜ := fun y hy ↦ by
    by_cases h : y = z
    · exact .inl h
    · exact .inr fun hm ↦ hy.2 ⟨hm, h⟩
  have h := (hp.joinedIn z ⟨hz, fun h ↦ h.2 rfl⟩ w ⟨hw, fun h ↦ hwm h.1⟩).map
    ((continuousOn_mk z).mono hs)
  refine h.mono ?_
  rintro _ ⟨y, hy, rfl⟩
  rcases hs hy with rfl | hm
  · exact .inl rfl
  · exact .inr (Paired.mk_mem_inside.2 ⟨hy.1, (not_not.1 hm : pairing.partner y = y).symm ▸ hy.1⟩)

theorem exists_fixed (c : ℂ) {r : ℝ} (hr : 0 < r) : ∃ w ∈ Metric.ball c r, w ∉ moved :=
  (isPathConnected_ball_diff c hr countable_moved).nonempty

instance pathPreconnectedSpace : PathPreconnectedSpace Pairs := by
  refine ⟨fun p q ↦ ?_⟩
  obtain ⟨a, rfl⟩ := Paired.mk_surjective p
  obtain ⟨b, rfl⟩ := Paired.mk_surjective q
  obtain ⟨r, hr⟩ := exists_gt (max ‖a‖ ‖b‖)
  have ha : a ∈ Metric.ball (0 : ℂ) r := mem_ball_zero_iff.2 ((le_max_left _ _).trans_lt hr)
  have hb : b ∈ Metric.ball (0 : ℂ) r := mem_ball_zero_iff.2 ((le_max_right _ _).trans_lt hr)
  obtain ⟨w, hw, hwm⟩ := exists_fixed 0 (dist_nonneg.trans_lt ha)
  exact (joinedIn_ball ha hw hwm).joined.trans (joinedIn_ball hb hw hwm).joined.symm

instance locallyPathConnectedSpace : LocallyPathConnectedSpace Pairs := by
  refine ⟨fun q ↦ hasBasis_self.2 fun A hA ↦ ?_⟩
  obtain ⟨U, hU, hq, hUA⟩ := Paired.mem_nhds_iff.1 hA
  obtain ⟨a, rfl⟩ := Paired.mk_surjective q
  have ha := Paired.mk_mem_inside.1 hq
  obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.1 hU a ha.1
  obtain ⟨s, hs, hsU⟩ := Metric.isOpen_iff.1 hU _ ha.2
  let V := Metric.ball a r ∪ Metric.ball (pairing.partner a) s
  have hV : IsOpen V := Metric.isOpen_ball.union Metric.isOpen_ball
  have haV : Paired.mk pairing a ∈ Paired.inside pairing V := Paired.mk_mem_inside.2
    ⟨.inl (Metric.mem_ball_self hr), .inr (Metric.mem_ball_self hs)⟩
  refine ⟨_, (Paired.isOpen_inside hV).mem_nhds haV, ⟨_, haV, fun {p} hp ↦ ?_⟩,
    (Paired.inside_mono (union_subset hrU hsU)).trans hUA⟩
  obtain ⟨b, rfl⟩ := Paired.mk_surjective p
  have key {c : ℂ} {t : ℝ} (ht : 0 < t) (hc : Metric.ball c t ⊆ V)
      (hca : Paired.mk pairing c = Paired.mk pairing a) (hb : b ∈ Metric.ball c t) :
      JoinedIn (Paired.inside pairing V) (Paired.mk pairing a) (Paired.mk pairing b) := by
    obtain ⟨w, hw, hwm⟩ := exists_fixed c ht
    have h1 := joinedIn_ball (Metric.mem_ball_self ht) hw hwm
    rw [hca] at h1
    exact (h1.mono (insert_subset haV (Paired.inside_mono hc))).trans
      ((joinedIn_ball hb hw hwm).mono (insert_subset hp (Paired.inside_mono hc))).symm
  rcases (Paired.mk_mem_inside.1 hp).1 with hb | hb
  · exact key hr subset_union_left rfl hb
  · exact key hs subset_union_right (Paired.mk_partner a) hb

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Pairs := by
  rintro ⟨D, hD, hDd⟩
  have hD' : (Paired.mk pairing ⁻¹' D).Countable := by
    refine (hD.biUnion (t := fun q _ ↦ Paired.mk pairing ⁻¹' {q}) fun q _ ↦ ?_).mono
      fun z hz ↦ mem_iUnion₂.2 ⟨Paired.mk pairing z, hz, rfl⟩
    obtain ⟨a, rfl⟩ := Paired.mk_surjective q
    refine ((finite_singleton (pairing.partner a)).insert a).countable.mono fun z hz ↦ ?_
    exact Paired.mk_eq_mk.1 (show Paired.mk pairing z = Paired.mk pairing a from hz).symm
  have hp := Set.Countable.isPathConnected_compl_of_one_lt_rank one_lt_rank
    (countable_moved.union hD')
  have h := hp.image' ((continuousOn_mk 0).mono fun z hz ↦ .inr fun h ↦ hz (.inl h))
  have hs := hDd _ (by rintro _ ⟨z, hz, rfl⟩ h; exact hz (.inr h)) h.isConnected.isPreconnected
  have hu : ¬((moved ∪ Paired.mk pairing ⁻¹' D)ᶜ : Set ℂ).Subsingleton := fun h' ↦ by
    have hc := (countable_moved.union hD').union h'.countable
    rw [union_compl_self] at hc
    exact not_countable_complex hc
  obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.1 hu
  rcases Paired.mk_eq_mk.1 (hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)) with h' | h'
  · exact hxy h'.symm
  · exact hxy (h'.trans (not_not.1 fun hm ↦ hx (.inl hm))).symm

/-! ### Category and coverings -/

theorem not_isMeagre_univ : ¬IsMeagre (univ : Set Pairs) :=
  Paired.not_isMeagre_univ countable_moved

theorem not_t25Space : ¬T25Space Pairs := Paired.not_t25Space

theorem not_compactSpace : ¬CompactSpace Pairs := fun _ ↦ not_t25Space inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Pairs := fun _ ↦ by
  let K (n : ℕ) : Set ℂ := Paired.mk pairing ⁻¹' compactCovering Pairs n
  have hK (n : ℕ) : IsClosed (K n) := by
    have := Paired.isClosed_image_preimage (P := pairing) continuous_id
      (isCompact_compactCovering Pairs n)
    rwa [image_id] at this
  obtain ⟨n, z, hz⟩ := nonempty_interior_of_iUnion_of_closed hK (by
    rw [← preimage_iUnion, iUnion_compactCovering, preimage_univ])
  refine not_compactSpace ⟨?_⟩
  have hd : Dense (K n) := dense_iff_inter_open.2 fun V hV hVn ↦ by
    obtain ⟨w, hw, hwV⟩ := pairing.dense _ V isOpen_interior hV ⟨z, hz⟩ hVn
    refine ⟨_, hwV, ?_⟩
    have h : Paired.mk pairing w ∈ compactCovering Pairs n :=
      (interior_subset hw : w ∈ K n)
    rwa [← Paired.mk_partner w] at h
  have hu : K n = Set.univ := (hK n).closure_eq ▸ hd.closure_eq
  have : compactCovering Pairs n = Set.univ := by
    rw [← image_preimage_eq (compactCovering Pairs n) Paired.mk_surjective]
    change _ '' K n = _
    rw [hu, image_univ, Paired.mk_surjective.range_eq]
  exact this ▸ isCompact_compactCovering Pairs n

theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Pairs := by
  let W : Set ℂ := Metric.ball 0 1
  have hW : IsOpen W := Metric.isOpen_ball
  have hWn : W.Nonempty := ⟨0, Metric.mem_ball_self one_pos⟩
  have hB := isBasis_countableBasis ℂ
  obtain ⟨B, hBr⟩ := (countable_countableBasis ℂ).exists_eq_range
    ((hB.exists_subset_of_mem_open (mem_univ 0) isOpen_univ).imp fun _ h ↦ h.1)
  have hfar (k : ℕ) : IsOpen {z : ℂ | (k : ℝ) < ‖z‖} := isOpen_lt continuous_const continuous_norm
  have key (k : ℕ) : ∃ a : ℂ, ((B k.unpair.1 ∩ W).Nonempty → a ∈ B k.unpair.1 ∩ W) ∧
      (k : ℝ) < ‖pairing.partner a‖ := by
    have hk : {z : ℂ | (k : ℝ) < ‖z‖}.Nonempty := ⟨((k + 1 : ℝ) : ℂ), by
      rw [mem_ofPred_eq, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
      linarith⟩
    by_cases h : (B k.unpair.1 ∩ W).Nonempty
    · obtain ⟨a, ha, ha'⟩ := pairing.dense _ _ ((hB.isOpen (hBr ▸ mem_range_self _)).inter hW)
        (hfar k) h hk
      exact ⟨a, fun _ ↦ ha, ha'⟩
    · obtain ⟨a, -, ha'⟩ := pairing.dense _ _ hW (hfar k) hWn hk
      exact ⟨a, fun h' ↦ absurd h' h, ha'⟩
  choose a ha hak using key
  refine Paired.not_countablyMetacompactSpace countable_moved hW hWn (a := a)
    (fun n z hz ↦ ?_) fun x ↦ ?_
  · refine hB.mem_closure_iff.2 fun U hU hzU ↦ ?_
    obtain ⟨i, rfl⟩ := hBr ▸ hU
    have h := ha (Nat.pair i n)
    rw [Nat.unpair_pair] at h
    exact ⟨_, (h ⟨z, hzU, hz⟩).1, _, Nat.right_le_pair i n, rfl⟩
  · refine ⟨{z | ‖z‖ < ‖x‖ + 1}, (isOpen_lt continuous_norm continuous_const).mem_nhds
      (lt_add_one _), ?_⟩
    refine (finite_Iio ⌈‖x‖ + 1⌉₊).subset ?_
    rintro k ⟨_, rfl, hk⟩
    exact mem_Iio.2 (Nat.lt_ceil.2 ((hak k).trans hk))

end TopologyByExample.PairedEuclideanPlane
