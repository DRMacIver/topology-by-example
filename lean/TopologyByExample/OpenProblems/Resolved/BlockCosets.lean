/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlockBranches
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Homogeneity of a tree of blocks

Suppose that any point of the compact metric space `P` can be moved to any other point by a
homeomorphism of `P` which is a uniform limit of elements of `G`, and that it is close to the
identity if the two points are close to each other. We show that the tree of blocks `Y` is
homogeneous, and moreover that for each point `x₀` of the slice over `0` and each neighbourhood `E`
of the diagonal of `Y × Y`, all points near `x₀` are images of `x₀` under homeomorphisms of `Y`
whose graphs are contained in `E`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.BlockTree

namespace Dat

variable {P G : Type} [MetricSpace P] [Group G] {D : Dat P G}

private theorem exists_flip (s : Seq) : ∃ j : Seq ≃ₜ Seq, j zero = s := by
  let f : Seq → Seq := fun t i ↦ xor (t i) (s i)
  have hf : Continuous f := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := fun b ↦ xor b (s i))).comp (continuous_apply i)
  have hff (t : Seq) : f (f t) = t := funext fun i ↦ by simp [f]
  exact ⟨⟨⟨f, f, hff, hff⟩, hf, hf⟩, funext fun i ↦ by simp [f, zero]⟩

/-- Every point is the image of a point of the slice over `0` under a homeomorphism which changes
`ang` by a small amount only. -/
theorem exists_homeo_near [CompactSpace P] [Countable G] (y : D.Tree) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : D.Tree ≃ₜ D.Tree, (∃ p, H (D.base (zero, p)) = y) ∧
      ∀ z, dist (ang (H z)) (ang z) ≤ ε := by
  by_cases hy : Shallow y
  · obtain ⟨n, hn⟩ := hy
    induction n generalizing y ε with
    | zero =>
      cases hn with
      | base x =>
        obtain ⟨j, hj⟩ := exists_flip x.1
        exact ⟨shiftHomeo D j, ⟨x.2, by rw [shiftHomeo_base, hj]⟩, fun z ↦ by
          rw [ang_shiftHomeo, dist_self]
          exact hε.le⟩
    | succ n ih =>
      cases hn with
      | blk _ a y hy =>
        obtain ⟨ν, hν⟩ := exists_isNu (D := D) a (half_pos hε)
        obtain ⟨w, hw⟩ : blk a y ∈ range ν := by
          rw [hν.range_eq]
          exact ⟨y, rfl⟩
        have hw' : Rank n w := by
          rw [← hν.rank, hw]
          exact .blk n a y hy
        obtain ⟨H, ⟨p, hp⟩, hH⟩ := ih w (half_pos hε) hw'
        obtain ⟨η, hη1, hη2, hη3, hη4⟩ := exists_skip (D := D) a
        obtain ⟨K, hK⟩ := exists_homeo_split (D := D) (f := fun b ↦ if b then η else ν ∘ H)
          (by rintro (_ | _); exacts [hν.continuous.comp H.continuous, hη1])
          (by rintro (_ | _); exacts [hν.injective.comp H.injective, hη2])
          (by
            change range η = (range (ν ∘ H))ᶜ
            rw [hη3, H.surjective.range_comp, hν.range_eq])
        refine ⟨K, ⟨p, ?_⟩, fun z ↦ ?_⟩
        · have h1 := hK false (D.base (zero, p))
          rw [shift_base, hit_zero] at h1
          rw [h1, ← hw, ← hp]
          rfl
        · have h1 : z ∈ range (shift D _ (continuous_hit 0 (lev z 0)) (hit_injective _ _)) := by
            rw [range_shift, mem_preimage, mem_range_hit]
            exact ⟨fun i hi ↦ absurd hi (Nat.not_lt_zero i), rfl⟩
          obtain ⟨w, hw⟩ := h1
          rw [← hw, hK, ang_shift]
          cases lev z 0
          · change dist (ang (ν (H w))) (ang w) ≤ ε
            have h2 := hν.near (H w)
            have h3 := hH w
            have h4 := dist_triangle (ang (ν (H w))) (ang (H w)) (ang w)
            linarith
          · change dist (ang (η w)) (ang w) ≤ ε
            rw [ang, hη4]
            change dist (ang w) (ang w) ≤ ε
            rw [dist_self]
            exact hε.le
  · obtain ⟨H, h1, h2⟩ := exists_homeo_deep hy (half_pos hε)
    exact ⟨H, h1, fun z ↦ (h2 z).trans (by linarith)⟩

