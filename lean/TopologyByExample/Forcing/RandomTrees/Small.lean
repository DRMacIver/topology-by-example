/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.FilterMiller.Reals
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
public import TopologyByExample.Forcing.RandomSouslin.MeasureRep
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.RandomSouslin.Destroy

/-!
# Sets which rarely meet the predecessors of a point

Let a ccc poset be represented by sets of positive measure, and let a set `E` of the model decide a
relation on `ω₁`. For a set `z` of the model and a point `α` consider the event that some member of
`z` is related to `α`.

* `Small m p₀ E z α n`: each condition below `p₀` which forces the event has measure less than
  `2⁻ⁿ` times the measure of `p₀`. This is definable in the model.
* `FinBelow P p₀ E x α`: the condition `p₀` forces that only finitely many members of `x` are
  related to `α`.
* `FinBelow.exists_small`: in this case a finite set can be removed from `x` such that the event for
  the rest is as small as desired.
* `exists_forall_not_hit`: if the events for `z n` are small for almost all `n`, then below each
  condition some condition forces that only finitely many of them occur. This is the lemma of Borel
  and Cantelli.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel MeasureTheory FilterMiller

/-- The condition `t` forces that some member of `z` is related to `α`, as witnessed by one
member. -/
@[expose] def Hit (E z α t : ZFSet.{u}) : Prop := ∃ β ∈ z, ZFSet.pair t (ZFSet.pair β α) ∈ E

section Model

variable {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)

/-- The property `S` is dense below the condition `r`. -/
@[expose] def Clos (S : ZFSet.{u} → Prop) (r : ZFSet.{u}) : Prop :=
  r ∈ P.P ∧ ∀ q ∈ P.P, P.Le q r → ∃ s ∈ P.P, P.Le s q ∧ S s

/-- The condition `p₀` forces that only finitely many members of `x` are related to `α`. -/
@[expose] def FinBelow (p₀ E x α : ZFSet.{u}) : Prop :=
  ∀ q ∈ P.P, P.Le q p₀ → ∃ r ∈ P.P, P.Le r q ∧ ∃ e ∈ finSubsetsIn M (aleph1In M),
    ∀ β ∈ x, β ∉ e → ∀ t ∈ P.P, P.Le t r → ZFSet.pair t (ZFSet.pair β α) ∉ E

variable {P}

theorem definable3_hit {E : ZFSet.{u}} (hE : E ∈ M) : Definable3 M (Hit E) := by
  unfold Hit
  zfdef

theorem definable2_finBelow {p₀ E : ZFSet.{u}} (hp : p₀ ∈ M) (hE : E ∈ M) :
    Definable2 M (FinBelow P p₀ E) := by
  have hP := P.P_mem
  have hF := finSubsetsIn_mem (M := M) aleph1In_mem
  have hle := definable_le P
  unfold FinBelow
  generalize finSubsetsIn M (aleph1In M) = F at *
  zfdef [hle]

/-- The conditions below which a definable property is dense form a regular set. -/
theorem isRegularSet_clos {S : ZFSet.{u} → Prop} (hS : Definable1 M S) :
    IsRegularSet P (Clos P S) where
  definable := by
    have hP := P.P_mem
    have hle := definable_le P
    unfold Clos
    zfdef [hS, hle]
  down _ _ hqp h := ⟨hqp.mem_left, fun r hr hrq ↦ h.2 r hr (hrq.trans hqp)⟩
  up p hp h := ⟨hp, fun q _ hqp ↦ by
    obtain ⟨r, hrq, hr⟩ := h q hqp
    obtain ⟨s, hs, hsr, hS⟩ := hr.2 r hr.1 (.refl hr.1)
    exact ⟨s, hs, hsr.trans hrq, hS⟩⟩

theorem FinBelow.mono {p₀ E x y α : ZFSet.{u}} (h : FinBelow P p₀ E x α) (hy : y ⊆ x) :
    FinBelow P p₀ E y α := fun q hq hqp ↦
  let ⟨r, hr, hrq, e, he, h⟩ := h q hq hqp
  ⟨r, hr, hrq, e, he, fun β hβ ↦ h β (hy hβ)⟩

end Model

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E z x α : ZFSet.{u}}

