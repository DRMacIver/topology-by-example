/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.3: convex polygons in general position

For every positive `n` there is a number `N` such that any `N` points of the plane, no three collinear,
contain `n` points in convex position. The number `N` is a natural number, the points are elements of
`EuclideanSpace ℝ (Fin 2)` forming a finite set `P` with `P.ncard = N`, and "no three collinear" and
"the vertices of a convex polygon" are the glossary notions `NoThreeCollinear` and `IsConvexPolygonVertices`.
The proof follows the book. A private finite Ramsey theorem for two-coloured triples supplies a large
homogeneous set of indices; the orientation of the corresponding points is constant on it, and a
point of such a configuration cannot lie in the convex hull of the others. The Ramsey argument is
carried out in full here rather than cited from the Ramsey corollary of the chapter.

No parts of the item are deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-! ### Helper: finite Ramsey theorem for `Bool`-coloured finite sets of naturals -/

/-- A colouring is homogeneous on `H` in size `k` when all `k`-element subsets of `H` share one colour. -/
private def Homog (c : Finset ℕ → Bool) (k : ℕ) (H : Finset ℕ) : Prop :=
  ∃ c0 : Bool, ∀ x ⊆ H, x.card = k → c x = c0

/-- Base case of the Ramsey induction: the empty set is the only subset of size `0`. -/
private theorem ramsey_Q_zero (m : ℕ) :
    ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), B ≤ S.card →
      ∃ H ⊆ S, H.card = m ∧ Homog c 0 H := by
  refine ⟨m, fun c S hS => ?_⟩
  obtain ⟨H, hHS, hHcard⟩ := Finset.exists_subset_card_eq hS
  refine ⟨H, hHS, hHcard, c ∅, fun x _ hx => ?_⟩
  rw [Finset.card_eq_zero] at hx
  rw [hx]

/-- The empty-family case of the Ramsey step: the invariant is vacuous on the empty set. -/
private theorem ramsey_P_zero (k : ℕ) :
    ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), B ≤ S.card →
      ∃ V ⊆ S, V.card = 0 ∧ ∃ f : ℕ → Bool, ∀ v ∈ V, ∀ x ⊆ V, x.card = k →
        (∀ y ∈ x, v < y) → c (insert v x) = f v := by
  refine ⟨0, fun c S _ => ⟨∅, Finset.empty_subset _, rfl, fun _ => false, ?_⟩⟩
  intro v hv
  simp at hv

