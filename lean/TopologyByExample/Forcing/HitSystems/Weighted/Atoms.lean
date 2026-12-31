/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Mixture
public import TopologyByExample.Forcing.OstaszewskiPreservation.FiniteSets

/-!
# Finite approximations to atoms on a compact set

Along a free ultrafilter we choose a lower bound for the weight of each neighbourhood of
each point. The errors in these choices have bounded sum. Compactness gives a finite subset
whose retained weights nearly account for the weight of the compact set. Disjoint small
neighbourhoods give the converse bound on every open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit TreePoset FarRelationRows Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T d : ZFSet.{u}} {ε : ℝ} {f : ℕ → ZFSet.{u}}

/-- Positive local errors of bounded sum on a compact test. -/
private theorem exists_units (h : IsDenseSystemIn V T) (hd : d ∈ codes V) (he : 0 < ε) :
    ∃ r : ZFSet.{u} → ℝ, (∀ x, 0 < r x) ∧
      ∀ s : Finset ZFSet.{u}, (∀ x ∈ s, Cov V T d x) → ∑ x ∈ s, r x ≤ ε := by
  obtain ⟨η, hη, hb⟩ := exists_bound_cov (fun _ _ _ hn _ hb ↦ h.nb_le hn hb) hd
  obtain ⟨g, -, hg⟩ := isCountableIn_of_mem_aleph1In hη
  choose! e he' using fun x (hx : x ∈ η) ↦
    mem_omega_iff.mp (apply_mem_codomain hg.1 hx)
  let w (n : ℕ) := ε / 2 ^ n
  let r (n : ℕ) := w n - w (n + 1)
  have hpos (n) : 0 < r n := by
    unfold r w
    rw [sub_pos]
    have hp : (0 : ℝ) < 2 ^ n := by positivity
    exact div_lt_div_of_pos_left he hp (by rw [pow_succ]; linarith)
  have hsum (n : ℕ) : ∑ i ∈ Finset.range n, r i = ε - w n := by
    induction n with
    | zero => simp [w]
    | succ n ih =>
      rw [Finset.sum_range_succ, ih]
      unfold r
      ring
  refine ⟨fun x ↦ r (e x), fun _ ↦ hpos _, fun s hs ↦ ?_⟩
  have hi : Set.InjOn e s := fun x hx y hy heq ↦ hg.apply_inj (hb _ (hs _ hx)) (hb _ (hs _ hy))
    ((he' x (hb _ (hs _ hx))).trans (by rw [heq, ← he' y (hb _ (hs _ hy))]))
  obtain ⟨n, hn⟩ := Finset.exists_nat_subset_range (s.image e)
  rw [← Finset.sum_image hi]
  refine (Finset.sum_le_sum_of_subset_of_nonneg hn (fun i _ _ ↦ (hpos i).le)).trans ?_
  rw [hsum]
  exact sub_le_self _ (by unfold w; positivity)

