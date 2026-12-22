/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredGuess
public import TopologyByExample.Theorems.LuzinSets
public import Mathlib.Topology.Instances.Rat

/-!
# Ladders on a Luzin set

Under diamond we choose reals `r a` for `a < ω₁` and countable supports, each converging to a
rational. The reals form a Luzin set. A stage at which a sequence of requests is guessed produces a
sequence of partial choices. The later reals are generic for these choices, and the later supports
are thinned, so every finite union of supports is captured by infinitely many of the choices.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order Topology

namespace TopologyByExample.LuzinLadders

open OrdinalCombinatorics Coloured

/-- The least countable ordinal supplies the initial stage. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

/-- An enumeration of the rational numbers. -/
def q (n : ℕ) : ℝ := ((Denumerable.eqv ℚ).symm n : ℚ)

theorem q_injective : Function.Injective q :=
  Rat.cast_injective.comp (Denumerable.eqv ℚ).symm.injective

theorem q_dense : DenseRange q := by
  have h : range q = range (fun x : ℚ ↦ (x : ℝ)) :=
    (Denumerable.eqv ℚ).symm.surjective.range_comp (fun x : ℚ ↦ (x : ℝ))
  rw [DenseRange, h]
  exact Rat.denseRange_cast

/-- The balls of a given radius around the first rationals. -/
def ball (n k : ℕ) : Set ℝ := ⋃ c ∈ Iic n, Metric.ball (q c) (1 / (k + 1))

theorem isOpen_ball (n k : ℕ) : IsOpen (ball n k) :=
  isOpen_biUnion fun _ _ ↦ Metric.isOpen_ball

theorem mem_ball {n k c : ℕ} (hc : c ≤ n) {x : ℝ} (hx : |x - q c| < 1 / (k + 1)) : x ∈ ball n k :=
  mem_iUnion₂.mpr ⟨c, hc, by rwa [Metric.mem_ball, Real.dist_eq]⟩

theorem q_mem_ball {n k c : ℕ} (hc : c ≤ n) : q c ∈ ball n k :=
  mem_ball hc (by rw [sub_self, abs_zero]; positivity)

/-- One stage of the construction. -/
structure Row where
  /-- The real number. -/
  r : ℝ
  /-- The support. -/
  A : Set I
  /-- The index of the limit of the support. -/
  c : ℕ

instance : Inhabited Row := ⟨⟨0, ∅, 0⟩⟩

/-- The points with indices in a finite set, together with their supports if `m` holds. -/
def span (m : Prop) (H : I → Row) (F : Finset I) : Set I :=
  ⋃ i ∈ F, insert i {x ∈ (H i).A | m}

theorem span_mono {m : Prop} {H : I → Row} {F G : Finset I} (h : F ⊆ G) : span m H F ⊆ span m H G :=
  biUnion_subset_biUnion_left h

theorem mem_span {m : Prop} {H : I → Row} {F : Finset I} {i : I} (h : i ∈ F) : i ∈ span m H F :=
  mem_iUnion₂.mpr ⟨i, h, mem_insert _ _⟩

theorem exists_exhaustion (a : I) : ∃ f : ℕ → Finset I, Monotone f ∧ (∀ n, ↑(f n) ⊆ Iio a) ∧
    ∀ F : Finset I, ↑F ⊆ Iio a → ∃ n, F ⊆ f n := by
  classical
  rcases (Iio a).eq_empty_or_nonempty with h | h
  · refine ⟨fun _ ↦ ∅, monotone_const, by simp, fun F hF ↦ ⟨0, fun x hx ↦ ?_⟩⟩
    exact (h ▸ hF hx : x ∈ (∅ : Set I)).elim
  obtain ⟨e, he⟩ := (to_countable (Iio a)).exists_eq_range h
  refine ⟨fun n ↦ (Finset.range n).image e, fun m n h ↦
    Finset.image_subset_image (Finset.range_subset_range.mpr h), fun n x hx ↦ ?_, fun F hF ↦ ?_⟩
  · obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hx)
    exact he ▸ mem_range_self k
  induction F using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | insert x F _ ih =>
    rw [Finset.coe_insert, insert_subset_iff] at hF
    obtain ⟨n, hn⟩ := ih hF.2
    obtain ⟨k, rfl⟩ := (he ▸ hF.1 : x ∈ range e)
    refine ⟨max n (k + 1), Finset.insert_subset (Finset.mem_image_of_mem _ (by simp)) ?_⟩
    exact hn.trans (Finset.image_subset_image (Finset.range_subset_range.mpr (le_max_left _ _)))

/-- An increasing sequence of finite sets exhausting the ordinals below a stage. -/
def fin (a : I) : ℕ → Finset I := (exists_exhaustion a).choose

