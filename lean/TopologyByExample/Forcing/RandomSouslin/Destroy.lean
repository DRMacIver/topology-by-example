/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Unrelated
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Layer028

/-!
# No Souslin tree in a measure extension of a model of Martin's axiom

Let `M` be a countable transitive model of Martin's axiom for `ℵ₁` and `P` a ccc poset of `M`
represented by sets of positive measure. Then no generic extension by `P` has a Souslin tree.

Otherwise some condition `p₀` forces a relation on `ω₁` to be a Souslin relation. The finite
sequences acceptable for `p₀`, ordered by inclusion of ranges, are a ccc poset of size `ℵ₁`.
Martin's axiom gives an unbounded set `A` whose finite subsets are contained in ranges of
acceptable sequences. So for each `a` in `A`, with probability at least one half given `p₀`, no
smaller member of `A` is related to `a`. Some generic filter containing `p₀` then has unboundedly
many such `a`, and these are pairwise unrelated.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory

namespace MeasureRep

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
include m

/-- A condition below which a definable set is dense is almost covered by the set. -/
theorem null_diff_event {S : ZFSet.{u} → Prop} (hS : Definable1 M.carrier S) {q : ZFSet.{u}}
    (hq : q ∈ P.P) (hd : ∀ r, P.Le r q → ∃ s, P.Le s r ∧ S s) :
    m.μ.real (m.c q \ m.event S) = 0 := by
  refine le_antisymm (le_of_forall_pos_lt_add fun ε hε ↦ ?_) measureReal_nonneg
  have hc : Definable1 M.carrier (fun r ↦ P.Compat r q) :=
    ((P.delta0_compat 1 0).toDefinable.spec (trans P.P_mem hq)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨Q, hQ, -, h⟩ := m.exhaust_dense (D := fun r ↦ S r ∨ ¬ P.Compat r q)
    ((hS.or hc.not).of_iff fun _ _ ↦ Iff.rfl) (fun p hp ↦ by
      by_cases h : P.Compat p q
      · obtain ⟨r, -, hrp, hrq⟩ := h
        obtain ⟨s, hsr, hs⟩ := hd r hrq
        exact ⟨s, hsr.trans hrp, .inl hs⟩
      · exact ⟨p, .refl hp, .inr h⟩) hε
  classical
  let Q₁ := Q.filter fun r ↦ ¬ P.Compat r q
  have hn : m.μ.real (⋃ r ∈ Q₁, m.c r ∩ m.c q) = 0 := by
    refine le_antisymm ((measureReal_biUnion_finset_le _ _).trans
      (Finset.sum_nonpos fun r hr ↦ ?_)) measureReal_nonneg
    obtain ⟨hr, hrq⟩ := Finset.mem_filter.mp hr
    exact (m.null_of_not_compat (hQ r hr).1 hq hrq).le
  calc _ ≤ m.μ.real ((⋃ r ∈ Q, m.c r)ᶜ ∪ ⋃ r ∈ Q₁, m.c r ∩ m.c q) := by
        refine measureReal_mono (fun x ⟨hx, hxS⟩ ↦ ?_) (measure_ne_top _ _)
        by_cases hxQ : x ∈ ⋃ r ∈ Q, m.c r
        · obtain ⟨r, hr, hxr⟩ := Set.mem_iUnion₂.mp hxQ
          refine .inr (Set.mem_iUnion₂.mpr ⟨r, Finset.mem_filter.mpr ⟨hr, ?_⟩, hxr, hx⟩)
          exact (hQ r hr).2.resolve_left fun h ↦ hxS (m.subset_event (hQ r hr).1 h hxr)
        · exact .inl hxQ
    _ ≤ _ := measureReal_union_le _ _
    _ < _ := by rwa [hn, add_zero, zero_add]

end MeasureRep

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E : ZFSet.{u}}

