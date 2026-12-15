/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Instances.Rat
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Wave 6B: Rudin–Keisler Incomparable Partners and Strongly / Cohen / Sacks MAD Families

This module formalizes four A-tier consistency resolutions under CH (`𝔠 = ℵ₁`):

1. `TBE-OP-0134` (`EveryPointHasRkIncomparablePartner`, CH `consistent`): for every free
   ultrafilter `p ∈ ℕ*`, an `ω₁`-transfinite recursion over all `f : ℕ → ℕ` constructs a
   `⊆*`-decreasing chain of infinite sets `T_α` killing both `q.map f = p` and `p.map f = q`,
   extending to an RK-incomparable partner `q ∈ ℕ*`.
2. `TBE-OP-0425` (`StronglyMADFamilyExistsInZFC`, CH `consistent`): an `ω₁`-transfinite recursion
   over all sequences `f : ℕ → Set ℕ` constructs a strongly MAD family `𝒜` on `ℕ`.
3. `TBE-OP-0135` (`ExistsCohenIndestructibleMadFamily`, CH `consistent`): we prove in ZFC
   (Hrušák–Kurilić) that every strongly MAD family `𝒜` is Cohen-indestructible: for every
   `f : ℚ → ℕ` with nowhere-dense fibers, either some finite subfamily of `𝒜` already contains a
   non-nowhere-dense preimage, or strong MADness produces `A ∈ 𝒜` with `f ⁻¹' A` dense in `ℚ`.
4. `TBE-OP-0137` (`HrusakSimonSacksIndestructibleMadFamilyZfc`, CH `consistent`): we prove in ZFC
   that every strongly MAD family `𝒜` is Sacks-indestructible: for every continuous
   `f : (ℕ → Bool) → (ℕ → Bool)` with infinite fibers, either strong MADness or finite induction
   over a covering finite subfamily yields a cylinder `[t]` and `A ∈ 𝒜` where `⋃_{n ≥ m} {x | n ∈ A
   ∧ f x n = true}` is dense in `[t]`, into which a Cantor scheme embeds `(ℕ → Bool)`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave6B

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.BetaNatAndUltrafilters
open TopologyByExample.OpenProblems.Opit2Ch18To37
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.CardinalCharacteristics

private abbrev W1 : Type := TopologyByExample.OmegaOne

private theorem card_W1 : #W1 = ℵ₁ := TopologyByExample.OrdinalCardinalities.omegaOne

private theorem countable_Iio_W1 (α : W1) : ({β : W1 | β < α}).Countable :=
  (TopologyByExample.OmegaOne.countable_Iic α).mono Iio_subset_Iic_self

/-! ### 1. Rudin–Keisler incomparable partner under CH (TBE-OP-0134) -/

