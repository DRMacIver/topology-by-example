/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.OpenProblems.Resolved.SuccLine
import TopologyByExample.Theorems.LayeredPairingExistence
import Mathlib.Order.Filter.AtTopBot.Finite

/-!
# A scale of length `μ⁺`

We prove in ZFC that for some singular strong limit cardinal `μ` of countable cofinality there are a
sequence of well-ordered sets with increasing regular cofinalities below `μ` and a sequence of
length `μ⁺` of functions in their product that is dominating modulo finite sets. This is a case of
a theorem of S. Shelah on the existence of scales (*Cardinal Arithmetic*); since `μ` is a strong
limit, the proof is easy. One starts with any increasing sequence of functions of length `μ⁺`. As
`μ⁺ > 2 ^ ℵ₀` it has an exact upper bound. The cofinalities of the values of this bound converge to
`μ`, because a bounded infinite part of them would give a set of at most `μ` functions which is
cofinal on that part.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.DominatingScale

open SuccLine

/-- A dominating family of length `μ⁺` in the product of the sets of all points below `h n`, where
the cofinality of `h n` increases with `n`. -/
structure Scale (μ : Cardinal.{0}) where
  /-- The coordinate sets. -/
  V : ℕ → Type
  /-- The orders of the coordinate sets. -/
  [ord : ∀ n, LinearOrder (V n)]
  /-- The upper bound. -/
  h : ∀ n, V n
  /-- The functions of the scale. -/
  f : Line μ → ∀ n, V n
  /-- The cofinality of `h n`. -/
  cf : ℕ → Cardinal.{0}
  lt_h : ∀ α n, f α n < h n
  dominating : ∀ g : ∀ n, V n, (∀ n, g n < h n) → ∃ α, ∀ β, α ≤ β → ∀ᶠ n in atTop, g n < f β n
  strictMono : StrictMono cf
  aleph0_le : ∀ n, ℵ₀ ≤ cf n
  cofinal : ∀ n, ∃ D : Set (V n), #D ≤ cf n ∧ (∀ d ∈ D, d < h n) ∧ ∀ x < h n, ∃ d ∈ D, x ≤ d
  bounded : ∀ n, ∀ A : Set (V n), (∀ a ∈ A, a < h n) → #A < cf n → ∃ x < h n, ∀ a ∈ A, a < x

attribute [instance] Scale.ord

variable {μ : Cardinal.{0}}

