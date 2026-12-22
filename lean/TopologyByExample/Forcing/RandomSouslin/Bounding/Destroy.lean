/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Bounding.Uniform
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Tree
public import TopologyByExample.Forcing.RandomSouslin.Destroy
import all TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.Layer028

/-!
# No Souslin tree in a measure extension of a model with a restricted Martin's axiom

Let `B` be an increasing unbounded family of length `ω₁` in a countable transitive model `M`, and
suppose that Martin's axiom for `ℵ₁` holds in `M` for the ccc posets which keep `B` unbounded. Then
no generic extension of `M` by a ccc poset represented by sets of positive measure has a Souslin
tree.

The poset of points with thresholds is ccc and keeps `B`. A filter gives an unbounded set `A` of
countable ordinals such that for each `a` in `A`, with probability at least one half, no smaller
member of `A` is related to `a`. As under the full axiom, this contradicts that the relation is
forced to be a Souslin relation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory CanjarIteration

/-- Martin's axiom for `ℵ₁`, restricted to the ccc posets which keep the family `B` unbounded. -/
@[expose] def KeepingMartinAxiomIn (N : Set ZFSet.{u}) [TransitiveModel N] (B : ZFSet.{u}) : Prop :=
  ∀ Q : ForcingPoset N, HasCCC N Q → KeepsFamily N Q B → HasInjectionIn N Q.P (aleph1In N) →
    ∀ 𝒟 ∈ N, HasInjectionIn N 𝒟 (aleph1In N) → (∀ D ∈ 𝒟, Q.IsDense D) →
      ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E : ZFSet.{u}}

/-- The finite sequence `s` has a term with first coordinate `a`. -/
private def HasPoint (M : Set ZFSet.{u}) [TransitiveModel M] (a s : ZFSet.{u}) : Prop :=
  ∃ x ∈ ran s, ∃ t ∈ ZFSet.prod ZFSet.omega ZFSet.omega, x = ZFSet.pair a t

private theorem definable_hasPoint : Definable2 M.carrier (HasPoint M.carrier) := by
  have hww : ZFSet.prod ZFSet.omega ZFSet.omega ∈ M.carrier := prod_mem omega_mem omega_mem
  exact definable_bexRan (Q := fun x ρ ↦ ∃ t ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
    x = ZFSet.pair (ρ 0) t) (.var 1) (Term.bex (Q := fun t ρ ↦ ρ 0 = ZFSet.pair (ρ 1) t)
      (.const hww) (Term.eq (.var 1) (.pair (.var 2) (.var 0))))

private theorem hasPoint_iff {a s : ZFSet.{u}} (hs : s ∈ finSeqs (pointPairs M.carrier)) :
    HasPoint M.carrier a s ↔ a ∈ pts s := by
  rw [mem_pts hs]
  constructor
  · rintro ⟨_, hx, t, -, rfl⟩
    exact ⟨t, hx⟩
  · rintro ⟨t, ht⟩
    exact ⟨_, ht, t, (ZFSet.pair_mem_prod.mp (mem_of_mem_ran_finSeqs hs ht)).2, rfl⟩

include m

private theorem adm_empty (h₀ : IsForcedRelation M P p₀ E) :
    ∃ e, Adm m p₀ E e ∧ ∀ x, x ∉ ran e := by
  obtain ⟨e, he, her⟩ := exists_finSeq_ran (A := pointPairs M.carrier) ∅ (by simp)
  have her (x : ZFSet.{u}) : x ∉ ran e := by simp [her]
  exact ⟨e, (adm_iff m h₀).mpr ⟨he, fun a i j h ↦ (her _ h).elim⟩, her⟩