/-- Each condition below `p₀` which forces that some member of `z` is related to `α` has measure
less than `2⁻ⁿ` times the measure of `p₀`. -/
@[expose] def Small (p₀ E z α : ZFSet.{u}) (n : ℕ) : Prop :=
  ∀ r ∈ P.P, P.Le r p₀ → Clos P (Hit E z α) r → ¬ m.μ.real (m.c p₀) ≤ 2 ^ n * m.μ.real (m.c r)

theorem definable3_small (hp : p₀ ∈ P.P) (hE : E ∈ M.carrier) :
    Definable3 M.carrier (fun z α n ↦ Small m p₀ E z α (de ℕ n)) := by
  have hP := P.P_mem
  have hle := definable_le P
  have hpM := trans hP hp
  have h1 : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  have hc := ((((m.compare 1).reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).spec hpM).spec h1)
  have hc : Definable2 M.carrier (fun r b ↦ p₀ ∈ P.P ∧ r ∈ P.P ∧ ∃ a c : ℕ, zfNat.{u} 1 = zfNat a ∧
      b = zfNat c ∧ (a : ℝ) * m.μ.real (m.c p₀) ≤ (1 : ℕ) * c * m.μ.real (m.c r)) :=
    hc.of_iff fun _ _ ↦ Iff.rfl
  have hw : Definable2 M.carrier (fun b n ↦ de ℕ b = 2 ^ de ℕ n) :=
    Term.eq (.ofDef (.var 0)) (.pow (.const 2) (.ofDef (.var 1)))
  have hh := definable3_hit hE
  have hcl : Definable3 M.carrier (fun z α r ↦ Clos P (Hit E z α) r) := by
    unfold Clos Definable3
    have : DefinablePred M.carrier (fun ρ ↦ Hit E (ρ 3) (ρ 4) (ρ 0)) :=
      (hh.reindex (fun | 0 => 3 | 1 => 4 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    zfdef [hle, hh]
  have key : Definable3 M.carrier (fun z α n ↦ ∀ r ∈ P.P, P.Le r p₀ → Clos P (Hit E z α) r →
      ¬ ∃ b ∈ ZFSet.omega, de ℕ b = 2 ^ de ℕ n ∧ (p₀ ∈ P.P ∧ r ∈ P.P ∧ ∃ a c : ℕ,
        zfNat.{u} 1 = zfNat a ∧ b = zfNat c ∧
          (a : ℝ) * m.μ.real (m.c p₀) ≤ (1 : ℕ) * c * m.μ.real (m.c r))) := by
    zfdef [hle, hcl, hw, hc]
  refine key.of_iff fun ρ _ ↦ forall₂_congr fun r hr ↦ forall₂_congr fun _ _ ↦ not_congr ?_
  constructor
  · rintro ⟨_, -, hb, -, -, a, c, ha, rfl, h⟩
    obtain rfl := zfNat_injective ha
    have hc : c = 2 ^ de ℕ (ρ 2) := by rw [← hb]; exact (nt_zfNat c).symm
    simpa [hc] using h
  · intro h
    exact ⟨zfNat (2 ^ de ℕ (ρ 2)), zfNat_mem_omega _, nt_zfNat _, hp, hr, 1, _, rfl, rfl,
      by simpa using h⟩

variable {m}

theorem Small.mono {y : ZFSet.{u}} {n : ℕ} (h : Small m p₀ E z α n) (hy : y ⊆ z) :
    Small m p₀ E y α n := fun r hr hrp hc ↦
  h r hr hrp ⟨hc.1, fun q hq hqr ↦
    let ⟨s, hs, hsq, β, hβ, h⟩ := hc.2 q hq hqr; ⟨s, hs, hsq, β, hy hβ, h⟩⟩

section

variable (hr : ∀ w, IsRegularSet P fun p ↦ ZFSet.pair p w ∈ E)
include hr

theorem Hit.down {s t : ZFSet.{u}} (h : Hit E z α t) (hst : P.Le s t) : Hit E z α s :=
  let ⟨β, hβ, h⟩ := h
  ⟨β, hβ, (hr _).down _ _ hst h⟩

/-- The measure of the event for a small set. -/
theorem Small.measure_le {n : ℕ} (h : Small m p₀ E z α n) (hp : p₀ ∈ P.P) (hE : E ∈ M.carrier)
    (hz : z ∈ M.carrier) (hα : α ∈ M.carrier) :
    m.μ.real (m.c p₀ ∩ m.event (Hit E z α)) ≤ 2 * m.μ.real (m.c p₀) * (1 / 2) ^ n := by
  have hreg : IsRegularSet P (Clos P (Hit E z α)) := by
    refine isRegularSet_clos ?_
    have hh := definable3_hit hE
    zfdef [hh]
  have hsub : m.event (Hit E z α) ⊆ m.event (Clos P (Hit E z α)) := by
    refine Set.iUnion₂_subset fun q hq ↦ m.subset_event hq.1 ⟨hq.1, fun r hr' hrq ↦ ?_⟩
    exact ⟨r, hr', .refl hr', Hit.down hr hq.2 hrq⟩
  have hle : m.μ.real (m.c p₀ ∩ m.event (Hit E z α)) ≤
      m.μ.real (m.c p₀ ∩ m.event (Clos P (Hit E z α))) :=
    measureReal_mono (Set.inter_subset_inter_right _ hsub) (measure_ne_top _ _)
  have hpos := m.pos p₀ hp
  by_cases h0 : 0 < m.μ.real (m.c p₀ ∩ m.event (Clos P (Hit E z α)))
  · obtain ⟨r, hrp, hc, hlt⟩ := m.exists_le_half hreg hp h0
    have h1 := not_le.mp (h r hrp.mem_left hrp hc)
    have h2 : (0 : ℝ) < 2 ^ n := by positivity
    rw [one_div, inv_pow, ← div_eq_mul_inv, le_div_iff₀ h2]
    nlinarith
  · exact hle.trans ((not_lt.mp h0).trans (by positivity))

end

/-- **Removing a finite set.** If `p₀` forces that only finitely many members of `x` are related to
`α`, then for some finite set `e` it is unlikely that a member of `x \ e` is related to `α`. -/
theorem FinBelow.exists_small (h : FinBelow P p₀ E x α) (hp : p₀ ∈ P.P) (hE : E ∈ M.carrier)
    (hx : x ∈ M.carrier) (hα : α ∈ M.carrier) (n : ℕ) :
    ∃ e ∈ finSubsetsIn M.carrier (aleph1In M.carrier), Small m p₀ E (x \ e) α n := by
  classical
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP := P.P_mem
  have hF := finSubsetsIn_mem (M := M.carrier) hW
  have hle := definable_le P
  have hpM := trans hP hp
  -- `T q e`: the condition `q` forces that all predecessors in `x` are in `e`
  let T (q e : ZFSet.{u}) := ∀ β ∈ x, β ∉ e → ∀ t ∈ P.P, P.Le t q →
    ZFSet.pair t (ZFSet.pair β α) ∉ E
  let D (q : ZFSet.{u}) := (∃ e ∈ finSubsetsIn M.carrier (aleph1In M.carrier), T q e) ∨
    ∀ s ∈ P.P, P.Le s q → ¬ P.Le s p₀
  have hD : Definable1 M.carrier D := by
    unfold D T
    generalize finSubsetsIn M.carrier (aleph1In M.carrier) = F at *
    zfdef [hle]
  have hpos := m.pos p₀ hp
  obtain ⟨Q, hQ, -, hε⟩ := m.exhaust_dense hD (fun p hpP ↦ by
    by_cases hc : ∃ s ∈ P.P, P.Le s p ∧ P.Le s p₀
    · obtain ⟨s, hs, hsp, hs₀⟩ := hc
      obtain ⟨r, -, hrs, e, he, hT⟩ := h s hs hs₀
      exact ⟨r, hrs.trans hsp, .inl ⟨e, he, hT⟩⟩
    · push Not at hc
      exact ⟨p, .refl hpP, .inr hc⟩)
    (show 0 < m.μ.real (m.c p₀) / 2 ^ n by positivity)
  have hex (q : ZFSet.{u}) : ∃ e : ZFSet.{u}, e ⊆ aleph1In M.carrier ∧ {a | a ∈ e}.Finite ∧
      (D q → T q e ∨ ∀ s ∈ P.P, P.Le s q → ¬ P.Le s p₀) := by
    by_cases hq : ∃ e ∈ finSubsetsIn M.carrier (aleph1In M.carrier), T q e
    · obtain ⟨e, he, hT⟩ := hq
      obtain ⟨h1, h2⟩ := (mem_finSubsetsIn_iff hW).mp he
      exact ⟨e, h1, h2, fun _ ↦ .inl hT⟩
    · exact ⟨∅, ZFSet.empty_subset _, by simp, fun h ↦ .inr (h.resolve_left hq)⟩
  choose g hgs hgf hg using hex
  have hfin : {a | ∃ q ∈ Q, a ∈ g q}.Finite := by
    have : {a | ∃ q ∈ Q, a ∈ g q} = ⋃ q ∈ Q, {a | a ∈ g q} := by ext; simp
    rw [this]
    exact Q.finite_toSet.biUnion fun q _ ↦ hgf q
  obtain ⟨e, he, hem⟩ := CccPrecaliber.exists_finite_mem hW hfin.toFinset fun a ha ↦ by
    obtain ⟨q, -, ha⟩ := hfin.mem_toFinset.mp ha
    exact hgs q ha
  refine ⟨e, he, fun r hr hrp hc hle ↦ ?_⟩
  have h0 : m.μ.real (⋃ q ∈ Q, m.c r ∩ m.c q) = 0 := by
    refine le_antisymm ((measureReal_biUnion_finset_le _ _).trans
      (Finset.sum_nonpos fun q hq ↦ ?_)) measureReal_nonneg
    refine (m.null_of_not_compat hr (hQ q hq).1 ?_).le
    rintro ⟨s, hs, hsr, hsq⟩
    rcases hg q (hQ q hq).2 with hT | hT
    · obtain ⟨t, ht, hts, β, hβ, hE⟩ := hc.2 s hs hsr
      obtain ⟨hβx, hβe⟩ := ZFSet.mem_sdiff.mp hβ
      exact hT β hβx (fun h ↦ hβe ((hem β).mpr (hfin.mem_toFinset.mpr ⟨q, hq, h⟩))) t ht
        (hts.trans hsq) hE
    · exact hT s hs hsq (hsr.trans hrp)
  have h1 : m.μ.real (m.c r) ≤ m.μ.real (⋃ q ∈ Q, m.c q)ᶜ +
      m.μ.real (⋃ q ∈ Q, m.c r ∩ m.c q) := by
    refine (measureReal_mono (fun y hy ↦ ?_) (measure_ne_top _ _)).trans
      (measureReal_union_le _ _)
    by_cases hyQ : y ∈ ⋃ q ∈ Q, m.c q
    · obtain ⟨q, hq, hyq⟩ := Set.mem_iUnion₂.mp hyQ
      exact .inr (Set.mem_iUnion₂.mpr ⟨q, hq, hy, hyq⟩)
    · exact .inl hyQ
  have h2 : m.μ.real (m.c r) < m.μ.real (m.c p₀) / 2 ^ n := by linarith
  rw [lt_div_iff₀ (by positivity)] at h2
  linarith

/-- **Borel and Cantelli.** If the events for the sets `z n` are small for almost all `n`, then
below each condition some condition forces that only finitely many of them occur. -/
theorem exists_forall_not_hit (hr : ∀ w, IsRegularSet P fun p ↦ ZFSet.pair p w ∈ E)
    (hp : p₀ ∈ P.P) (hE : E ∈ M.carrier) {Z : ZFSet.{u}} (hZ : Z ∈ M.carrier) {z : ℕ → ZFSet.{u}}
    (hz : ∀ n, z n ∈ M.carrier) (hZz : ∀ n w, ZFSet.pair (zfNat n) w ∈ Z ↔ w = z n)
    (hα : α ∈ M.carrier) {k : ℕ} (h : ∀ n, k ≤ n → Small m p₀ E (z n) α n) {q : ZFSet.{u}}
    (hq : P.Le q p₀) :
    ∃ r, P.Le r q ∧ ∃ j : ℕ, ∀ n, j ≤ n → ∀ t, P.Le t r → ¬ Hit E (z n) α t := by
  by_contra! hno
  have hh := definable3_hit hE
  have hZd := dom_mem hZ
  have hZr := ran_mem hZ
  -- the event that some of the later sets are hit
  let B (j : ℕ) (t : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, zfNat j ⊆ n ∧
    ∃ w ∈ ran Z, ZFSet.pair n w ∈ Z ∧ Hit E w α t
  have hB (j : ℕ) {t : ZFSet.{u}} : B j t ↔ ∃ n, j ≤ n ∧ Hit E (z n) α t := by
    constructor
    · rintro ⟨n, hn, hjn, w, -, hw, h⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain rfl := (hZz n w).mp hw
      exact ⟨n, zfNat_subset_iff.mp hjn, h⟩
    · rintro ⟨n, hjn, h⟩
      have hm := (hZz n _).mpr rfl
      exact ⟨_, zfNat_mem_omega n, zfNat_subset_iff.mpr hjn, _, mem_ran.mpr ⟨_, hm⟩, hm, h⟩
  have hBd (j : ℕ) : Definable1 M.carrier (B j) := by
    have hj : zfNat.{u} j ∈ M.carrier := trans omega_mem (zfNat_mem_omega j)
    unfold B
    zfdef [hh]
  have hpos := m.pos p₀ hp
  have hqP := hq.mem_left
  have hle (j : ℕ) (hj : k ≤ j) :
      m.μ.real (m.c q) ≤ 4 * m.μ.real (m.c p₀) * (1 / 2) ^ j := by
    have h0 : m.μ.real (m.c q \ m.event (B j)) = 0 := m.null_diff_event (hBd j) hqP fun r hrq ↦ by
      obtain ⟨n, hn, t, htr, h⟩ := hno r hrq j
      exact ⟨t, htr, (hB j).mpr ⟨n, hn, h⟩⟩
    have hsub : m.c q ∩ m.event (B j) ⊆ ⋃ i, m.c p₀ ∩ m.event (Hit E (z (j + i)) α) := by
      rintro y ⟨hy, hyB⟩
      obtain ⟨t, ⟨ht, hBt⟩, hyt⟩ := Set.mem_iUnion₂.mp hyB
      obtain ⟨n, hn, h⟩ := (hB j).mp hBt
      obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hn
      exact Set.mem_iUnion.mpr ⟨i, m.mono _ _ hq hy, m.subset_event ht h hyt⟩
    let a (i : ℕ) : ℝ := 2 * m.μ.real (m.c p₀) * (1 / 2) ^ (j + i)
    have ha : HasSum a (4 * m.μ.real (m.c p₀) * (1 / 2) ^ j) := by
      have := hasSum_geometric_two.mul_left (2 * m.μ.real (m.c p₀) * (1 / 2) ^ j)
      convert this using 1
      · ext i
        simp only [a, pow_add]
        ring
      · ring
    have h1 : m.μ (m.c q ∩ m.event (B j)) ≤
        ENNReal.ofReal (4 * m.μ.real (m.c p₀) * (1 / 2) ^ j) := by
      refine (measure_mono hsub).trans ((measure_iUnion_le _).trans ?_)
      rw [← ha.tsum_eq, ENNReal.ofReal_tsum_of_nonneg (fun i ↦ by positivity) ha.summable]
      refine tsum_le_tsum fun i ↦ ?_
      rw [← ofReal_measureReal (measure_ne_top _ _)]
      exact ENNReal.ofReal_le_ofReal
        ((h (j + i) (by omega)).measure_le hr hp hE (hz _) hα)
    have h2 : m.μ.real (m.c q ∩ m.event (B j)) ≤ 4 * m.μ.real (m.c p₀) * (1 / 2) ^ j :=
      ENNReal.toReal_le_of_le_ofReal (by positivity) h1
    have h3 : m.μ.real (m.c q) ≤ m.μ.real (m.c q ∩ m.event (B j)) +
        m.μ.real (m.c q \ m.event (B j)) := by
      refine (measureReal_mono (fun y hy ↦ ?_) (measure_ne_top _ _)).trans
        (measureReal_union_le _ _)
      by_cases hyB : y ∈ m.event (B j)
      exacts [.inl ⟨hy, hyB⟩, .inr ⟨hy, hyB⟩]
    linarith
  have hlim : Filter.Tendsto (fun j : ℕ ↦ 4 * m.μ.real (m.c p₀) * (1 / 2 : ℝ) ^ j) Filter.atTop
      (nhds 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
      (by norm_num)).const_mul (4 * m.μ.real (m.c p₀))
  obtain ⟨j, hj, hj'⟩ := ((hlim.eventually (gt_mem_nhds (m.pos q hqP))).and
    (Filter.eventually_ge_atTop k)).exists
  exact (hle j hj').not_gt hj

end TopologyByExample.Forcing.RandomTrees
