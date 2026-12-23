/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Bounding.Thin
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Keep
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.RandomSouslin.Bounding.Poset

/-!
# The poset of points with thresholds

The finite sequences of points with thresholds, ordered by inclusion of ranges, form a ccc poset.
Every uncountable family of conditions has an uncountable subfamily and a condition `r` such that
the members of a given countable set compatible with `r` are compatible with all members of the
subfamily: `r` is a member of the subfamily with slightly larger thresholds for its large points,
and the residual measures at the large points are almost the same for all members of the subfamily.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory CanjarIteration

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E : ZFSet.{u}}

/-- The finite sequences of points with thresholds whose range contains that of `s₀`, ordered by
inclusion of ranges. -/
noncomputable def thresholdPoset (h₀ : IsForcedRelation M P p₀ E) (s₀ : ZFSet.{u})
    (hs₀ : Adm m p₀ E s₀) : ForcingPoset M.carrier :=
  have hF : finSeqs (pointPairs M.carrier) ∈ M.carrier := finSeqs_mem_of_mem pointPairs_mem
  have hle : Definable2 M.carrier (fun s t ↦ ran t ⊆ ran s) :=
    ((PureDelta0.ball_ran 1 (PureDelta0.bex_ran 1 (PureDelta0.eq 0 1))).of_iff
      (Q := fun ρ : ℕ → ZFSet.{u} ↦ ran (ρ 1) ⊆ ran (ρ 0)) fun ρ ↦
        ⟨fun h x hx ↦ let ⟨_, hy, he⟩ := h x hx; (show _ = x from he) ▸ hy,
          fun h x hx ↦ ⟨x, h hx, rfl⟩⟩).toDefinablePred
  have hQ : ZFSet.sep (fun s ↦ Adm m p₀ E s ∧ ran s₀ ⊆ ran s) (finSeqs (pointPairs M.carrier)) ∈
      M.carrier := sep_mem' hF (definable_and
        ((definable1_adm m h₀.mem h₀.mem_P).app_term (.var 0))
        (hle.app_term (.var 0) (.const (trans hF hs₀.1))))
  { P := ZFSet.sep (fun s ↦ Adm m p₀ E s ∧ ran s₀ ⊆ ran s) (finSeqs (pointPairs M.carrier))
    le := ZFSet.pairSep (fun s t ↦ ran t ⊆ ran s)
      (ZFSet.sep (fun s ↦ Adm m p₀ E s ∧ ran s₀ ⊆ ran s) (finSeqs (pointPairs M.carrier)))
      (ZFSet.sep (fun s ↦ Adm m p₀ E s ∧ ran s₀ ⊆ ran s) (finSeqs (pointPairs M.carrier)))
    one := s₀
    P_mem := hQ
    le_mem := pairSep_mem hle hQ hQ
    one_mem := trans hF hs₀.1
    one_mem_P := ZFSet.mem_sep.mpr ⟨hs₀.1, hs₀, fun _ h ↦ h⟩
    le_subset := fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    le_refl := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, hp, fun _ h ↦ h⟩
    le_trans := fun p q r h h' ↦ by
      obtain ⟨h1, -, h2⟩ := pair_mem_pairSep.mp h
      obtain ⟨-, h3, h4⟩ := pair_mem_pairSep.mp h'
      exact pair_mem_pairSep.mpr ⟨h1, h3, fun _ h ↦ h2 (h4 h)⟩
    le_one := fun p hp ↦ pair_mem_pairSep.mpr
      ⟨hp, ZFSet.mem_sep.mpr ⟨hs₀.1, hs₀, fun _ h ↦ h⟩, (ZFSet.mem_sep.mp hp).2.2⟩ }

variable (h₀ : IsForcedRelation M P p₀ E) {s₀ : ZFSet.{u}} (hs₀ : Adm m p₀ E s₀)

/-- The conditions are the admissible sequences whose range contains that of `s₀`. -/
theorem mem_thresholdPoset {s : ZFSet.{u}} :
    s ∈ (thresholdPoset m h₀ s₀ hs₀).P ↔ Adm m p₀ E s ∧ ran s₀ ⊆ ran s := by
  change s ∈ ZFSet.sep (fun s ↦ Adm m p₀ E s ∧ ran s₀ ⊆ ran s) _ ↔ _
  rw [ZFSet.mem_sep]
  exact and_iff_right_of_imp fun h ↦ h.1.1

