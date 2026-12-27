/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Bounding.Keep
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Order
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Residual

/-!
# Uniform families of points with thresholds

Every uncountable family of conditions of the poset of points with thresholds has an uncountable
subfamily and a condition `r` such that the members of a given countable set compatible with `r`
are compatible with all members of the subfamily. Here `r` is a member of the subfamily with larger
thresholds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory CanjarIteration

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E : ZFSet.{u}}

/-- The conditions below `p₀` which make the terms of index `ξ` of finitely many functions unrelated
to the term of one of them. -/
private def Clear (P : ForcingPoset M.carrier) (E t₀ : ZFSet.{u}) (f : ℕ → ZFSet.{u}) (n i : ℕ)
    (ξ p : ZFSet.{u}) : Prop :=
  Under P t₀ p ∧ ∀ j ∈ Finset.range n, Perp P (Rel E (apply (f j) ξ) (apply (f i) ξ)) p

private theorem definable_clear (hE : E ∈ M.carrier) {t₀ : ZFSet.{u}} (ht₀ : t₀ ∈ M.carrier)
    {f : ℕ → ZFSet.{u}} (hf : ∀ i, f i ∈ M.carrier) (n i : ℕ) :
    Definable2 M.carrier (Clear P E t₀ f n i) := by
  refine DefinablePred.and (definable2_under.app (.const ht₀) (.var 1))
    (definable_finset_all _ fun j _ ↦ ?_)
  have h := definable_perp (P := P)
    (S := fun ρ p ↦ Rel E (apply (f j) (ρ 0)) (apply (f i) (ρ 0)) p)
    (definable_rel hE (DefTerm.apply (.const (hf j)) (.var 1)) (DefTerm.apply (.const (hf i))
      (.var 1))
      (.var 0))
  exact (h.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

section Event

variable {t₀ : ZFSet.{u}} (ht₀ : t₀ ∈ M.carrier) (htr : ∀ x, x ∈ ran t₀ ↔ x = p₀)
  (h₀ : IsForcedRelation M P p₀ E) (f : ℕ → ZFSet.{u}) (n i : ℕ) (ξ : ZFSet.{u})
include m ht₀ htr h₀

private theorem clear_event : IsRegularSet P (Clear P E t₀ f n i ξ) ∧
    m.event (Clear P E t₀ f n i ξ) =ᵐ[m.μ] (m.c p₀ \
      ⋃ j ∈ Finset.range n, m.event (Rel E (apply (f j) ξ) (apply (f i) ξ)) : Set m.X) := by
  obtain ⟨h1, h2⟩ := m.event_avoid (isRegularSet_under ht₀) (Finset.range n)
    (F := fun j ↦ Rel E (apply (f j) ξ) (apply (f i) ξ)) fun j _ ↦ h₀.regular _
  refine ⟨h1, h2.trans (Filter.EventuallyEqSet.diff ?_ .rfl)⟩
  refine (m.event_under ht₀ fun q hq ↦ (htr q).mp hq ▸ h₀.mem_P).trans (.of_eq ?_)
  ext x
  simp [htr]

private theorem clear_null : m.μ.real (m.event (Clear P E t₀ f n i ξ) \ m.c p₀) = 0 := by
  obtain ⟨-, h⟩ := clear_event m ht₀ htr h₀ f n i ξ
  rw [measureReal_congr (h.diff .rfl)]
  have : (m.c p₀ \ ⋃ j ∈ Finset.range n, m.event (Rel E (apply (f j) ξ) (apply (f i) ξ))) \
      m.c p₀ = ∅ := by
    ext x
    simp only [Set.mem_sdiff, Set.mem_empty_iff_false, iff_false]
    tauto
  rw [this, measureReal_empty]

open Classical in
private theorem clear_res {s : ZFSet.{u}} (hs : ∀ b, b ∈ pts s ↔ ∃ j < n, b = apply (f j) ξ)
    (A : Finset ZFSet.{u}) :
    m.μ.real (m.event (Clear P E t₀ f n i ξ) \ ⋃ a ∈ A, m.event (Rel E a (apply (f i) ξ))) =
      res m p₀ E (A ∪ pts s) (apply (f i) ξ) := by
  obtain ⟨-, h⟩ := clear_event m ht₀ htr h₀ f n i ξ
  rw [measureReal_congr (h.diff .rfl), res]
  congr 1
  ext x
  simp only [Set.mem_sdiff, Set.mem_iUnion, Finset.mem_range, Finset.mem_union, hs]
  constructor
  · rintro ⟨⟨hx, h1⟩, h2⟩
    refine ⟨hx, ?_⟩
    rintro ⟨b, hb | ⟨j, hj, rfl⟩, hxb⟩
    · exact h2 ⟨b, hb, hxb⟩
    · exact h1 ⟨j, hj, hxb⟩
  · rintro ⟨hx, h⟩
    exact ⟨⟨hx, fun ⟨j, hj, hxj⟩ ↦ h ⟨_, .inr ⟨j, hj, rfl⟩, hxj⟩⟩,
      fun ⟨b, hb, hxb⟩ ↦ h ⟨b, .inl hb, hxb⟩⟩

end Event

/-- The points of countably many conditions are bounded. -/
private theorem exists_points_bound {C : ZFSet.{u}} (hC : C ∈ M.carrier)
    (hCc : IsCountableIn M.carrier C) (hCs : ∀ z ∈ C, z ∈ finSeqs (pointPairs M.carrier)) :
    ∃ β ∈ aleph1In M.carrier, ∀ z ∈ C, ∀ a ∈ pts z, a ∈ β := by
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hww : ZFSet.prod ZFSet.omega ZFSet.omega ∈ M.carrier := prod_mem omega_mem omega_mem
  have hd : Definable2 M.carrier (fun z γ ↦ ∀ x ∈ ran z, ∀ a ∈ aleph1In M.carrier,
      ∀ t ∈ ZFSet.prod ZFSet.omega ZFSet.omega, x = ZFSet.pair a t → a ∈ γ) := by
    refine DefinablePred.ball' (P := fun x ρ ↦ ∀ a ∈ aleph1In M.carrier,
      ∀ t ∈ ZFSet.prod ZFSet.omega ZFSet.omega, x = ZFSet.pair a t → a ∈ ρ 1)
      (DefTerm.ran (.var 0)) ?_
    refine DefinablePred.ball' (P := fun a ρ ↦ ∀ t ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
      ρ 0 = ZFSet.pair a t → a ∈ ρ 2) (.const hW) ?_
    refine DefinablePred.ball' (P := fun t ρ ↦ ρ 1 = ZFSet.pair (ρ 0) t → ρ 0 ∈ ρ 3) (.const hww) ?_
    exact DefinablePred.imp (DefinablePred.eq' (.var 2) (.pair (.var 1) (.var 0)))
      (.mem' (.var 1) (.var 4))
  obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable hC hW hd fun z hz ↦ by
    have hpW (a : ZFSet.{u}) (ha : a ∈ pts z) : a ∈ aleph1In M.carrier := by
      obtain ⟨t, ht⟩ := (mem_pts (hCs z hz)).mp ha
      exact (ZFSet.pair_mem_prod.mp (mem_of_mem_ran_finSeqs (hCs z hz) ht)).1
    classical
    obtain ⟨δ, hδ, hb⟩ := exists_bound_finset (M := M.carrier) (pts z)
      (fun a ↦ if a ∈ pts z then a else ZFSet.omega) fun a ha ↦ by
        rw [ite_eq_left ha]
        exact hpW a ha
    refine ⟨insert δ δ, isLimitOrdinal_aleph1In.2.2 δ hδ, ?_⟩
    rintro _ hx a ha t ht rfl
    have hap := (mem_pts (hCs z hz)).mpr ⟨t, hx⟩
    have := hb _ (isLimitOrdinal_aleph1In.2.2 δ hδ) (ZFSet.mem_insert _ _) a hap
    rwa [ite_eq_left hap] at this
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hF) (fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hFf.1 hx)).2)
      (hasInjectionIn_trans (ran_mem hF) hC omega_mem (hasInjectionIn_ran_of_func hC hF hFf) hCc)
  refine ⟨β, hβ, fun z hz a ha ↦ ?_⟩
  obtain ⟨t, ht⟩ := (mem_pts (hCs z hz)).mp ha
  obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (mem_of_mem_ran_finSeqs (hCs z hz) ht)
  have h3 := pair_apply_mem (isFunction_of_isFunc hFf)
    (by rwa [dom_eq_of_isFunc hFf] : z ∈ dom F)
  exact (isOrdinal_aleph1In.mem hβ).isTransitive.mem_trans (h z hz _ ht a h1 t h2 rfl)
    (hb _ (mem_ran.mpr ⟨_, h3⟩))

