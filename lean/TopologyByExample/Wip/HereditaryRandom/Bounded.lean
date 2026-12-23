/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.HereditaryRandom.Sample
public import TopologyByExample.Wip.HereditaryRandom.Heavy
import TopologyByExample.Forcing.CohenSymmetry.Bounds
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An uncountable set with bounds for its finite subsets

Let a condition `p₀` name a relation on `ω₁`, and let `f`, `g` be functions such that, for all `ξ`
in an unbounded set `J` and almost all `η`, a fixed proportion of `p₀` forces that `f ξ` is related
to `g η`. Let `A x` be the sample of the limit of these relations. If the finite set `t` is
contained in `A x`, then almost surely some `g η` is a bound for `f '' t`: the probability of `t ⊆
A x` in the event that there is no such bound is a limit of probabilities which are zero. Each
member of `J` belongs to `A x` with probability bounded below, so `A x ∩ J` is unbounded with
positive probability. So some extension contains an uncountable set with bounds for its finite
subsets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory Filter
open scoped Topology

attribute [local instance] MeasureRep.measurableSpace MeasureRep.isProbabilityMeasure

/-- If the events `B n` have probability at least `ε > 0`, then with positive probability infinitely
many of them happen. -/
private theorem measure_frequently_pos {X : Type*} {m0 : MeasurableSpace X} {μ : Measure X}
    [IsProbabilityMeasure μ] {B : ℕ → Set X} (hB : ∀ n, MeasurableSet (B n)) {ε : ℝ} (hε : 0 < ε)
    (h : ∀ n, ε ≤ μ.real (B n)) : 0 < μ.real {x | ∃ᶠ n in atTop, x ∈ B n} := by
  have he : {x | ∃ᶠ n in atTop, x ∈ B n} = ⋂ k, ⋃ n, ⋃ (_ : k ≤ n), B n := by
    ext x
    simp [frequently_atTop]
  have hanti : Antitone fun k ↦ ⋃ n, ⋃ (_ : k ≤ n), B n := fun k l hkl ↦
    Set.iUnion_mono fun n ↦ Set.iUnion_mono' fun hn ↦ ⟨hkl.trans hn, subset_rfl⟩
  have h2 := tendsto_measure_iInter_atTop (μ := μ)
    (fun k ↦ (MeasurableSet.iUnion fun n ↦ .iUnion fun (_ : k ≤ n) ↦ hB n).nullMeasurableSet) hanti
    ⟨0, measure_ne_top _ _⟩
  rw [← he] at h2
  have h3 := (ENNReal.tendsto_toReal (measure_ne_top μ {x | ∃ᶠ n in atTop, x ∈ B n})).comp h2
  refine hε.trans_le (ge_of_tendsto' h3 fun k ↦ (h k).trans ?_)
  exact measureReal_mono (Set.subset_biUnion_of_mem (u := B) (s := {n | k ≤ n})
    (Set.mem_ofPred.mpr le_rfl))

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}
  {p₀ E D f g U J : ZFSet.{u}} {R : ℕ}

/-- The final segments of `ω₁` belong to a uniform ultrafilter. -/
private theorem eventually_mem (hU : IsUniformUltrafilterIn M.carrier U)
    {𝒰 : Ultrafilter ZFSet.{u}} (h𝒰 : ∀ V ∈ U, ∀ᶠ η in 𝒰, η ∈ V) {δ : ZFSet.{u}}
    (hδ : δ ∈ aleph1In M.carrier) : ∀ᶠ η in 𝒰, η ∈ aleph1In M.carrier ∧ δ ∈ η := by
  have hδM : δ ∈ M.carrier := trans aleph1In_mem hδ
  have hS : ZFSet.sep (δ ∈ ·) (aleph1In M.carrier) ∈ M.carrier :=
    sep_mem_of_definable (by zfdef) aleph1In_mem
  rcases hU.ultra _ hS ZFSet.sep_subset with h | h
  · exact (h𝒰 _ h).mono fun η hη ↦ ZFSet.mem_sep.mp hη
  · obtain ⟨x, hx, hδx⟩ := hU.unbounded _ h δ hδ
    obtain ⟨h1, h2⟩ := ZFSet.mem_sdiff.mp hx
    exact (h2 (ZFSet.mem_sep.mpr ⟨h1, hδx⟩)).elim

