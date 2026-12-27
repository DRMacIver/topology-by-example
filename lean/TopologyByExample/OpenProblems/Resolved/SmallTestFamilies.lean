/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.AttachDim
import TopologyByExample.OpenProblems.Resolved.TestSpace
import TopologyByExample.Theorems.StoneCechDimension
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.Theorems.RigidHI.TwoPairs
import TopologyByExample.Operators.Sum
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Topology.UrysohnsLemma

/-!
# A compact space of covering dimension one without transfinite small inductive dimension

For each `n` there is a compact Hausdorff space `N n` of covering dimension at most one whose small
inductive dimension is greater than `n`. Such spaces are due to P. Vopěnka (1958). Let `X` be the
Stone–Čech compactification of the topological sum of the spaces `N n`. The covering dimension of
`X` is at most one, so its transfinite covering dimension exists.

Fix a free ultrafilter on the natural numbers. Call a closed subset `S` of `X` bad if for each `k`
the trace of `S` on `N n` has small inductive dimension greater than `k` for almost all `n`. If `S`
is bad, choose in almost all traces a point at which the dimension is large, with a function that
witnesses this. The limit of these points is a point of `S` such that all small neighbourhoods have
a bad boundary in `S`. So by induction no bad set has a transfinite small inductive dimension. As
`X` is bad and is the only Hausdorff compactification of `X`, no compactification of `X` has a
transfinite small inductive dimension.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.SmallTest

/-- The set `S` has small inductive dimension less than `k`. -/
def Small {X : Type} [TopologicalSpace X] : ℕ → Set X → Prop
  | 0, S => S = ∅
  | k + 1, S => ∀ x ∈ S, ∀ U : Set X, IsOpen U → x ∈ U → ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      Small k ((S ∩ closure (S ∩ V)) \ V)

theorem small_empty {X : Type} [TopologicalSpace X] : ∀ k, Small k (∅ : Set X)
  | 0 => rfl
  | _ + 1 => fun _ hx ↦ hx.elim

theorem Small.preimage {k : ℕ} : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {e : Y → X} {T : Set X} {S : Set Y}, IsInducing e → Small k T → MapsTo e S T → Small k S := by
  induction k with
  | zero =>
    intro X Y _ _ e T S _ hT h
    obtain rfl : T = ∅ := hT
    exact eq_empty_of_forall_notMem fun y hy ↦ h hy
  | succ k ih =>
    intro X Y _ _ e T S he hT h y hy U hU hyU
    obtain ⟨U', hU', rfl⟩ := he.isOpen_iff.1 hU
    obtain ⟨V, hV, hyV, hVU, hk⟩ := hT (e y) (h hy) U' hU' hyU
    refine ⟨e ⁻¹' V, hV.preimage he.continuous, hyV, preimage_mono hVU, ih he hk ?_⟩
    rintro z ⟨⟨hz, hzc⟩, hzV⟩
    exact ⟨⟨h hz, map_mem_closure he.continuous hzc fun w hw ↦ ⟨h hw.1, hw.2⟩⟩, hzV⟩

theorem Small.mono {X : Type} [TopologicalSpace X] {k : ℕ} {S T : Set X} (h : Small k T)
    (hST : S ⊆ T) : Small k S := h.preimage .id hST

theorem Small.succ {X : Type} [TopologicalSpace X] {k : ℕ} : ∀ {S : Set X}, Small k S →
    Small (k + 1) S := by
  induction k with
  | zero =>
    intro S h
    obtain rfl : S = ∅ := h
    exact small_empty 1
  | succ k ih =>
    intro S h x hx U hU hxU
    obtain ⟨V, hV, hxV, hVU, hk⟩ := h x hx U hU hxU
    exact ⟨V, hV, hxV, hVU, ih hk⟩

theorem Small.le {X : Type} [TopologicalSpace X] {k l : ℕ} {S : Set X} (h : Small k S)
    (hkl : k ≤ l) : Small l S := by
  induction l, hkl using Nat.le_induction with
  | base => exact h
  | succ l _ ih => exact ih.succ

