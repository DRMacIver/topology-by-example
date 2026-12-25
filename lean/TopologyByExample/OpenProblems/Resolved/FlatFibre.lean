/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.DyadicTower
import TopologyByExample.OpenProblems.Resolved.HigsonCorona
import TopologyByExample.OpenProblems.Resolved.RemainderStars

/-!
# A fibre of a Higson corona without weak P-points

Banakh and Protasov ask whether for every metrizable finitary coarse structure on `ℕ` the fibre of
the Higson corona over a weak P-point contains a weak P-point of `ℕ*`. We show that the continuum
hypothesis implies a negative answer.

We use the coarse structure of the ultrametric on `ℕ` whose balls are the dyadic blocks. Let `A ξ`
be the sequence of sets of `DyadicTower`, and let `C` be the set of all free ultrafilters which
contain all `A ξ`. The indicator functions of the sets `A ξ` are slowly oscillating, and all points
of `C` have the same limits along slowly oscillating functions. So `C` is a fibre, over a point `y`.
As the sequence has length `ω₁`, the point `y` is not in the closure of a countable set of other
points. If `p` is in `C`, it is in the closure of the set of its images under the maps
`x ↦ x xor j`, `j ≠ 0`, which are different from `p`. So `p` is not a weak P-point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FlatFibre

open QagtPartQ3 DyadicTower RemainderStars

/-- The coarse structure of the dyadic ultrametric. -/
@[expose] def dyadic : Set (Set (ℕ × ℕ)) := {E | ∃ k, E ⊆ {p | p.1 / 2 ^ k = p.2 / 2 ^ k}}

theorem isFinitary_dyadic : IsFinitaryCoarseNat dyadic := by
  have hle {k n : ℕ} (hkn : k ≤ n) :
      {p : ℕ × ℕ | p.1 / 2 ^ k = p.2 / 2 ^ k} ⊆ {p | p.1 / 2 ^ n = p.2 / 2 ^ n} :=
    fun p hp ↦ div_eq_of_le hkn hp
  refine ⟨⟨⟨0, ?_⟩, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · intro p hp
    change p.1 / 2 ^ 0 = p.2 / 2 ^ 0
    rw [show p.1 = p.2 from hp]
  · rintro E ⟨k, hk⟩ F hF
    exact ⟨k, hF.trans hk⟩
  · rintro E ⟨k, hk⟩ F ⟨n, hn⟩
    exact ⟨max k n, union_subset (hk.trans (hle (le_max_left _ _)))
      (hn.trans (hle (le_max_right _ _)))⟩
  · rintro E ⟨k, hk⟩
    exact ⟨k, fun p hp ↦ (hk hp).symm⟩
  · rintro E ⟨k, hk⟩ F ⟨n, hn⟩
    refine ⟨max k n, ?_⟩
    rintro p ⟨z, h1, h2⟩
    exact (hle (le_max_left k n) (hk h1)).trans (hle (le_max_right k n) (hn h2))
  · intro x y
    refine ⟨x + y, singleton_subset_iff.2 ?_⟩
    have := Nat.lt_two_pow_self (n := x + y)
    change x / 2 ^ (x + y) = y / 2 ^ (x + y)
    rw [Nat.div_eq_of_lt (by omega), Nat.div_eq_of_lt (by omega)]
  · rintro E ⟨k, hk⟩
    have key {S : Set ℕ} {x : ℕ} (hS : S ⊆ block k (x / 2 ^ k)) :
        S.Finite ∧ S.ncard ≤ 2 ^ k := by
      have h1 : S ⊆ (Finset.Ico (x / 2 ^ k * 2 ^ k) (x / 2 ^ k * 2 ^ k + 2 ^ k) : Finset ℕ) := by
        intro y hy
        have h2 : y / 2 ^ k = x / 2 ^ k := hS hy
        rw [Finset.coe_Ico, mem_Ico, ← h2]
        exact ⟨Nat.div_mul_le_self _ _, Nat.lt_div_mul_add (Nat.two_pow_pos k)⟩
      refine ⟨(finite_block _ _).subset hS, (ncard_le_ncard h1 (Finset.finite_toSet _)).trans ?_⟩
      rw [ncard_coe_finset, Nat.card_Ico, Nat.add_sub_cancel_left]
    refine ⟨2 ^ k, fun x ↦ ?_⟩
    have h1 := key (S := {y | (x, y) ∈ E}) (x := x) fun y hy ↦ (hk hy).symm
    have h2 := key (S := {y | (y, x) ∈ E}) (x := x) fun y hy ↦ hk hy
    exact ⟨h1.1, h1.2, h2.1, h2.2⟩