/-- The relation transferred by the functions `f` and `g`. -/
private theorem exists_transfer (h₀ : IsRelationName M P p₀ E) (h : IsHeavy m p₀ E f g U J R) :
    ∃ E' ∈ M.carrier, (∀ z, IsRegularSet P fun p ↦ ZFSet.pair p z ∈ E') ∧
      ∀ p, ∀ ζ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
        ZFSet.pair p (ZFSet.pair ζ η) ∈ E' ↔ p ∈ P.P ∧
          ZFSet.pair p (ZFSet.pair (apply f ζ) (apply g η)) ∈ E := by
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hE := h₀.mem
  have hf := h.f_mem
  have hg := h.g_mem
  have hP := P.P_mem
  let S (p z : ZFSet.{u}) : Prop := ∃ ζ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier,
    ∃ a ∈ aleph1In M.carrier, ∃ b ∈ aleph1In M.carrier, z = ZFSet.pair ζ η ∧
      ZFSet.pair ζ a ∈ f ∧ ZFSet.pair η b ∈ g ∧ ZFSet.pair p (ZFSet.pair a b) ∈ E
  have hS : Definable2 M.carrier S := by zfdef
  have hiff (p : ZFSet.{u}) (ζ : ZFSet.{u}) (hζ : ζ ∈ aleph1In M.carrier) (η : ZFSet.{u})
      (hη : η ∈ aleph1In M.carrier) : ZFSet.pair p (ZFSet.pair ζ η) ∈
        ZFSet.pairSep S P.P (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) ↔ p ∈ P.P ∧
          ZFSet.pair p (ZFSet.pair (apply f ζ) (apply g η)) ∈ E := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨p', hp, z, -, he, ζ', -, η', -, a, -, b, -, he', ha, hb, h1⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      rw [apply_eq_of_mem (isFunction_of_isFunc h.f_func) ha,
        apply_eq_of_mem (isFunction_of_isFunc h.g_func) hb]
      exact ⟨hp, h1⟩
    · rintro ⟨hp, h1⟩
      exact ⟨p, hp, _, ZFSet.pair_mem_prod.mpr ⟨hζ, hη⟩, rfl, ζ, hζ, η, hη, _,
        apply_mem_codomain h.f_func hζ, _, apply_mem_codomain h.g_func hη, rfl,
        CohenSymmetry.graph h.f_func hζ, CohenSymmetry.graph h.g_func hη, h1⟩
  refine ⟨_, pairSep_mem hS hP (prod_mem hW hW), fun z ↦ ?_, hiff⟩
  by_cases hz : ∃ ζ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair ζ η
  · obtain ⟨ζ, hζ, η, hη, rfl⟩ := hz
    have hr := h₀.regular (ZFSet.pair (apply f ζ) (apply g η))
    refine ⟨?_, fun p q hqp hp ↦ ?_, fun p hp hd ↦ ?_⟩
    · exact ((DefinablePred.mem_const hP 0).and hr.definable).of_iff fun ρ _ ↦
        (hiff (ρ 0) ζ hζ η hη).symm
    · rw [hiff _ ζ hζ η hη] at hp ⊢
      exact ⟨hqp.mem_left, hr.down _ _ hqp hp.2⟩
    · rw [hiff _ ζ hζ η hη]
      refine ⟨hp, hr.up p hp fun q hq ↦ ?_⟩
      obtain ⟨r, hrq, h1⟩ := hd q hq
      exact ⟨r, hrq, ((hiff _ ζ hζ η hη).mp h1).2⟩
  · have hno (p : ZFSet.{u}) : ¬ ZFSet.pair p z ∈
        ZFSet.pairSep S P.P (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) := fun h1 ↦ by
      obtain ⟨p', -, z', hz', he, -⟩ := ZFSet.mem_pairSep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨ζ, hζ, η, hη, he⟩ := ZFSet.mem_prod.mp hz'
      exact hz ⟨ζ, hζ, η, hη, he⟩
    refine ⟨(DefinablePred.mem_const (empty_mem M.carrier) 0).of_iff fun ρ _ ↦
      iff_of_false (ZFSet.notMem_empty _) (hno _), fun p q _ hp ↦ (hno p hp).elim,
      fun p hp hd ↦ ?_⟩
    obtain ⟨r, -, h1⟩ := hd p (.refl hp)
    exact (hno r h1).elim