open Attach in
/-- For every `d` there is a compact Hausdorff space of covering dimension at most one and small
inductive dimension at least `d`. -/
theorem exists_space (d : ℕ) : ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
    TopologyByExample.CoveringDimLe X 1 ∧ ¬ Small d (univ : Set X) := by
  induction d with
  | zero =>
    exact ⟨unitInterval, inferInstance, inferInstance, inferInstance,
      PolishSpaces.unitInterval_dimAtMostOne.out, fun h ↦ univ_nonempty.ne_empty h⟩
  | succ d ih =>
    obtain ⟨N, _, _, _, hN, hd⟩ := ih
    have := compactSpace (continuous_constMap N)
    have := compactSpace (continuous_plankMap (Hairy N) N)
    refine ⟨Next N, inferInstance, inferInstance, inferInstance,
      coveringDimLe_plank (coveringDimLe (continuous_constMap N)
        PolishSpaces.unitInterval_dimAtMostOne.out fun _ ↦ hN) hN, fun h ↦ ?_⟩
    let p : unitInterval → Next N := fun t ↦ base _ (base _ t)
    have h01 : p 0 ≠ p 1 := fun h ↦ zero_ne_one (base_injective _ (base_injective _ h))
    obtain ⟨U, V, hU, hV, h0U, h1V, hUV⟩ := t2_separation h01
    obtain ⟨W, hW, h0, hWU, hk⟩ := h (p 0) (mem_univ _) U hU h0U
    have h1 : p 1 ∈ (closure W)ᶜ := fun h ↦
      disjoint_left.1 (hUV.closure_left hV) (closure_mono hWU h) h1V
    obtain ⟨e, he, heW⟩ := exists_copy_of_separation hW isClosed_closure.isOpen_compl
      (disjoint_compl_right.mono_left subset_closure) h0 h1
    refine hd (hk.preimage he.isInducing fun y _ ↦ ⟨⟨mem_univ _, ?_⟩, (heW y).1⟩)
    rw [univ_inter]
    exact not_not.1 (heW y).2

/-! ### Bad sets -/

section Bad

variable {N : ℕ → Type} [∀ n, TopologicalSpace (N n)] {K : Type} [TopologicalSpace K]