variable (h₀ : IsForcedTransitive M P p₀ E) {s₀ : ZFSet.{u}} (hs₀ : Adm m p₀ E s₀)

/-- The thresholds of a condition can be increased as long as they are exceeded. -/
private theorem exists_raise {s : ZFSet.{u}}
    (hs : s ∈ (thresholdPoset m h₀.toIsForcedRelation s₀ hs₀).P) {n : ℕ} {a : ℕ → ZFSet.{u}}
    {c d c' d' : ℕ → ℕ} (hr : ∀ x, x ∈ ran s ↔ ∃ i < n, x = ZFSet.pair (a i)
      (ZFSet.pair (zfNat (c i)) (zfNat (d i)))) (hcd : ∀ i < n, c i * d' i < c' i * d i)
    (h : ∀ i < n, (c' i : ℝ) * m.μ.real (m.c p₀) < d' i * res m p₀ E (pts s) (a i)) :
    ∃ r ∈ (thresholdPoset m h₀.toIsForcedRelation s₀ hs₀).P, pts r = pts s ∧ ran s ⊆ ran r ∧
      ∀ i < n, ZFSet.pair (a i) (ZFSet.pair (zfNat (c' i)) (zfNat (d' i))) ∈ ran r := by
  classical
  have h₁ := h₀.toIsForcedRelation
  obtain ⟨hs1, hs2⟩ := (mem_thresholdPoset m h₁ hs₀).mp hs
  obtain ⟨hsf, hsa⟩ := (adm_iff m h₁).mp hs1
  have hfin := finite_ran_of_mem_finSeqs hsf
  let T := (Finset.range n).image fun i ↦
    ZFSet.pair (a i) (ZFSet.pair (zfNat (c' i)) (zfNat (d' i)))
  have haW (i : ℕ) (hi : i < n) : a i ∈ aleph1In M.carrier :=
    (ZFSet.pair_mem_prod.mp (mem_of_mem_ran_finSeqs hsf ((hr _).mpr ⟨i, hi, rfl⟩))).1
  obtain ⟨r, hrf, hrr⟩ := exists_finSeq_ran (A := pointPairs M.carrier) (hfin.toFinset ∪ T)
    fun x hx ↦ by
      rcases Finset.mem_union.mp hx with hx | hx
      · exact mem_of_mem_ran_finSeqs hsf (hfin.mem_toFinset.mp hx)
      · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hx
        exact ZFSet.pair_mem_prod.mpr ⟨haW i (Finset.mem_range.mp hi),
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩⟩
  have hrr (x : ZFSet.{u}) : x ∈ ran r ↔ x ∈ ran s ∨ ∃ i < n,
      x = ZFSet.pair (a i) (ZFSet.pair (zfNat (c' i)) (zfNat (d' i))) := by
    rw [hrr, Finset.mem_union, hfin.mem_toFinset, Finset.mem_image]
    refine or_congr Iff.rfl (exists_congr fun i ↦ ?_)
    rw [Finset.mem_range, eq_comm (a := x)]
  have hp : pts r = pts s := by
    ext b
    rw [mem_pts hrf, mem_pts hsf]
    constructor
    · rintro ⟨t, ht⟩
      rcases (hrr _).mp ht with ht | ⟨i, hi, he⟩
      · exact ⟨t, ht⟩
      · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
        exact ⟨_, (hr _).mpr ⟨i, hi, rfl⟩⟩
    · rintro ⟨t, ht⟩
      exact ⟨t, (hrr _).mpr (.inl ht)⟩
  refine ⟨r, (mem_thresholdPoset m h₁ hs₀).mpr ⟨(adm_iff m h₁).mpr ⟨hrf, fun b i j hb ↦ ?_⟩,
    fun x hx ↦ (hrr x).mpr (.inl (hs2 hx))⟩, hp, fun x hx ↦ (hrr x).mpr (.inl hx),
      fun i hi ↦ (hrr _).mpr (.inr ⟨i, hi, rfl⟩)⟩
  rw [hp]
  rcases (hrr _).mp hb with hb | ⟨k, hk, he⟩
  · exact hsa b i j hb
  · obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he'
    rw [zfNat_injective h1, zfNat_injective h2]
    refine ⟨?_, h k hk⟩
    have h3 := (hsa _ _ _ ((hr _).mpr ⟨k, hk, rfl⟩)).1
    have h4 := hcd k hk
    by_contra hlt
    have h5 : d k * (2 * c' k) ≤ d k * d' k := Nat.mul_le_mul_left _ (not_le.mp hlt).le
    have h6 : d k * d' k ≤ 2 * c k * d' k := Nat.mul_le_mul_right _ h3
    nlinarith

include h₀ in
/-- An unbounded set of indices has an unbounded subset for which the residual measures at finitely
many terms hardly depend on the index. -/
private theorem exists_homogeneous_finset (hP : HasCCC M.carrier P) {t₀ : ZFSet.{u}}
    (ht₀ : t₀ ∈ M.carrier) (htr : ∀ x, x ∈ ran t₀ ↔ x = p₀) {f : ℕ → ZFSet.{u}}
    (hf : ∀ i, f i ∈ M.carrier)
    (hff : ∀ i, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) (f i)) (n : ℕ)
    {J γ : ZFSet.{u}} (hJ : J ∈ M.carrier) (hJs : J ⊆ aleph1In M.carrier)
    (hJu : IsCofinalAleph1In M.carrier J) (hγ : γ ∈ aleph1In M.carrier) {ε : ℝ} (hε : 0 < ε)
    (I : Finset ℕ) (hI : ∀ i ∈ I, ∀ ξ ∈ J, γ ∈ apply (f i) ξ) :
    ∃ K ∈ M.carrier, K ⊆ J ∧ IsCofinalAleph1In M.carrier K ∧ ∀ i ∈ I, ∀ ξ ∈ K, ∀ η ∈ K,
      ∀ A : Finset ZFSet.{u}, (∀ a ∈ A, a ∈ γ) →
        |m.μ.real (m.event (Clear P E t₀ f n i ξ) \ ⋃ a ∈ A, m.event (Rel E a (apply (f i) ξ))) -
          m.μ.real (m.event (Clear P E t₀ f n i η) \ ⋃ a ∈ A, m.event (Rel E a (apply (f i) η)))|
            ≤ ε := by
  induction I using Finset.cons_induction with
  | empty => exact ⟨J, hJ, fun _ h ↦ h, hJu, by simp⟩
  | cons i I _ ih =>
    obtain ⟨K, hK, hKJ, hKu, h⟩ := ih fun j hj ↦ hI j (Finset.mem_cons_of_mem hj)
    obtain ⟨K', hK', hKK, hKu', h'⟩ := h₀.exists_homogeneous_residual m hP
      (definable_clear h₀.mem ht₀ hf n i)
      (fun ξ _ ↦ (clear_event m ht₀ htr h₀.toIsForcedRelation f n i ξ).1)
      (fun ξ _ ↦ clear_null m ht₀ htr h₀.toIsForcedRelation f n i ξ) (hf i) hK
      (fun _ h ↦ hJs (hKJ h)) hKu hγ (fun ξ hξ ↦ apply_mem_aleph (hff i) (hJs (hKJ hξ)))
      (fun ξ hξ ↦ hI i (Finset.mem_cons_self _ _) ξ (hKJ hξ)) hε
    refine ⟨K', hK', fun _ h ↦ hKJ (hKK h), hKu', fun j hj ξ hξ η hη ↦ ?_⟩
    rcases Finset.mem_cons.mp hj with rfl | hj
    · exact h' ξ hξ η hη
    · exact h j hj ξ (hKK hξ) η (hKK hη)

/-- An unbounded subset beyond which finitely many functions exceed a bound. -/
private theorem exists_tail {f : ℕ → ZFSet.{u}} {J γ : ZFSet.{u}} (hJ : J ∈ M.carrier)
    (hJu : IsCofinalAleph1In M.carrier J) (hγ : γ ∈ aleph1In M.carrier) (I : Finset ℕ)
    (hI : ∀ i ∈ I, ∀ γ ∈ aleph1In M.carrier, ∃ δ ∈ aleph1In M.carrier,
      ∀ ξ ∈ J, δ ∈ ξ → γ ∈ apply (f i) ξ) (hJs : J ⊆ aleph1In M.carrier) :
    ∃ K ∈ M.carrier, K ⊆ J ∧ IsCofinalAleph1In M.carrier K ∧
      ∀ i ∈ I, ∀ ξ ∈ K, γ ∈ apply (f i) ξ := by
  have hex (i : ℕ) : ∃ δ ∈ aleph1In M.carrier, i ∈ I → ∀ ξ ∈ J, δ ∈ ξ → γ ∈ apply (f i) ξ := by
    by_cases hi : i ∈ I
    · obtain ⟨δ, hδ, h⟩ := hI i hi γ hγ
      exact ⟨δ, hδ, fun _ ↦ h⟩
    · exact ⟨γ, hγ, fun h ↦ (hi h).elim⟩
  choose g hg h using hex
  obtain ⟨δ, hδ, hb⟩ := exists_bound_finset (M := M.carrier) I g fun i _ ↦ hg i
  refine ⟨ZFSet.sep (fun ξ ↦ δ ∈ ξ) J, sep_mem' hJ
    (DefinablePred.mem' (.const (trans aleph1In_mem hδ)) (.var 0)), ZFSet.sep_subset,
    fun α hα ↦ ?_, fun i hi ξ hξ ↦ ?_⟩
  · obtain ⟨β, hβ, h⟩ := exists_bound_finset (M := M.carrier) (Finset.univ : Finset Bool)
      (fun b ↦ if b then δ else α) fun b _ ↦ by cases b <;> simpa
    obtain ⟨ξ, hξ, hβξ⟩ := hJu β hβ
    have h1 := h ξ (hJs hξ) hβξ true (Finset.mem_univ _)
    have h2 := h ξ (hJs hξ) hβξ false (Finset.mem_univ _)
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, by simpa using h1⟩, by simpa using h2⟩
  · obtain ⟨hξ, hδξ⟩ := ZFSet.mem_sep.mp hξ
    exact h i hi ξ hξ (hb ξ (hJs hξ) hδξ i hi)

/-- The poset of points with thresholds has uniform families of conditions. -/
theorem thresholdPoset_hasUniformFamilies (hP : HasCCC M.carrier P) :
    HasUniformFamilies M.carrier (thresholdPoset m h₀.toIsForcedRelation s₀ hs₀) := by
  classical
  have h₁ := h₀.toIsForcedRelation
  intro C hC hCQ hCc q hq hqf J hJ hJs hJu
  let W := aleph1In M.carrier
  have hμ := m.pos p₀ h₀.mem_P
  have hAd (s : ZFSet.{u}) (hs : s ∈ (thresholdPoset m h₁ s₀ hs₀).P) : Adm m p₀ E s :=
    ((mem_thresholdPoset m h₁ hs₀).mp hs).1
  have hqQ (ξ : ZFSet.{u}) (hξ : ξ ∈ W) : apply q ξ ∈ (thresholdPoset m h₁ s₀ hs₀).P :=
    apply_mem_codomain hqf hξ
  obtain ⟨n, f, c, d, c', d', K₀, hK₀, hK₀J, hK₀u, hfM, hff, hset, hcd, hKs⟩ :=
    h₁.exists_thin m hAd hq hqf hJ hJs hJu
  have hK₀W (ξ : ZFSet.{u}) (hξ : ξ ∈ K₀) : ξ ∈ W := hJs (hK₀J hξ)
  let I := (Finset.range n).filter fun i ↦ ∀ γ ∈ W, ∃ δ ∈ W, ∀ ξ ∈ K₀, δ ∈ ξ → γ ∈ apply (f i) ξ
  have hconst (i : ℕ) (hi : i < n) (hiI : i ∉ I) (ξ : ZFSet.{u}) (hξ : ξ ∈ K₀) (η : ZFSet.{u})
      (hη : η ∈ K₀) : apply (f i) ξ = apply (f i) η := by
    obtain ⟨a, h⟩ := (hset i hi).resolve_right fun h ↦
      hiI (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hi, h⟩)
    exact (h ξ hξ).trans (h η hη).symm
  -- a bound for the points of `C` and the constant points
  obtain ⟨β, hβ, hCβ⟩ := exists_points_bound hC hCc fun z hz ↦ (hAd z (hCQ hz)).1
  obtain ⟨ζ, hζ, -⟩ := hK₀u β hβ
  obtain ⟨δ, hδ, hb⟩ := exists_bound_finset (M := M.carrier) (Finset.range (n + 1))
    (fun i ↦ if i = n then β else apply (f i) ζ) fun i _ ↦ by
      by_cases hi : i = n
      · simpa [hi] using hβ
      · simpa [hi] using apply_mem_aleph (hff i) (hK₀W ζ hζ)
  let γ := insert δ δ
  have hγ : γ ∈ W := isLimitOrdinal_aleph1In.2.2 δ hδ
  have hγo := isOrdinal_aleph1In.mem hγ
  have hb := hb γ hγ (ZFSet.mem_insert _ _)
  have hβγ : β ∈ γ := by simpa using hb n (by simp)
  have hcγ (i : ℕ) (hi : i < n) (hiI : i ∉ I) (ξ : ZFSet.{u}) (hξ : ξ ∈ K₀) :
      apply (f i) ξ ∈ γ := by
    have := hb i (Finset.mem_range.mpr (by omega))
    rw [ite_eq_right hi.ne] at this
    rwa [hconst i hi hiI ξ hξ ζ hζ]
  obtain ⟨K₁, hK₁, hK₁₀, hK₁u, hK₁γ⟩ := exists_tail hK₀ hK₀u hγ I
    (fun i hi ↦ (Finset.mem_filter.mp hi).2) hK₀W
  -- homogeneity
  obtain ⟨t₀, ht₀, htr⟩ := exists_finSeq_ran (A := P.P) {p₀} (by simpa using h₀.mem_P)
  have ht₀M : t₀ ∈ M.carrier := trans (finSeqs_mem_of_mem P.P_mem) ht₀
  have htr (x : ZFSet.{u}) : x ∈ ran t₀ ↔ x = p₀ := by rw [htr, Finset.mem_singleton]
  let S := ∑ i ∈ Finset.range n, d i * d' i
  let ε := m.μ.real (m.c p₀) / (S + 1 : ℕ)
  have hS1 : (0 : ℝ) < (S + 1 : ℕ) := by positivity
  obtain ⟨K, hK, hKK, hKu, hKh⟩ := exists_homogeneous_finset m h₀ hP ht₀M htr hfM hff n hK₁
    (fun _ h ↦ hK₀W _ (hK₁₀ h)) hK₁u hγ (show 0 < ε by positivity) I hK₁γ
  have hK0 (ξ : ZFSet.{u}) (hξ : ξ ∈ K) : ξ ∈ K₀ := hK₁₀ (hKK hξ)
  obtain ⟨ρ, hρ, -⟩ := hKu β hβ
  obtain ⟨r, hr, hrp, hrs, hrt⟩ := exists_raise m h₀ hs₀ (hqQ ρ (hK₀W ρ (hK0 ρ hρ)))
    (hKs ρ (hK0 ρ hρ)).1 hcd (hKs ρ (hK0 ρ hρ)).2
  refine ⟨K, hK, fun _ h ↦ hK₀J (hK0 _ h), hKu, r, hr, fun z hz hzr ξ hξ ↦ ?_⟩
  have hzr := (thresholdPoset_compat m h₁ hs₀ (hCQ hz) hr).mp hzr
  rw [hrp] at hzr
  have hpts (ξ : ZFSet.{u}) (hξ : ξ ∈ K) (b : ZFSet.{u}) :
      b ∈ pts (apply q ξ) ↔ ∃ i < n, b = apply (f i) ξ := by
    rw [mem_pts (hAd _ (hqQ ξ (hK₀W ξ (hK0 ξ hξ)))).1]
    constructor
    · rintro ⟨x, hx⟩
      obtain ⟨i, hi, he⟩ := ((hKs ξ (hK0 ξ hξ)).1 _).mp hx
      exact ⟨i, hi, (ZFSet.pair_inj.mp he).1⟩
    · rintro ⟨i, hi, rfl⟩
      exact ⟨_, ((hKs ξ (hK0 ξ hξ)).1 _).mpr ⟨i, hi, rfl⟩⟩
  -- small points
  have hlow (a : ZFSet.{u}) (ha : a ∈ γ) :
      res m p₀ E (pts z ∪ pts (apply q ρ)) a ≤ res m p₀ E (pts z ∪ pts (apply q ξ)) a := by
    refine h₁.res_le m fun b hb ↦ ?_
    rcases Finset.mem_union.mp hb with hb | hb
    · exact .inl (Finset.mem_union.mpr (.inl hb))
    · obtain ⟨i, hi, rfl⟩ := (hpts ξ hξ b).mp hb
      by_cases hiI : i ∈ I
      · refine .inr fun h ↦ ZFSet.mem_asymm (hγo.isTransitive.mem_trans h ha)
          (hK₁γ i hiI ξ (hKK hξ))
      · exact .inl (Finset.mem_union.mpr (.inr ((hpts ρ hρ _).mpr
          ⟨i, hi, hconst i hi hiI ξ (hK0 ξ hξ) ρ (hK0 ρ hρ)⟩)))
  refine (thresholdPoset_compat m h₁ hs₀ (hCQ hz) (hqQ ξ (hK₀W ξ (hK0 ξ hξ)))).mpr
    fun a i j ha ↦ ?_
  rcases ha with ha | ha
  · have haγ : a ∈ γ := hγo.isTransitive.mem_trans
      (hCβ z hz a ((mem_pts (hAd z (hCQ hz)).1).mpr ⟨_, ha⟩)) hβγ
    exact (hzr a i j (.inl ha)).trans_le
      (mul_le_mul_of_nonneg_left (hlow a haγ) (Nat.cast_nonneg _))
  obtain ⟨k, hk, he⟩ := ((hKs ξ (hK0 ξ hξ)).1 _).mp ha
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he'
  rw [zfNat_injective h1, zfNat_injective h2]
  by_cases hkI : k ∈ I
  · refine margin (e := ε) hμ (hcd k hk) (hzr _ _ _ (.inr (hrt k hk))) ?_ ?_
    · have := hKh k hkI ρ hρ ξ hξ (pts z) fun a ha ↦ hγo.isTransitive.mem_trans (hCβ z hz a ha) hβγ
      rw [clear_res m ht₀M htr h₁ f n k ρ (hpts ρ hρ), clear_res m ht₀M htr h₁ f n k ξ
        (hpts ξ hξ)] at this
      have := (abs_le.mp this).2
      linarith
    · have h1 : d k * d' k ≤ S := Finset.single_le_sum (f := fun i ↦ d i * d' i)
        (fun _ _ ↦ Nat.zero_le _) (Finset.mem_range.mpr hk)
      have h2 : ((d k * d' k : ℕ) : ℝ) ≤ (S + 1 : ℕ) := by exact_mod_cast h1.trans (Nat.le_succ _)
      calc (d k : ℝ) * d' k * ε ≤ (S + 1 : ℕ) * ε := by
            rw [Nat.cast_mul] at h2
            exact mul_le_mul_of_nonneg_right h2 (by positivity)
        _ = _ := mul_div_cancel₀ _ hS1.ne'
  · have hkρ := hconst k hk hkI ξ (hK0 ξ hξ) ρ (hK0 ρ hρ)
    have h3 : ZFSet.pair (apply (f k) ρ) (ZFSet.pair (zfNat (c k)) (zfNat (d k))) ∈ ran r :=
      hrs (((hKs ρ (hK0 ρ hρ)).1 _).mpr ⟨k, hk, rfl⟩)
    refine (hkρ ▸ hzr _ _ _ (.inr h3)).trans_le (mul_le_mul_of_nonneg_left
      (hlow _ (hcγ k hk hkI ξ (hK0 ξ hξ))) (Nat.cast_nonneg _))

end TopologyByExample.Forcing
