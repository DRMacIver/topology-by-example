/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerStages
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.TreeHurewicz
import TopologyByExample.Theorems.GammaSelection

/-!
# Borel τ-covers and subsets

Under the continuum hypothesis there are sets of reals `Y ⊆ X` such that `X` satisfies the selection
principle `S₁(Τ, Γ)` for countable Borel covers, while `Y` does not satisfy `S_fin(Τ, Τ)` for
countable Borel covers. Hence none of the classes `S₁(Τ, Γ)`, `S₁(Τ, Τ)` and `S_fin(Τ, Τ)` for
countable Borel covers is hereditary. The questions are Problem 7.4 in Tsaban, *Selection principles
and special sets of reals* (Open Problems in Topology II, 2007), and Problem 9.6 in Tsaban,
*Selection principles in mathematics: a milestone of open problems* (2003).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.RandomTowers

open SelectionPrinciples

variable {Z : Type} [TopologicalSpace Z] {r : Z → ℕ → ℕ × ℕ}

/-- Borel sets are traces of Borel sets of sequences. -/
theorem exists_measurableSet_of_isBorelSet (hr : IsInducing r) {U : Set Z}
    (hU : Opit2Ch01To17.IsBorelSet U) : ∃ B, MeasurableSet B ∧ U = r ⁻¹' B := by
  refine hU {U | ∃ B, MeasurableSet B ∧ U = r ⁻¹' B} (fun V hV ↦ ?_) ?_ fun f hf ↦ ?_
  · obtain ⟨O, hO, rfl⟩ := hr.isOpen_iff.mp hV
    exact ⟨O, hO.measurableSet, rfl⟩
  · rintro _ ⟨B, hB, rfl⟩
    exact ⟨Bᶜ, hB.compl, rfl⟩
  · choose B hB hfB using hf
    exact ⟨⋃ n, B n, .iUnion hB, by simp only [hfB, preimage_iUnion]⟩

/-- A space with the selections for matrices of Borel sets satisfies `S₁(Τ, Γ)` for countable Borel
covers. -/
theorem borelTauGamma_of [Nonempty Z] (hr : IsInducing r) {X : Set (ℕ → ℕ × ℕ)}
    (hrX : ∀ z, r z ∈ X) (hXr : ∀ x ∈ X, ∃ z, r z = x)
    (hX : ∀ U : ℕ → ℕ → Set (ℕ → ℕ × ℕ), (∀ n m, MeasurableSet (U n m)) → ¬IsBroken U X →
      ∃ f : ℕ → ℕ, ∀ x ∈ X, ∀ᶠ n in atTop, x ∈ U n (f n)) :
    SelectionS1 (Opit2Ch01To17.borelTauCovers Z) (Opit2Ch01To17.borelGammaCovers Z) := by
  intro 𝒰 h𝒰
  have hw (n) : ∃ w : ℕ → Set Z, (∀ m, w m ∈ 𝒰 n) ∧ Function.Injective w ∧ range w = 𝒰 n := by
    have h1 : Infinite (𝒰 n) :=
      (((h𝒰 n).2.2.2.1 (Classical.arbitrary Z)).mono (sep_subset _ _)).to_subtype
    have h2 : Countable (𝒰 n) := (h𝒰 n).2.1.to_subtype
    obtain ⟨e⟩ : Nonempty (ℕ ≃ 𝒰 n) := nonempty_equiv_of_countable
    refine ⟨fun m ↦ e m, fun m ↦ (e m).property, Subtype.val_injective.comp e.injective, ?_⟩
    exact (e.surjective.range_comp Subtype.val).trans Subtype.range_val
  choose w hw hwi hwr using hw
  choose B hBm hB using fun n m ↦
    exists_measurableSet_of_isBorelSet hr ((h𝒰 n).2.2.1 _ (hw n m))
  have hmem (z n m) : r z ∈ B n m ↔ z ∈ w n m := by
    rw [hB n m]
    rfl
  obtain ⟨f, hf⟩ := hX B hBm (by
    rintro ⟨n, ⟨x, hx, h⟩ | ⟨x, hx, y, hy, h, h'⟩⟩
    · obtain ⟨z, rfl⟩ := hXr x hx
      refine (h𝒰 n).2.2.2.1 z ((h.image (w n)).subset ?_)
      rintro U ⟨hU, hz⟩
      obtain ⟨m, rfl⟩ := (hwr n).symm ▸ hU
      exact mem_image_of_mem _ ((hmem z n m).mpr hz)
    · obtain ⟨z, rfl⟩ := hXr x hx
      obtain ⟨z', rfl⟩ := hXr y hy
      have hfin {z z' : Z} (h : {U ∈ 𝒰 n | z ∈ U ∧ z' ∉ U}.Finite) :
          ({m | r z ∈ B n m} \ {m | r z' ∈ B n m}).Finite :=
        (h.preimage (hwi n).injOn).subset fun m hm ↦
          ⟨hw n m, (hmem z n m).mp hm.1, fun h2 ↦ hm.2 ((hmem z' n m).mpr h2)⟩
      exact ((h𝒰 n).2.2.2.2 z z').elim (fun h1 ↦ h (hfin h1)) fun h1 ↦ h' (hfin h1))
  refine ⟨fun n ↦ w n (f n), fun n ↦ hw n _, isGammaCover_range_of_eventually _ (fun n h ↦
    (h𝒰 n).1.not_univ (h ▸ hw n _)) fun z ↦ ?_, countable_range _, ?_⟩
  · exact (hf _ (hrX z)).mono fun n hn ↦ (hmem z n _).mp hn
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).2.2.1 _ (hw n _)

theorem isBorelSet_of_isOpen {U : Set Z} (hU : IsOpen U) : Opit2Ch01To17.IsBorelSet U :=
  fun _ ho _ _ ↦ ho U hU

theorem infinite_col (n : ℕ) : {j | col j = n}.Infinite := by
  refine infinite_of_injective_forall_mem (f := fun i ↦ Nat.pair i n) (fun i i' h ↦ ?_) fun i ↦ ?_
  · exact (Nat.pair_eq_pair.mp h).1
  · simp [col]

/-- The sets of points below a letter in the columns witness that the space does not satisfy
`S_fin(Τ, Τ)` for countable Borel covers. -/
theorem not_borelTauTau_of (hr : Continuous r) {Y : Set (ℕ → ℕ × ℕ)}
    (hrY : ∀ z, r z ∈ Y) (hYr : ∀ x ∈ Y, ∃ z, r z = x)
    (hYl : ∀ x ∈ Y, ∀ᶠ j in atTop, x j ∈ letters j)
    (hYc : ∀ x ∈ Y, ∀ y ∈ Y, (∀ n, ∀ᶠ j in atTop, col j = n → Below (x j) (y j)) ∨
      ∀ n, ∀ᶠ j in atTop, col j = n → Below (y j) (x j))
    (hYf : ∃ x ∈ Y, ∀ y : ℕ → ℕ × ℕ, (∀ᶠ j in atTop, y j = x j) → y ∈ Y)
    (hY : ∀ F : Set (ℕ × (ℕ × ℕ)), (∀ n, {p ∈ F | col p.1 = n}.Finite) →
      (∃ x ∈ Y, {p ∈ F | Below (x p.1) p.2}.Finite) ∨ ∃ y ∈ Y, ∃ z ∈ Y,
        {p ∈ F | Below (y p.1) p.2 ∧ ¬Below (z p.1) p.2}.Infinite ∧
          {p ∈ F | Below (z p.1) p.2 ∧ ¬Below (y p.1) p.2}.Infinite) :
    ¬SelectionSfin (Opit2Ch01To17.borelTauCovers Z) (Opit2Ch01To17.borelTauCovers Z) := by
  classical
  intro h
  let V (p : ℕ × (ℕ × ℕ)) : Set Z := {z | Below (r z p.1) p.2}
  obtain ⟨x₀, hx₀, hx₀f⟩ := hYf
  have hval (j : ℕ) (s : ℕ × ℕ) (j' : ℕ) (hj : j ≠ j') (s' : ℕ × ℕ) :
      ∃ z, r z j = s ∧ r z j' = s' := by
    obtain ⟨z, hz⟩ := hYr (Function.update (Function.update x₀ j' s') j s) (hx₀f _ (by
      filter_upwards [eventually_gt_atTop j, eventually_gt_atTop j'] with i h1 h2
      rw [Function.update_of_ne h1.ne', Function.update_of_ne h2.ne']))
    exact ⟨z, by simp [hz], by simp [hz, Function.update_of_ne hj.symm]⟩
  have hVi : Function.Injective V := by
    rintro ⟨j, s⟩ ⟨j', s'⟩ hV
    have hiff (z) : Below (r z j) s ↔ Below (r z j') s' := Set.ext_iff.mp hV z
    by_cases hj : j = j'
    · subst hj
      obtain ⟨z, hz, -⟩ := hval j s (j + 1) j.lt_succ_self.ne 0
      obtain ⟨z', hz', -⟩ := hval j s' (j + 1) j.lt_succ_self.ne 0
      have h1 := (hiff z).mp (hz ▸ .refl _)
      have h2 := (hiff z').mpr (hz' ▸ .refl _)
      rw [hz] at h1
      rw [hz'] at h2
      rw [h1.antisymm h2]
    · obtain ⟨t, -, ht⟩ := exists_not_below 0 s' le_rfl
      rw [zero_comp] at ht
      obtain ⟨z, hz, hz'⟩ := hval j s j' hj t
      exact (ht (hz' ▸ (hiff z).mp (hz ▸ .refl _))).elim
  let I (n : ℕ) : Set (ℕ × (ℕ × ℕ)) := {p | col p.1 = n ∧ p.2 ∈ letters p.1}
  have hVo (p) : IsOpen (V p) :=
    (isOpen_discrete {s | Below s p.2}).preimage ((continuous_apply p.1).comp hr)
  have hfin {n : ℕ} {x y : Z} (hxy : ∀ᶠ j in atTop, col j = n → Below (r x j) (r y j)) :
      {U ∈ V '' I n | y ∈ U ∧ x ∉ U}.Finite := by
    obtain ⟨J, hJ⟩ := eventually_atTop.mp hxy
    have h1 : (⋃ j ∈ Iio J, (fun s ↦ V (j, s)) '' (letters j : Set (ℕ × ℕ))).Finite :=
      (finite_Iio J).biUnion fun j _ ↦ (Finset.finite_toSet _).image _
    refine h1.subset ?_
    rintro _ ⟨⟨⟨j, s⟩, ⟨hj, hs⟩, rfl⟩, hy, hx⟩
    refine mem_biUnion (x := j) (mem_Iio.mpr (not_le.mp fun hJj ↦ hx ?_)) ⟨s, hs, rfl⟩
    exact (hJ j hJj hj).trans hy
  have hcov (n) : V '' I n ∈ Opit2Ch01To17.borelTauCovers Z := by
    have hinf (z) : {U ∈ V '' I n | z ∈ U}.Infinite := by
      obtain ⟨J, hJ⟩ := eventually_atTop.mp (hYl _ (hrY z))
      have h1 : ({j | col j = n} \ Iio J).Infinite := (infinite_col n).sdiff (finite_Iio J)
      have h2 : Function.Injective fun j ↦ V (j, r z j) := fun j j' h ↦
        congrArg Prod.fst (hVi h)
      refine (h1.image h2.injOn).mono ?_
      rintro _ ⟨j, ⟨hj, hjJ⟩, rfl⟩
      exact ⟨⟨(j, r z j), ⟨hj, hJ j (not_lt.mp hjJ)⟩, rfl⟩, .refl _⟩
    obtain ⟨z₀, -⟩ := hYr x₀ hx₀
    refine ⟨⟨(hinf z₀).nonempty.mono (sep_subset _ _), fun z ↦ (hinf z).nonempty, ?_⟩,
      (to_countable _).image V, ?_, hinf, fun x y ↦ ?_⟩
    · rintro ⟨⟨j, s⟩, -, hU⟩
      obtain ⟨t, -, ht⟩ := exists_not_below 0 s le_rfl
      rw [zero_comp] at ht
      obtain ⟨z, hz, -⟩ := hval j t (j + 1) j.lt_succ_self.ne 0
      exact ht (hz ▸ (hU ▸ mem_univ z : z ∈ V (j, s)))
    · rintro _ ⟨p, -, rfl⟩
      exact isBorelSet_of_isOpen (hVo p)
    · exact (hYc _ (hrY x) _ (hrY y)).symm.imp (fun h ↦ hfin (h n)) fun h ↦ hfin (h n)
  obtain ⟨ℱ, hℱ, hτ⟩ := h (fun n ↦ V '' I n) hcov
  let F : Set (ℕ × (ℕ × ℕ)) := {p | V p ∈ ℱ (col p.1)}
  have hF {p} (hp : p ∈ F) : V p ∈ ⋃ n, ℱ n := mem_iUnion.mpr ⟨_, hp⟩
  have hF' {U} (hU : U ∈ ⋃ n, ℱ n) : ∃ p ∈ F, V p = U := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp hU
    obtain ⟨p, ⟨hp, -⟩, rfl⟩ := (hℱ n).2 hn
    exact ⟨p, by rwa [← hp] at hn, rfl⟩
  rcases hY F fun n ↦ ((hℱ n).1.preimage hVi.injOn).subset fun p hp ↦ hp.2 ▸ hp.1 with
    ⟨x, hx, hxF⟩ | ⟨y, hy, z, hz, h1, h2⟩
  · obtain ⟨z, rfl⟩ := hYr x hx
    refine hτ.2.2.2.1 z ((hxF.image V).subset ?_)
    rintro U ⟨hU, hzU⟩
    obtain ⟨p, hp, rfl⟩ := hF' hU
    exact mem_image_of_mem V ⟨hp, hzU⟩
  · obtain ⟨y, rfl⟩ := hYr y hy
    obtain ⟨z, rfl⟩ := hYr z hz
    exact (hτ.2.2.2.2 y z).elim
      (fun h ↦ h1 ((h.preimage hVi.injOn).subset fun p hp ↦ ⟨hF hp.1, hp.2⟩))
      fun h ↦ h2 ((h.preimage hVi.injOn).subset fun p hp ↦ ⟨hF hp.1, hp.2⟩)

/-- Under the continuum hypothesis there are sets of reals `Y ⊆ X` such that `X` satisfies
`S₁(Τ, Γ)` for countable Borel covers, and `Y` does not satisfy `S_fin(Τ, Τ)` for countable Borel
covers. -/
theorem exists_reals (hCH : continuum.{0} = aleph 1) : ∃ X Y : Set ℝ, Y ⊆ X ∧ Y.Nonempty ∧
    SelectionS1 (Opit2Ch01To17.borelTauCovers X) (Opit2Ch01To17.borelGammaCovers X) ∧
      ¬SelectionSfin (Opit2Ch01To17.borelTauCovers Y) (Opit2Ch01To17.borelTauCovers Y) := by
  obtain ⟨e₀, he₀⟩ := RichTrees.exists_point_embedding
  have h1 : IsEmbedding fun s : ℕ × ℕ ↦ (Nat.pair s.1 s.2 : OnePoint ℕ) :=
    OnePoint.isOpenEmbedding_coe.isEmbedding.comp
      (IsClosedEmbedding.of_continuous_injective_isClosedMap
        (f := fun s : ℕ × ℕ ↦ Nat.pair s.1 s.2) continuous_of_discreteTopology
          Nat.pairEquiv.injective fun _ _ ↦ isClosed_discrete _).isEmbedding
  obtain ⟨e, he⟩ : ∃ e : (ℕ → ℕ × ℕ) → ℝ, IsEmbedding e :=
    ⟨_, he₀.isEmbedding.comp (IsEmbedding.piMap fun _ : ℕ ↦ h1)⟩
  have hback (S : Set (ℕ → ℕ × ℕ)) : ∃ r : ↥(e '' S) → ℕ → ℕ × ℕ, IsInducing r ∧
      (∀ z, r z ∈ S) ∧ ∀ x ∈ S, ∃ z, r z = x := by
    let φ := he.homeomorphImage S
    refine ⟨fun z ↦ (φ.symm z).val, IsInducing.subtypeVal.comp φ.symm.isInducing,
      fun z ↦ (φ.symm z).property, fun x hx ↦ ⟨φ ⟨x, hx⟩, by simp⟩⟩
  obtain ⟨Y, X, hYX, hX, hYl, hYc, hYf, hY⟩ := exists_family hCH
  have hne : (e '' Y).Nonempty := by
    obtain ⟨x, hx, -⟩ := hYf
    exact ⟨_, mem_image_of_mem e hx⟩
  refine ⟨e '' X, e '' Y, image_mono hYX, hne, ?_, ?_⟩
  · obtain ⟨r, hr, hrX, hXr⟩ := hback X
    have := (hne.mono (image_mono hYX)).to_subtype
    exact borelTauGamma_of hr hrX hXr hX
  · obtain ⟨r, hr, hrY, hYr⟩ := hback Y
    exact not_borelTauTau_of hr.continuous hrY hYr hYl hYc hYf hY

theorem borelGammaCovers_subset (X : Type) [TopologicalSpace X] :
    Opit2Ch01To17.borelGammaCovers X ⊆ Opit2Ch01To17.borelTauCovers X := by
  rintro 𝒰 ⟨h, hc, hb⟩
  refine ⟨h.toIsCover, hc, hb, fun x ↦ ?_, fun x y ↦
    .inl ((h.finite_missing y).subset fun U hU ↦ ⟨hU.1, hU.2.2⟩)⟩
  refine (h.infinite.sdiff (h.finite_missing x)).mono ?_
  rintro U ⟨hU, h1⟩
  exact ⟨hU, not_not.mp fun hx ↦ h1 ⟨hU, hx⟩⟩

theorem sfin_of_sOne {X : Type} {𝒜 ℬ : Set (Set (Set X))} (h : SelectionS1 𝒜 ℬ) :
    SelectionSfin 𝒜 ℬ := by
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hr⟩ := h 𝒰 h𝒰
  exact ⟨fun n ↦ {U n}, fun n ↦ ⟨finite_singleton _, singleton_subset_iff.mpr (hU n)⟩, by
    rwa [iUnion_singleton_eq_range]⟩

theorem selectionS1_mono_right {X : Type} {𝒜 ℬ ℬ' : Set (Set (Set X))} (h : SelectionS1 𝒜 ℬ)
    (hℬ : ℬ ⊆ ℬ') : SelectionS1 𝒜 ℬ' := fun 𝒰 h𝒰 ↦
  (h 𝒰 h𝒰).imp fun _ hU ↦ ⟨hU.1, hℬ hU.2⟩

/-- TBE-OP-3740. Under the continuum hypothesis `S_fin(Τ, Τ)` for countable Borel covers is not
hereditary. -/
theorem op3740 (hCH : continuum.{0} = aleph 1) :
    ¬Opit2Ch01To17.TsabanSfinBorelTauTauHereditary := by
  intro h
  obtain ⟨X, Y, hYX, hne, hX, hY⟩ := exists_reals hCH
  have := (hne.mono hYX).to_subtype
  exact hY (h X Y hYX (sfin_of_sOne (selectionS1_mono_right hX (borelGammaCovers_subset X))))

/-- TBE-OP-3430. Under the continuum hypothesis `S₁(Τ, Γ)` for countable Borel covers is not
hereditary. -/
theorem op3430 (hCH : continuum.{0} = aleph 1) :
    ¬Opit2Ch01To17.TsabanS1BorelTauGammaHereditary := by
  intro h
  obtain ⟨X, Y, hYX, hne, hX, hY⟩ := exists_reals hCH
  have := hne.to_subtype
  exact hY (sfin_of_sOne (selectionS1_mono_right (h X Y hYX hX) (borelGammaCovers_subset Y)))

/-- TBE-OP-3758. Under the continuum hypothesis `S₁(Τ, Τ)` for countable Borel covers is not
hereditary. -/
theorem op3758 (hCH : continuum.{0} = aleph 1) :
    ¬SpmAndArxivSurveys.TsabanHeredityBorelTauCoversS1 := by
  intro h
  obtain ⟨X, Y, hYX, hne, hX, hY⟩ := exists_reals hCH
  have := (hne.mono hYX).to_subtype
  exact hY (sfin_of_sOne (h X Y hYX (selectionS1_mono_right hX (borelGammaCovers_subset X))))

end TopologyByExample.OpenProblems.Resolved.RandomTowers
