/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Bounding.Poset
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Layer028
import all TopologyByExample.Forcing.RandomSouslin.Bounding.Poset
import all TopologyByExample.Forcing.RandomSouslin.Unbounded
import all TopologyByExample.Forcing.RandomSouslin.Unrelated
import all TopologyByExample.Forcing.RandomSouslin.Cross

/-!
# Thinning families of finite sets of points

Let conditions of the poset of points with thresholds be indexed by the countable ordinals. An
unbounded subfamily has a fixed number of points and fixed thresholds; there are larger fixed
thresholds which are still exceeded, and each point is constant or tends to infinity.

If finitely many points tend to infinity, then for each bound there are far apart indices for which
all relations between the points have small measure.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory CanjarIteration

/-- The function `h` is constant on `J`, or its values tend to infinity along `J`. -/
@[expose] def SettledOn (M : Set ZFSet.{u}) [TransitiveModel M] (h J : ZFSet.{u}) : Prop :=
  (∃ c, ∀ ξ ∈ J, apply h ξ = c) ∨
    ∀ γ ∈ aleph1In M, ∃ δ ∈ aleph1In M, ∀ ξ ∈ J, δ ∈ ξ → γ ∈ apply h ξ

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E : ZFSet.{u}}

section Residual

/-- Below `p₀` a point is only related to larger points. -/
theorem IsForcedRelation.null_rel (h₀ : IsForcedRelation M P p₀ E) {b a : ZFSet.{u}}
    (h : b ∉ a) : m.μ.real (m.c p₀ ∩ m.event (Rel E b a)) = 0 := by
  by_contra hne
  obtain ⟨r, hr, hR, -⟩ := m.exists_le_half (h₀.regular _) h₀.mem_P
    (lt_of_le_of_ne measureReal_nonneg (Ne.symm hne))
  obtain ⟨G, hG, hrG⟩ := exists_generic M P hr.mem_left
  exact h ((h₀.souslin G hG (hG.upward hrG h₀.mem_P hr)).lt b a ⟨r, hrG, hR⟩)