/-- The order is the inclusion of ranges. -/
theorem thresholdPoset_le {s t : ZFSet.{u}} : (thresholdPoset m h₀ s₀ hs₀).Le s t ↔
    s ∈ (thresholdPoset m h₀ s₀ hs₀).P ∧ t ∈ (thresholdPoset m h₀ s₀ hs₀).P ∧ ran t ⊆ ran s :=
  pair_mem_pairSep

open Classical in
/-- Two conditions are compatible if and only if both have thresholds which are exceeded with
respect to the points of both. -/
theorem thresholdPoset_compat {s t : ZFSet.{u}} (hs : s ∈ (thresholdPoset m h₀ s₀ hs₀).P)
    (ht : t ∈ (thresholdPoset m h₀ s₀ hs₀).P) : (thresholdPoset m h₀ s₀ hs₀).Compat s t ↔
      ∀ a, ∀ i j : ℕ, ZFSet.pair a (ZFSet.pair (zfNat i) (zfNat j)) ∈ ran s ∨
        ZFSet.pair a (ZFSet.pair (zfNat i) (zfNat j)) ∈ ran t →
          (i : ℝ) * m.μ.real (m.c p₀) < j * res m p₀ E (pts s ∪ pts t) a := by
  obtain ⟨hs1, hs2⟩ := (mem_thresholdPoset m h₀ hs₀).mp hs
  obtain ⟨ht1, -⟩ := (mem_thresholdPoset m h₀ hs₀).mp ht
  have hsa := (adm_iff m h₀).mp hs1
  have hta := (adm_iff m h₀).mp ht1
  constructor
  · rintro ⟨w, hw, hws, hwt⟩ a i j h
    obtain ⟨-, -, hws⟩ := (thresholdPoset_le m h₀ hs₀).mp hws
    obtain ⟨-, -, hwt⟩ := (thresholdPoset_le m h₀ hs₀).mp hwt
    have hwa := (adm_iff m h₀).mp ((mem_thresholdPoset m h₀ hs₀).mp hw).1
    refine (hwa.2 a i j (h.elim (fun h ↦ hws h) fun h ↦ hwt h)).2.trans_le
      (mul_le_mul_of_nonneg_left (res_anti m (fun b hb ↦ ?_) a) (Nat.cast_nonneg _))
    rcases Finset.mem_union.mp hb with hb | hb
    · obtain ⟨x, hx⟩ := (mem_pts hsa.1).mp hb
      exact (mem_pts hwa.1).mpr ⟨x, hws hx⟩
    · obtain ⟨x, hx⟩ := (mem_pts hta.1).mp hb
      exact (mem_pts hwa.1).mpr ⟨x, hwt hx⟩
  · intro h
    have h1 := finite_ran_of_mem_finSeqs hsa.1
    have h2 := finite_ran_of_mem_finSeqs hta.1
    obtain ⟨w, hw, hwr⟩ := exists_finSeq_ran (A := pointPairs M.carrier)
      (h1.toFinset ∪ h2.toFinset) fun x hx ↦ by
        rcases Finset.mem_union.mp hx with hx | hx
        · exact mem_of_mem_ran_finSeqs hsa.1 (h1.mem_toFinset.mp hx)
        · exact mem_of_mem_ran_finSeqs hta.1 (h2.mem_toFinset.mp hx)
    have hwr (x : ZFSet.{u}) : x ∈ ran w ↔ x ∈ ran s ∨ x ∈ ran t := by
      rw [hwr, Finset.mem_union, h1.mem_toFinset, h2.mem_toFinset]
      rfl
    have hwp : pts w = pts s ∪ pts t := by
      ext b
      rw [Finset.mem_union, mem_pts hw, mem_pts hsa.1, mem_pts hta.1, ← exists_or]
      exact exists_congr fun x ↦ hwr _
    have hwQ : w ∈ (thresholdPoset m h₀ s₀ hs₀).P := (mem_thresholdPoset m h₀ hs₀).mpr
      ⟨(adm_iff m h₀).mpr ⟨hw, fun a i j ha ↦ ⟨((hwr _).mp ha).elim
        (fun h ↦ (hsa.2 a i j h).1) fun h ↦ (hta.2 a i j h).1, hwp ▸ h a i j ((hwr _).mp ha)⟩⟩,
          fun x hx ↦ (hwr x).mpr (.inl (hs2 hx))⟩
    exact ⟨w, hwQ, (thresholdPoset_le m h₀ hs₀).mpr ⟨hwQ, hs, fun x hx ↦ (hwr x).mpr (.inl hx)⟩,
      (thresholdPoset_le m h₀ hs₀).mpr ⟨hwQ, ht, fun x hx ↦ (hwr x).mpr (.inr hx)⟩⟩

