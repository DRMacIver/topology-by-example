/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.HereditaryRandom.Free
import all TopologyByExample.Forcing.RandomSouslin.Unbounded
import all TopologyByExample.Forcing.RandomSouslin.Cross
import all TopologyByExample.Forcing.RandomSouslin.Unrelated

/-!
# Pairs of points whose relation has large measure

Let `p₀` force a relation on `ω₁`. If the finite sequences of points which are probably unrelated,
below `p₀`, do not satisfy the countable chain condition, then there are functions `f` and `g` from
`ω₁` to `ω₁` in the model, an unbounded set and a uniform ultrafilter of the model, such that for
all `ξ` in the unbounded set and almost all `η` a fixed proportion of `p₀` forces that `f ξ` is
related to `g η`.

The proof is that of `isCountableIn_of_acceptable` for Souslin relations, without its last step.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E : ZFSet.{u}}

/-- For all `ξ` in the unbounded set `J` and almost all `η`, for the ultrafilter `U`, a proportion
`1 / R` of `p₀` forces that `f ξ` is related to `g η`, and the functions tend to infinity. -/
structure IsHeavy (p₀ E f g U J : ZFSet.{u}) (R : ℕ) : Prop where
  /-- The first function belongs to the model. -/
  f_mem : f ∈ M.carrier
  /-- The first function maps countable ordinals to countable ordinals. -/
  f_func : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) f
  /-- The second function belongs to the model. -/
  g_mem : g ∈ M.carrier
  /-- The second function maps countable ordinals to countable ordinals. -/
  g_func : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) g
  /-- The set `U` is a uniform ultrafilter of the model. -/
  ultra : IsUniformUltrafilterIn M.carrier U
  /-- The unbounded set belongs to the model. -/
  J_mem : J ∈ M.carrier
  /-- It is a set of countable ordinals. -/
  J_subset : J ⊆ aleph1In M.carrier
  /-- It is unbounded. -/
  J_unbounded : IsCofinalAleph1In M.carrier J
  /-- The first function tends to infinity on `J`. -/
  f_tendsto : ∀ γ ∈ aleph1In M.carrier, ∃ δ ∈ aleph1In M.carrier, ∀ ξ ∈ J, δ ∈ ξ → γ ∈ apply f ξ
  /-- The second function tends to infinity on a member of the ultrafilter. -/
  g_tendsto : ∃ V ∈ U, ∀ γ ∈ aleph1In M.carrier, ∃ δ ∈ aleph1In M.carrier, ∀ ξ ∈ V,
    δ ∈ ξ → γ ∈ apply g ξ
  /-- The relation of the values has measure bounded below. -/
  heavy : ∀ ξ ∈ J, ∃ V ∈ U, ∀ η ∈ V, ∃ r, P.Le r p₀ ∧
    ZFSet.pair r (ZFSet.pair (apply f ξ) (apply g η)) ∈ E ∧
      m.μ.real (m.c p₀) ≤ R * m.μ.real (m.c r)

