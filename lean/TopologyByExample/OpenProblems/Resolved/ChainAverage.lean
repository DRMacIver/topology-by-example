/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Resolved.ChainPrinciple
public import TopologyByExample.OpenProblems.Resolved.ChainEmbedding
import TopologyByExample.OpenProblems.Resolved.RemainderStars
import TopologyByExample.Cardinals.StandardCompact
import Mathlib.Topology.Instances.Shrink

/-!
# `C([0, ω₂])` need not embed into `C(ℕ*)`

Brech and Koszmider (*On universal Banach spaces of density continuum*, Theorem 3.4) showed that
in the model obtained by adding ℵ₂ Cohen reals to a model of CH, the Banach space `C([0, ω₂])` is
not isomorphic to a subspace of `ℓ_∞/c₀ = C(ℕ*)`. Here the same conclusion is derived from 𝔠 = ℵ₂
and the two-column matrix principle for subsets of `ℕ`, which hold in that model.

Let `T` be an embedding and let `F α` be the image of the characteristic function of `[0, α]`. At a
point `u` of `ℕ*` the values `F α u` have bounded variation as `α` increases. If for some reals
`r < r'` the pairs of sets where `F α` is above `r'` and below `r` had independent rows, then a
point `u` at which the values alternate would contradict this. So the matrix principle gives, for
each `ε > 0`, a finite clopen cover of `ℕ*` and a number for each member, such that on this member
cofinally many `F α` are at most the number plus `ε`, and cofinally many are at least the number
minus `ε`. Now choose a long increasing sequence of ordinals in rounds, in such a way that every
round contains a witness for each of the finitely many requirements. By bounded variation the
averages of `F α` over the first half and over the second half of the rounds are uniformly close.
The corresponding averages of characteristic functions differ by one at some ordinal, which
contradicts that `T` is bounded below.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.OrdinalChains

open RemainderStars

section Numbers

variable {φ : ℕ → ℝ} {M ρ ε : ℝ} {m : ℕ}

private theorem abs_sub_le_block (R a b : ℕ) (ha : a < m) (hb : b < m) :
    |φ (R + a) - φ (R + b)| ≤ ∑ i ∈ Finset.range m, |φ (R + i + 1) - φ (R + i)| := by
  wlog hab : b ≤ a generalizing a b
  · rw [abs_sub_comm]
    exact this b a hb ha (by omega)
  have h := dist_le_Ico_sum_dist (fun i ↦ φ (R + i)) hab
  rw [Real.dist_eq, abs_sub_comm] at h
  refine h.trans ((Finset.sum_le_sum fun i _ ↦ ?_).trans
    (Finset.sum_le_sum_of_subset_of_nonneg (fun i hi ↦ ?_) fun _ _ _ ↦ abs_nonneg _))
  · rw [Real.dist_eq, abs_sub_comm, Nat.add_assoc]
  rw [Finset.mem_Ico] at hi
  exact Finset.mem_range.mpr (hi.2.trans ha)

/-- If every block of length `m` comes within `ε` of `ρ` from both sides, then the values stay
close to `ρ` on average. -/
private theorem sum_abs_sub_le (h₁ : ∀ R, ∃ i < m, φ (m * R + i) ≤ ρ + ε)
    (h₂ : ∀ R, ∃ i < m, ρ - ε ≤ φ (m * R + i)) (N : ℕ) :
    ∑ s ∈ Finset.range (m * N), |φ s - ρ| ≤
      m * (N * ε + ∑ s ∈ Finset.range (m * N), |φ (s + 1) - φ s|) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Nat.mul_succ, Finset.sum_range_add, Finset.sum_range_add]
    set V := ∑ i ∈ Finset.range m, |φ (m * N + i + 1) - φ (m * N + i)| with hV
    have hb : ∀ i ∈ Finset.range m, |φ (m * N + i) - ρ| ≤ ε + V := by
      intro i hi
      have hi := Finset.mem_range.mp hi
      obtain ⟨a, ha, ha'⟩ := h₁ N
      obtain ⟨b, hb, hb'⟩ := h₂ N
      have h1 := abs_le.mp (abs_sub_le_block (φ := φ) (m * N) i a hi ha)
      have h2 := abs_le.mp (abs_sub_le_block (φ := φ) (m * N) i b hi hb)
      rw [abs_le]
      constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
    have := Finset.sum_le_card_nsmul _ _ _ hb
    rw [Finset.card_range, nsmul_eq_mul] at this
    push_cast
    linarith

end Numbers

variable {δ : Ordinal.{0}} (T : Operator (Segment δ) BetaNatRemainder)
  {I : Type} [LinearOrder I] {g : I → Ordinal.{0}}