/-- A single point with threshold one half is a condition. -/
private theorem adm_single (h₀ : IsForcedRelation M P p₀ E) {a : ZFSet.{u}}
    (ha : a ∈ aleph1In M.carrier) : ∃ s, Adm m p₀ E s ∧ a ∈ pts s := by
  have hμ := m.pos p₀ h₀.mem_P
  obtain ⟨s, hs, hsr⟩ := exists_finSeq_ran (A := pointPairs M.carrier)
    {ZFSet.pair a (ZFSet.pair (zfNat 1) (zfNat 2))} fun x hx ↦ by
      rw [Finset.mem_singleton.mp hx]
      exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_omega 1, zfNat_mem_omega 2⟩⟩
  simp only [Finset.mem_singleton] at hsr
  refine ⟨s, (adm_iff m h₀).mpr ⟨hs, fun b i j hb ↦ ?_⟩, (mem_pts hs).mpr ⟨_, (hsr _).mpr rfl⟩⟩
  obtain ⟨rfl, h⟩ := ZFSet.pair_inj.mp ((hsr _).mp hb)
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
  obtain rfl := zfNat_injective h1
  obtain rfl := zfNat_injective h2
  refine ⟨le_rfl, ?_⟩
  have h3 := h₀.res_le m (A := ∅) (B := pts s) (a := b) fun c hc ↦ .inr (by
    obtain ⟨t, ht⟩ := (mem_pts hs).mp hc
    rw [(ZFSet.pair_inj.mp ((hsr _).mp ht)).1]
    exact ZFSet.mem_irrefl _)
  have h4 : res m p₀ E ∅ b = m.μ.real (m.c p₀) := by simp [res]
  rw [h4] at h3
  push_cast
  linarith

/-- The points of a condition are the terms of an acceptable sequence. -/
private theorem acceptable_of_adm (h₀ : IsForcedRelation M P p₀ E) {s : ZFSet.{u}}
    (hs : Adm m p₀ E s) : ∃ t, Acceptable m p₀ E t ∧ ∀ a ∈ pts s, a ∈ ran t := by
  obtain ⟨hsf, hsa⟩ := (adm_iff m h₀).mp hs
  have hμ := m.pos p₀ h₀.mem_P
  have hcoord (a : ZFSet.{u}) (ha : a ∈ pts s) : a ∈ aleph1In M.carrier ∧ ∃ i j : ℕ,
      ZFSet.pair a (ZFSet.pair (zfNat i) (zfNat j)) ∈ ran s := by
    obtain ⟨t, ht⟩ := (mem_pts hsf).mp ha
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (mem_of_mem_ran_finSeqs hsf ht)
    obtain ⟨_, hi, _, hj, rfl⟩ := ZFSet.mem_prod.mp h2
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨h1, i, j, ht⟩
  obtain ⟨t, ht, htr⟩ := exists_finSeq_ran (pts s) fun a ha ↦ (hcoord a ha).1
  refine ⟨t, acceptable_of_lt m h₀.mem_P ht fun a ha ↦ ?_, fun a ha ↦ (htr a).mpr ha⟩
  obtain ⟨-, i, j, hij⟩ := hcoord a ((htr a).mp ha)
  obtain ⟨h1, h2⟩ := hsa a i j hij
  have h3 : m.μ.real (m.c p₀) / 2 < res m p₀ E (pts s) a := by
    have h1' : (j : ℝ) ≤ 2 * i := by exact_mod_cast h1
    have hj : (0 : ℝ) < j := by
      by_contra hj
      have : (j : ℝ) = 0 := le_antisymm (not_lt.mp hj) (Nat.cast_nonneg _)
      rw [this, zero_mul] at h2
      exact absurd h2 (not_lt.mpr (by positivity))
    refine lt_of_mul_lt_mul_left (a := (j : ℝ)) (lt_of_le_of_lt ?_ h2) hj.le
    nlinarith
  obtain ⟨p, hp, h4, h5⟩ := m.exists_le_perp (S := fun b ↦ Rel E b a)
    (fun b ↦ h₀.regular _) (pts s) h₀.mem_P (by positivity) h3
  exact ⟨p, hp, by linarith, fun b hb _ ↦ h4 b ((htr b).mp hb)⟩

