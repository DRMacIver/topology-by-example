/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.ClosedPoset
import TopologyByExample.Forcing.CreatureQSet.Fusion
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Conditions inside `ℵ₁` sets

Let `R` be a relation of being far without free sequences, with a countably compact family of
points, and let `z` be an ultrafilter. If `ℵ₁` sets of natural numbers with infinite finite
intersections have infinite pseudo-intersections, then each countable set of points with `z` in its
closure has a stronger one inside `ℵ₁` given sets around `z`.

* `HasPseudointersections`: the hypothesis.
* `PointFamily.exists_deep_all`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I R k z : ZFSet.{u}}
variable {D N T W a b c d f g q w v x α β δ η ξ : ZFSet.{u}}

/-- Every `ω₁`-sequence of sets of natural numbers with infinite finite intersections has an
infinite pseudo-intersection. -/
@[expose] def HasPseudointersections (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ T ∈ V, ZFSet.IsFunc (aleph1In V) (powersetIn V ZFSet.omega) T →
    (∀ F : Set ZFSet.{u}, F.Finite → (∀ α ∈ F, α ∈ aleph1In V) → ∀ k ∈ ZFSet.omega,
      ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∀ α ∈ F, n ∈ apply T α) →
    ∃ S ∈ V, IsInfiniteSubOmega S ∧ ∀ α ∈ aleph1In V, AlmostSubset S (apply T α)

namespace PointFamily

variable (S : PointFamily V I R k)

include S

private theorem around_finite (hzu : IsUltra V (· ∈ z)) (hW : W ∈ reals V) (hWz : Around V R z W)
    {T : ZFSet.{u} → ZFSet.{u}} {F : Set ZFSet.{u}} (hF : F.Finite)
    (h : ∀ α ∈ F, T α ∈ reals V ∧ Around V R z (T α)) :
    ∃ D ∈ reals V, Around V R z D ∧ D ⊆ W ∧ ∀ α ∈ F, D ⊆ T α := by
  induction F, hF using Set.Finite.induction_on with
  | empty => exact ⟨W, hW, hWz, fun _ h ↦ h, fun _ h ↦ h.elim⟩
  | insert _ _ ih =>
    rename_i α F _ _
    obtain ⟨D, hD, hDz, hDW, hDT⟩ := ih fun β hβ ↦ h β (.inr hβ)
    obtain ⟨hα, hαz⟩ := h α (.inl rfl)
    refine ⟨D ∩ T α, inter_reals hD hα, hDz.inter S.toFarRel (fun _ h _ h' ↦ hzu.inter h h') hD hα
      hαz, fun _ h ↦ hDW (ZFSet.mem_inter.mp h).1, fun β hβ n hn ↦ ?_⟩
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hn
    rcases hβ with rfl | hβ
    exacts [h2, hDT β hβ h1]

/-- One point of the closure of a condition inside `ℵ₁` given sets around `z`. -/
private theorem exists_point (hP : HasPseudointersections V) (hzu : IsUltra V (· ∈ z))
    (hbs : b ⊆ I) (hb : b ∈ V) (hbc : IsCountableIn V b) (hbz : Adh V R k b (· ∈ z)) (hT : T ∈ V)
    (hTf : ZFSet.IsFunc (aleph1In V) (reals V) T)
    (hTz : ∀ α ∈ aleph1In V, Around V R z (apply T α)) (hW : W ∈ reals V)
    (hWz : Around V R z W) :
    ∃ ξ ∈ I, Adh V R k b (In k ξ) ∧ (∀ α ∈ aleph1In V, Deep V R k ξ (apply T α)) ∧
      Deep V R k ξ W := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hr := reals_mem (V := V)
  have hWV := trans hr hW
  have hk := S.filt_mem
  obtain ⟨η₀, hη₀, -⟩ := S.exists_in_of_adh hbs hbz hW hWz
  obtain ⟨e, he, hef, hes⟩ := CreatureQSet.exists_repeating hb hbc hη₀
  have heb {n} (hn : n ∈ ZFSet.omega) : apply e n ∈ b := apply_mem_codomain hef hn
  have hTr {α} (hα : α ∈ aleph1In V) : apply T α ∈ reals V := apply_mem_codomain hTf hα
  let P (α n : ZFSet.{u}) := In k (apply e n) (apply T α ∩ W)
  have hPd : Definable2 V P := by
    refine .mem' (.pair (defTerm_apply he (.var 1)) ?_) (.const hk)
    exact defTerm_inter (defTerm_apply hT (.var 0)) (.const hWV)
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable h1 hr
    (P := fun α A ↦ ∀ n ∈ ZFSet.omega, n ∈ A ↔ P α n)
    (.ball' (.const hω) (.iff (.mem' (.var 0) (.var 2)) (hPd.app (.var 1) (.var 0))))
    fun α hα ↦ ⟨ZFSet.sep (P α) ZFSet.omega, mem_reals.mpr ⟨sep_mem_of_definable
      (hPd.app (.const (trans h1 hα)) (.var 0)) hω, ZFSet.sep_subset⟩, fun n hn ↦ by
        rw [ZFSet.mem_sep, and_iff_right hn]⟩
  obtain ⟨X, hX, ⟨hXs, hXi⟩, hXa⟩ := hP g hg hgf fun F hF hFs m hm ↦ by
    obtain ⟨D, hD, hDz, hDW, hDT⟩ := S.around_finite hzu hW hWz (T := fun α ↦ apply T α) hF
      fun α hα ↦ ⟨hTr (hFs α hα), hTz α (hFs α hα)⟩
    obtain ⟨η, hη, hηD⟩ := S.exists_in_of_adh hbs hbz hD hDz
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, hn, hne⟩ := hes η hη (m + 1)
    refine ⟨zfNat n, zfNat_mem_omega n, zfNat_mem_iff.mpr hn, fun α hα ↦
      (hgs α (hFs α hα) _ (zfNat_mem_omega n)).mpr ?_⟩
    have h : apply e (zfNat n) = η := apply_eq_of_mem (isFunction_of_isFunc hef) hne
    change In k (apply e (zfNat n)) _
    rw [h]
    exact (S.isUltra (hbs hη)).up hηD (inter_reals (hTr (hFs α hα)) hW) fun i hi ↦
      ZFSet.mem_inter.mpr ⟨hDT α hα hi, hDW hi⟩
  -- a subsequence with indices in `X`
  obtain ⟨s, hs, hsf, hss⟩ := exists_selector_of_definable hω S.idx_mem
    (P := fun m η ↦ ∃ n ∈ X, m ∈ n ∧ apply e n = η)
    (.bex' (.const hX) (.and (.mem' (.var 1) (.var 0)) (.eq' (defTerm_apply he (.var 0)) (.var 2))))
    fun m hm ↦ by
      obtain ⟨n, hn, hmn⟩ := hXi m hm
      exact ⟨_, hbs (heb (hXs hn)), n, hn, hmn, rfl⟩
  obtain ⟨ξ, hξ, hcl⟩ := S.cluster s hs hsf
  -- almost all terms of the subsequence contain each of the sets
  have hdeep {A α : ZFSet.{u}} (hα : α ∈ aleph1In V) (hA : A ∈ reals V)
      (hs : apply T α ∩ W ⊆ A) : Deep V R k ξ A := fun D hD hf hξD ↦ by
    obtain ⟨m, hm, hma⟩ := hXa α hα
    obtain ⟨m', hm', hmm, hn⟩ := hcl A hA D hD (S.symm hD hA hf) hξD m hm
    obtain ⟨n, hnX, hmn, hne⟩ := hss m' hm'
    have hnω := hXs hnX
    have hmn' : m ∈ n := (isOrdinal_omega.mem hnω).isTransitive.mem_trans hmm hmn
    have h := (hgs α hα n hnω).mp (hma n hnX hmn')
    refine hn (hne ▸ (S.isUltra (hbs (heb hnω))).up h hA hs)
  refine ⟨ξ, hξ, fun A hA hAb a ha hξa hf ↦ ?_, fun α hα ↦
    hdeep hα (hTr hα) fun _ h ↦ (ZFSet.mem_inter.mp h).1,
    hdeep (omega_subset_aleph1In ZFSet.omega_zero) hW fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  obtain ⟨m, hm, -, hn⟩ := hcl A hA a ha hf hξa ∅ ZFSet.omega_zero
  obtain ⟨n, hnX, -, hne⟩ := hss m hm
  exact hn (hne ▸ hAb _ (heb (hXs hnX)))

/-- **Conditions inside `ℵ₁` sets.** Each condition has a stronger one such that all points in its
closure are deep in `ℵ₁` given sets around `z`. -/
theorem exists_deep_all (hP : HasPseudointersections V) (hF : NoFree V R) (hz : z ∈ V)
    (hzu : IsUltra V (· ∈ z)) (hb : b ∈ closers V I R k z) (hT : T ∈ V)
    (hTf : ZFSet.IsFunc (aleph1In V) (reals V) T)
    (hTz : ∀ α ∈ aleph1In V, Around V R z (apply T α)) :
    ∃ d ∈ closers V I R k z, CloserLe V R k d b ∧
      ∀ ξ ∈ I, Adh V R k d (In k ξ) → ∀ α ∈ aleph1In V, Deep V R k ξ (apply T α) := by
  have hI := S.idx_mem
  have h1 := aleph1In_mem (M := V)
  have hr := reals_mem (V := V)
  obtain ⟨hbV, hbs, hbc, hbz⟩ := (mem_closers hI).mp hb
  have hTr {α} (hα : α ∈ aleph1In V) : apply T α ∈ reals V := apply_mem_codomain hTf hα
  let D := ZFSet.sep (fun ξ ↦ Adh V R k b (In k ξ) ∧
    ∀ α ∈ aleph1In V, Deep V R k ξ (apply T α)) I
  have hDd : Definable1 V fun ξ ↦ Adh V R k b (In k ξ) ∧
      ∀ α ∈ aleph1In V, Deep V R k ξ (apply T α) := by
    refine .and (S.definable_adh.app (.const hbV) (.var 0)) (.ball' (.const h1) ?_)
    exact S.definable_deep.app (.var 1) (defTerm_apply hT (.var 0))
  have hD : D ∈ V := sep_mem_of_definable hDd hI
  have hDs : D ⊆ I := ZFSet.sep_subset
  have hDc : ∀ c ⊆ D, ∀ ξ ∈ I, Adh V R k c (In k ξ) → ξ ∈ D := fun c hc ξ hξ h ↦
    ZFSet.mem_sep.mpr ⟨hξ, S.adh_trans (fun _ h ↦ hDs (hc h))
      (fun η hη ↦ (ZFSet.mem_sep.mp (hc hη)).2.1) h, fun α hα ↦
        S.deep_of_adh (fun _ h ↦ hDs (hc h)) (fun η hη ↦ (ZFSet.mem_sep.mp (hc hη)).2.2 α hα)
          (hTr hα) h⟩
  obtain ⟨d, hd, hdD, hdc, hdz⟩ := S.exists_countable hF hz hzu hD hDs
    (fun c _ hc _ ↦ hDc c hc) fun A hA hAD a ha haz hfar ↦ by
      obtain ⟨D', hD', h2, h3⟩ := S.between hA ha hfar
      obtain ⟨E, hE, h4, h5⟩ := S.between (co_mem hD') ha h3
      obtain ⟨ξ, hξ, hξb, hξT, hξE⟩ := S.exists_point hP hzu hbs hbV hbc hbz hT hTf hTz hE
        ⟨a, ha, haz, h5⟩
      exact S.not_far (S.isUltra hξ) hA hD' (hAD ξ (ZFSet.mem_sep.mpr ⟨hξ, hξb, hξT⟩))
        (((S.isUltra hξ).ultra hD').resolve_right (hξE _ (co_mem hD') h4)) h2
  exact ⟨d, (mem_closers hI).mpr ⟨hd, fun _ h ↦ hDs (hdD h), hdc, hdz⟩,
    fun ξ hξ ↦ (ZFSet.mem_sep.mp (hdD hξ)).2.1,
    fun ξ hξ h ↦ (ZFSet.mem_sep.mp (hDc d hdD ξ hξ h)).2.2⟩

end PointFamily

end TopologyByExample.Forcing.CompactPoints
