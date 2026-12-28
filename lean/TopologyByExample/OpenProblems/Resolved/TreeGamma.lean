/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeHurewicz
import TopologyByExample.OpenProblems.Resolved.SplitConstruction

/-!
# A set of reals with `S₁(Γ, Γ)` for all subspaces that is not a QN-space

Under the continuum hypothesis there is a set of reals all subspaces of which satisfy the selection
principle `S₁(Γ, Γ)`, but which is not a QN-space: some sequence of continuous functions converges
to zero at every point of the set, but not quasi-normally. The set consists of `ℵ₁` branches of rich
trees over the one-point compactification of the natural numbers, where good nodes may have any
infinite set of finite successors. The selections are made with the help of a suitable ultrafilter.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter OnePoint Topology Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RichTrees

open SelectionPrinciples

variable {T : Set Word}

/-- If each branch of a rich tree lies in almost all members of countably many sequences of open
sets, then every infinite set of indices has an infinite subset such that the branches of some rich
subtree lie in almost all members of each sequence with index in this subset. -/
theorem exists_common_subset {U : ℕ → ℕ → Set Point} (hU : ∀ n m, IsOpen (U n m))
    (hT : Rich false T) (h0 : [] ∈ T) (hTU : ∀ x ∈ body T, ∀ n, ∀ᶠ m in atTop, x ∈ U n m)
    {B : Set ℕ} (hB : B.Infinite) :
    ∃ B' ⊆ B, B'.Infinite ∧ ∃ T' ⊆ T, Rich false T' ∧ [] ∈ T' ∧
      ∀ n, ∀ᶠ m in atTop, m ∈ B' → body T' ⊆ U n m := by
  obtain ⟨T', hT', hr, hn, h⟩ := exists_infinite_subset (U := fun n m ↦ ⋂ i ∈ Iic n, U i m)
    (fun n m ↦ (finite_Iic n).isOpen_biInter fun i _ ↦ hU i m) hT h0 (fun x hx n ↦ by
      simp only [mem_iInter]
      exact (eventually_all_finite (finite_Iic n)).mpr fun i _ ↦ hTU x hx i) (D := fun _ ↦ B)
    fun _ ↦ hB
  obtain ⟨φ, hφ, hm⟩ := extraction_forall_of_frequently
    fun n ↦ Nat.frequently_atTop_iff_infinite.mpr (h n)
  refine ⟨range φ, range_subset_iff.mpr fun n ↦ (hm n).1, infinite_range_of_injective hφ.injective,
    T', hT', hr, hn, fun n ↦ ?_⟩
  filter_upwards [eventually_ge_atTop (φ n)] with m hnm
  rintro ⟨k, rfl⟩
  exact (hm k).2.trans (biInter_subset_of_mem (mem_Iic.mpr (hφ.le_iff_le.mp hnm)))

theorem measurableSet_limit {U : ℕ → ℕ → Set Point} (hU : ∀ n m, IsOpen (U n m)) :
    @MeasurableSet Point (borel Point) {x | ∀ n, ∀ᶠ m in atTop, x ∈ U n m} := by
  let : MeasurableSpace Point := borel Point
  have : BorelSpace Point := ⟨rfl⟩
  have h : {x | ∀ n, ∀ᶠ m in atTop, x ∈ U n m} = ⋂ n, ⋃ N, ⋂ m, ⋂ _ : N ≤ m, U n m := by
    ext x
    simp [eventually_atTop]
  rw [h]
  exact .iInter fun n ↦ .iUnion fun N ↦ .iInter fun m ↦ .iInter fun _ ↦ (hU n m).measurableSet

/-- Selection along an ultrafilter: if a set is covered by countably many sets, each of which is
contained in almost all members (along the ultrafilter) of countably many sequences of sets, then
one member of each sequence can be selected so that every point is in almost all of them. -/
theorem exists_selection {Y ι : Type*} [Countable ι] (p : Ultrafilter ℕ) {S : ι → Set Y}
    (hS : ∀ y, ∃ i, y ∈ S i) {W : ℕ → ℕ → Set Y}
    (h : ∀ i n, ∀ᶠ m in (p : Filter ℕ), S i ⊆ W n m) :
    ∃ f : ℕ → ℕ, ∀ y, ∀ᶠ n in atTop, y ∈ W n (f n) := by
  obtain ⟨c, hc⟩ := exists_injective_nat ι
  have h1 (n : ℕ) : ∃ m, ∀ i, c i ≤ n → S i ⊆ W n m := by
    have : ∀ᶠ m in (p : Filter ℕ), ∀ i ∈ c ⁻¹' Iic n, S i ⊆ W n m :=
      (eventually_all_finite ((finite_Iic n).preimage hc.injOn)).mpr fun i _ ↦ h i n
    exact this.exists
  choose f hf using h1
  refine ⟨f, fun y ↦ ?_⟩
  obtain ⟨i, hi⟩ := hS y
  filter_upwards [eventually_ge_atTop (c i)] with n hn
  exact hf n i hn hi

