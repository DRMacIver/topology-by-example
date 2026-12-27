/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.EvenBundle
import Mathlib.Tactic

/-!
# Small loops and maps to the circle

Let `Y` be a compact connected locally path connected metric space. The maps `u : Y → ℝ / ℤ` whose
turns along all loops of size less than `δ` vanish form finitely many classes modulo doubles. Hence
there is a countable family of loops whose sizes converge to zero, such that a map without turns
along these loops is a double.

We also prove a finite form of the duality for groups of exponent two. Let `R` be a group of
characters of order two on an abelian group. If a character `χ` of order two vanishes at each point
at which all members of `R` vanish, then for each finite set there is a member of `R` that agrees
with `χ` on this set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace unitInterval

universe u

namespace TopologyByExample.OpenProblems.Resolved.EvenCovers

/-! ### Duality -/

/-- A finite form of duality for characters of order two. -/
theorem exists_eq_on_finset {A : Type*} [AddCommGroup A] (S : Finset A) :
    ∀ (R : AddSubgroup (A →+ T)) (χ : A →+ T), (∀ r ∈ R, ∀ u, 2 • r u = 0) →
      (∀ u, 2 • χ u = 0) →
      (∀ u ∈ AddSubgroup.closure (S : Set A), (∀ r ∈ R, r u = 0) → χ u = 0) →
      ∃ r ∈ R, ∀ s ∈ S, r s = χ s := by
  classical
  induction S using Finset.induction with
  | empty => exact fun R _ _ _ _ ↦ ⟨0, R.zero_mem, by simp⟩
  | insert s S hs ih =>
    intro R χ hR hχ h
    have hmono : AddSubgroup.closure (S : Set A) ≤ AddSubgroup.closure (insert s S : Finset A) :=
      AddSubgroup.closure_mono (by simp)
    obtain ⟨r₀, hr₀, h₀⟩ := ih R χ hR hχ fun u hu ↦ h u (hmono hu)
    by_cases h1 : r₀ s = χ s
    · exact ⟨r₀, hr₀, by simpa [h1] using h₀⟩
    -- the difference of the two characters
    have hd (u : A) : 2 • (χ u - r₀ u) = 0 := by rw [smul_sub, hχ, hR _ hr₀, sub_zero]
    have hds : χ s - r₀ s ≠ 0 := sub_ne_zero.2 (Ne.symm h1)
    have hdS (u : A) (hu : u ∈ AddSubgroup.closure (S : Set A)) : χ u - r₀ u = 0 := by
      have h2 : AddSubgroup.closure (S : Set A) ≤ (χ - r₀).ker :=
        (AddSubgroup.closure_le _).2 fun x hx ↦ sub_eq_zero.2 (h₀ x hx).symm
      exact h2 hu
    have hdR (u : A) (hu : u ∈ AddSubgroup.closure (insert s S : Finset A))
        (h2 : ∀ r ∈ R, r u = 0) : χ u - r₀ u = 0 := by rw [h u hu h2, h2 _ hr₀, sub_zero]
    have hsm : s ∈ AddSubgroup.closure (insert s S : Finset A) :=
      AddSubgroup.subset_closure (by simp)
    obtain ⟨r₂, hr₂, h2⟩ : ∃ r ∈ R, r s ≠ 0 := by
      by_contra! hcon
      exact hds (hdR s hsm hcon)
    let R' : AddSubgroup (A →+ T) :=
      { carrier := {r | r ∈ R ∧ r s = 0}
        add_mem' := fun {a b} ha hb ↦ ⟨R.add_mem ha.1 hb.1, by
          rw [AddMonoidHom.add_apply, ha.2, hb.2, add_zero]⟩
        zero_mem' := ⟨R.zero_mem, rfl⟩
        neg_mem' := fun {a} ha ↦ ⟨R.neg_mem ha.1, by
          rw [AddMonoidHom.neg_apply, ha.2, neg_zero]⟩ }
    obtain ⟨r₃, hr₃, h3⟩ := ih R' r₂ (fun r hr ↦ hR r hr.1) (hR r₂ hr₂) fun u hu hur ↦ by
      by_contra h3
      have h4 := hdR (s + u) (add_mem hsm (hmono hu)) fun r hr ↦ by
        rw [map_add]
        by_cases h5 : r s = 0
        · rw [h5, hur r ⟨hr, h5⟩, add_zero]
        · have h6 := hur (r - r₂) ⟨R.sub_mem hr hr₂, by
            rw [AddMonoidHom.sub_apply, eq_of_torsion (hR r hr s) (hR r₂ hr₂ s) h5 h2, sub_self]⟩
          rw [AddMonoidHom.sub_apply, sub_eq_zero] at h6
          rw [eq_of_torsion (hR r hr s) (hR r hr u) h5 (h6 ▸ h3), ← two_nsmul, hR r hr]
      have h7 := hdS u hu
      refine hds ?_
      rw [map_add, map_add, add_sub_add_comm, h7, add_zero] at h4
      exact h4
    refine ⟨r₀ + (r₂ - r₃), R.add_mem hr₀ (R.sub_mem hr₂ hr₃.1), fun x hx ↦ ?_⟩
    rw [AddMonoidHom.add_apply, AddMonoidHom.sub_apply]
    rcases Finset.mem_insert.1 hx with rfl | hx
    · rw [hr₃.2, sub_zero, eq_of_torsion (hR r₂ hr₂ x) (hd x) h2 hds, add_sub_cancel]
    · rw [h3 x hx, sub_self, add_zero, h₀ x hx]