/-- The acceptable sequences whose range contains that of `s₀`, ordered by inclusion of ranges. -/
private noncomputable def acceptPoset (h₀ : IsForcedRelation M P p₀ E) (s₀ : ZFSet.{u})
    (hs₀ : Acceptable m p₀ E s₀) : ForcingPoset M.carrier :=
  have hF : finSeqs (aleph1In M.carrier) ∈ M.carrier := finSeqs_mem_of_mem aleph1In_mem
  have hQ : ZFSet.sep (fun s ↦ Acceptable m p₀ E s ∧ ran s₀ ⊆ ran s)
      (finSeqs (aleph1In M.carrier)) ∈ M.carrier := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ ran (ρ 1), ∃ y ∈ ran (ρ 0), y = x) :=
      PureDelta0.ball_ran 1 (PureDelta0.bex_ran 1 (PureDelta0.eq 0 1))
    exact sep_mem_of_definable (((definable1_acceptable m h₀.mem h₀.mem_P).and
      (h.toDefinable1 (M := M.carrier) [s₀] (by simp [trans hF hs₀.mem_finSeqs]))).of_iff fun ρ _ ↦
        and_congr_right fun _ ↦ ⟨fun h x hx ↦ let ⟨_, hy, he⟩ := h x hx; he ▸ hy,
          fun h x hx ↦ ⟨x, h hx, rfl⟩⟩) hF
  have hle : Definable2 M.carrier (fun s t ↦ ran t ⊆ ran s) :=
    ((PureDelta0.ball_ran 1 (PureDelta0.bex_ran 1 (PureDelta0.eq 0 1))).of_iff
      (Q := fun ρ : ℕ → ZFSet.{u} ↦ ran (ρ 1) ⊆ ran (ρ 0)) fun ρ ↦
        ⟨fun h x hx ↦ let ⟨_, hy, he⟩ := h x hx; (show _ = x from he) ▸ hy,
          fun h x hx ↦ ⟨x, h hx, rfl⟩⟩).toDefinablePred
  { P := ZFSet.sep (fun s ↦ Acceptable m p₀ E s ∧ ran s₀ ⊆ ran s) (finSeqs (aleph1In M.carrier))
    le := ZFSet.pairSep (fun s t ↦ ran t ⊆ ran s)
      (ZFSet.sep (fun s ↦ Acceptable m p₀ E s ∧ ran s₀ ⊆ ran s) (finSeqs (aleph1In M.carrier)))
      (ZFSet.sep (fun s ↦ Acceptable m p₀ E s ∧ ran s₀ ⊆ ran s) (finSeqs (aleph1In M.carrier)))
    one := s₀
    P_mem := hQ
    le_mem := pairSep_mem hle hQ hQ
    one_mem := trans hF hs₀.mem_finSeqs
    one_mem_P := ZFSet.mem_sep.mpr ⟨hs₀.mem_finSeqs, hs₀, fun _ h ↦ h⟩
    le_subset := fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    le_refl := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, hp, fun _ h ↦ h⟩
    le_trans := fun p q r h h' ↦ by
      obtain ⟨h1, -, h2⟩ := pair_mem_pairSep.mp h
      obtain ⟨-, h3, h4⟩ := pair_mem_pairSep.mp h'
      exact pair_mem_pairSep.mpr ⟨h1, h3, fun _ h ↦ h2 (h4 h)⟩
    le_one := fun p hp ↦ pair_mem_pairSep.mpr
      ⟨hp, ZFSet.mem_sep.mpr ⟨hs₀.mem_finSeqs, hs₀, fun _ h ↦ h⟩, (ZFSet.mem_sep.mp hp).2.2⟩ }

section Poset

variable (h₀ : IsForcedRelation M P p₀ E) {s₀ : ZFSet.{u}} (hs₀ : Acceptable m p₀ E s₀)

private theorem mem_acceptPoset {s : ZFSet.{u}} :
    s ∈ (acceptPoset m h₀ s₀ hs₀).P ↔ Acceptable m p₀ E s ∧ ran s₀ ⊆ ran s := by
  change s ∈ ZFSet.sep (fun s ↦ Acceptable m p₀ E s ∧ ran s₀ ⊆ ran s) _ ↔ _
  rw [ZFSet.mem_sep]
  exact and_iff_right_of_imp fun h ↦ h.1.mem_finSeqs

private theorem acceptPoset_le {s t : ZFSet.{u}} : (acceptPoset m h₀ s₀ hs₀).Le s t ↔
    s ∈ (acceptPoset m h₀ s₀ hs₀).P ∧ t ∈ (acceptPoset m h₀ s₀ hs₀).P ∧ ran t ⊆ ran s :=
  pair_mem_pairSep

private theorem acceptPoset_hasCCC (hP : HasCCC M.carrier P) :
    HasCCC M.carrier (acceptPoset m h₀ s₀ hs₀) := by
  intro A hA ha
  have hAP (s : ZFSet.{u}) (hs : s ∈ A) := (mem_acceptPoset m h₀ hs₀).mp (ha.1 hs)
  refine isCountableIn_of_acceptable m h₀ hP hA (fun s hs ↦ (hAP s hs).1)
    fun s hs t ht hne v hv hsv htv ↦ ha.2 s hs t ht hne ?_
  have hvP := (mem_acceptPoset m h₀ hs₀).mpr ⟨hv, fun _ h ↦ hsv ((hAP s hs).2 h)⟩
  exact ⟨v, hvP, (acceptPoset_le m h₀ hs₀).mpr ⟨hvP, ha.1 hs, hsv⟩,
    (acceptPoset_le m h₀ hs₀).mpr ⟨hvP, ha.1 ht, htv⟩⟩