variable (D) in
/-- The points of `P` can be moved to each other by uniform limits of elements of `G`, and points
close to each other by homeomorphisms close to the identity. -/
@[expose] def Moves : Prop :=
  ∀ p p' : P, ∃ ρ : P ≃ₜ P, ρ p = p' ∧ (∀ ε > 0, ∃ g : G, ∀ q, dist (D.act g q) (ρ q) < ε) ∧
    ∀ q, dist (ρ q) q ≤ dist p' p

/-- The tree of blocks is homogeneous. -/
theorem Moves.exists_homeo [CompactSpace P] [Countable G] (hD : Moves D) (y y' : D.Tree) :
    ∃ H : D.Tree ≃ₜ D.Tree, H y = y' := by
  obtain ⟨H, ⟨p, hp⟩, -⟩ := exists_homeo_near y one_pos
  obtain ⟨H', ⟨p', hp'⟩, -⟩ := exists_homeo_near y' one_pos
  obtain ⟨ρ, h1, h2, h3⟩ := hD p p'
  obtain ⟨K, hK, -⟩ := exists_homeo_slice (D := D) ρ h2 (ε := dist p' p + 1)
    (by positivity) fun q ↦ (h3 q).trans (by linarith)
  refine ⟨(H.symm.trans K).trans H', ?_⟩
  change H' (K (H.symm y)) = y'
  rw [← hp, H.symm_apply_apply, hK, h1, hp']

/-- The slice over `0` has small neighbourhoods which are copies of the tree of blocks. -/
theorem exists_core_nhds [CompactSpace P] {O : P → Set D.Tree}
    (hO : ∀ p, O p ∈ 𝓝 (D.base (zero, p))) :
    ∃ ζ : D.Tree → D.Tree, Continuous ζ ∧ Function.Injective ζ ∧ IsOpen (range ζ) ∧
      (∀ z, ang (ζ z) = ang z) ∧ (∀ p, ζ (D.base (zero, p)) = D.base (zero, p)) ∧
      ∃ δ > 0, ∀ q, ∃ p, ∀ z, dist (ang z) q < δ → ζ z ∈ O p := by
  have h1 (p : P) : ∃ n : ℕ, ∃ δ > 0, ∃ J : Set (Adr G), J.Finite ∧ ∀ y : D.Tree,
      lev y ∈ range (pre n) → dist (ang y) p < δ + δ → (∀ a ∈ J, y ∉ range (blk a)) → y ∈ O p := by
    obtain ⟨U, hU, J, hJ, h⟩ := exists_nhds_base (hO p)
    rw [nhds_prod_eq, mem_prod_iff] at hU
    obtain ⟨A, hA, B, hB, hAB⟩ := hU
    obtain ⟨δ, hδ, hδB⟩ := Metric.mem_nhds_iff.1 hB
    obtain ⟨n, hn⟩ : ∃ n, range (pre n) ⊆ A := by
      rw [nhds_pi, Filter.mem_pi] at hA
      obtain ⟨I, hI, s, hs, hsA⟩ := hA
      obtain ⟨n, hn⟩ := hI.bddAbove
      refine ⟨n + 1, fun t ht ↦ hsA fun i hi ↦ ?_⟩
      rw [mem_range_pre.1 ht i (Nat.lt_succ_of_le (hn hi))]
      exact mem_of_mem_nhds (hs i)
    exact ⟨n, δ / 2, half_pos hδ, J, hJ, fun y h2 h3 h4 ↦
      h y (hAB ⟨hn h2, hδB (by rw [add_halves] at h3; exact h3)⟩) h4⟩
  choose n δ hδ J hJ h2 using h1
  obtain ⟨t, -, ht⟩ := isCompact_univ.elim_nhds_subcover (fun p ↦ Metric.ball p (δ p))
    fun p _ ↦ Metric.ball_mem_nhds p (hδ p)
  let J' : Set (Adr G) := ⋃ p ∈ t, J p
  have hJ' : J'.Finite := t.finite_toSet.biUnion fun p _ ↦ hJ p
  obtain ⟨m, hm⟩ : ∃ m, ∀ a ∈ J', a.1 ≠ zero → a.1 ∉ range (pre m) := by
    have h3 (a : Adr G) : ∃ m, a.1 ≠ zero → a.1 ∉ range (pre m) := by
      by_cases ha : a.1 = zero
      · exact ⟨0, fun h ↦ absurd ha h⟩
      · obtain ⟨m, hm⟩ := exists_mem_range_hit ha
        refine ⟨m + 1, fun _ h ↦ ?_⟩
        have h3 := mem_range_pre.1 h m (Nat.lt_succ_self m)
        rw [(mem_range_hit.1 hm).2] at h3
        cases h3
    choose m hm using h3
    obtain ⟨M, hM⟩ := (hJ'.image m).bddAbove
    refine ⟨M, fun a ha h h3 ↦ hm a h ?_⟩
    rw [mem_range_pre] at h3 ⊢
    exact fun i hi ↦ h3 i (hi.trans_le (hM ⟨a, ha, rfl⟩))
  let N : ℕ := max m (t.sup n)
  have hanti {i k : ℕ} (hik : i ≤ k) {s : Seq} (hs : s ∈ range (pre k)) : s ∈ range (pre i) := by
    rw [mem_range_pre] at hs ⊢
    exact fun l hl ↦ hs l (hl.trans_le hik)
  obtain ⟨ζ, h3, h4, h5, h6, h7, h8, h9⟩ := exists_core (D := D) zero (continuous_pre N)
    (pre_injective N) (pre_zero N) (isOpen_range_pre N) hJ'
  obtain ⟨d, hd, hd'⟩ : ∃ d > 0, ∀ p ∈ t, d ≤ δ p := by
    rcases t.eq_empty_or_nonempty with rfl | hne
    · exact ⟨1, one_pos, fun p hp ↦ absurd hp (Finset.notMem_empty p)⟩
    · refine ⟨t.inf' hne δ, ?_, fun p hp ↦ Finset.inf'_le _ hp⟩
      exact (Finset.lt_inf'_iff hne).2 fun p _ ↦ hδ p
  refine ⟨ζ, h3, h4, h5, h6, h8, d, hd, fun q ↦ ?_⟩
  obtain ⟨p, hp, hq⟩ := mem_iUnion₂.1 (ht (mem_univ q))
  refine ⟨p, fun z hz ↦ h2 p _ ?_ ?_ fun a ha ↦ ?_⟩
  · rw [h7]
    exact hanti ((Finset.le_sup hp).trans (le_max_right m _)) ⟨_, rfl⟩
  · rw [h6]
    have h10 := dist_triangle (ang z) q p
    have h11 := hd' p hp
    have h12 : dist q p < δ p := hq
    linarith
  · have ha' : a ∈ J' := mem_iUnion₂.2 ⟨p, hp, ha⟩
    by_cases h10 : a.1 = zero
    · exact h9 a ha' h10 z
    · rintro ⟨w, hw⟩
      refine hm a ha' h10 (hanti (le_max_left m (t.sup n)) ?_)
      rw [← lev_blk a w, hw, h7]
      exact ⟨_, rfl⟩

/-- A homeomorphism of an open copy of a compact space extends by the identity. -/
private theorem exists_extend {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {ζ : X → X} (hc : Continuous ζ) (hi : Function.Injective ζ) (ho : IsOpen (range ζ))
    (h : X ≃ₜ X) : ∃ H : X ≃ₜ X, (∀ z, H (ζ z) = ζ (h z)) ∧ ∀ x ∉ range ζ, H x = x := by
  classical
  have hz (g : X ≃ₜ X) : ∃ f : X → X, Continuous f ∧ (∀ z, f (ζ z) = ζ (g z)) ∧
      ∀ x ∉ range ζ, f x = x := by
    let f (x : X) : X := if hx : x ∈ range ζ then ζ (g hx.choose) else x
    have h1 (z : X) : f (ζ z) = ζ (g z) := by
      have hx : ζ z ∈ range ζ := ⟨z, rfl⟩
      simp only [f, hx, dite_true]
      rw [hi hx.choose_spec]
    have h2 (x : X) (hx : x ∉ range ζ) : f x = x := by simp only [f, hx, dite_false]
    refine ⟨f, continuous_iff_continuousAt.2 fun x ↦ ?_, h1, h2⟩
    by_cases hx : x ∈ range ζ
    · obtain ⟨z, rfl⟩ := hx
      have h3 : IsOpenEmbedding ζ := ⟨(hc.isClosedEmbedding hi).isEmbedding, ho⟩
      rw [← h3.continuousAt_iff]
      exact ((hc.comp g.continuous).congr fun z ↦ (h1 z).symm).continuousAt
    · have h3 : (range ζ)ᶜ ∈ 𝓝 x := (isCompact_range hc).isClosed.isOpen_compl.mem_nhds hx
      refine continuousAt_id.congr ?_
      filter_upwards [h3] with x' hx'
      exact (h2 x' hx').symm
  obtain ⟨f, hf, h1, h2⟩ := hz h
  obtain ⟨f', hf', h1', h2'⟩ := hz h.symm
  have h3 (x : X) : f' (f x) = x := by
    by_cases hx : x ∈ range ζ
    · obtain ⟨z, rfl⟩ := hx
      rw [h1, h1', h.symm_apply_apply]
    · rw [h2 x hx, h2' x hx]
  have h4 (x : X) : f (f' x) = x := by
    by_cases hx : x ∈ range ζ
    · obtain ⟨z, rfl⟩ := hx
      rw [h1', h1, h.apply_symm_apply]
    · rw [h2' x hx, h2 x hx]
  exact ⟨⟨⟨f, f', h3, h4⟩, hf, hf'⟩, h1, h2⟩

/-- Points near a point of the slice over `0` are its images under small homeomorphisms. -/
theorem Moves.exists_small [CompactSpace P] [Countable G] (hD : Moves D) (p₀ : P)
    {E : Set (D.Tree × D.Tree)} (hE : IsOpen E) (hE' : ∀ x, (x, x) ∈ E) :
    ∀ᶠ y in 𝓝 (D.base (zero, p₀)), ∃ H : D.Tree ≃ₜ D.Tree, H (D.base (zero, p₀)) = y ∧
      ∀ x, (x, H x) ∈ E := by
  have h1 (p : P) : ∃ O ∈ 𝓝 (D.base (zero, p)), O ×ˢ O ⊆ E := by
    have h2 := hE.mem_nhds (hE' (D.base (zero, p)))
    rw [nhds_prod_eq, mem_prod_iff] at h2
    obtain ⟨A, hA, B, hB, h⟩ := h2
    exact ⟨A ∩ B, inter_mem hA hB, fun x hx ↦ h ⟨hx.1.1, hx.2.2⟩⟩
  choose O hO hOE using h1
  obtain ⟨ζ, h2, h3, h4, h5, h6, δ, hδ, h7⟩ := exists_core_nhds hO
  have hε : 0 < δ / 10 := by positivity
  have h8 : range ζ ∩ ang ⁻¹' Metric.ball p₀ (δ / 10) ∈ 𝓝 (D.base (zero, p₀)) := by
    refine inter_mem (h4.mem_nhds ⟨_, h6 p₀⟩) (continuous_ang.continuousAt.preimage_mem_nhds ?_)
    rw [ang_base]
    exact Metric.ball_mem_nhds _ hε
  filter_upwards [h8]
  rintro _ ⟨⟨w, rfl⟩, hw⟩
  have hw' : dist (ang w) p₀ < δ / 10 := by
    rw [← h5 w]
    exact hw
  obtain ⟨H, ⟨p, hp⟩, hH⟩ := exists_homeo_near w hε
  have hp' : dist p p₀ ≤ 2 * (δ / 10) := by
    have h9 := hH (D.base (zero, p))
    rw [hp, ang_base] at h9
    have h10 := dist_triangle_left p p₀ (ang w)
    dsimp only at h9
    linarith
  obtain ⟨ρ, h9, h10, h11⟩ := hD p₀ p
  obtain ⟨K, hK, hK'⟩ := exists_homeo_slice (D := D) ρ h10 (ε := 2 * (δ / 10)) (by positivity)
    fun q ↦ (h11 q).trans hp'
  obtain ⟨M, hM, hM'⟩ := exists_extend h2 h3 h4 (K.trans H)
  refine ⟨M, ?_, fun x ↦ ?_⟩
  · nth_rewrite 1 [← h6 p₀]
    rw [hM]
    change ζ (H (K _)) = _
    rw [hK, h9, hp]
  · by_cases hx : x ∈ range ζ
    · obtain ⟨z, rfl⟩ := hx
      obtain ⟨p', hp'⟩ := h7 (ang z)
      refine hOE p' ⟨hp' z (by rwa [dist_self]), ?_⟩
      change M (ζ z) ∈ _
      rw [hM]
      refine hp' _ ?_
      have h12 := hH (K z)
      have h13 := hK' z
      have h14 := dist_triangle (ang (H (K z))) (ang (K z)) (ang z)
      change dist (ang (H (K z))) (ang z) < δ
      linarith
    · rw [hM' x hx]
      exact hE' x

end Dat

end TopologyByExample.OpenProblems.Resolved.BlockTree