/-- A function which agrees with members of a set on finite sets lies in the closure. -/
theorem mem_closure_of_finset {A : Type*} {K : Set (A → T)} {χ : A → T}
    (h : ∀ S : Finset A, ∃ r ∈ K, ∀ s ∈ S, r s = χ s) : χ ∈ closure K := by
  refine mem_closure_iff.2 fun U hU hχ ↦ ?_
  obtain ⟨S, V, hV, hVU⟩ := isOpen_pi_iff.1 hU χ hχ
  obtain ⟨r, hr, hrS⟩ := h S
  refine ⟨r, hVU fun s hs ↦ ?_, hr⟩
  rw [hrS s hs]
  exact (hV s hs).2

/-! ### Maps without turns along small loops -/

variable {Y : Type u} [MetricSpace Y] {o : Y}

/-- A path stays near its start. -/
def Small (δ : ℝ) {x y : Y} (p : Path x y) : Prop := ∀ t, dist (p t) x < δ

/-- A map without turns along the loops of a given size. -/
def Even (δ : ℝ) (u : Based o) : Prop := ∀ (x : Y) (p : Path x x), Small δ p → turn u.val p = 0

theorem Even.mono {δ δ' : ℝ} (h : δ' ≤ δ) {u : Based o} (hu : Even δ u) : Even δ' u :=
  fun x p hp ↦ hu x p fun t ↦ (hp t).trans_le h

variable [CompactSpace Y]

theorem exists_even (u : Based o) : ∃ δ > 0, Even δ u := by
  obtain ⟨ε, hε, h⟩ := exists_turn_eq_zero
  obtain ⟨δ, hδ, h1⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous u.val.continuous) ε hε
  refine ⟨δ, hδ, fun x p hp ↦ h Y x u.val p fun t ↦ ?_⟩
  rw [← dist_eq_norm]
  exact h1 (hp t)