theorem fin_mono (a : I) : Monotone (fin a) := (exists_exhaustion a).choose_spec.1

theorem fin_subset (a : I) (n : ℕ) : ↑(fin a n) ⊆ Iio a := (exists_exhaustion a).choose_spec.2.1 n

theorem exists_subset_fin {a : I} {F : Finset I} (h : ↑F ⊆ Iio a) : ∃ n, F ⊆ fin a n :=
  (exists_exhaustion a).choose_spec.2.2 F h

/-- Stages at which a sequence of requests is guessed. -/
def IsCover : Guess → Prop
  | .ladder _ _ => False
  | .covers _ => True

/-- Whether the request concerns compact sets or finite sets. -/
def Mode : Guess → Prop
  | .ladder _ _ => False
  | .covers V => ∅ ∈ V (Nat.pair 0 0)

open scoped Classical in
/-- The radius read off from a guess. -/
def radius (g : Guess) (a : I) (n : ℕ) : ℕ :=
  match g with
  | .ladder _ _ => 0
  | .covers V => if h : ∃ k, ↑(fin a n) ∈ V (Nat.pair (n + 1) k) then h.choose else 0

/-- The partial choice made at a stage. -/
def sel (g : I → Guess) (H : I → Row) (a : I) (n : ℕ) : Set I :=
  span (Mode (g a)) H (fin a n) ∪ {x | a ≤ x ∧ (H x).r ∈ ball n (radius (g a) a n)}

/-- Infinitely many of the partial choices capture any finite set of earlier indices. -/
def Good (g : I → Guess) (H : I → Row) (a b : I) : Prop :=
  ∀ F : Finset I, ↑F ⊆ Iio b → ∀ N, ∃ n ≥ N, span (Mode (g a)) H F ⊆ sel g H a n

/-- The requirements on a support. -/
structure Support (g : I → Guess) (H : I → Row) (b : I) (A : Set I) (c : ℕ) : Prop where
  below : A ⊆ Iio b
  thin : ∀ i < b, (A ∩ Iio i).Finite
  conv : ∀ ε > 0, {x ∈ A | ε ≤ |(H x).r - q c|}.Finite
  hit : ∀ n B, g b = .ladder n B → IsSuccLimit b → B ⊆ Iio b →
    (∀ i < b, ∀ ε > 0, ∃ x ∈ B, i < x ∧ |(H x).r - q n| < ε) → c = n ∧ A ⊆ B ∧ A.Infinite
  keep : ∀ a ≤ b, IsCover (g a) → Good g H a b → ∀ F : Finset I, ↑F ⊆ Iio b → ∀ N, ∃ n ≥ N,
    span (Mode (g a)) H F ∪ A ⊆ sel g H a n

/-- The requirements on a new real number. -/
structure Point (g : I → Guess) (N : I → ClosedNowhereDense ℝ) (H : I → Row) (b : I)
    (A : Set I) (r : ℝ) : Prop where
  ne_q : ∀ n, r ≠ q n
  ne : ∀ i < b, r ≠ (H i).r
  avoid : ∀ i ≤ b, r ∉ (N i).val
  keep : ∀ a ≤ b, IsCover (g a) → Good g H a b → ∀ F : Finset I, ↑F ⊆ Iio b → ∀ N, ∃ n ≥ N,
    span (Mode (g a)) H F ∪ A ⊆ sel g H a n ∧ r ∈ ball n (radius (g a) a n)

theorem countable_finsets {S : Set I} (hS : S.Countable) : {F : Finset I | ↑F ⊆ S}.Countable :=
  ((countable_ofPred_finite_subset hS).preimage Finset.coe_injective).mono fun F hF ↦
    (show (↑F : Set I).Finite ∧ ↑F ⊆ S from ⟨F.finite_toSet, hF⟩)