/-- The residual measure decreases by at most the measures of the relations of the new points. -/
theorem res_le_add (A B : Finset ZFSet.{u}) (a : ZFSet.{u}) {t : ℝ} {k : ℕ} (hB : B.card ≤ k)
    (ht : 0 ≤ t) (h : ∀ b ∈ B, b ∈ A ∨ m.μ.real (m.c p₀ ∩ m.event (Rel E b a)) ≤ t) :
    res m p₀ E A a ≤ res m p₀ E B a + k * t := by
  classical
  let B' := B.filter fun b ↦ b ∉ A
  have h1 : m.μ.real (⋃ b ∈ B', m.c p₀ ∩ m.event (Rel E b a)) ≤ k * t := by
    refine (measureReal_biUnion_finset_le _ _).trans ((Finset.sum_le_card_nsmul _ _ t fun b hb ↦
      ?_).trans ?_)
    · obtain ⟨hb, hbA⟩ := Finset.mem_filter.mp hb
      exact (h b hb).resolve_left hbA
    · rw [nsmul_eq_mul]
      gcongr
      exact (Finset.card_filter_le _ _).trans hB
  refine (measureReal_mono (s₂ := (m.c p₀ \ ⋃ b ∈ B, m.event (Rel E b a)) ∪
    ⋃ b ∈ B', m.c p₀ ∩ m.event (Rel E b a)) (fun x hx ↦ ?_) (measure_ne_top _ _)).trans
      ((measureReal_union_le _ _).trans (add_le_add_right h1 _))
  by_cases hxB : x ∈ ⋃ b ∈ B, m.event (Rel E b a)
  · obtain ⟨b, hb, hxb⟩ := Set.mem_iUnion₂.mp hxB
    exact .inr (Set.mem_iUnion₂.mpr ⟨b, Finset.mem_filter.mpr ⟨hb, fun hbA ↦
      hx.2 (Set.mem_iUnion₂.mpr ⟨b, hbA, hxb⟩)⟩, hx.1, hxb⟩)
  · exact .inl ⟨hx.1, hxB⟩

/-- Points which are not smaller than `a` do not change the residual measure at `a`. -/
theorem IsForcedRelation.res_le (h₀ : IsForcedRelation M P p₀ E) {A B : Finset ZFSet.{u}}
    {a : ZFSet.{u}} (h : ∀ b ∈ B, b ∈ A ∨ b ∉ a) : res m p₀ E A a ≤ res m p₀ E B a := by
  have := res_le_add m A B a (p₀ := p₀) (E := E) le_rfl le_rfl fun b hb ↦
    (h b hb).imp_right fun h ↦ (h₀.null_rel m h).le
  simpa using this

/-- There is a fraction between the threshold and the residual proportion. -/
private theorem exists_fraction {c d : ℕ} {μ r : ℝ} (hμ : 0 < μ) (h : c * μ < d * r) :
    ∃ c' d' : ℕ, c * d' < c' * d ∧ c' * μ < d' * r := by
  have hd : (0 : ℝ) < d := by
    by_contra hd
    have : (d : ℝ) = 0 := le_antisymm (not_lt.mp hd) (Nat.cast_nonneg _)
    rw [this, zero_mul] at h
    exact absurd h (not_lt.mpr (by positivity))
  have h1 : (c : ℝ) / d < r / μ := by
    rw [div_lt_div_iff₀ hd hμ]
    linarith
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h1
  have hq0 : 0 ≤ q := by
    have : (0 : ℝ) ≤ q := (by positivity : (0 : ℝ) ≤ c / d).trans hq1.le
    exact_mod_cast this
  have hqd : (0 : ℝ) < q.den := by exact_mod_cast q.den_pos
  have hqn : (q.num.toNat : ℝ) = q * q.den := by
    have h2 : (q.num.toNat : ℤ) = q.num := Int.toNat_of_nonneg (Rat.num_nonneg.mpr hq0)
    have h3 : (q.num : ℝ) = q * q.den := by exact_mod_cast (Rat.mul_den_eq_num q).symm
    rw [← h3]
    exact_mod_cast h2
  refine ⟨q.num.toNat, q.den, ?_, ?_⟩
  · have : (c : ℝ) * q.den < q.num.toNat * d := by
      rw [div_lt_iff₀ hd] at hq1
      rw [hqn]
      nlinarith
    exact_mod_cast this
  · rw [lt_div_iff₀ hμ] at hq2
    rw [hqn]
    nlinarith

end Residual

private theorem apply_mem_func {A B F ξ : ZFSet.{u}} (hF : ZFSet.IsFunc A B F) (hξ : ξ ∈ A) :
    ZFSet.pair ξ (apply F ξ) ∈ F ∧ apply F ξ ∈ B := by
  have := pair_apply_mem (isFunction_of_isFunc hF) (by rwa [dom_eq_of_isFunc hF])
  exact ⟨this, (ZFSet.pair_mem_prod.mp (hF.1 this)).2⟩

/-- An unbounded subfamily of a family of conditions has a fixed number of points, fixed thresholds
with room above them, and points which are constant or tend to infinity. -/
theorem IsForcedRelation.exists_thin (h₀ : IsForcedRelation M P p₀ E) {A F J : ZFSet.{u}}
    (hA : ∀ s ∈ A, Adm m p₀ E s) (hF : F ∈ M.carrier)
    (hFf : ZFSet.IsFunc (aleph1In M.carrier) A F) (hJ : J ∈ M.carrier)
    (hJs : J ⊆ aleph1In M.carrier) (hJu : IsCofinalAleph1In M.carrier J) :
    ∃ (n : ℕ) (f : ℕ → ZFSet.{u}) (c d c' d' : ℕ → ℕ), ∃ K ∈ M.carrier, K ⊆ J ∧
      IsCofinalAleph1In M.carrier K ∧ (∀ i, f i ∈ M.carrier) ∧
      (∀ i, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) (f i)) ∧
      (∀ i < n, SettledOn M.carrier (f i) K) ∧ (∀ i < n, c i * d' i < c' i * d i) ∧
      ∀ ξ ∈ K, (∀ x, x ∈ ran (apply F ξ) ↔ ∃ i < n, x = ZFSet.pair (apply (f i) ξ)
        (ZFSet.pair (zfNat (c i)) (zfNat (d i)))) ∧ ∀ i < n,
          (c' i : ℝ) * m.μ.real (m.c p₀) < d' i * res m p₀ E (pts (apply F ξ)) (apply (f i) ξ) := by
  classical
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hww : ZFSet.prod ZFSet.omega ZFSet.omega ∈ M.carrier := prod_mem omega_mem omega_mem
  have hwwc : IsCountableIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega) :=
    isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega
  have hμ := m.pos p₀ h₀.mem_P
  have hnM (i : ℕ) : zfNat.{u} i ∈ M.carrier := trans omega_mem (zfNat_mem_omega i)
  have hadm (ξ : ZFSet.{u}) (hξ : ξ ∈ J) : Adm m p₀ E (apply F ξ) :=
    hA _ (apply_mem_func hFf (hJs hξ)).2
  have hfs (ξ : ZFSet.{u}) (hξ : ξ ∈ J) := ((adm_iff m h₀).mp (hadm ξ hξ)).1
  have hfsf (ξ : ZFSet.{u}) (hξ : ξ ∈ J) : IsFunction (apply F ξ) := by
    obtain ⟨_, -, h⟩ := mem_finSeqs.mp (hfs ξ hξ)
    exact isFunction_of_isFunc h
  -- the same length
  have hd1 : Definable2 M.carrier (fun ξ n ↦ dom (apply F ξ) = n) := by
    have : Definable2 M.carrier (fun x n ↦ dom x = n) := (pureDelta0_dom_eq 0 1).toDefinablePred
    exact this.app_term (termApply (.const hF) (.var 0)) (.var 1)
  obtain ⟨n, hn, hJ₁u⟩ := hJu.exists_fibre hJ hJs omega_mem isCountableIn_omega hd1 fun ξ hξ ↦ by
    obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp (hfs ξ hξ)
    exact ⟨n, hn, dom_eq_of_isFunc hf⟩
  have hnM' := trans (M := M.carrier) omega_mem hn
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  set J₁ := ZFSet.sep (fun ξ ↦ dom (apply F ξ) = zfNat n) J with hJ₁d
  have hJ₁ : J₁ ∈ M.carrier := sep_mem' hJ (hd1.app_term (.var 0) (.const hnM'))
  have hJ₁J : J₁ ⊆ J := ZFSet.sep_subset
  have hterm (ξ : ZFSet.{u}) (hξ : ξ ∈ J₁) (i : ℕ) (hi : i < n) : ∃ a ∈ W, ∃ c d : ℕ,
      ZFSet.pair (zfNat i) (ZFSet.pair a (ZFSet.pair (zfNat c) (zfNat d))) ∈ apply F ξ := by
    obtain ⟨hξJ, hdom⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨x, hx⟩ := mem_dom.mp (show zfNat i ∈ dom (apply F ξ) from
      hdom ▸ (zfNat_mem_zfNat_iff i n).mpr hi)
    obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp
      (mem_of_mem_ran_finSeqs (hfs ξ hξJ) (mem_ran.mpr ⟨_, hx⟩))
    obtain ⟨c, hc, d, hd, rfl⟩ := ZFSet.mem_prod.mp ht
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    exact ⟨a, ha, c, d, hx⟩
  -- the same thresholds, and room above them
  let Φ (ρ : ℕ → ZFSet.{u}) : Prop := ∀ i ∈ Finset.range n,
    (∃ a ∈ W, ZFSet.pair (zfNat i) (ZFSet.pair a (ρ (2 * i + 1))) ∈ apply F (ρ 0) ∧
      Exceeds m p₀ E (apply F (ρ 0)) a (ρ (2 * i + 2))) ∧
      FracLt M.carrier (ρ (2 * i + 1)) (ρ (2 * i + 2))
  have hΦ : DefinablePred M.carrier Φ := by
    refine definable_finset_all _ fun i _ ↦ definable_and (Term.bex (Q := fun a ρ ↦
      ZFSet.pair (zfNat i) (ZFSet.pair a (ρ (2 * i + 1))) ∈ apply F (ρ 0) ∧
        Exceeds m p₀ E (apply F (ρ 0)) a (ρ (2 * i + 2))) (.const hW) (definable_and ?_ ?_))
          (definable2_fracLt.app_term (.var _) (.var _))
    · exact Term.in_ (.pair (.const (hnM i)) (.pair (.var 0) (.var (2 * i + 1 + 1))))
        (termApply (.const hF) (.var 1))
    · exact (definable_exceeds m h₀.mem h₀.mem_P).app_term (termApply (.const hF) (.var 1)) (.var 0)
        (.var (2 * i + 2 + 1))
  obtain ⟨v, hv, hJ₂u, hJ₂⟩ := hJ₁u.exists_fibre_vector hww hwwc (2 * n) hΦ
    (fun ρ ρ' hρ h i hi ↦ by
      have hi' := Finset.mem_range.mp hi
      have := h i hi
      rwa [hρ 0 (by omega), hρ (2 * i + 1) (by omega), hρ (2 * i + 2) (by omega)] at this)
    hJ₁ (fun _ h ↦ hJs (hJ₁J h)) fun ξ hξ ↦ by
      have hξJ := hJ₁J hξ
      have hex (i : ℕ) : ∃ t t', t ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∧
          t' ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∧ (i < n →
            (∃ a ∈ W, ZFSet.pair (zfNat i) (ZFSet.pair a t) ∈ apply F ξ ∧
              Exceeds m p₀ E (apply F ξ) a t') ∧ FracLt M.carrier t t') := by
        by_cases hi : i < n
        · obtain ⟨a, ha, c, d, h⟩ := hterm ξ hξ i hi
          obtain ⟨-, h1⟩ := ((adm_iff m h₀).mp (hadm ξ hξJ)).2 a c d (mem_ran.mpr ⟨_, h⟩)
          obtain ⟨c', d', h2, h3⟩ := exists_fraction hμ h1
          exact ⟨ZFSet.pair (zfNat c) (zfNat d), ZFSet.pair (zfNat c') (zfNat d'),
            ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩,
            ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, fun _ ↦
              ⟨⟨a, ha, h, (exceeds_iff m h₀ (hfs ξ hξJ)).mpr h3⟩, fracLt_iff.mpr h2⟩⟩
        · have h0 : ZFSet.pair (zfNat.{u} 0) (zfNat 0) ∈ ZFSet.prod ZFSet.omega ZFSet.omega :=
            ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩
          exact ⟨_, _, h0, h0, fun h ↦ (hi h).elim⟩
      choose t t' ht ht' h using hex
      refine ⟨fun k ↦ if k % 2 = 0 then t (k / 2) else t' (k / 2), fun k ↦ ?_, fun i hi ↦ ?_⟩
      · by_cases hk : k % 2 = 0 <;> simp only [hk, ite_true, ite_false, ht, ht']
      · have h1 : envCons ξ (fun k ↦ if k % 2 = 0 then t (k / 2) else t' (k / 2)) (2 * i + 1) =
            t i := by
          simp [envCons_succ]
        have h2 : envCons ξ (fun k ↦ if k % 2 = 0 then t (k / 2) else t' (k / 2)) (2 * i + 2) =
            t' i := by
          have e1 : (2 * i + 1) % 2 = 1 := by omega
          have e2 : (2 * i + 1) / 2 = i := by omega
          simp [envCons_succ, e1, e2]
        rw [h1, h2]
        exact h i (Finset.mem_range.mp hi)
  set J₂ := ZFSet.sep (fun ξ ↦ Φ (envCons ξ v)) J₁
  have hJ₂J : J₂ ⊆ J₁ := ZFSet.sep_subset
  have hvn (k : ℕ) : ∃ c d : ℕ, v k = ZFSet.pair (zfNat c) (zfNat d) := by
    obtain ⟨c, hc, d, hd, h⟩ := ZFSet.mem_prod.mp (hv k)
    obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    exact ⟨c, d, h⟩
  choose cv dv hcd using hvn
  -- the points as functions of the index
  have hfex (i : ℕ) : ∃ f ∈ M.carrier, ZFSet.IsFunc W W f ∧ ∀ ξ ∈ W, ∀ b ∈ W,
      ZFSet.pair (zfNat i) (ZFSet.pair b (v (2 * i))) ∈ apply F ξ →
        IsFunction (apply F ξ) → apply f ξ = b := by
    have hvM := trans hww (hv (2 * i))
    obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable (M := M.carrier) hW hW
      (P := fun ξ a ↦ ∀ b ∈ W, ZFSet.pair (zfNat i) (ZFSet.pair b (v (2 * i))) ∈ apply F ξ →
        (∀ b' ∈ W, ZFSet.pair (zfNat i) (ZFSet.pair b' (v (2 * i))) ∈ apply F ξ → b' = b) →
          a = b) (by
        have ha : Term M.carrier (fun ρ ↦ apply F (ρ 1)) := termApply (.const hF) (.var 1)
        refine Term.ball (Q := fun b ρ ↦
          ZFSet.pair (zfNat i) (ZFSet.pair b (v (2 * i))) ∈ apply F (ρ 0) →
          (∀ b' ∈ W, ZFSet.pair (zfNat i) (ZFSet.pair b' (v (2 * i))) ∈ apply F (ρ 0) → b' = b) →
            ρ 1 = b) (.const hW) (definable_imp (Term.in_ (.pair (.const (hnM i))
              (.pair (.var 0) (.const hvM))) ha) (definable_imp (Term.ball (Q := fun b' ρ ↦
                ZFSet.pair (zfNat i) (ZFSet.pair b' (v (2 * i))) ∈ apply F (ρ 1) → b' = ρ 0)
                  (.const hW) (definable_imp (Term.in_ (.pair (.const (hnM i))
                    (.pair (.var 0) (.const hvM))) (ha.lift 1)) (Term.eq (.var 0) (.var 1))))
                      (Term.eq (.var 2) (.var 0))))) fun ξ hξ ↦ by
      by_cases h : ∃ b ∈ W, ZFSet.pair (zfNat i) (ZFSet.pair b (v (2 * i))) ∈ apply F ξ
      · obtain ⟨b, hb, h⟩ := h
        exact ⟨b, hb, fun b' hb' _ h' ↦ h' b hb h⟩
      · exact ⟨_, omega_mem_aleph1In, fun b hb h' ↦ (h ⟨b, hb, h'⟩).elim⟩
    exact ⟨f, hf, hff, fun ξ hξ b hb h' hi ↦ h ξ hξ b hb h' fun b' _ h'' ↦
      (ZFSet.pair_inj.mp (hi.2 _ _ _ h'' h')).1⟩
  choose f hfM hff hfa using hfex
  obtain ⟨K, hK, hKJ, hKu, hKs⟩ := hJ₂u.exists_settled_all hJ₂
    (fun _ h ↦ hJs (hJ₁J (hJ₂J h))) f hfM hff n
  have hKall (ξ : ZFSet.{u}) (hξ : ξ ∈ K) (i : ℕ) (hi : i < n) :
      ZFSet.pair (zfNat i) (ZFSet.pair (apply (f i) ξ) (v (2 * i))) ∈ apply F ξ ∧
        Exceeds m p₀ E (apply F ξ) (apply (f i) ξ) (v (2 * i + 1)) ∧
          FracLt M.carrier (v (2 * i)) (v (2 * i + 1)) := by
    obtain ⟨hξ₁, h⟩ := ZFSet.mem_sep.mp (hKJ hξ)
    obtain ⟨⟨a, ha, h1, h2⟩, h3⟩ := h i (Finset.mem_range.mpr hi)
    have he := hfa i ξ (hJs (hJ₁J hξ₁)) a ha h1 (hfsf ξ (hJ₁J hξ₁))
    exact ⟨he ▸ h1, he ▸ h2, h3⟩
  refine ⟨n, f, fun i ↦ cv (2 * i), fun i ↦ dv (2 * i), fun i ↦ cv (2 * i + 1),
    fun i ↦ dv (2 * i + 1), K, hK, fun _ h ↦ hJ₁J (hJ₂J (hKJ h)), hKu, hfM, hff, hKs,
      fun i hi ↦ ?_, fun ξ hξ ↦ ⟨fun x ↦ ?_, fun i hi ↦ ?_⟩⟩
  · obtain ⟨ξ, hξ, -⟩ := hKu _ omega_mem_aleph1In
    have := (hKall ξ hξ i hi).2.2
    rwa [hcd (2 * i), hcd (2 * i + 1), fracLt_iff] at this
  · have hξ₁ := hJ₂J (hKJ hξ)
    constructor
    · intro hx
      obtain ⟨k, hk⟩ := mem_ran.mp hx
      have hkn : k ∈ zfNat n := (ZFSet.mem_sep.mp hξ₁).2 ▸ mem_dom.mpr ⟨x, hk⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hkn hn)
      have hi := (zfNat_mem_zfNat_iff i n).mp hkn
      exact ⟨i, hi, hcd (2 * i) ▸ (hfsf ξ (hJ₁J hξ₁)).2 _ _ _ hk (hKall ξ hξ i hi).1⟩
    · rintro ⟨i, hi, rfl⟩
      exact mem_ran.mpr ⟨_, hcd (2 * i) ▸ (hKall ξ hξ i hi).1⟩
  · have := (hKall ξ hξ i hi).2.1
    rwa [hcd (2 * i + 1), exceeds_iff m h₀ (hfs ξ (hJ₁J (hJ₂J (hKJ hξ))))] at this

/-- If finitely many points tend to infinity, then for some index `ξ` and arbitrarily large `η` all
relations between the points of `ξ` and the points of `η` have small measure. -/
theorem IsForcedRelation.exists_far (h₀ : IsForcedRelation M P p₀ E) (hP : HasCCC M.carrier P)
    {J : ZFSet.{u}} (hJ : J ∈ M.carrier) (hJs : J ⊆ aleph1In M.carrier)
    (hJu : IsCofinalAleph1In M.carrier J) {f : ℕ → ZFSet.{u}} (hfM : ∀ i, f i ∈ M.carrier)
    (hff : ∀ i, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) (f i)) (I : Finset ℕ)
    (hI : ∀ i ∈ I, ∀ γ ∈ aleph1In M.carrier, ∃ δ ∈ aleph1In M.carrier,
      ∀ ξ ∈ J, δ ∈ ξ → γ ∈ apply (f i) ξ) (R : ℕ) :
    ∃ ξ ∈ J, ∀ δ ∈ aleph1In M.carrier, ∃ η ∈ J, δ ∈ η ∧ ∀ i ∈ I, ∀ j ∈ I, ∀ r, P.Le r p₀ →
      Rel E (apply (f i) ξ) (apply (f j) η) r → R * m.μ.real (m.c r) < m.μ.real (m.c p₀) := by
  classical
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  by_contra hno
  push Not at hno
  have hfar (ξ : ZFSet.{u}) (hξ : ξ ∈ J) : ∃ δ ∈ W, ∀ η ∈ J, δ ∈ η → ∃ i ∈ I ×ˢ I,
      Part m E (f i.1) (f i.2) R p₀ ξ η := by
    obtain ⟨δ, hδ, h⟩ := hno ξ hξ
    refine ⟨δ, hδ, fun η hη hδη ↦ ?_⟩
    obtain ⟨i, hi, j, hj, r, hr, hR, hm⟩ := h η hη hδη
    exact ⟨(i, j), Finset.mk_mem_product hi hj, r, hr.mem_left, hr,
      (cr_iff (hff i) (hff j) (hJs hξ) (hJs hη)).mpr hR, h₀.mem_P, hr.mem_left,
      by rwa [Nat.cast_one, one_mul]⟩
  obtain ⟨U, hU, hJU⟩ := exists_isUniformUltrafilterIn hJu hJ hJs
  let K (i : ℕ × ℕ) := ZFSet.sep (fun ξ ↦ Most m E (f i.1) (f i.2) U R p₀ ξ) J
  have hK (i : ℕ × ℕ) : K i ∈ M.carrier := sep_mem_of_definable
    ((definable2_most m h₀.mem (hfM i.1) (hfM i.2) hU.mem R).spec
      (trans P.P_mem h₀.mem_P) |>.of_iff fun _ _ ↦ Iff.rfl) hJ
  obtain ⟨i, hi, hKu⟩ := hJu.exists_of_finite hJs (I ×ˢ I) K fun ξ hξ ↦ by
    by_contra hnone
    push Not at hnone
    let N (i : ℕ × ℕ) := ZFSet.sep (fun η ↦ ¬ Part m E (f i.1) (f i.2) R p₀ ξ η) W
    have hN (i : ℕ × ℕ) (hi : i ∈ I ×ˢ I) : N i ∈ U := by
      have hd : Definable1 M.carrier (fun η ↦ Part m E (f i.1) (f i.2) R p₀ ξ η) :=
        (((definable3_part m h₀.mem (hfM i.1) (hfM i.2) R).spec
          (trans P.P_mem h₀.mem_P)).spec (trans hJ hξ)).of_iff fun _ _ ↦ Iff.rfl
      refine (hU.ultra (N i) (sep_mem_of_definable (hd.not.of_iff fun _ _ ↦ Iff.rfl) hW)
        ZFSet.sep_subset).resolve_right fun h ↦ hnone i hi (ZFSet.mem_sep.mpr
          ⟨hξ, _, h, fun η hη ↦ ?_⟩)
      obtain ⟨hη, hη'⟩ := ZFSet.mem_sdiff.mp hη
      by_contra hp
      exact hη' (ZFSet.mem_sep.mpr ⟨hη, hp⟩)
    obtain ⟨δ, hδ, h⟩ := hfar ξ hξ
    obtain ⟨η, -, hδη, hηF⟩ := hU.exists_common (insert J ((I ×ˢ I).image N)) id (fun A hA ↦ by
      rcases Finset.mem_insert.mp hA with rfl | hA
      · exact hJU
      · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hA
        exact hN i hi) hδ
    obtain ⟨i, hi, h⟩ := h η (hηF J (Finset.mem_insert_self _ _)) hδη
    exact (ZFSet.mem_sep.mp (show η ∈ N i from
      hηF _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem N hi)))).2 h
  have hKJ : K i ⊆ J := ZFSet.sep_subset
  refine h₀.false_of_large m hP (hfM i.1) (hff i.1) (hfM i.2) (hff i.2) hU (hK i)
    (fun _ h ↦ hJs (hKJ h)) hKu (fun γ hγ ↦ ?_) R fun ξ hξ ↦ ?_
  · obtain ⟨δ, hδ, h⟩ := hI i.1 (Finset.mem_product.mp hi).1 γ hγ
    exact ⟨δ, hδ, fun ξ hξ ↦ h ξ (hKJ hξ)⟩
  · obtain ⟨hξJ, V, hV, h⟩ := ZFSet.mem_sep.mp hξ
    refine ⟨V, hV, fun η hη ↦ ?_⟩
    obtain ⟨r, -, hr, hc, -, -, hm⟩ := h η hη
    exact ⟨r, hr, (cr_iff (hff i.1) (hff i.2) (hJs hξJ) (hU.subset V hV hη)).mp hc,
      by rwa [Nat.cast_one, one_mul] at hm⟩

end TopologyByExample.Forcing