end Poset

include m

/-- Martin's axiom gives an unbounded set whose finite subsets are contained in ranges of
acceptable sequences. -/
theorem IsForcedRelation.exists_unbounded_acceptable (h₀ : IsForcedRelation M P p₀ E)
    (hP : HasCCC M.carrier P) (hMA : MartinAxiomAleph1In M.carrier) :
    ∃ A ∈ M.carrier, A ⊆ aleph1In M.carrier ∧ IsCofinalAleph1In M.carrier A ∧
      ∀ F : Finset ZFSet.{u}, (∀ a ∈ F, a ∈ A) → ∃ s, Acceptable m p₀ E s ∧ ∀ a ∈ F, a ∈ ran s := by
  classical
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hF : finSeqs W ∈ M.carrier := finSeqs_mem_of_mem hW
  have hp₀ := h₀.mem_P
  have hμ := m.pos p₀ hp₀
  obtain ⟨e, he, her⟩ := exists_finSeq_ran (A := W) ∅ (by simp)
  have heA : Acceptable m p₀ E e := acceptable_of_lt m hp₀ he fun a ha ↦ by
    simp [her] at ha
  let Q₀ := acceptPoset m h₀ e heA
  have hmemran : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ ran (ρ 1)) :=
    (PureDelta0.bex_ran 1 (PureDelta0.eq 0 1)).of_iff fun ρ ↦
      ⟨fun ⟨x, hx, h⟩ ↦ (show x = ρ 0 from h) ▸ hx, fun h ↦ ⟨_, h, rfl⟩⟩
  obtain ⟨s₁, hs₁, hbelow⟩ := (acceptPoset_hasCCC m h₀ heA hP).exists_below_cofinal
    (Z := ZFSet.pairSep (fun ξ s ↦ ξ ∈ ran s) W Q₀.P)
    (pairSep_mem (hmemran.toDefinablePred.of_iff fun _ _ ↦ Iff.rfl) hW Q₀.P_mem) fun γ hγ ↦ by
      have hγ' := isLimitOrdinal_aleph1In.2.2 γ hγ
      obtain ⟨s, hs, hsr⟩ := exists_finSeq_ran (A := W) {insert γ γ} (by simpa using hγ')
      have hsQ : s ∈ Q₀.P := (mem_acceptPoset m h₀ heA).mpr
        ⟨acceptable_of_lt m hp₀ hs fun a ha ↦ ⟨p₀, .refl hp₀, by linarith, fun a' ha' haa ↦ by
          rw [hsr, Finset.mem_singleton] at ha ha'
          exact (ZFSet.mem_irrefl _ (ha ▸ ha' ▸ haa)).elim⟩, fun x hx ↦ by simp [her] at hx⟩
      exact ⟨_, hγ', s, hsQ, ZFSet.mem_insert _ _, pair_mem_pairSep.mpr
        ⟨hγ', hsQ, (hsr _).mpr (by simp)⟩⟩
  have hs₁A := ((mem_acceptPoset m h₀ heA).mp hs₁).1
  let Q := acceptPoset m h₀ s₁ hs₁A
  have hQm {s : ZFSet.{u}} : s ∈ Q.P ↔ Acceptable m p₀ E s ∧ ran s₁ ⊆ ran s :=
    mem_acceptPoset m h₀ hs₁A
  -- the dense sets
  let D (γ : ZFSet.{u}) := ZFSet.sep (fun s ↦ ∃ a ∈ ran s, γ ∈ a) Q.P
  have hDp : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a ∈ ran (ρ 0), ρ 1 ∈ a) :=
    PureDelta0.bex_ran 0 (PureDelta0.mem 2 0)
  have hD (γ : ZFSet.{u}) (hγ : γ ∈ W) : D γ ∈ M.carrier :=
    sep_mem_of_definable ((hDp.toDefinable1 (M := M.carrier) [γ] (by simp [trans hW hγ])).of_iff
      fun _ _ ↦ Iff.rfl) Q.P_mem
  have hDd (γ : ZFSet.{u}) (hγ : γ ∈ W) : Q.IsDense (D γ) := by
    intro r hr
    obtain ⟨hrA, hrs⟩ := hQm.mp hr
    obtain ⟨ξ, -, hγξ, p, -, hp, s, hsr, hsp⟩ := hbelow r ((acceptPoset_le m h₀ heA).mpr
      ⟨(mem_acceptPoset m h₀ heA).mpr ⟨hrA, fun x hx ↦ by simp [her] at hx⟩, hs₁, hrs⟩) γ hγ
    obtain ⟨hs, -, hsr⟩ := (acceptPoset_le m h₀ heA).mp hsr
    obtain ⟨-, -, hsp⟩ := (acceptPoset_le m h₀ heA).mp hsp
    have hsQ : s ∈ Q.P := hQm.mpr ⟨((mem_acceptPoset m h₀ heA).mp hs).1, fun _ h ↦ hsr (hrs h)⟩
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hsQ, ξ, hsp (pair_mem_pairSep.mp hp).2.2, hγξ⟩,
      (acceptPoset_le m h₀ hs₁A).mpr ⟨hsQ, hr, hsr⟩⟩
  have hpw := powersetIn_mem (M := M.carrier) Q.P_mem
  let φ := ZFSet.pairSep (fun γ d ↦ ∀ s ∈ Q.P, s ∈ d ↔ ∃ a ∈ ran s, γ ∈ a) W
    (powersetIn M.carrier Q.P)
  have hφ : φ ∈ M.carrier := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ s ∈ ρ 2, s ∈ ρ 1 ↔ ∃ a ∈ ran s, ρ 0 ∈ a) :=
      PureDelta0.ball 2 ((PureDelta0.mem 0 2).iff (PureDelta0.bex_ran 0 (PureDelta0.mem 2 0)))
    exact pairSep_mem ((h.toDefinable2 (M := M.carrier) [Q.P] (by simp [Q.P_mem])).of_iff
      fun _ _ ↦ Iff.rfl) hW hpw
  have hφD {γ d : ZFSet.{u}} : ZFSet.pair γ d ∈ φ ↔ γ ∈ W ∧ d = D γ := by
    rw [pair_mem_pairSep]
    constructor
    · rintro ⟨hγ, hd, h⟩
      refine ⟨hγ, ZFSet.ext fun s ↦ ?_⟩
      rw [ZFSet.mem_sep]
      have hs := ((mem_powersetIn Q.P_mem).mp hd).2
      exact ⟨fun h' ↦ ⟨hs h', (h s (hs h')).mp h'⟩, fun h' ↦ (h s h'.1).mpr h'.2⟩
    · rintro ⟨hγ, rfl⟩
      exact ⟨hγ, (mem_powersetIn Q.P_mem).mpr ⟨hD γ hγ, ZFSet.sep_subset⟩, fun s hs ↦ by
        rw [ZFSet.mem_sep, and_iff_right hs]⟩
  have hφf : ZFSet.IsFunc W (powersetIn M.carrier Q.P) φ := by
    refine ⟨fun z hz ↦ ?_, fun γ hγ ↦ ⟨D γ, hφD.mpr ⟨hγ, rfl⟩, fun d hd ↦ (hφD.mp hd).2⟩⟩
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have hQsize : HasInjectionIn M.carrier Q.P W :=
    hasInjectionIn_trans Q.P_mem hF hW (hasInjectionIn_of_subset Q.P_mem
      fun _ h ↦ (hQm.mp h).1.mem_finSeqs)
      (hasInjectionIn_finSeqs_card hW isCardinalIn_aleph1In omega_subset_aleph1In hF)
  obtain ⟨H, hH, hHQ, -, -, hdir, hmeet⟩ := hMA Q (acceptPoset_hasCCC m h₀ hs₁A hP) hQsize (ran φ)
    (ran_mem hφ) (hasInjectionIn_ran_of_func hW hφ hφf) fun d hd ↦ by
      obtain ⟨γ, h⟩ := mem_ran.mp hd
      obtain ⟨hγ, rfl⟩ := hφD.mp h
      exact hDd γ hγ
  let A := ZFSet.sep (fun a ↦ ∃ s ∈ H, a ∈ ran s) W
  have hA : A ∈ M.carrier := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ s ∈ ρ 1, ρ 1 ∈ ρ 1 ∨ ρ 0 ∈ ran s) :=
      PureDelta0.bex 1 ((PureDelta0.mem 2 2).or (hmemran.reindex (fun | 0 => 1 | _ => 0)))
    exact sep_mem_of_definable ((h.toDefinable1 (M := M.carrier) [H] (by simp [hH])).of_iff
      fun _ _ ↦ exists_congr fun s ↦ and_congr_right fun _ ↦
        or_iff_right (ZFSet.mem_irrefl _)) hW
  have hne : ∃ s, s ∈ H := by
    obtain ⟨s, hs, -⟩ := hmeet _ (mem_ran.mpr ⟨_, hφD.mpr ⟨omega_mem_aleph1In, rfl⟩⟩)
    exact ⟨s, hs⟩
  refine ⟨A, hA, ZFSet.sep_subset, fun γ hγ ↦ ?_, fun F hF ↦ ?_⟩
  · obtain ⟨s, hs, hsD⟩ := hmeet _ (mem_ran.mpr ⟨γ, hφD.mpr ⟨hγ, rfl⟩⟩)
    obtain ⟨hsQ, a, ha, hγa⟩ := ZFSet.mem_sep.mp hsD
    obtain ⟨_, -, hf⟩ := mem_finSeqs.mp (hQm.mp hsQ).1.mem_finSeqs
    obtain ⟨i, hi⟩ := mem_ran.mp ha
    exact ⟨a, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hf.1 hi)).2, s, hs, ha⟩, hγa⟩
  · have : ∃ s ∈ H, ∀ a ∈ F, a ∈ ran s := by
      induction F using Finset.cons_induction with
      | empty =>
        obtain ⟨s, hs⟩ := hne
        exact ⟨s, hs, by simp⟩
      | cons a F _ ih =>
        obtain ⟨s, hs, h⟩ := ih fun b hb ↦ hF b (Finset.mem_cons_of_mem hb)
        obtain ⟨-, t, ht, hat⟩ := ZFSet.mem_sep.mp (hF a (Finset.mem_cons_self _ _))
        obtain ⟨r, hr, hrs, hrt⟩ := hdir s hs t ht
        have h1 := ((acceptPoset_le m h₀ hs₁A).mp hrs).2.2
        have h2 := ((acceptPoset_le m h₀ hs₁A).mp hrt).2.2
        refine ⟨r, hr, fun b hb ↦ ?_⟩
        rcases Finset.mem_cons.mp hb with rfl | hb
        · exact h2 hat
        · exact h1 (h b hb)
    obtain ⟨s, hs, h⟩ := this
    exact ⟨s, (hQm.mp (hHQ hs)).1, h⟩

