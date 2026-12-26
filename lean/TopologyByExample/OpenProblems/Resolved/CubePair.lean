/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeFill
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic
import TopologyByExample.OpenProblems.Resolved.CubeInner

/-!
# A back and forth argument for pairs in the Hilbert cube

Let `J` be a set of coordinates of the Hilbert cube with infinite complement, and let `p` and `p'`
be two functions on the coordinates which are finite-to-one on infinite subsets of `J`. Then there
is a homeomorphism of the Hilbert cube which maps the set `Core` of all points without coordinates
`1` and `-1` onto itself and the set `Null J p` of all points of the core whose coordinates in `J`
tend to zero when `p` tends to infinity onto the set `Null J p'`. The homeomorphism is a limit of
homeomorphisms which are constructed back and forth, by the absorption property and the unknotting
theorem for `Z`-sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.CubeUnknot

open CubeMatch

/-- The function is finite-to-one on an infinite subset of `J`. -/
@[expose] def Spread (J : Set ℕ) (p : ℕ → ℕ) : Prop :=
  ∃ P ⊆ J, P.Infinite ∧ ∀ n, {j | j ∈ P ∧ p j ≤ n}.Finite

section Envelope

private theorem zset_faces (n : ℕ) : Zset {x : Cube | ∃ a < n, ¬ Inner (x a)} := by
  induction n with
  | zero =>
    have h : {x : Cube | ∃ a < 0, ¬ Inner (x a)} = ∅ := by
      ext x
      simp
    rw [h]
    exact zset_of_inner isClosed_empty fun n ↦ ⟨n, le_rfl, fun x hx ↦ hx.elim⟩
  | succ n ih =>
    have h : {x : Cube | ∃ a < n + 1, ¬ Inner (x a)} =
        {x | ∃ a < n, ¬ Inner (x a)} ∪ {x | ¬ Inner (x n)} := by
      ext x
      constructor
      · rintro ⟨a, ha, h⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 ha with ha | rfl
        · exact .inl ⟨a, ha, h⟩
        · exact .inr h
      · rintro (⟨a, ha, h⟩ | h)
        · exact ⟨a, by omega, h⟩
        · exact ⟨n, by omega, h⟩
    rw [h]
    exact ih.union (zset_face n)

private def env (J : Set ℕ) (p : ℕ → ℕ) (n : ℕ) : Set Cube :=
  {x | ∃ a < n, ¬ Inner (x a)} ∪ {x | ∀ j ∈ J, n ≤ p j → |(x j : ℝ)| ≤ 1 / 2}

private theorem zset_env {J : Set ℕ} {p : ℕ → ℕ} (hp : Spread J p) (n : ℕ) :
    Zset (env J p n) := by
  refine (zset_faces n).union (zset_of_inner ?_ fun m ↦ ?_)
  · simp only [ofPred_forall]
    exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_le
      (continuous_subtypeVal.comp (continuous_apply j)).abs continuous_const
  · obtain ⟨P, hPJ, hP, hfin⟩ := hp
    obtain ⟨j, hjP, hj⟩ := (hP.sdiff ((hfin n).union (finite_lt_nat m))).nonempty
    simp only [mem_union, mem_ofPred_eq, not_or, not_and, not_le, not_lt] at hj
    exact ⟨j, hj.2, fun x hx ↦ (hx j (hPJ hjP) (hj.1 hjP).le).trans_lt (by norm_num)⟩

private theorem exists_env_of_null {J : Set ℕ} {p : ℕ → ℕ} {x : Cube} (hx : x ∈ Null J p) :
    ∃ n, x ∈ env J p n := (hx.2 (1 / 2) (by norm_num)).imp fun _ h ↦ .inr h

private theorem exists_env_of_core {J : Set ℕ} {p : ℕ → ℕ} {x : Cube} (hx : x ∉ Core) :
    ∃ n, x ∈ env J p n := by
  obtain ⟨a, ha⟩ := not_forall.1 hx
  exact ⟨a + 1, .inl ⟨a, Nat.lt_succ_self a, ha⟩⟩

end Envelope

section Step