/-- The maps without small turns form finitely many classes. -/
theorem exists_finite [LocallyPathConnectedSpace Y] {δ : ℝ} (hδ : 0 < δ) :
    ∃ F : Set (Based o), F.Finite ∧ ∀ u, Even δ u → ∃ f ∈ F, ∃ v : Based o, u = f + 2 • v := by
  classical
  -- a finite cover by small path connected open sets
  have h1 (y : Y) : ∃ U : Set Y, IsOpen U ∧ y ∈ U ∧ IsPathConnected U ∧
      U ⊆ Metric.ball y (δ / 2) := by
    obtain ⟨U, ⟨hU, hy, hUp⟩, hUs⟩ := (isOpen_isPathConnected_basis y).mem_iff.1
      (Metric.ball_mem_nhds y (half_pos hδ))
    exact ⟨U, hU, hy, hUp, hUs⟩
  choose U hU hyU hUp hUs using h1
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hU fun y _ ↦ mem_iUnion.2 ⟨y, hyU y⟩
  have hcov (y : Y) : ∃ i : t, y ∈ U i := by
    obtain ⟨i, hi, hy⟩ := mem_iUnion₂.1 (ht (mem_univ y))
    exact ⟨⟨i, hi⟩, hy⟩
  have hdist {i a b : Y} (ha : a ∈ U i) (hb : b ∈ U i) : dist a b < δ := by
    linarith [dist_triangle_right a b i, Metric.mem_ball.1 (hUs i ha), Metric.mem_ball.1 (hUs i hb)]
  -- halves on the members of the cover
  have h2 (u : Based o) (hu : Even δ u) (i : t) :
      ∃ s : C(U i, T), ∀ y : U i, 2 • s y = u.val y := by
    have := isPathConnected_iff_pathConnectedSpace.1 (hUp i)
    have := (hU i).locallyPathConnectedSpace
    refine exists_half (u.val.comp ⟨Subtype.val, continuous_subtypeVal⟩) ⟨i, hyU i⟩ fun p ↦ ?_
    exact hu _ (p.map continuous_subtypeVal) fun t ↦ hdist (p t).property (hyU i)
  choose! s hs using h2
  have h3 (u : Based o) (hu : Even δ u) (i j : t) {y y' : Y} (hi : y ∈ U i) (hj : y ∈ U j)
      (hi' : y' ∈ U i) (hj' : y' ∈ U j) :
      s u i ⟨y, hi⟩ - s u j ⟨y, hj⟩ = s u i ⟨y', hi'⟩ - s u j ⟨y', hj'⟩ := by
    obtain ⟨p, hp⟩ := (hUp i).joinedIn y hi y' hi'
    obtain ⟨p', hp'⟩ := (hUp j).joinedIn y hj y' hj'
    have h4 := turn_eq u.val p (s := fun t ↦ s u i ⟨p t, hp t⟩) (by fun_prop)
      fun t ↦ hs u hu i ⟨p t, hp t⟩
    have h5 := turn_eq u.val p' (s := fun t ↦ s u j ⟨p' t, hp' t⟩) (by fun_prop)
      fun t ↦ hs u hu j ⟨p' t, hp' t⟩
    have h6 := hu y (p.trans p'.symm) fun t ↦ by
      rw [Path.trans_apply]
      split_ifs
      · exact hdist (hp _) hi
      · exact hdist (hp' _) hj
    rw [turn_trans, turn_symm, h4, h5] at h6
    simp only [p.source, p.target, p'.source, p'.target] at h6
    rw [← sub_eq_zero, ← neg_eq_zero, ← h6]
    abel
  -- the pattern of signs of a map
  let sgn (u : Based o) (i j : t) : Prop := ∃ y, ∃ (hi : y ∈ U i) (hj : y ∈ U j),
    s u i ⟨y, hi⟩ = s u j ⟨y, hj⟩
  have h4 (u u' : Based o) (hu : Even δ u) (hu' : Even δ u') (h : sgn u = sgn u') :
      ∃ v : Based o, u = u' + 2 • v := by
    have h5 (i j : t) (y : Y) (hi : y ∈ U i) (hj : y ∈ U j) :
        s u i ⟨y, hi⟩ - s u' i ⟨y, hi⟩ = s u j ⟨y, hj⟩ - s u' j ⟨y, hj⟩ := by
      have h6 (w : Based o) (hw : Even δ w) : sgn w i j ↔ s w i ⟨y, hi⟩ - s w j ⟨y, hj⟩ = 0 := by
        constructor
        · rintro ⟨y', hi', hj', h⟩
          rw [h3 w hw i j hi hj hi' hj', h, sub_self]
        · exact fun h ↦ ⟨y, hi, hj, sub_eq_zero.1 h⟩
      have h7 (w : Based o) (hw : Even δ w) : 2 • (s w i ⟨y, hi⟩ - s w j ⟨y, hj⟩) = 0 := by
        rw [smul_sub, hs w hw, hs w hw, sub_self]
      have h8 : s u i ⟨y, hi⟩ - s u j ⟨y, hj⟩ = s u' i ⟨y, hi⟩ - s u' j ⟨y, hj⟩ := by
        by_cases h9 : sgn u i j
        · rw [(h6 u hu).1 h9, (h6 u' hu').1 (h ▸ h9)]
        · exact eq_of_torsion (h7 u hu) (h7 u' hu') (fun h10 ↦ h9 ((h6 u hu).2 h10))
            fun h10 ↦ h9 (h ▸ (h6 u' hu').2 h10)
      rw [sub_eq_sub_iff_add_eq_add] at h8 ⊢
      rw [h8, add_comm]
    let g : C(Y, T) := ContinuousMap.liftCover (fun i : t ↦ U i) (fun i ↦ s u i - s u' i)
      (fun i j y hi hj ↦ h5 i j y hi hj)
      (fun y ↦ (hcov y).imp fun i hi ↦ (hU i).mem_nhds hi)
    have hg (y : Y) : 2 • g y = u.val y - u'.val y := by
      obtain ⟨i, hi⟩ := hcov y
      have : g y = s u i ⟨y, hi⟩ - s u' i ⟨y, hi⟩ :=
        ContinuousMap.liftCover_coe (i := i) (S := fun i : t ↦ U i) ⟨y, hi⟩
      rw [this, smul_sub, hs u hu, hs u' hu']
    refine ⟨toBased o g, Subtype.ext (ContinuousMap.ext fun y ↦ ?_)⟩
    change u.val y = u'.val y + 2 • (g y - g o)
    rw [smul_sub, hg, hg, u.property, u'.property]
    abel
  let f (τ : t → t → Prop) : Based o := if h : ∃ u, Even δ u ∧ sgn u = τ then h.choose else 0
  refine ⟨range f, finite_range f, fun u hu ↦ ?_⟩
  have h5 : ∃ u', Even δ u' ∧ sgn u' = sgn u := ⟨u, hu, rfl⟩
  have h6 : f (sgn u) = h5.choose := dite_eq_left h5
  exact ⟨f (sgn u), mem_range_self _, h6 ▸ h4 u _ hu h5.choose_spec.1 h5.choose_spec.2.symm⟩

/-- There is a family of loops with sizes converging to zero that detects all maps which are not
doubles. -/
theorem exists_loops [LocallyPathConnectedSpace Y] [PathConnectedSpace Y] (o : Y) :
    ∃ (ι : Type u) (_ : Countable ι) (c : ι → Y) (p : ∀ i, Path (c i) (c i)),
      (∀ δ > 0, {i | ¬ Small δ (p i)}.Finite) ∧
      ∀ u : Based o, (∀ i, turn u.val (p i) = 0) → ∃ v : Based o, u = 2 • v := by
  let D : AddSubgroup (Based o) := (nsmulAddMonoidHom 2).range
  let ι : Type u := {q : Based o ⧸ D // q ≠ 0}
  let u (i : ι) : Based o := i.val.out
  have hu (i : ι) : QuotientAddGroup.mk (s := D) (u i) = i.val := Quotient.out_eq _
  let M : ℝ := Metric.diam (univ : Set Y) + 1
  have hM0 : 0 < M := by positivity
  have hM (x y : Y) : dist x y < M :=
    (Metric.dist_le_diam_of_mem isCompact_univ.isBounded (mem_univ x) (mem_univ y)).trans_lt
      (lt_add_one _)
  let N (i : ι) : Set ℕ :=
    {n | ∃ (x : Y) (p : Path x x), Small (M / (n + 1)) p ∧ turn (u i).val p ≠ 0}
  have h0 (i : ι) : 0 ∈ N i := by
    by_contra hcon
    refine i.property ((hu i).symm.trans ((QuotientAddGroup.eq_zero_iff _).2 ?_))
    obtain ⟨s, hs⟩ := exists_half (u i).val o fun p ↦ by
      by_contra h
      exact hcon ⟨o, p, fun t ↦ by simpa using hM _ _, h⟩
    refine ⟨toBased o s, Subtype.ext (ContinuousMap.ext fun y ↦ ?_)⟩
    change 2 • (s y - s o) = (u i).val y
    rw [smul_sub, hs, hs, (u i).property, sub_zero]
  have hdiv {δ : ℝ} (hδ : 0 < δ) : ∃ n : ℕ, ∀ m : ℕ, n ≤ m → M / (m + 1) ≤ δ := by
    obtain ⟨n, hn⟩ := exists_nat_gt (M / δ)
    refine ⟨n, fun m hm ↦ ?_⟩
    have h1 : (n : ℝ) ≤ m := Nat.cast_le.2 hm
    rw [div_lt_iff₀ hδ] at hn
    rw [div_le_iff₀ (by positivity)]
    nlinarith
  have hb (i : ι) : BddAbove (N i) := by
    obtain ⟨δ, hδ, hev⟩ := exists_even (u i)
    obtain ⟨n, hn⟩ := hdiv hδ
    refine ⟨n, fun m ⟨x, p, hp, hpt⟩ ↦ ?_⟩
    by_contra! hlt
    exact hpt (hev x p fun t ↦ (hp t).trans_le (hn m hlt.le))
  have hmem (i : ι) : sSup (N i) ∈ N i := Nat.sSup_mem ⟨0, h0 i⟩ (hb i)
  choose c p hp hpt using hmem
  have hfin (n : ℕ) : {i | sSup (N i) < n}.Finite := by
    obtain ⟨F, hF, h1⟩ := exists_finite (o := o) (δ := M / (n + 1)) (by positivity)
    refine ((hF.image (QuotientAddGroup.mk (s := D))).preimage
      (Subtype.val_injective (p := fun q : Based o ⧸ D ↦ q ≠ 0)).injOn).subset fun i hi ↦ ?_
    obtain ⟨f, hf, v, hv⟩ := h1 (u i) fun x p hp ↦ by
      by_contra h
      exact notMem_of_csSup_lt hi (hb i) ⟨x, p, hp, h⟩
    refine ⟨f, hf, ?_⟩
    rw [← hu i, hv]
    refine (QuotientAddGroup.eq.2 ?_)
    rw [neg_add_cancel_left]
    exact ⟨v, rfl⟩
  refine ⟨ι, ?_, c, p, fun δ hδ ↦ ?_, fun w hw ↦ ?_⟩
  · refine countable_univ_iff.1 ((countable_iUnion fun n ↦ (hfin n).countable).mono fun i _ ↦ ?_)
    exact mem_iUnion.2 ⟨_, Nat.lt_succ_self (sSup (N i))⟩
  · obtain ⟨n, hn⟩ := hdiv hδ
    refine (hfin n).subset fun i hi ↦ ?_
    by_contra hle
    exact hi fun t ↦ (hp i t).trans_le (hn _ (not_lt.1 hle))
  · by_contra hcon
    let i : ι := ⟨QuotientAddGroup.mk w, fun h ↦ hcon (by
      obtain ⟨v, hv⟩ := (QuotientAddGroup.eq_zero_iff _).1 h
      exact ⟨v, hv.symm⟩)⟩
    obtain ⟨v, hv⟩ := QuotientAddGroup.eq.1 (hu i)
    refine hpt i ?_
    have h1 : w = u i + 2 • v := by
      rw [show (2 • v : Based o) = -u i + w from hv, add_neg_cancel_left]
    have h2 := hw i
    rw [h1] at h2
    change turn ((u i).val + 2 • v.val) (p i) = 0 at h2
    rwa [turn_add, turn_two, sub_self, add_zero] at h2

end TopologyByExample.OpenProblems.Resolved.EvenCovers