/-- If two acceptable sequences have no acceptable common extension, and the terms of the second
which are not terms of the first exceed all terms of the first, then the relation of two terms has
large measure. -/
private theorem exists_large (h₀ : IsRelationName M P p₀ E) {s t : ZFSet.{u}} {k n : ℕ}
    (hs : s ∈ finSeqs (aleph1In M.carrier)) (ht : t ∈ finSeqs (aleph1In M.carrier))
    (hsk : Slack m p₀ E s (zfNat k)) (htk : Slack m p₀ E t (zfNat k)) (x : ℕ → ZFSet.{u})
    (hx : ∀ a, a ∈ ran s ↔ ∃ i < n, a = x i)
    (hlt : ∀ a ∈ ran t, a ∉ ran s → ∀ b ∈ ran s, b ∈ a)
    (hno : ∀ v, Acceptable m p₀ E v → ran s ⊆ ran v → ¬ ran t ⊆ ran v) :
    ∃ a ∈ ran t, a ∉ ran s ∧ ∃ i < n, x i ∉ ran t ∧ ∃ r, P.Le r p₀ ∧
      ZFSet.pair r (ZFSet.pair (x i) a) ∈ E ∧
        m.μ.real (m.c p₀) ≤ (4 * k * (n + 1) : ℕ) * m.μ.real (m.c r) := by
  classical
  have hp₀ := h₀.mem_P
  have hμ := m.pos p₀ hp₀
  rw [slack_iff m hp₀] at hsk htk
  have hsW : ∀ a ∈ ran s, a ∈ aleph1In M.carrier := fun a ha ↦ by
    obtain ⟨_, -, hf⟩ := mem_finSeqs.mp hs
    obtain ⟨i, hi⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hf.1 hi)).2
  have htW : ∀ a ∈ ran t, a ∈ aleph1In M.carrier := fun a ha ↦ by
    obtain ⟨_, -, hf⟩ := mem_finSeqs.mp ht
    obtain ⟨i, hi⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hf.1 hi)).2
  have hsf := finite_ran_of_mem_finSeqs hs
  have htf := finite_ran_of_mem_finSeqs ht
  obtain ⟨v, hv, hvr⟩ := exists_finSeq_ran (hsf.toFinset ∪ htf.toFinset)
    (A := aleph1In M.carrier) (by
      intro a ha
      rcases Finset.mem_union.mp ha with h | h
      · exact hsW a (by simpa using h)
      · exact htW a (by simpa using h))
  have hvr' (a : ZFSet.{u}) : a ∈ ran v ↔ a ∈ ran s ∨ a ∈ ran t := by simp [hvr]
  have hbad : ∃ a ∈ ran v, ∀ p, P.Le p p₀ → m.μ.real (m.c p₀) < 2 * m.μ.real (m.c p) →
      ∃ a' ∈ ran v, a' ∈ a ∧ ¬ Perp P (fun q ↦ ZFSet.pair q (ZFSet.pair a' a) ∈ E) p := by
    by_contra h
    push Not at h
    exact hno v (acceptable_of_lt m hp₀ hv h) (fun a h ↦ (hvr' a).mpr (.inl h))
      fun a h ↦ (hvr' a).mpr (.inr h)
  obtain ⟨a, hav, hbad⟩ := hbad
  have hk {p : ZFSet.{u}} (hp : P.Le p p₀)
      (h : (k + 1) * m.μ.real (m.c p₀) ≤ 2 * k * m.μ.real (m.c p)) :
      0 < (k : ℝ) ∧ m.μ.real (m.c p₀) < 2 * m.μ.real (m.c p) := by
    have h1 := m.pos p hp.mem_left
    have h2 : (0 : ℝ) ≤ k := Nat.cast_nonneg _
    constructor
    · by_contra hk
      have : (k : ℝ) = 0 := le_antisymm (not_lt.mp hk) h2
      rw [this] at h
      nlinarith
    · by_contra hlt
      push Not at hlt
      nlinarith
  by_cases has : a ∈ ran s
  · -- a term of the first sequence has only terms of the first sequence below it
    obtain ⟨p, hp, hm, h⟩ := hsk a has
    obtain ⟨a', ha', haa, hn⟩ := hbad p hp (hk hp hm).2
    refine (hn (h a' ?_ haa)).elim
    by_contra h'
    exact ZFSet.mem_asymm haa (hlt a' (((hvr' a').mp ha').resolve_left h') h' a has)
  have hat := ((hvr' a).mp hav).resolve_left has
  obtain ⟨p, hp, hm, h⟩ := htk a hat
  obtain ⟨hk0, -⟩ := hk hp hm
  let S (i : ℕ) (q : ZFSet.{u}) : Prop := ZFSet.pair q (ZFSet.pair (x i) a) ∈ E
  have hS (i : ℕ) : IsRegularSet P (S i) := h₀.regular _
  let I := (Finset.range n).filter fun i ↦ x i ∉ ran t
  have hsmall : m.μ.real (m.c p \ ⋃ i ∈ I, m.event (S i)) ≤ m.μ.real (m.c p₀) / 2 := by
    by_contra hbig
    push Not at hbig
    obtain ⟨p', hp', hperp, hm'⟩ := m.exists_le_perp hS I hp.mem_left (by positivity) hbig
    obtain ⟨a', ha', haa, hn⟩ := hbad p' (hp'.trans hp) (by linarith)
    by_cases hat' : a' ∈ ran t
    · exact hn ((h₀.regular _).perp.down _ _ hp' (h a' hat' haa))
    · obtain ⟨i, hi, rfl⟩ := (hx a').mp (((hvr' a').mp ha').resolve_right hat')
      exact hn (hperp i (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hi, hat'⟩))
  have hn0 : (0 : ℝ) < n + 1 := by positivity
  have hex : ∃ i ∈ I, m.μ.real (m.c p₀) / (2 * k * (n + 1)) <
      m.μ.real (m.c p ∩ m.event (S i)) := by
    by_contra hno
    push Not at hno
    have h1 : m.μ.real (m.c p) ≤ m.μ.real (m.c p \ ⋃ i ∈ I, m.event (S i)) +
        ∑ i ∈ I, m.μ.real (m.c p ∩ m.event (S i)) := by
      refine (measureReal_mono (fun x hx ↦ ?_) (measure_ne_top _ _)).trans
        ((measureReal_union_le _ (⋃ i ∈ I, m.c p ∩ m.event (S i))).trans
          (add_le_add_right (measureReal_biUnion_finset_le _ _) _))
      by_cases hxi : x ∈ ⋃ i ∈ I, m.event (S i)
      · obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.mp hxi
        exact .inr (Set.mem_iUnion₂.mpr ⟨i, hi, hx, hxi⟩)
      · exact .inl ⟨hx, hxi⟩
    have h2 : ∑ i ∈ I, m.μ.real (m.c p ∩ m.event (S i)) ≤
        n * (m.μ.real (m.c p₀) / (2 * k * (n + 1))) := by
      refine (Finset.sum_le_card_nsmul _ _ _ hno).trans ?_
      rw [nsmul_eq_mul]
      gcongr
      exact (Finset.card_filter_le _ _).trans (Finset.card_range n).le
    have h3 : n * (m.μ.real (m.c p₀) / (2 * k * (n + 1))) < m.μ.real (m.c p₀) / (2 * k) := by
      rw [← mul_div_assoc, div_lt_div_iff₀ (by positivity) (by positivity)]
      nlinarith [mul_pos hk0 hμ]
    have h4 : m.μ.real (m.c p₀) / 2 + m.μ.real (m.c p₀) / (2 * k) ≤ m.μ.real (m.c p) := by
      rw [div_add_div _ _ (by norm_num) (by positivity), div_le_iff₀ (by positivity)]
      nlinarith
    linarith
  obtain ⟨i, hi, hlarge⟩ := hex
  obtain ⟨hi, hit⟩ := Finset.mem_filter.mp hi
  obtain ⟨r, hrp, hr, hrm⟩ := m.exists_le_half (hS i) hp.mem_left (lt_trans (by positivity) hlarge)
  refine ⟨a, hat, has, i, Finset.mem_range.mp hi, hit, r, hrp.trans hp, hr, ?_⟩
  have h5 : m.μ.real (m.c p₀) / (2 * k * (n + 1)) < 2 * m.μ.real (m.c r) := by linarith
  rw [div_lt_iff₀ (by positivity)] at h5
  push_cast
  linarith

/-- **Heavy pairs.** If the acceptable sequences do not satisfy the countable chain condition, there
are functions whose values are related with measure bounded below. -/
theorem IsRelationName.exists_isHeavy (h₀ : IsRelationName M P p₀ E)
    (hC : ¬ AcceptableCCC m p₀ E) : ∃ f g U J R, IsHeavy m p₀ E f g U J R := by
  classical
  simp only [AcceptableCCC, not_forall] at hC
  obtain ⟨A, hA, hAa, hno, hunc⟩ := hC
  obtain ⟨F, hF, hFf, hFi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hunc
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hAs : A ⊆ finSeqs W := fun s hs ↦ (hAa s hs).1
  have hFn := isFunction_of_isFunc hFf
  have hval (ξ : ZFSet.{u}) (hξ : ξ ∈ W) : ZFSet.pair ξ (apply F ξ) ∈ F ∧ apply F ξ ∈ A := by
    have := pair_apply_mem hFn (by rwa [dom_eq_of_isFunc hFf])
    exact ⟨this, (ZFSet.pair_mem_prod.mp (hFf.1 this)).2⟩
  -- the same length and the same excess
  have hcount : IsCountableIn M.carrier ZFSet.omega := isCountableIn_omega
  have hd1 : Definable2 M.carrier (fun ξ n ↦ ∃ t ∈ A, ZFSet.pair ξ t ∈ F ∧ dom t = n) :=
    (DefinablePred.bex_const trans hA
      ((Delta0Pred.pair_mem_const trans nonempty hF 1 0).toDefinable.and
      (pureDelta0_dom_eq 0 2).toDefinablePred)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨n, hn, hJ₁⟩ := isCofinalAleph1In_aleph1In.exists_fibre hW (fun _ h ↦ h) omega_mem hcount
    hd1 fun ξ hξ ↦ by
      obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp (hAs (hval ξ hξ).2)
      exact ⟨n, hn, _, (hval ξ hξ).2, (hval ξ hξ).1, dom_eq_of_isFunc hf⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hnM := trans (M := M.carrier) omega_mem hn
  set J₁ := ZFSet.sep (fun ξ ↦ ∃ t ∈ A, ZFSet.pair ξ t ∈ F ∧ dom t = zfNat n) W with hJ₁d
  have hJ₁M : J₁ ∈ M.carrier := sep_mem_of_definable
    ((DefinablePred.reindex hd1 (fun | 0 => 1 | _ => 0)).spec hnM |>.of_iff fun _ _ ↦ Iff.rfl) hW
  have hd2 : Definable2 M.carrier (fun ξ k ↦ ∃ t ∈ A, ZFSet.pair ξ t ∈ F ∧ Slack m p₀ E t k) :=
    (DefinablePred.bex_const trans hA
      ((Delta0Pred.pair_mem_const trans nonempty hF 1 0).toDefinable.and
      ((definable2_slack m h₀.mem h₀.mem_P).reindex (fun | 0 => 0 | _ => 2)))).of_iff
        fun _ _ ↦ Iff.rfl
  obtain ⟨k, hk, hJ₂⟩ := hJ₁.exists_fibre hJ₁M ZFSet.sep_subset omega_mem hcount hd2 fun ξ hξ ↦ by
    obtain ⟨h1, h2⟩ := hval ξ (ZFSet.sep_subset hξ)
    obtain ⟨-, k, hk, h⟩ := hAa _ h2
    exact ⟨k, hk, _, h2, h1, h⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  have hkM := trans (M := M.carrier) omega_mem hk
  set J₂ := ZFSet.sep (fun ξ ↦ ∃ t ∈ A, ZFSet.pair ξ t ∈ F ∧ Slack m p₀ E t (zfNat k)) J₁ with hJ₂d
  have hJ₂M : J₂ ∈ M.carrier := sep_mem_of_definable
    ((DefinablePred.reindex hd2 (fun | 0 => 1 | _ => 0)).spec hkM |>.of_iff fun _ _ ↦ Iff.rfl) hJ₁M
  have hJ₂s : J₂ ⊆ W := fun _ h ↦ ZFSet.sep_subset (ZFSet.sep_subset h)
  -- each term is constant or tends to infinity
  choose f hfM hff hfa using fun i ↦ exists_terms hA hAs hF hFf i
  obtain ⟨J, hJ, hJJ, hJu, hJset⟩ := hJ₂.exists_settled_all hJ₂M hJ₂s f hfM hff n
  have hJs : J ⊆ W := fun _ h ↦ hJ₂s (hJJ h)
  have hslack (ξ : ZFSet.{u}) (hξ : ξ ∈ J) : Slack m p₀ E (apply F ξ) (zfNat k) := by
    obtain ⟨-, t, -, h, ht⟩ := ZFSet.mem_sep.mp (hJJ hξ)
    exact (apply_eq_of_mem hFn h).symm ▸ ht
  have hran (ξ : ZFSet.{u}) (hξ : ξ ∈ J) (a : ZFSet.{u}) :
      a ∈ ran (apply F ξ) ↔ ∃ i < n, a = apply (f i) ξ := by
    obtain ⟨-, t, -, h, ht⟩ := ZFSet.mem_sep.mp (ZFSet.sep_subset (hJJ hξ))
    have hd : dom (apply F ξ) = zfNat n := (apply_eq_of_mem hFn h).symm ▸ ht
    obtain ⟨_, hl, hf⟩ := mem_finSeqs.mp (hAs (hval ξ (hJs hξ)).2)
    rw [mem_ran]
    constructor
    · rintro ⟨i, hi⟩
      have hid : i ∈ zfNat n := hd ▸ mem_dom.mpr ⟨a, hi⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hid hn)
      exact ⟨i, (zfNat_mem_zfNat_iff i n).mp hid, (hfa i ξ (hJs hξ) a hi).symm⟩
    · rintro ⟨i, hi, rfl⟩
      obtain ⟨a, ha⟩ := mem_dom.mp (hd ▸ (zfNat_mem_zfNat_iff i n).mpr hi :
        zfNat i ∈ dom (apply F ξ))
      exact ⟨zfNat i, (hfa i ξ (hJs hξ) a ha).symm ▸ ha⟩
  let I := (Finset.range n).filter fun i ↦ ∀ γ ∈ W, ∃ δ ∈ W, ∀ ξ ∈ J, δ ∈ ξ → γ ∈ apply (f i) ξ
  have hconst (i : ℕ) (hi : i < n) (hiI : i ∉ I) : ∀ ξ ∈ J, ∀ η ∈ J,
      apply (f i) ξ = apply (f i) η := by
    obtain ⟨c, h⟩ := (hJset i hi).resolve_right fun h ↦
      hiI (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hi, h⟩)
    exact fun ξ hξ η hη ↦ (h ξ hξ).trans (h η hη).symm
  obtain ⟨U, hU, hJU⟩ := exists_isUniformUltrafilterIn hJu hJ hJs
  let R := 4 * k * (n + 1)
  -- far apart sequences give a relation of large measure
  have hfar (ξ : ZFSet.{u}) (hξ : ξ ∈ J) : ∃ δ ∈ W, ∀ η ∈ J, δ ∈ η → ∃ i ∈ I ×ˢ I,
      Part m E (f i.1) (f i.2) R p₀ ξ η := by
    have hfW (i : ℕ) : apply (f i) ξ ∈ W := (ZFSet.pair_mem_prod.mp ((hff i).1
      (pair_apply_mem (isFunction_of_isFunc (hff i))
        ((dom_eq_of_isFunc (hff i)).symm ▸ hJs hξ)))).2
    have hb (i : ℕ × ℕ) : ∃ δ ∈ W, i.2 ∈ I → ∀ η ∈ J, δ ∈ η →
        apply (f i.1) ξ ∈ apply (f i.2) η := by
      by_cases hi : i.2 ∈ I
      · obtain ⟨δ, hδ, h⟩ := (Finset.mem_filter.mp hi).2 _ (hfW i.1)
        exact ⟨δ, hδ, fun _ ↦ h⟩
      · exact ⟨_, omega_mem_aleph1In, fun h ↦ (hi h).elim⟩
    choose d hdW hd using hb
    obtain ⟨δ, hδ, hb⟩ := exists_bound_finset (M := M.carrier)
      (insert ξ ((Finset.range n ×ˢ Finset.range n).image d)) id (by
        intro x hx
        rcases Finset.mem_insert.mp hx with rfl | hx
        · exact hJs hξ
        · obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
          exact hdW i)
    refine ⟨δ, hδ, fun η hη hδη ↦ ?_⟩
    have hb := hb η (hJs hη) hδη
    have hξη : ξ ∈ η := hb ξ (Finset.mem_insert_self _ _)
    have hd' (i j : ℕ) (hi : i < n) (hj : j ∈ I) : apply (f i) ξ ∈ apply (f j) η :=
      hd (i, j) hj η hη (hb _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem d
        (Finset.mk_mem_product (Finset.mem_range.mpr hi) (Finset.mem_filter.mp hj).1))))
    have h1 := hval ξ (hJs hξ)
    have h2 := hval η (hJs hη)
    have hne : apply F ξ ≠ apply F η := fun he ↦ by
      have := hFi ξ (hJs hξ) η (hJs hη) _ h1.2 h1.1 (he ▸ h2.1)
      exact ZFSet.mem_irrefl _ (this ▸ hξη)
    have hnotin (a : ZFSet.{u}) (ha : a ∉ ran (apply F ξ)) (j : ℕ) (hj : j < n)
        (he : a = apply (f j) η) : j ∈ I := by
      by_contra hjI
      exact ha ((hran ξ hξ a).mpr ⟨j, hj, he.trans (hconst j hj hjI η hη ξ hξ)⟩)
    obtain ⟨a, ha, has, i, hi, hit, r, hr, hrE, hrm⟩ := exists_large m h₀ (n := n) (hAs h1.2)
      (hAs h2.2) (hslack ξ hξ) (hslack η hη) (fun i ↦ apply (f i) ξ) (hran ξ hξ)
      (fun a ha has b hb ↦ by
        obtain ⟨j, hj, he⟩ := (hran η hη a).mp ha
        obtain ⟨i, hi, rfl⟩ := (hran ξ hξ b).mp hb
        exact he ▸ hd' i j hi (hnotin a has j hj he))
      (hno _ h1.2 _ h2.2 hne)
    obtain ⟨j, hj, rfl⟩ := (hran η hη a).mp ha
    have hiI : i ∈ I := by
      by_contra hiI
      exact hit ((hran η hη _).mpr ⟨i, hi, hconst i hi hiI ξ hξ η hη⟩)
    exact ⟨(i, j), Finset.mk_mem_product hiI (hnotin _ has j hj rfl), r, hr.mem_left, hr,
      (cr_iff (hff i) (hff j) (hJs hξ) (hJs hη)).mpr hrE, h₀.mem_P, hr.mem_left,
      by rwa [Nat.cast_one, one_mul]⟩
  -- one pair of terms works for unboundedly many `ξ` and almost all `η`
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
  have hiI := (Finset.mem_product.mp hi).1
  refine ⟨f i.1, f i.2, U, K i, R, ⟨hfM i.1, hff i.1, hfM i.2, hff i.2, hU, hK i,
    fun _ h ↦ hJs (hKJ h), hKu, fun γ hγ ↦ ?_, ⟨J, hJU, (Finset.mem_filter.mp
      (Finset.mem_product.mp hi).2).2⟩, fun ξ hξ ↦ ?_⟩⟩
  · obtain ⟨δ, hδ, h⟩ := (Finset.mem_filter.mp hiI).2 γ hγ
    exact ⟨δ, hδ, fun ξ hξ ↦ h ξ (hKJ hξ)⟩
  · obtain ⟨hξJ, V, hV, h⟩ := ZFSet.mem_sep.mp hξ
    refine ⟨V, hV, fun η hη ↦ ?_⟩
    obtain ⟨r, -, hr, hc, -, -, hm⟩ := h η hη
    exact ⟨r, hr, (cr_iff (hff i.1) (hff i.2) (hJs hξJ) (hU.subset V hV hη)).mp hc,
      by rwa [Nat.cast_one, one_mul] at hm⟩

end TopologyByExample.Forcing
