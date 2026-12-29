/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConnectedEfimov.Step
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
import all TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
import TopologyByExample.Theorems.ProductStages

/-!
# A slowly varying sequence clustering in the connected Fedorchuk compactum

Under `◇`, let `K ⊆ [0, 1]^{ω₁}` be the connected Fedorchuk compactum. We build a sequence
`seed h : ℕ → [0, 1]^{ω₁}`, one coordinate at a time, such that

* consecutive terms become close in every coordinate (`seed_slow`);
* every cluster point lies in `K` (`seed_clusterPt_mem`);
* no subsequence converges (`seed_not_tendsto`).

At stage `γ` the new coordinate follows the splitting map of `K` away from the stage-`γ` split
point, and near the split point it oscillates slowly between `0` and `1` along every set of
indices listed before `γ` (by a continuum-hypothesis enumeration of `Set ℕ`) on which the
sequence approaches the split point.

This file was written by Claude Opus (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Filter Topology Set Uniformity Function
open scoped Cardinal

open TopologyByExample.ProductStages

namespace TopologyByExample.ConnectedEfimov

open ConnectedFedorchuk

/-- The stages `ω₁`. -/
public abbrev Stage : Type := OrdinalCombinatorics.OmegaOne

/-- The ambient cube `[0, 1]^{ω₁}`. -/
public abbrev Amb : Type := Stage → unitInterval

noncomputable section

local instance : OrderBot OrdinalCombinatorics.OmegaOne :=
  WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne

/-- The connected Fedorchuk compactum as a subset of the cube. -/
public def KSet (h : OrdinalCombinatorics.Diamond) : Set Amb :=
  XSet (chosenData h)

public theorem isClosed_KSet (h : OrdinalCombinatorics.Diamond) : IsClosed (KSet h) :=
  isClosed_XSet _

/-- A surjection from the stages onto `Set ℕ`, from the continuum hypothesis. -/
theorem exists_enum (h : OrdinalCombinatorics.Diamond) :
    ∃ E : Stage → Set ℕ, Surjective E := by
  have hle : #(Set ℕ) ≤ #Stage := by
    rw [cardinal_stageOrd, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0,
      OrdinalCombinatorics.Diamond.continuum_hypothesis h]
  obtain ⟨e⟩ := (Cardinal.le_def (Set ℕ) Stage).1 hle
  exact ⟨invFun e, invFun_surjective e.injective⟩

/-- The enumeration of `Set ℕ` by stages. -/
def enum (h : OrdinalCombinatorics.Diamond) : Stage → Set ℕ :=
  Classical.choose (exists_enum h)

theorem enum_surjective (h : OrdinalCombinatorics.Diamond) : Surjective (enum h) :=
  Classical.choose_spec (exists_enum h)

/-- Distance below `γ` to the stage-`γ` split point (zero at the bottom stage). -/
def dd (D : FedorchukData) (γ : Stage) (x : Amb) : ℝ :=
  if hγ : ⊥ < γ then distBelow γ hγ x (splitPt D γ) else 0

theorem dd_of_pos (D : FedorchukData) {γ : Stage} (hγ : ⊥ < γ) (x : Amb) :
    dd D γ x = distBelow γ hγ x (splitPt D γ) :=
  dite_eq_left hγ

theorem continuous_dd (D : FedorchukData) (γ : Stage) : Continuous (dd D γ) := by
  by_cases hγ : ⊥ < γ
  · have heq : dd D γ = fun x ↦ distBelow γ hγ x (splitPt D γ) := funext (dd_of_pos D hγ)
    rw [heq]
    exact continuous_distBelow_left γ hγ (splitPt D γ)
  · have heq : dd D γ = fun _ ↦ 0 := funext fun _ ↦ dite_eq_right hγ
    rw [heq]
    exact continuous_const

theorem dd_mem (D : FedorchukData) (γ : Stage) (x : Amb) : 0 ≤ dd D γ x ∧ dd D γ x ≤ 1 := by
  by_cases hγ : ⊥ < γ
  · rw [dd_of_pos D hγ]
    exact ⟨distBelow_nonneg _ _ _ _, distBelow_le_one _ _ _ _⟩
  · simp only [dd, dite_eq_right hγ, le_refl, zero_le_one, and_self]

theorem dd_sat (D : FedorchukData) {γ : Stage} {x y : Amb} (hxy : Agree γ x y) :
    dd D γ x = dd D γ y := by
  by_cases hγ : ⊥ < γ
  · rw [dd_of_pos D hγ, dd_of_pos D hγ, distBelow_sat_left hγ hxy]
  · simp only [dd, dite_eq_right hγ]

theorem continuousAt_splitMap_of_dd_pos (D : FedorchukData) {γ : Stage} {x : Amb}
    (hx : 0 < dd D γ x) : ContinuousAt (fun y ↦ (splitMap D γ y : ℝ)) x := by
  by_cases hγ : ⊥ < γ
  · rw [dd_of_pos D hγ, distBelow_pos_iff] at hx
    exact continuous_subtypeVal.continuousAt.comp (splitMap_cont D γ hx)
  · simp only [dd, dite_eq_right hγ, lt_self_iff_false] at hx

/-- The first `γ` coordinates of a family of coordinate sequences, padded by zero. -/
def trunc (γ : Stage) (prev : ∀ ξ < γ, ℕ → unitInterval) (n : ℕ) : Amb :=
  fun ξ ↦ if hξ : ξ < γ then prev ξ hξ n else 0

/-- The sets listed before `γ` along which the sequence `w` approaches the split point. -/
def killSets (h : OrdinalCombinatorics.Diamond) (γ : Stage) (w : ℕ → Amb) : Set (Set ℕ) :=
  {A | ∃ ξ < γ, enum h ξ = A ∧ A.Infinite ∧
    Tendsto (fun n ↦ dd (chosenData h) γ (w n)) (atTop ⊓ 𝓟 A) (𝓝 0)}

theorem killSets_countable (h : OrdinalCombinatorics.Diamond) (γ : Stage) (w : ℕ → Amb) :
    (killSets h γ w).Countable := by
  refine ((countable_Iio_stageOrd γ).image (enum h)).mono ?_
  rintro A ⟨ξ, hξ, rfl, -⟩
  exact ⟨ξ, hξ, rfl⟩

/-- The conclusion of `slow_step` for the data of stage `γ`. -/
def StepSpec (h : OrdinalCombinatorics.Diamond) (γ : Stage) (w : ℕ → Amb) (t : ℕ → ℝ) :
    Prop :=
  (∀ n, t n ∈ Icc (0 : ℝ) 1) ∧
    Tendsto (fun n ↦ t (n + 1) - t n) atTop (𝓝 0) ∧
    (∀ ε > 0, ∀ᶠ n in atTop, ε ≤ dd (chosenData h) γ (w n) →
      t n = (splitMap (chosenData h) γ (w n) : ℝ)) ∧
    ∀ A ∈ killSets h γ w, (∃ᶠ n in atTop ⊓ 𝓟 A, t n = 0) ∧ (∃ᶠ n in atTop ⊓ 𝓟 A, t n = 1)

theorem exists_stepSpec (h : OrdinalCombinatorics.Diamond) (γ : Stage) {w : ℕ → Amb}
    (hw : Tendsto (fun n ↦ (w n, w (n + 1))) atTop (𝓤 Amb)) : ∃ t, StepSpec h γ w t :=
  slow_step hw (continuous_dd _ γ) (dd_mem _ γ)
    (fun _ hx ↦ continuousAt_splitMap_of_dd_pos _ hx)
    (fun x ↦ (splitMap (chosenData h) γ x).property) (killSets_countable h γ w)
    (fun _ hA ↦ by obtain ⟨_, _, _, _, hA⟩ := hA; exact hA)
    (fun _ hA ↦ by obtain ⟨_, _, _, hA, _⟩ := hA; exact hA)

open scoped Classical in
/-- One stage of the recursion. -/
def stepFn (h : OrdinalCombinatorics.Diamond) (γ : Stage) (prev : ∀ ξ < γ, ℕ → unitInterval) :
    ℕ → unitInterval :=
  if hw : Tendsto (fun n ↦ (trunc γ prev n, trunc γ prev (n + 1))) atTop (𝓤 Amb) then
    fun n ↦ ⟨Classical.choose (exists_stepSpec h γ hw) n,
      (Classical.choose_spec (exists_stepSpec h γ hw)).1 n⟩
  else fun _ ↦ 0

/-- The coordinate sequences of the seed. -/
def coord (h : OrdinalCombinatorics.Diamond) : Stage → ℕ → unitInterval :=
  wellFounded_lt.fix (stepFn h)

theorem coord_eq (h : OrdinalCombinatorics.Diamond) (γ : Stage) :
    coord h γ = stepFn h γ (fun ξ _ ↦ coord h ξ) :=
  wellFounded_lt.fix_eq _ γ

/-- The seed sequence in the cube. -/
public def seed (h : OrdinalCombinatorics.Diamond) (n : ℕ) : Amb :=
  fun γ ↦ coord h γ n

theorem trunc_agree (h : OrdinalCombinatorics.Diamond) (γ : Stage) (n : ℕ) :
    Agree γ (trunc γ (fun ξ _ ↦ coord h ξ) n) (seed h n) :=
  fun ξ hξ ↦ by simp only [trunc, dite_eq_left hξ, seed]

theorem tendsto_uniformity_unitInterval {u : ℕ → unitInterval}
    (hu : Tendsto (fun n ↦ (u (n + 1) : ℝ) - u n) atTop (𝓝 0)) :
    Tendsto (fun n ↦ (u n, u (n + 1))) atTop (𝓤 unitInterval) := by
  rw [tendsto_uniformity_iff_dist_tendsto_zero]
  have heq : (fun n ↦ dist (u n, u (n + 1)).1 (u n, u (n + 1)).2) =
      fun n ↦ |(u (n + 1) : ℝ) - u n| := by
    funext n
    rw [Subtype.dist_eq, Real.dist_eq, abs_sub_comm]
  rw [heq]
  exact (tendsto_zero_iff_abs_tendsto_zero _).mp hu

theorem coord_slow (h : OrdinalCombinatorics.Diamond) (γ : Stage) :
    Tendsto (fun n ↦ (coord h γ (n + 1) : ℝ) - coord h γ n) atTop (𝓝 0) := by
  rw [coord_eq]
  unfold stepFn
  split_ifs with hw
  · exact (Classical.choose_spec (exists_stepSpec h γ hw)).2.1
  · simpa only [sub_self] using tendsto_const_nhds

theorem trunc_slow (h : OrdinalCombinatorics.Diamond) (γ : Stage) :
    Tendsto (fun n ↦ (trunc γ (fun ξ _ ↦ coord h ξ) n, trunc γ (fun ξ _ ↦ coord h ξ) (n + 1)))
      atTop (𝓤 Amb) := by
  rw [Pi.uniformity, tendsto_iInf]
  intro ξ
  rw [tendsto_comap_iff]
  by_cases hξ : ξ < γ
  · simpa only [comp_def, trunc, dite_eq_left hξ] using
      tendsto_uniformity_unitInterval (coord_slow h ξ)
  · simp only [comp_def, trunc, dite_eq_right hξ]
    exact tendsto_const_pure.mono_right (pure_le_iff.2 fun _ hs ↦ refl_mem_uniformity hs)

theorem coord_spec (h : OrdinalCombinatorics.Diamond) (γ : Stage) :
    StepSpec h γ (trunc γ (fun ξ _ ↦ coord h ξ)) (fun n ↦ (coord h γ n : ℝ)) := by
  have hw := trunc_slow h γ
  have hc : coord h γ = fun n ↦ ⟨Classical.choose (exists_stepSpec h γ hw) n,
      (Classical.choose_spec (exists_stepSpec h γ hw)).1 n⟩ := by
    rw [coord_eq]
    unfold stepFn
    rw [dite_eq_left hw]
  rw [hc]
  exact Classical.choose_spec (exists_stepSpec h γ hw)

/-- Every coordinate of the seed varies slowly. -/
public theorem seed_slow (h : OrdinalCombinatorics.Diamond) (γ : Stage) :
    Tendsto (fun n ↦ (seed h (n + 1) γ : ℝ) - seed h n γ) atTop (𝓝 0) :=
  coord_slow h γ

/-- Every cluster point of the seed lies in `K`. -/
public theorem seed_clusterPt_mem (h : OrdinalCombinatorics.Diamond) {c : Amb}
    (hc : MapClusterPt c atTop (seed h)) : c ∈ KSet h := by
  set D := chosenData h
  obtain ⟨U, hUle, hU⟩ := mapClusterPt_iff_ultrafilter.1 hc
  intro β
  by_cases hβ : Agree β c (splitPt D β)
  · exact Or.inl hβ
  right
  have hpos : 0 < dd D β c := by
    by_cases hb : ⊥ < β
    · rw [dd_of_pos D hb, distBelow_pos_iff]
      exact hβ
    · exact absurd (fun ξ hξ ↦ absurd (lt_of_lt_of_le hξ (not_lt.1 hb)) (not_lt_bot)) hβ
  have hdd : Tendsto (fun n ↦ dd D β (trunc β (fun ξ _ ↦ coord h ξ) n)) U (𝓝 (dd D β c)) := by
    simp only [dd_sat D (trunc_agree h β _)]
    exact ((continuous_dd D β).tendsto c).comp hU
  have hev : ∀ᶠ n in (U : Filter ℕ), (coord h β n : ℝ) =
      (splitMap D β (seed h n) : ℝ) := by
    have h1 := hdd.eventually (eventually_ge_nhds (half_lt_self hpos))
    have h2 := hUle ((coord_spec h β).2.2.1 _ (half_pos hpos))
    filter_upwards [h1, h2] with n hn1 hn2
    rw [hn2 hn1, splitMap_sat D β (trunc_agree h β n)]
  have hlim1 : Tendsto (fun n ↦ (coord h β n : ℝ)) U (𝓝 (c β : ℝ)) :=
    ((continuous_subtypeVal.comp (continuous_apply β : Continuous fun x : Amb ↦ x β)).tendsto
      c).comp hU
  have hlim2 : Tendsto (fun n ↦ (splitMap D β (seed h n) : ℝ)) U
      (𝓝 (splitMap D β c : ℝ)) :=
    (continuousAt_splitMap_of_dd_pos D hpos).tendsto.comp hU
  exact Subtype.ext (tendsto_nhds_unique (hlim1.congr' hev) hlim2)

/-- Above every stage, a point of `K` lies over a split point. -/
theorem exists_split_over (h : OrdinalCombinatorics.Diamond) {c : Amb} (hc : c ∈ KSet h)
    (ξ : Stage) : ∃ γ > ξ, Agree γ c (splitPt (chosenData h) γ) := by
  set D := chosenData h
  obtain ⟨lam, hlam⟩ := exists_gt ξ
  have hlive : Live D lam c := fun hf ↦ absurd hf (by simp [D, chosenData])
  have hfib := two_pow_aleph_one_le_mk_fiber D (XSet_subset_XStage D lam hc) hlive
  have h2 : (2 : Cardinal) ≤ 2 ^ ℵ₁ :=
    (Cardinal.ofNat_lt_aleph0.le.trans Cardinal.aleph0_lt_aleph_one.le).trans
      (Cardinal.cantor _).le
  have hone : (1 : Cardinal) < #{x : XSet D | Agree lam x.val c} :=
    Cardinal.one_lt_two.trans_le (h2.trans hfib)
  have : Nontrivial {x : XSet D | Agree lam x.val c} := Cardinal.one_lt_iff_nontrivial.1 hone
  obtain ⟨z, hz⟩ := exists_ne (⟨⟨c, hc⟩, agree_refl lam c⟩ : {x : XSet D | Agree lam x.val c})
  have hzc : z.val.val ≠ c := fun he ↦ hz (Subtype.ext (Subtype.ext he))
  have hne : {η : Stage | z.val.val η ≠ c η}.Nonempty := by
    by_contra hemp
    exact hzc (funext fun η ↦ by_contra fun hη ↦ hemp ⟨η, hη⟩)
  set γ := wellFounded_lt.min _ hne with hγ
  have hγmem : z.val.val γ ≠ c γ := wellFounded_lt.min_mem _ hne
  have hagree : Agree γ z.val.val c := fun η hη ↦
    by_contra fun h' ↦ wellFounded_lt.not_lt_min _ h' hη
  have hlamγ : lam ≤ γ := not_lt.1 fun hlt ↦ hγmem (z.property γ hlt)
  refine ⟨γ, hlam.trans_le hlamγ, ?_⟩
  rcases z.val.property γ with hz' | hz'
  · exact agree_trans (agree_symm hagree) hz'
  rcases hc γ with hc' | hc'
  · exact hc'
  exact absurd (hz'.trans ((splitMap_sat D γ hagree).trans hc'.symm)) hγmem

/-- No subsequence of the seed converges. -/
public theorem seed_not_tendsto (h : OrdinalCombinatorics.Diamond) {A : Set ℕ}
    (hA : A.Infinite) (c : Amb) : ¬ Tendsto (seed h) (atTop ⊓ 𝓟 A) (𝓝 c) := by
  intro hc
  set D := chosenData h
  have hne : (atTop ⊓ 𝓟 A).NeBot := by
    rw [← Nat.cofinite_eq_atTop]
    exact frequently_iff_neBot.1 (frequently_cofinite_iff_infinite.2 hA)
  have hmem : c ∈ KSet h :=
    seed_clusterPt_mem h (ClusterPt.mono hc.mapClusterPt (map_mono inf_le_left))
  obtain ⟨ξ, hξ⟩ := enum_surjective h A
  obtain ⟨γ, hγ, hag⟩ := exists_split_over h hmem ξ
  have hγpos : ⊥ < γ := lt_of_le_of_lt bot_le hγ
  have hkill : A ∈ killSets h γ (trunc γ (fun ξ _ ↦ coord h ξ)) := by
    refine ⟨ξ, hγ, hξ, hA, ?_⟩
    have := ((continuous_dd D γ).tendsto c).comp hc
    rw [dd_of_pos D hγpos c, (distBelow_eq_zero_iff γ hγpos c _).2 hag] at this
    exact this.congr fun n ↦ (dd_sat D (trunc_agree h γ n)).symm
  obtain ⟨h0, h1⟩ := (coord_spec h γ).2.2.2 A hkill
  have hlim : Tendsto (fun n ↦ (coord h γ n : ℝ)) (atTop ⊓ 𝓟 A) (𝓝 (c γ : ℝ)) :=
    ((continuous_subtypeVal.comp (continuous_apply γ : Continuous fun x : Amb ↦ x γ)).tendsto
      c).comp hc
  have e0 : (c γ : ℝ) = 0 := isClosed_singleton.mem_of_frequently_of_tendsto h0 hlim
  have e1 : (c γ : ℝ) = 1 := isClosed_singleton.mem_of_frequently_of_tendsto h1 hlim
  rw [e0] at e1
  exact zero_ne_one e1

end

end TopologyByExample.ConnectedEfimov
