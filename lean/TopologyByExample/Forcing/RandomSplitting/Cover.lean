/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Avoid
public import TopologyByExample.Forcing.RandomSouslin.Points
public import TopologyByExample.Forcing.PartitionForcing.Rows
import Mathlib.MeasureTheory.Integral.Indicator
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.RandomSouslin.Unbounded
import all TopologyByExample.Forcing.RandomSouslin.Cross
import all TopologyByExample.Forcing.RandomSouslin.Destroy

/-!
# Covers by closed sets in random extensions

Let every point-countable family of `ℵ₁` closed sets, nowhere dense in some perfect set, omit a
point of the model `M`. We consider a relation `Q` between countable ordinals and finite binary
sequences in an extension of `M` by a poset which is represented by sets of positive measure. The
rows of `Q` are closed under initial segments, and each point of `M` is a branch of exactly one
row. Let `L ∈ M` relate each finite sequence `s` to extensions of `s` of unbounded length, and
suppose that for each row `u` and each `s` only finitely long sequences related to `s` lie in the
row `u`. We show that no condition forces this.

For let `p` be such a condition, and let `R(u, n)` consist of the sequences `t` such that all
initial segments of `t` lie in the row `u` with probability at least `μ(p) / n`. These rows belong
to `M`. A point of `M` is a branch of at most `n / μ(p)` of the rows `R(u, n)`, since the
corresponding events are disjoint. For each `s` the probability that an extension of `s` related to
`s` lies in the row `u` tends to `0`, and so the rows are nowhere dense. Hence some point `y ∈ M` is
a branch of no row `R(u, n)`. But `y` is a branch of some row `u` of `Q` with positive probability.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel MeasureTheory Filter