/-- One step of the vertex-chain construction: from a large set, take its least vertex `v`,
find a large homogeneous set above `v` for the colouring `x ↦ c (insert v x)`, and recurse. -/
private theorem ramsey_P_succ (k : ℕ)
    (hQ : ∀ m : ℕ, ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), B ≤ S.card →
      ∃ H ⊆ S, H.card = m ∧ Homog c k H)
    (t : ℕ) (Bt : ℕ)
    (hBt : ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), Bt ≤ S.card →
      ∃ V ⊆ S, V.card = t ∧ ∃ f : ℕ → Bool, ∀ v ∈ V, ∀ x ⊆ V, x.card = k →
        (∀ y ∈ x, v < y) → c (insert v x) = f v) :
    ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), B ≤ S.card →
      ∃ V ⊆ S, V.card = t + 1 ∧ ∃ f : ℕ → Bool, ∀ v ∈ V, ∀ x ⊆ V, x.card = k →
        (∀ y ∈ x, v < y) → c (insert v x) = f v := by
  classical
  obtain ⟨BQ, hBQ⟩ := hQ Bt
  refine ⟨BQ + 1, fun c S hS => ?_⟩
  have hne : S.Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨v, hvS, hvmin⟩ : ∃ v ∈ S, ∀ u ∈ S, v ≤ u :=
    ⟨S.min' hne, S.min'_mem hne, fun u hu => S.min'_le u hu⟩
  have hcard' : BQ ≤ (S.erase v).card := by
    rw [Finset.card_erase_of_mem hvS]; omega
  obtain ⟨H1, hH1S, hH1card, c0, hc0⟩ := hBQ (fun x => c (insert v x)) (S.erase v) hcard'
  obtain ⟨V', hV'H1, hV'card, f', hf'⟩ := hBt c H1 (by omega)
  have hvH1 : v ∉ H1 := fun h => by simpa using hH1S h
  have hvV' : v ∉ V' := fun h => hvH1 (hV'H1 h)
  have hsub : insert v V' ⊆ S := by
    intro u hu
    rcases Finset.mem_insert.1 hu with h | h
    · rw [h]; exact hvS
    · exact Finset.mem_of_mem_erase (hH1S (hV'H1 h))
  refine ⟨insert v V', hsub, ?_, fun u => if u = v then c0 else f' u, ?_⟩
  · rw [Finset.card_insert_of_notMem hvV', hV'card]
  · intro u hu x hxV hxk hgt
    have hvx : v ∉ x := by
      intro h
      by_cases huv : u = v
      · exact lt_irrefl v (huv ▸ hgt v h)
      · have hvu : v < u := lt_of_le_of_ne (hvmin u (hsub hu)) (Ne.symm huv)
        exact absurd (hgt v h) (lt_asymm hvu)
    have hxV' : x ⊆ V' := by
      intro y hy
      rcases Finset.mem_insert.1 (hxV hy) with h | h
      · exact absurd (h ▸ hy) hvx
      · exact h
    by_cases huv : u = v
    · simp only [huv, ↓reduceIte]
      exact hc0 x (hxV'.trans hV'H1) hxk
    · have hu' : u ∈ V' := (Finset.mem_insert.1 hu).resolve_left huv
      simp only [huv, ↓reduceIte]
      exact hf' u hu' x hxV' hxk hgt

/-- The Ramsey bound for `k`-subsets, for every target size (induction on `k`). -/
private theorem ramsey_P_all (k : ℕ)
    (hQ : ∀ m : ℕ, ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), B ≤ S.card →
      ∃ H ⊆ S, H.card = m ∧ Homog c k H) :
    ∀ t : ℕ, ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ), B ≤ S.card →
      ∃ V ⊆ S, V.card = t ∧ ∃ f : ℕ → Bool, ∀ v ∈ V, ∀ x ⊆ V, x.card = k →
        (∀ y ∈ x, v < y) → c (insert v x) = f v := by
  intro t
  induction t with
  | zero => exact ramsey_P_zero k
  | succ t ih =>
    obtain ⟨Bt, hBt⟩ := ih
    exact ramsey_P_succ k hQ t Bt hBt

/-- Finite Ramsey theorem for `Bool`-colourings of finite sets of naturals. -/
private theorem ramsey_Q (k : ℕ) : ∀ m : ℕ, ∃ B : ℕ, ∀ (c : Finset ℕ → Bool) (S : Finset ℕ),
    B ≤ S.card → ∃ H ⊆ S, H.card = m ∧ Homog c k H := by
  induction k with
  | zero => exact ramsey_Q_zero
  | succ k ih =>
    intro m
    have hP := ramsey_P_all k ih
    obtain ⟨B, hB⟩ := hP (m * 2)
    refine ⟨B, fun c S hS => ?_⟩
    obtain ⟨V, hVS, hVcard, f, hf⟩ := hB c S hS
    obtain ⟨y, -, hy⟩ := Finset.exists_le_card_fiber_of_mul_le_card_of_maps_to
      (s := V) (t := (Finset.univ : Finset Bool)) (f := f) (n := m)
      (fun _ _ => Finset.mem_univ _) Finset.univ_nonempty
      (by rw [Finset.card_univ, Fintype.card_bool, hVcard]; omega)
    obtain ⟨H, hHW, hHcard⟩ := Finset.exists_subset_card_eq hy
    have hHV : ∀ a ∈ H, a ∈ V ∧ f a = y := fun a ha => Finset.mem_filter.1 (hHW ha)
    refine ⟨H, (hHW.trans (Finset.filter_subset _ _)).trans hVS, hHcard, y, fun z hz hzk => ?_⟩
    have hzne : z.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨v, hvz, hvmin⟩ : ∃ v ∈ z, ∀ u ∈ z, v ≤ u :=
      ⟨z.min' hzne, z.min'_mem hzne, fun u hu => z.min'_le u hu⟩
    have hvV : v ∈ V := (hHV v (hz hvz)).1
    have hxV : z.erase v ⊆ V := fun a ha => (hHV a (hz (Finset.mem_of_mem_erase ha))).1
    have hxk : (z.erase v).card = k := by
      rw [Finset.card_erase_of_mem hvz]; omega
    have hgt : ∀ u ∈ z.erase v, v < u := fun u hu =>
      lt_of_le_of_ne (hvmin u (Finset.mem_of_mem_erase hu)) (Ne.symm (Finset.ne_of_mem_erase hu))
    have key := hf v hvV (z.erase v) hxV hxk hgt
    rw [← Finset.insert_erase hvz, key, (hHV v (hz hvz)).2]

/-! ### Helper: orientation of triples in the plane -/

/-- Twice the signed area of the triangle `p q r`. -/
private def orient (p q r : EuclideanSpace ℝ (Fin 2)) : ℝ :=
  (q 0 - p 0) * (r 1 - p 1) - (q 1 - p 1) * (r 0 - p 0)

private theorem orient_swap12 (p q r : EuclideanSpace ℝ (Fin 2)) :
    orient p q r = -orient q p r := by
  unfold orient; ring

private theorem orient_swap13 (p q r : EuclideanSpace ℝ (Fin 2)) :
    orient p q r = -orient r q p := by
  unfold orient; ring

private theorem orient_self_right (p q : EuclideanSpace ℝ (Fin 2)) : orient p q q = 0 := by
  unfold orient; ring

/-- Three points with vanishing orientation lie on one line. -/
private theorem collinear_of_orient_eq_zero {p q r : EuclideanSpace ℝ (Fin 2)}
    (h : orient p q r = 0) : Collinear ℝ ({p, q, r} : Set (EuclideanSpace ℝ (Fin 2))) := by
  by_cases hpq : p = q
  · subst hpq
    simp [collinear_pair]
  · have hne : q 0 - p 0 ≠ 0 ∨ q 1 - p 1 ≠ 0 := by
      by_contra hc
      simp only [not_or, ne_eq, not_not] at hc
      apply hpq
      ext i
      fin_cases i
      · simp; linarith [hc.1]
      · simp; linarith [hc.2]
    have key : ∀ y : EuclideanSpace ℝ (Fin 2), orient p q y = 0 →
        ∃ c : ℝ, y = c • (q - p) + p := by
      intro y hy
      unfold orient at hy
      rcases hne with h0 | h1
      · refine ⟨(y 0 - p 0) / (q 0 - p 0), ?_⟩
        ext i
        fin_cases i
        · simp
          field_simp
          ring
        · simp
          field_simp
          linarith [hy]
      · refine ⟨(y 1 - p 1) / (q 1 - p 1), ?_⟩
        ext i
        fin_cases i
        · simp
          field_simp
          linarith [hy]
        · simp
          field_simp
          ring
    rw [collinear_iff_of_mem (p₀ := p) (by simp)]
    refine ⟨q - p, ?_⟩
    intro x hx
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx
    rcases hx with hx | hx | hx
    · exact ⟨0, by rw [hx]; simp⟩
    · exact ⟨1, by rw [hx]; simp⟩
    · obtain ⟨c, hc⟩ := key x (by rw [← hx] at h; exact h)
      exact ⟨c, by rw [vadd_eq_add]; exact hc⟩

/-- Orientation vanishes never on three distinct points of a set with no three collinear. -/
private theorem orient_ne_zero_of_noThree {P : Set (EuclideanSpace ℝ (Fin 2))}
    (hP : NoThreeCollinear P) {p q r : EuclideanSpace ℝ (Fin 2)} (hp : p ∈ P) (hq : q ∈ P)
    (hr : r ∈ P) (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r) : orient p q r ≠ 0 :=
  fun h0 => hP p hp q hq r hr hpq hpr hqr (collinear_of_orient_eq_zero h0)

/-! ### Helper: the sum of weighted orientations vanishes at a convex combination -/

private theorem sum_orient_eq_zero (T : Finset (EuclideanSpace ℝ (Fin 2))) (w : EuclideanSpace ℝ (Fin 2) → ℝ)
    (x a : EuclideanSpace ℝ (Fin 2)) (hw1 : ∑ y ∈ T, w y = 1) (hsum : ∑ y ∈ T, w y • y = x) :
    ∑ y ∈ T, w y * orient x a y = 0 := by
  have hc : ∀ i : Fin 2, ∑ y ∈ T, w y * (y i - x i) = 0 := by
    intro i
    have h1 : ∑ y ∈ T, w y * y i = x i := by
      have := congrArg (fun z : EuclideanSpace ℝ (Fin 2) => z i) hsum
      simpa [Finset.sum_apply] using this
    have e : ∑ y ∈ T, w y * (y i - x i) = ∑ y ∈ T, w y * y i - (∑ y ∈ T, w y) * x i := by
      rw [Finset.sum_mul, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl (fun y _ => by ring)
    rw [e, h1, hw1]; ring
  have e : ∀ y ∈ T, w y * orient x a y =
      (a 0 - x 0) * (w y * (y 1 - x 1)) - (a 1 - x 1) * (w y * (y 0 - x 0)) :=
    fun y _ => by unfold orient; ring
  rw [Finset.sum_congr rfl e, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
    hc 1, hc 0]
  ring

private theorem sum_mul_scale_eq_zero {T : Finset (EuclideanSpace ℝ (Fin 2))}
    {w O : EuclideanSpace ℝ (Fin 2) → ℝ} (c : ℝ) (h : ∑ y ∈ T, w y * O y = 0) :
    ∑ y ∈ T, w y * (c * O y) = 0 := by
  have e : ∑ y ∈ T, w y * (c * O y) = c * ∑ y ∈ T, w y * O y := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun y _ => by ring)
  rw [e, h, mul_zero]

/-- A convex-combination contradiction: if the weights are nonnegative, the weighted sum of the
positive values `F y` vanishes, and `x` is the barycentre, then `x` cannot equal the point `a`
that carries all the weight. -/
private theorem hull_key (T : Finset (EuclideanSpace ℝ (Fin 2)))
    (w F : EuclideanSpace ℝ (Fin 2) → ℝ) (x a : EuclideanSpace ℝ (Fin 2))
    (hw0 : ∀ y ∈ T, 0 ≤ w y) (hw1 : ∑ y ∈ T, w y = 1) (hsum : ∑ y ∈ T, w y • y = x)
    (haT : a ∈ T) (hax : a ≠ x) (hF0 : F a = 0) (hFpos : ∀ y ∈ T, y ≠ a → 0 < F y)
    (hFsum : ∑ y ∈ T, w y * F y = 0) : False := by
  have hterm : ∀ y ∈ T, 0 ≤ w y * F y := by
    intro y hy
    by_cases hya : y = a
    · subst hya; rw [hF0, mul_zero]
    · exact mul_nonneg (hw0 y hy) (hFpos y hy hya).le
  have hz := (Finset.sum_eq_zero_iff_of_nonneg hterm).1 hFsum
  have hwa : ∀ y ∈ T, y ≠ a → w y = 0 := by
    intro y hy hya
    have h := hz y hy
    have hF := hFpos y hy hya
    rcases mul_eq_zero.1 h with h' | h'
    · exact h'
    · linarith
  have hwa1 : w a = 1 := by
    rw [← hw1, Finset.sum_eq_single a (fun y hy hne => hwa y hy hne) (fun h => absurd haT h)]
  have hxa : x = a := by
    rw [← hsum, Finset.sum_eq_single a
      (fun y hy hne => by rw [hwa y hy hne, zero_smul]) (fun h => absurd haT h), hwa1, one_smul]
  exact hax hxa.symm

/-- A point `g m` of an index-sorted sign-homogeneous configuration is not in the convex hull of the
other points. The witness `a` is the largest earlier index, or else the least later index. -/
private theorem not_mem_hull_of_sign (g : ℕ → EuclideanSpace ℝ (Fin 2)) (H : Finset ℕ) (s : ℝ)
    (hinj : Set.InjOn g (H : Set ℕ))
    (hs : ∀ i ∈ H, ∀ j ∈ H, ∀ k ∈ H, i < j → j < k → 0 < s * orient (g i) (g j) (g k))
    (m : ℕ) (hm : m ∈ H) :
    g m ∉ convexHull ℝ (g '' ((H.erase m : Finset ℕ) : Set ℕ)) := by
  intro hx
  rw [← Finset.coe_image] at hx
  obtain ⟨w, hw0, hw1, hcm⟩ := Finset.mem_convexHull.1 hx
  rw [Finset.centerMass_eq_of_sum_1 (hw := hw1)] at hcm
  simp only [id] at hcm
  by_cases hL : ∃ i ∈ H, i < m
  · obtain ⟨i0, hi0, hi0m⟩ := hL
    have hLne : (H.filter (fun i => i < m)).Nonempty :=
      ⟨i0, Finset.mem_filter.2 ⟨hi0, hi0m⟩⟩
    obtain ⟨a, ⟨haH, ham⟩, hamax⟩ : ∃ a, (a ∈ H ∧ a < m) ∧ ∀ t ∈ H, t < m → t ≤ a :=
      ⟨(H.filter (fun i => i < m)).max' hLne, Finset.mem_filter.1 (Finset.max'_mem _ hLne),
        fun t ht htm => Finset.le_max' _ t (Finset.mem_filter.2 ⟨ht, htm⟩)⟩
    have haT : g a ∈ (H.erase m).image g :=
      Finset.mem_image.2 ⟨a, Finset.mem_erase.2 ⟨ne_of_lt ham, haH⟩, rfl⟩
    have hax : g a ≠ g m := fun h => (ne_of_lt ham) (hinj haH hm h)
    apply hull_key ((H.erase m).image g) w (fun y => (-s) * orient (g m) (g a) y) (g m) (g a)
      hw0 hw1 hcm haT hax
    · simp [orient_self_right]
    · intro y hy hya
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.1 hy
      have htm : t ≠ m := (Finset.mem_erase.1 ht).1
      have htH : t ∈ H := (Finset.mem_erase.1 ht).2
      have hta : t ≠ a := fun h => hya (by rw [h])
      rcases lt_or_gt_of_ne htm with htlt | htgt
      · have hta' : t < a := lt_of_le_of_ne (hamax t htH htlt) hta
        have hpos := hs t htH a haH m hm hta' ham
        have e : (-s) * orient (g m) (g a) (g t) = s * orient (g t) (g a) (g m) := by
          rw [orient_swap13 (g m) (g a) (g t)]; ring
        show 0 < (-s) * orient (g m) (g a) (g t)
        rw [e]; exact hpos
      · have hpos := hs a haH m hm t htH ham htgt
        have e : (-s) * orient (g m) (g a) (g t) = s * orient (g a) (g m) (g t) := by
          rw [orient_swap12 (g m) (g a) (g t)]; ring
        show 0 < (-s) * orient (g m) (g a) (g t)
        rw [e]; exact hpos
    · exact sum_mul_scale_eq_zero (-s) (sum_orient_eq_zero _ w (g m) (g a) hw1 (by
        simpa using hcm))
  · simp only [not_exists, not_and] at hL
    have hne : ((H.erase m)).Nonempty := by
      by_contra hcon
      rw [Finset.not_nonempty_iff_eq_empty] at hcon
      rw [hcon, Finset.image_empty, Finset.sum_empty] at hw1
      norm_num at hw1
    obtain ⟨a, haT', hamin⟩ : ∃ a ∈ H.erase m, ∀ t ∈ H.erase m, a ≤ t :=
      ⟨(H.erase m).min' hne, Finset.min'_mem _ hne, fun t ht => Finset.min'_le _ t ht⟩
    have haH : a ∈ H := (Finset.mem_erase.1 haT').2
    have ham : m < a := lt_of_le_of_ne (not_lt.1 (hL a haH)) (Ne.symm (Finset.mem_erase.1 haT').1)
    have haT : g a ∈ (H.erase m).image g := Finset.mem_image.2 ⟨a, haT', rfl⟩
    have hax : g a ≠ g m := fun h => (ne_of_lt ham) (hinj haH hm h).symm
    apply hull_key ((H.erase m).image g) w (fun y => s * orient (g m) (g a) y) (g m) (g a)
      hw0 hw1 hcm haT hax
    · simp [orient_self_right]
    · intro y hy hya
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.1 hy
      have htH : t ∈ H := (Finset.mem_erase.1 ht).2
      have hta : t ≠ a := fun h => hya (by rw [h])
      have hat : a < t := lt_of_le_of_ne (hamin t ht) (Ne.symm hta)
      exact hs m hm a haH t htH ham hat
    · exact sum_mul_scale_eq_zero s (sum_orient_eq_zero _ w (g m) (g a) hw1 (by
        simpa using hcm))

/-- The colour of a finite set of naturals: the orientation of its three elements in increasing
order, read as a sign. Only the values on three-element sets matter. -/
private noncomputable def sortedColour (f : ℕ → EuclideanSpace ℝ (Fin 2)) (s : Finset ℕ) : Bool :=
  if h : s.card = 3 then
    decide (0 < orient (f (s.orderEmbOfFin h 0)) (f (s.orderEmbOfFin h 1)) (f (s.orderEmbOfFin h 2)))
  else false

private theorem sortedColour_triple (f : ℕ → EuclideanSpace ℝ (Fin 2)) (i j k : ℕ)
    (hij : i < j) (hjk : j < k) :
    sortedColour f {i, j, k} = decide (0 < orient (f i) (f j) (f k)) := by
  have hcard : ({i, j, k} : Finset ℕ).card = 3 := by
    rw [Finset.card_eq_three]
    exact ⟨i, j, k, ne_of_lt hij, ne_of_lt (lt_trans hij hjk), ne_of_lt hjk, rfl⟩
  have hmono : StrictMono ![i, j, k] := by
    rw [Fin.strictMono_iff_lt_succ]
    intro a
    fin_cases a
    · exact hij
    · exact hjk
  have hmem : ∀ x, ![i, j, k] x ∈ ({i, j, k} : Finset ℕ) := by
    intro x; fin_cases x <;> simp
  have hu := Finset.orderEmbOfFin_unique hcard hmem hmono
  have h0 : ({i, j, k} : Finset ℕ).orderEmbOfFin hcard 0 = i := by rw [← hu]; rfl
  have h1 : ({i, j, k} : Finset ℕ).orderEmbOfFin hcard 1 = j := by rw [← hu]; rfl
  have h2 : ({i, j, k} : Finset ℕ).orderEmbOfFin hcard 2 = k := by rw [← hu]; rfl
  unfold sortedColour
  simp only [hcard, ↓reduceDIte, h0, h1, h2]

/-- Halbeisen 4.3. For every positive integer `n` there is `N` such that every set of `N` points in the
Euclidean plane with no three collinear contains `n` points forming the vertices of a convex `n`-gon. -/
theorem exists_convex_polygon_of_no_three_collinear (n : ℕ) (hn : 0 < n) :
    ∃ N : ℕ, ∀ P : Set (EuclideanSpace ℝ (Fin 2)), P.Finite → P.ncard = N → NoThreeCollinear P →
      ∃ Q ⊆ P, Q.ncard = n ∧ IsConvexPolygonVertices Q := by
  have _hpos : 0 < n := hn
  obtain ⟨N, hN⟩ := ramsey_Q 3 n
  refine ⟨N, fun P hPfin hPcard hP => ?_⟩
  have : Finite P := hPfin.to_subtype
  have hcardNat : Nat.card P = N := (Nat.card_coe_set_eq P).trans hPcard
  let e : P ≃ Fin N := Finite.equivFinOfCardEq hcardNat
  let f : ℕ → EuclideanSpace ℝ (Fin 2) := fun i =>
    if h : i < N then ((e.symm ⟨i, h⟩ : P) : EuclideanSpace ℝ (Fin 2)) else 0
  have hfP : ∀ i, i < N → f i ∈ P := fun i hi => by
    simp only [f, hi, ↓reduceDIte]
    exact (e.symm ⟨i, hi⟩).2
  have hfinj : ∀ i, i < N → ∀ j, j < N → f i = f j → i = j := by
    intro i hi j hj hij
    simp only [f, hi, hj, ↓reduceDIte] at hij
    have h2 : e.symm ⟨i, hi⟩ = e.symm ⟨j, hj⟩ := Subtype.ext hij
    have h3 := congrArg Fin.val (e.symm.injective h2)
    simpa using h3
  obtain ⟨H, hHS, hHcard, hHom⟩ := hN (sortedColour f) (Finset.range N) (by simp)
  obtain ⟨c0, hc0⟩ := hHom
  have hlt : ∀ i ∈ H, i < N := fun i hi => Finset.mem_range.1 (hHS hi)
  have hsign : ∃ s : ℝ, ∀ i ∈ H, ∀ j ∈ H, ∀ k ∈ H, i < j → j < k →
      0 < s * orient (f i) (f j) (f k) := by
    have hcol : ∀ i ∈ H, ∀ j ∈ H, ∀ k ∈ H, i < j → j < k →
        sortedColour f {i, j, k} = c0 := by
      intro i hi j hj k hk hij hjk
      apply hc0
      · intro x hx
        simp only [Finset.mem_insert, Finset.mem_singleton] at hx
        rcases hx with rfl | rfl | rfl <;> assumption
      · rw [Finset.card_eq_three]
        exact ⟨i, j, k, ne_of_lt hij, ne_of_lt (lt_trans hij hjk), ne_of_lt hjk, rfl⟩
    cases c0 with
    | true =>
      refine ⟨1, fun i hi j hj k hk hij hjk => ?_⟩
      have h := hcol i hi j hj k hk hij hjk
      rw [sortedColour_triple f i j k hij hjk] at h
      have hpos : 0 < orient (f i) (f j) (f k) := by simpa using h
      simpa using hpos
    | false =>
      refine ⟨-1, fun i hi j hj k hk hij hjk => ?_⟩
      have h := hcol i hi j hj k hk hij hjk
      rw [sortedColour_triple f i j k hij hjk] at h
      have hnot : ¬ 0 < orient (f i) (f j) (f k) := by simpa using h
      have hnz : orient (f i) (f j) (f k) ≠ 0 :=
        orient_ne_zero_of_noThree hP (hfP i (hlt i hi)) (hfP j (hlt j hj))
          (hfP k (hlt k hk)) (fun h' => (ne_of_lt hij) (hfinj i (hlt i hi) j (hlt j hj) h'))
          (fun h' => (ne_of_lt (lt_trans hij hjk)) (hfinj i (hlt i hi) k (hlt k hk) h'))
          (fun h' => (ne_of_lt hjk) (hfinj j (hlt j hj) k (hlt k hk) h'))
      have hlt0 : orient (f i) (f j) (f k) < 0 := lt_of_le_of_ne (not_lt.1 hnot) hnz
      linarith
  obtain ⟨s, hs⟩ := hsign
  have hinj : Set.InjOn f (H : Set ℕ) := fun i hi j hj hij =>
    hfinj i (hlt i hi) j (hlt j hj) hij
  refine ⟨f '' (H : Set ℕ), ?_, ?_, ?_⟩
  · rintro _ ⟨i, hi, rfl⟩
    exact hfP i (hlt i hi)
  · rw [hinj.ncard_image, Set.ncard_coe_finset, hHcard]
  · rw [isConvexPolygonVertices_iff]
    rintro _ ⟨m, hm, rfl⟩ hcontra
    apply not_mem_hull_of_sign f H s hinj hs m hm
    have hsub : f '' (H : Set ℕ) \ {f m} ⊆ f '' ((H.erase m : Finset ℕ) : Set ℕ) := by
      rintro y ⟨⟨t, ht, rfl⟩, hne⟩
      refine ⟨t, Finset.mem_coe.2 (Finset.mem_erase.2 ⟨?_, ht⟩), rfl⟩
      intro h
      exact hne (by rw [h]; exact Set.mem_singleton _)
    exact convexHull_mono hsub hcontra

end Halbeisen