/-- There is no unbounded set of countable ordinals whose finite subsets are contained in ranges of
acceptable sequences. -/
theorem IsForcedRelation.false_of_unbounded_acceptable (h₀ : IsForcedRelation M P p₀ E)
    (hP : HasCCC M.carrier P) {A : ZFSet.{u}} (hA : A ∈ M.carrier) (hAs : A ⊆ aleph1In M.carrier)
    (hAu : IsCofinalAleph1In M.carrier A) (hfin : ∀ F : Finset ZFSet.{u}, (∀ a ∈ F, a ∈ A) →
      ∃ s, Acceptable m p₀ E s ∧ ∀ a ∈ F, a ∈ ran s) : False := by
  classical
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hp₀ := h₀.mem_P
  have hμ := m.pos p₀ hp₀
  have hE := h₀.mem
  -- `K α r`: `r` forces a smaller member of `A` to be related to `α`
  let K (α r : ZFSet.{u}) := ∃ e ∈ E, ∃ β ∈ A, β ∈ α ∧ ∃ z ∈ ZFSet.prod W W,
    z = ZFSet.pair β α ∧ e = ZFSet.pair r z
  have hKd : Definable2 M.carrier K := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ e ∈ ρ 2, ∃ β ∈ ρ 3, β ∈ ρ 0 ∧ ∃ z ∈ ρ 4,
        z = ZFSet.pair β (ρ 0) ∧ e = ZFSet.pair (ρ 1) z) :=
      PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.mem 0 2).and (PureDelta0.bex 6
        ((PureDelta0.isPair 1 3 0).and (PureDelta0.isPair 4 0 2)))))
    exact (h.toDefinable2 (M := M.carrier) [E, A, ZFSet.prod W W]
      (by simp [hE, hA, prod_mem hW hW])).of_iff fun _ _ ↦ Iff.rfl
  have hK {α r : ZFSet.{u}} (hα : α ∈ A) : K α r ↔ ∃ β ∈ A, β ∈ α ∧
      ZFSet.pair r (ZFSet.pair β α) ∈ E := by
    constructor
    · rintro ⟨_, he, β, hβ, hβα, _, -, rfl, rfl⟩
      exact ⟨β, hβ, hβα, he⟩
    · rintro ⟨β, hβ, hβα, h⟩
      exact ⟨_, h, β, hβ, hβα, _, ZFSet.pair_mem_prod.mpr ⟨hAs hβ, hAs hα⟩, rfl, rfl⟩
  -- the smaller members of `A` related to `α` have probability at most one half
  have hhalf (α : ZFSet.{u}) (hα : α ∈ A) :
      m.μ.real (m.c p₀ ∩ m.event (K α)) ≤ m.μ.real (m.c p₀) / 2 := by
    let I := {β // β ∈ A ∧ β ∈ α}
    have : Countable I := Set.Countable.to_subtype (s := {β | β ∈ A ∧ β ∈ α})
      (M.countable.mono fun β h ↦ M.model.trans hA h.1)
    let ev (β : ZFSet.{u}) := m.event fun p ↦ ZFSet.pair p (ZFSet.pair β α) ∈ E
    have hev : m.c p₀ ∩ m.event (K α) ⊆ ⋃ F : Finset I, m.c p₀ ∩ ⋃ β ∈ F, ev β := by
      rintro x ⟨hx, hxK⟩
      obtain ⟨r, ⟨hr, hrK⟩, hxr⟩ := Set.mem_iUnion₂.mp hxK
      obtain ⟨β, hβ, hβα, h⟩ := (hK hα).mp hrK
      exact Set.mem_iUnion.mpr ⟨{⟨β, hβ, hβα⟩}, hx, by simpa using m.subset_event hr h hxr⟩
    have hF (F : Finset I) : m.μ (m.c p₀ ∩ ⋃ β ∈ F, ev β) ≤
        ENNReal.ofReal (m.μ.real (m.c p₀) / 2) := by
      obtain ⟨s, hs, hsF⟩ := hfin (insert α (F.image Subtype.val)) fun a ha ↦ by
        rcases Finset.mem_insert.mp ha with rfl | ha
        · exact hα
        · obtain ⟨β, -, rfl⟩ := Finset.mem_image.mp ha
          exact β.property.1
      obtain ⟨p, hp, hm, hperp⟩ := hs.exists_perp m hp₀ (hsF α (Finset.mem_insert_self _ _))
      rw [← ENNReal.ofReal_toReal (measure_ne_top m.μ _), ← measureReal_def]
      refine ENNReal.ofReal_le_ofReal ?_
      have h0 : m.μ.real (⋃ β ∈ F, m.c p ∩ ev β) = 0 := by
        refine le_antisymm ((measureReal_biUnion_finset_le _ _).trans
          (Finset.sum_nonpos fun β hβ ↦ ?_)) measureReal_nonneg
        exact (m.null_inter_event (h₀.regular _) (hperp β (hsF β
          (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hβ))) β.property.2)).le
      have h1 : m.μ.real (m.c p₀ ∩ ⋃ β ∈ F, ev β) ≤ m.μ.real (m.c p₀ \ m.c p) +
          m.μ.real (⋃ β ∈ F, m.c p ∩ ev β) := by
        suffices hs : m.c p₀ ∩ ⋃ β ∈ F, ev β ⊆ m.c p₀ \ m.c p ∪ ⋃ β ∈ F, m.c p ∩ ev β from
          (measureReal_mono hs (measure_ne_top _ _)).trans (measureReal_union_le _ _)
        rintro x ⟨hx, hxF⟩
        by_cases hxp : x ∈ m.c p
        · obtain ⟨β, hβ, hxβ⟩ := Set.mem_iUnion₂.mp hxF
          exact .inr (Set.mem_iUnion₂.mpr ⟨β, hβ, hxp, hxβ⟩)
        · exact .inl ⟨hx, hxp⟩
      have h2 := measureReal_sdiff (μ := m.μ) (m.mono _ _ hp) (m.meas p hp.mem_left)
      linarith
    have hmeas : m.μ (⋃ F : Finset I, m.c p₀ ∩ ⋃ β ∈ F, ev β) ≤
        ENNReal.ofReal (m.μ.real (m.c p₀) / 2) := by
      rw [Directed.measure_iUnion]
      · exact iSup_le hF
      · intro F F'
        refine ⟨F ∪ F', ?_, ?_⟩ <;>
          exact Set.inter_subset_inter_right _
            (Set.biUnion_subset_biUnion_left fun x hx ↦ by simp_all)
    rw [measureReal_def]
    exact ENNReal.toReal_le_of_le_ofReal (by positivity) ((measure_mono hev).trans hmeas)
  -- `T q γ`: below `q`, almost every member of `A` above `γ` has a smaller related member
  let T (q γ : ZFSet.{u}) := ∀ α ∈ A, γ ∈ α → ∀ q' ∈ P.P, P.Le q' q → ∃ r ∈ P.P, P.Le r q' ∧ K α r
  have hTd : Definable2 M.carrier T :=
    (DefinablePred.ball_const trans hA ((PureDelta0.mem 2 0).toDefinablePred.imp
      (DefinablePred.ball_const trans P.P_mem ((P.delta0_le 0 2).toDefinable.imp
        (DefinablePred.bex_const trans P.P_mem ((P.delta0_le 0 1).toDefinable.and
          (hKd.reindex (fun | 0 => 2 | _ => 0)))))))).of_iff fun _ _ ↦ Iff.rfl
  let D (q : ZFSet.{u}) := (P.Le q p₀ ∧ ∃ γ ∈ W, T q γ) ∨ ¬ P.Compat q p₀
  have hp₀M := M.model.trans P.P_mem hp₀
  have hDd : Definable1 M.carrier D := by
    have h1 : Definable1 M.carrier (fun q ↦ P.Compat q p₀) :=
      ((P.delta0_compat 1 0).toDefinable.spec hp₀M).of_iff fun _ _ ↦ Iff.rfl
    have h2 : Definable1 M.carrier (fun q ↦ P.Le q p₀) :=
      ((P.delta0_le 1 0).toDefinable.spec hp₀M).of_iff fun _ _ ↦ Iff.rfl
    have h3 : Definable1 M.carrier (fun q ↦ ∃ γ ∈ W, T q γ) :=
      (DefinablePred.bex_const trans hW (hTd.reindex (fun | 0 => 1 | _ => 0))).of_iff
        fun _ _ ↦ Iff.rfl
    exact ((h2.and h3).or h1.not).of_iff fun _ _ ↦ Iff.rfl
  have hstep : ∃ p, P.Le p p₀ ∧ ∀ q, P.Le q p → ∀ γ ∈ W, ¬ T q γ := by
    by_contra hno
    push Not at hno
    obtain ⟨Q, hQ, -, hε⟩ := m.exhaust_dense hDd (fun p hp ↦ by
      by_cases h : P.Compat p p₀
      · obtain ⟨r, -, hrp, hr₀⟩ := h
        obtain ⟨q, hqr, γ, hγ, hT⟩ := hno r hr₀
        exact ⟨q, hqr.trans hrp, .inl ⟨hqr.trans hr₀, γ, hγ, hT⟩⟩
      · exact ⟨p, .refl hp, .inr h⟩) (show 0 < m.μ.real (m.c p₀) / 4 by positivity)
    have hex (q : ZFSet.{u}) : ∃ γ ∈ W, (∃ γ ∈ W, T q γ) → T q γ := by
      by_cases h : ∃ γ ∈ W, T q γ
      · obtain ⟨γ, hγ, h⟩ := h
        exact ⟨γ, hγ, fun _ ↦ h⟩
      · exact ⟨_, omega_mem_aleph1In, fun h' ↦ (h h').elim⟩
    choose g hgW hg using hex
    obtain ⟨δ, hδ, hb⟩ := exists_bound_finset (M := M.carrier) Q g fun q _ ↦ hgW q
    obtain ⟨α, hα, hδα⟩ := hAu δ hδ
    have hb := hb α (hAs hα) hδα
    have h0 : m.μ.real (⋃ q ∈ Q, (m.c p₀ ∩ m.c q) \ m.event (K α)) = 0 := by
      refine le_antisymm ((measureReal_biUnion_finset_le _ _).trans
        (Finset.sum_nonpos fun q hq ↦ ?_)) measureReal_nonneg
      rcases (hQ q hq).2 with ⟨-, h⟩ | h
      · refine (measureReal_mono ?_ (measure_ne_top _ _)).trans (m.null_diff_event (S := K α)
          ((hKd.spec (trans hA hα)).of_iff fun _ _ ↦ Iff.rfl) (hQ q hq).1 fun r hr ↦ ?_).le
        · exact fun x hx ↦ ⟨hx.1.2, hx.2⟩
        · obtain ⟨s, -, hs⟩ := hg q h α hα (hb q hq) r hr.mem_left hr
          exact ⟨s, hs⟩
      · refine (measureReal_mono ?_ (measure_ne_top _ _)).trans
          (m.null_of_not_compat (hQ q hq).1 hp₀ h).le
        exact fun x hx ↦ ⟨hx.1.2, hx.1.1⟩
    have h1 : m.μ.real (m.c p₀) ≤ m.μ.real (⋃ q ∈ Q, m.c q)ᶜ +
        (m.μ.real (⋃ q ∈ Q, (m.c p₀ ∩ m.c q) \ m.event (K α)) +
          m.μ.real (m.c p₀ ∩ m.event (K α))) := by
      refine (measureReal_mono (fun x hx ↦ ?_) (measure_ne_top _ _)).trans
        ((measureReal_union_le _ _).trans (add_le_add_right (measureReal_union_le _ _) _))
      by_cases hxQ : x ∈ ⋃ q ∈ Q, m.c q
      · by_cases hxK : x ∈ m.event (K α)
        · exact .inr (.inr ⟨hx, hxK⟩)
        · obtain ⟨q, hq, hxq⟩ := Set.mem_iUnion₂.mp hxQ
          exact .inr (.inl (Set.mem_iUnion₂.mpr ⟨q, hq, ⟨hx, hxq⟩, hxK⟩))
      · exact .inl hxQ
    have := hhalf α hα
    linarith
  obtain ⟨p, hp, hpT⟩ := hstep
  obtain ⟨G, hG, hpG⟩ := exists_generic M P hp.mem_left
  have hG₀ := hG.upward hpG hp₀ hp
  -- the members of `A` with no smaller related member
  let N := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hgen : genericSet P G ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  let Y := ZFSet.sep (fun α ↦ ¬ ∃ r ∈ genericSet P G, K α r) A
  have hY : Y ∈ N := by
    have hKN : Definable2 N K := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ e ∈ ρ 2, ∃ β ∈ ρ 3, β ∈ ρ 0 ∧ ∃ z ∈ ρ 4,
          z = ZFSet.pair β (ρ 0) ∧ e = ZFSet.pair (ρ 1) z) :=
        PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.mem 0 2).and (PureDelta0.bex 6
          ((PureDelta0.isPair 1 3 0).and (PureDelta0.isPair 4 0 2)))))
      exact (h.toDefinable2 (M := N) [E, A, ZFSet.prod W W]
        (by simp [hsub hE, hsub hA, hsub (prod_mem hW hW)])).of_iff fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable ((DefinablePred.bex_const trans hgen
      (hKN.reindex (fun | 0 => 1 | _ => 0))).not.of_iff fun _ _ ↦ Iff.rfl) (hsub hA)
  have hYm {α : ZFSet.{u}} : α ∈ Y ↔ α ∈ A ∧ ¬ ∃ r ∈ G, K α r := by
    simp only [Y, ZFSet.mem_sep, mem_genericSet hG.subset]
  have hw : aleph1In N = W := ccc_aleph1In_eq M P hP hG
  have hYu : IsCofinalAleph1In N Y := by
    intro γ hγ
    rw [hw] at hγ
    have hd : Definable1 M.carrier (fun q ↦ ∃ α ∈ A, γ ∈ α ∧ ∀ r ∈ P.P, P.Le r q → ¬ K α r) := by
      have h : Definable2 M.carrier (fun γ q ↦ ∃ α ∈ A, γ ∈ α ∧ ∀ r ∈ P.P, P.Le r q → ¬ K α r) :=
        (DefinablePred.bex_const trans hA ((PureDelta0.mem 1 0).toDefinablePred.and
          (DefinablePred.ball_const trans P.P_mem ((P.delta0_le 0 3).toDefinable.imp
            (hKd.reindex (fun | 0 => 1 | _ => 0)).not)))).of_iff fun _ _ ↦ Iff.rfl
      exact (h.spec (trans hW hγ)).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨q, hq, ⟨α, hα, hγα, h⟩, -⟩ := hG.meets_definable_denseBelow hpG hd fun q hq hqp ↦ by
      have := hpT q hqp γ hγ
      simp only [T] at this
      push Not at this
      obtain ⟨α, hα, hγα, q', hq', hqq, h⟩ := this
      exact ⟨q', hq', hqq, α, hα, hγα, h⟩
    refine ⟨α, hYm.mpr ⟨hα, ?_⟩, hγα⟩
    rintro ⟨r, hr, hrK⟩
    obtain ⟨s, hs, hsq, hsr⟩ := hG.directed hq hr
    obtain ⟨β, hβ, hβα, hrE⟩ := (hK hα).mp hrK
    exact h s (hG.subset hs) hsq ((hK hα).mpr ⟨β, hβ, hβα, (h₀.regular _).down _ _ hsr hrE⟩)
  have hrel := h₀.souslin G hG hG₀
  obtain ⟨a, ha, b, hb, r, hr, hrE⟩ := hrel.exists_rel Y hY
    (hw.symm ▸ fun _ h ↦ hAs (hYm.mp h).1) hYu
  exact (hYm.mp hb).2 ⟨r, hr, (hK (hYm.mp hb).1).mpr
    ⟨a, (hYm.mp ha).1, hrel.lt a b ⟨r, hr, hrE⟩, hrE⟩⟩

/-- Under Martin's axiom for `ℵ₁` no condition of a ccc poset represented by sets of positive
measure forces a relation to be a Souslin relation. -/
theorem IsForcedRelation.false_of_martinAxiom (h₀ : IsForcedRelation M P p₀ E)
    (hP : HasCCC M.carrier P) (hMA : MartinAxiomAleph1In M.carrier) : False :=
  let ⟨_, hA, hAs, hAu, hfin⟩ := h₀.exists_unbounded_acceptable m hP hMA
  h₀.false_of_unbounded_acceptable m hP hA hAs hAu hfin

/-- A generic extension of a countable transitive model of Martin's axiom for `ℵ₁` by a ccc poset
represented by sets of positive measure has no Souslin tree. -/
theorem MeasureRep.not_existsBinarySouslinTreeIn (hP : HasCCC M.carrier P)
    (hMA : MartinAxiomAleph1In M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier := fun h ↦ by
  obtain ⟨p₀, hp₀, E, hE, hreg, hsou⟩ := exists_forced_relation M P hP hG h
  exact IsForcedRelation.false_of_martinAxiom m ⟨hp₀, hE, hreg, hsou⟩ hP hMA

end TopologyByExample.Forcing