/-- A small loss of measure is covered by the distance between two fractions. -/
private theorem margin {c d c' d' : ℕ} {μ r r' e : ℝ} (hμ : 0 < μ) (h1 : c * d' < c' * d)
    (h2 : c' * μ < d' * r) (h3 : r ≤ r' + e) (h4 : d * d' * e ≤ μ) : c * μ < d * r' := by
  have hd : (0 : ℝ) < d := by
    have : 0 < d := Nat.pos_of_ne_zero fun h ↦ by simp [h] at h1
    exact_mod_cast this
  have hd' : (0 : ℝ) < d' := by
    by_contra h
    have : (d' : ℝ) = 0 := le_antisymm (not_lt.mp h) (Nat.cast_nonneg _)
    rw [this, zero_mul] at h2
    exact absurd h2 (not_lt.mpr (by positivity))
  have h1 : (c : ℝ) * d' + 1 ≤ c' * d := by exact_mod_cast h1
  have h5 : d * (c' * μ) < d * (d' * r) := mul_lt_mul_of_pos_left h2 hd
  have h6 : d * (d' * r) ≤ d * (d' * (r' + e)) := by gcongr
  have h7 : (c * d' + 1) * μ ≤ c' * d * μ := by gcongr
  have h8 : d' * (c * μ) < d' * (d * r') := by nlinarith
  exact lt_of_mul_lt_mul_left h8 hd'.le

private theorem apply_mem_aleph {f ξ : ZFSet.{u}}
    (hf : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) f)
    (hξ : ξ ∈ aleph1In M.carrier) : apply f ξ ∈ aleph1In M.carrier := apply_mem_codomain hf hξ

/-- The poset of points with thresholds is ccc. -/
theorem thresholdPoset_hasCCC (hP : HasCCC M.carrier P) :
    HasCCC M.carrier (thresholdPoset m h₀ s₀ hs₀) := by
  classical
  intro A hA hAa
  by_contra hunc
  obtain ⟨F, hF, hFf, hFi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hunc
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hμ := m.pos p₀ h₀.mem_P
  have hFA (ξ : ZFSet.{u}) (hξ : ξ ∈ W) : apply F ξ ∈ A := apply_mem_codomain hFf hξ
  have hAd (s : ZFSet.{u}) (hs : s ∈ A) : Adm m p₀ E s :=
    ((mem_thresholdPoset m h₀ hs₀).mp (hAa.1 hs)).1
  obtain ⟨n, f, c, d, c', d', K, hK, hKW, hKu, hfM, hff, hset, hcd, hKs⟩ :=
    h₀.exists_thin m hAd hF hFf hW (fun _ h ↦ h) isCofinalAleph1In_aleph1In
  let I := (Finset.range n).filter fun i ↦ ∀ γ ∈ W, ∃ δ ∈ W, ∀ ξ ∈ K, δ ∈ ξ → γ ∈ apply (f i) ξ
  have hconst (i : ℕ) (hi : i < n) (hiI : i ∉ I) (ξ : ZFSet.{u}) (hξ : ξ ∈ K) (η : ZFSet.{u})
      (hη : η ∈ K) : apply (f i) ξ = apply (f i) η := by
    obtain ⟨a, h⟩ := (hset i hi).resolve_right fun h ↦
      hiI (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hi, h⟩)
    exact (h ξ hξ).trans (h η hη).symm
  let S := ∑ i ∈ Finset.range n, d i * d' i
  let R := 4 * n * S + 1
  obtain ⟨ξ, hξ, hfar⟩ := h₀.exists_far m hP hK hKW hKu hfM hff I
    (fun i hi ↦ (Finset.mem_filter.mp hi).2) R
  have hξW := hKW hξ
  have hb (i : ℕ × ℕ) : ∃ δ ∈ W, i.2 ∈ I → ∀ η ∈ K, δ ∈ η →
      apply (f i.1) ξ ∈ apply (f i.2) η := by
    by_cases hi : i.2 ∈ I
    · obtain ⟨δ, hδ, h⟩ := (Finset.mem_filter.mp hi).2 _ (apply_mem_aleph (hff i.1) hξW)
      exact ⟨δ, hδ, fun _ ↦ h⟩
    · exact ⟨_, omega_mem_aleph1In, fun h ↦ (hi h).elim⟩
  choose g hgW hg using hb
  obtain ⟨δ, hδ, hδb⟩ := exists_bound_finset (M := M.carrier)
    (Finset.range n ×ˢ Finset.range n) g fun i _ ↦ hgW i
  have hmax : ξ ∪ δ ∈ W := by
    rcases isOrdinal_aleph1In.mem hξW |>.mem_trichotomous (isOrdinal_aleph1In.mem hδ) with
      h | h | h
    · rwa [ZFSet.ext fun x ↦ ZFSet.mem_union.trans (or_iff_right_of_imp fun hx ↦
        (isOrdinal_aleph1In.mem hδ).isTransitive.mem_trans hx h)]
    · rwa [h, ZFSet.ext fun x ↦ ZFSet.mem_union.trans (or_self_iff)]
    · rwa [ZFSet.ext fun x ↦ ZFSet.mem_union.trans (or_iff_left_of_imp fun hx ↦
        (isOrdinal_aleph1In.mem hξW).isTransitive.mem_trans hx h)]
  obtain ⟨η, hη, hmη, hsmall⟩ := hfar _ hmax
  have hηW := hKW hη
  have hηo := isOrdinal_aleph1In.mem hηW
  have hmo := isOrdinal_aleph1In.mem hmax
  have hsub (α : ZFSet.{u}) (hα : α ∈ W) (h : α ⊆ ξ ∪ δ) : α ∈ η := by
    rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous hηo with h' | h' | h'
    · exact h'
    · exact (ZFSet.mem_irrefl _ (h (h'.symm ▸ hmη))).elim
    · exact (ZFSet.mem_irrefl _ (h (((isOrdinal_aleph1In.mem hα).isTransitive).mem_trans hmη
        h'))).elim
  have hξη : ξ ∈ η := hsub ξ hξW fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)
  have hδη : δ ∈ η := hsub δ hδ fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)
  have hne : apply F ξ ≠ apply F η := fun he ↦ ZFSet.mem_irrefl ξ (by
    have h1 := pair_apply_mem (isFunction_of_isFunc hFf) (by rwa [dom_eq_of_isFunc hFf] :
      ξ ∈ dom F)
    have h2 := pair_apply_mem (isFunction_of_isFunc hFf) (by rwa [dom_eq_of_isFunc hFf] :
      η ∈ dom F)
    have := hFi ξ hξW η hηW _ (hFA ξ hξW) h1 (he ▸ h2)
    exact this ▸ hξη)
  refine hAa.2 _ (hFA ξ hξW) _ (hFA η hηW) hne ((thresholdPoset_compat m h₀ hs₀
    (hAa.1 (hFA ξ hξW)) (hAa.1 (hFA η hηW))).mpr fun a i j ha ↦ ?_)
  have hfin (ξ : ZFSet.{u}) (hξ : ξ ∈ K) := (hAd _ (hFA ξ (hKW hξ))).1
  have hpts (ξ : ZFSet.{u}) (hξ : ξ ∈ K) (b : ZFSet.{u}) :
      b ∈ pts (apply F ξ) ↔ ∃ i < n, b = apply (f i) ξ := by
    rw [mem_pts (hfin ξ hξ)]
    constructor
    · rintro ⟨x, hx⟩
      obtain ⟨i, hi, he⟩ := ((hKs ξ hξ).1 _).mp hx
      exact ⟨i, hi, (ZFSet.pair_inj.mp he).1⟩
    · rintro ⟨i, hi, rfl⟩
      exact ⟨_, ((hKs ξ hξ).1 _).mpr ⟨i, hi, rfl⟩⟩
  have hcard (ξ : ZFSet.{u}) (hξ : ξ ∈ K) : (pts (apply F ξ)).card ≤ n := by
    have : pts (apply F ξ) ⊆ (Finset.range n).image fun i ↦ apply (f i) ξ := fun b hb ↦ by
      obtain ⟨i, hi, rfl⟩ := (hpts ξ hξ b).mp hb
      exact Finset.mem_image_of_mem _ (Finset.mem_range.mpr hi)
    exact (Finset.card_le_card this).trans (Finset.card_image_le.trans (by simp))
  -- the relations between the points of the two conditions are small
  let t := 2 * m.μ.real (m.c p₀) / R
  have hR : (0 : ℝ) < R := by positivity
  have hrel (i : ℕ) (hi : i ∈ I) (j : ℕ) (hj : j ∈ I) :
      m.μ.real (m.c p₀ ∩ m.event (Rel E (apply (f i) ξ) (apply (f j) η))) ≤ t := by
    by_contra hlt
    rw [not_le] at hlt
    obtain ⟨r, hr, hrR, hrm⟩ := m.exists_le_half (h₀.regular _) h₀.mem_P
      ((by positivity : 0 ≤ t).trans_lt hlt)
    replace hrm : m.μ.real (m.c p₀ ∩ m.event (Rel E (apply (f i) ξ) (apply (f j) η))) / 2 <
      m.μ.real (m.c r) := hrm
    have h1 := hsmall i hi j hj r hr hrR
    have h2 : t * R = 2 * m.μ.real (m.c p₀) := div_mul_cancel₀ _ hR.ne'
    have h3 : R * t < R * (2 * m.μ.real (m.c r)) := mul_lt_mul_of_pos_left (by linarith) hR
    nlinarith
  have hkey (ζ : ZFSet.{u}) (hζ : ζ ∈ K) (i : ℕ) (hi : i < n) (B : Finset ZFSet.{u})
      (hB : B.card ≤ n) (h : ∀ b ∈ B, b ∈ pts (apply F ζ) ∨
        m.μ.real (m.c p₀ ∩ m.event (Rel E b (apply (f i) ζ))) ≤ t) :
      (c i : ℝ) * m.μ.real (m.c p₀) <
        d i * res m p₀ E (pts (apply F ζ) ∪ B) (apply (f i) ζ) := by
    refine margin (e := (2 * n : ℕ) * t) hμ (hcd i hi) ((hKs ζ hζ).2 i hi) ?_ ?_
    · refine res_le_add m _ _ _ ((Finset.card_union_le _ _).trans ?_) (by positivity) fun b hb ↦
        (Finset.mem_union.mp hb).elim .inl (h b)
      have := hcard ζ hζ
      omega
    · have h1 : d i * d' i ≤ S := Finset.single_le_sum (f := fun i ↦ d i * d' i)
        (fun _ _ ↦ Nat.zero_le _) (Finset.mem_range.mpr hi)
      have h2 : ((d i * d' i : ℕ) : ℝ) ≤ S := by exact_mod_cast h1
      have h3 : (R : ℝ) = 4 * n * S + 1 := by push_cast [R]; ring
      calc (d i : ℝ) * d' i * ((2 * n : ℕ) * t) ≤ S * ((2 * n : ℕ) * t) := by
            have : 0 ≤ t := by positivity
            push_cast at h2
            gcongr
        _ = (4 * n * S) * m.μ.real (m.c p₀) / R := by push_cast; ring
        _ ≤ m.μ.real (m.c p₀) := by
          rw [div_le_iff₀ hR, h3]
          nlinarith
  -- the thresholds of the first condition
  have hleft (i : ℕ) (hi : i < n) : (c i : ℝ) * m.μ.real (m.c p₀) <
      d i * res m p₀ E (pts (apply F ξ) ∪ pts (apply F η)) (apply (f i) ξ) := by
    refine hkey ξ hξ i hi _ (hcard η hη) fun b hb ↦ ?_
    obtain ⟨j, hj, rfl⟩ := (hpts η hη b).mp hb
    by_cases hjI : j ∈ I
    · refine .inr ((h₀.null_rel m fun h ↦ ?_).le.trans (by positivity))
      have := hg (i, j) hjI η hη (hδb η hηW hδη (i, j) (Finset.mk_mem_product
        (Finset.mem_range.mpr hi) (Finset.mem_range.mpr hj)))
      exact ZFSet.mem_asymm h this
    · exact .inl ((hpts ξ hξ _).mpr ⟨j, hj, hconst j hj hjI η hη ξ hξ⟩)
  have hright (i : ℕ) (hi : i < n) : (c i : ℝ) * m.μ.real (m.c p₀) <
      d i * res m p₀ E (pts (apply F ξ) ∪ pts (apply F η)) (apply (f i) η) := by
    by_cases hiI : i ∈ I
    · rw [Finset.union_comm]
      refine hkey η hη i hi _ (hcard ξ hξ) fun b hb ↦ ?_
      obtain ⟨j, hj, rfl⟩ := (hpts ξ hξ b).mp hb
      by_cases hjI : j ∈ I
      · exact .inr (hrel j hjI i hiI)
      · exact .inl ((hpts η hη _).mpr ⟨j, hj, hconst j hj hjI ξ hξ η hη⟩)
    · rw [hconst i hi hiI η hη ξ hξ]
      exact hleft i hi
  rcases ha with ha | ha
  · obtain ⟨k, hk, he⟩ := ((hKs ξ hξ).1 _).mp ha
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he'
    rw [zfNat_injective h1, zfNat_injective h2]
    exact hleft k hk
  · obtain ⟨k, hk, he⟩ := ((hKs η hη).1 _).mp ha
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he'
    rw [zfNat_injective h1, zfNat_injective h2]
    exact hright k hk

end TopologyByExample.Forcing