/-- Given a `⊆*`-decreasing family of infinite sets indexed by `{β : W1 // β < α}`, construct an
infinite pseudo-intersection `P`. -/
private theorem exists_pseudoIntersection_W1 (α : W1) (T : {β : W1 // β < α} → Set ℕ)
    (hinf : ∀ β, (T β).Infinite)
    (hdec : ∀ β γ : {β : W1 // β < α}, β.val < γ.val → (T γ \ T β).Finite) :
    ∃ P : Set ℕ, P.Infinite ∧ ∀ β, (P \ T β).Finite := by
  classical
  by_cases hne : Nonempty {β : W1 // β < α}
  · have hcnt : Countable {β : W1 // β < α} := (countable_Iio_W1 α).to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat {β : W1 // β < α}
    have hfin_inter : ∀ n : ℕ, (⋂ k ≤ n, T (e k)).Infinite := by
      intro n
      let S : Finset W1 := (Finset.range (n + 1)).image fun k => (e k).val
      have hSne : S.Nonempty :=
        ⟨(e 0).val, Finset.mem_image.mpr ⟨0, Finset.mem_range.mpr (by omega), rfl⟩⟩
      obtain ⟨k₀, hk₀, hmax⟩ := Finset.mem_image.mp (Finset.max'_mem S hSne)
      have hbad : (⋃ k ≤ n, (T (e k₀) \ T (e k))).Finite := by
        refine (finite_le_nat n).biUnion fun k hkn => ?_
        have hle : (e k).val ≤ (e k₀).val := by
          rw [hmax]
          exact Finset.le_max' S _
            (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkn), rfl⟩)
        rcases lt_or_eq_of_le hle with hlt | heq
        · exact hdec (e k) (e k₀) hlt
        · have : e k = e k₀ := Subtype.ext heq
          rw [this, sdiff_self]; exact finite_empty
      refine ((hinf (e k₀)).sdiff hbad).mono ?_
      intro m ⟨hm0, hmnot⟩
      refine mem_iInter₂.mpr fun k hkn => ?_
      by_contra hmk
      exact hmnot (mem_iUnion₂.mpr ⟨k, hkn, hm0, hmk⟩)
    let x : ℕ → ℕ :=
      Nat.rec ((hfin_inter 0).nonempty.choose) fun n prev =>
        ((hfin_inter (n + 1)).sdiff (finite_le_nat prev)).nonempty.choose
    have hx_mem : ∀ n, x n ∈ ⋂ k ≤ n, T (e k) := by
      intro n
      cases n with
      | zero => exact (hfin_inter 0).nonempty.choose_spec
      | succ n => exact ((hfin_inter (n + 1)).sdiff (finite_le_nat (x n))).nonempty.choose_spec.1
    have hx_mono : StrictMono x := strictMono_nat_of_lt_succ fun n => by
      have hnot : x (n + 1) ∉ {m : ℕ | m ≤ x n} :=
        ((hfin_inter (n + 1)).sdiff (finite_le_nat (x n))).nonempty.choose_spec.2
      exact Nat.lt_of_not_le hnot
    refine ⟨range x, infinite_range_of_injective hx_mono.injective, fun β => ?_⟩
    obtain ⟨k, rfl⟩ := he β
    refine ((finite_lt_nat k).image x).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hnot⟩
    refine ⟨n, ?_, rfl⟩
    by_contra hge
    exact hnot (mem_iInter₂.mp (hx_mem n) k (Nat.le_of_not_lt hge))
  · refine ⟨univ, infinite_univ, fun β => (hne ⟨β⟩).elim⟩

/-- Given `P ⊆ ℕ` and `f : ℕ → ℕ` with `(f '' P).Infinite`, there is a sequence `g : ℕ → ℕ`
inside `P` such that `f ∘ g` is injective. -/
private theorem exists_seq_inj_image {P : Set ℕ} {f : ℕ → ℕ} (hfin : (f '' P).Infinite) :
    ∃ g : ℕ → ℕ, (∀ m, g m ∈ P) ∧ Injective (f ∘ g) := by
  classical
  have hnext : ∀ F : Finset ℕ, ∃ n ∈ P, f n ∉ (F : Set ℕ) := by
    intro F
    obtain ⟨y, ⟨n, hnP, rfl⟩, hyF⟩ := (hfin.sdiff F.finite_toSet).nonempty
    exact ⟨n, hnP, hyF⟩
  let pref : ℕ → List ℕ :=
    Nat.rec [] fun _ prev => prev ++ [(hnext (prev.map f).toFinset).choose]
  have hpref0 : pref 0 = [] := rfl
  have hprefS : ∀ n, pref (n + 1) = pref n ++ [(hnext ((pref n).map f).toFinset).choose] :=
    fun _ => rfl
  have hlen : ∀ n, (pref n).length = n := by
    intro n
    induction n with
    | zero => rw [hpref0]; rfl
    | succ n ih => rw [hprefS, List.length_append, List.length_singleton, ih]
  have hget : ∀ {m n} (h : m < n), (pref n)[m]'(by rw [hlen n]; exact h) =
      (hnext ((pref m).map f).toFinset).choose := by
    intro m n
    induction n with
    | zero => intro h; omega
    | succ n ih =>
      intro h
      rcases lt_or_eq_of_le (Nat.le_of_lt_succ h) with hlt | rfl
      · simp only [hprefS]
        rw [List.getElem_append_left (by rw [hlen n]; exact hlt)]
        exact ih hlt
      · simp only [hprefS]
        rw [List.getElem_append_right (by rw [hlen m])]
        simp [hlen m]
  refine ⟨fun m => (hnext ((pref m).map f).toFinset).choose,
    fun m => (hnext ((pref m).map f).toFinset).choose_spec.1, fun a b hab => ?_⟩
  by_contra hne
  wlog hlt : a < b generalizing a b
  · exact this b a hab.symm (Ne.symm hne) (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne))
  have hnot := (hnext ((pref b).map f).toFinset).choose_spec.2
  apply hnot
  rw [Finset.mem_coe, List.mem_toFinset, List.mem_map]
  refine ⟨(hnext ((pref a).map f).toFinset).choose, ?_, hab⟩
  have hidx : a < (pref b).length := by rw [hlen b]; exact hlt
  have hmem : (pref b)[a]'hidx ∈ pref b := List.getElem_mem hidx
  rwa [hget hlt] at hmem

/-- Given a free ultrafilter `p`, an infinite `P ⊆ ℕ`, and `f : ℕ → ℕ`, there is an infinite
`Q ⊆ P` such that no ultrafilter `q` with `Q ∈ q` can satisfy `q.map f = p` or `p.map f = q`. -/
private theorem exists_kill_rk_step (p : BetaNatRemainder) {P : Set ℕ} (hP : P.Infinite)
    (f : ℕ → ℕ) :
    ∃ Q ⊆ P, Q.Infinite ∧
      (∀ q : Ultrafilter ℕ, Q ∈ q → q.map f ≠ p.val) ∧
      (∀ q : Ultrafilter ℕ, Q ∈ q → p.val.map f ≠ q) := by
  classical
  -- Step 1: find infinite `Q₁ ⊆ P` killing `q.map f = p.val`.
  have hstep1 : ∃ Q₁ ⊆ P, Q₁.Infinite ∧ ∀ q : Ultrafilter ℕ, Q₁ ∈ q → q.map f ≠ p.val := by
    by_cases hfin : (f '' P).Finite
    · have hcov : P ⊆ ⋃ m ∈ f '' P, P ∩ f ⁻¹' {m} := fun n hn =>
        mem_iUnion₂.mpr ⟨f n, ⟨n, hn, rfl⟩, hn, rfl⟩
      have hex : ∃ m ∈ f '' P, (P ∩ f ⁻¹' {m}).Infinite := by
        by_contra hall
        push Not at hall
        exact hP ((hfin.biUnion hall).subset hcov)
      obtain ⟨m, -, hminf⟩ := hex
      refine ⟨P ∩ f ⁻¹' {m}, inter_subset_left, hminf, fun q hq heq => ?_⟩
      have hfm : {m} ∈ q.map f := by
        rw [Ultrafilter.mem_map]
        exact Filter.mem_of_superset hq inter_subset_right
      rw [heq] at hfm
      have hcof : ({m} : Set ℕ)ᶜ ∈ (p.val : Filter ℕ) :=
        p.property (Filter.mem_cofinite.mpr (by simp))
      exact Ultrafilter.compl_notMem_iff.mpr hfm hcof
    · obtain ⟨g, hgP, hg_f_inj⟩ := exists_seq_inj_image (P := P) (f := f) hfin
      have hg_inj : Injective g := fun a b h => hg_f_inj (congrArg f h)
      let S₀ : Set ℕ := range fun k => g (2 * k)
      let S₁ : Set ℕ := range fun k => g (2 * k + 1)
      have hdisj : Disjoint (f '' S₀) (f '' S₁) := disjoint_left.mpr (by
        rintro _ ⟨_, ⟨k, rfl⟩, rfl⟩ ⟨_, ⟨r, rfl⟩, hEq⟩
        have h1 : (f ∘ g) (2 * r + 1) = (f ∘ g) (2 * k) := hEq
        have := hg_f_inj h1
        omega)
      have hexS : ∃ Q₁ ⊆ P, Q₁.Infinite ∧ f '' Q₁ ∉ p.val := by
        by_cases h0 : f '' S₀ ∈ p.val
        · refine ⟨S₁, by rintro _ ⟨k, rfl⟩; exact hgP (2 * k + 1),
            infinite_range_of_injective (fun a b h => by have := hg_inj h; omega), fun h1 => ?_⟩
          have hempty : (∅ : Set ℕ) ∈ p.val := by
            rw [← disjoint_iff_inter_eq_empty.mp hdisj]
            exact Filter.inter_mem h0 h1
          exact Ultrafilter.empty_notMem hempty
        · exact ⟨S₀, by rintro _ ⟨k, rfl⟩; exact hgP (2 * k),
            infinite_range_of_injective (fun a b h => by have := hg_inj h; omega), h0⟩
      obtain ⟨Q₁, hQ₁P, hQ₁inf, hnotp⟩ := hexS
      refine ⟨Q₁, hQ₁P, hQ₁inf, fun q hq heq => hnotp ?_⟩
      rw [← heq, Ultrafilter.mem_map]
      exact Filter.mem_of_superset hq (subset_preimage_image f Q₁)
  obtain ⟨Q₁, hQ₁P, hQ₁inf, hkill1⟩ := hstep1
  -- Step 2: split `Q₁` into two disjoint infinite subsets to kill `p.val.map f = q`.
  let Qe : Set ℕ := range fun k => Nat.nth (· ∈ Q₁) (2 * k)
  let Qo : Set ℕ := range fun k => Nat.nth (· ∈ Q₁) (2 * k + 1)
  have hnth_inj : Injective (Nat.nth (· ∈ Q₁)) := (Nat.nth_strictMono hQ₁inf).injective
  have hQe_sub : Qe ⊆ Q₁ := by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hQ₁inf _
  have hQo_sub : Qo ⊆ Q₁ := by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hQ₁inf _
  have hQe_inf : Qe.Infinite :=
    infinite_range_of_injective fun a b h => by have := hnth_inj h; omega
  have hQo_inf : Qo.Infinite :=
    infinite_range_of_injective fun a b h => by have := hnth_inj h; omega
  have hdisj : Disjoint Qe Qo := disjoint_left.mpr (by
    rintro _ ⟨k, rfl⟩ ⟨r, hEq⟩
    have := hnth_inj hEq
    omega)
  by_cases hpe : f ⁻¹' Qe ∈ p.val
  · refine ⟨Qo, hQo_sub.trans hQ₁P, hQo_inf,
      fun q hq => hkill1 q (Filter.mem_of_superset hq hQo_sub), fun q hq heq => ?_⟩
    have hpo : f ⁻¹' Qo ∈ p.val := by
      have : Qo ∈ p.val.map f := heq ▸ hq
      exact Ultrafilter.mem_map.mp this
    have hempty : (∅ : Set ℕ) ∈ p.val := by
      have : f ⁻¹' Qe ∩ f ⁻¹' Qo = ∅ := by
        rw [← preimage_inter, disjoint_iff_inter_eq_empty.mp hdisj, preimage_empty]
      rw [← this]
      exact Filter.inter_mem hpe hpo
    exact Ultrafilter.empty_notMem hempty
  · refine ⟨Qe, hQe_sub.trans hQ₁P, hQe_inf,
      fun q hq => hkill1 q (Filter.mem_of_superset hq hQe_sub), fun q hq heq => ?_⟩
    have : Qe ∈ p.val.map f := heq ▸ hq
    exact hpe (Ultrafilter.mem_map.mp this)

/-- Under CH (`𝔠 = ℵ₁`), every point of `ℕ*` has a Rudin–Keisler incomparable partner
(`TBE-OP-0134`). -/
theorem everyPointHasRkIncomparablePartner_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    EveryPointHasRkIncomparablePartner := by
  classical
  intro p
  have hcard_fun : #(ℕ → ℕ) = #W1 := by
    rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.aleph0_power_aleph0,
      hCH, card_W1]
  obtain ⟨enum⟩ := Cardinal.eq.mp hcard_fun.symm
  let step : ∀ α : W1, (∀ β : W1, β < α → Set ℕ) → Set ℕ := fun α prev =>
    if h : (∀ β : {β : W1 // β < α}, (prev β.val β.property).Infinite) ∧
        (∀ β γ : {β : W1 // β < α}, β.val < γ.val →
          (prev γ.val γ.property \ prev β.val β.property).Finite) then
      let hP := exists_pseudoIntersection_W1 α (fun β => prev β.val β.property) h.1 h.2
      (exists_kill_rk_step p hP.choose_spec.1 (enum α)).choose
    else univ
  let T : W1 → Set ℕ := WellFounded.fix wellFounded_lt step
  have hT_eq : ∀ α : W1, T α = step α (fun β _ => T β) := fun α =>
    WellFounded.fix_eq wellFounded_lt step α
  have hT_props : ∀ α : W1, (T α).Infinite ∧ (∀ β < α, (T α \ T β).Finite) ∧
      (∀ q : Ultrafilter ℕ, T α ∈ q → q.map (enum α) ≠ p.val) ∧
      (∀ q : Ultrafilter ℕ, T α ∈ q → p.val.map (enum α) ≠ q) := by
    intro α
    refine WellFounded.induction
      (C := fun α => (T α).Infinite ∧ (∀ β < α, (T α \ T β).Finite) ∧
        (∀ q : Ultrafilter ℕ, T α ∈ q → q.map (enum α) ≠ p.val) ∧
        (∀ q : Ultrafilter ℕ, T α ∈ q → p.val.map (enum α) ≠ q))
      wellFounded_lt α fun α ih => ?_
    have hcond : (∀ β : {β : W1 // β < α}, (T β.val).Infinite) ∧
        (∀ β γ : {β : W1 // β < α}, β.val < γ.val → (T γ.val \ T β.val).Finite) :=
      ⟨fun β => (ih β.val β.property).1, fun β γ hlt => (ih γ.val γ.property).2.1 β.val hlt⟩
    rw [hT_eq α]
    dsimp only [step]
    rw [dite_eq_left hcond]
    set hP := exists_pseudoIntersection_W1 α (fun β => T β.val) hcond.1 hcond.2
    set hQ := exists_kill_rk_step p hP.choose_spec.1 (enum α)
    refine ⟨hQ.choose_spec.2.1, fun β hβα => ?_, hQ.choose_spec.2.2.1, hQ.choose_spec.2.2.2⟩
    exact (hP.choose_spec.2 ⟨β, hβα⟩).subset (sdiff_subset_sdiff hQ.choose_spec.1 Subset.rfl)
  -- Extend `⨅ α, (cofinite ⊓ 𝓟 (T α))` to a free ultrafilter `q`.
  let w0 : W1 := TopologyByExample.OmegaOne.mk ⟨0, Ordinal.omega_pos 1⟩
  have hneW1 : Nonempty W1 := ⟨w0⟩
  have hanti : Antitone (fun α : W1 => cofinite ⊓ 𝓟 (T α)) := by
    intro β α hβα
    rcases lt_or_eq_of_le hβα with hlt | rfl
    · refine le_inf inf_le_left (Filter.le_principal_iff.mpr ?_)
      have hfin : (T α \ T β).Finite := (hT_props α).2.1 β hlt
      have hcof : (T α \ T β)ᶜ ∈ (cofinite : Filter ℕ) :=
        Filter.mem_cofinite.mpr (by simpa using hfin)
      have hmem : (T α \ T β)ᶜ ∩ T α ∈ cofinite ⊓ 𝓟 (T α) :=
        Filter.inter_mem (Filter.mem_inf_of_left hcof)
          (Filter.mem_inf_of_right (Filter.mem_principal_self (T α)))
      refine Filter.mem_of_superset hmem ?_
      intro n ⟨hnot, hna⟩
      by_contra hnb
      exact hnot ⟨hna, hnb⟩
    · exact le_rfl
  have hdir : Directed (· ≥ ·) (fun α : W1 => cofinite ⊓ 𝓟 (T α)) := fun α β =>
    ⟨max α β, hanti (le_max_left α β), hanti (le_max_right α β)⟩
  let F : Filter ℕ := ⨅ α : W1, (cofinite ⊓ 𝓟 (T α))
  have hFne : F.NeBot := by
    rw [Filter.neBot_iff]
    intro hbot
    have hemp : (∅ : Set ℕ) ∈ F := by rw [hbot]; trivial
    obtain ⟨α, hα⟩ := (Filter.mem_iInf_of_directed hdir ∅).mp hemp
    obtain ⟨U, hU, V, hV, hUV⟩ := Filter.mem_inf_iff.mp hα
    rw [Filter.mem_principal] at hV
    have hfin_u : Uᶜ.Finite := Filter.mem_cofinite.mp hU
    obtain ⟨n, hnT, hnU⟩ := ((hT_props α).1.sdiff hfin_u).nonempty
    have hmem : n ∈ (∅ : Set ℕ) := by rw [hUV]; exact ⟨not_not.mp hnU, hV hnT⟩
    exact hmem
  let q : Ultrafilter ℕ := Ultrafilter.of F
  have hqle : (q : Filter ℕ) ≤ F := Ultrafilter.of_le F
  let q' : BetaNatRemainder :=
    ⟨q, hqle.trans ((iInf_le _ w0).trans inf_le_left)⟩
  refine ⟨q', ?_, ?_⟩
  · rintro ⟨f, hf⟩
    let α := enum.symm f
    have hTα : T α ∈ q :=
      hqle (Filter.mem_iInf_of_mem α (Filter.mem_inf_of_right (Filter.mem_principal_self (T α))))
    have hne := (hT_props α).2.2.1 q hTα
    rw [Equiv.apply_symm_apply] at hne
    exact hne hf
  · rintro ⟨f, hf⟩
    let α := enum.symm f
    have hTα : T α ∈ q :=
      hqle (Filter.mem_iInf_of_mem α (Filter.mem_inf_of_right (Filter.mem_principal_self (T α))))
    have hne := (hT_props α).2.2.2 q hTα
    rw [Equiv.apply_symm_apply] at hne
    exact hne hf

/-! ### 2. Strongly MAD family under CH (TBE-OP-0425) -/

/-- Countable initial partition of `ℕ` into pairwise disjoint infinite subsets. -/
private def initPart (k : ℕ) : Set ℕ := range fun m : ℕ => Nat.pair k m

private theorem initPart_infinite (k : ℕ) : (initPart k).Infinite :=
  infinite_range_of_injective fun a b h => by
    have := congrArg (fun n => (Nat.unpair n).2) h
    simpa [Nat.unpair_pair] using this

private theorem initPart_disjoint {k l : ℕ} (hkl : k ≠ l) : Disjoint (initPart k) (initPart l) :=
  disjoint_left.mpr (by
    rintro _ ⟨a, rfl⟩ ⟨b, hEq⟩
    have := congrArg (fun n => (Nat.unpair n).1) hEq
    simp only [Nat.unpair_pair] at this
    exact hkl this.symm)

/-- Diagonal step for strongly MAD construction: given a countable family `prev` and a sequence
`f : ℕ → Set ℕ` whose every member is in `ℐ(prev)⁺`, build an infinite set `A` almost disjoint
from every member of `prev` and meeting every `f n` infinitely often. -/
private theorem exists_strong_mad_step (prev : Set (Set ℕ)) (hcnt : prev.Countable)
    (hne : prev.Nonempty) (f : ℕ → Set ℕ)
    (hco : ∀ n, ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ prev → (f n \ ⋃ a ∈ F, a).Infinite) :
    ∃ A : Set ℕ, A.Infinite ∧ (∀ B ∈ prev, AlmostDisjoint A B) ∧
      ∀ n : ℕ, (A ∩ f n).Infinite := by
  classical
  have : Countable prev := hcnt.to_subtype
  have : Nonempty prev := hne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat prev
  have hinf_r : ∀ r : ℕ, (f (Nat.unpair r).1 \ ⋃ k ≤ r, (e k).val).Infinite := by
    intro r
    let F : Finset (Set ℕ) := (Finset.range (r + 1)).image fun k => (e k).val
    have hFsub : (↑F : Set (Set ℕ)) ⊆ prev := by
      rintro _ hmem
      obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hmem)
      exact (e k).property
    refine (hco (Nat.unpair r).1 F hFsub).mono ?_
    intro m ⟨hmf, hmnot⟩
    refine ⟨hmf, fun h => hmnot ?_⟩
    obtain ⟨k, hkr, hmk⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨(e k).val, Finset.mem_image.mpr
      ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkr), rfl⟩, hmk⟩
  let x : ℕ → ℕ :=
    Nat.rec ((hinf_r 0).nonempty.choose) fun r prev_x =>
      ((hinf_r (r + 1)).sdiff (finite_le_nat prev_x)).nonempty.choose
  have hx_mem : ∀ r, x r ∈ f (Nat.unpair r).1 \ ⋃ k ≤ r, (e k).val := by
    intro r
    cases r with
    | zero => exact (hinf_r 0).nonempty.choose_spec
    | succ r => exact ((hinf_r (r + 1)).sdiff (finite_le_nat (x r))).nonempty.choose_spec.1
  have hx_mono : StrictMono x := strictMono_nat_of_lt_succ fun r => by
    have hnot : x (r + 1) ∉ {m : ℕ | m ≤ x r} :=
      ((hinf_r (r + 1)).sdiff (finite_le_nat (x r))).nonempty.choose_spec.2
    exact Nat.lt_of_not_le hnot
  have hx_inj : ∀ a b, x a = x b → a = b := fun a b h => hx_mono.injective h
  refine ⟨range x, infinite_range_of_injective hx_mono.injective, fun B hB => ?_, fun n => ?_⟩
  · obtain ⟨k, hk⟩ := he ⟨B, hB⟩
    change (range x ∩ B).Finite
    refine ((finite_lt_nat k).image x).subset ?_
    rintro _ ⟨⟨r, rfl⟩, hrB⟩
    refine ⟨r, ?_, rfl⟩
    by_contra hge
    have hkr : k ≤ r := Nat.le_of_not_lt hge
    have hek : (e k).val = B := congrArg Subtype.val hk
    exact (hx_mem r).2 (mem_iUnion₂.mpr ⟨k, hkr, hek.symm ▸ hrB⟩)
  · have hinf_n : (range fun j => x (Nat.pair n j)).Infinite :=
      infinite_range_of_injective fun a b h => by
        have h1 := hx_inj (Nat.pair n a) (Nat.pair n b) h
        have h2 := congrArg (fun m => (Nat.unpair m).2) h1
        simpa [Nat.unpair_pair] using h2
    refine hinf_n.mono ?_
    rintro _ ⟨j, rfl⟩
    refine ⟨⟨Nat.pair n j, rfl⟩, ?_⟩
    have hmem := (hx_mem (Nat.pair n j)).1
    rwa [Nat.unpair_pair] at hmem

/-- Under CH (`𝔠 = ℵ₁`), a strongly MAD family exists (`TBE-OP-0425`). -/
theorem stronglyMADFamilyExistsInZFC_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    StronglyMADFamilyExistsInZFC := by
  classical
  have hcard_seq : #(ℕ → Set ℕ) = #W1 := by
    have hset : #(Set ℕ) = 𝔠 := by rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    rw [Cardinal.mk_arrow, Cardinal.mk_nat, hset, Cardinal.lift_id, ← Cardinal.two_power_aleph0,
      ← Cardinal.power_mul, Cardinal.lift_id, Cardinal.mul_eq_self le_rfl,
      Cardinal.two_power_aleph0, hCH, card_W1]
  obtain ⟨enum⟩ := Cardinal.eq.mp hcard_seq.symm
  let step : ∀ α : W1, (∀ β : W1, β < α → Set ℕ) → Set ℕ := fun α prev =>
    let P : Set (Set ℕ) := range initPart ∪ range fun β : {β : W1 // β < α} => prev β.val β.property
    if h : P.Countable ∧ P.Nonempty ∧
        ∀ n, ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ P →
          (enum α n \ ⋃ a ∈ F, a).Infinite then
      (exists_strong_mad_step P h.1 h.2.1 (enum α) h.2.2).choose
    else initPart 0
  let A : W1 → Set ℕ := WellFounded.fix wellFounded_lt step
  have hA_eq : ∀ α : W1, A α = step α (fun β _ => A β) := fun α =>
    WellFounded.fix_eq wellFounded_lt step α
  let prevSet (α : W1) : Set (Set ℕ) :=
    range initPart ∪ range fun β : {β : W1 // β < α} => A β.val
  have hprev_cnt : ∀ α : W1, (prevSet α).Countable := fun α => by
    have : Countable {β : W1 // β < α} := (countable_Iio_W1 α).to_subtype
    exact (countable_range initPart).union (countable_range _)
  have hprev_ne : ∀ α : W1, (prevSet α).Nonempty := fun _ => ⟨initPart 0, Or.inl ⟨0, rfl⟩⟩
  have hA_inf : ∀ α : W1, (A α).Infinite := by
    intro α
    rw [hA_eq α]
    dsimp only [step]
    split_ifs with h
    · exact (exists_strong_mad_step _ h.1 h.2.1 (enum α) h.2.2).choose_spec.1
    · exact initPart_infinite 0
  have hA_ad0 : ∀ γ : W1, A γ ≠ initPart 0 → AlmostDisjoint (initPart 0) (A γ) := by
    intro γ hγne
    rw [hA_eq γ] at hγne ⊢
    dsimp only [step] at hγne ⊢
    split_ifs at hγne ⊢ with hγ
    · have had := (exists_strong_mad_step _ hγ.1 hγ.2.1 (enum γ) hγ.2.2).choose_spec.2.1
        (initPart 0) (Or.inl ⟨0, rfl⟩)
      change (initPart 0 ∩ _).Finite
      rw [inter_comm]; exact had
    · exact (hγne rfl).elim
  have hA_ad : ∀ α : W1, ∀ B ∈ prevSet α, A α ≠ B → AlmostDisjoint (A α) B := by
    intro α B hB hne
    rw [hA_eq α] at hne ⊢
    dsimp only [step] at hne ⊢
    split_ifs at hne ⊢ with h
    · exact (exists_strong_mad_step _ h.1 h.2.1 (enum α) h.2.2).choose_spec.2.1 B hB
    · rcases hB with ⟨k, rfl⟩ | ⟨⟨β, hβα⟩, rfl⟩
      · have hk0 : (0 : ℕ) ≠ k := fun h0 => hne (by rw [h0])
        change (initPart 0 ∩ initPart k).Finite
        rw [disjoint_iff_inter_eq_empty.mp (initPart_disjoint hk0)]
        exact finite_empty
      · exact hA_ad0 β hne.symm
  let 𝒜 : Set (Set ℕ) := range initPart ∪ range A
  have h𝒜_ad : IsAlmostDisjointFamily 𝒜 := by
    refine ⟨?_, ?_⟩
    · rintro X (⟨k, rfl⟩ | ⟨α, rfl⟩)
      · exact initPart_infinite k
      · exact hA_inf α
    · rintro X (⟨k, rfl⟩ | ⟨α, rfl⟩) Y (⟨l, rfl⟩ | ⟨β, rfl⟩) hXY
      · have hkl : k ≠ l := fun h => hXY (congrArg initPart h)
        change (initPart k ∩ initPart l).Finite
        rw [disjoint_iff_inter_eq_empty.mp (initPart_disjoint hkl)]
        exact finite_empty
      · have had := hA_ad β (initPart k) (Or.inl ⟨k, rfl⟩) hXY.symm
        change (initPart k ∩ A β).Finite
        rw [inter_comm]; exact had
      · exact hA_ad α (initPart l) (Or.inl ⟨l, rfl⟩) hXY
      · rcases lt_trichotomy α β with hlt | rfl | hgt
        · have had := hA_ad β (A α) (Or.inr ⟨⟨α, hlt⟩, rfl⟩) hXY.symm
          change (A α ∩ A β).Finite
          rw [inter_comm]; exact had
        · exact (hXY rfl).elim
        · exact hA_ad α (A β) (Or.inr ⟨⟨β, hgt⟩, rfl⟩) hXY
  have h𝒜_strong : ∀ f : ℕ → Set ℕ,
      (∀ n, ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (f n \ ⋃ a ∈ F, a).Infinite) →
      ∃ a ∈ 𝒜, ∀ n, (a ∩ f n).Infinite := by
    intro f hf
    let α := enum.symm f
    have hPsub : prevSet α ⊆ 𝒜 := by
      rintro X (⟨k, rfl⟩ | ⟨⟨β, -⟩, rfl⟩)
      · exact Or.inl ⟨k, rfl⟩
      · exact Or.inr ⟨β, rfl⟩
    have hcond : (prevSet α).Countable ∧ (prevSet α).Nonempty ∧
        ∀ n, ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ prevSet α →
          (enum α n \ ⋃ a ∈ F, a).Infinite :=
      ⟨hprev_cnt α, hprev_ne α, fun n F hF => by
        rw [Equiv.apply_symm_apply]
        exact hf n F (hF.trans hPsub)⟩
    refine ⟨A α, Or.inr ⟨α, rfl⟩, fun n => ?_⟩
    rw [hA_eq α]
    dsimp only [step]
    rw [dite_eq_left hcond]
    have hspec := (exists_strong_mad_step _ hcond.1 hcond.2.1 (enum α) hcond.2.2).choose_spec.2.2 n
    have heq_f : enum α n = f n := congrFun (Equiv.apply_symm_apply enum f) n
    rw [← heq_f]
    exact hspec
  have h𝒜_mad : IsMADFamily 𝒜 := by
    refine ⟨?_, h𝒜_ad, ?_⟩
    · refine (infinite_range_of_injective (f := initPart) fun k l h => ?_).mono subset_union_left
      by_contra hne
      have hd := initPart_disjoint hne
      rw [h, disjoint_self] at hd
      exact (initPart_infinite l).nonempty.ne_empty hd
    · intro 𝒜' h𝒜'AD hsub
      apply Subset.antisymm _ hsub
      intro B hB
      by_contra hBnot
      have hBco : ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 → (B \ ⋃ a ∈ F, a).Infinite := by
        intro F hF
        have hbad : (B ∩ ⋃ a ∈ F, a).Finite := by
          rw [inter_iUnion₂]
          refine F.finite_toSet.biUnion fun a ha => ?_
          have hne : B ≠ a := fun heq => hBnot (heq ▸ hF ha)
          exact h𝒜'AD.2 B hB a (hsub (hF ha)) hne
        refine ((h𝒜'AD.1 B hB).sdiff hbad).mono ?_
        intro n ⟨hnB, hnbad⟩
        exact ⟨hnB, fun h => hnbad ⟨hnB, h⟩⟩
      obtain ⟨a, ha𝒜, hainf⟩ := h𝒜_strong (fun _ => B) (fun _ => hBco)
      have hne : a ≠ B := fun heq => hBnot (heq ▸ ha𝒜)
      exact hainf 0 (h𝒜'AD.2 a (hsub ha𝒜) B hB hne)
  exact ⟨𝒜, h𝒜_mad, h𝒜_strong⟩

/-! ### 3. Strongly MAD implies Cohen-indestructible MAD in ZFC (TBE-OP-0135) -/

/-- Every strongly MAD family is Cohen-indestructible (Hrušák–Kurilić). -/
private theorem existsCohenIndestructibleMadFamily_of_stronglyMAD
    (hStrong : StronglyMADFamilyExistsInZFC) : ExistsCohenIndestructibleMadFamily := by
  classical
  obtain ⟨𝒜, h𝒜mad, h𝒜strong⟩ := hStrong
  refine ⟨𝒜, h𝒜mad, fun f hfnw => ?_⟩
  let QInt : Type := {p : ℚ × ℚ // p.1 < p.2}
  have hQne : Nonempty QInt := ⟨⟨(0, 1), by norm_num⟩⟩
  have hQcnt : Countable QInt := inferInstance
  obtain ⟨e, he⟩ := exists_surjective_nat QInt
  by_cases hall : ∀ p : QInt, ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 →
      (f '' Ioo p.val.1 p.val.2 \ ⋃ a ∈ F, a).Infinite
  · obtain ⟨A, hA𝒜, hAinf⟩ :=
      h𝒜strong (fun k => f '' Ioo (e k).val.1 (e k).val.2) (fun k => hall (e k))
    refine ⟨A, hA𝒜, ?_⟩
    have hdense : Dense (f ⁻¹' A) := by
      rw [dense_iff_inter_open]
      intro U hUopen ⟨q, hqU⟩
      obtain ⟨a, b, hab_mem, hab_sub⟩ :=
        (isOpen_iff_mem_nhds.mp hUopen q hqU |> mem_nhds_iff_exists_Ioo_subset.mp)
      let p : QInt := ⟨(a, b), hab_mem.1.trans hab_mem.2⟩
      obtain ⟨k, hk⟩ := he p
      obtain ⟨n, hnA, ⟨r, hrIoo, rfl⟩⟩ := (hAinf k).nonempty
      have hrp : r ∈ Ioo a b := by
        have hp : (e k).val = (a, b) := congrArg Subtype.val hk
        simpa [hp] using hrIoo
      exact ⟨r, hab_sub hrp, hnA⟩
    rw [IsNowhereDense, hdense.closure_eq, interior_univ]
    exact univ_nonempty.ne_empty
  · push Not at hall
    obtain ⟨p, F, hFsub, hRfin⟩ := hall
    by_contra hno
    push Not at hno
    let R : Set ℕ := f '' Ioo p.val.1 p.val.2 \ ⋃ a ∈ F, a
    have hcov : Ioo p.val.1 p.val.2 ⊆
        (⋃ n ∈ R, f ⁻¹' {n}) ∪ (⋃ a ∈ F, f ⁻¹' a) := by
      intro q hq
      by_cases hcovF : f q ∈ ⋃ a ∈ F, a
      · obtain ⟨a, haF, hfa⟩ := mem_iUnion₂.mp hcovF
        exact Or.inr (mem_iUnion₂.mpr ⟨a, haF, hfa⟩)
      · exact Or.inl (mem_iUnion₂.mpr ⟨f q, ⟨⟨q, hq, rfl⟩, hcovF⟩, rfl⟩)
    have hnw_fin_biUnion : ∀ {α : Type} {S : Set α} (hS : S.Finite) (g : α → Set ℚ),
        (∀ x ∈ S, IsNowhereDense (g x)) → IsNowhereDense (⋃ x ∈ S, g x) := by
      intro α S hS g hg
      induction S, hS using Set.Finite.induction_on with
      | empty => simp [IsNowhereDense]
      | @insert x s _ _ ih =>
        rw [biUnion_insert]
        exact (hg x (mem_insert x s)).union (ih fun y hy => hg y (mem_insert_of_mem x hy))
    have hnw1 : IsNowhereDense (⋃ n ∈ R, f ⁻¹' {n}) :=
      hnw_fin_biUnion hRfin (fun n => f ⁻¹' {n}) fun n _ => hfnw n
    have hnw2 : IsNowhereDense (⋃ a ∈ F, f ⁻¹' a) :=
      hnw_fin_biUnion F.finite_toSet (fun a => f ⁻¹' a) fun a ha => hno a (hFsub ha)
    have hnwIoo : IsNowhereDense (Ioo p.val.1 p.val.2) :=
      IsNowhereDense.mono hcov (hnw1.union hnw2)
    have hneIoo : (Ioo p.val.1 p.val.2).Nonempty :=
      ⟨(p.val.1 + p.val.2) / 2, by linarith [p.property], by linarith [p.property]⟩
    have hsub_int : Ioo p.val.1 p.val.2 ⊆ interior (closure (Ioo p.val.1 p.val.2)) :=
      interior_maximal subset_closure isOpen_Ioo
    obtain ⟨q, hq⟩ := hneIoo
    have hmem : q ∈ (∅ : Set ℚ) := by
      rw [← hnwIoo]
      exact hsub_int hq
    exact hmem

/-- Under CH (`𝔠 = ℵ₁`), a Cohen-indestructible MAD family exists (`TBE-OP-0135`). -/
theorem existsCohenIndestructibleMadFamily_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ExistsCohenIndestructibleMadFamily :=
  existsCohenIndestructibleMadFamily_of_stronglyMAD (stronglyMADFamilyExistsInZFC_of_ch hCH)

/-! ### 4. Strongly MAD implies Sacks-indestructible MAD in ZFC (TBE-OP-0137) -/

/-- Basic clopen cylinder `[s]` in Cantor space `ℕ → Bool`. -/
private def cyl (s : List Bool) : Set (ℕ → Bool) :=
  {x : ℕ → Bool | ∀ (i : ℕ) (hi : i < s.length), x i = s[i]}

private theorem cyl_mono {s t : List Bool} (h : s <+: t) : cyl t ⊆ cyl s := by
  intro x hx i hi
  obtain ⟨r, rfl⟩ := h
  have hi' : i < (s ++ r).length := by simp; omega
  have hx' := hx i hi'
  rwa [List.getElem_append_left hi] at hx'

private theorem cyl_nonempty (s : List Bool) : (cyl s).Nonempty :=
  ⟨fun i => if h : i < s.length then s[i] else false, fun i hi => by simp [hi]⟩

private theorem cyl_of_mem_open {U : Set (ℕ → Bool)} (hU : IsOpen U) {x : ℕ → Bool} (hx : x ∈ U) :
    ∃ L : ℕ, cyl (List.ofFn fun i : Fin L => x i) ⊆ U := by
  rw [isOpen_pi_iff] at hU
  obtain ⟨F, u, hu, hFU⟩ := hU x hx
  let L : ℕ := if h : F.Nonempty then F.max' h + 1 else 0
  refine ⟨L, fun y hy => hFU fun i hiF => ?_⟩
  have hiL : i < L := by
    have hne : F.Nonempty := ⟨i, hiF⟩
    dsimp only [L]
    rw [dite_eq_left hne]
    exact Nat.lt_succ_of_le (Finset.le_max' F i hiF)
  have hyi : y i = x i := by
    have hlen : i < (List.ofFn fun j : Fin L => x j).length := by simpa using hiL
    simpa using hy i hlen
  rw [hyi]
  exact (hu i hiF).2

/-- Cantor scheme embedding `(ℕ → Bool)` into a cylinder `[t]` where `⋃_{n ≥ m} {x | n ∈ A ∧
f x n = true}` meets every subcylinder of `[t]`. -/
private theorem cantor_embedding_of_dense_cyl (f : (ℕ → Bool) → (ℕ → Bool)) (hf : Continuous f)
    (A : Set ℕ) (t : List Bool)
    (hdense : ∀ s : List Bool, t <+: s → ∀ m : ℕ,
      ∃ x ∈ cyl s, ∃ n ≥ m, n ∈ A ∧ f x n = true) :
    ∃ e : (ℕ → Bool) → (ℕ → Bool), IsEmbedding e ∧
      ∀ y : ℕ → Bool, ({n : ℕ | f (e y) n = true} ∩ A).Infinite := by
  classical
  -- Given any prefix `s` extending `t` and a bound `m`, pick an extension `s'` of `s` and `n ≥ m`
  -- with `n ∈ A` and `f x n = true` on all of `cyl s'`.
  have hstep : ∀ (s : List Bool), t <+: s → ∀ m : ℕ,
      ∃ s' : List Bool, s <+: s' ∧ s.length < s'.length ∧
        ∃ n ≥ m, n ∈ A ∧ ∀ x ∈ cyl s', f x n = true := by
    intro s hts m
    obtain ⟨x, hxs, n, hnm, hnA, hfx⟩ := hdense s hts m
    have hopen : IsOpen {z : ℕ → Bool | f z n = true} :=
      (isOpen_discrete ({true} : Set Bool)).preimage ((continuous_apply n).comp hf)
    obtain ⟨L, hLsub⟩ := cyl_of_mem_open hopen hfx
    let L' := max L (s.length + 1)
    let s' : List Bool := List.ofFn fun i : Fin L' => x i
    have hss' : s <+: s' := by
      refine List.prefix_iff_getElem?.mpr fun i hi => ?_
      have hi' : i < s'.length := by simp [s', L']; omega
      rw [List.getElem?_eq_getElem hi']
      simp [s', hxs i hi]
    refine ⟨s', hss', by simp [s', L'], n, hnm, hnA, fun z hz => hLsub ?_⟩
    intro i hi
    have hiL : i < L := by simpa using hi
    have hiL' : i < s'.length := by simp [s', L']; omega
    have hzi := hz i hiL'
    simpa [s'] using hzi
  let nextNode (prev : {s : List Bool // t <+: s}) (b : Bool) : {s : List Bool // t <+: s} :=
    let ext : List Bool := prev.val ++ [b]
    have htext : t <+: ext := prev.property.trans (List.prefix_append prev.val [b])
    let h := hstep ext htext (prev.val.length + 1)
    ⟨h.choose, htext.trans h.choose_spec.1⟩
  let node (σ : List Bool) : {s : List Bool // t <+: s} :=
    σ.foldl nextNode ⟨t, List.prefix_refl t⟩
  have hnode_append : ∀ σ b, node (σ ++ [b]) = nextNode (node σ) b := fun σ b => by
    simp [node]
  have hnext_pref : ∀ prev b, (prev.val ++ [b]) <+: (nextNode prev b).val := fun prev b =>
    (hstep (prev.val ++ [b]) (prev.property.trans (List.prefix_append prev.val [b]))
      (prev.val.length + 1)).choose_spec.1
  have hnext_len : ∀ prev b, prev.val.length + 1 < (nextNode prev b).val.length := fun prev b => by
    dsimp only [nextNode]
    have h := (hstep (prev.val ++ [b]) (prev.property.trans (List.prefix_append prev.val [b]))
      (prev.val.length + 1)).choose_spec.2.1
    simpa using h
  have hnext_witness : ∀ prev b, ∃ n ≥ prev.val.length + 1, n ∈ A ∧
      ∀ x ∈ cyl (nextNode prev b).val, f x n = true := fun prev b =>
    (hstep (prev.val ++ [b]) (prev.property.trans (List.prefix_append prev.val [b]))
      (prev.val.length + 1)).choose_spec.2.2
  let pref (y : ℕ → Bool) (k : ℕ) : List Bool := List.ofFn fun i : Fin k => y i
  have hpref_succ : ∀ y k, pref y (k + 1) = pref y k ++ [y k] := by
    intro y k
    apply List.ext_getElem
    · simp [pref]
    · intro i h1 h2
      have hlhs : (pref y (k + 1))[i]'h1 = y i := by
        simp only [pref, List.getElem_ofFn]
      rw [hlhs]
      by_cases hi : i < k
      · rw [List.getElem_append_left (by simpa [pref] using hi)]
        simp only [pref, List.getElem_ofFn]
      · have hik : i = k := by simp only [pref, List.length_ofFn] at h1; omega
        subst hik
        rw [List.getElem_append_right (by simp only [pref, List.length_ofFn]; exact le_rfl)]
        simp only [pref, List.length_ofFn, Nat.sub_self, List.getElem_singleton]
  have hnode_mono : ∀ y {j k : ℕ}, j ≤ k → (node (pref y j)).val <+: (node (pref y k)).val := by
    intro y j k hjk
    induction k with
    | zero =>
      have hj0 : j = 0 := Nat.eq_zero_of_le_zero hjk
      subst hj0; exact List.prefix_refl _
    | succ k ih =>
      rcases lt_or_eq_of_le hjk with hlt | rfl
      · exact (ih (Nat.le_of_lt_succ hlt)).trans
          (by rw [hpref_succ, hnode_append]; exact (List.prefix_append _ _).trans (hnext_pref _ _))
      · exact List.prefix_refl _
  have hnode_len : ∀ y k, k ≤ (node (pref y k)).val.length := by
    intro y k
    induction k with
    | zero => exact Nat.zero_le _
    | succ k ih =>
      rw [hpref_succ, hnode_append]
      have hlt := hnext_len (node (pref y k)) (y k)
      omega
  let e : (ℕ → Bool) → (ℕ → Bool) := fun y i =>
    (node (pref y (i + 1))).val[i]'(Nat.lt_of_lt_of_le (Nat.lt_succ_self i) (hnode_len y (i + 1)))
  have he_in_cyl : ∀ y k, e y ∈ cyl (node (pref y k)).val := by
    intro y k i hi
    dsimp only [e]
    by_cases hle : i + 1 ≤ k
    · obtain ⟨r, hr⟩ := hnode_mono y hle
      have hi1 : i < (node (pref y (i + 1))).val.length :=
        Nat.lt_of_lt_of_le (Nat.lt_succ_self i) (hnode_len y (i + 1))
      have hget : (node (pref y k)).val[i]'hi = (node (pref y (i + 1))).val[i]'hi1 := by
        simp only [← hr, List.getElem_append_left hi1]
      exact hget.symm
    · have hle' : k ≤ i + 1 := Nat.le_of_not_le hle
      obtain ⟨r, hr⟩ := hnode_mono y hle'
      simp only [← hr, List.getElem_append_left hi]
  have he_cont : Continuous e := by
    rw [continuous_pi_iff]
    intro i
    rw [continuous_discrete_rng]
    intro b
    rw [isOpen_pi_iff]
    intro y hy
    refine ⟨Finset.range (i + 1), fun j => {y j}, fun j _ => ⟨isOpen_discrete _, rfl⟩, ?_⟩
    intro z hz
    have hpref_eq : pref z (i + 1) = pref y (i + 1) := by
      dsimp only [pref]
      exact congrArg List.ofFn (funext fun j =>
        mem_singleton_iff.mp (hz j.val (Finset.mem_range.mpr j.isLt)))
    change e z i = b
    have heq : e z i = e y i := by
      dsimp only [e]
      simp [hpref_eq]
    rw [heq]
    exact hy
  have he_inj : Injective e := by
    intro y z hyz
    by_contra hne
    have hdiff : ∃ k, y k ≠ z k := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    let k := Nat.find hdiff
    have hk_ne : y k ≠ z k := Nat.find_spec hdiff
    have hpref_eq : pref y k = pref z k := by
      apply List.ext_getElem
      · simp [pref]
      · intro i hi1 hi2
        have hik : i < k := by simpa [pref] using hi1
        have heqi : y i = z i := by
          by_contra h; exact Nat.find_min hdiff hik h
        simp [pref, heqi]
    let p := node (pref y k)
    let idx := p.val.length
    have hpy : e y idx = y k := by
      have hmem := he_in_cyl y (k + 1)
      rw [hpref_succ, hnode_append] at hmem
      have hsub := cyl_mono (hnext_pref p (y k)) hmem
      have hidx : idx < (p.val ++ [y k]).length := by simp [idx]
      have hget := hsub idx hidx
      simpa [idx] using hget
    have hpz : e z idx = z k := by
      have hmem := he_in_cyl z (k + 1)
      rw [hpref_succ, hnode_append, ← hpref_eq] at hmem
      have hsub := cyl_mono (hnext_pref p (z k)) hmem
      have hidx : idx < (p.val ++ [z k]).length := by simp [idx]
      have hget := hsub idx hidx
      simpa [idx] using hget
    have hidx_eq : e y idx = e z idx := congrFun hyz idx
    rw [hpy, hpz] at hidx_eq
    exact hk_ne hidx_eq
  refine ⟨e, (he_cont.isClosedEmbedding he_inj).isEmbedding, fun y => ?_⟩
  refine Set.infinite_of_forall_exists_gt fun m => ?_
  obtain ⟨n, hnm, hnA, hfn⟩ := hnext_witness (node (pref y (m + 1))) (y (m + 1))
  have hmem := he_in_cyl y (m + 2)
  rw [hpref_succ y (m + 1), hnode_append] at hmem
  have hlen := hnode_len y (m + 1)
  exact ⟨n, ⟨hfn (e y) hmem, hnA⟩, by omega⟩

/-- Every strongly MAD family is Sacks-indestructible in ZFC. -/
private theorem hrusakSimonSacksIndestructibleMadFamilyZfc_of_stronglyMAD
    (hStrong : StronglyMADFamilyExistsInZFC) : HrusakSimonSacksIndestructibleMadFamilyZfc := by
  classical
  obtain ⟨𝒜, h𝒜mad, h𝒜strong⟩ := hStrong
  refine ⟨𝒜, h𝒜mad, fun f hf hfinf => ?_⟩
  let Img (s : List Bool) : Set ℕ := {n : ℕ | ∃ x ∈ cyl s, f x n = true}
  have hLcnt : Countable (List Bool) := inferInstance
  have hLne : Nonempty (List Bool) := ⟨[]⟩
  obtain ⟨eL, heL⟩ := exists_surjective_nat (List Bool)
  by_cases hall : ∀ s : List Bool, ∀ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 →
      (Img s \ ⋃ a ∈ F, a).Infinite
  · obtain ⟨A, hA𝒜, hAinf⟩ := h𝒜strong (fun k => Img (eL k)) (fun k => hall (eL k))
    have hdense : ∀ s : List Bool, ([] : List Bool) <+: s → ∀ m : ℕ,
        ∃ x ∈ cyl s, ∃ n ≥ m, n ∈ A ∧ f x n = true := by
      intro s _ m
      obtain ⟨k, rfl⟩ := heL s
      obtain ⟨n, ⟨hnA, ⟨x, hxs, hfx⟩⟩, hnm⟩ := ((hAinf k).sdiff (finite_lt_nat m)).nonempty
      exact ⟨x, hxs, n, Nat.le_of_not_lt hnm, hnA, hfx⟩
    obtain ⟨e, he, hinf⟩ := cantor_embedding_of_dense_cyl f hf A [] hdense
    exact ⟨e, A, he, hA𝒜, hinf⟩
  · push Not at hall
    obtain ⟨s₀, F, hFsub, hRfin⟩ := hall
    -- Find `a ∈ F` and `t` extending `s₀` satisfying the dense-cylinder condition.
    have hex : ∃ a ∈ F, ∃ t : List Bool, s₀ <+: t ∧
        ∀ s : List Bool, t <+: s → ∀ m : ℕ,
          ∃ x ∈ cyl s, ∃ n ≥ m, n ∈ a ∧ f x n = true := by
      by_contra hno
      push Not at hno
      -- By finite induction on `G ⊆ F`, extend `s₀` to `t` avoiding every `a ∈ G` above some `m a`.
      have hkill : ∀ G : Finset (Set ℕ), G ⊆ F →
          ∃ t : List Bool, s₀ <+: t ∧
            ∀ a ∈ G, ∃ m : ℕ, ∀ x ∈ cyl t, ∀ n ≥ m, n ∈ a → f x n ≠ true := by
        intro G
        induction G using Finset.induction with
        | empty => intro _; exact ⟨s₀, List.prefix_refl _, fun _ h => by simp at h⟩
        | @insert a G' haG' ih =>
          intro hsub
          obtain ⟨t₁, ht₁, hG'⟩ := ih ((Finset.subset_insert a G').trans hsub)
          have haF : a ∈ F := hsub (Finset.mem_insert_self a G')
          obtain ⟨t₂, ht₁₂, m, hm⟩ := hno a haF t₁ ht₁
          refine ⟨t₂, ht₁.trans ht₁₂, fun b hb => ?_⟩
          rcases Finset.mem_insert.mp hb with rfl | hbG'
          · exact ⟨m, fun x hx n hnm hna hfx => hm x hx n hnm hna hfx⟩
          · obtain ⟨mb, hmb⟩ := hG' b hbG'
            exact ⟨mb, fun x hx => hmb x (cyl_mono ht₁₂ hx)⟩
      obtain ⟨t, hs₀t, ht⟩ := hkill F Subset.rfl
      obtain ⟨x, hxt⟩ := cyl_nonempty t
      have hxs₀ : x ∈ cyl s₀ := cyl_mono hs₀t hxt
      let R : Set ℕ := Img s₀ \ ⋃ a ∈ F, a
      have hsub_fin : {n : ℕ | f x n = true} ⊆
          R ∪ ⋃ a ∈ F, ({n : ℕ | f x n = true} ∩ a) := by
        intro n hn
        by_cases haF : n ∈ ⋃ a ∈ F, a
        · obtain ⟨a, ha, hna⟩ := mem_iUnion₂.mp haF
          exact Or.inr (mem_iUnion₂.mpr ⟨a, ha, hn, hna⟩)
        · exact Or.inl ⟨⟨x, hxs₀, hn⟩, haF⟩
      have hfin_union : (⋃ a ∈ F, ({n : ℕ | f x n = true} ∩ a)).Finite := by
        refine F.finite_toSet.biUnion fun a haF => ?_
        obtain ⟨m, hm⟩ := ht a haF
        refine (finite_lt_nat m).subset fun n ⟨hfx, hna⟩ => ?_
        by_contra hge
        exact hm x hxt n (Nat.le_of_not_lt hge) hna hfx
      exact hfinf x ((hRfin.union hfin_union).subset hsub_fin)
    obtain ⟨A, hAF, t, -, hdense⟩ := hex
    obtain ⟨e, he, hinf⟩ := cantor_embedding_of_dense_cyl f hf A t hdense
    exact ⟨e, A, he, hFsub hAF, hinf⟩

/-- Under CH (`𝔠 = ℵ₁`), a Sacks-indestructible MAD family exists (`TBE-OP-0137`). -/
theorem hrusakSimonSacksIndestructibleMadFamilyZfc_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    HrusakSimonSacksIndestructibleMadFamilyZfc :=
  hrusakSimonSacksIndestructibleMadFamilyZfc_of_stronglyMAD (stronglyMADFamilyExistsInZFC_of_ch hCH)

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave6B