theorem isMetrizable_dyadic : IsMetrizableCoarseNat dyadic :=
  ⟨range fun k ↦ {p | p.1 / 2 ^ k = p.2 / 2 ^ k}, by
    rintro _ ⟨k, rfl⟩
    exact ⟨k, Subset.rfl⟩, countable_range _, fun E ⟨k, hk⟩ ↦ ⟨_, ⟨k, rfl⟩, hk⟩⟩

open Classical in
/-- Indicators of almost invariant sets are slowly oscillating. -/
theorem slowlyOscillating_indicator {A : Set ℕ} (hA : DyadicTower.Inv A) :
    IsSlowlyOscillatingNat dyadic (fun x ↦ if x ∈ A then 1 else 0) := by
  refine ⟨⟨1, fun n ↦ ?_⟩, fun ε hε E ⟨k, hk⟩ ↦ ⟨(hA k).toFinset, fun x hx y z hy hz ↦ ?_⟩⟩
  · dsimp only
    split_ifs <;> simp
  · have h1 : ∀ w, (x, w) ∈ E → (x ∈ A ↔ w ∈ A) := fun w hw ↦ by
      by_contra h2
      exact hx ((hA k).mem_toFinset.2 ⟨w, hk hw, h2⟩)
    simp only [← h1 y hy, ← h1 z hz, sub_self, abs_zero]
    exact hε

variable {A : OmegaOne → Set ℕ}