private theorem countable_sub (b : I) : Countable {F : Finset I // ↑F ⊆ Iio b} :=
  (countable_finsets (to_countable (Iio b))).to_subtype

private theorem support_empty {g : I → Guess} {H : I → Row} {b : I} (c : ℕ)
    (h : ∀ n B, g b = .ladder n B → IsSuccLimit b → B ⊆ Iio b →
      ¬∀ i < b, ∀ ε > 0, ∃ x ∈ B, i < x ∧ |(H x).r - q n| < ε) : Support g H b ∅ c where
  below := empty_subset _
  thin := by simp
  conv := by simp
  hit n B hg hb hB hc := (h n B hg hb hB hc).elim
  keep a _ _ hG F hF N := by simpa using hG F hF N

private theorem support_ladder {g : I → Guess} {H : I → Row} {b : I} {n : ℕ} {B : Set I}
    (hg : g b = .ladder n B) (hb : IsSuccLimit b) (hB : B ⊆ Iio b)
    (hc : ∀ i < b, ∀ ε > 0, ∃ x ∈ B, i < x ∧ |(H x).r - q n| < ε) :
    ∃ A, Support g H b A n := by
  classical
  -- the requirements, listed in a sequence
  let T := {a : I // a < b ∧ Good g H a b} × {F : Finset I // ↑F ⊆ Iio b} × ℕ
  have : Countable (Iio b) := to_countable _
  have : Countable {a : I // a < b ∧ Good g H a b} :=
    Function.Injective.countable (f := fun a ↦ (⟨a.val, a.property.1⟩ : Iio b)) fun x y h ↦
      Subtype.ext (Subtype.mk.inj h)
  have := countable_sub b
  obtain ⟨t, ht⟩ := exists_surjective_nat (Option T)
  have : Nonempty (Iio b) := ⟨⟨⊥, hb.bot_lt⟩⟩
  obtain ⟨u, hu⟩ := exists_surjective_nat (Iio b)
  let State := {D : Finset I // ↑D ⊆ Iio b} × ℕ × Iio b
  have step (k : ℕ) (s : State) : ∃ (x : I) (m : ℕ) (y : Iio b), x ∈ B ∧
      s.2.1 ≤ m ∧ k ≤ m ∧ s.2.2 ≤ y ∧ u k ≤ y ∧ y.val < x ∧ |(H x).r - q n| < 1 / (m + 1) ∧
      ∀ T', t k = some T' → ∃ j ≥ T'.2.2,
        span (Mode (g T'.1.val)) H (T'.2.1.val ∪ s.1.val) ⊆ sel g H T'.1.val j ∧
        ∀ z, y.val < z → |(H z).r - q n| < 1 / (m + 1) → z ∈ sel g H T'.1.val j := by
    have aux : ∃ (m : ℕ) (y : Iio b), ∀ T', t k = some T' → ∃ j ≥ T'.2.2,
        span (Mode (g T'.1.val)) H (T'.2.1.val ∪ s.1.val) ⊆ sel g H T'.1.val j ∧
          ∀ (z : I) (e : ℝ), e ≤ 1 / (m + 1) → y.val ≤ z → |(H z).r - q n| < e →
            z ∈ sel g H T'.1.val j := by
      rcases h : t k with _ | ⟨⟨a, ha, hG⟩, ⟨F, hF⟩, N⟩
      · exact ⟨0, s.2.2, by simp⟩
      obtain ⟨j, hj, hs⟩ := hG (F ∪ s.1.val) (by
        rw [Finset.coe_union]; exact union_subset hF s.1.property) (max N n)
      refine ⟨radius (g a) a j, ⟨a, ha⟩, ?_⟩
      rintro _ ⟨rfl⟩
      exact ⟨j, (le_max_left _ _).trans hj, hs, fun z e he hz hr ↦
        Or.inr ⟨hz, mem_ball ((le_max_right _ _).trans hj) (hr.trans_le he)⟩⟩
    obtain ⟨m, y, h⟩ := aux
    let m' := max m (max s.2.1 k)
    let y' := max y (max s.2.2 (u k))
    obtain ⟨x, hxB, hyx, hx⟩ := hc y' y'.property (1 / (m' + 1)) (by positivity)
    refine ⟨x, m', y', hxB, (le_max_left _ _).trans (le_max_right _ _),
      (le_max_right _ _).trans (le_max_right _ _), (le_max_left _ _).trans (le_max_right _ _),
      (le_max_right _ _).trans (le_max_right _ _), hyx, hx, fun T' hT ↦ ?_⟩
    obtain ⟨j, hj, hs, hz⟩ := h T' hT
    refine ⟨j, hj, hs, fun z hyz hr ↦ hz z _ ?_ ?_ hr⟩
    · have : m ≤ m' := le_max_left _ _
      gcongr
    · exact (show y.val ≤ y'.val from le_max_left y _).trans hyz.le
  choose x m y hxB hm hk hy hu' hyx hx hT using step
  let next (k : ℕ) (s : State) : State := ⟨⟨insert (x k s) s.1.val, by
    rw [Finset.coe_insert]
    exact insert_subset (hB (hxB k s)) s.1.property⟩, m k s, y k s⟩
  let s : ℕ → State := Nat.rec ⟨⟨∅, by simp⟩, 0, u 0⟩ next
  have hs (k : ℕ) : s (k + 1) = next k (s k) := rfl
  let z (k : ℕ) : I := x k (s k)
  have hD (k : ℕ) (w : I) : w ∈ (s k).1.val ↔ ∃ j < k, w = z j := by
    induction k with
    | zero => simp [s]
    | succ k ih =>
      rw [hs]
      simp only [next, Finset.mem_insert, ih, Nat.lt_succ_iff_lt_or_eq]
      constructor
      · rintro (rfl | ⟨j, hj, rfl⟩)
        · exact ⟨k, Or.inr rfl, rfl⟩
        · exact ⟨j, Or.inl hj, rfl⟩
      · rintro ⟨j, hj | rfl, rfl⟩
        · exact Or.inr ⟨j, hj, rfl⟩
        · exact Or.inl rfl
  have hmono : Monotone fun k ↦ (s k).2.1 := monotone_nat_of_le_succ fun k ↦ hm k (s k)
  have hymono : Monotone fun k ↦ (s k).2.2 := monotone_nat_of_le_succ fun k ↦ hy k (s k)
  have hlow {k j : ℕ} (h : k ≤ j) : (s (k + 1)).2.2 < z j :=
    (show (s (k + 1)).2.2.val ≤ (s (j + 1)).2.2.val from hymono (Nat.succ_le_succ h)).trans_lt
      (hyx j (s j))
  have hrad {k j : ℕ} (h : k ≤ j) : |(H (z j)).r - q n| < 1 / ((s (k + 1)).2.1 + 1) := by
    refine (hx j (s j)).trans_le ?_
    have : (s (k + 1)).2.1 ≤ (s (j + 1)).2.1 := hmono (Nat.succ_le_succ h)
    change 1 / (((s (j + 1)).2.1 : ℝ) + 1) ≤ _
    gcongr
  have hcof (i : I) (hi : i < b) : ∃ k, ∀ j ≥ k, i < z j := by
    obtain ⟨k, hk⟩ := hu ⟨i, hi⟩
    refine ⟨k, fun j hj ↦ lt_of_le_of_lt ?_ (hlow hj)⟩
    have := hu' k (s k)
    rw [hk] at this
    exact this
  have hsub : range z ⊆ B := range_subset_iff.mpr fun k ↦ hxB k (s k)
  have hthin (i : I) (hi : i < b) : (range z ∩ Iio i).Finite := by
    obtain ⟨k, hk⟩ := hcof i hi
    refine ((finite_Iio k).image z).subset ?_
    rintro _ ⟨⟨j, rfl⟩, hj⟩
    exact ⟨j, lt_of_not_ge fun h ↦ lt_asymm hj (hk j h), rfl⟩
  refine ⟨range z, hsub.trans hB, hthin, fun ε hε ↦ ?_, ?_, ?_⟩
  · obtain ⟨k, hk'⟩ := exists_nat_one_div_lt hε
    refine ((finite_Iio k).image z).subset ?_
    rintro _ ⟨⟨j, rfl⟩, hj⟩
    refine ⟨j, lt_of_not_ge fun h ↦ hj.not_gt (((hrad h).trans_le ?_).trans hk'), rfl⟩
    have := hk k (s k)
    change k ≤ (s (k + 1)).2.1 at this
    gcongr
  · intro n' B' hg' _ _ _
    cases hg.symm.trans hg'
    refine ⟨rfl, hsub, fun hf ↦ ?_⟩
    obtain ⟨i, hi, hmax⟩ := hf.exists_maximal (range_nonempty z)
    obtain ⟨k, hk⟩ := hcof i (hB (hsub hi))
    exact (hk k le_rfl).not_ge (hmax (mem_range_self k) (hk k le_rfl).le)
  · intro a ha hcov hG F hF N
    have hab : a < b := ha.lt_of_ne fun h ↦ by rw [h, hg] at hcov; exact hcov
    obtain ⟨k, hk⟩ := ht (some (⟨a, hab, hG⟩, ⟨F, hF⟩, N))
    obtain ⟨j, hj, hs', hz⟩ := hT k (s k) _ hk
    refine ⟨j, hj, union_subset ((span_mono Finset.subset_union_left).trans hs') ?_⟩
    rintro _ ⟨i, rfl⟩
    rcases lt_or_ge i k with h | h
    · exact hs' (mem_span (Finset.mem_union_right _ ((hD k _).mpr ⟨i, h, rfl⟩)))
    · exact hz (z i) (hlow h) (show _ < 1 / ((m k (s k) : ℝ) + 1) from hrad h)

theorem exists_support (g : I → Guess) (H : I → Row) (b : I) :
    ∃ A c, Support g H b A c := by
  by_cases h : ∃ n B, g b = .ladder n B ∧ IsSuccLimit b ∧ B ⊆ Iio b ∧
      ∀ i < b, ∀ ε > 0, ∃ x ∈ B, i < x ∧ |(H x).r - q n| < ε
  · obtain ⟨n, B, hg, hb, hB, hc⟩ := h
    obtain ⟨A, hA⟩ := support_ladder hg hb hB hc
    exact ⟨A, n, hA⟩
  · push Not at h
    refine ⟨∅, 0, support_empty 0 fun n B hg hb hB hc ↦ ?_⟩
    obtain ⟨i, hi, ε, hε, hn⟩ := h n B hg hb hB
    obtain ⟨x, hx, hix, hr⟩ := hc i hi ε hε
    exact (hn x hx hix).not_gt hr

theorem exists_point (g : I → Guess) (N : I → ClosedNowhereDense ℝ) (H : I → Row)
    (b : I) {A : Set I} {c : ℕ} (hA : Support g H b A c) : ∃ r, Point g N H b A r := by
  classical
  have hcb : (Iic b).Countable := by
    obtain ⟨d, hd⟩ := exists_gt b
    exact (to_countable (Iio d)).mono (Iic_subset_Iio.mpr hd)
  let T := {a : I // a ≤ b ∧ IsCover (g a) ∧ Good g H a b} × {F : Finset I // ↑F ⊆ Iio b} × ℕ
  have : Countable (Iic b) := hcb.to_subtype
  have : Countable (Iio b) := to_countable _
  have : Countable {a : I // a ≤ b ∧ IsCover (g a) ∧ Good g H a b} :=
    Function.Injective.countable (f := fun a ↦ (⟨a.val, a.property.1⟩ : Iic b)) fun x y h ↦
      Subtype.ext (Subtype.mk.inj h)
  have := countable_sub b
  let U (t : T) : Set ℝ :=
    ⋃ n ∈ {n | t.2.2 ≤ n ∧ span (Mode (g t.1.val)) H t.2.1.val ∪ A ⊆ sel g H t.1.val n},
    ball n (radius (g t.1.val) t.1.val n)
  have hUo (t : T) : IsOpen (U t) := isOpen_biUnion fun n _ ↦ isOpen_ball _ _
  have hUd (t : T) : Dense (U t) := by
    refine q_dense.mono ?_
    rintro _ ⟨c, rfl⟩
    obtain ⟨n, hn, hs⟩ := hA.keep t.1.val t.1.property.1 t.1.property.2.1 t.1.property.2.2
      t.2.1.val t.2.1.property (max t.2.2 c)
    exact mem_iUnion₂.mpr ⟨n, ⟨(le_max_left _ _).trans hn, hs⟩,
      q_mem_ball ((le_max_right _ _).trans hn)⟩
  let J := T ⊕ ℕ ⊕ Iio b ⊕ Iic b
  let V : J → Set ℝ := Sum.elim U (Sum.elim (fun n ↦ {q n}ᶜ)
    (Sum.elim (fun i ↦ {(H i).r}ᶜ) (fun i ↦ (N i).valᶜ)))
  have hVo : ∀ j, IsOpen (V j) := by
    rintro (t | n | i | i)
    · exact hUo t
    · exact isClosed_singleton.isOpen_compl
    · exact isClosed_singleton.isOpen_compl
    · exact (N i).property.1.isOpen_compl
  have hVd : ∀ j, Dense (V j) := by
    rintro (t | n | i | i)
    · exact hUd t
    · exact dense_compl_singleton _
    · exact dense_compl_singleton _
    · exact (isClosed_isNowhereDense_iff_compl.mp (N i).property).2
  obtain ⟨r, hr⟩ := (dense_iInter_of_isOpen hVo hVd).nonempty
  rw [mem_iInter] at hr
  refine ⟨r, fun n ↦ hr (.inr (.inl n)), fun i hi ↦ hr (.inr (.inr (.inl ⟨i, hi⟩))),
    fun i hi ↦ hr (.inr (.inr (.inr ⟨i, hi⟩))), fun a ha hcov hG F hF M ↦ ?_⟩
  obtain ⟨n, ⟨hn, hs⟩, h⟩ := mem_iUnion₂.mp (hr (.inl (⟨a, ha, hcov, hG⟩, ⟨F, hF⟩, M)))
  exact ⟨n, hn, hs, h⟩

/-- The requirements on a row. -/
def Step (g : I → Guess) (N : I → ClosedNowhereDense ℝ) (b : I) (H : I → Row)
    (x : Row) : Prop := Support g H b x.A x.c ∧ Point g N H b x.A x.r

theorem exists_step (g : I → Guess) (N : I → ClosedNowhereDense ℝ) (b : I)
    (H : I → Row) : ∃ x, Step g N b H x := by
  obtain ⟨A, c, hA⟩ := exists_support g H b
  obtain ⟨r, hr⟩ := exists_point g N H b hA
  exact ⟨⟨r, A, c⟩, hA, hr⟩

open scoped Classical in
/-- The rows below a stage, extended by a default value. -/
def cut (b : I) (H : I → Row) (i : I) : Row := if i < b then H i else default

/-- The rows of the construction. -/
def rows (g : I → Guess) (N : I → ClosedNowhereDense ℝ) : I → Row := by
  classical
  exact wellFounded_lt.fix fun b f ↦
    (exists_step g N b fun i ↦ if h : i < b then f i h else default).choose

theorem rows_step (g : I → Guess) (N : I → ClosedNowhereDense ℝ) (b : I) :
    Step g N b (cut b (rows g N)) (rows g N b) := by
  classical
  have : rows g N b = (exists_step g N b (cut b (rows g N))).choose := by
    rw [rows, WellFounded.fix_eq]
    rfl
  rw [this]
  exact (exists_step g N b _).choose_spec

section Facts

variable {g : I → Guess} {N : I → ClosedNowhereDense ℝ}

local notation "R" => rows g N

private theorem cut_of_lt {b i : I} (h : i < b) : cut b R i = R i := ite_eq_left h

private theorem below (b : I) : (R b).A ⊆ Iio b := (rows_step g N b).1.below

private theorem span_cut {m : Prop} {b : I} {F : Finset I} (hF : ↑F ⊆ Iio b) :
    span m (cut b R) F = span m R F :=
  iUnion₂_congr fun i hi ↦ by rw [cut_of_lt (hF hi)]

private theorem span_below {m : Prop} {b : I} {F : Finset I} (hF : ↑F ⊆ Iio b) :
    span m R F ⊆ Iio b :=
  iUnion₂_subset fun i hi ↦ insert_subset (hF hi) fun _ hx ↦
    (show _ < i from below i hx.1).trans (hF hi)

private theorem sel_cut {a b : I} (h : a ≤ b) (n : ℕ) {S : Set I} (hS : S ⊆ Iio b) :
    S ⊆ sel g (cut b R) a n ↔ S ⊆ sel g R a n := by
  refine forall₂_congr fun x hx ↦ ?_
  simp only [sel, mem_union, mem_ofPred_eq, span_cut ((fin_subset a n).trans (Iio_subset_Iio h)),
    cut_of_lt (hS hx)]

private theorem good_cut {a b : I} (h : a ≤ b) : Good g (cut b R) a b ↔ Good g R a b := by
  refine forall₂_congr fun F hF ↦ forall_congr' fun M ↦ exists_congr fun n ↦
    and_congr_right fun _ ↦ ?_
  rw [span_cut hF, sel_cut h n (span_below hF)]

private theorem quiet (a : I) : Good g R a a := by
  intro F hF M
  obtain ⟨n, hn⟩ := exists_subset_fin hF
  exact ⟨max n M, le_max_right _ _, (span_mono (hn.trans (fin_mono a (le_max_left _ _)))).trans
    subset_union_left⟩

private theorem good {a : I} (h : IsCover (g a)) (b : I) : Good g R a b := by
  classical
  induction b using WellFoundedLT.induction with
  | ind b ih =>
    intro F hF M
    rcases F.eq_empty_or_nonempty with rfl | hne
    · exact ⟨M, le_rfl, by simp [span]⟩
    let d := F.max' hne
    have hd : d ∈ F := F.max'_mem hne
    rcases lt_or_ge d a with hda | hda
    · exact quiet a F (fun x hx ↦ (F.le_max' x hx).trans_lt hda) M
    have hE : ↑(F.erase d) ⊆ Iio d := fun x hx ↦
      (F.le_max' x (Finset.mem_of_mem_erase hx)).lt_of_ne (Finset.ne_of_mem_erase hx)
    obtain ⟨n, hn, hs, hr⟩ := (rows_step g N d).2.keep a hda h ((good_cut hda).mpr (ih d (hF hd)))
      _ hE M
    rw [span_cut hE, sel_cut hda n (union_subset (span_below hE) (below d))] at hs
    refine ⟨n, hn, iUnion₂_subset fun i hi ↦ ?_⟩
    rcases eq_or_ne i d with rfl | hid
    · exact insert_subset (Or.inr ⟨hda, hr⟩) ((sep_subset _ _).trans (subset_union_right.trans hs))
    · exact (subset_biUnion_of_mem (u := fun i ↦ insert i {x ∈ (R i).A | Mode (g a)})
        (Finset.mem_coe.mpr (Finset.mem_erase.mpr ⟨hid, hi⟩))).trans (subset_union_left.trans hs)

end Facts

/-- Real numbers and supports with the combinatorial properties used below. -/
structure System where
  /-- The real numbers. -/
  r : I → ℝ
  /-- The supports. -/
  A : I → Set I
  /-- The support of index `i` converges to `q (c i)`. -/
  c : I → ℕ
  below : ∀ i, A i ⊆ Iio i
  thin : ∀ i, ∀ j < i, (A i ∩ Iio j).Finite
  conv : ∀ i, ∀ ε > 0, {x ∈ A i | ε ≤ |r x - q (c i)|}.Finite
  ne_q : ∀ i n, r i ≠ q n
  inj : Function.Injective r
  luzin : ∀ M : Set ℝ, IsMeagre M → {i | r i ∈ M}.Countable
  large : ∀ (B : Set I) (n : ℕ), (∀ ε > 0, ¬{x ∈ B | |r x - q n| < ε}.Countable) →
    ∃ i, c i = n ∧ A i ⊆ B ∧ (A i).Infinite
  /-- Selections of partial choices, for finite unions of supports or for finite sets. -/
  choose : ∀ (m : Prop) (k : ℕ → Finset I → ℕ) (b : ℕ → Finset I → I), ∃ F : ℕ → Finset I,
    ∀ (G : Finset I) (M : ℕ), ∃ n ≥ M, ⋃ i ∈ G, insert i {x ∈ A i | m} ⊆
      (⋃ i ∈ F n, insert i {x ∈ A i | m}) ∪ {x | b n (F n) ≤ x ∧ r x ∈ ball n (k n (F n))}

private theorem countable_lists (b : I) : {F : Finset I | ↑F ⊆ Iic b}.Countable := by
  have hc : (Iic b).Countable := by
    obtain ⟨d, hd⟩ := exists_gt b
    exact (to_countable (Iio d)).mono (Iic_subset_Iio.mpr hd)
  exact countable_finsets hc

private theorem exists_enumeration (h : Diamond) :
    ∃ N : I → ClosedNowhereDense ℝ, Function.Surjective N := by
  have : Nonempty (ClosedNowhereDense ℝ) := ⟨⟨∅, isClosed_empty, by simp [IsNowhereDense]⟩⟩
  have hc : Cardinal.mk (ClosedNowhereDense ℝ) ≤ Cardinal.mk I := by
    refine LuzinCH.cardinal_closedNowhereDense.trans ?_
    rw [h.continuum_hypothesis]
    have : Cardinal.mk I = Cardinal.aleph 1 := by
      simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
    exact this.ge
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Diamond gives a system. -/
theorem exists_system (h : Diamond) : Nonempty System := by
  classical
  obtain ⟨o⟩ := exists_oracle h
  obtain ⟨N, hN⟩ := exists_enumeration h
  let H := rows o.g N
  have hst := rows_step o.g N
  have hne {i j : I} (hij : i < j) : (H j).r ≠ (H i).r := by
    have := (hst j).2.ne i hij
    rwa [cut_of_lt hij] at this
  refine ⟨⟨fun i ↦ (H i).r, fun i ↦ (H i).A, fun i ↦ (H i).c, below, fun i ↦ (hst i).1.thin,
    fun i ε hε ↦ ?_, fun i ↦ (hst i).2.ne_q, fun i j hij ↦ ?_, fun M hM ↦ ?_, fun B n hB ↦ ?_,
    fun m k b ↦ ?_⟩⟩
  · refine ((hst i).1.conv ε hε).subset ?_
    rintro x ⟨hx, hr⟩
    exact ⟨hx, by rwa [cut_of_lt (below i hx)]⟩
  · rcases lt_trichotomy i j with h | h | h
    · exact (hne h hij.symm).elim
    · exact h
    · exact (hne h hij).elim
  · obtain ⟨S, hS, hSc, hSM⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hM
    refine (hSc.biUnion (t := fun s _ ↦ {i : I | (H i).r ∈ closure s})
      fun s hs ↦ ?_).mono fun i hi ↦ ?_
    · obtain ⟨j, hj⟩ := hN ⟨closure s, isClosed_closure, (hS s hs).closure⟩
      refine (to_countable (Iio j)).mono fun i hi ↦
        mem_Iio.mpr (lt_of_not_ge fun hji ↦ ?_)
      have := (hst i).2.avoid j hji
      rw [hj] at this
      exact this hi
    · obtain ⟨s, hs, his⟩ := hSM hi
      exact mem_iUnion₂.mpr ⟨s, hs, subset_closure his⟩
  · have hex (i : I) (m : ℕ) : ∃ x ∈ B, i < x ∧ |(H x).r - q n| < 1 / (m + 1) := by
      obtain ⟨i', hi⟩ := exists_gt i
      obtain ⟨x, hx, hix⟩ := isCofinal_of_uncountable (hB (1 / (m + 1)) (by positivity)) i'
      exact ⟨x, hx.1, hi.trans_le hix, hx.2⟩
    choose x hxB hix hxr using hex
    choose f hf using fun i ↦ exists_bound_of_countable (countable_range (x i))
    obtain ⟨a, hl, hc, hg⟩ := o.ladder n B f
    obtain ⟨he, hs, hi⟩ := (hst a).1.hit n _ hg hl inter_subset_right fun i hi ε hε ↦ by
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
      have hxa : x i m < a := (hf i (mem_range_self m)).trans (hc i hi)
      exact ⟨x i m, ⟨hxB i m, hxa⟩, hix i m, by rw [cut_of_lt hxa]; exact (hxr i m).trans hm⟩
    exact ⟨a, he, hs.trans inter_subset_left, hi⟩
  · let U (l : ℕ) : Set (Set I) := {s | (l.unpair.1 = 0 ∧ s = ∅ ∧ m) ∨
      ∃ n, l.unpair.1 = n + 1 ∧ ∃ F : Finset I, ↑F = s ∧ k n F = l.unpair.2}
    have hU (l : ℕ) (s) (hs : s ∈ U l) : s.Countable := by
      obtain ⟨-, rfl, -⟩ | ⟨n, -, F, rfl, -⟩ := hs
      · exact countable_empty
      · exact F.countable_toSet
    have hbd (i : I) : ∃ d : I, (∀ (n : ℕ) (F : Finset I), ↑F ⊆ Iic i →
        o.code (Nat.pair (n + 1) (k n F)) ↑F < d ∧ b n F < d) ∧ o.code (Nat.pair 0 0) ∅ < d := by
      obtain ⟨d, hd⟩ := exists_bound_of_countable ((countable_iUnion fun n : ℕ ↦
        (countable_lists i).biUnion
          (t := fun F _ ↦ {o.code (Nat.pair (n + 1) (k n F)) ↑F, b n F})
          fun F _ ↦ (toFinite _).countable).insert (o.code (Nat.pair 0 0) ∅))
      refine ⟨d, fun n F hF ↦ ⟨hd (Or.inr ?_), hd (Or.inr ?_)⟩, hd (Or.inl rfl)⟩
      · exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨F, hF, Or.inl rfl⟩⟩
      · exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨F, hF, Or.inr rfl⟩⟩
    choose d hd hd' using hbd
    obtain ⟨a, V, hl, hc, hg, hVU, hV⟩ := o.covers U hU d
    have hcov : IsCover (o.g a) := by rw [hg]; trivial
    have hbound (n : ℕ) : o.code (Nat.pair (n + 1) (k n (fin a n))) ↑(fin a n) < a ∧
        b n (fin a n) < a := by
      obtain ⟨i, hia, hi⟩ : ∃ i < a, ↑(fin a n) ⊆ Iic i := by
        rcases (fin a n).eq_empty_or_nonempty with he | hne
        · exact ⟨⊥, hl.bot_lt, by simp [he]⟩
        · exact ⟨(fin a n).max' hne, fin_subset a n ((fin a n).max'_mem hne),
            fun x hx ↦ (fin a n).le_max' x hx⟩
      exact ⟨((hd i n _ hi).1).trans (hc i hia), ((hd i n _ hi).2).trans (hc i hia)⟩
    have hmode : Mode (o.g a) = m := by
      rw [hg]
      refine propext ⟨fun h ↦ ?_, fun h ↦ ?_⟩
      · obtain ⟨-, -, hm⟩ | ⟨n, hn, -⟩ := hVU _ h
        · exact hm
        · simp at hn
      · exact hV _ _ (Or.inl ⟨by simp, rfl, h⟩) ((hd' ⊥).trans (hc ⊥ hl.bot_lt))
    have hrad (n : ℕ) : radius (o.g a) a n = k n (fin a n) := by
      have hex : ∃ j, ↑(fin a n) ∈ V (Nat.pair (n + 1) j) :=
        ⟨_, hV _ _ (Or.inr ⟨n, by simp, fin a n, rfl, by simp⟩) (hbound n).1⟩
      rw [hg]
      simp only [radius, dite_eq_left hex]
      obtain ⟨hn, -⟩ | ⟨n', hn, F, hF, hk⟩ := hVU _ hex.choose_spec
      · simp at hn
      rw [Finset.coe_injective hF] at hk
      obtain rfl : n = n' := by simpa using hn
      simpa using hk.symm
    refine ⟨fin a, fun G M ↦ ?_⟩
    obtain ⟨j, hj⟩ := exists_bound_of_countable G.countable_toSet
    obtain ⟨n, hn, hs⟩ := good hcov j G hj M
    rw [sel, hmode] at hs
    refine ⟨n, hn, hs.trans (union_subset_union_right _ ?_)⟩
    rintro x ⟨hx, hr⟩
    exact ⟨(hbound n).2.le.trans hx, hrad n ▸ hr⟩

end TopologyByExample.LuzinLadders
