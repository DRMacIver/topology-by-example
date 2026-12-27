/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module -- shake: keep-all

public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Analysis.Normed.Group.Basic
public import TopologyByExample.Forcing.Ambient.Cardinals
public import TopologyByExample.Forcing.ColumnModels.RandomReadings
public import TopologyByExample.Forcing.JointProfiles.Keep
public import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Forcing.Bridge.AgreementInSyntax
import TopologyByExample.Forcing.CanjarIteration.Definable

/-!
# Random readings inside a model

A transitive model may contain a system of random readings of its sets of naturals, whose supports
lie in the successor `κ` of a cardinal `μ`. This is expressed by a sentence, and it is preserved by
extensions with the same reals in which `κ` remains the successor of `μ`. In the universe of all
sets, if `𝔠 = μ⁺ = 2 ^ μ > ℵ₁`, the statement implies that every separable sequentially compact
compact Hausdorff space has at most `𝔠` points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The sets `S`, `Θ`, `O`, `C`, `D`, `E`, `Y`, `L`, `B` of the model `T` form a system of random
readings. The elements of `S` are the readings and those of `Θ` are the types. The relation `O`
gives the supports, `C`, `D`, `E` give the three sets read, `Y` gives the types, `L` the sets
which are large on a string and `B` the traces. -/
@[expose] def IsReadings (T : Set ZFSet.{u}) (w P μ κ S Θ O C D E Y L B : ZFSet.{u}) : Prop :=
  -- types exist, they are unique and there are few
  (∀ γ ∈ κ, ∀ s ∈ S, ∃ t ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y) ∧
  (∀ γ ∈ κ, ∀ s ∈ S, ∀ t ∈ Θ, ∀ t' ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y →
    ZFSet.pair γ (ZFSet.pair s t') ∈ Y → t = t') ∧
  (∀ γ ∈ κ, ∃ f ∈ T, (∀ s ∈ S, ∀ t ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y →
      ∃ m ∈ μ, ZFSet.pair t m ∈ f) ∧
    ∀ t ∈ Θ, ∀ t' ∈ Θ, ∀ m ∈ μ, ZFSet.pair t m ∈ f → ZFSet.pair t' m ∈ f → t = t') ∧
  -- every triple of sets of naturals is read
  (∀ a ∈ P, ∀ b ∈ P, ∀ c ∈ P, ∃ s ∈ S, ∀ n ∈ w, (ZFSet.pair s n ∈ C ↔ n ∈ a) ∧
    (ZFSet.pair s n ∈ D ↔ n ∈ b) ∧ (ZFSet.pair s n ∈ E ↔ n ∈ c)) ∧
  -- the supports are countable
  (∀ s ∈ S, ∃ f ∈ T, (∀ ξ ∈ κ, ZFSet.pair s ξ ∈ O → ∃ n ∈ w, ZFSet.pair ξ n ∈ f) ∧
    ∀ ξ ∈ κ, ∀ η ∈ κ, ∀ n ∈ w, ZFSet.pair ξ n ∈ f → ZFSet.pair η n ∈ f → ξ = η) ∧
  -- the type depends on the part of the support below a point
  (∀ β ∈ κ, ∀ γ ∈ κ, γ ⊆ β → ∀ s ∈ S, (∀ ξ ∈ κ, ZFSet.pair s ξ ∈ O → ξ ∈ β → ξ ∈ γ) →
    ∀ t ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y → ZFSet.pair β (ZFSet.pair s t) ∈ Y) ∧
  -- the traces are infinite
  (∀ s ∈ S, ∀ m ∈ w, ∃ k ∈ w, m ⊆ k ∧ ZFSet.pair s k ∈ B) ∧
  -- closure of the sets which are read
  (∀ s ∈ S, ∃ t ∈ S, (∀ ξ ∈ κ, ZFSet.pair t ξ ∈ O → ZFSet.pair s ξ ∈ O) ∧
    ∀ n ∈ w, (ZFSet.pair t n ∈ C ↔ ZFSet.pair s n ∈ D)) ∧
  (∀ s ∈ S, ∃ t ∈ S, (∀ ξ ∈ κ, ZFSet.pair t ξ ∈ O → ZFSet.pair s ξ ∈ O) ∧
    ∀ n ∈ w, (ZFSet.pair t n ∈ C ↔ ZFSet.pair s n ∈ E)) ∧
  (∀ s ∈ S, ∀ s' ∈ S, ∃ t ∈ S, (∀ ξ ∈ κ, ZFSet.pair t ξ ∈ O →
      ZFSet.pair s ξ ∈ O ∨ ZFSet.pair s' ξ ∈ O) ∧
    ∀ n ∈ w, (ZFSet.pair t n ∈ C ↔ ZFSet.pair s n ∈ C ∧ ZFSet.pair s' n ∈ C)) ∧
  (∀ s ∈ S, ∃ t ∈ S, (∀ ξ ∈ κ, ZFSet.pair t ξ ∈ O → ZFSet.pair s ξ ∈ O) ∧
    ∀ n ∈ w, (ZFSet.pair t n ∈ C ↔ ¬ ZFSet.pair s n ∈ C)) ∧
  -- the sets which are large on a string are read below the point
  (∀ γ ∈ κ, ∀ s ∈ S, ∀ t ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y → ∀ k ∈ w, ∃ r ∈ S,
    (∀ ξ ∈ κ, ZFSet.pair r ξ ∈ O → ξ ∈ γ) ∧
      ∀ n ∈ w, (ZFSet.pair r n ∈ C ↔ ZFSet.pair t (ZFSet.pair k n) ∈ L)) ∧
  -- randomness above a point
  (∀ γ ∈ κ, ∀ s ∈ S, ∀ h ∈ S, ∀ t ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y →
    (∀ ξ ∈ κ, ZFSet.pair h ξ ∈ O → ZFSet.pair s ξ ∈ O → ξ ∈ γ) →
    (∀ m ∈ w, ∃ k ∈ w, m ⊆ k ∧ ZFSet.pair s k ∈ B ∧
      ∃ n ∈ w, ZFSet.pair h n ∈ C ∧ ZFSet.pair t (ZFSet.pair k n) ∈ L) →
    ∃ n ∈ w, ZFSet.pair h n ∈ C ∧ ZFSet.pair s n ∈ C) ∧
  (∀ γ ∈ κ, ∀ s ∈ S, ∀ h ∈ S, ∀ t ∈ Θ, ZFSet.pair γ (ZFSet.pair s t) ∈ Y →
    (∀ ξ ∈ κ, ZFSet.pair h ξ ∈ O → ZFSet.pair s ξ ∈ O → ξ ∈ γ) →
    (∀ m ∈ w, ∃ k ∈ w, m ⊆ k ∧ ZFSet.pair s k ∈ B ∧
      ∃ n ∈ w, ZFSet.pair h n ∈ C ∧ ¬ ZFSet.pair t (ZFSet.pair k n) ∈ L) →
    ∃ n ∈ w, ZFSet.pair h n ∈ C ∧ ¬ ZFSet.pair s n ∈ C)

/-- The model `T` contains a system of random readings with supports in `κ` and at most `μ` types
at each point. -/
@[expose] def RandomReadingsAt (T : Set ZFSet.{u}) [TransitiveModel T] (μ κ : ZFSet.{u}) : Prop :=
  ∃ S ∈ T, ∃ Θ ∈ T, ∃ O ∈ T, ∃ C ∈ T, ∃ D ∈ T, ∃ E ∈ T, ∃ Y ∈ T, ∃ L ∈ T, ∃ B ∈ T,
    IsReadings T ZFSet.omega (powersetIn T ZFSet.omega) μ κ S Θ O C D E Y L B

/-- The model `T` contains a system of random readings with supports in `ω₂` and at most `ℵ₁` types
at each point. -/
@[expose] def RandomReadingsIn (T : Set ZFSet.{u}) [TransitiveModel T] : Prop :=
  RandomReadingsAt T (aleph1In T) (aleph2In T)

/-- Systems of random readings remain in larger models with the same reals. -/
theorem RandomReadingsAt.mono {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    {μ κ : ZFSet.{u}} (h : RandomReadingsAt M μ κ) (hs : M ⊆ N)
    (hP : powersetIn N ZFSet.omega = powersetIn M ZFSet.omega) : RandomReadingsAt N μ κ := by
  obtain ⟨S, hS, Θ, hΘ, O, hO, C, hC, D, hD, E, hE, Y, hY, L, hL, B, hB, h1, h2, h3, h4, h5, h⟩ := h
  refine ⟨S, hs hS, Θ, hs hΘ, O, hs hO, C, hs hC, D, hs hD, E, hs hE, Y, hs hY, L, hs hL, B, hs hB,
    h1, h2, fun γ hγ ↦ ?_, hP ▸ h4, fun s hs' ↦ ?_, h⟩
  · obtain ⟨f, hf, h⟩ := h3 γ hγ
    exact ⟨f, hs hf, h⟩
  · obtain ⟨f, hf, h⟩ := h5 s hs'
    exact ⟨f, hs hf, h⟩

section Syntax

open PureDelta0 SparseAgreementIn CanjarIteration

/-- Prove that a formula built from variables is uniformly definable. -/
local macro "pure_formula" : tactic => `(tactic| repeat' ((try beta_reduce); first
  | with_reducible refine pure_ex ?_
  | with_reducible refine pure_all ?_
  | with_reducible refine pure_bex _ ?_
  | with_reducible refine pure_ball _ ?_
  | with_reducible refine PureFormula.and ?_ ?_
  | with_reducible refine PureFormula.or ?_ ?_
  | with_reducible refine PureFormula.not ?_
  | with_reducible refine PureFormula.iff ?_ ?_
  | with_reducible refine PureFormula.imp ?_ ?_
  | with_reducible exact pure_triple _ _ _ _
  | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
  | with_reducible exact (PureDelta0.mem _ _).toPureFormula
  | with_reducible exact (PureDelta0.eq _ _).toPureFormula
  | with_reducible exact (PureDelta0.subset _ _).toPureFormula))

/-- The notion of a system of random readings is uniformly definable. -/
theorem isReadings_def (w P μ κ S Θ O C D E Y L B : ℕ) :
    PureFormula fun (T : Set ZFSet.{u}) ρ ↦ IsReadings T (ρ w) (ρ P) (ρ μ) (ρ κ) (ρ S) (ρ Θ) (ρ O)
      (ρ C) (ρ D) (ρ E) (ρ Y) (ρ L) (ρ B) := by
  unfold IsReadings
  pure_formula

private def Expanded (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ P ∈ T, (∀ x ∈ T, x ∈ P ↔ x ⊆ w) ∧ ∃ μ ∈ T, PureFormula.AlephAt T w μ
    ∧
    ∃ κ ∈ T, PureFormula.AlephAt T μ κ ∧
    ∃ S ∈ T, ∃ Θ ∈ T, ∃ O ∈ T, ∃ C ∈ T, ∃ D ∈ T, ∃ E ∈ T, ∃ Y ∈ T, ∃ L ∈ T, ∃ B ∈ T,
      IsReadings T w P μ κ S Θ O C D E Y L B

private theorem expanded_def : PureFormula fun (T : Set ZFSet.{u}) _ ↦ Expanded T :=
  .ex ((isOmega 0).toPureFormula.and (.ex (.and (PureFormula.all ((mem 0 1).iff
    (subset 0 2)).toPureFormula) (.ex ((PureFormula.alephAt 2 0).and (.ex ((PureFormula.alephAt 1
      0).and
      (.ex (.ex (.ex (.ex (.ex (.ex (.ex (.ex (.ex (isReadings_def 12 11 10 9 8 7 6 5 4 3 2 1
        0)))))))))))))))))

private theorem expanded_iff (T : Set ZFSet.{u}) [TransitiveModel T] :
    Expanded T ↔ RandomReadingsIn T := by
  have hw : ZFSet.omega.{u} ∈ T := omega_mem
  have h1 : aleph1In T ∈ T := aleph1In_mem
  constructor
  · rintro ⟨_, -, rfl, P, hP, hPe, μ, -, ⟨ho, hn, hm⟩, κ, -, ⟨ho', hn', hm'⟩, h⟩
    have hP' : P = powersetIn T ZFSet.omega := ZFSet.ext fun x ↦ by
      rw [mem_powersetIn hw]
      exact ⟨fun hx ↦ ⟨trans hP hx, (hPe _ (trans hP hx)).mp hx⟩, fun hx ↦ (hPe _ hx.1).mpr hx.2⟩
    obtain rfl : μ = aleph1In T := eq_cardSuccIn_of_char hw ho hn hm
    obtain rfl : κ = aleph2In T := eq_cardSuccIn_of_char h1 ho' hn' hm'
    subst hP'
    exact h
  · exact fun h ↦ ⟨_, hw, rfl, _, powersetIn_mem hw, fun x hx ↦ by
      rw [mem_powersetIn hw, and_iff_right hx], _, h1, ⟨isOrdinal_cardSuccIn hw,
        not_hasInjectionIn_cardSuccIn hw, fun _ hβ ↦ hasInjectionIn_of_mem_cardSuccIn hw hβ⟩,
      _, aleph2In_mem, ⟨isOrdinal_cardSuccIn h1,
        not_hasInjectionIn_cardSuccIn h1, fun _ hβ ↦ hasInjectionIn_of_mem_cardSuccIn h1 hβ⟩, h⟩

/-- The existence of a system of random readings is expressed by a sentence. -/
theorem RandomReadingsIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ N : Set ZFSet.{0}, ∀ [TransitiveModel N], (Satisfies N φ ↔ RandomReadingsIn N) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun N _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := N)) φ.freeBound φ (Expanded N)
    (hφ N trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem N)).trans (expanded_iff N)

end Syntax

section Universe

open Cardinal Set

/-- **Random readings in the universe of all sets.** If `𝔠 = μ⁺ > ℵ₁`, `2 ^ μ ≤ 𝔠` and there is a
system of random readings, then every separable sequentially compact compact Hausdorff space has at
most `𝔠` points. -/
theorem RandomReadingsAt.separableSeqCompactCardinality {μ : ZFSet.{0}}
    (h : RandomReadingsAt (univ : Set ZFSet.{0}) μ (cardSuccIn (univ : Set ZFSet.{0}) μ))
    (hμ : ℵ₁ ≤ ZFSet.card μ) (hc : 𝔠 = Order.succ (ZFSet.card μ)) (hp : 2 ^ ZFSet.card μ ≤ 𝔠) :
    SeparableSeqCompactCardinality := by
  classical
  let κ := cardSuccIn (univ : Set ZFSet.{0}) μ
  let o := (Order.succ (ZFSet.card μ)).ord
  have hκe : κ = o.toZFSet := cardSuccIn_univ μ
  let I : Type 1 := Set.Iio o
  let z (a : I) : ZFSet.{0} := a.val.toZFSet
  have hz (a : I) : z a ∈ κ := hκe ▸ Ordinal.mem_toZFSet_iff.mpr ⟨a.val, a.property, rfl⟩
  have hzs (ξ) (hξ : ξ ∈ κ) : ∃ a, z a = ξ := by
    obtain ⟨a, ha, rfl⟩ := Ordinal.mem_toZFSet_iff.mp (hκe ▸ hξ)
    exact ⟨⟨a, ha⟩, rfl⟩
  have hzi : Function.Injective z := fun a b h ↦ Subtype.ext (Ordinal.toZFSet_injective h)
  have hlt {x y : I} : x < y ↔ z x ∈ z y := Ordinal.toZFSet_mem_toZFSet_iff.symm
  have hle {x y : I} : x ≤ y ↔ z x ⊆ z y := Ordinal.toZFSet_subset_toZFSet_iff.symm
  have hc1 : (𝔠 : Cardinal.{1}) = Order.succ (lift.{1} (ZFSet.card μ)) := by
    rw [← lift_succ, ← hc, lift_continuum]
  have hμ1 : ℵ₁ ≤ lift.{1} (ZFSet.card μ) := by simpa using lift_le.{1}.mpr hμ
  obtain ⟨S, -, Θ, -, O, -, C, -, D, -, E, -, Y, -, L, -, B, -, h1, h2, h3, h4, h5, h6, h7, h8, h9,
    h10, h11, h12, h13, h14⟩ := h
  choose type htype using fun (γ : I) (s : S) ↦ h1 (z γ) (hz γ) s.val s.property
  have hnat (n : ℕ) := zfNat_mem_omega.{0} n
  have hsub {m k : ℕ} (h : m ≤ k) : zfNat.{0} m ⊆ zfNat k := zfNat_subset_iff.mpr h
  have hinf {p : ℕ → Prop} (hp : {k | p k}.Infinite) (m : ℕ) : ∃ k, m ≤ k ∧ p k := by
    obtain ⟨k, hk, hmk⟩ := hp.exists_gt m
    exact ⟨k, hmk.le, hk⟩
  let R : RandomReadings I S Θ := {
    supp := fun s ↦ {ξ | ZFSet.pair s.val (z ξ) ∈ O}
    col := ![fun s ↦ {n | ZFSet.pair s.val (zfNat n) ∈ C},
      fun s ↦ {n | ZFSet.pair s.val (zfNat n) ∈ D},
      fun s ↦ {n | ZFSet.pair s.val (zfNat n) ∈ E}]
    type := fun γ s ↦ ⟨type γ s, (htype γ s).1⟩
    large := fun γ s k ↦ {n | ZFSet.pair (type γ s) (ZFSet.pair (zfNat k) (zfNat n)) ∈ L}
    trace := fun _ s ↦ {k | ZFSet.pair s.val (zfNat k) ∈ B}
    mk_le := by
      rw [Ordinal.cardinalMk_Iio, card_ord, ← hc, lift_continuum]
    bounded := fun X hX ↦ by
      have hX' : #(Shrink.{0} X) ≤ ZFSet.card μ := by
        rw [hc1, Order.lt_succ_iff, ← lift_mk_shrink'' X] at hX
        exact lift_le.mp hX
      have hreg : (Order.succ (ZFSet.card μ)).IsRegular :=
        isRegular_succ (aleph0_le_aleph 1 |>.trans hμ)
      have hsup : ⨆ i : Shrink.{0} X, ((equivShrink X).symm i).val.val + 1 < o := by
        refine Ordinal.iSup_add_one_lt_of_lt_cof (hX'.trans_lt ?_) fun i ↦
          ((equivShrink X).symm i).val.property
        rw [hreg.cof_ord]
        exact Order.lt_succ _
      refine ⟨⟨_, hsup⟩, fun ξ hξ ↦ ?_⟩
      have := Ordinal.lt_iSup_add_one (fun i : Shrink.{0} X ↦ ((equivShrink X).symm i).val.val)
        (equivShrink X ⟨ξ, hξ⟩)
      rw [Equiv.symm_apply_apply] at this
      exact this
    exists_read := fun R ↦ by
      have hR (A : Set ℕ) : ZFSet.sep (fun x ↦ ∃ n ∈ A, x = zfNat n) ZFSet.omega ∈
          powersetIn (univ : Set ZFSet.{0}) ZFSet.omega :=
        mem_powersetIn_univ.mpr ZFSet.sep_subset
      have hm (A : Set ℕ) (n : ℕ) : zfNat n ∈ ZFSet.sep (fun x ↦ ∃ n ∈ A, x = zfNat n)
          ZFSet.omega.{0} ↔ n ∈ A := by
        rw [ZFSet.mem_sep, and_iff_right (hnat n)]
        exact ⟨fun ⟨k, hk, he⟩ ↦ zfNat_injective he ▸ hk, fun h ↦ ⟨n, h, rfl⟩⟩
      obtain ⟨s, hs, h⟩ := h4 _ (hR (R 0)) _ (hR (R 1)) _ (hR (R 2))
      refine ⟨⟨s, hs⟩, fun j ↦ ?_⟩
      fin_cases j
      · exact Set.ext fun n ↦ (h _ (hnat n)).1.trans (hm _ n)
      · exact Set.ext fun n ↦ (h _ (hnat n)).2.1.trans (hm _ n)
      · exact Set.ext fun n ↦ (h _ (hnat n)).2.2.trans (hm _ n)
    countable_supp := fun s ↦ by
      obtain ⟨f, -, hf, hi⟩ := h5 s.val s.property
      choose n hn hnf using fun ξ : {ξ : I | ZFSet.pair s.val (z ξ) ∈ O} ↦
        hf (z ξ.val) (hz ξ.val) ξ.property
      choose k hk using fun ξ ↦ mem_omega_iff.mp (hn ξ)
      refine (Set.countable_coe_iff).mp (Function.Injective.countable (f := k) fun ξ η he ↦ ?_)
      refine Subtype.ext (hzi (hi _ (hz ξ.val) _ (hz η.val) _ (hn ξ) (hnf ξ) ?_))
      have : n ξ = n η := by rw [hk ξ, hk η, he]
      exact this ▸ hnf η
    small := fun γ ↦ by
      obtain ⟨f, -, hf, hi⟩ := h3 (z γ) (hz γ)
      rw [hc1, Order.lt_succ_iff, ← ZFSet.cardinalMk_coe_sort]
      have hf' (t : range fun s ↦ (⟨type γ s, (htype γ s).1⟩ : Θ)) :
          ∃ m ∈ μ, ZFSet.pair t.val.val m ∈ f := by
        obtain ⟨_, s, rfl⟩ := t
        exact hf s.val s.property _ (htype γ s).1 (htype γ s).2
      choose m hm hmf using hf'
      refine mk_le_of_injective (f := fun t ↦ (⟨m t, hm t⟩ : μ)) fun t t' he ↦ ?_
      have he : m t = m t' := Subtype.ext_iff.mp he
      exact Subtype.ext (Subtype.ext (hi _ t.val.property _ t'.val.property _ (hm t) (hmf t)
        (he ▸ hmf t')))
    large_eq := fun he ↦ by
      have := Subtype.ext_iff.mp he
      simp only at this
      simp only [this]
    local_eq := fun {γ β s} hγβ hs ↦ by
      have : type β s = type γ s :=
        h2 _ (hz β) _ s.property _ (htype β s).1 _ (htype γ s).1 (htype β s).2
        (h6 _ (hz β) _ (hz γ) (hle.mp hγβ) _ s.property (fun ξ hξ ho hb ↦ by
          obtain ⟨a, rfl⟩ := hzs ξ hξ
          exact hlt.mp (hs ⟨ho, hlt.mpr hb⟩)) _ (htype γ s).1
          (htype γ s).2)
      exact ⟨Subtype.ext this, by simp only [this], rfl⟩
    infinite_trace := fun _ s ↦ by
      refine Set.infinite_of_not_bddAbove fun ⟨b, hb⟩ ↦ ?_
      obtain ⟨k, hk, hmk, hkB⟩ := h7 _ s.property _ (hnat (b + 1))
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      have := hb hkB
      have := zfNat_mem_iff.mp (hmk (zfNat_mem_iff.mpr b.lt_succ_self))
      omega
    exists_proj := fun s j ↦ by
      fin_cases j
      · exact ⟨s, subset_rfl, rfl⟩
      · obtain ⟨t, ht, ho, h⟩ := h8 _ s.property
        exact ⟨⟨t, ht⟩, fun ξ hξ ↦ ho _ (hz ξ) hξ, Set.ext fun n ↦ h _ (hnat n)⟩
      · obtain ⟨t, ht, ho, h⟩ := h9 _ s.property
        exact ⟨⟨t, ht⟩, fun ξ hξ ↦ ho _ (hz ξ) hξ, Set.ext fun n ↦ h _ (hnat n)⟩
    exists_inter := fun s s' ↦ by
      obtain ⟨t, ht, ho, h⟩ := h10 _ s.property _ s'.property
      exact ⟨⟨t, ht⟩, fun ξ hξ ↦ ho _ (hz ξ) hξ, Set.ext fun n ↦ h _ (hnat n)⟩
    exists_compl := fun s ↦ by
      obtain ⟨t, ht, ho, h⟩ := h11 _ s.property
      exact ⟨⟨t, ht⟩, fun ξ hξ ↦ ho _ (hz ξ) hξ, Set.ext fun n ↦ h _ (hnat n)⟩
    exists_large := fun γ s k ↦ by
      obtain ⟨t, ht, ho, h⟩ := h12 _ (hz γ) _ s.property _ (htype γ s).1 (htype γ s).2 _ (hnat k)
      exact ⟨⟨t, ht⟩, fun ξ hξ ↦ hlt.mpr (ho _ (hz ξ) hξ), Set.ext fun n ↦ h _ (hnat n)⟩
    meets := fun {γ s h} ε hd hi ↦ by
      have hd' (ξ) (hξ : ξ ∈ κ) (h1 : ZFSet.pair h.val ξ ∈ O) (h2 : ZFSet.pair s.val ξ ∈ O) :
          ξ ∈ z γ := by
        obtain ⟨a, rfl⟩ := hzs ξ hξ
        exact hlt.mp (hd ⟨h1, h2⟩)
      cases ε
      · obtain ⟨n, hn, h1, h2⟩ := h14 _ (hz γ) _ s.property _ h.property _ (htype γ s).1
          (htype γ s).2 hd'
          fun m hm ↦ by
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
            obtain ⟨k, hmk, hk, n, hn, hn'⟩ := hinf hi m
            exact ⟨_, hnat k, hsub hmk, hk, _, hnat n, hn, hn'⟩
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        exact ⟨n, h1, h2⟩
      · obtain ⟨n, hn, h1, h2⟩ := h13 _ (hz γ) _ s.property _ h.property _ (htype γ s).1
          (htype γ s).2 hd'
          fun m hm ↦ by
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
            obtain ⟨k, hmk, hk, n, hn, hn'⟩ := hinf hi m
            exact ⟨_, hnat k, hsub hmk, hk, _, hnat n, hn, hn'⟩
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        exact ⟨n, h1, h2⟩ }
  refine R.separableSeqCompactCardinality ?_ fun ν hν ↦ ?_
  · rw [hc1]
    exact Order.lt_succ_iff.mpr hμ1
  · rw [hc1, Order.lt_succ_iff] at hν
    refine (power_le_power_left two_ne_zero hν).trans ?_
    simpa using lift_le.{1}.mpr hp

/-- In the universe of all sets, random readings and `𝔠 = 2 ^ ℵ₁ = ℵ₂` imply that every separable
sequentially compact compact Hausdorff space has at most `𝔠` points. -/
theorem RandomReadingsIn.separableSeqCompactCardinality
    (h : RandomReadingsIn (univ : Set ZFSet.{0})) (hc : 𝔠 = ℵ_ (2 : Ordinal.{0}))
    (hp : 2 ^ (ℵ₁ : Cardinal.{0}) ≤ 𝔠) : SeparableSeqCompactCardinality := by
  refine RandomReadingsAt.separableSeqCompactCardinality h ?_ ?_ ?_ <;>
    rw [card_aleph1In_univ]
  · rw [hc, succ_aleph, one_add_one_eq_two]
  · exact hp

end Universe

end TopologyByExample.Forcing