/-- Under the continuum hypothesis there is a set `X` of reals all subspaces of which satisfy
`S₁(Γ, Γ)`. It is parametrized by sequences of letters, and for every function some point of `X`
takes infinitely often a finite value above the function. -/
theorem exists_selective (hCH : continuum.{0} = aleph 1) :
    ∃ X : Set ℝ, (∀ Y ⊆ X, SelectionS1 (gammaCovers Y) (gammaCovers Y)) ∧
      ∃ r : X → Point, Continuous r ∧ ∀ g : ℕ → ℕ, ∃ z, ∀ M, ∃ n ≥ M, ∃ a ≥ g n,
        r z n = (a : Letter) := by
  classical
  obtain ⟨e, he⟩ := exists_point_embedding
  have hopens : #(ℕ → ℕ → Opens ℝ) ≤ continuum := by
    have h1 : #(ℕ → Opens ℝ) ≤ continuum := by
      rw [← power_def, mk_nat, ← continuum_power_aleph0]
      exact power_le_power_right SplitPowers.mk_opens_le
    rw [← power_def, mk_nat, ← continuum_power_aleph0]
    exact power_le_power_right h1
  have hO (O : ℕ → ℕ → Opens ℝ) (n m) : IsOpen (e ⁻¹' (O n m : Set ℝ)) :=
    (O n m).isOpen.preimage he.continuous
  let G (O : ℕ → ℕ → Opens ℝ) : Set Point := {x | ∀ n, ∀ᶠ m in atTop, x ∈ e ⁻¹' (O n m : Set ℝ)}
  let ι := {q : Set Word × (ℕ → ℕ → Opens ℝ) // Rich false q.1 ∧ [] ∈ q.1 ∧ body q.1 ⊆ G q.2}
  have hι : Nonempty ι := ⟨⟨(Set.univ, fun _ _ ↦ ⊤), rich_univ, trivial,
    fun x _ n ↦ .of_forall fun m ↦ trivial⟩⟩
  have hιc : #ι ≤ continuum := by
    refine (mk_subtype_le _).trans ?_
    rw [mk_prod, lift_id, lift_id]
    refine mul_le_of_le aleph0_le_continuum ?_ hopens
    have : Countable Letter := inferInstanceAs (Countable (Option ℕ))
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  obtain ⟨p, hp, hpD⟩ := TowerRecursion.exists_generic_ultrafilter hCH hιc
    (fun q ↦ {B | ∃ T' ⊆ q.val.1, Rich false T' ∧ [] ∈ T' ∧
      ∀ n, ∀ᶠ m in atTop, m ∈ B → body T' ⊆ e ⁻¹' (q.val.2 n m : Set ℝ)})
    fun q B hB ↦ exists_common_subset (hO q.val.2) q.property.1 q.property.2.1
      (fun x hx ↦ q.property.2.2 hx) hB
  have hp' : (p : Filter ℕ) ≤ atTop := by rwa [← Nat.cofinite_eq_atTop]
  obtain ⟨task, htask⟩ := exists_enumeration hCH (ι := (ℕ → ℕ → Opens ℝ) × (ℕ → ℕ)) <| by
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le aleph0_le_continuum hopens (by simp)
  have hdense (a) : IsDense false {U | Disjoint (body U) (G (task a).1) ∨
      ∀ n, ∀ᶠ m in (p : Filter ℕ), body U ⊆ e ⁻¹' ((task a).1 n m : Set ℝ)} := by
    intro T hT h0
    obtain ⟨T', hT', hr, hn, h | h⟩ := exists_decided (measurableSet_limit (hO (task a).1)) hT h0
    · obtain ⟨B, hB, T'', hT'', hr', hn', h'⟩ := hpD ⟨(T', (task a).1), hr, hn, h⟩
      refine ⟨T'', .inr fun n ↦ ?_, hT''.trans hT', hr', hn'⟩
      filter_upwards [hp' (h' n), hB] with m hm hmB
      exact hm hmB
    · exact ⟨T', .inl h, hT', hr, hn⟩
  obtain ⟨T, hT, hTc⟩ := exists_trees hdense
  choose x hxT hx using fun a ↦ exists_branch (hT a).1 (hT a).2 (P := fun n ↦ Ici ((task a).2 n))
    fun n A hA ↦ by
      obtain ⟨m, hm, hnm⟩ := hA.infinite.exists_gt ((task a).2 n)
      exact ⟨m, hm, hnm.le⟩
  refine ⟨e '' range x, fun Y hY 𝒰 h𝒰 ↦ ?_, ?_⟩
  · choose w hw hwi using fun n ↦ (h𝒰 n).2.exists_injective_seq
    choose O hOo hOw using fun n m ↦ isOpen_induced_iff.mp ((h𝒰 n).1.isOpen _ (hw n m))
    obtain ⟨a, ha⟩ := htask (fun n m ↦ ⟨O n m, hOo n m⟩, 0)
    have hYw (y : Y) (n : ℕ) : ∀ᶠ m in atTop, y ∈ w n m :=
      (h𝒰 n).2.eventually_mem_of_injective (hw n) (hwi n) y
    have hmem (y : Y) (z : Point) (hz : e z = y) (n m) :
        z ∈ e ⁻¹' ((task a).1 n m : Set ℝ) ↔ y ∈ w n m := by
      rw [ha, ← hOw n m, mem_preimage, hz]
      rfl
    obtain ⟨𝒰', h𝒰', h𝒰c, h𝒰T⟩ := hTc a
    have := h𝒰c.to_subtype
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    obtain ⟨f, hf⟩ := exists_selection p (Y := Y) (W := w) (ι := Iio a ⊕ 𝒰')
      (S := Sum.elim (fun b ↦ {y : Y | e (x b) = y})
        fun U ↦ {y : Y | ∃ z ∈ body U.val, e z = y})
      (fun y ↦ by
        obtain ⟨_, ⟨b, rfl⟩, hb⟩ := hY y.property
        rcases lt_or_ge b a with h | h
        · exact ⟨.inl ⟨b, h⟩, hb⟩
        · obtain ⟨U, hU, hbU⟩ := mem_iUnion₂.mp (h𝒰T b h (hxT b))
          exact ⟨.inr ⟨U, hU⟩, x b, hbU, hb⟩)
      (fun i n ↦ by
        rcases i with b | U
        · by_cases hy : ∃ y : Y, e (x b) = y
          · obtain ⟨y, hy⟩ := hy
            filter_upwards [hp' (hYw y n)] with m hm y' hy'
            rwa [Subtype.ext (hy'.symm.trans hy : (y' : ℝ) = y)]
          · exact .of_forall fun m y hy' ↦ (hy ⟨y, hy'⟩).elim
        · rcases h𝒰' U.property with h | h
          · refine .of_forall fun m y ⟨z, hz, hy⟩ ↦ (disjoint_left.mp h hz fun n ↦ ?_).elim
            exact (hYw y n).mono fun m ↦ (hmem y z hy n m).mpr
          · filter_upwards [h n] with m hm y ⟨z, hz, hy⟩
            exact (hmem y z hy n m).mp (hm hz))
    exact ⟨fun n ↦ w n (f n), fun n ↦ hw n _, range_mem_gammaCovers_of_eventually _
      (fun n ↦ (h𝒰 n).1.isOpen _ (hw n _)) (fun n h ↦ (h𝒰 n).1.not_univ (h ▸ hw n _)) hf⟩
  · obtain ⟨r, hr, -, -, hrs⟩ := exists_code he (range x)
    refine ⟨r, hr, fun g ↦ ?_⟩
    obtain ⟨a, ha⟩ := htask (fun _ _ ↦ ⊤, g)
    obtain ⟨z, hz⟩ := hrs (x a) ⟨a, rfl⟩
    refine ⟨z, fun M ↦ ?_⟩
    obtain ⟨n, hn, b, hb, hxb⟩ := hx a M
    exact ⟨n, hn, b, by simpa [ha] using hb, hz ▸ hxb⟩

/-- A space with a map to the sequences of letters that takes infinitely often finite values above
every function is not a QN-space. -/
theorem not_isQNSpace {X : Type} [TopologicalSpace X] {r : X → Point} (hr : Continuous r)
    (h : ∀ g : ℕ → ℕ, ∃ z, ∀ M, ∃ n ≥ M, ∃ a ≥ g n, r z n = (a : Letter)) :
    ¬SpmAndArxivSurveys.IsQNSpace X := by
  classical
  intro hQ
  let S (k : ℕ) : Set X := r ⁻¹' {x | x k.unpair.1 = (k.unpair.2 : Letter)}
  let F (k : ℕ) : C(X, ℝ) := ⟨(S k).indicator fun _ ↦ (1 / 2 : ℝ) ^ k.unpair.1,
    ((isClopen_value _ _).preimage hr).continuous_indicator continuous_const⟩
  have hF (k : ℕ) (z : X) (hz : r z k.unpair.1 = (k.unpair.2 : Letter)) :
      F k z = (1 / 2 : ℝ) ^ k.unpair.1 :=
    indicator_of_mem (s := S k) hz fun _ ↦ (1 / 2 : ℝ) ^ k.unpair.1
  have hF0 (k : ℕ) (z : X) (hz : r z k.unpair.1 ≠ (k.unpair.2 : Letter)) : F k z = 0 :=
    indicator_of_notMem (s := S k) hz fun _ ↦ (1 / 2 : ℝ) ^ k.unpair.1
  have hpow := tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num)
  have hlim (z : X) : Tendsto (fun k ↦ F k z) atTop (𝓝 0) := by
    rw [Metric.tendsto_atTop']
    intro ε hε
    obtain ⟨N, hN⟩ := (hpow.eventually_lt_const hε).exists_forall_of_atTop
    have hfin : {k : ℕ | k.unpair.1 < N ∧ r z k.unpair.1 = (k.unpair.2 : Letter)}.Finite := by
      refine Finite.of_finite_image (f := fun k ↦ k.unpair.1)
        ((finite_Iio N).subset (image_subset_iff.mpr fun k hk ↦ hk.1)) fun k hk l hl hkl ↦ ?_
      have h1 : k.unpair.1 = l.unpair.1 := hkl
      have h2 : (k.unpair.2 : Letter) = l.unpair.2 := by rw [← hk.2, ← hl.2, h1]
      rw [← Nat.pair_unpair k, ← Nat.pair_unpair l, h1, coe_injective h2]
    obtain ⟨M, hM⟩ := hfin.bddAbove
    refine ⟨M, fun k hk ↦ ?_⟩
    by_cases hz : r z k.unpair.1 = (k.unpair.2 : Letter)
    · have hkN : N ≤ k.unpair.1 := not_lt.mp fun h ↦ (hM ⟨h, hz⟩).not_gt hk
      rw [hF k z hz, dist_zero_right, Real.norm_of_nonneg (by positivity)]
      exact hN _ hkN
    · simpa [hF0 k z hz] using hε
  obtain ⟨ε, -, hε, hev⟩ := hQ F hlim
  have hg (n : ℕ) : ∃ N, ∀ m ≥ N, ε (Nat.pair n m) < (1 / 2 : ℝ) ^ n := by
    have h1 : Tendsto (Nat.pair n) atTop atTop :=
      tendsto_atTop_mono (fun m ↦ Nat.right_le_pair n m) tendsto_id
    exact ((hε.comp h1).eventually_lt_const (by positivity)).exists_forall_of_atTop
  choose g hg using hg
  obtain ⟨z, hz⟩ := h g
  obtain ⟨M, hM⟩ := (hev z).exists_forall_of_atTop
  obtain ⟨n, hn, a, ha, hza⟩ := hz M
  have h1 := hM (Nat.pair n a) (le_trans hn (Nat.left_le_pair n a))
  rw [hF _ z (by simpa using hza), Nat.unpair_pair, abs_of_nonneg (by positivity)] at h1
  exact h1.not_gt (hg n a ha)

/-- Under the continuum hypothesis, not every hereditarily `S₁(Γ, Γ)` set of reals is a
QN-space. -/
theorem op2629 (hCH : continuum.{0} = aleph 1) :
    ¬SpmAndArxivSurveys.SpmHereditarilyS1GammaGammaImpliesQN := by
  intro h
  obtain ⟨X, hX, r, hr, hg⟩ := exists_selective hCH
  exact not_isQNSpace hr hg (h X hX)

end TopologyByExample.OpenProblems.Resolved.RichTrees