/-- A map of the line into a set of size at most `μ` has an unbounded fibre. -/
theorem exists_unbounded_fibre (hμ : ℵ₀ ≤ μ) {C : Type} (hC : #C ≤ μ) (c : Line μ → C) :
    ∃ x, ∀ α, ∃ β, α < β ∧ c β = x := by
  by_contra! h
  choose b hb using h
  obtain ⟨γ, hγ⟩ := exists_bound hμ hC b
  exact hb _ γ (hγ (c γ)) rfl

section Exact

variable {V : ℕ → Type} [∀ n, LinearOrder (V n)] [∀ n, WellFoundedLT (V n)] [∀ n, OrderTop (V n)]

/-- An increasing sequence of length `μ⁺ > 2 ^ ℵ₀` has an exact upper bound. -/
private theorem exists_exact (hμ : 𝔠 ≤ μ) (f : Line μ → ∀ n, V n)
    (hf : ∀ α β, α < β → ∀ᶠ n in atTop, f α n < f β n) :
    ∃ h : ∀ n, V n, (∀ α, ∀ᶠ n in atTop, f α n ≤ h n) ∧
      ∀ g : ∀ n, V n, ∃ α, ∀ᶠ n in atTop, g n < h n → g n < f α n := by
  classical
  let Bad (h g : ∀ n, V n) : Prop := ∀ α, ∃ᶠ n in atTop, g n < h n ∧ f α n ≤ g n
  let G (h : ∀ n, V n) : ∀ n, V n := if H : ∃ g, Bad h g then H.choose else h
  let X := Σ n, V n
  let un (e : ℕ → X) (n : ℕ) : V n := if H : (e n).1 = n then H ▸ (e n).2 else ⊤
  have hun (h : ∀ n, V n) : un (fun n ↦ ⟨n, h n⟩) = h := by ext n; simp [un]
  obtain ⟨S, hS, hSc, hST⟩ := exists_closed_under_operations (X := X) (I := ℕ)
    (fun i e ↦ ⟨i, G (un e) i⟩) (mk_nat.trans_le aleph0_le_continuum)
    (D := range fun n ↦ (⟨n, ⊤⟩ : X)) (mk_range_le.trans (mk_nat.trans_le aleph0_le_continuum))
  have hk (α : Line μ) (n : ℕ) : ∃ s : V n, (⟨n, s⟩ ∈ S ∧ f α n ≤ s) ∧
      ∀ t, ⟨n, t⟩ ∈ S → f α n ≤ t → s ≤ t := by
    obtain ⟨s, hs, hmin⟩ := wellFounded_lt.has_min {s : V n | ⟨n, s⟩ ∈ S ∧ f α n ≤ s}
      ⟨⊤, hS ⟨n, rfl⟩, le_top⟩
    exact ⟨s, hs, fun t ht hαt ↦ not_lt.1 (hmin t ⟨ht, hαt⟩)⟩
  choose k hkS hkmin using hk
  obtain ⟨h', hh'⟩ := exists_unbounded_fibre (aleph0_le_continuum.trans hμ) (C := ℕ → S)
    (by
      rw [← power_def, mk_nat]
      exact (power_le_power_right hSc).trans (continuum_power_aleph0.trans_le hμ))
    fun α n ↦ ⟨⟨n, k α n⟩, (hkS α n).1⟩
  obtain ⟨α₀, -, hα₀⟩ := hh' SuccLine.nonempty.some
  let h := k α₀
  have hh (α) : ∃ β, α < β ∧ k β = h := by
    obtain ⟨β, hβ, h1⟩ := hh' α
    refine ⟨β, hβ, funext fun n ↦ ?_⟩
    have h2 := congrArg Subtype.val (congrFun (h1.trans hα₀.symm) n)
    exact eq_of_heq (Sigma.mk.inj_iff.1 h2).2
  refine ⟨h, fun α ↦ ?_, ?_⟩
  · obtain ⟨β, hβ, h1⟩ := hh α
    filter_upwards [hf α β hβ] with n hn
    exact hn.le.trans (h1 ▸ (hkS β n).2)
  · by_contra! H
    have H' : ∃ g, Bad h g := H.imp fun g hg α ↦ hg α
    have h1 : G h = H'.choose := dite_eq_left H'
    have h2 : Bad h (G h) := h1 ▸ H'.choose_spec
    have h3 (n) : (⟨n, G h n⟩ : X) ∈ S := by
      have := hST n (fun n ↦ ⟨n, h n⟩) fun n ↦ (hkS α₀ n).1
      rwa [hun] at this
    obtain ⟨β, -, h4⟩ := hh α₀
    obtain ⟨n, hn, hn'⟩ := (h2 β).exists
    exact (hkmin β n _ (h3 n) hn').not_gt (h4 ▸ hn)

/-- The least size of a cofinal set of points below `x`. -/
private noncomputable def cofBelow {L : Type} [LinearOrder L] (x : L) : Cardinal.{0} :=
  sInf {ν | ∃ D : Set L, #D = ν ∧ (∀ d ∈ D, d < x) ∧ ∀ y < x, ∃ d ∈ D, y ≤ d}

private theorem exists_cofinal {L : Type} [LinearOrder L] (x : L) :
    ∃ D : Set L, #D = cofBelow x ∧ (∀ d ∈ D, d < x) ∧ ∀ y < x, ∃ d ∈ D, y ≤ d :=
  csInf_mem (s := {ν | ∃ D : Set L, #D = ν ∧ (∀ d ∈ D, d < x) ∧ ∀ y < x, ∃ d ∈ D, y ≤ d})
    ⟨_, Iio x, rfl, fun _ h ↦ h, fun y hy ↦ ⟨y, hy, le_rfl⟩⟩

private theorem exists_lt_of_mk_lt {L : Type} [LinearOrder L] {x : L} {A : Set L}
    (hA : ∀ a ∈ A, a < x) (hc : #A < cofBelow x) : ∃ y < x, ∀ a ∈ A, a < y := by
  by_contra! h
  exact (csInf_le' (s := {ν | ∃ D : Set L, #D = ν ∧ (∀ d ∈ D, d < x) ∧ ∀ y < x, ∃ d ∈ D, y ≤ d})
    ⟨A, rfl, hA, h⟩).not_gt hc

private theorem cofBelow_le {L : Type} [LinearOrder L] (x : L) : cofBelow x ≤ #L := by
  obtain ⟨D, hD, -⟩ := exists_cofinal x
  exact hD ▸ mk_set_le D

omit [∀ n, WellFoundedLT (V n)] [∀ n, OrderTop (V n)] in
/-- The cofinalities of the exact upper bound are large. -/
private theorem eventually_lt_cof (hμ : ℵ₀ ≤ μ) {f : Line μ → ∀ n, V n}
    (hf : ∀ α β, α < β → ∀ᶠ n in atTop, f α n < f β n) {h : ∀ n, V n}
    (hub : ∀ α, ∀ᶠ n in atTop, f α n ≤ h n)
    (hex : ∀ g : ∀ n, V n, ∃ α, ∀ᶠ n in atTop, g n < h n → g n < f α n)
    {ν : Cardinal.{0}} (hν₀ : ν ≠ 0) (hν : ν ^ ℵ₀ ≤ μ) : ∀ᶠ n in atTop, ν < cofBelow (h n) := by
  classical
  by_contra H
  have H1 : ∃ᶠ n in atTop, cofBelow (h n) ≤ ν := by simpa [Filter.Frequently] using H
  choose D hDc hDlt hD using fun n ↦ exists_cofinal (h n)
  let I := {n // cofBelow (h n) ≤ ν ∧ (D n).Nonempty}
  have hd (α : Line μ) (n : I) : ∃ d : D n.val, f α n < h n → f α n ≤ d := by
    by_cases hn : f α n < h n
    · obtain ⟨d, hd, h1⟩ := hD n (f α n) hn
      exact ⟨⟨d, hd⟩, fun _ ↦ h1⟩
    · exact ⟨⟨_, n.property.2.some_mem⟩, fun h1 ↦ (hn h1).elim⟩
  choose d hd using hd
  have hC : #(∀ n : I, D n.val) ≤ μ := by
    rw [mk_pi]
    refine (Cardinal.prod_le_prod _ (fun _ : I ↦ ν) fun n ↦
      (hDc n.val).trans_le n.property.1).trans ?_
    rw [prod_const, lift_id, lift_id]
    exact (power_le_power_left hν₀ mk_le_aleph0).trans hν
  obtain ⟨d₀, hd₀⟩ := exists_unbounded_fibre hμ hC d
  let g (n : ℕ) : V n := if H : cofBelow (h n) ≤ ν ∧ (D n).Nonempty then d₀ ⟨n, H⟩ else h n
  obtain ⟨α, hα⟩ := hex g
  obtain ⟨β, hβ, rfl⟩ := hd₀ α
  obtain ⟨γ, hγ⟩ := exists_gt' hμ β
  obtain ⟨n, hn, h1, h2, h3, h4⟩ := (H1.and_eventually
    (hα.and ((hf α β hβ).and ((hf β γ hγ).and (hub γ))))).exists
  have h5 : f β n < h n := h3.trans_le h4
  have h6 : (D n).Nonempty := (hD n _ h5).imp fun d hd ↦ hd.1
  have h7 : g n = d β ⟨n, hn, h6⟩ := dite_eq_left ⟨hn, h6⟩
  rw [h7] at h1
  exact ((h1 (hDlt n _ (d β ⟨n, hn, h6⟩).property)).trans h2).not_ge (hd β ⟨n, hn, h6⟩ h5)

end Exact

/-! ### The cardinal `μ` and the first sequence -/

/-- A sequence of cardinals starting with the continuum, each the power of the one before. -/
@[expose] noncomputable def bet : ℕ → Cardinal.{0}
  | 0 => 𝔠
  | n + 1 => 2 ^ bet n

/-- A singular strong limit cardinal. -/
@[expose] noncomputable def limitCardinal : Cardinal.{0} := Cardinal.sum bet

private theorem bet_mono : Monotone bet := monotone_nat_of_le_succ fun n ↦ (cantor (bet n)).le

private theorem continuum_le_bet (n : ℕ) : 𝔠 ≤ bet n := bet_mono (Nat.zero_le n)

private theorem aleph0_le_bet (n : ℕ) : ℵ₀ ≤ bet n := aleph0_le_continuum.trans (continuum_le_bet n)

private theorem bet_le (n : ℕ) : bet n ≤ limitCardinal := le_sum bet n

private theorem bet_lt (n : ℕ) : bet n < limitCardinal := (cantor _).trans_le (bet_le (n + 1))

theorem continuum_le : 𝔠 ≤ limitCardinal := bet_le 0

theorem aleph0_le_limitCardinal : ℵ₀ ≤ limitCardinal := aleph0_le_continuum.trans continuum_le

private theorem exists_le_bet {ν : Cardinal.{0}} (hν : ν < limitCardinal) : ∃ n, ν ≤ bet n := by
  by_contra! h
  refine hν.not_ge (show Cardinal.sum bet ≤ ν from
    (Cardinal.sum_le_sum bet (fun _ ↦ ν) fun n ↦ (h n).le).trans ?_)
  rw [sum_const, lift_id, lift_id, mk_nat]
  exact (mul_eq_right ((aleph0_le_bet 0).trans (h 0).le) ((aleph0_le_bet 0).trans (h 0).le)
    aleph0_ne_zero).le

private theorem bet_power_le (n : ℕ) : bet n ^ ℵ₀ ≤ limitCardinal := by
  refine le_trans ?_ (bet_le (n + 1))
  refine (power_le_power_right (cantor (bet n)).le).trans ?_
  rw [← power_mul, mul_eq_left (aleph0_le_bet n) (aleph0_le_bet n) aleph0_ne_zero]
  exact le_rfl

private theorem exists_dominating {ι : Type} (hι : #ι ≤ limitCardinal)
    (F : ι → ∀ n, Line (bet n)) : ∃ g : ∀ n, Line (bet n), ∀ j, ∀ᶠ n in atTop, F j n < g n := by
  obtain ⟨e⟩ : Nonempty (ι ↪ Σ n, (bet n).out) := by
    rw [← Cardinal.le_def, mk_sigma]
    simpa [limitCardinal] using hι
  have h (n : ℕ) : #{j // (e j).1 ≤ n} ≤ bet n := by
    let u (j : {j // (e j).1 ≤ n}) : Σ k : Fin (n + 1), (bet k).out :=
      ⟨⟨(e j.val).1, Nat.lt_succ_of_le j.property⟩, (e j.val).2⟩
    have hu : Function.Injective u := by
      intro i j hij
      refine Subtype.ext (e.injective ?_)
      exact congrArg (fun z : Σ k : Fin (n + 1), (bet k).out ↦ (⟨z.1, z.2⟩ : Σ n, (bet n).out)) hij
    refine (mk_le_of_injective hu).trans ?_
    rw [mk_sigma]
    refine (Cardinal.sum_le_sum _ (fun _ ↦ bet n) fun k ↦ ?_).trans ?_
    · rw [mk_out]
      exact bet_mono (Nat.lt_succ_iff.1 k.isLt)
    · rw [sum_const, lift_id, lift_id]
      exact mul_le_of_le (aleph0_le_bet n) (mk_le_aleph0.trans (aleph0_le_bet n)) le_rfl
  choose g hg using fun n ↦ exists_bound (aleph0_le_bet n) (h n) fun j ↦ F j.val n
  refine ⟨g, fun j ↦ ?_⟩
  filter_upwards [eventually_ge_atTop (e j).1] with n hn
  exact hg n ⟨j, hn⟩

private theorem exists_increasing : ∃ f : Line limitCardinal → ∀ n, Line (bet n),
    ∀ α β, α < β → ∀ᶠ n in atTop, f α n < f β n := by
  let step (β : Line limitCardinal) (F : ∀ α, α < β → ∀ n, Line (bet n)) : ∀ n, Line (bet n) :=
    (exists_dominating (ι := Iio β) (mk_Iio_le β) fun α ↦ F α.val α.property).choose
  let f := wellFounded_lt.fix step
  refine ⟨f, fun α β hαβ ↦ ?_⟩
  have h1 : f β = step β fun α _ ↦ f α := wellFounded_lt.fix_eq step β
  rw [h1]
  exact (exists_dominating (ι := Iio β) (mk_Iio_le β) fun α ↦ f α.val).choose_spec ⟨α, hαβ⟩

/-- There is a scale of length `μ⁺` for the cardinal `μ = limitCardinal`. -/
theorem exists_scale : Nonempty (Scale limitCardinal) := by
  classical
  have hμ := aleph0_le_limitCardinal
  obtain ⟨f₀, hf₀⟩ := exists_increasing
  let V (n : ℕ) : Type := WithTop (Line (bet n))
  let f (α : Line limitCardinal) (n : ℕ) : V n := (f₀ α n : WithTop (Line (bet n)))
  have hf : ∀ α β, α < β → ∀ᶠ n in atTop, f α n < f β n := fun α β h ↦
    (hf₀ α β h).mono fun n hn ↦ WithTop.coe_lt_coe.2 hn
  obtain ⟨h, hub, hex⟩ := exists_exact continuum_le f hf
  let cf (n : ℕ) : Cardinal.{0} := cofBelow (h n)
  have hcf (n : ℕ) : cf n < limitCardinal := by
    refine (cofBelow_le _).trans_lt (lt_of_le_of_lt ?_ (bet_lt (n + 1)))
    have : #(V n) = #(Line (bet n)) + 1 := mk_option
    rw [this, mk_line]
    exact add_le_of_le (aleph0_le_bet _) (Order.succ_le_of_lt (cantor _))
      (one_le_aleph0.trans (aleph0_le_bet _))
  have hev {ν : Cardinal.{0}} (hν : ν < limitCardinal) : ∀ᶠ n in atTop, ν < cf n := by
    obtain ⟨n, hn⟩ := exists_le_bet hν
    exact (eventually_lt_cof hμ hf hub hex (continuum_pos.trans_le (continuum_le_bet n)).ne'
      (bet_power_le n)).mono fun k hk ↦ hn.trans_lt hk
  -- a subsequence with increasing cofinalities
  have hT (N : ℕ) : ∃ n > N, ℵ₀ ≤ cf n ∧ ∀ i < n, cf i < cf n := by
    obtain ⟨M, hM⟩ := eventually_atTop.1 (hev (aleph0_le_continuum.trans_lt (cantor 𝔠) |>.trans_le
      (bet_le 1)))
    obtain ⟨i₀, -, hi₀⟩ := (Finset.range (max N M + 1)).exists_max_image cf ⟨0, by simp⟩
    have h1 : ∃ n, cf i₀ < cf n := (hev (hcf i₀)).exists
    have h2 (i) (hi : i ≤ max N M) : cf i ≤ cf i₀ := hi₀ i (by simpa [Nat.lt_succ_iff] using hi)
    have h3 : max N M < Nat.find h1 := by
      by_contra! h4
      exact (h2 _ h4).not_gt (Nat.find_spec h1)
    refine ⟨Nat.find h1, (le_max_left _ _).trans_lt h3,
      (hM _ ((le_max_right _ _).trans h3.le)).le, fun i hi ↦ ?_⟩
    exact (not_lt.1 (Nat.find_min h1 hi)).trans_lt (Nat.find_spec h1)
  obtain ⟨φ, hφ, hφT⟩ := Filter.extraction_of_frequently_atTop (P := fun n ↦ ℵ₀ ≤ cf n ∧
    ∀ i < n, cf i < cf n) (frequently_atTop'.2 hT)
  have hpos (n : ℕ) : ∃ x, x < h (φ n) := by
    obtain ⟨x, hx, -⟩ := exists_lt_of_mk_lt (x := h (φ n)) (A := ∅) (by simp)
      (by simpa using aleph0_pos.trans_le (hφT n).1)
    exact ⟨x, hx⟩
  choose o ho using hpos
  refine ⟨{
    V := fun n ↦ V (φ n)
    h := fun n ↦ h (φ n)
    f := fun α n ↦ if f α (φ n) < h (φ n) then f α (φ n) else o n
    cf := fun n ↦ cf (φ n)
    lt_h := fun α n ↦ ?_
    dominating := fun g hg ↦ ?_
    strictMono := fun m n hmn ↦ (hφT n).2 _ (hφ hmn)
    aleph0_le := fun n ↦ (hφT n).1
    cofinal := fun n ↦ ?_
    bounded := fun n A hA hc ↦ exists_lt_of_mk_lt hA hc }⟩
  · split_ifs with h1
    · exact h1
    · exact ho n
  · let g' (n : ℕ) : V n := if H : ∃ k, φ k = n then H.choose_spec ▸ g H.choose else h n
    have hg' (k : ℕ) : g' (φ k) = g k := by
      have H : ∃ k', φ k' = φ k := ⟨k, rfl⟩
      have h1 : g' (φ k) = H.choose_spec ▸ g H.choose := dite_eq_left H
      rw [h1]
      have h2 : H.choose = k := hφ.injective H.choose_spec
      have h3 (k') (e : φ k' = φ k) (h2 : k' = k) : (e ▸ g k' : V (φ k)) = g k := by
        subst h2; rfl
      exact h3 _ _ h2
    obtain ⟨α, hα⟩ := hex g'
    refine ⟨α, fun β hβ ↦ ?_⟩
    obtain ⟨γ, hγ⟩ := exists_gt' hμ β
    have h1 : ∀ᶠ n in atTop, f α n ≤ f β n := by
      rcases hβ.eq_or_lt with rfl | h
      · simp
      · exact (hf _ _ h).mono fun n hn ↦ hn.le
    filter_upwards [hφ.tendsto_atTop.eventually (hα.and (h1.and ((hf β γ hγ).and (hub γ))))]
      with n ⟨h2, h3, h4, h5⟩
    rw [ite_eq_left (h4.trans_le h5)]
    rw [hg'] at h2
    exact (h2 (hg n)).trans_le h3
  · obtain ⟨D, hD, h1⟩ := exists_cofinal (h (φ n))
    exact ⟨D, hD.le, h1⟩

end TopologyByExample.OpenProblems.Resolved.DominatingScale