/-- The ultrafilters which contain all terms of the sequence have the same limits. -/
theorem limit_eq
    (hA : ∀ B : Set ℕ, ∃ ξ, A ξ ∩ B = ∅ ∨
      ∃ k, {x ∈ A ξ | ∀ y ∈ B, x / 2 ^ k ≠ y / 2 ^ k}.Finite)
    {p p' : BetaNatRemainder} (hp : ∀ ξ, A ξ ∈ p.val) (hp' : ∀ ξ, A ξ ∈ p'.val) {f : ℕ → ℝ}
    (hf : IsSlowlyOscillatingNat dyadic f) {r r' : ℝ} (h : Tendsto f (p.val : Filter ℕ) (𝓝 r))
    (h' : Tendsto f (p'.val : Filter ℕ) (𝓝 r')) : r = r' := by
  refine eq_of_forall_dist_le fun ε hε ↦ ?_
  have hB : {x | dist (f x) r < ε / 2} ∈ p.val := h (Metric.ball_mem_nhds r (half_pos hε))
  obtain ⟨ξ, h1 | ⟨k, hk⟩⟩ := hA {x | dist (f x) r < ε / 2}
  · exact (p.val.empty_notMem (h1 ▸ inter_mem (hp ξ) hB)).elim
  obtain ⟨F, hF⟩ := hf.2 (ε / 2) (half_pos hε) _ ⟨k, Subset.rfl⟩
  have h2 : {x | dist r (f x) ≤ ε} ∈ p'.val := by
    filter_upwards [hp' ξ, cofinite_mem (u := p') (A := {x ∈ A ξ | ∀ y ∈ {x | dist (f x) r < ε / 2},
      x / 2 ^ k ≠ y / 2 ^ k}ᶜ) (by rwa [compl_compl]), cofinite_mem (u := p') (A := (F : Set ℕ)ᶜ)
      (by rw [compl_compl]; exact F.finite_toSet)] with x hx h3 h4
    obtain ⟨y, hy, hxy⟩ : ∃ y, dist (f y) r < ε / 2 ∧ x / 2 ^ k = y / 2 ^ k := by
      by_contra! h5
      exact h3 ⟨hx, h5⟩
    have h6 : dist (f y) (f x) < ε / 2 := by
      rw [Real.dist_eq]
      exact hF x h4 y x hxy rfl
    have h7 := dist_triangle_left r (f x) (f y)
    change dist r (f x) ≤ ε
    linarith
  exact le_of_tendsto (tendsto_const_nhds.dist h') h2

/-- The points which contain all terms of the sequence are not weak P-points. -/
theorem not_isWeakPPoint (hinv : ∀ ξ, DyadicTower.Inv (A ξ))
    (hA : ∀ B : Set ℕ, ∃ ξ, A ξ ∩ B = ∅ ∨
      ∃ k, {x ∈ A ξ | ∀ y ∈ B, x / 2 ^ k ≠ y / 2 ^ k}.Finite)
    {p : BetaNatRemainder} (hp : ∀ ξ, A ξ ∈ p.val) : ¬ IsWeakPPoint p := by
  have hinj (j : ℕ) : Function.Injective fun x : ℕ ↦ x ^^^ j := fun x y hxy ↦ by
    have h1 : (x ^^^ j) ^^^ j = (y ^^^ j) ^^^ j := congrArg (· ^^^ j) hxy
    rwa [Nat.xor_assoc, Nat.xor_assoc, Nat.xor_self, Nat.xor_zero, Nat.xor_zero] at h1
  let τ (j : ℕ) : BetaNatRemainder := ⟨p.val.map fun x ↦ x ^^^ j,
    (map_mono p.property).trans (hinj j).tendsto_cofinite⟩
  have hτ {j : ℕ} (hj : j ≠ 0) : τ j ≠ p := by
    intro h
    obtain ⟨i, hi⟩ := Nat.exists_testBit_of_ne_zero hj
    have h1 (S : Set ℕ) : S ∈ p.val ↔ (fun x ↦ x ^^^ j) ⁻¹' S ∈ p.val := by
      conv_lhs => rw [← h]
      exact Ultrafilter.mem_map
    have h2 : (fun x ↦ x ^^^ j) ⁻¹' {x | x.testBit i = true} = {x | x.testBit i = true}ᶜ := by
      ext x
      simp [Nat.testBit_xor, hi]
    have h3 := h1 {x | x.testBit i = true}
    rw [h2, Ultrafilter.compl_mem_iff_notMem] at h3
    exact iff_not_self h3
  intro hw
  refine hw (τ '' {0}ᶜ) ((to_countable _).image τ) ?_ ?_
  · rintro ⟨j, hj, h⟩
    exact hτ hj h
  refine mem_closure_iff.2 fun U hU hpU ↦ ?_
  obtain ⟨B, hB, hBU⟩ := exists_star_subset hU hpU
  obtain ⟨ξ, h1 | ⟨k, hk⟩⟩ := hA B
  · exact (p.val.empty_notMem (h1 ▸ inter_mem (hp ξ) hB)).elim
  -- almost all points of `A ξ` are moved into `B`
  have hxor (x : ℕ) : (x ^^^ 2 ^ k) / 2 ^ (k + 1) = x / 2 ^ (k + 1) := by
    rw [Nat.xor_div_two_pow, Nat.div_eq_of_lt (a := 2 ^ k)
      (Nat.pow_lt_pow_right Nat.one_lt_two (Nat.lt_succ_self k)), Nat.xor_zero]
  have h2 : {x | ∃ j ∈ Ico 1 (2 ^ (k + 1)), x ^^^ j ∈ B} ∈ p.val := by
    have h3 := (hk.preimage (hinj (2 ^ k)).injOn).compl_mem_cofinite
    filter_upwards [hp ξ, p.property h3, p.property (hinv ξ (k + 1)).compl_mem_cofinite]
      with x hx h4 h5
    have h6 : x ^^^ 2 ^ k ∈ A ξ := by
      by_contra h7
      exact h5 ⟨x ^^^ 2 ^ k, (hxor x).symm, fun h8 ↦ h7 (h8.1 hx)⟩
    obtain ⟨y, hy, hxy⟩ : ∃ y ∈ B, (x ^^^ 2 ^ k) / 2 ^ k = y / 2 ^ k := by
      by_contra! h7
      exact h4 ⟨h6, h7⟩
    refine ⟨x ^^^ y, ⟨Nat.one_le_iff_ne_zero.2 fun h7 ↦ ?_, ?_⟩, ?_⟩
    · have h8 : x = y := by
        have h9 : x ^^^ (x ^^^ y) = x ^^^ 0 := congrArg (x ^^^ ·) h7
        rwa [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor, Nat.xor_zero, eq_comm] at h9
      rw [← h8, Nat.xor_div_two_pow, Nat.div_self (Nat.two_pow_pos k)] at hxy
      have h9 : (x / 2 ^ k) ^^^ ((x / 2 ^ k) ^^^ 1) = (x / 2 ^ k) ^^^ (x / 2 ^ k) :=
        congrArg ((x / 2 ^ k) ^^^ ·) hxy
      rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor] at h9
      exact one_ne_zero h9
    · have h8 := div_eq_of_le (Nat.le_succ k) hxy
      rw [Nat.succ_eq_add_one, hxor] at h8
      refine (Nat.div_eq_zero_iff_lt (Nat.two_pow_pos (k + 1))).1 ?_
      rw [Nat.xor_div_two_pow, h8, Nat.xor_self]
    · rwa [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
  have h3 : ⋃ j ∈ Ico 1 (2 ^ (k + 1)), {x | x ^^^ j ∈ B} ∈ p.val :=
    mem_of_superset h2 fun x ⟨j, hj, hx⟩ ↦ mem_iUnion₂.2 ⟨j, hj, hx⟩
  obtain ⟨j, hj, h4⟩ := (Ultrafilter.finite_biUnion_mem_iff (finite_Ico _ _)).1 h3
  exact ⟨τ j, hBU (show B ∈ (τ j).val from h4), j, Nat.one_le_iff_ne_zero.1 hj.1, rfl⟩

/-- TBE-OP-3007: under the continuum hypothesis the fibre of the Higson corona of a metrizable
finitary coarse structure over a weak P-point need not contain a weak P-point of `ℕ*`. -/
theorem not_op3007_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ BanakhProtasovHigsonFiberOfWeakPPointHasWeakPPoint := by
  intro h
  obtain ⟨A, hA, hdec, hB⟩ := exists_tower hCH
  obtain ⟨K, _, q, hq⟩ := HigsonImage.exists_higsonCoronaMap dyadic
  obtain ⟨hK, hT, hcont, hsurj, hiff⟩ := id hq
  have := compactSpace_remainder
  obtain ⟨p, hp⟩ := Towers.exists_remainder_of_tower (fun ξ ↦ (hA ξ).1.infinite)
    fun η ξ h ↦ hdec η ξ h.le
  -- the fibre
  have hfib {u : BetaNatRemainder} (hu : q u = q p) (ξ) : A ξ ∈ u.val := by
    classical
    by_contra h1
    have h2 : Tendsto (fun x ↦ if x ∈ A ξ then (1 : ℝ) else 0) (u.val : Filter ℕ) (𝓝 0) :=
      tendsto_const_nhds.congr' (mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 h1)
        fun x hx ↦ (ite_eq_right hx).symm)
    have h3 : Tendsto (fun x ↦ if x ∈ A ξ then (1 : ℝ) else 0) (p.val : Filter ℕ) (𝓝 1) :=
      tendsto_const_nhds.congr' (mem_of_superset (hp ξ) fun x hx ↦ (ite_eq_left hx).symm)
    exact zero_ne_one ((hiff u p).1 hu _ (slowlyOscillating_indicator (hA ξ).2) 0 1 h2 h3)
  have hw : IsWeakPPoint (q p) := by
    intro S hS hpS hcl
    have h1 (d : S) : ∃ ξ, Disjoint (q ⁻¹' {d.val}) (star (A ξ)) := by
      have h2 : (q ⁻¹' {d.val}) ∩ ⋂ ξ, star (A ξ) = ∅ := by
        refine eq_empty_of_forall_notMem fun u hu ↦ hpS ?_
        have h3 : q u = q p := (hiff u p).2 fun f hf r₁ r₂ h₁ h₂ ↦
          limit_eq hB (fun ξ ↦ mem_iInter.1 hu.2 ξ) hp hf h₁ h₂
        rw [← h3, show q u = d.val from hu.1]
        exact d.property
      obtain ⟨ξ, hξ⟩ := (isClosed_singleton.preimage hcont).isCompact.elim_directed_family_closed
        (fun ξ ↦ star (A ξ)) (fun ξ ↦ (isClopen_star _).isClosed)
        (disjoint_iff_inter_eq_empty.2 h2) (fun ξ η ↦
          ⟨max ξ η, star_subset_iff.2 (hdec _ _ (le_max_left _ _)),
            star_subset_iff.2 (hdec _ _ (le_max_right _ _))⟩)
      exact ⟨ξ, hξ⟩
    choose ξ hξ using h1
    have := hS.to_subtype
    obtain ⟨η, hη⟩ := OmegaOne.bddAbove_of_countable (countable_range ξ)
    have h2 : S ⊆ q '' (star (A η))ᶜ := fun d hd ↦ by
      obtain ⟨u, rfl⟩ := hsurj d
      refine ⟨u, fun hu ↦ disjoint_left.1 (hξ ⟨_, hd⟩) rfl ?_, rfl⟩
      exact star_subset_iff.2 (hdec _ _ (hη (mem_range_self _))) hu
    have h3 : IsClosed (q '' (star (A η))ᶜ) :=
      hcont.isClosedMap _ (isClopen_star _).compl.isClosed
    obtain ⟨u, hu, hup⟩ := closure_minimal h2 h3 hcl
    exact hu (hfib hup η)
  obtain ⟨p', hp', hw'⟩ := h dyadic K q p isFinitary_dyadic isMetrizable_dyadic hq hw
  exact not_isWeakPPoint (fun ξ ↦ (hA ξ).2) hB (hfib hp') hw'

end TopologyByExample.OpenProblems.Resolved.FlatFibre