/-- The lower weights of the atoms, rounded down in the prescribed local units. -/
private theorem exists_atom (hf : ∀ i, f i ∈ masses V) (T x : ZFSet.{u})
    {r : ℝ} (hr : 0 < r) :
    ∃ w : ℝ, 0 ≤ w ∧
      (∀ n : ℕ, ∀ᶠ i in hyperfilter ℕ, w ≤ prob (f i) (Nb T x (zfNat n))) ∧
      ∃ n : ℕ, ∀ᶠ i in hyperfilter ℕ, prob (f i) (Nb T x (zfNat n)) < w + r := by
  classical
  let A (j : ℕ) := ∀ n : ℕ, ∀ᶠ i in hyperfilter ℕ,
    (j : ℝ) * r ≤ prob (f i) (Nb T x (zfNat n))
  have h0 : A 0 := fun n ↦ Eventually.of_forall fun i ↦ by
    simpa using prob_nonneg (f i) (Nb T x (zfNat n))
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / r)
  have hN' (j : ℕ) (hj : A j) : j < N := by
    obtain ⟨i, hi⟩ := (hj 0).exists
    have := div_lt_iff₀ hr |>.mp hN
    exact_mod_cast (lt_of_mul_lt_mul_right
      ((hi.trans (prob_le_one (hf i) _)).trans_lt this) hr.le)
  let s := (Finset.range N).filter A
  have hs : s.Nonempty := ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (hN' 0 h0), h0⟩⟩
  let j := s.max' hs
  have hj : A j := (Finset.mem_filter.mp (s.max'_mem hs)).2
  refine ⟨(j : ℝ) * r, by positivity, hj, ?_⟩
  by_contra! hno
  have hj' : A (j + 1) := by
    intro n
    rw [Nat.cast_succ, add_mul, one_mul]
    simpa only [not_lt] using hno n
  have hlt : j + 1 ≤ j := Finset.le_max' s _ (Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (hN' _ hj'), hj'⟩)
  omega

/-- The system is Hausdorff, so lower neighbourhood weights add on a finite set in an open
set. -/
private theorem atoms_le (h : IsDenseSystemIn V T) (hf : ∀ i, f i ∈ masses V)
    (w : ZFSet.{u} → ℝ) (hw : ∀ x, ∀ n : ℕ, ∀ᶠ i in hyperfilter ℕ,
      w x ≤ prob (f i) (Nb T x (zfNat n))) (s : Finset ZFSet.{u})
    (hs : ∀ x ∈ s, x ∈ aleph1In V) (P : ZFSet.{u} → Prop)
    (hp : ∀ x ∈ s, ∃ n : ℕ, ∀ y, Nb T x (zfNat n) y → P y) :
    ∀ᶠ i in hyperfilter ℕ, ∑ x ∈ s, w x ≤ prob (f i) P := by
  classical
  choose! l hl using hp
  have hd (x y : ZFSet.{u}) : ∃ n : ℕ, x ∈ s → y ∈ s → x ≠ y →
      ∀ z, Nb T x (zfNat n) z → ¬ Nb T y (zfNat n) z := by
    by_cases hxy : x ∈ s ∧ y ∈ s ∧ x ≠ y
    · obtain ⟨n, hn⟩ := h.nb_separate (hs x hxy.1) (hs y hxy.2.1) hxy.2.2
      exact ⟨n, fun _ _ _ ↦ hn⟩
    · exact ⟨0, fun hx hy hn ↦ (hxy ⟨hx, hy, hn⟩).elim⟩
  choose m hm using hd
  obtain ⟨n, hn⟩ := (((s.finite_toSet.prod s.finite_toSet).image
    (fun p ↦ m p.1 p.2)).union (s.finite_toSet.image l)).bddAbove
  have hw' : ∀ᶠ i in hyperfilter ℕ, ∀ x ∈ s, w x ≤ prob (f i) (Nb T x (zfNat n)) :=
    (eventually_all_finite s.finite_toSet).mpr fun x _ ↦ hw x n
  refine hw'.mono fun i hi ↦ (Finset.sum_le_sum hi).trans (prob_disjoint (hf i) s
    (fun x ↦ Nb T x (zfNat n)) ?_ ?_)
  · exact fun x hx y hy ↦ hl x hx y (h.nb_anti (hn (.inr ⟨x, hx, rfl⟩)) hy)
  · intro x hx y hy hxy z hz hz'
    have hmn : m x y ≤ n := hn (.inl ⟨(x, y), ⟨hx, hy⟩, rfl⟩)
    exact hm x y hx hy hxy z (h.nb_anti hmn hz) (h.nb_anti hmn hz')

/-- Split an event by a test. -/
theorem prob_split {F : ZFSet.{u}} (hF : F ∈ masses V) (P Q : ZFSet.{u} → Prop) :
    prob F (fun x ↦ P x ∧ Q x) + prob F (fun x ↦ P x ∧ ¬ Q x) = prob F P := by
  classical
  rw [prob_sum hF, prob_sum hF, prob_sum hF, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun z _ ↦ ?_
  by_cases h : Q (fst z) <;> simp [h]

/-- A code describes an open set. -/
theorem exists_nb_cov (h : IsDenseSystemIn V T) {x : ZFSet.{u}} (hx : Cov V T d x) :
    ∃ n : ℕ, ∀ y, Nb T x (zfNat n) y → Cov V T d y := by
  obtain ⟨a, ha, j, hj, hjd, hax⟩ := hx
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨n, hn⟩ := h.exists_nb_subset hax
  exact ⟨n, fun y hy ↦ ⟨a, ha, _, hj, hjd, hn y hy⟩⟩

/-- **Finite approximation.** Along a free ultrafilter the mass of the part of the compact
test in each closed set is at most the mass that a single finite distribution gives to that
closed set, up to a prescribed error. Points locally avoided along the ultrafilter may be
excluded from the support. -/
theorem exists_approx (h : IsDenseSystemIn V T) (hd : d ∈ codes V) (hf : ∀ i, f i ∈ masses V)
    {a : ZFSet.{u}} (ha : a ∈ aleph1In V) {B : ZFSet.{u} → Prop} (haB : ¬ B a)
    (hB : ∀ x ∈ aleph1In V, B x → ∃ n : ℕ, ∀ᶠ i in hyperfilter ℕ,
      ∀ y ∈ support (f i), ¬ Nb T x (zfNat n) y) (he : 0 < ε) :
    ∃ G ∈ masses V, (∀ x ∈ support G, ¬ B x) ∧
      ∀ P : ZFSet.{u} → Prop, (∀ x ∈ aleph1In V, ¬ P x → ∃ n : ℕ,
        ∀ y, Nb T x (zfNat n) y → ¬ P y) →
          ∀ᶠ i in hyperfilter ℕ, prob (f i) (fun x ↦ Cov V T d x ∧ P x) ≤ prob G P + ε := by
  classical
  obtain ⟨r, hr, hsum⟩ := exists_units h hd (half_pos he)
  choose w hw hw' m hm using fun x ↦ exists_atom hf T x (hr x)
  obtain ⟨hdW, hcp⟩ := h.cpt_cov (mem_codes.mp hd).2
  obtain ⟨S, hS, hSf, hcov⟩ := hcp m
  let s := hSf.toFinset
  have hs (x) : x ∈ s ↔ x ∈ S := hSf.mem_toFinset
  have hsW (x) (hx : x ∈ s) := hdW x (hS ((hs x).mp hx))
  have hfull := atoms_le h hf w hw' s hsW (fun _ ↦ True)
    (fun _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩)
  obtain ⟨i, hi⟩ := hfull.exists
  obtain ⟨G, hG, hGs, hGm⟩ := exists_mixture hsW ha w (fun _ _ ↦ hw _)
    (hi.trans (prob_le_one (hf i) _)) (half_pos he)
  refine ⟨G, hG, fun x hx hb ↦ ?_, fun P hP ↦ ?_⟩
  · rcases hGs x hx with rfl | ⟨hxs, hxw⟩
    · exact haB hb
    obtain ⟨n, hn⟩ := hB x (hsW x hxs) hb
    obtain ⟨i, hi, hi'⟩ := (hn.and (hw' x n)).exists
    exact hxw.not_ge (hi'.trans_eq (prob_zero (hf i) hi))
  have htop : ∀ᶠ i in hyperfilter ℕ, prob (f i) (Cov V T d) ≤ ∑ x ∈ s, w x + ε / 2 := by
    have hsim := (eventually_all_finite hSf).mpr fun x _ ↦ hm x
    refine hsim.mono fun i hi ↦ ?_
    have he' := prob_cover (P := Cov V T d) (hf i) s (fun x ↦ Nb T x (zfNat (m x)))
      fun y hy ↦ by
        obtain ⟨x, hx, hxy⟩ := hcov y hy
        exact ⟨x, (hs x).mpr hx, hxy⟩
    refine he'.trans ((Finset.sum_le_sum fun x hx ↦ (hi x ((hs x).mp hx)).le).trans ?_)
    rw [Finset.sum_add_distrib]
    exact add_le_add le_rfl (hsum s (fun x hx ↦ hS ((hs x).mp hx)))
  let t := s.filter (fun x ↦ ¬ P x)
  have hlo := atoms_le h hf w hw' t (fun x hx ↦ hsW x (Finset.mem_filter.mp hx).1)
    (fun y ↦ Cov V T d y ∧ ¬ P y) fun x hx ↦ by
      obtain ⟨hx, hnx⟩ := Finset.mem_filter.mp hx
      obtain ⟨n, hn⟩ := exists_nb_cov h (hS ((hs x).mp hx))
      obtain ⟨j, hj⟩ := hP x (hsW _ hx) hnx
      exact ⟨max n j, fun y hy ↦ ⟨hn y (h.nb_anti (le_max_left _ _) hy),
        hj y (h.nb_anti (le_max_right _ _) hy)⟩⟩
  refine (htop.and hlo).mono fun i ⟨hi, hi'⟩ ↦ ?_
  have hspl : ∑ x ∈ s, w x = (∑ x ∈ s, if P x then w x else 0) + ∑ x ∈ t, w x := by
    rw [← Finset.sum_filter, Finset.sum_filter_add_sum_filter_not]
  linarith [prob_split (hf i) (Cov V T d) P, hGm P]

end TopologyByExample.Forcing.SubOstaszewski.Weighted
