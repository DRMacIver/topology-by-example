/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Chain
public import TopologyByExample.Forcing.NoNewReals.Glue
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# The fusion at a limit stage

The states of the fusion over a chain `T` of submodels are triples of a condition `q`, a stage `b`
and a member `N` of `T` such that `q` is local for `N` at `b`, the restriction of `q` to `b` is
generic for the members from `N` on, and `q` is generic for the members before `N`. If every
state can be continued as described by the relation `Next`, then every state has an extension with
the same initial segment which is generic for all members of the chain.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {θ T N K a b c o p q r s t v w x y z D q' b' N' : ZFSet.{u}}

/-- The set `D`, if it is dense in the stage `b` and belongs to `N`, is met by `N` below `q`. -/
@[expose] def Meets (S : CSIterSpec M κ) (b N D q : ZFSet.{u}) : Prop :=
  (∀ x ∈ D, x ∈ (full S).P ∧ dom x ⊆ b) →
    (∀ x ∈ (full S).P, dom x ⊆ b → ∃ d ∈ D, ZFSet.pair d x ∈ (full S).le) →
      ∀ v ∈ (full S).P, dom v ⊆ b → ZFSet.pair v (restrict q b) ∈ (full S).le →
        ∃ d ∈ D, d ∈ N ∧ ∃ w ∈ (full S).P, dom w ⊆ b ∧ ZFSet.pair w v ∈ (full S).le ∧
          ZFSet.pair w d ∈ (full S).le

/-- Meeting a set is bounded. -/
theorem pureDelta0_meets (P l b N D q : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    (∀ x ∈ ρ D, x ∈ ρ P ∧ dom x ⊆ ρ b) →
    (∀ x ∈ ρ P, dom x ⊆ ρ b → ∃ d ∈ ρ D, ZFSet.pair d x ∈ ρ l) →
      ∀ v ∈ ρ P, dom v ⊆ ρ b → ZFSet.pair v (restrict (ρ q) (ρ b)) ∈ ρ l →
        ∃ d ∈ ρ D, d ∈ ρ N ∧ ∃ w ∈ ρ P, dom w ⊆ ρ b ∧ ZFSet.pair w v ∈ ρ l ∧
          ZFSet.pair w d ∈ ρ l) :=
  (PureDelta0.ball D ((PureDelta0.mem 0 (P + 1)).and (pureDelta0_dom_subset 0 (b + 1)))).imp
    ((PureDelta0.ball P ((pureDelta0_dom_subset 0 (b + 1)).imp
      (.bex (D + 1) (PureDelta0.pair_mem 0 1 (l + 2))))).imp
    (.ball P ((pureDelta0_dom_subset 0 (b + 1)).imp
      ((pureDelta0_le_restrict (l + 1) 0 (q + 1) (b + 1)).imp
        (.bex (D + 1) ((PureDelta0.mem 0 (N + 2)).and (.bex (P + 2)
          ((pureDelta0_dom_subset 0 (b + 3)).and ((PureDelta0.pair_mem 0 2 (l + 3)).and
            (PureDelta0.pair_mem 0 1 (l + 3)))))))))))

/-- Genericity in terms of the sets which are met. -/
theorem genAt_restrict_iff (hb : b ∈ insert κ κ) (hq : q ∈ (full S).P) :
    GenAt S b N (restrict q b) ↔ ∀ D ∈ N, Meets S b N D q :=
  ⟨fun h ↦ h.2.2, fun h ↦ ⟨restrict_mem_P hb hq, dom_restrict_subset, h⟩⟩

/-- The bounded form of being local. -/
theorem pureDelta0_loc (P l a q N b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ q ∈ ρ P ∧ dom (ρ q) ⊆ ρ a ∧ (∀ x ∈ dom (ρ q), x ∈ ρ b ∨ x ∈ ρ N) ∧
    ∀ t ∈ ρ P, ZFSet.pair t (restrict (ρ q) (ρ b)) ∈ ρ l → dom t ⊆ ρ b →
      ∃ t' ∈ ρ P, ZFSet.pair t' t ∈ ρ l ∧ dom t' ⊆ ρ b ∧ ∃ p ∈ ρ N, p ∈ ρ P ∧ dom p ⊆ ρ a ∧
        ZFSet.pair t' (restrict p (ρ b)) ∈ ρ l ∧
        ((∀ w ∈ ρ P, ZFSet.pair w (ρ q) ∈ ρ l → ZFSet.pair (restrict w (ρ b)) t' ∈ ρ l →
          ZFSet.pair w p ∈ ρ l) ∧
        ∀ w ∈ ρ P, ZFSet.pair w p ∈ ρ l → ZFSet.pair (restrict w (ρ b)) t' ∈ ρ l →
          dom (ρ q) ⊆ dom w → ZFSet.pair w (ρ q) ∈ ρ l)) :=
  (PureDelta0.mem q P).and ((pureDelta0_dom_subset q a).and
    ((PureDelta0.ball_dom q ((PureDelta0.mem 0 (b + 1)).or (PureDelta0.mem 0 (N + 1)))).and
    (.ball P ((pureDelta0_le_restrict (l + 1) 0 (q + 1) (b + 1)).imp
      ((pureDelta0_dom_subset 0 (b + 1)).imp (.bex (P + 1) ((PureDelta0.pair_mem 0 1 (l + 2)).and
        ((pureDelta0_dom_subset 0 (b + 2)).and (.bex (N + 2) ((PureDelta0.mem 0 (P + 3)).and
          ((pureDelta0_dom_subset 0 (a + 3)).and
            ((pureDelta0_le_restrict (l + 3) 1 0 (b + 3)).and
              (pureDelta0_near (P + 3) (l + 3) (b + 3) 1 0 (q + 3))))))))))))))

/-- The bounded form of being local, for given sets. -/
theorem loc_iff : Loc S a q N b ↔
    q ∈ (full S).P ∧ dom q ⊆ a ∧ (∀ x ∈ dom q, x ∈ b ∨ x ∈ N) ∧
    ∀ t ∈ (full S).P, ZFSet.pair t (restrict q b) ∈ (full S).le → dom t ⊆ b →
      ∃ t' ∈ (full S).P, ZFSet.pair t' t ∈ (full S).le ∧ dom t' ⊆ b ∧ ∃ p ∈ N,
        p ∈ (full S).P ∧ dom p ⊆ a ∧ ZFSet.pair t' (restrict p b) ∈ (full S).le ∧
        ((∀ w ∈ (full S).P, ZFSet.pair w q ∈ (full S).le →
          ZFSet.pair (restrict w b) t' ∈ (full S).le → ZFSet.pair w p ∈ (full S).le) ∧
        ∀ w ∈ (full S).P, ZFSet.pair w p ∈ (full S).le →
          ZFSet.pair (restrict w b) t' ∈ (full S).le → dom q ⊆ dom w →
            ZFSet.pair w q ∈ (full S).le) := by
  constructor
  · rintro ⟨h₁, h₂, h₃, h⟩
    refine ⟨h₁, h₂, fun x hx ↦ ZFSet.mem_union.mp (h₃ hx), fun t _ ht htb ↦ ?_⟩
    obtain ⟨t', ht', htb', p, hp, hpP, hpa, hle, hn⟩ := h t ht htb
    exact ⟨t', ForcingPoset.Le.mem_left ht', ht', htb', p, hp, hpP, hpa, hle, near_iff.mp hn⟩
  · rintro ⟨h₁, h₂, h₃, h⟩
    refine ⟨h₁, h₂, fun x hx ↦ ZFSet.mem_union.mpr (h₃ x hx), fun t ht htb ↦ ?_⟩
    obtain ⟨t', -, ht', htb', p, hp, hpP, hpa, hle, hn⟩ :=
      h t (ForcingPoset.Le.mem_left ht) ht htb
    exact ⟨t', ht', htb', p, hp, hpP, hpa, hle, near_iff.mpr hn⟩

/-- Agreement of two restrictions is bounded. -/
theorem pureDelta0_restrict_eq (p q b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    restrict (ρ p) (ρ b) = restrict (ρ q) (ρ b)) := by
  have h (p q : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z ∈ ρ p, ∀ x y, z = ZFSet.pair x y →
      x ∈ ρ b → z ∈ ρ q) :=
    .ball p (.ball_pair 0 ((PureDelta0.mem 1 (b + 3)).imp (PureDelta0.mem 2 (q + 3))))
  refine ((h p q).and (h q p)).of_iff fun ρ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ZFSet.ext fun z ↦ ?_, fun he ↦ ?_⟩
  · rw [mem_restrict, mem_restrict]
    exact ⟨fun ⟨hz, x, hx, y, he⟩ ↦ ⟨h₁ z hz x y he hx, x, hx, y, he⟩,
      fun ⟨hz, x, hx, y, he⟩ ↦ ⟨h₂ z hz x y he hx, x, hx, y, he⟩⟩
  · constructor <;> rintro _ hz x y rfl hx
    · exact (pair_mem_restrict.mp (he ▸ pair_mem_restrict.mpr ⟨hz, hx⟩)).1
    · exact (pair_mem_restrict.mp (he.symm ▸ pair_mem_restrict.mpr ⟨hz, hx⟩)).1

/-- The states of the fusion. -/
@[expose] def State (S : CSIterSpec M κ) (T a q b N : ZFSet.{u}) : Prop :=
  N ∈ T ∧ b ∈ a ∧ b ∈ N ∧ Loc S a q N b ∧
    (∀ K ∈ T, K = N ∨ N ∈ K → GenAt S b K (restrict q b)) ∧ ∀ K ∈ T, K ∈ N → GenAt S a K q

/-- The relation between consecutive states, for the element `w` of the chain or of one of its
members. -/
@[expose] def Next (S : CSIterSpec M κ) (T a w q b N q' b' N' : ZFSet.{u}) : Prop :=
  (full S).Le q' q ∧ restrict q' b = restrict q b ∧ b ⊆ b' ∧ N ⊆ N' ∧ (w ∈ a → w ∈ b') ∧
    (w ∈ T → w ∈ N' ∨ w = N') ∧ (w ∈ N → Meets S a N w q')

/-- **Fusion.** If all states have continuations, then every state has a generic extension. -/
theorem exists_fusion (hT : IsChain M.carrier θ T) (ha : a ∈ insert κ κ)
    (hnext : ∀ q b N, State S T a q b N → ∀ w ∈ T ∪ ZFSet.sUnion T,
      ∃ q' b' N', State S T a q' b' N' ∧ Next S T a w q b N q' b' N')
    (h₀ : State S T a q b N) :
    ∃ r, (full S).Le r q ∧ restrict r b = restrict q b ∧ dom r ⊆ a ∧
      ∀ K ∈ T, GenAt S a K r := by
  have haM := csIter_mem_M S ha
  have haκ := stage_subset S ha
  have hUM := sUnion_mem hT.mem
  have hW : T ∪ ZFSet.sUnion T ∈ M.carrier := union_mem hT.mem hUM
  have hUc : IsCountableIn M.carrier (ZFSet.sUnion T) :=
    isCountableIn_sUnion_of_isCountableIn hT.mem hT.countable fun N hN ↦ (hT.model N hN).elem.2.1
  have hWc := isCountableIn_union hT.mem hUM hT.countable hUc
  have hbI {b} (hb : b ∈ a) : b ∈ insert κ κ := ZFSet.mem_insert_of_mem _ (haκ hb)
  -- the set of states
  let A := ZFSet.sep (fun x ↦ ∃ y N, x = ZFSet.pair y N ∧ ∃ q b, y = ZFSet.pair q b ∧
    State S T a q b N) (ZFSet.prod (ZFSet.prod (full S).P a) T)
  have hAm {q b N} : ZFSet.pair (ZFSet.pair q b) N ∈ A ↔ State S T a q b N := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, _, _, he, _, _, rfl, h⟩
      obtain ⟨he, h₁⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h₂, h₃⟩ := ZFSet.pair_inj.mp he
      rwa [h₁, h₂, h₃]
    · exact fun h ↦ ⟨⟨⟨h.2.2.2.1.1, h.2.1⟩, h.1⟩, _, _, rfl, _, _, rfl, h⟩
  have hAe {x} (hx : x ∈ A) : ∃ q b N, x = ZFSet.pair (ZFSet.pair q b) N ∧ State S T a q b N := by
    obtain ⟨-, _, N, rfl, q, b, rfl, h⟩ := ZFSet.mem_sep.mp hx
    exact ⟨q, b, N, rfl, h⟩
  have hAM : A ∈ M.carrier := by
    have hg (P l b' N' q' : ℕ) := PureDelta0.ball N' (pureDelta0_meets.{u} (P + 1) (l + 1) (b' + 1)
      (N' + 1) 0 (q' + 1))
    -- `b = 0`, `q = 1`, `N = 2`, `y = 3`, `x = 4`, `T = 5`, `a = 6`, `P = 7`, `le = 8`
    have hR := PureDelta0.bex_pair 0 (.bex_pair 1 ((PureDelta0.mem 2 5).and
      ((PureDelta0.mem 0 6).and ((PureDelta0.mem 0 2).and ((pureDelta0_loc.{u} 7 8 6 1 2 0).and
        ((PureDelta0.ball 5 (((PureDelta0.eq 0 3).or (PureDelta0.mem 3 0)).imp
          (hg 8 9 1 0 2))).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 3).imp (hg 8 9 7 0 2)))))))))
    refine sep_mem_of_definable ((hR.toDefinable1 (M := M.carrier) [T, a, (full S).P, (full S).le]
      (by simp [hT.mem, haM, (full S).P_mem, (full S).le_mem])).of_iff fun ρ _ ↦ ?_)
      (prod_mem (prod_mem (full S).P_mem haM) hT.mem)
    refine exists_congr fun y ↦ exists_congr fun N ↦ and_congr_right fun _ ↦
      exists_congr fun q ↦ exists_congr fun b ↦ and_congr_right fun _ ↦ ?_
    rw [State, loc_iff]
    refine and_congr_right fun _ ↦ and_congr_right fun (hb : b ∈ a) ↦ and_congr_right fun _ ↦
      and_congr_right fun hL ↦ and_congr ?_ ?_
    · exact forall₂_congr fun K _ ↦ imp_congr_right fun _ ↦
        (genAt_restrict_iff (hbI hb) hL.1).symm
    · have h := fun K ↦ genAt_restrict_iff (N := K) ha (show q ∈ (full S).P from hL.1)
      rw [restrict_self (spec_of (show q ∈ (full S).P from hL.1)).2.1
        (show dom q ⊆ a from hL.2.1)] at h
      exact forall₂_congr fun K _ ↦ imp_congr_right fun _ ↦ (h K).symm
  let R (w x y : ZFSet.{u}) := ∃ u N, x = ZFSet.pair u N ∧ ∃ q b, u = ZFSet.pair q b ∧
    ∃ u' N', y = ZFSet.pair u' N' ∧ ∃ q' b', u' = ZFSet.pair q' b' ∧ Next S T a w q b N q' b' N'
  have hRd : Definable3 M.carrier R := by
    -- `b' = 0`, `q' = 1`, `N' = 2`, `b = 4`, `q = 5`, `N = 6`, `w = 8`, `T = 11`, `a = 12`,
    -- `P = 13`, `le = 14`
    have hR := PureDelta0.bex_pair 1 (.bex_pair 1 (.bex_pair 6 (.bex_pair 1
      ((PureDelta0.pair_mem 1 5 14).and ((pureDelta0_restrict_eq.{u} 1 5 4).and
        ((PureDelta0.subset 4 0).and ((PureDelta0.subset 6 2).and
          (((PureDelta0.mem 8 12).imp (PureDelta0.mem 8 0)).and
          (((PureDelta0.mem 8 11).imp ((PureDelta0.mem 8 2).or (PureDelta0.eq 8 2))).and
            ((PureDelta0.mem 8 6).imp (pureDelta0_meets.{u} 13 14 12 6 8 1)))))))))))
    exact (hR.toDefinable3 (M := M.carrier) [T, a, (full S).P, (full S).le]
      (by simp [hT.mem, haM, (full S).P_mem, (full S).le_mem])).of_iff fun ρ _ ↦ Iff.rfl
  have hw₀ : N ∈ T ∪ ZFSet.sUnion T := ZFSet.mem_union.mpr (.inl h₀.1)
  obtain ⟨f, hf, hfA, x, v, hran, hxA, hx0, hxR, hv⟩ := TreePoset.exists_run hAM (hAm.mpr h₀) hW
    hWc hw₀ hRd fun w hw x hx ↦ by
      obtain ⟨q, b, N, rfl, h⟩ := hAe hx
      obtain ⟨q', b', N', h', hn⟩ := hnext q b N h w hw
      exact ⟨_, hAm.mpr h', _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, hn⟩
  choose Q B L hx hst using fun n ↦ hAe (hxA n)
  have hstep (n) : Next S T a (v n) (Q n) (B n) (L n) (Q (n + 1)) (B (n + 1)) (L (n + 1)) := by
    obtain ⟨u, N, h₁, q, b, h₂, u', N', h₃, q', b', h₄, h⟩ := hxR n
    rw [hx, h₂] at h₁
    rw [hx, h₄] at h₃
    obtain ⟨h₁, e₁⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨e₂, e₃⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨h₃, e₄⟩ := ZFSet.pair_inj.mp h₃
    obtain ⟨e₅, e₆⟩ := ZFSet.pair_inj.mp h₃
    rwa [e₁, e₂, e₃, e₄, e₅, e₆]
  obtain ⟨h0, hN0⟩ := ZFSet.pair_inj.mp ((hx 0).symm.trans hx0)
  obtain ⟨hQ0, hB0⟩ := ZFSet.pair_inj.mp h0
  have hLm {m n : ℕ} (h : m ≤ n) : L m ⊆ L n := by
    induction n, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ (hstep n).2.2.2.1 (ih h)
  have hLU (n) : L n ⊆ ZFSet.sUnion T := fun y hy ↦ ZFSet.mem_sUnion.mpr ⟨_, (hst n).1, hy⟩
  -- the set of stable initial segments
  have hranc : IsCountableIn M.carrier (ran f) := by
    refine isCountableIn_of_hasSurjectionIn (ran_mem hf) omega_mem ⟨f, hf, ⟨fun z hz ↦ ?_,
      hfA.2⟩, fun y hy ↦ ?_⟩ isCountableIn_omega
    · obtain ⟨n, hn, y, -, rfl⟩ := ZFSet.mem_prod.mp (hfA.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩
    · obtain ⟨n, h⟩ := mem_ran.mp hy
      exact ⟨n, (ZFSet.pair_mem_prod.mp (hfA.1 h)).1, h⟩
  have hd : Definable2 M.carrier (fun x r ↦ ∃ u N, x = ZFSet.pair u N ∧ ∃ q b,
      u = ZFSet.pair q b ∧ r = restrict q b) :=
    ((PureDelta0.bex_pair 0 (.bex_pair 1 (pureDelta0_isRestrict 5 1 0))).toDefinable2
      (M := M.carrier) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl
  have hrM (n) : restrict (Q n) (B n) ∈ M.carrier :=
    restrict_mem (spec_of (hst n).2.2.2.1.1).1 (M.model.trans haM (hst n).2.1)
  obtain ⟨R', hR', hRc, hRm⟩ := exists_countable_image hd (ran_mem hf) hranc fun y hy ↦ by
    obtain ⟨n, rfl⟩ := (hran y).mp hy
    refine ⟨_, ⟨hrM n, _, _, hx n, _, _, rfl, rfl⟩, ?_⟩
    rintro r ⟨-, u, N, h₁, q, b, rfl, rfl⟩
    obtain ⟨h₁, -⟩ := ZFSet.pair_inj.mp ((hx n).symm.trans h₁)
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h₁
    rw [h₁, h₂]
  have hRm' (y) : y ∈ R' ↔ ∃ n, y = restrict (Q n) (B n) := by
    rw [hRm]
    constructor
    · rintro ⟨-, x, hxr, u, N, h₁, q, b, rfl, rfl⟩
      obtain ⟨n, rfl⟩ := (hran x).mp hxr
      obtain ⟨h₁, -⟩ := ZFSet.pair_inj.mp ((hx n).symm.trans h₁)
      obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h₁
      exact ⟨n, by rw [h₁, h₂]⟩
    · rintro ⟨n, rfl⟩
      exact ⟨hrM n, x n, (hran _).mpr ⟨n, rfl⟩, _, _, hx n, _, _, rfl, rfl⟩
  obtain ⟨r, hrP, hrQ, hrB, hrd⟩ := exists_glue (S := S) hR' hRc hRm'
    (fun n ↦ hbI (hst n).2.1) (fun n ↦ (hstep n).2.2.1) (fun n ↦ (hstep n).1)
    (fun n ↦ (hstep n).2.1) fun n y hy ↦ by
      rcases ZFSet.mem_union.mp ((hst n).2.2.2.1.2.2.1 hy) with h | h
      · exact ⟨n, h⟩
      · obtain ⟨m, -, hm⟩ := hv y (ZFSet.mem_union.mpr (.inr (hLU n h))) 0
        exact ⟨m + 1, hm ▸ (hstep m).2.2.2.2.1 (hm.symm ▸ (hst n).2.2.2.1.2.1 hy)⟩
  have hra : dom r ⊆ a := fun y hy ↦ by
    obtain ⟨n, hn⟩ := hrd y hy
    exact (hst n).2.2.2.1.2.1 hn
  refine ⟨r, hQ0 ▸ hrQ 0, by rw [← hQ0, ← hB0, hrB 0], hra, fun K hK ↦ ?_⟩
  -- genericity for `K`
  have key (n) (h : K ∈ L n) : GenAt S a K r := ((hst n).2.2.2.2.2 K hK h).mono (hrQ n) hra
  obtain ⟨n, -, hn⟩ := hv K (ZFSet.mem_union.mpr (.inl hK)) 0
  rcases (hstep n).2.2.2.2.2.1 (hn.symm ▸ hK) with h | h
  · exact key (n + 1) (hn ▸ h)
  rw [hn] at h
  have hrr := restrict_self (spec_of hrP).2.1 hra
  rw [← hrr]
  refine (genAt_restrict_iff ha hrP).mpr fun D hD ↦ ?_
  have hDU : D ∈ ZFSet.sUnion T := ZFSet.mem_sUnion.mpr ⟨K, hK, hD⟩
  obtain ⟨m, hm, hvm⟩ := hv D (ZFSet.mem_union.mpr (.inr hDU)) (n + 1)
  rcases hT.total K hK (L m) (hst m).1 with h' | h' | h'
  · rw [Meets, hrr]
    exact (key m h').2.2 D hD
  · have := (hstep m).2.2.2.2.2.2 (by rw [hvm, ← h']; exact hD)
    rw [hvm, ← h'] at this
    intro h₁ h₂ y hy hya hyr
    exact this h₁ h₂ y hy hya (ForcingPoset.Le.trans hyr (restrict_le ha (hrQ (m + 1))))
  · exact (ZFSet.mem_irrefl _ (hLm hm.le (h ▸ h'))).elim

end TopologyByExample.Forcing.NoNewReals