/-- The rows of `Q` partition the points of `M`, and long sequences related by `L` to a given
sequence do not lie in a given row. -/
structure IsSpread (M : Set ZFSet.{u}) [TransitiveModel M] (L : ZFSet.{u})
    (Q : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  down : ∀ i ∈ aleph1In M, ∀ t ∈ rndBinSeqs.{u}, ∀ s ∈ rndBinSeqs.{u}, s ⊆ t → Q i t → Q i s
  uniq : ∀ y ∈ cantorRealsIn M, ∀ i ∈ aleph1In M, ∀ j ∈ aleph1In M,
    (∀ t ∈ rndBinSeqs.{u}, t ⊆ y → Q i t) → (∀ t ∈ rndBinSeqs.{u}, t ⊆ y → Q j t) → i = j
  cover : ∀ y ∈ cantorRealsIn M, ∃ i ∈ aleph1In M, ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → Q i t
  thin : ∀ i ∈ aleph1In M, ∀ s ∈ rndBinSeqs.{u}, ∃ N ∈ ZFSet.omega.{u}, ∀ t ∈ rndBinSeqs.{u},
    ZFSet.pair s t ∈ L → N ∈ dom t → ¬Q i t

section Measure

variable {X : Type*} [MeasurableSpace X] {μ : Measure X} [IsFiniteMeasure μ]

private theorem exists_small {A : ℕ → Set X} (hA : ∀ k, MeasurableSet (A k))
    (h : ∀ᵐ x ∂μ, ∀ᶠ k in atTop, x ∉ A k) {ε : ℝ} (hε : 0 < ε) : ∃ k, μ.real (A k) < ε := by
  have h1 := tendsto_measure_of_ae_tendsto_indicator_of_isFiniteMeasure (μ := μ) atTop
    (A := ∅) MeasurableSet.empty hA (h.mono fun x hx ↦ hx.mono fun k hk ↦ by simpa using hk)
  rw [measure_empty] at h1
  have h2 := (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp h1
  exact ((h2.eventually (gt_mem_nhds (by simpa using hε))).exists).imp fun _ h ↦ h

private theorem le_limit {A : ℕ → Set X} {B : Set X} (hA : ∀ k, MeasurableSet (A k))
    (hB : MeasurableSet B) (h : ∀ᵐ x ∂μ, ∀ᶠ k in atTop, x ∈ A k ↔ x ∈ B) {c : ℝ}
    (hc : ∀ k, c ≤ μ.real (A k)) : c ≤ μ.real B := by
  have h1 := tendsto_measure_of_ae_tendsto_indicator_of_isFiniteMeasure (μ := μ) atTop hB hA h
  have h2 := (ENNReal.tendsto_toReal (measure_ne_top μ B)).comp h1
  exact ge_of_tendsto' h2 hc

private theorem finite_of_disjoint {ι : Type*} {J : Set ι} {B : ι → Set X}
    (hB : ∀ i ∈ J, MeasurableSet (B i))
    (hd : ∀ i ∈ J, ∀ j ∈ J, i ≠ j → μ (B i ∩ B j) = 0) {c : ℝ} (hc : 0 < c)
    (h : ∀ i ∈ J, c ≤ μ.real (B i)) : J.Finite := by
  by_contra hJ
  obtain ⟨n, hn⟩ := exists_nat_gt (μ.real Set.univ / c)
  obtain ⟨F, hF, hFn⟩ := Set.Infinite.exists_subset_card_eq hJ n
  have h1 : ∑ i ∈ F, μ.real (B i) ≤ μ.real Set.univ := by
    rw [← measureReal_biUnion_finset₀ (fun i hi j hj hij ↦ hd i (hF hi) j (hF hj) hij)
      (fun i hi ↦ (hB i (hF hi)).nullMeasurableSet)]
    exact measureReal_mono (Set.subset_univ _)
  have h2 : (n : ℝ) * c ≤ ∑ i ∈ F, μ.real (B i) := by
    rw [← hFn, ← nsmul_eq_mul]
    exact Finset.card_nsmul_le_sum _ _ _ fun i hi ↦ h i (hF hi)
  exact (h2.trans h1).not_gt ((div_lt_iff₀ hc).mp hn)

end Measure

/-- An unbounded set of countable ordinals is infinite. -/
private theorem infinite_of_cofinal {M : Set ZFSet.{u}} [TransitiveModel M] {J : ZFSet.{u}}
    (hJ : IsCofinalAleph1In M J) (hJs : J ⊆ aleph1In M) : ¬{i | i ∈ J}.Finite := by
  intro hf
  have h (s : Set ZFSet.{u}) (hs : s.Finite) (hsJ : s ⊆ {i | i ∈ aleph1In M}) :
      ∃ γ ∈ aleph1In M, ∀ i ∈ s, i ∈ γ := by
    induction s, hs using Set.Finite.induction_on with
    | empty => exact ⟨_, omega_mem_aleph1In, by simp⟩
    | @insert a s _ _ ih =>
      obtain ⟨γ, hγ, h⟩ := ih fun _ h ↦ hsJ (.inr h)
      have ha : a ∈ aleph1In M := hsJ (.inl rfl)
      have ho := isOrdinal_aleph1In (M := M)
      have hl := (isLimitOrdinal_aleph1In (M := M)).2.2
      have hins (i) (hi : i ∈ insert a s) : i = a ∨ i ∈ γ := hi.imp id fun hi ↦ h i hi
      rcases (ho.mem hγ).mem_trichotomous (ho.mem ha) with h1 | h1 | h1
      · refine ⟨_, hl a ha, fun i hi ↦ (hins i hi).elim (fun h ↦ h ▸ ZFSet.mem_insert _ _) fun h ↦
          ZFSet.mem_insert_of_mem _ (mem_aleph1In_trans ha h h1)⟩
      · exact ⟨_, hl a ha, fun i hi ↦ (hins i hi).elim (fun h ↦ h ▸ ZFSet.mem_insert _ _) fun h ↦
          ZFSet.mem_insert_of_mem _ (h1 ▸ h)⟩
      · exact ⟨γ, hγ, fun i hi ↦ (hins i hi).elim (fun h ↦ h ▸ h1) id⟩
  obtain ⟨γ, hγ, hb⟩ := h _ hf fun _ h ↦ hJs h
  obtain ⟨ξ, hξ, h⟩ := hJ γ hγ
  exact ZFSet.mem_asymm h (hb ξ hξ)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {E L p₀ : ZFSet.{u}}

/-- The conditions below which the conditions deciding `z` positively are dense. -/
private def Dense (P : ForcingPoset M.carrier) (E z p : ZFSet.{u}) : Prop :=
  p ∈ P.P ∧ ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧ ZFSet.pair r z ∈ E

private theorem isRegularSet_dense (hE : E ∈ M.carrier) {z : ZFSet.{u}} (hz : z ∈ M.carrier) :
    IsRegularSet P (Dense P E z) where
  definable := by
    have hP := P.P_mem
    unfold Dense
    zfdef [definable_le P]
  down p q hqp h := ⟨hqp.mem_left, fun r hr hrq ↦ h.2 r hr (hrq.trans hqp)⟩
  up p hp h := ⟨hp, fun q hq hqp ↦ by
    obtain ⟨r, hrq, hr⟩ := h q hqp
    obtain ⟨s, hs, hsr, hsz⟩ := hr.2 r hr.1 (.refl hr.1)
    exact ⟨s, hs, hsr.trans hrq, hsz⟩⟩

/-- The row `u` contains `t` with probability at least `μ(p₀) / n` below the condition `p₀`. -/
private def Big (m : MeasureRep M.carrier P) (E p₀ i n t : ZFSet.{u}) : Prop :=
  ∃ p ∈ P.P, P.Le p p₀ ∧ Dense P E (ZFSet.pair i t) p ∧ ∃ b : ℕ, n = zfNat b ∧
    m.μ.real (m.c p₀) ≤ b * m.μ.real (m.c p)

private theorem definable_big (m : MeasureRep M.carrier P) (hE : E ∈ M.carrier) (hp₀ : p₀ ∈ P.P) :
    Definable3 M.carrier (Big m E p₀) := by
  have hP := P.P_mem
  have hp₀M := trans hP hp₀
  have h1 : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  have hD : Definable2 M.carrier (Dense P E) := by
    unfold Dense
    zfdef [definable_le P]
  have hC : Definable2 M.carrier (fun n p ↦ p ∈ P.P ∧ ∃ b : ℕ, n = zfNat b ∧
      m.μ.real (m.c p₀) ≤ b * m.μ.real (m.c p)) := by
    have h := ((m.compare 1).reindex (fun | 0 => 0 | 1 => 3 | 2 => 1 | _ => 2)).spec hp₀M
    refine (h.spec h1).of_iff fun ρ _ ↦ ?_
    change (p₀ ∈ P.P ∧ ρ 1 ∈ P.P ∧ ∃ a b : ℕ, zfNat 1 = zfNat a ∧ ρ 0 = zfNat b ∧
      (a : ℝ) * m.μ.real (m.c p₀) ≤ (1 : ℕ) * b * m.μ.real (m.c (ρ 1))) ↔ _
    rw [and_iff_right hp₀]
    refine and_congr_right fun _ ↦ ⟨fun ⟨a, b, ha, hb, h⟩ ↦ ⟨b, hb, ?_⟩,
      fun ⟨b, hb, h⟩ ↦ ⟨1, b, rfl, hb, by simpa using h⟩⟩
    obtain rfl := zfNat_injective ha
    simpa using h
  refine DefinablePred.of_iff (P := fun ρ ↦ ∃ p ∈ P.P, P.Le p p₀ ∧
    Dense P E (ZFSet.pair (ρ 0) (ρ 2)) p ∧ (p ∈ P.P ∧ ∃ b : ℕ, ρ 1 = zfNat b ∧
      m.μ.real (m.c p₀) ≤ b * m.μ.real (m.c p))) ?_ fun ρ _ ↦ ?_
  · zfdef [definable_le P, hD, hC]
  · exact exists_congr fun p ↦ and_congr_right fun hp ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ and_iff_right hp

section Events

variable (m : MeasureRep M.carrier P)

/-- The event that the row `i` contains `t`. -/
private def Row (E i t : ZFSet.{u}) : Set m.X := m.event (Dense P E (ZFSet.pair i t))

private theorem measurableSet_row (i t : ZFSet.{u}) : MeasurableSet (Row m E i t) :=
  m.measurableSet_event _

variable {m}

/-- Relations which agree on the countable ordinals and the finite binary sequences are spreads
together. -/
theorem IsSpread.congr {Q Q' : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : IsSpread M.carrier L Q)
    (he : ∀ i ∈ aleph1In M.carrier, ∀ t ∈ rndBinSeqs.{u}, Q i t ↔ Q' i t) :
    IsSpread M.carrier L Q' where
  down i hi t ht s hs hst h' :=
    (he i hi s hs).mp (h.down i hi t ht s hs hst ((he i hi t ht).mpr h'))
  uniq y hy i hi j hj h1 h2 := h.uniq y hy i hi j hj
    (fun t ht hty ↦ (he i hi t ht).mpr (h1 t ht hty)) fun t ht hty ↦
      (he j hj t ht).mpr (h2 t ht hty)
  cover y hy := by
    obtain ⟨i, hi, h1⟩ := h.cover y hy
    exact ⟨i, hi, fun t ht hty ↦ (he i hi t ht).mp (h1 t ht hty)⟩
  thin i hi s hs := by
    obtain ⟨N, hN, h1⟩ := h.thin i hi s hs
    exact ⟨N, hN, fun t ht hst hd h' ↦ h1 t ht hst hd ((he i hi t ht).mpr h')⟩

private theorem mem_event_dense {x : m.X} (hx : IsGeneric P (m.pointFilter x)) (hE : E ∈ M.carrier)
    (hmono : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) {z : ZFSet.{u}}
    (hz : z ∈ M.carrier) :
    (∃ p ∈ m.pointFilter x, ZFSet.pair p z ∈ E) ↔ x ∈ m.event (Dense P E z) := by
  constructor
  · rintro ⟨p, hp, h⟩
    refine m.subset_event hp.1 ⟨hp.1, fun q hq hqp ↦ ⟨q, hq, .refl hq, hmono _ _ _ hqp h⟩⟩ hp.2
  · intro h
    obtain ⟨q, ⟨hq, hd⟩, hxq⟩ := Set.mem_iUnion₂.mp h
    have hP := P.P_mem
    have hD : ZFSet.sep (fun r ↦ ZFSet.pair r z ∈ E) P.P ∈ M.carrier :=
      sep_mem_of_definable (by zfdef) hP
    obtain ⟨r, hr, hrD, -⟩ := hx.meets_denseBelow ⟨hq, hxq⟩ hD fun r hr hrq ↦ by
      obtain ⟨s, hs, hsr, h⟩ := hd.2 r hr hrq
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, h⟩, hsr⟩
    exact ⟨r, hr, (ZFSet.mem_sep.mp hrD).2⟩

/-- For almost every point below a condition which forces a spread, the events form a spread. -/
private theorem ae_isSpread (hE : E ∈ M.carrier)
    (hmono : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) (hp₀ : p₀ ∈ P.P)
    (h : ∀ G, IsGeneric P G → p₀ ∈ G →
      IsSpread M.carrier L fun i t ↦ ∃ p ∈ G, ZFSet.pair p (ZFSet.pair i t) ∈ E) :
    ∀ᵐ x ∂m.μ, x ∈ m.c p₀ → IsSpread M.carrier L fun i t ↦ x ∈ Row m E i t := by
  filter_upwards [m.ae_isGeneric] with x hx hxp
  exact (h _ hx ⟨hp₀, hxp⟩).congr fun i hi t ht ↦ mem_event_dense hx hE hmono
    (pair_mem (trans aleph1In_mem hi) (trans rndBinSeqs_mem ht))

private theorem Big.le {i t : ZFSet.{u}} {n : ℕ} (h : Big m E p₀ i (zfNat n) t) :
    m.μ.real (m.c p₀) ≤ n * m.μ.real (m.c p₀ ∩ Row m E i t) := by
  obtain ⟨p, hp, hle, hd, b, hb, h⟩ := h
  obtain rfl := zfNat_injective hb
  exact h.trans (mul_le_mul_of_nonneg_left (measureReal_mono (Set.subset_inter (m.mono _ _ hle)
    (m.subset_event hp hd))) (Nat.cast_nonneg _))

/-- The rows of large probability are nowhere dense. -/
private theorem exists_not_big (hp₀ : p₀ ∈ P.P)
    (hL : ∀ s ∈ rndBinSeqs.{u}, ∀ N ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧
      ZFSet.pair s t ∈ L ∧ N ∈ dom t)
    (h : ∀ᵐ x ∂m.μ, x ∈ m.c p₀ → IsSpread M.carrier L fun i t ↦ x ∈ Row m E i t)
    {i s : ZFSet.{u}} (hi : i ∈ aleph1In M.carrier) (hs : s ∈ rndBinSeqs.{u}) (n : ℕ) :
    ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ ¬Big m E p₀ i (zfNat n) t := by
  choose t htB hst htL htd using fun k : ℕ ↦ hL s hs _ (zfNat_mem_omega k)
  have hpos := m.pos p₀ hp₀
  have hn : (0 : ℝ) < n + 1 := by positivity
  obtain ⟨k, hk⟩ := exists_small (μ := m.μ) (A := fun k ↦ m.c p₀ ∩ Row m E i (t k))
    (fun k ↦ (m.meas _ hp₀).inter (measurableSet_row m _ _))
    (h.mono fun x hx ↦ by
      by_cases hxp : x ∈ m.c p₀
      · obtain ⟨N, hN, h'⟩ := (hx hxp).thin i hi s hs
        obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
        filter_upwards [eventually_ge_atTop N] with k hk hxk
        obtain ⟨d, hd, -⟩ := node_isFunc (htB k)
        have hkd := htd k
        rw [hd] at hkd
        exact h' _ (htB k) (htL k)
          (hd ▸ zfNat_mem_iff.mpr (hk.trans_lt (zfNat_mem_iff.mp hkd))) hxk.2
      · exact .of_forall fun k hk ↦ hxp hk.1) (div_pos hpos hn)
  refine ⟨t k, htB k, hst k, fun hb ↦ ?_⟩
  have h1 := hb.le
  rw [lt_div_iff₀ hn] at hk
  nlinarith [measureReal_nonneg (μ := m.μ) (s := m.c p₀ ∩ Row m E i (t k))]

/-- Each point is a branch of only finitely many rows of given probability. -/
private theorem finite_big (hp₀ : p₀ ∈ P.P)
    (h : ∀ᵐ x ∂m.μ, x ∈ m.c p₀ → IsSpread M.carrier L fun i t ↦ x ∈ Row m E i t)
    {y : ZFSet.{u}} (hy : y ∈ cantorRealsIn M.carrier) (n : ℕ) :
    {i | i ∈ aleph1In M.carrier ∧
      ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → Big m E p₀ i (zfNat n) t}.Finite := by
  have hyp : IsPoint y := (mem_cantorRealsIn.mp hy).2
  have hyf := isFunction_of_isFunc hyp
  choose t htB hty htd using exists_node hyp
  have hsub {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) (hsy : s ⊆ y) {k : ℕ} (hk : dom s ⊆ zfNat k) :
      s ⊆ t k := node_subset hyf hs hsy (hty k) (htd k ▸ hk)
  have hpos := m.pos p₀ hp₀
  have hn : (0 : ℝ) < n + 1 := by positivity
  let A (i : ZFSet.{u}) (k : ℕ) := m.c p₀ ∩ Row m E i (t k)
  let B (i : ZFSet.{u}) := ⋂ k, A i k
  have hA (i k) : MeasurableSet (A i k) := (m.meas _ hp₀).inter (measurableSet_row m _ _)
  have hB (i) : MeasurableSet (B i) := .iInter fun k ↦ hA i k
  refine finite_of_disjoint (μ := m.μ) (B := B) (fun i _ ↦ hB i) (fun i hi j hj hij ↦ ?_)
    (div_pos hpos hn) fun i hi ↦ le_limit (hA i) (hB i) (h.mono fun x hx ↦ ?_) fun k ↦ ?_
  · refine measure_eq_zero_iff_ae_notMem.mpr (h.mono fun x hx ⟨h1, h2⟩ ↦ hij ?_)
    have hs := hx (Set.mem_iInter.mp h1 0).1
    have hall {i} (hi : i ∈ aleph1In M.carrier) (h : x ∈ B i) (s) (hsB : s ∈ rndBinSeqs.{u})
        (hsy : s ⊆ y) : x ∈ Row m E i s := by
      obtain ⟨k, hk, -⟩ := node_isFunc hsB
      exact hs.down i hi _ (htB k) s hsB (hsub hsB hsy (hk ▸ fun _ h ↦ h))
        (Set.mem_iInter.mp h k).2
    exact hs.uniq y hy i hi.1 j hj.1 (hall hi.1 h1) (hall hj.1 h2)
  · by_cases hxB : x ∈ B i
    · exact .of_forall fun k ↦ iff_of_true (Set.mem_iInter.mp hxB k) hxB
    · obtain ⟨l, hl⟩ : ∃ l, x ∉ A i l := by simpa [B] using hxB
      filter_upwards [eventually_ge_atTop l] with k hk
      refine iff_of_false (fun hxk ↦ hl ⟨hxk.1, ?_⟩) hxB
      exact (hx hxk.1).down i hi.1 _ (htB k) _ (htB l)
        (hsub (htB l) (hty l) (htd l ▸ zfNat_subset_iff.mpr hk)) hxk.2
  · have h1 := (hi.2 _ (htB k) (hty k)).le
    rw [div_le_iff₀ hn]
    nlinarith [measureReal_nonneg (μ := m.μ) (s := A i k)]

/-- Each point is a branch of a row with positive probability. -/
private theorem exists_big (hE : E ∈ M.carrier) (hp₀ : p₀ ∈ P.P)
    (h : ∀ᵐ x ∂m.μ, x ∈ m.c p₀ → IsSpread M.carrier L fun i t ↦ x ∈ Row m E i t)
    {y : ZFSet.{u}} (hy : y ∈ cantorRealsIn M.carrier) :
    ∃ i ∈ aleph1In M.carrier, ∃ n : ℕ,
      ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → Big m E p₀ i (zfNat n) t := by
  have hW := aleph1In_mem (M := M.carrier)
  have hc : {i | i ∈ aleph1In M.carrier}.Countable :=
    M.countable.mono fun _ h ↦ M.model.trans hW h
  let D (i : ZFSet.{u}) : Set m.X :=
    {x | x ∈ m.c p₀ ∧ ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → x ∈ Row m E i t}
  obtain ⟨i, hi, hD⟩ : ∃ i ∈ aleph1In M.carrier, m.μ (D i) ≠ 0 := by
    by_contra hno
    push Not at hno
    have h1 := (measure_biUnion_null_iff hc).mpr hno
    have h2 : m.μ (m.c p₀) = 0 := measure_eq_zero_iff_ae_notMem.mpr (by
      filter_upwards [h, measure_eq_zero_iff_ae_notMem.mp h1] with x hx hx' hxp
      obtain ⟨i, hi, h⟩ := (hx hxp).cover y hy
      exact hx' (Set.mem_biUnion (x := i) hi ⟨hxp, h⟩))
    exact (m.pos p₀ hp₀).ne' ((measureReal_eq_zero_iff).mpr h2)
  have hδ : 0 < m.μ.real (D i) :=
    lt_of_le_of_ne measureReal_nonneg fun h ↦ hD ((measureReal_eq_zero_iff).mp h.symm)
  obtain ⟨n, hn⟩ := exists_nat_gt (2 / m.μ.real (D i))
  refine ⟨i, hi, n, fun t ht hty ↦ ?_⟩
  have h1 : m.μ.real (D i) ≤ m.μ.real (m.c p₀ ∩ Row m E i t) :=
    measureReal_mono fun x hx ↦ ⟨hx.1, hx.2 t ht hty⟩
  obtain ⟨r, hr, hrd, hlt⟩ := m.exists_le_half
    (isRegularSet_dense hE (pair_mem (trans hW hi) (trans rndBinSeqs_mem ht))) hp₀
    (hδ.trans_le h1)
  refine ⟨r, hr.mem_left, hr, hrd, n, rfl, ?_⟩
  have h2 : m.μ.real (m.c p₀) ≤ 1 := measureReal_le_one
  rw [div_lt_iff₀ hδ] at hn
  have h3 : (0 : ℝ) ≤ n := Nat.cast_nonneg _
  have h4 : m.μ.real (D i) / 2 ≤ m.μ.real (m.c r) := by
    refine le_trans ?_ hlt.le
    unfold Row at h1
    linarith
  nlinarith

end Events

/-- **No condition of a poset of positive sets forces a partition of the points of the model into
closed sets which avoid the long sequences related to any given sequence.** -/
theorem _root_.TopologyByExample.Forcing.MeasureRep.not_forces_isSpread
    (m : MeasureRep M.carrier P) (hA : Avoiding M.carrier) (hE : E ∈ M.carrier)
    (hmono : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) (hp₀ : p₀ ∈ P.P)
    (hL : ∀ s ∈ rndBinSeqs.{u}, ∀ N ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧
      ZFSet.pair s t ∈ L ∧ N ∈ dom t) :
    ¬∀ G, IsGeneric P G → p₀ ∈ G →
      IsSpread M.carrier L fun i t ↦ ∃ p ∈ G, ZFSet.pair p (ZFSet.pair i t) ∈ E := by
  intro h
  replace h := ae_isSpread (m := m) hE hmono hp₀ h
  have hW := aleph1In_mem (M := M.carrier)
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hbig := definable_big m hE hp₀
  obtain ⟨j, hj, hjf, hji⟩ := hasInjectionIn_infinite_ord_prod_omega hW
    isOrdinal_aleph1In (omega_subset_alephNatIn 1)
  let R := ZFSet.pairSep (fun a t ↦ ∃ i ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair i n) a ∈ j ∧ ∀ s ∈ rndBinSeqs.{u}, s ⊆ t → Big m E p₀ i n s)
    (aleph1In M.carrier) rndBinSeqs.{u}
  have hR : R ∈ M.carrier := pairSep_mem (by zfdef [hbig]) hW hB
  have hRi {a t} : ZFSet.pair a t ∈ R ↔ a ∈ aleph1In M.carrier ∧ t ∈ rndBinSeqs.{u} ∧
      ∃ i ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair i n) a ∈ j ∧
        ∀ s ∈ rndBinSeqs.{u}, s ⊆ t → Big m E p₀ i n s := by
    constructor
    · intro h
      obtain ⟨_, hi, _, ht, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hi, ht, h⟩
    · exact fun ⟨hi, ht, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨a, hi, t, ht, rfl, h⟩
  have hjinj {i n i' n' a : ZFSet.{u}} (h1 : ZFSet.pair (ZFSet.pair i n) a ∈ j)
      (h2 : ZFSet.pair (ZFSet.pair i' n') a ∈ j) : i = i' ∧ n = n' := by
    obtain ⟨h1', ha⟩ := ZFSet.pair_mem_prod.mp (hjf.1 h1)
    exact ZFSet.pair_inj.mp (hji _ h1' _ (ZFSet.pair_mem_prod.mp (hjf.1 h2)).1 a ha h1 h2)
  -- the branches of a row
  have hrow {a y} (h : RowBranch R a y) : ∃ i ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair i n) a ∈ j ∧
        ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → Big m E p₀ i n t := by
    obtain ⟨-, -, i, hi, n, hn, hja, -⟩ := hRi.mp (h ∅ empty_mem_rndBinSeqs (ZFSet.empty_subset y))
    refine ⟨i, hi, n, hn, hja, fun t ht hty ↦ ?_⟩
    obtain ⟨-, -, i', -, n', -, hja', h'⟩ := hRi.mp (h t ht hty)
    obtain ⟨rfl, rfl⟩ := hjinj hja hja'
    exact h' t ht fun _ h ↦ h
  have hpc : PointCountable M.carrier (aleph1In M.carrier) R := by
    refine ⟨fun a ha t ht s hs hst h' ↦ ?_, fun y hy hyp ↦ ?_⟩
    · obtain ⟨-, -, i, hi, n, hn, hja, h1⟩ := hRi.mp h'
      exact hRi.mpr ⟨ha, hs, i, hi, n, hn, hja, fun v hv hvs ↦ h1 v hv fun _ h ↦ hst (hvs h)⟩
    · -- the set of the rows with the branch `y` is bounded
      have hdr := definable_rowBranch hR
      let K := ZFSet.sep (fun a ↦ RowBranch R a y) (aleph1In M.carrier)
      have hK : K ∈ M.carrier := sep_mem_of_definable (by zfdef [hdr]) hW
      have hKb : ¬IsCofinalAleph1In M.carrier K := fun hc ↦ by
        obtain ⟨n, hn, hcn⟩ := hc.exists_fibre hK ZFSet.sep_subset hω isCountableIn_omega
          (K := fun a n ↦ ∃ i ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.pair i n) a ∈ j ∧
            ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → Big m E p₀ i n t) (by zfdef [hbig]) fun a ha ↦ by
              obtain ⟨i, hi, n, hn, h⟩ := hrow (ZFSet.mem_sep.mp ha).2
              exact ⟨n, hn, i, hi, h⟩
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        refine infinite_of_cofinal hcn (fun _ h ↦ ZFSet.sep_subset (ZFSet.sep_subset h))
          (((finite_big hp₀ h (mem_cantorRealsIn.mpr ⟨hy, hyp⟩) n).image
            fun i ↦ apply j (ZFSet.pair i (zfNat n))).subset fun a ha ↦ ?_)
        obtain ⟨-, i, hi, hja, hb⟩ := ZFSet.mem_sep.mp ha
        exact ⟨i, ⟨hi, hb⟩, apply_eq_of_mem (isFunction_of_isFunc hjf) hja⟩
      obtain ⟨γ, hγ, hb⟩ : ∃ γ ∈ aleph1In M.carrier, ∀ a ∈ K, γ ∉ a := by
        simpa [IsCofinalAleph1In] using hKb
      have hγM := trans hW hγ
      have hs : insert γ γ ∈ aleph1In M.carrier := isLimitOrdinal_aleph1In.2.2 γ hγ
      obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn (insert_mem hγM hγM) hω
        (ZFSet.mem_insert γ γ) (isCountableIn_of_mem_aleph1In hs)
      refine ⟨f, hf, ⟨fun z hz ↦ ?_, hff.2⟩, fun a ha hay ↦ hfs a ?_⟩
      · obtain ⟨n, hn, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive _ hs ha⟩
      · have ho := isOrdinal_aleph1In (M := M.carrier)
        rcases (ho.mem ha).mem_trichotomous (ho.mem hγ) with h1 | h1 | h1
        · exact ZFSet.mem_insert_of_mem _ h1
        · exact h1 ▸ ZFSet.mem_insert _ _
        · exact (hb a (ZFSet.mem_sep.mpr ⟨ha, hay⟩) h1).elim
  have hth : IsThin M.carrier (aleph1In M.carrier) R rndBinSeqs.{u} := by
    refine ⟨rndBinSeqs_isSacksTree, fun a ha t ht ↦ ?_⟩
    by_cases hex : ZFSet.pair a t ∈ R
    · obtain ⟨-, -, i, hi, n, hn, hja, -⟩ := hRi.mp hex
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨s, hs, hts, hns⟩ := exists_not_big hp₀ hL h hi ht n
      refine ⟨s, hs, hts, fun h' ↦ hns ?_⟩
      obtain ⟨-, -, i', -, n', -, hja', h1⟩ := hRi.mp h'
      obtain ⟨rfl, rfl⟩ := hjinj hja hja'
      exact h1 s hs fun _ h ↦ h
    · exact ⟨t, ht, fun _ h ↦ h, hex⟩
  obtain ⟨y, hy, hyp, hno⟩ := hA R hR hpc ⟨_, hth⟩
  obtain ⟨i, hi, n, hbr⟩ := exists_big hE hp₀ h (mem_cantorRealsIn.mpr ⟨hy, hyp⟩)
  obtain ⟨a, ha, -⟩ := hjf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega n⟩)
  have haW := (ZFSet.pair_mem_prod.mp (hjf.1 ha)).2
  exact hno a haW fun t ht hty ↦ hRi.mpr ⟨haW, ht, i, hi, _, zfNat_mem_omega n, ha,
    fun s hs hst ↦ hbr s hs fun _ h ↦ hty (hst h)⟩

end TopologyByExample.Forcing.PartitionForcing