/-- The traces of the set have large small inductive dimension. -/
def Bad (e : ∀ n, N n → K) (S : Set K) : Prop :=
  ∀ k, ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), ¬ Small k (e n ⁻¹' S)

theorem not_transfiniteSmallIndLe [CompactSpace K] [∀ n, CompactSpace (N n)] [∀ n, T2Space (N n)]
    [∀ n, Nonempty (N n)] {e : ∀ n, N n → K} (he : ∀ n, Continuous (e n))
    (hext : ∀ f : ∀ n, N n → unitInterval, (∀ n, Continuous (f n)) →
      ∃ F : K → unitInterval, Continuous F ∧ ∀ n x, F (e n x) = f n x)
    (hN : ∀ n, ¬ Small n (univ : Set (N n))) (α : Ordinal.{0}) :
    ¬ PearlTopologyProceedings1.TransfiniteSmallIndLe α K := by
  classical
  have hge : ∀ k, ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), k ≤ n := fun k ↦
    (Nat.hyperfilter_le_atTop (eventually_ge_atTop k))
  intro h
  refine h (fun _ S ↦ IsClosed S → ¬ Bad e S) (fun γ S hstep hS hbad ↦ ?_) isClosed_univ fun k ↦ ?_
  swap
  · filter_upwards [hge k] with n hn hk
    exact hN n (hk.le hn)
  let k : ℕ → ℕ := fun n ↦ Nat.findGreatest (fun k ↦ ¬ Small k (e n ⁻¹' S)) n
  have hk : ∀ j, ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), j ≤ k n := fun j ↦ by
    filter_upwards [hge j, hbad j] with n hn hj
    exact Nat.le_findGreatest hn hj
  -- the points at which the dimension of the traces is large
  have hpt : ∀ n, ∃ (x : N n) (f : N n → unitInterval), Continuous f ∧ f x = 0 ∧
      (1 ≤ k n → e n x ∈ S ∧ ∀ V : Set (N n), IsOpen V → x ∈ V → (∀ y ∈ V, f y ≠ 1) →
        ¬ Small (k n - 1) ((e n ⁻¹' S ∩ closure (e n ⁻¹' S ∩ V)) \ V)) := fun n ↦ by
    by_cases hn : 1 ≤ k n
    · have h1 : ¬ Small (k n) (e n ⁻¹' S) :=
        Nat.findGreatest_of_ne_zero (P := fun k ↦ ¬ Small k (e n ⁻¹' S)) (n := n) rfl
          (Nat.one_le_iff_ne_zero.1 hn)
      obtain ⟨j, hj⟩ : ∃ j, k n = j + 1 := ⟨k n - 1, by omega⟩
      rw [hj] at h1
      simp only [Small, not_forall, not_exists, not_and] at h1
      obtain ⟨x, hx, U, hU, hxU, h1⟩ := h1
      obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
        (isClosed_singleton (x := x)) hU.isClosed_compl (disjoint_singleton_left.2 fun h ↦ h hxU)
      refine ⟨x, fun y ↦ projIcc 0 1 zero_le_one (f y), continuous_projIcc.comp f.continuous,
        by simp [hf0 rfl], fun _ ↦ ⟨hx, fun V hV hxV hV1 ↦ ?_⟩⟩
      rw [hj, Nat.add_sub_cancel]
      refine h1 V hV hxV fun y hy ↦ not_not.1 fun hyU ↦ hV1 y hy ?_
      simp [hf1 hyU]
    · exact ⟨Classical.arbitrary _, fun _ ↦ 0, continuous_const, rfl, fun h ↦ (hn h).elim⟩
  choose x f hf hx0 hx using hpt
  obtain ⟨F, hF, hFf⟩ := hext f hf
  obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds
    ((hyperfilter ℕ).map fun n ↦ e n (x n)) (by simp)
  have hz' : Tendsto (fun n ↦ e n (x n)) (hyperfilter ℕ : Filter ℕ) (𝓝 z) := hz
  have hzS : z ∈ S := hS.mem_of_tendsto hz' ((hk 1).mono fun n hn ↦ (hx n hn).1)
  have hzF : F z = 0 := by
    refine tendsto_nhds_unique ((hF.tendsto z).comp hz') (tendsto_const_nhds.congr fun n ↦ ?_)
    exact ((hFf n (x n)).trans (hx0 n)).symm
  obtain ⟨V, hV, hzV, hVF, hL⟩ := hstep z hzS (F ⁻¹' {1}ᶜ) (isOpen_compl_singleton.preimage hF)
    (by simp [hzF])
  have hLbad : Bad e ((S ∩ closure (S ∩ V)) \ V) := fun j ↦ by
    filter_upwards [hk (j + 1), hz'.eventually (hV.mem_nhds hzV)] with n hn hnV hsmall
    refine (hx n (by omega)).2 (e n ⁻¹' V) (hV.preimage (he n)) hnV (fun y hy ↦ ?_)
      ((hsmall.le (by omega)).mono ?_)
    · rw [← hFf]
      exact hVF hy
    · rintro y ⟨⟨hy, hyc⟩, hyV⟩
      exact ⟨⟨hy, map_mem_closure (he n) hyc fun w hw ↦ hw⟩, hyV⟩
  rcases hL with hL | ⟨β, -, hβ⟩
  · obtain ⟨n, hn⟩ := (hLbad 0).exists
    exact hn (by rw [hL, preimage_empty]; rfl)
  · exact hβ ((hS.inter isClosed_closure).sdiff hV) hLbad

end Bad

/-- A compact space of covering dimension at most one has transfinite covering dimension at most
one. -/
theorem transfiniteCoveringDimLe_one {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (h : TopologyByExample.CoveringDimLe X 1) :
    PearlTopologyProceedings1.TransfiniteCoveringDimLe 1 X := by
  classical
  refine ⟨fun σ ↦ if σ = ∅ then 1 else 0, by simp, fun σ a hσ ha hess ↦ ?_⟩
  rcases σ.eq_empty_or_nonempty with rfl | ⟨b, hb⟩
  · simp
  refine (hess.2 ?_).elim
  obtain ⟨u, v, hu, hv, huv⟩ := RigidHI.pairs h a.val.1 a.val.2 b.val.1 b.val.2 a.property.1
    a.property.2.1 b.property.1 b.property.2.1 a.property.2.2 b.property.2.2
  have hab : b ≠ a := fun h ↦ ha (h ▸ hb)
  choose U V hU hV hUA hVB hd using fun p : {p : Set X × Set X // IsClosed p.1 ∧ IsClosed p.2 ∧
    Disjoint p.1 p.2} ↦ normal_separation p.property.1 p.property.2.1 p.property.2.2
  refine ⟨fun p ↦ if p = a then {x | u x < 0} else if p = b then {x | v x < 0} else U p,
    fun p ↦ if p = a then {x | 0 < u x} else if p = b then {x | 0 < v x} else V p,
    fun p _ ↦ ?_, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · have hc : ∀ w : C(X, ℝ), IsOpen {x | w x < 0} ∧ IsOpen {x | 0 < w x} ∧
        Disjoint {x | w x < 0} {x | 0 < w x} := fun w ↦
      ⟨isOpen_lt w.continuous continuous_const, isOpen_lt continuous_const w.continuous,
        disjoint_left.2 fun x hx hx' ↦ lt_asymm (show w x < 0 from hx) hx'⟩
    by_cases hpa : p = a
    · subst hpa
      simp only [ite_true]
      refine ⟨(hc u).1, (hc u).2.1, (hc u).2.2, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
      · simp [hu.1 x hx]
      · simp [hu.2 x hx]
    · by_cases hpb : p = b
      · subst hpb
        simp only [hpa, ite_true, ite_false]
        refine ⟨(hc v).1, (hc v).2.1, (hc v).2.2, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
        · simp [hv.1 x hx]
        · simp [hv.2 x hx]
      · simp only [hpa, hpb, ite_false]
        exact ⟨hU p, hV p, hd p, hUA p, hVB p⟩
  · have h1 := mem_iInter₂.1 hx a (mem_insert a σ)
    have h2 := mem_iInter₂.1 hx b (mem_insert_of_mem a hb)
    simp only [hab, ite_true, ite_false, mem_compl_iff, mem_union, mem_ofPred_eq, not_or,
      not_lt] at h1 h2
    exact huv x (le_antisymm h1.2 h1.1) (le_antisymm h2.2 h2.1)

/-- TBE-OP-4479: there is a normal space with transfinite covering dimension such that no Hausdorff
compactification has a transfinite small inductive dimension. -/
theorem op4479 : PearlTopologyProceedings1.PearlR08NormalTrdimNoCompactificationWithTrind := by
  choose N tN hc h2 h1 hd using exists_space
  have hne : ∀ n, Nonempty (N n) := fun n ↦ by
    by_contra h
    rw [not_nonempty_iff] at h
    exact hd n (univ_eq_empty_iff.2 h ▸ small_empty n)
  have hY : TopologyByExample.CoveringDimLe (Σ n, N n) 1 := by
    refine PolishSpaces.coveringDimLe_of_iUnion_isClosed (fun n ↦ range (Sigma.mk n))
      (fun n ↦ (IsClosedEmbedding.sigmaMk (σ := N) (i := n)).isClosed_range)
      (eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨x.1, x.2, rfl⟩) fun n ↦ ?_
    exact PolishSpaces.coveringDimLe_range IsEmbedding.sigmaMk (h1 n)
  refine ⟨StoneCech (Σ n, N n), inferInstance, 1, inferInstance, inferInstance,
    transfiniteCoveringDimLe_one (coveringDimLe_stoneCech hY), ?_⟩
  intro K _ e _ _ he hde
  have hsurj : Surjective e := range_eq_univ.1
    ((isCompact_range he.continuous).isClosed.closure_eq.symm.trans hde.closure_eq)
  let φ : StoneCech (Σ n, N n) ≃ₜ K :=
    (Equiv.ofBijective e ⟨he.injective, hsurj⟩).toHomeomorphOfIsInducing he.isInducing
  refine fun β ↦ not_transfiniteSmallIndLe (e := fun n x ↦ φ (stoneCechUnit ⟨n, x⟩))
    (fun n ↦ φ.continuous.comp (continuous_stoneCechUnit.comp continuous_sigmaMk))
    (fun f hf ↦ ?_) hd β
  have hg : Continuous fun x : Σ n, N n ↦ f x.1 x.2 := continuous_sigma hf
  refine ⟨stoneCechExtend hg ∘ φ.symm, (continuous_stoneCechExtend hg).comp φ.symm.continuous,
    fun n x ↦ ?_⟩
  simp only [comp_apply, Homeomorph.symm_apply_apply]
  exact congrFun (stoneCechExtend_extends hg) ⟨n, x⟩

end TopologyByExample.OpenProblems.Resolved.SmallTest