/-- The restricted axiom gives an unbounded set whose finite subsets are contained in ranges of
acceptable sequences. -/
private theorem exists_unbounded (h₀ : IsForcedTransitive M P p₀ E) (hP : HasCCC M.carrier P)
    {B : ZFSet.{u}} (hB : B ∈ M.carrier) (hinc : Increasing (aleph1In M.carrier) B)
    (hu : Unbounded M.carrier (aleph1In M.carrier) B) (hMA : KeepingMartinAxiomIn M.carrier B) :
    ∃ A ∈ M.carrier, A ⊆ aleph1In M.carrier ∧ IsCofinalAleph1In M.carrier A ∧
      ∀ F : Finset ZFSet.{u}, (∀ a ∈ F, a ∈ A) → ∃ s, Acceptable m p₀ E s ∧ ∀ a ∈ F, a ∈ ran s := by
  classical
  have h₁ := h₀.toIsForcedRelation
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hF : finSeqs (pointPairs M.carrier) ∈ M.carrier := finSeqs_mem_of_mem pointPairs_mem
  obtain ⟨e, heA, her⟩ := adm_empty m h₁
  let Q₀ := thresholdPoset m h₁ e heA
  have hQ₀ {s : ZFSet.{u}} : s ∈ Q₀.P ↔ Adm m p₀ E s :=
    (mem_thresholdPoset m h₁ heA).trans (and_iff_left fun x hx ↦ (her x hx).elim)
  have hpd := definable_hasPoint (M := M)
  obtain ⟨s₁, hs₁, hbelow⟩ := (thresholdPoset_hasCCC m h₁ heA hP).exists_below_cofinal
    (Z := ZFSet.pairSep (HasPoint M.carrier) W Q₀.P) (pairSep_mem hpd hW Q₀.P_mem) fun γ hγ ↦ by
      have hγ' := isLimitOrdinal_aleph1In.2.2 γ hγ
      obtain ⟨s, hs, hγs⟩ := adm_single m h₁ hγ'
      exact ⟨_, hγ', s, hQ₀.mpr hs, ZFSet.mem_insert _ _, pair_mem_pairSep.mpr
        ⟨hγ', hQ₀.mpr hs, (hasPoint_iff ((adm_iff m h₁).mp hs).1).mpr hγs⟩⟩
  have hs₁A := hQ₀.mp hs₁
  let Q := thresholdPoset m h₁ s₁ hs₁A
  have hQm {s : ZFSet.{u}} : s ∈ Q.P ↔ Adm m p₀ E s ∧ ran s₁ ⊆ ran s :=
    mem_thresholdPoset m h₁ hs₁A
  -- the dense sets
  have hDd1 : Definable2 M.carrier (fun γ s ↦ ∃ a ∈ W, HasPoint M.carrier a s ∧ γ ∈ a) :=
    Term.bex (Q := fun a ρ ↦ HasPoint M.carrier a (ρ 1) ∧ ρ 0 ∈ a) (.const hW)
      (definable_and (hpd.app_term (.var 0) (.var 2)) (Term.in_ (.var 1) (.var 0)))
  let D (γ : ZFSet.{u}) := ZFSet.sep (fun s ↦ ∃ a ∈ W, HasPoint M.carrier a s ∧ γ ∈ a) Q.P
  have hD (γ : ZFSet.{u}) (hγ : γ ∈ W) : D γ ∈ M.carrier :=
    sep_mem' Q.P_mem (hDd1.app_term (.const (trans hW hγ)) (.var 0))
  have hDd (γ : ZFSet.{u}) (hγ : γ ∈ W) : Q.IsDense (D γ) := by
    intro r hr
    obtain ⟨hrA, hrs⟩ := hQm.mp hr
    obtain ⟨ξ, hξ, hγξ, p, -, hp, s, hsr, hsp⟩ := hbelow r ((thresholdPoset_le m h₁ heA).mpr
      ⟨hQ₀.mpr hrA, hs₁, hrs⟩) γ hγ
    obtain ⟨hs, -, hsr⟩ := (thresholdPoset_le m h₁ heA).mp hsr
    obtain ⟨-, -, hsp⟩ := (thresholdPoset_le m h₁ heA).mp hsp
    have hsQ : s ∈ Q.P := hQm.mpr ⟨hQ₀.mp hs, fun _ h ↦ hsr (hrs h)⟩
    obtain ⟨x, hx, t, ht, he⟩ := (pair_mem_pairSep.mp hp).2.2
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hsQ, ξ, hξ, ⟨x, hsp hx, t, ht, he⟩, hγξ⟩,
      (thresholdPoset_le m h₁ hs₁A).mpr ⟨hsQ, hr, hsr⟩⟩
  have hpw := powersetIn_mem (M := M.carrier) Q.P_mem
  obtain ⟨φ, hφ, hφf, hφs⟩ := exists_selector_of_definable (M := M.carrier) hW hpw
    (P := fun γ d ↦ ∀ s ∈ Q.P, s ∈ d ↔ ∃ a ∈ W, HasPoint M.carrier a s ∧ γ ∈ a)
    (Term.ball (Q := fun s ρ ↦ s ∈ ρ 1 ↔ ∃ a ∈ W, HasPoint M.carrier a s ∧ ρ 0 ∈ a)
      (.const Q.P_mem) (definable_iff (Term.in_ (.var 0) (.var 2))
        (hDd1.app_term (.var 1) (.var 0)))) fun γ hγ ↦
          ⟨D γ, (mem_powersetIn Q.P_mem).mpr ⟨hD γ hγ, ZFSet.sep_subset⟩, fun s hs ↦ by
            rw [ZFSet.mem_sep, and_iff_right hs]⟩
  have hφD (γ : ZFSet.{u}) (hγ : γ ∈ W) : apply φ γ = D γ := by
    have h := ((mem_powersetIn Q.P_mem).mp (apply_mem_codomain hφf hγ)).2
    ext s
    rw [ZFSet.mem_sep]
    exact ⟨fun h' ↦ ⟨h h', (hφs γ hγ s (h h')).mp h'⟩, fun h' ↦ (hφs γ hγ s h'.1).mpr h'.2⟩
  have hφr (γ : ZFSet.{u}) (hγ : γ ∈ W) : D γ ∈ ran φ := mem_ran.mpr ⟨γ, hφD γ hγ ▸
    pair_apply_mem (isFunction_of_isFunc hφf) (by rwa [dom_eq_of_isFunc hφf])⟩
  have hww : ZFSet.prod ZFSet.omega ZFSet.omega ∈ M.carrier := prod_mem omega_mem omega_mem
  have hpp : HasInjectionIn M.carrier (pointPairs M.carrier) W := by
    have hww' : HasInjectionIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega) W :=
      hasInjectionIn_trans hww omega_mem hW
        (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega)
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    exact hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In omega_subset_aleph1In hW hww
      (hasInjectionIn_of_subset hW fun _ h ↦ h) hww'
  have hQsize : HasInjectionIn M.carrier Q.P W :=
    hasInjectionIn_trans Q.P_mem hF hW (hasInjectionIn_of_subset Q.P_mem
      fun _ h ↦ ((adm_iff m h₁).mp (hQm.mp h).1).1)
      (hasInjectionIn_trans hF (finSeqs_mem_of_mem hW) hW
        (hasInjectionIn_finSeqs_map pointPairs_mem hW hpp)
        (hasInjectionIn_finSeqs_card hW isCardinalIn_aleph1In omega_subset_aleph1In
          (finSeqs_mem_of_mem hW)))
  have hccc := thresholdPoset_hasCCC m h₁ hs₁A hP
  obtain ⟨H, hH, hHQ, h1H, -, hdir, hmeet⟩ := hMA Q hccc
    (keepsFamily_of_hasUniformFamilies hB hinc hu hccc
      (thresholdPoset_hasUniformFamilies m h₀ hs₁A hP)) hQsize (ran φ)
    (ran_mem hφ) (hasInjectionIn_ran_of_func hW hφ hφf) fun d hd ↦ by
      obtain ⟨γ, h⟩ := mem_ran.mp hd
      have hγ := (ZFSet.pair_mem_prod.mp (hφf.1 h)).1
      rw [← apply_eq_of_mem (isFunction_of_isFunc hφf) h, hφD γ hγ]
      exact hDd γ hγ
  let A := ZFSet.sep (fun a ↦ ∃ s ∈ H, HasPoint M.carrier a s) W
  have hA : A ∈ M.carrier := sep_mem' hW (Term.bex (Q := fun s ρ ↦ HasPoint M.carrier (ρ 0) s)
    (.const hH) (hpd.app_term (.var 1) (.var 0)))
  refine ⟨A, hA, ZFSet.sep_subset, fun γ hγ ↦ ?_, fun F hF ↦ ?_⟩
  · obtain ⟨s, hs, hsD⟩ := hmeet _ (hφr γ hγ)
    obtain ⟨-, a, ha, has, hγa⟩ := ZFSet.mem_sep.mp hsD
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, s, hs, has⟩, hγa⟩
  · have hmono {s r a : ZFSet.{u}} (h : ran s ⊆ ran r) (ha : HasPoint M.carrier a s) :
        HasPoint M.carrier a r := let ⟨x, hx, h'⟩ := ha; ⟨x, h hx, h'⟩
    have : ∃ s ∈ H, ∀ a ∈ F, HasPoint M.carrier a s := by
      induction F using Finset.cons_induction with
      | empty => exact ⟨_, h1H, by simp⟩
      | cons a F _ ih =>
        obtain ⟨s, hs, h⟩ := ih fun b hb ↦ hF b (Finset.mem_cons_of_mem hb)
        obtain ⟨-, t, ht, hat⟩ := ZFSet.mem_sep.mp (hF a (Finset.mem_cons_self _ _))
        obtain ⟨r, hr, hrs, hrt⟩ := hdir s hs t ht
        have h1 := ((thresholdPoset_le m h₁ hs₁A).mp hrs).2.2
        have h2 := ((thresholdPoset_le m h₁ hs₁A).mp hrt).2.2
        refine ⟨r, hr, fun b hb ↦ ?_⟩
        rcases Finset.mem_cons.mp hb with rfl | hb
        · exact hmono h2 hat
        · exact hmono h1 (h b hb)
    obtain ⟨s, hs, h⟩ := this
    have hsA := (hQm.mp (hHQ hs)).1
    obtain ⟨t, ht, hst⟩ := acceptable_of_adm m h₁ hsA
    exact ⟨t, ht, fun a ha ↦ hst a ((hasPoint_iff ((adm_iff m h₁).mp hsA).1).mp (h a ha))⟩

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