private theorem abs_step_le (α : Ordinal.{0}) (v : BetaNatRemainder) :
    |T.map (step δ α) v| ≤ T.bound := by
  have := T.bound_spec (step δ α) 1 zero_le_one
    (fun x ↦ abs_le.mpr ⟨by linarith [step_nonneg (α := α) x], step_le_one x⟩) v
  rwa [mul_one] at this

/-- Near every point of `ℕ*` there is a value approached from both sides by cofinally many of the
images of the characteristic functions. -/
private theorem two_sides [Nonempty I] (hI : Columns I) (u : BetaNatRemainder) {ε : ℝ}
    (hε : 0 < ε) : ∃ U ∈ u.val, ∃ ρ : ℝ,
      (∀ i, ∃ j ≥ i, ∀ v : BetaNatRemainder, U ∈ v.val → T.map (step δ (g j)) v ≤ ρ + ε) ∧
      (∀ i, ∃ j ≥ i, ∀ v : BetaNatRemainder, U ∈ v.val → ρ - ε ≤ T.map (step δ (g j)) v) := by
  let P : Set ℝ := {t | ∃ U ∈ u.val, ∀ i, ∃ j ≥ i, ∀ v : BetaNatRemainder, U ∈ v.val →
    T.map (step δ (g j)) v ≤ t}
  have hne : P.Nonempty := ⟨T.bound, univ, univ_mem, fun i ↦
    ⟨i, le_rfl, fun v _ ↦ (abs_le.mp (abs_step_le T _ v)).2⟩⟩
  have hbdd : BddBelow P := by
    refine ⟨-T.bound, ?_⟩
    rintro t ⟨U, hU, h⟩
    obtain ⟨j, -, hj⟩ := h (Classical.arbitrary I)
    exact (abs_le.mp (abs_step_le T _ u)).1.trans (hj u hU)
  obtain ⟨t, ⟨U, hU, h⟩, ht⟩ := exists_lt_of_csInf_lt hne (lt_add_of_pos_right (sInf P) hε)
  obtain ⟨U', hU', h' | h'⟩ := T.one_side hI (g := g) u
    (show sInf P - ε < sInf P - ε / 2 by linarith)
  · exact absurd (csInf_le hbdd (⟨U', hU', h'⟩ : _ ∈ P)) (by linarith)
  refine ⟨U ∩ U', inter_mem hU hU', sInf P, fun i ↦ ?_, fun i ↦ ?_⟩
  · obtain ⟨j, hj, hv⟩ := h i
    exact ⟨j, hj, fun v hvU ↦ (hv v (mem_of_superset hvU inter_subset_left)).trans ht.le⟩
  · obtain ⟨j, hj, hv⟩ := h' i
    exact ⟨j, hj, fun v hvU ↦ hv v (mem_of_superset hvU inter_subset_right)⟩

/-- The two-column principle on an index set of ordinals cofinal in `δ` forbids a bounded linear
embedding of `C([0, δ])` into `C(ℕ*)`. -/
theorem no_embedding [Nonempty I] (hI : Columns I) (hδ : ∀ i, g i < δ)
    (hg : ∀ β < δ, ∃ i₀, ∀ i ≥ i₀, β < g i) {c : ℝ} (hc : 0 < c)
    (hT : ∀ (f : C(Segment δ, ℝ)) (r : ℝ), 0 ≤ r → (∀ y, |T.map f y| ≤ r) →
      ∀ x, c * |f x| ≤ r) : False := by
  classical
  have hε : 0 < c / 4 := by positivity
  choose U hU ρ hlow hhigh using fun u ↦ two_sides T hI (g := g) u hε
  obtain ⟨t, ht⟩ := CompactSpace.elim_nhds_subcover (fun u ↦ star (U u))
    fun u ↦ (isClopen_star (U u)).isOpen.mem_nhds (hU u)
  have hcov (v : BetaNatRemainder) : ∃ u ∈ t, U u ∈ v.val := by
    have : v ∈ ⋃ u ∈ t, star (U u) := ht ▸ mem_univ v
    simpa only [mem_iUnion, exists_prop, mem_star] using this
  obtain ⟨v₀, -⟩ := star_nonempty (infinite_univ (α := ℕ))
  -- the finitely many requirements
  let Q := t × Bool
  have hQ : 0 < Fintype.card Q :=
    Fintype.card_pos_iff.mpr ⟨⟨(hcov v₀).choose, (hcov v₀).choose_spec.1⟩, true⟩
  let m := Fintype.card Q
  let e : Fin m ≃ Q := (Fintype.equivFin Q).symm
  let D (q : Q) (j : I) : Prop := ∀ v : BetaNatRemainder, U q.1 ∈ v.val →
    if q.2 then T.map (step δ (g j)) v ≤ ρ q.1 + c / 4 else ρ q.1 - c / 4 ≤ T.map (step δ (g j)) v
  have hD (q : Q) (i : I) : ∃ j ≥ i, D q j := by
    obtain ⟨u, b⟩ := q
    cases b
    · simpa [D] using hhigh u i
    · simpa [D] using hlow u i
  have hnext (s : ℕ) (i : I) : ∃ j, D (e ⟨s % m, Nat.mod_lt _ hQ⟩) j ∧ g i < g j := by
    obtain ⟨i₀, h₀⟩ := hg (g i) (hδ i)
    obtain ⟨j, hj, hDj⟩ := hD (e ⟨s % m, Nat.mod_lt _ hQ⟩) i₀
    exact ⟨j, hDj, h₀ j hj⟩
  choose next hnD hnlt using hnext
  let j : ℕ → I := fun s ↦ Nat.rec (next 0 (Classical.arbitrary I)) (fun s i ↦ next (s + 1) i) s
  have hjD (s : ℕ) : D (e ⟨s % m, Nat.mod_lt _ hQ⟩) (j s) := by
    cases s with
    | zero => exact hnD 0 _
    | succ s => exact hnD (s + 1) _
  let a : ℕ → Ordinal.{0} := fun s ↦ g (j s)
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun s ↦ hnlt (s + 1) (j s)
  have hround (q : Q) (R : ℕ) : ∃ i < m, D q (j (m * R + i)) := by
    refine ⟨e.symm q, (e.symm q).isLt, ?_⟩
    have h := hjD (m * R + e.symm q)
    have he : (⟨(m * R + e.symm q) % m, Nat.mod_lt _ hQ⟩ : Fin m) = e.symm q :=
      Fin.ext (by simp [Nat.mod_eq_of_lt (e.symm q).isLt])
    rwa [he, e.apply_symm_apply] at h
  obtain ⟨N, hN⟩ := exists_nat_gt (2 * T.bound / c)
  have hN := (div_lt_iff₀ hc).mp hN
  let L := m * N
  let f := ∑ s ∈ Finset.range L, step δ (a s) - ∑ s ∈ Finset.range L, step δ (a (L + s))
  have hfT (v : BetaNatRemainder) : |T.map f v| ≤ m * (2 * N * (c / 4) + T.bound) := by
    obtain ⟨u, hu, huv⟩ := hcov v
    let φ (s : ℕ) := T.map (step δ (a s)) v
    have h1 (R : ℕ) : ∃ i < m, φ (m * R + i) ≤ ρ u + c / 4 := by
      obtain ⟨i, hi, h⟩ := hround (⟨u, hu⟩, true) R
      exact ⟨i, hi, by simpa using h v huv⟩
    have h2 (R : ℕ) : ∃ i < m, ρ u - c / 4 ≤ φ (m * R + i) := by
      obtain ⟨i, hi, h⟩ := hround (⟨u, hu⟩, false) R
      exact ⟨i, hi, by simpa using h v huv⟩
    have h := sum_abs_sub_le h1 h2 (2 * N)
    have hvar := T.variation ha (m * (2 * N)) v
    have hL : m * (2 * N) = L + L := by simp only [L]; ring
    have heq : T.map f v =
        ∑ s ∈ Finset.range L, (φ s - ρ u) - ∑ s ∈ Finset.range L, (φ (L + s) - ρ u) := by
      simp only [f, map_sub, map_sum, ContinuousMap.sub_apply, ContinuousMap.sum_apply,
        Finset.sum_sub_distrib, φ]
      ring
    have hle : |T.map f v| ≤ ∑ s ∈ Finset.range (m * (2 * N)), |φ s - ρ u| := by
      rw [hL, Finset.sum_range_add, heq]
      exact (abs_sub _ _).trans
        (add_le_add (Finset.abs_sum_le_sum_abs _ _) (Finset.abs_sum_le_sum_abs _ _))
    refine hle.trans (h.trans ?_)
    push_cast
    exact mul_le_mul_of_nonneg_left (by linarith) (Nat.cast_nonneg _)
  have hx := hT f _ ((abs_nonneg _).trans (hfT v₀)) hfT ⟨a L, (hδ _).le⟩
  have hfx : f ⟨a L, (hδ _).le⟩ = -(L : ℝ) := by
    have h1 : ∑ s ∈ Finset.range L, step δ (a s) ⟨a L, (hδ _).le⟩ = 0 :=
      Finset.sum_eq_zero fun s hs ↦ step_of_lt (ha (Finset.mem_range.mp hs))
    have h2 : ∑ s ∈ Finset.range L, step δ (a (L + s)) ⟨a L, (hδ _).le⟩ = L := by
      rw [Finset.sum_congr rfl fun s _ ↦ step_of_le (ha.monotone (Nat.le_add_right L s))]
      simp
    simp only [f, ContinuousMap.sub_apply, ContinuousMap.sum_apply, h1, h2, zero_sub]
  rw [hfx, abs_neg, Nat.abs_cast] at hx
  have hm : (0 : ℝ) < m := Nat.cast_pos.mpr hQ
  have : (m : ℝ) * (c * N) ≤ m * (2 * N * (c / 4) + T.bound) := by
    refine le_trans (le_of_eq ?_) hx
    simp only [L]
    push_cast
    ring
  have := le_of_mul_le_mul_left this hm
  nlinarith

/-- Under the two-column principle and 𝔠 = ℵ₂, no bounded linear embedding of `C([0, ω₂])` into
`C(ℕ*)` exists. -/
theorem not_exists_embedding (h : CohenPrinciple) :
    ¬ ∃ T : C(Set.Iic (Ordinal.omega 2 : Ordinal.{0}), ℝ) → C(BetaNatRemainder, ℝ),
      Opit2Ch38To55.IsBoundedLinearEmbeddingCK T := by
  rintro ⟨T, ⟨hadd, hsmul, M, -, hM⟩, c, hc, hT⟩
  obtain ⟨I, _, g, _, hI, hδ, hg⟩ := h.exists_ordinals
  let S : Operator (Segment (Ordinal.omega 2)) BetaNatRemainder :=
    { map := { toFun := T, map_add' := fun f g ↦ ContinuousMap.ext fun y ↦ hadd f g y
               map_smul' := fun r f ↦ ContinuousMap.ext fun y ↦ hsmul r f y }
      bound := M
      bound_spec := hM }
  exact no_embedding S hI hδ hg hc hT

/-- Under the two-column principle and 𝔠 = ℵ₂, the space `C([0, ω₂])` does not embed into
`C(ℕ*)` (TBE-OP-0784). -/
theorem op0784 (h : CohenPrinciple) : Opit2Ch38To55.KoszmiderBetaNatRemainderOmitsOmegaTwo :=
  ⟨h.1.ge, not_exists_embedding h⟩

/-- Under the two-column principle and 𝔠 = ℵ₂, a copy of `[0, ω₂]` is a compact space of weight at
most 𝔠 whose function space does not embed into `C(ℕ*)` (TBE-OP-0584). -/
theorem op0584 (h : CohenPrinciple) :
    Opit2Ch38To55.KoszmiderBetaNatRemainderNotUniversalDensityC := by
  let S := Set.Iic (Ordinal.omega 2 : Ordinal.{0})
  let e : S ≃ₜ Shrink.{0} S := Shrink.homeomorph S
  have : CompactSpace S := by
    refine isCompact_iff_compactSpace.mp ?_
    rw [show S = Set.Icc ⊥ (Ordinal.omega 2 : Ordinal.{0}) from Set.Icc_bot.symm]
    exact isCompact_Icc
  have : CompactSpace (Shrink.{0} S) := e.compactSpace
  have : T2Space (Shrink.{0} S) := e.t2Space
  refine ⟨Shrink.{0} S, inferInstance, inferInstance, inferInstance, ?_, ?_⟩
  · have hS : Cardinal.mk (Shrink.{0} S) ≤ Cardinal.continuum.{0} := by
      have h1 : Cardinal.mk S = Cardinal.aleph.{1} 2 := by
        rw [show S = Set.Iio (Order.succ (Ordinal.omega 2 : Ordinal.{0})) from
          (Order.Iio_succ _).symm, Ordinal.cardinalMk_Iio]
        rw [Order.succ_eq_add_one, Ordinal.card_add, Ordinal.card_omega, Ordinal.card_one,
          Cardinal.add_one_eq (Cardinal.aleph0_le_aleph 2)]
        simp
      rw [h.1, ← Cardinal.lift_le.{1}, Cardinal.lift_mk_shrink', h1]
      simp
    refine (le_max_right _ _ : _ ≤ Cardinals.weight (Shrink.{0} S)).trans
      ((Cardinals.Standard.weight_le_networkWeight_of_compact _).trans
        ((Cardinals.networkWeight_le_card _).trans ?_))
    exact max_le Cardinal.aleph0_le_continuum hS
  · rintro ⟨T, ⟨hadd, hsmul, M, hM₀, hM⟩, c, hc, hT⟩
    let P (f : C(S, ℝ)) : C(Shrink.{0} S, ℝ) := f.comp ⟨e.symm, e.symm.continuous⟩
    refine not_exists_embedding h ⟨fun f ↦ T (P f), ⟨fun f g ↦ hadd (P f) (P g),
      fun r f ↦ hsmul r (P f), M, hM₀, fun f r hr hf ↦ hM (P f) r hr fun x ↦ hf _⟩, c, hc,
      fun f r hr hf x ↦ ?_⟩
    have := hT (P f) r hr hf (e x)
    simpa [P] using this

end TopologyByExample.OpenProblems.Resolved.OrdinalChains