/-- **A set with bounds for its finite subsets.** If the relation has a heavy pair of functions, is
decided by a part of the poset and the poset provides thresholds independent of this part, then
`p₀` does not force that no uncountable set has bounds for its finite subsets. -/
theorem IsHeavy.not_forcesNoLarge (h : IsHeavy m p₀ E f g U J R) (h₀ : IsRelationName M P p₀ E)
    (hP : HasCCC M.carrier P) (hQ : IsSubRep m Q) (hp₀ : p₀ ∈ Q.P) (hD : IsThreshold m hQ D)
    (hz : ∀ a ∈ aleph1In M.carrier, ∀ b ∈ aleph1In M.carrier, ∃ C, MeasurableSet[hQ.rep.sigma] C ∧
      ∀ᵐ x ∂m.μ, x ∈ m.event (fun p ↦ ZFSet.pair p (ZFSet.pair a b) ∈ E) ↔ x ∈ C) :
    ¬ ForcesNoLarge M P p₀ E := by
  classical
  intro hE
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hU := h.ultra
  obtain ⟨𝒰, h𝒰⟩ := hU.exists_ultrafilter
  obtain ⟨E', hE', hr', hiff⟩ := exists_transfer h₀ h
  obtain ⟨A, hAG, hAs, hAm, hlim⟩ := exists_sample m hQ hE' hr' hU h𝒰 hD
  have hcountW : Countable (Idx M.carrier) :=
    (M.countable.mono fun x hx ↦ trans hW hx : {x | x ∈ aleph1In M.carrier}.Countable).to_subtype
  have hrel (ζ : Idx M.carrier) {η : ZFSet.{u}} (hη : η ∈ aleph1In M.carrier) :
      relEvent m E' ζ η =
        m.event fun p ↦ ZFSet.pair p (ZFSet.pair (apply f ζ.val) (apply g η)) ∈ E := by
    ext x
    rw [relEvent, mem_event_iff, mem_event_iff]
    refine exists_congr fun p ↦ and_congr_right fun hp ↦ ?_
    rw [hiff p _ ζ.property η hη, and_iff_right hp.1]
  -- finite subsets of the sample have bounds
  let Bd (t : Finset (Idx M.carrier)) (b : ZFSet.{u}) : Prop := ∀ ζ ∈ t, apply f ζ.val ∈ b
  have hbound (t : Finset (Idx M.carrier)) : ∀ᵐ x ∂m.μ, (∀ ζ ∈ t, ζ.val ∈ A x) →
      ∃ b : Idx M.carrier, Bd t b.val ∧ ∀ ζ ∈ t,
        x ∈ m.event fun p ↦ ZFSet.pair p (ZFSet.pair (apply f ζ.val) b.val) ∈ E := by
    choose C hC hCe using fun a b : Idx M.carrier ↦ hz a.val a.property b.val b.property
    let fi (ζ : Idx M.carrier) : Idx M.carrier := ⟨apply f ζ.val,
      apply_mem_codomain h.f_func ζ.property⟩
    let N : Set m.X := (⋃ b ∈ {b : Idx M.carrier | Bd t b.val}, ⋂ ζ ∈ t, C (fi ζ) b)ᶜ
    have hN : MeasurableSet[hQ.rep.sigma] N :=
      (MeasurableSet.biUnion (Set.to_countable _) fun b _ ↦
        Finset.measurableSet_biInter _ fun ζ _ ↦ hC _ _).compl
    have hCe' : ∀ᵐ x ∂m.μ, ∀ a b : Idx M.carrier,
        x ∈ m.event (fun p ↦ ZFSet.pair p (ZFSet.pair a.val b.val) ∈ E) ↔ x ∈ C a b :=
      ae_all_iff.mpr fun a ↦ ae_all_iff.mpr fun b ↦ hCe a b
    -- almost all `g η` are bounds of the values of `f`
    have hlarge : ∀ᶠ η in 𝒰, η ∈ aleph1In M.carrier ∧ Bd t (apply g η) := by
      obtain ⟨V, hV, hgV⟩ := h.g_tendsto
      have h1 (ζ : Idx M.carrier) (_ : ζ ∈ t) : ∀ᶠ η in 𝒰, apply f ζ.val ∈ apply g η := by
        obtain ⟨δ, hδ, h1⟩ := hgV _ (fi ζ).property
        filter_upwards [h𝒰 V hV, eventually_mem hU h𝒰 hδ] with η h2 h3 using h1 η h2 h3.2
      filter_upwards [(Finset.eventually_all t).mpr h1,
        eventually_mem hU h𝒰 omega_mem_aleph1In] with η h2 h3 using ⟨h3.1, h2⟩
    have hzero : ∀ᶠ η in 𝒰, m.μ.real (N ∩ {x | ∀ ζ ∈ t, x ∈ relEvent m E' ζ η}) = 0 := by
      refine hlarge.mono fun η ⟨hη, hb⟩ ↦ ?_
      rw [measureReal_eq_zero_iff, measure_eq_zero_iff_ae_notMem]
      filter_upwards [hCe'] with x hx hxN
      refine hxN.1 (Set.mem_biUnion (x := (⟨apply g η, apply_mem_codomain h.g_func hη⟩ :
        Idx M.carrier)) hb (Set.mem_iInter₂.mpr fun ζ hζ ↦ (hx _ _).mp ?_))
      exact hrel ζ hη ▸ hxN.2 ζ hζ
    have h0 := tendsto_nhds_unique (hlim t N hN) (tendsto_const_nhds.congr' (hzero.mono
      fun η h ↦ h.symm))
    rw [measureReal_eq_zero_iff, measure_eq_zero_iff_ae_notMem] at h0
    filter_upwards [h0, hCe'] with x hx hxC hxA
    have hxN : x ∉ N := fun h ↦ hx ⟨h, hxA⟩
    obtain ⟨b, hb, hxb⟩ := Set.mem_iUnion₂.mp (not_not.mp hxN)
    exact ⟨b, hb, fun ζ hζ ↦ (hxC (fi ζ) b).mpr (Set.mem_iInter₂.mp hxb ζ hζ)⟩
  -- the members of `J` belong to the sample with large probability
  have hpos₀ := m.pos p₀ h₀.mem_P
  obtain ⟨ξ₀, hξ₀, -⟩ := h.J_unbounded _ omega_mem_aleph1In
  have hR : (0 : ℝ) < R := by
    obtain ⟨V, hV, h1⟩ := h.heavy ξ₀ hξ₀
    obtain ⟨η, hη, -⟩ := hU.unbounded V hV _ omega_mem_aleph1In
    obtain ⟨r, -, -, h2⟩ := h1 η hη
    by_contra h3
    have : (R : ℝ) = 0 := le_antisymm (not_lt.mp h3) (Nat.cast_nonneg R)
    rw [this, zero_mul] at h2
    exact absurd hpos₀ (not_lt.mpr h2)
  have hlow (ζ : Idx M.carrier) (hζ : ζ.val ∈ J) :
      m.μ.real (m.c p₀) / R ≤ m.μ.real (m.c p₀ ∩ {x | ζ.val ∈ A x}) := by
    have h1 := hlim {ζ} _ (hQ.rep.measurableSet_sigma hp₀)
    simp only [Finset.mem_singleton, forall_eq] at h1
    obtain ⟨V, hV, h2⟩ := h.heavy _ hζ
    refine ge_of_tendsto h1 ((h𝒰 V hV).mono fun η hη ↦ ?_)
    obtain ⟨r, hr, hrE, h3⟩ := h2 η hη
    refine (div_le_iff₀' hR).mpr (h3.trans ?_)
    gcongr
    · exact measure_ne_top _ _
    · refine fun x hx ↦ ⟨m.mono _ _ hr hx, ?_⟩
      change x ∈ relEvent m E' ζ η
      rw [hrel ζ (hU.subset V hV hη)]
      exact m.subset_event hr.mem_left hrE hx
  -- a sequence of members of `J` which is cofinal in `ω₁`
  have : Nonempty (Idx M.carrier) := ⟨⟨_, omega_mem_aleph1In⟩⟩
  obtain ⟨β, hβ⟩ := exists_surjective_nat (Idx M.carrier)
  have hseq (n : ℕ) : ∃ ζ : Idx M.carrier, ζ.val ∈ J ∧ ∀ i ≤ n, (β i).val ∈ ζ.val := by
    have h1 : ∃ γ ∈ aleph1In M.carrier, ∀ i ≤ n, (β i).val ∈ γ := by
      induction n with
      | zero =>
        obtain ⟨γ, hγ, h1⟩ := h.J_unbounded _ (β 0).property
        exact ⟨γ, h.J_subset hγ, fun i hi ↦ by rwa [Nat.le_zero.mp hi]⟩
      | succ n ih =>
        obtain ⟨γ, hγ, ih⟩ := ih
        obtain ⟨γ', hγ', h1⟩ := h.J_unbounded _ hγ
        obtain ⟨γ'', hγ'', h2⟩ := h.J_unbounded _ (β (n + 1)).property
        have ho := isOrdinal_aleph1In (M := M.carrier)
        rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem (h.J_subset hγ'))
          (ho.mem (h.J_subset hγ'')) with h3 | h3 | h3
        · refine ⟨γ'', h.J_subset hγ'', fun i hi ↦ ?_⟩
          rcases Nat.le_succ_iff.mp hi with hi | rfl
          · exact mem_aleph1In_trans (h.J_subset hγ'') (mem_aleph1In_trans (h.J_subset hγ')
              (ih i hi) h1) h3
          · exact h2
        · refine ⟨γ'', h.J_subset hγ'', fun i hi ↦ ?_⟩
          rcases Nat.le_succ_iff.mp hi with hi | rfl
          · exact h3 ▸ mem_aleph1In_trans (h.J_subset hγ') (ih i hi) h1
          · exact h2
        · refine ⟨γ', h.J_subset hγ', fun i hi ↦ ?_⟩
          rcases Nat.le_succ_iff.mp hi with hi | rfl
          · exact mem_aleph1In_trans (h.J_subset hγ') (ih i hi) h1
          · exact mem_aleph1In_trans (h.J_subset hγ') h2 h3
    obtain ⟨γ, hγ, h1⟩ := h1
    obtain ⟨ζ, hζ, h2⟩ := h.J_unbounded γ hγ
    exact ⟨⟨ζ, h.J_subset hζ⟩, hζ, fun i hi ↦ mem_aleph1In_trans (h.J_subset hζ) (h1 i hi) h2⟩
  choose ζ hζJ hζ using hseq
  have hfreq := measure_frequently_pos (μ := m.μ)
    (fun n ↦ (m.meas p₀ h₀.mem_P).inter (hAm (ζ n))) (div_pos hpos₀ hR) fun n ↦ hlow _ (hζJ n)
  -- a point with all the properties
  have hall : ∀ᵐ x ∂m.μ, IsGeneric P (m.pointFilter x) ∧ ∀ t : Finset (Idx M.carrier),
      (∀ ζ ∈ t, ζ.val ∈ A x) → ∃ b : Idx M.carrier, Bd t b.val ∧ ∀ ζ ∈ t,
        x ∈ m.event fun p ↦ ZFSet.pair p (ZFSet.pair (apply f ζ.val) b.val) ∈ E :=
    m.ae_isGeneric.and (ae_all_iff.mpr hbound)
  obtain ⟨x, hx, hG, hxb⟩ : ∃ x, (∃ᶠ n in atTop, x ∈ m.c p₀ ∩ {x | (ζ n).val ∈ A x}) ∧
      IsGeneric P (m.pointFilter x) ∧ ∀ t : Finset (Idx M.carrier),
      (∀ ζ ∈ t, ζ.val ∈ A x) → ∃ b : Idx M.carrier, Bd t b.val ∧ ∀ ζ ∈ t,
        x ∈ m.event fun p ↦ ZFSet.pair p (ZFSet.pair (apply f ζ.val) b.val) ∈ E := by
    by_contra hno
    push Not at hno
    refine hfreq.ne' ((measureReal_eq_zero_iff (measure_ne_top _ _)).mpr
      (measure_eq_zero_iff_ae_notMem.mpr ?_))
    filter_upwards [hall] with x h1 h2
    obtain ⟨t, h3, h4⟩ := hno x h2 h1.1
    obtain ⟨b, h5, h6⟩ := h1.2 t h3
    obtain ⟨ζ, h7, h8⟩ := h4 b h5
    exact h8 (h6 ζ h7)
  have hxp : x ∈ m.c p₀ := by
    obtain ⟨n, h1, -⟩ := hx.exists
    exact h1
  -- the image of the sample
  let N := (M.extend P hG).carrier
  have hMN {y : ZFSet.{u}} (hy : y ∈ M.carrier) : y ∈ N := subset_genericExtension P hG.one_mem hy
  have hA := hAG x hG
  have hfN := hMN h.f_mem
  have hJN := hMN h.J_mem
  have hWN := hMN hW
  let Y := ZFSet.sep (fun a ↦ ∃ ζ ∈ A x, ζ ∈ J ∧ ZFSet.pair ζ a ∈ f) (aleph1In M.carrier)
  have hY : Y ∈ N := sep_mem_of_definable (by zfdef) hWN
  have hw := ccc_aleph1In_eq M P hP hG
  have hYu : ¬ IsCountableIn N Y := by
    refine not_isCountableIn_of_isCofinalAleph1In hY (hw.symm ▸ ZFSet.sep_subset) fun γ hγ ↦ ?_
    obtain ⟨δ, hδ, h1⟩ := h.f_tendsto γ (hw ▸ hγ)
    obtain ⟨k, hk⟩ := hβ ⟨δ, hδ⟩
    obtain ⟨n, hn, hxn⟩ := frequently_atTop.mp hx k
    have h2 := hζ n k hn
    rw [hk] at h2
    exact ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain h.f_func (ζ n).property, _, hxn.2, hζJ n,
      CohenSymmetry.graph h.f_func (ζ n).property⟩, h1 _ (hζJ n) h2⟩
  obtain ⟨-, c, -, hcY, hcf, hno⟩ := hE _ hG ⟨h₀.mem_P, hxp⟩ Y hY ZFSet.sep_subset hYu
  have hpre (a : ZFSet.{u}) (ha : a ∈ hcf.toFinset) : ∃ ζ : Idx M.carrier, ζ.val ∈ A x ∧
      apply f ζ.val = a := by
    obtain ⟨-, ζ, hζ, -, h1⟩ := ZFSet.mem_sep.mp (hcY (hcf.mem_toFinset.mp ha))
    exact ⟨⟨ζ, hAs x hζ⟩, hζ, apply_eq_of_mem (isFunction_of_isFunc h.f_func) h1⟩
  choose! pre hpreA hpre using hpre
  obtain ⟨b, h1, h2⟩ := hxb (hcf.toFinset.image pre) fun ζ hζ ↦ by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hζ
    exact hpreA a ha
  refine hno ⟨b.val, b.property, fun a ha ↦ ?_⟩
  have ha' := hcf.mem_toFinset.mpr ha
  have h3 := h1 _ (Finset.mem_image_of_mem pre ha')
  have h4 := mem_event_iff.mp (h2 _ (Finset.mem_image_of_mem pre ha'))
  rw [hpre a ha'] at h3 h4
  exact ⟨h3, h4⟩

assert_standard_axioms IsHeavy.not_forcesNoLarge

end TopologyByExample.Forcing
