/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Defs
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.SetTheory.Cardinal.Pigeonhole
import Mathlib.SetTheory.Ordinal.FundamentalSequence
public import TopologyByExample.OpenProblems.Solutions.TbeOp0261.Defs

/-!
# A scale modulo finite sets from `ℶ_ω`

Assuming the exact upper bound theorem (`EubTheorem`), we construct a `ScaleData`.

* Put `μ = ℶ_ω`, `λₙ = (ℶₙ)⁺` and `lam = μ⁺`.
* Every family of at most `μ` functions in `∏ λₙ` has a strict upper bound modulo finite sets in
  `∏ λₙ`, so there is a strictly increasing `lam`-sequence in `∏ λₙ`.
* Let `h` be an exact upper bound of it, cut down to `h n ≤ λₙ`. For every `ℵ₀ ≤ σ < μ`, infinitely
  many `n` have `σ < cof (h n)`. Hence there is a subsequence `nᵢ` along which `κᵢ = cof (h nᵢ)`
  is strictly increasing and uncountable.
* Transferring along fundamental sequences of the `h nᵢ` gives a scale in `∏ κᵢ`.

The informal proofs are in `notes/discretely-lindelof/research.md`, Part B′.

This file was written by Claude Opus 5.5 (Anthropic's AI model) and Gemini 4 Neon
(Google's AI model) working under the direction of David R. MacIver, who reviews it and is
responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0261

open Cardinal Filter Set Order Ordinal

namespace ScaleConstruction

/-- The singular strong limit cardinal `μ = ℶ_ω`. -/
noncomputable def mu : Cardinal.{0} := ℶ_ ω

/-- The regular cardinals `λₙ = (ℶₙ)⁺`, cofinal in `μ`. -/
noncomputable def lamN (n : ℕ) : Cardinal.{0} := succ (ℶ_ (n : Ordinal))

/-- The length `μ⁺` of the scale. -/
noncomputable def lamS : Cardinal.{0} := succ mu

/-- Each `λₙ = (ℶₙ)⁺` is regular. -/
theorem lamN_isRegular (n : ℕ) : (lamN n).IsRegular :=
  isRegular_succ (aleph0_le_beth _)

/-- `lamS = μ⁺` is regular. -/
theorem lamS_isRegular : lamS.IsRegular :=
  isRegular_succ (aleph0_le_beth _)

/-- Each `λₙ` is strictly below `μ = ℶ_ω`. -/
theorem lamN_lt_mu (n : ℕ) : lamN n < mu := by
  have h1 : lamN n ≤ ℶ_ ((n : Ordinal) + 1) := by
    rw [beth_add_one]
    exact succ_le_of_lt (cantor _)
  refine h1.trans_lt (beth_lt_beth.2 ?_)
  exact_mod_cast natCast_lt_omega0 (n + 1)

/-- `μ = ℶ_ω` is uncountable. -/
theorem aleph0_lt_mu : ℵ₀ < mu :=
  (aleph0_le_beth _).trans_lt ((lt_succ _).trans (lamN_lt_mu 0))

/-- `μ < μ⁺`. -/
theorem mu_lt_lamS : mu < lamS := lt_succ mu

/-- The continuum `2 ^ ℵ₀` is strictly below `lamS = (ℶ_ω)⁺`. -/
theorem two_pow_aleph0_lt_lamS : 2 ^ ℵ₀ < lamS := by
  have : (2 : Cardinal) ^ ℵ₀ = ℶ_ 1 := by
    rw [← zero_add (1 : Ordinal), beth_add_one, beth_zero]
  rw [this]
  refine lt_trans (beth_lt_beth.2 ?_) mu_lt_lamS
  exact_mod_cast natCast_lt_omega0 1

/-- Every cardinal below `μ = ℶ_ω` is below some finite beth number `ℶ_k`. -/
theorem exists_lt_beth_of_lt_mu {c : Cardinal.{0}} (hc : c < mu) :
    ∃ k : ℕ, c < ℶ_ (k : Ordinal) := by
  obtain ⟨a, ha, hca⟩ := (isNormal_beth.lt_iff_exists_lt isSuccLimit_omega0).1 hc
  obtain ⟨k, rfl⟩ := lt_omega0.1 ha
  exact ⟨k, hca⟩

/-- Because `μ = ℶ_ω` is a strong limit, `σ ^ ℵ₀ < μ` for every infinite `σ < μ`. -/
theorem pow_aleph0_lt_mu {σ : Cardinal.{0}} (h0 : ℵ₀ ≤ σ) (hσ : σ < mu) : σ ^ ℵ₀ < mu := by
  have hs : IsStrongLimit mu := isStrongLimit_beth.2 isSuccLimit_omega0.isSuccPrelimit
  calc σ ^ ℵ₀ ≤ σ ^ σ := power_le_power_left (ne_of_gt (aleph0_pos.trans_le h0)) h0
    _ = 2 ^ σ := power_self_eq h0
    _ < mu := hs.isStrongPrelimit hσ

/-- Directedness: a family of at most `μ` functions in `∏ λₙ` has a strict upper bound modulo
finite sets in `∏ λₙ`. -/
theorem exists_bound {ι : Type 1} (F : ι → ℕ → Ordinal.{0}) (hF : ∀ i n, F i n < (lamN n).ord)
    (hι : #ι ≤ Cardinal.lift.{1} mu) :
    ∃ g : ℕ → Ordinal.{0}, (∀ n, g n < (lamN n).ord) ∧ ∀ i, ∀ᶠ n in atTop, F i n < g n := by
  have hle : #ι ≤ #(Iio mu.ord) := by simpa using hι
  obtain ⟨e⟩ := hle
  have hb : ∀ n : ℕ, ∃ b < (lamN n).ord,
      ∀ i, ((e i : Ordinal) < (ℶ_ (n : Ordinal)).ord) → F i n < b := by
    intro n
    set s : Set Ordinal.{0} :=
      range (fun j : {i // ((e i : Ordinal) < (ℶ_ (n : Ordinal)).ord)} => F j.val n) with hs_def
    have hs : ∀ x ∈ s, x < (lamN n).ord := by
      rintro _ ⟨j, rfl⟩
      exact hF _ _
    have hcard : #s < (Ordinal.lift.{1} (lamN n).ord).cof := by
      rw [← lift_cof, (lamN_isRegular n).cof_ord]
      calc #s ≤ #{i // ((e i : Ordinal) < (ℶ_ (n : Ordinal)).ord)} := mk_range_le
        _ ≤ #(Iio (ℶ_ (n : Ordinal)).ord) := by
            refine mk_le_of_injective (f := fun j => ⟨e j.val, j.property⟩) ?_
            intro a b hab
            have h' := congrArg Subtype.val hab
            dsimp only at h'
            exact Subtype.ext (e.injective (Subtype.ext h'))
        _ = Cardinal.lift.{1} (ℶ_ (n : Ordinal)) := by simp
        _ < Cardinal.lift.{1} (lamN n) := Cardinal.lift_lt.2 (lt_succ _)
    refine ⟨sSup s + 1, ?_, fun i hi => ?_⟩
    · exact (isSuccLimit_ord (lamN_isRegular n).aleph0_le).add_one_lt
        (sSup_lt_of_lt_cof hcard hs)
    · have : F i n ≤ sSup s := le_csSup ⟨_, fun x hx => (hs x hx).le⟩ ⟨⟨i, hi⟩, rfl⟩
      exact this.trans_lt (lt_add_one _)
  choose g hg hgF using hb
  refine ⟨g, hg, fun i => ?_⟩
  obtain ⟨k, hk⟩ := exists_lt_beth_of_lt_mu (lt_ord.1 (e i).property)
  refine eventually_atTop.2 ⟨k, fun n hn => hgF n i ?_⟩
  exact lt_ord.2 (hk.trans_le (beth_mono (by exact_mod_cast hn)))

open Classical in
/-- A strict upper bound modulo finite sets in `∏ λₙ` of a family, or junk if there is none. -/
noncomputable def nextBound {ι : Type 1} (F : ι → ℕ → Ordinal.{0}) : ℕ → Ordinal.{0} :=
  if h : ∃ g : ℕ → Ordinal.{0}, (∀ n, g n < (lamN n).ord) ∧ ∀ i, ∀ᶠ n in atTop, F i n < g n then
    h.choose else 0

/-- A sequence in `∏ λₙ`, strictly increasing modulo finite sets below `lamS`, defined by
transfinite recursion. -/
noncomputable def chain : Ordinal.{0} → ℕ → Ordinal.{0} :=
  wellFounded_lt.fix fun α rec => nextBound fun β : Iio α => rec β.val β.property

/-- Unfolding equation for `chain`. -/
theorem chain_eq (α : Ordinal.{0}) : chain α = nextBound fun β : Iio α => chain β.val :=
  wellFounded_lt.fix_eq _ α

/-- Below `lamS`, `chain` stays in `∏ λₙ` and is strictly increasing modulo finite sets. -/
theorem chain_spec (α : Ordinal.{0}) (hα : α < lamS.ord) :
    (∀ n, chain α n < (lamN n).ord) ∧ ∀ β < α, ∀ᶠ n in atTop, chain β n < chain α n := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
  have hex : ∃ g : ℕ → Ordinal.{0}, (∀ n, g n < (lamN n).ord) ∧
      ∀ i : Iio α, ∀ᶠ n in atTop, chain i.val n < g n := by
    refine exists_bound _ (fun i n => (ih i.val i.property (lt_trans i.property hα)).1 n) ?_
    rw [Ordinal.cardinalMk_Iio, Cardinal.lift_le]
    exact le_of_lt_succ (lt_ord.1 hα)
  rw [chain_eq, nextBound, dite_eq_left_of_eq_true (eq_true hex)]
  exact ⟨hex.choose_spec.1, fun β hβ => hex.choose_spec.2 ⟨β, hβ⟩⟩

/-- The cofinality counting argument: if `h` is an exact upper bound of a strictly increasing
`lamS`-sequence, then for every `ℵ₀ ≤ σ < μ` infinitely many `n` have `σ < cof (h n)`. -/
theorem frequently_lt_cof {f : Ordinal.{0} → ℕ → Ordinal.{0}} {h : ℕ → Ordinal.{0}}
    (hf : ∀ α β, α < β → β < lamS.ord → ∀ᶠ n in atTop, f α n < f β n)
    (hub : ∀ α < lamS.ord, ∀ᶠ n in atTop, f α n < h n)
    (hex : ∀ g : ℕ → Ordinal.{0}, (∀ᶠ n in atTop, g n < h n) →
      ∃ α < lamS.ord, ∀ᶠ n in atTop, g n < f α n)
    {σ : Cardinal.{0}} (hσ0 : ℵ₀ ≤ σ) (hσ : σ < mu) :
    ∃ᶠ n in atTop, σ < (h n).cof := by
  classical
  by_contra H
  rw [not_frequently] at H
  simp only [not_lt] at H
  have hlam0 : (0 : Ordinal) < lamS.ord := lamS_isRegular.ord_pos
  have hσord : (0 : Ordinal) < σ.ord := lt_ord.2 (by simpa using aleph0_pos.trans_le hσ0)
  have hE : ∀ n, ∃ E : Iio σ.ord → Ordinal.{0}, (h n).cof ≤ σ → 0 < h n →
      (∀ t, E t < h n) ∧ ∀ x < h n, ∃ t, x ≤ E t := by
    intro n
    by_cases hc : (h n).cof ≤ σ ∧ 0 < h n
    · obtain ⟨F, hF⟩ := exists_isFundamentalSeq (o := h n) rfl
      have hpos : (0 : Ordinal) < (h n).cof.ord := lt_ord.2 (by simpa using cof_pos.2 hc.2)
      refine ⟨fun t =>
          if ht : t.val < (h n).cof.ord then (F ⟨t.val, ht⟩).val else (F ⟨0, hpos⟩).val,
        fun _ _ => ⟨fun t => ?_, fun x hx => ?_⟩⟩
      · dsimp only
        split_ifs <;> exact (F _).property
      · obtain ⟨_, ⟨c, rfl⟩, hxc⟩ := hF.isCofinal_range ⟨x, hx⟩
        refine ⟨⟨c.val, lt_of_lt_of_le c.property (ord_le_ord.2 hc.1)⟩, ?_⟩
        have hc2 : c.val < (h n).cof.ord := c.property
        dsimp only
        rw [dite_eq_left_of_eq_true (eq_true hc2)]
        exact hxc
    · exact ⟨fun _ => 0, fun h1 h2 => absurd ⟨h1, h2⟩ hc⟩
  choose E hE using hE
  let φ : Iio lamS.ord → ℕ → Iio σ.ord := fun a n =>
    if hx : ∃ t, f a.val n ≤ E n t then hx.choose else ⟨0, hσord⟩
  have hcardT : #(ℕ → Iio σ.ord) < (Cardinal.lift.{1} lamS).ord.cof := by
    rw [← lift_ord, ← lift_cof, lamS_isRegular.cof_ord]
    have : #(ℕ → Iio σ.ord) = Cardinal.lift.{1} (σ ^ ℵ₀) := by simp
    rw [this, Cardinal.lift_lt]
    exact (pow_aleph0_lt_mu hσ0 hσ).trans mu_lt_lamS
  obtain ⟨v, hv⟩ := infinite_pigeonhole_card φ (Cardinal.lift.{1} lamS) (by simp)
    (by simpa using lamS_isRegular.aleph0_le) hcardT
  have hZ : ∀ β < lamS.ord, ∃ a ∈ φ ⁻¹' {v}, β < a.val := by
    intro β hβ
    by_contra! hcon
    have hβ1 : β + 1 < lamS.ord := (isSuccLimit_ord lamS_isRegular.aleph0_le).add_one_lt hβ
    have hle : #(φ ⁻¹' {v}) ≤ #(Iio (β + 1)) := by
      refine mk_le_of_injective
        (f := fun a => ⟨a.val.val, lt_add_one_iff.2 (hcon a.val a.property)⟩) ?_
      intro a b hab
      have h' := congrArg Subtype.val hab
      dsimp only at h'
      exact Subtype.ext (Subtype.ext h')
    rw [Ordinal.cardinalMk_Iio] at hle
    have := hv.trans hle
    rw [Cardinal.lift_le] at this
    exact (lt_ord.1 hβ1).not_ge this
  let G : ℕ → Ordinal.{0} := fun n => E n (v n)
  have hG : ∀ᶠ n in atTop, G n < h n := by
    filter_upwards [H, hub 0 hlam0] with n h1 h2
    exact (hE n h1 (pos_of_gt h2)).1 _
  obtain ⟨β, hβ, hGβ⟩ := hex G hG
  obtain ⟨a, ha, hβa⟩ := hZ β hβ
  have hfa : ∀ᶠ n in atTop, f a.val n ≤ G n := by
    filter_upwards [H, hub 0 hlam0, hub a.val a.property] with n h1 h2 h3
    have hx : ∃ t, f a.val n ≤ E n t := (hE n h1 (pos_of_gt h2)).2 _ h3
    have hav : φ a n = v n := congrFun ha n
    change f a.val n ≤ E n (v n)
    rw [← hav]
    simp only [φ]
    rw [dite_eq_left_of_eq_true (eq_true hx)]
    exact hx.choose_spec
  obtain ⟨n, h1, h2, h3⟩ := (hGβ.and ((hf β a.val hβa a.property).and hfa)).exists
  exact lt_irrefl _ (h1.trans (h2.trans_le h3))

/-- From an exact upper bound `h ≤ λₙ` of a strictly increasing `lamS`-sequence, pass to a
subsequence of coordinates with strictly increasing uncountable cofinalities and transfer the
sequence along fundamental sequences, obtaining a `ScaleData`. -/
theorem nonempty_scaleData_of_eub {f : Ordinal.{0} → ℕ → Ordinal.{0}} {h : ℕ → Ordinal.{0}}
    (hf : ∀ α β, α < β → β < lamS.ord → ∀ᶠ n in atTop, f α n < f β n)
    (hub : ∀ α < lamS.ord, ∀ᶠ n in atTop, f α n < h n)
    (hex : ∀ g : ℕ → Ordinal.{0}, (∀ᶠ n in atTop, g n < h n) →
      ∃ α < lamS.ord, ∀ᶠ n in atTop, g n < f α n)
    (hh : ∀ n, h n ≤ (lamN n).ord) : Nonempty ScaleData := by
  classical
  have hlam0 : (0 : Ordinal) < lamS.ord := lamS_isRegular.ord_pos
  have hcofle : ∀ m, (h m).cof ≤ mu := fun m =>
    ((cof_le_card _).trans ((card_le_card (hh m)).trans (card_ord _).le)).trans
      (lamN_lt_mu m).le
  have hcof : ∀ m, (h m).cof < mu := fun m =>
    ((cof_le_card _).trans ((card_le_card (hh m)).trans (card_ord _).le)).trans_lt
      (lamN_lt_mu m)
  have hnext : ∀ m, ∃ n, m < n ∧ max ℵ₀ (h m).cof < (h n).cof := by
    intro m
    obtain ⟨n, hn, hlt⟩ := frequently_atTop.1 (frequently_lt_cof hf hub hex (le_max_left _ _)
      (max_lt aleph0_lt_mu (hcof m))) (m + 1)
    exact ⟨n, hn, hlt⟩
  choose next hnext1 hnext2 using hnext
  let ns : ℕ → ℕ := fun i => next^[i + 1] 0
  have ns_succ : ∀ i, ns (i + 1) = next (ns i) := fun i =>
    Function.iterate_succ_apply' next (i + 1) 0
  have ns_mono : StrictMono ns := strictMono_nat_of_lt_succ fun i => by
    rw [ns_succ]
    exact hnext1 _
  have ns_next : ∀ i, ∃ m, ns i = next m := fun i =>
    ⟨next^[i] 0, Function.iterate_succ_apply' next i 0⟩
  let κ : ℕ → Cardinal.{0} := fun i => (h (ns i)).cof
  have hκ0 : ∀ i, ℵ₀ < κ i := fun i => by
    obtain ⟨m, hm⟩ := ns_next i
    simp only [κ, hm]
    exact (le_max_left _ _).trans_lt (hnext2 m)
  have hκmono : StrictMono κ := strictMono_nat_of_lt_succ fun i => by
    simp only [κ, ns_succ]
    exact (le_max_right _ _).trans_lt (hnext2 _)
  have hfund : ∀ i, ∃ E : Iio (κ i).ord → Iio (h (ns i)), IsFundamentalSeq E := fun i =>
    exists_isFundamentalSeq rfl
  choose E hE using hfund
  let E' : ℕ → Ordinal.{0} → Ordinal.{0} := fun i ζ =>
    if hζ : ζ < (κ i).ord then (E i ⟨ζ, hζ⟩).val else h (ns i)
  have hE'lt : ∀ i ζ, ζ < (κ i).ord → E' i ζ < h (ns i) := by
    intro i ζ hζ
    simp only [E', hζ, ↓reduceDIte]
    exact (E i _).property
  have hE'le : ∀ i ζ, E' i ζ ≤ h (ns i) := by
    intro i ζ
    by_cases hζ : ζ < (κ i).ord
    · exact (hE'lt i ζ hζ).le
    · simp only [E', hζ, ↓reduceDIte, le_refl]
  have hE'mono : ∀ i, Monotone (E' i) := by
    intro i ζ ζ' hle
    by_cases hζ' : ζ' < (κ i).ord
    · have hζ : ζ < (κ i).ord := hle.trans_lt hζ'
      simp only [E', hζ, hζ', ↓reduceDIte]
      exact Subtype.coe_le_coe.2 ((hE i).strictMono.monotone (Subtype.mk_le_mk.2 hle))
    · simp only [E', hζ', ↓reduceDIte]
      exact hE'le i ζ
  have hE'cof : ∀ i x, x < h (ns i) → ∃ ζ < (κ i).ord, x ≤ E' i ζ := by
    intro i x hx
    obtain ⟨_, ⟨c, rfl⟩, hxc⟩ := (hE i).isCofinal_range ⟨x, hx⟩
    have hc : c.val < (κ i).ord := c.property
    refine ⟨c.val, hc, ?_⟩
    simp only [E', hc, ↓reduceDIte]
    exact hxc
  let f' : Ordinal.{0} → ℕ → Ordinal.{0} := fun α i =>
    if f α (ns i) < h (ns i) then sInf {ζ | f α (ns i) ≤ E' i ζ} else 0
  have hf'spec : ∀ α i, f α (ns i) < h (ns i) →
      f' α i < (κ i).ord ∧ f α (ns i) ≤ E' i (f' α i) := by
    intro α i hα
    obtain ⟨ζ, hζ, hle⟩ := hE'cof i _ hα
    have hmem : sInf {ζ | f α (ns i) ≤ E' i ζ} ∈ {ζ | f α (ns i) ≤ E' i ζ} := csInf_mem ⟨ζ, hle⟩
    have hle' : sInf {ζ | f α (ns i) ≤ E' i ζ} ≤ ζ := csInf_le' hle
    simp only [f', hα, ite_true]
    exact ⟨hle'.trans_lt hζ, hmem⟩
  have hf'lt : ∀ α i, f' α i < (κ i).ord := by
    intro α i
    by_cases hα : f α (ns i) < h (ns i)
    · exact (hf'spec α i hα).1
    · simp only [f', hα, ite_false]
      exact lt_ord.2 (by simpa using (aleph0_pos.trans (hκ0 i)))
  have tend : Tendsto ns atTop atTop := ns_mono.tendsto_atTop
  refine ⟨{ κ := κ
            κ_isRegular := fun i => ⟨(hκ0 i).le, (cof_ord_cof _).ge⟩
            aleph0_lt_κ := hκ0
            κ_strictMono := hκmono
            lam := lamS
            lam_isRegular := lamS_isRegular
            iSup_κ_lt_lam := (ciSup_le fun i => hcofle (ns i)).trans_lt mu_lt_lamS
            f := f'
            f_lt := fun β _ i => hf'lt β i
            f_mono := ?_
            f_cofinal := ?_ }⟩
  · intro β γ hle hγ
    have hβγ : ∀ᶠ n in atTop, f β n ≤ f γ n := by
      rcases hle.lt_or_eq with hlt | rfl
      · exact (hf _ _ hlt hγ).mono fun n hn => hn.le
      · exact Eventually.of_forall fun n => le_rfl
    filter_upwards [tend.eventually hβγ, tend.eventually (hub γ hγ)] with i h1 h2
    have h3 : f β (ns i) < h (ns i) := h1.trans_lt h2
    obtain ⟨ζ, -, hζ⟩ := hE'cof i _ h2
    simp only [f', h2, h3, ite_true]
    exact csInf_le_csInf (OrderBot.bddBelow _) ⟨ζ, hζ⟩ fun ζ' hζ' => h1.trans hζ'
  · intro g hg
    let G : ℕ → Ordinal.{0} := fun n =>
      if hn : ∃ i, ns i = n then E' hn.choose (g hn.choose) else 0
    have hGns : ∀ i, G (ns i) = E' i (g i) := by
      intro i
      have hn : ∃ j, ns j = ns i := ⟨i, rfl⟩
      have hj : hn.choose = i := ns_mono.injective hn.choose_spec
      simp only [G, hn, ↓reduceDIte, hj]
    have hG : ∀ᶠ n in atTop, G n < h n := by
      filter_upwards [hub 0 hlam0] with n hn
      by_cases hn' : ∃ i, ns i = n
      · obtain ⟨i, rfl⟩ := hn'
        rw [hGns]
        exact hE'lt i _ (hg i)
      · simp only [G, hn', ↓reduceDIte]
        exact pos_of_gt hn
    obtain ⟨β, hβ, hGβ⟩ := hex G hG
    refine ⟨β, hβ, ?_⟩
    filter_upwards [tend.eventually hGβ, tend.eventually (hub β hβ)] with i h1 h2
    rw [hGns] at h1
    by_contra hcon
    have hcon' : f' β i ≤ g i := not_lt.1 hcon
    exact lt_irrefl _ (h1.trans_le ((hf'spec β i h2).2.trans (hE'mono i hcon')))

end ScaleConstruction

open ScaleConstruction in
/-- Assuming the exact upper bound theorem, there is a scale modulo finite sets as packaged by
`ScaleData`: take a strictly increasing `ℶ_ω⁺`-sequence in `∏ (ℶₙ)⁺`, an exact upper bound of it,
and transfer the sequence to the cofinalities of the bound along a suitable subsequence. -/
theorem nonempty_scaleData (heub : EubTheorem) : Nonempty ScaleData := by
  have hf : ∀ α β, α < β → β < lamS.ord → ∀ᶠ n in atTop, chain α n < chain β n :=
    fun α β hab hb => (chain_spec β hb).2 α hab
  obtain ⟨h, hub, hex⟩ := heub lamS lamS_isRegular two_pow_aleph0_lt_lamS chain hf
  refine nonempty_scaleData_of_eub (h := fun n => min (h n) (lamN n).ord) hf ?_ ?_
    (fun n => min_le_right _ _)
  · intro α hα
    filter_upwards [hub α hα] with n hn
    exact lt_min hn ((chain_spec α hα).1 n)
  · intro g hg
    exact hex g (hg.mono fun n hn => hn.trans_le (min_le_left _ _))

end TopologyByExample.OpenProblems.Solutions.TbeOp0261