/-- Suppose that Martin's axiom for `ℵ₁` holds in `M` for the ccc posets which keep an increasing
unbounded family of length `ω₁`. A generic extension of `M` by a ccc poset represented by sets of
positive measure has no Souslin tree. -/
theorem MeasureRep.not_existsBinarySouslinTreeIn_of_keepingMartinAxiom (hP : HasCCC M.carrier P)
    {B : ZFSet.{u}} (hB : B ∈ M.carrier) (hinc : Increasing (aleph1In M.carrier) B)
    (hu : Unbounded M.carrier (aleph1In M.carrier) B) (hMA : KeepingMartinAxiomIn M.carrier B)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier := fun h ↦ by
  obtain ⟨p₀, hp₀, E, hE, hreg, hsou⟩ := exists_forced_transitive_relation M P hP hG h
  have h₀ : IsForcedTransitive M P p₀ E :=
    { mem_P := hp₀, mem := hE, regular := hreg, souslin := fun G' hG' h ↦ (hsou G' hG' h).1,
      transitive := fun G' hG' h ↦ (hsou G' hG' h).2 }
  obtain ⟨A, hA, hAs, hAu, hfin⟩ := exists_unbounded m h₀ hP hB hinc hu hMA
  exact h₀.false_of_unbounded_acceptable m hP hA hAs hAu hfin

end TopologyByExample.Forcing