variable {J : Set ℕ} {p p' : ℕ → ℕ}

/-- A partial solution. -/
private def Sol (J : Set ℕ) (p p' : ℕ → ℕ) (H : Cube ≃ₜ Cube) (C : Set Cube) : Prop :=
  Zset C ∧ C.Nonempty ∧ (∀ x ∈ C, x ∈ Core ↔ H x ∈ Core) ∧
    ∀ x ∈ C, x ∈ Null J p ↔ H x ∈ Null J p'

private theorem half_step (hJ : Jᶜ.Infinite) (hp' : Spread J p') {H : Cube ≃ₜ Cube}
    {C K : Set Cube} (h : Sol J p p' H C) (hK : Zset K) (l : ℕ) {c : ℝ} (hc : 0 < c) :
    ∃ H', Sol J p p' H' (C ∪ K) ∧ (∀ x ∈ C, H' x = H x) ∧ (∀ x, Close l c (H' x) (H x)) ∧
      ∀ x, Close l c (H'.symm x) (H.symm x) := by
  obtain ⟨hC, hne, hcore, hnull⟩ := h
  obtain ⟨P, hPJ, hP, hfin⟩ := hp'
  obtain ⟨N, δ, hδ, hN⟩ := exists_modulus H.symm.continuous l hc
  have hε : 0 < min c δ / 6 := by positivity
  obtain ⟨f, hf, hfi, hfD, hfn, hfcore, hfnull, hfZ⟩ := exists_fill hPJ hP hJ hfin hC.1.isCompact
    hne H (hC.image H) hcore hnull (max l N) hε
  have hCK := hC.union hK
  have := isCompact_iff_compactSpace.1 hCK.1.isCompact
  have hr₁ : range (fun x : (C ∪ K : Set Cube) ↦ H x) = H '' (C ∪ K) := by
    rw [image_eq_range]
  have hc₂ : Continuous fun x : (C ∪ K : Set Cube) ↦ f x := hf.comp continuous_subtypeVal
  obtain ⟨g, hg, hgn⟩ := exists_unknot (i₁ := fun x : (C ∪ K : Set Cube) ↦ H x)
    (i₂ := fun x : (C ∪ K : Set Cube) ↦ f x) (H.continuous.comp continuous_subtypeVal) hc₂
    (H.injective.comp Subtype.val_injective) (hfi.comp Subtype.val_injective)
    (hr₁ ▸ hCK.image H) (hfZ.mono (isCompact_range hc₂).isClosed (by
      rintro _ ⟨x, rfl⟩
      exact ⟨x, rfl⟩)) (max l N) hε fun x ↦ (hfn x).symm
  have h6 : 6 * (min c δ / 6) = min c δ := by ring
  rw [h6] at hgn
  have hH (x : Cube) (hx : x ∈ C ∪ K) : H.trans g x = f x := hg ⟨x, hx⟩
  refine ⟨H.trans g, ⟨hCK, hne.inl, fun x hx ↦ ?_, fun x hx ↦ ?_⟩, fun x hx ↦
    (hH x (.inl hx)).trans (hfD x hx), fun x ↦ (hgn (H x)).mono (le_max_left _ _)
      (min_le_left _ _), fun x ↦ ?_⟩
  · rw [hH x hx]
    exact hfcore x
  · rw [hH x hx]
    exact hfnull x
  · have h1 := hgn (g.symm x)
    rw [g.apply_symm_apply] at h1
    exact hN _ _ (h1.symm.mono (le_max_right _ _) (min_le_right _ _))

private theorem Sol.swap {H : Cube ≃ₜ Cube} {C : Set Cube} (h : Sol J p p' H C) :
    Sol J p' p H.symm (H '' C) := by
  refine ⟨h.1.image H, h.2.1.image _, ?_, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    rw [H.symm_apply_apply]
    exact (h.2.2.1 x hx).symm
  · rintro _ ⟨x, hx, rfl⟩
    rw [H.symm_apply_apply]
    exact (h.2.2.2 x hx).symm

private theorem full_step (hJ : Jᶜ.Infinite) (hp : Spread J p) (hp' : Spread J p')
    {H : Cube ≃ₜ Cube} {C K K' : Set Cube} (h : Sol J p p' H C) (hK : Zset K) (hK' : Zset K')
    (l : ℕ) {c : ℝ} (hc : 0 < c) : ∃ H' C', Sol J p p' H' C' ∧ C ⊆ C' ∧ K ⊆ C' ∧ K' ⊆ H' '' C' ∧
      (∀ x ∈ C, H' x = H x) ∧ (∀ x, Close l (2 * c) (H' x) (H x)) ∧
        ∀ x, Close l (2 * c) (H'.symm x) (H.symm x) := by
  obtain ⟨H₁, h₁, heq, hn, hn'⟩ := half_step hJ hp' h hK l hc
  obtain ⟨G, h₂, heq₂, hn₂, hn₂'⟩ := half_step hJ hp h₁.swap hK' l hc
  have hsub : C ∪ K ⊆ G '' (H₁ '' (C ∪ K) ∪ K') := fun x hx ↦
    ⟨H₁ x, .inl ⟨x, hx, rfl⟩, by rw [heq₂ _ ⟨x, hx, rfl⟩, H₁.symm_apply_apply]⟩
  refine ⟨G.symm, G '' (H₁ '' (C ∪ K) ∪ K'), h₂.swap, subset_union_left.trans hsub,
    subset_union_right.trans hsub, fun x hx ↦ ⟨G x, ⟨x, .inr hx, rfl⟩, G.symm_apply_apply x⟩,
    fun x hx ↦ ?_, fun x ↦ ?_, fun x ↦ ?_⟩
  · rw [← heq x hx, ← G.symm_apply_apply (H₁ x), heq₂ _ ⟨x, .inl hx, rfl⟩, H₁.symm_apply_apply]
  · rw [two_mul]
    exact (hn₂' x).trans (hn x)
  · rw [two_mul]
    exact (hn₂ x).trans (hn' x)

end Step

/-- There is a homeomorphism of the Hilbert cube which maps the core onto itself and `Null J p` onto
`Null J p'`. -/
theorem exists_pair {J : Set ℕ} {p p' : ℕ → ℕ} (hJ : Jᶜ.Infinite) (hp : Spread J p)
    (hp' : Spread J p') : ∃ H : Cube ≃ₜ Cube, (∀ x, x ∈ Core ↔ H x ∈ Core) ∧
      ∀ x, x ∈ Null J p ↔ H x ∈ Null J p' := by
  let St := {q : (Cube ≃ₜ Cube) × Set Cube // Sol J p p' q.1 q.2}
  have hstep (n : ℕ) (q : St) : ∃ q' : St, q.val.2 ⊆ q'.val.2 ∧ env J p n ⊆ q'.val.2 ∧
      env J p' n ⊆ q'.val.1 '' q'.val.2 ∧ (∀ x ∈ q.val.2, q'.val.1 x = q.val.1 x) ∧
      (∀ x, Close n (2 * (1 / 2) ^ n) (q'.val.1 x) (q.val.1 x)) ∧
        ∀ x, Close n (2 * (1 / 2) ^ n) (q'.val.1.symm x) (q.val.1.symm x) := by
    obtain ⟨H', C', h1, h2⟩ := full_step hJ hp hp' q.property (zset_env hp n) (zset_env hp' n) n
      (c := (1 / 2) ^ n) (by positivity)
    exact ⟨⟨(H', C'), h1⟩, h2⟩
  choose nx h1 h2 h3 h4 h5 h6 using hstep
  have hmid : (fun _ ↦ mid) ∈ Core := fun _ ↦ inner_mid
  have hnull (p : ℕ → ℕ) : (fun _ ↦ mid) ∈ Null J p :=
    ⟨hmid, fun ε hε ↦ ⟨0, fun j _ _ ↦ by simpa [mid] using hε.le⟩⟩
  let q₀ : St := ⟨(.refl Cube, {fun _ ↦ mid}), zset_of_inner isClosed_singleton fun n ↦
    ⟨n, le_rfl, by rintro _ rfl; exact inner_mid⟩, singleton_nonempty _, by
      rintro _ rfl
      exact iff_of_true hmid hmid, by
      rintro _ rfl
      exact iff_of_true (hnull p) (hnull p')⟩
  let q : ℕ → St := fun n ↦ Nat.rec q₀ (fun n s ↦ nx n s) n
  have hmono : Monotone fun n ↦ (q n).val.2 := monotone_nat_of_le_succ fun n ↦ h1 n (q n)
  have hsame (m k : ℕ) : ∀ x ∈ (q m).val.2, (q (m + k)).val.1 x = (q m).val.1 x := by
    induction k with
    | zero => exact fun _ _ ↦ rfl
    | succ k ih => exact fun x hx ↦
        (h4 (m + k) (q (m + k)) x (hmono (Nat.le_add_right m k) hx)).trans (ih x hx)
  obtain ⟨H, hH⟩ := exists_limit (fun n ↦ (q n).val.1) (fun n ↦ h5 n (q n)) fun n ↦ h6 n (q n)
  have hval (m : ℕ) (x : Cube) (hx : x ∈ (q m).val.2) : H x = (q m).val.1 x := by
    funext i
    refine tendsto_nhds_unique (hH x i) (tendsto_atTop_of_eventually_const (i₀ := m) fun n hn ↦ ?_)
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    rw [hsame m k x hx]
  have key (x : Cube) (hx : (∃ n, x ∈ env J p n) ∨ ∃ n, H x ∈ env J p' n) :
      ∃ m, x ∈ (q m).val.2 := by
    rcases hx with ⟨n, hn⟩ | ⟨n, hn⟩
    · exact ⟨n + 1, h2 n (q n) hn⟩
    · obtain ⟨y, hy, hyx⟩ := h3 n (q n) hn
      have hyC : y ∈ (q (n + 1)).val.2 := hy
      have h7 : H y = H x := (hval (n + 1) y hyC).trans hyx
      exact ⟨n + 1, H.injective h7 ▸ hyC⟩
  have key₁ (x : Cube) (hx : (∃ n, x ∈ env J p n) ∨ ∃ n, H x ∈ env J p' n) :
      (x ∈ Core ↔ H x ∈ Core) ∧ (x ∈ Null J p ↔ H x ∈ Null J p') := by
    obtain ⟨m, hm⟩ := key x hx
    rw [hval m x hm]
    exact ⟨(q m).property.2.2.1 x hm, (q m).property.2.2.2 x hm⟩
  refine ⟨H, fun x ↦ ?_, fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩⟩
  · by_cases h7 : x ∈ Core
    · by_cases h8 : H x ∈ Core
      · exact iff_of_true h7 h8
      · exact (key₁ x (.inr (exists_env_of_core h8))).1
    · exact (key₁ x (.inl (exists_env_of_core h7))).1
  · exact (key₁ x (.inl (exists_env_of_null hx))).2.1 hx
  · exact (key₁ x (.inr (exists_env_of_null hx))).2.2 hx

end TopologyByExample.OpenProblems.Resolved.CubeUnknot

end
