/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseStrata
public import Mathlib.Topology.Connected.LocallyPathConnected
public import TopologyByExample.Theorems.CountableDispersionSet
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.PathToArc

/-!
# Dense stratifications of countable powers

In a countable power `ℕ → A`, the sequences which eventually agree with a given one form a dense
set. If `A` is path connected and locally path connected and every stratum of a dense
stratification contains such a set, then the refinement is path connected and locally path
connected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

/-- The sequences which agree with `z` from some index on. -/
def powerTail {A : Type*} (z : ℕ → A) : Set (ℕ → A) := {x | ∃ n, ∀ k ≥ n, x k = z k}

section Tail

variable {A : Type*} [TopologicalSpace A]

theorem dense_powerTail (z : ℕ → A) : Dense (powerTail z) := by
  intro x
  refine mem_closure_of_tendsto (b := atTop) (f := fun n k ↦ if k < n then x k else z k)
    (tendsto_pi_nhds.2 fun k ↦ tendsto_const_nhds.congr' ?_) (.of_forall fun n ↦ ⟨n, fun k hk ↦
      ite_eq_right (not_lt.2 hk)⟩)
  filter_upwards [eventually_gt_atTop k] with n hn using (ite_eq_left hn).symm

omit [TopologicalSpace A] in
theorem disjoint_powerTail {y z : ℕ → A} (h : ∀ n, ∃ k ≥ n, y k ≠ z k) :
    Disjoint (powerTail y) (powerTail z) := by
  refine disjoint_left.2 fun x ⟨m, hm⟩ ⟨n, hn⟩ ↦ ?_
  obtain ⟨k, hk, hyz⟩ := h (max m n)
  exact hyz ((hm k (le_of_max_le_left hk)).symm.trans (hn k (le_of_max_le_right hk)))

/-- Sequences agreeing with `z` from the index `m` on do not exhaust any tail set locally. -/
theorem dense_powerTail_diff [Nontrivial A] (y z : ℕ → A) (m : ℕ) :
    Dense (powerTail y \ {x | ∀ k ≥ m, x k = z k}) := by
  intro x
  choose a ha using fun k ↦ exists_ne (z k)
  refine mem_closure_of_tendsto (b := atTop)
    (f := fun n k ↦ if k < n then x k else if k = n then a k else y k)
    (tendsto_pi_nhds.2 fun k ↦ tendsto_const_nhds.congr' ?_) ?_
  · filter_upwards [eventually_gt_atTop k] with n hn using (ite_eq_left hn).symm
  · filter_upwards [eventually_ge_atTop m] with n hn
    refine ⟨⟨n + 1, fun k hk ↦ ?_⟩, fun h ↦ ha n ?_⟩
    · simp [show ¬k < n by lia, show k ≠ n by lia]
    · simpa using h n hn

end Tail

namespace DenseStrata

variable {A P : Type*} [TopologicalSpace A] [PartialOrder P] (D : DenseStrata (ℕ → A) P)

/-- A map into the refinement is continuous at a point if it is so for the original topology and
the stratum does not leave the upper set nearby. -/
theorem continuousAt_of {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (D : DenseStrata X P) {f : Y → D.Space} {y : Y} (hf : ContinuousAt (D.forget ∘ f) y)
    (hr : ∀ᶠ z in 𝓝 y, D.rank (D.forget (f y)) ≤ D.rank (D.forget (f z))) :
    ContinuousAt f y := by
  intro s hs
  obtain ⟨U, hU, hyU, hUs⟩ := D.mem_nhds_iff.1 hs
  rw [mem_map]
  filter_upwards [hf (hU.mem_nhds hyU), hr] with z hz hz'
  exact hUs _ hz hz'

/-- The box restricting the coordinates below `N` to given sets. -/
def box (N : ℕ) (V : ℕ → Set A) : Set (ℕ → A) := {x | ∀ k < N, x k ∈ V k}

theorem isOpen_box {N : ℕ} {V : ℕ → Set A} (hV : ∀ k, IsOpen (V k)) : IsOpen (box N V) := by
  have : box N V = ⋂ k ∈ Finset.range N, (fun x : ℕ → A ↦ x k) ⁻¹' V k := by ext; simp [box]
  exact this ▸ isOpen_biInter_finset fun k _ ↦ (hV k).preimage (continuous_apply k)

/-- The part of a box above a stratum. -/
def part (N : ℕ) (V : ℕ → Set A) (q : P) : Set D.Space :=
  {x | D.forget x ∈ box N V ∧ q ≤ D.rank (D.forget x)}

/-- A path in a power that immediately enters a given tail set and does not move the first `N`
coordinates. -/
theorem exists_path_enter [PathConnectedSpace A] (x w : ℕ → A) (N : ℕ) :
    ∃ g : I → ℕ → A, Continuous g ∧ g 0 = x ∧ (∀ s, 0 < s → g s ∈ powerTail w) ∧
      ∀ s, ∀ k < N, g s k = x k := by
  let c : ∀ k, Path (x k) (w k) := fun k ↦ PathConnectedSpace.somePath _ _
  let g : I → ℕ → A := fun s k ↦
    if k < N then x k else (c k).extend ((k + 1) * (s : ℝ))
  refine ⟨g, ?_, ?_, fun s hs ↦ ?_, fun s k hk ↦ by simp only [g, hk, ite_true]⟩
  · refine continuous_pi fun k ↦ ?_
    by_cases hk : k < N
    · simpa only [g, hk, ite_true] using continuous_const
    · simp only [g, hk, ite_false]
      exact (c k).continuous_extend.comp (continuous_const.mul continuous_subtypeVal)
  · funext k
    by_cases hk : k < N <;> simp [g, hk]
  · have hs' : (0 : ℝ) < s := hs
    obtain ⟨m, hm⟩ := exists_nat_ge (1 / (s : ℝ))
    refine ⟨max N m, fun k hk ↦ ?_⟩
    have hmk : (m : ℝ) ≤ k := by exact_mod_cast le_of_max_le_right hk
    have : 1 ≤ (k + 1) * (s : ℝ) := by
      rw [div_le_iff₀ hs'] at hm
      nlinarith
    simp only [g, not_lt.2 (le_of_max_le_left hk), ite_false]
    exact (c k).extend_of_one_le this

variable {D} {t : P → ℕ → A} (ht : ∀ p, powerTail (t p) ⊆ D.rank ⁻¹' {p})
  {N : ℕ} {V : ℕ → Set A}

include ht

/-- From each point there is a path which immediately enters a given larger stratum. -/
theorem joinedIn_enter [PathConnectedSpace A] {x : D.Space} (hx : D.forget x ∈ box N V)
    {p q : P} (hp : D.rank (D.forget x) ≤ p) (hq : q ≤ D.rank (D.forget x)) :
    ∃ z ∈ powerTail (t p), z ∈ box N V ∧ JoinedIn (D.part N V q) x (D.forget.symm z) := by
  obtain ⟨g, hg, hg0, hgt, hgN⟩ := exists_path_enter (D.forget x) (t p) N
  have hgb : ∀ s, g s ∈ box N V := fun s k hk ↦ (hgN s k hk).symm ▸ hx k hk
  have hr : ∀ s : I, 0 < s → D.rank (g s) = p := fun s hs ↦ ht p (hgt s hs)
  have hge : ∀ s, D.rank (D.forget x) ≤ D.rank (g s) := fun s ↦ by
    rcases (unitInterval.nonneg s).eq_or_lt with h | h
    · rw [← show (0 : I) = s from Subtype.ext h, hg0]
    · rw [hr s h]
      exact hp
  have hc : Continuous fun s ↦ D.forget.symm (g s) := by
    refine continuous_iff_continuousAt.2 fun s ↦ D.continuousAt_of hg.continuousAt ?_
    rcases (unitInterval.nonneg s).eq_or_lt with h | h
    · obtain rfl : (0 : I) = s := Subtype.ext h
      refine .of_forall fun u ↦ ?_
      change D.rank (g 0) ≤ D.rank (g u)
      rw [hg0]
      exact hge u
    · filter_upwards [lt_mem_nhds (show (0 : I) < s from h)] with u hu
      exact ((hr s h).trans (hr u hu).symm).le
  refine ⟨g 1, hgt 1 zero_lt_one, hgb 1, ⟨⟨⟨_, hc⟩, ?_, rfl⟩, fun s ↦ ⟨hgb s, hq.trans (hge s)⟩⟩⟩
  exact congrArg D.forget.symm hg0

/-- Points of one tail set are joined inside it. -/
theorem joinedIn_tail [PathConnectedSpace A] (hV : ∀ k, IsPathConnected (V k)) {p q : P}
    (hq : q ≤ p) {z w : ℕ → A} (hz : z ∈ powerTail (t p)) (hzb : z ∈ box N V)
    (hw : w ∈ powerTail (t p)) (hwb : w ∈ box N V) :
    JoinedIn (D.part N V q) (D.forget.symm z) (D.forget.symm w) := by
  have hk : ∀ k, ∃ c : Path (z k) (w k), (k < N → ∀ s, c s ∈ V k) ∧
      (z k = w k → ∀ s, c s = z k) := fun k ↦ by
    by_cases he : z k = w k
    · exact ⟨(Path.refl _).cast rfl he.symm, fun hk _ ↦ hzb k hk, fun _ _ ↦ rfl⟩
    by_cases hk : k < N
    · obtain ⟨c, hc⟩ := (hV k).joinedIn _ (hzb k hk) _ (hwb k hk)
      exact ⟨c, fun _ ↦ hc, fun h ↦ (he h).elim⟩
    · exact ⟨PathConnectedSpace.somePath _ _, fun h ↦ (hk h).elim, fun h ↦ (he h).elim⟩
  choose c hcV hce using hk
  obtain ⟨m, hm⟩ := hz
  obtain ⟨n, hn⟩ := hw
  have hr : ∀ s : I, D.rank (fun k ↦ c k s) = p := fun s ↦ ht p ⟨max m n, fun k hk ↦ by
    have hmk := hm k (le_of_max_le_left hk)
    exact (hce k (hmk.trans (hn k (le_of_max_le_right hk)).symm) s).trans hmk⟩
  have hcc : Continuous fun s : I ↦ D.forget.symm fun k ↦ c k s :=
    continuous_iff_continuousAt.2 fun s ↦ D.continuousAt_of
      (continuous_pi fun k ↦ (c k).continuous).continuousAt
      (.of_forall fun u ↦ ((hr s).trans (hr u).symm).le)
  exact ⟨⟨⟨_, hcc⟩, congrArg D.forget.symm (funext fun k ↦ (c k).source),
    congrArg D.forget.symm (funext fun k ↦ (c k).target)⟩,
    fun s ↦ ⟨fun k hk ↦ hcV k hk s, hq.trans (hr s).ge⟩⟩

theorem isPathConnected_part [PathConnectedSpace A] (hVo : ∀ k, IsOpen (V k))
    (hV : ∀ k, IsPathConnected (V k)) (q : P) : IsPathConnected (D.part N V q) := by
  obtain ⟨c, hcb, hc⟩ := (dense_powerTail (t q)).inter_open_nonempty (box N V)
    (isOpen_box hVo) ⟨fun k ↦ (hV k).nonempty.some, fun k _ ↦ (hV k).nonempty.some_mem⟩
  have hcq : D.rank c = q := ht q hc
  refine ⟨D.forget.symm c, ⟨hcb, hcq.ge⟩, fun {x} hx ↦ ?_⟩
  obtain ⟨z, hz, hzb, hxz⟩ := joinedIn_enter ht hx.1 le_rfl hx.2
  obtain ⟨w, hw, hwb, hcw⟩ := joinedIn_enter ht (x := D.forget.symm c) (N := N) (V := V)
    (q := q) hcb (hcq.trans_le hx.2) hcq.ge
  exact hcw.trans ((joinedIn_tail ht hV hx.2 hw hwb hz hzb).trans hxz.symm)

theorem pathConnectedSpace [PathConnectedSpace A] [OrderBot P] : PathConnectedSpace D.Space := by
  have h := isPathConnected_part ht (N := 0) (V := fun _ ↦ univ) (fun _ ↦ isOpen_univ)
    (fun _ ↦ isPathConnected_univ) ⊥
  refine pathConnectedSpace_iff_univ.2 (Eq.mp (congrArg _ (eq_univ_of_forall fun x ↦ ?_)) h)
  exact ⟨fun _ hk ↦ (Nat.not_lt_zero _ hk).elim, bot_le⟩

theorem locPathConnectedSpace [PathConnectedSpace A] [LocallyPathConnectedSpace A] :
    LocallyPathConnectedSpace D.Space := by
  refine ⟨fun x ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨u, hu, hus⟩ ↦ mem_of_superset hu.1 hus⟩⟩⟩
  obtain ⟨U, hU, hxU, hUs⟩ := D.mem_nhds_iff.1 hs
  obtain ⟨F, u, hu, huU⟩ := isOpen_pi_iff.1 hU _ hxU
  have hv : ∀ k, ∃ v : Set A, IsOpen v ∧ D.forget x k ∈ v ∧ IsPathConnected v ∧
      (k ∈ F → v ⊆ u k) := fun k ↦ by
    by_cases hk : k ∈ F
    · obtain ⟨v, ⟨hvo, hxv, hvc⟩, hvu⟩ := (isOpen_isPathConnected_basis (D.forget x k)).mem_iff.1
        ((hu k hk).1.mem_nhds (hu k hk).2)
      exact ⟨v, hvo, hxv, hvc, fun _ ↦ hvu⟩
    · exact ⟨univ, isOpen_univ, mem_univ _, isPathConnected_univ, fun h ↦ (hk h).elim⟩
  choose v hvo hxv hvc hvu using hv
  refine ⟨D.part (F.sup id + 1) v (D.rank (D.forget x)), ⟨?_, isPathConnected_part ht hvo hvc _⟩,
    fun y hy ↦ hUs y (huU fun k hk ↦ hvu k hk ?_) hy.2⟩
  · exact (D.isOpen_basic (isOpen_box hvo) _).mem_nhds ⟨fun k _ ↦ hxv k, le_rfl⟩
  · exact hy.1 k (Nat.lt_succ_of_le (Finset.le_sup (f := id) hk))

/-- In a Hausdorff power the refinement is even injectively path connected. -/
theorem injectivelyPathConnectedSpace [T2Space A] [PathConnectedSpace A] [OrderBot P] :
    InjectivelyPathConnectedSpace D.Space :=
  have := pathConnectedSpace ht
  injectivelyPathConnectedSpace_of_t2_pathPreconnected

theorem locallyInjectivelyPathConnectedSpace [T2Space A] [PathConnectedSpace A]
    [LocallyPathConnectedSpace A] : LocallyInjectivelyPathConnectedSpace D.Space :=
  have := locPathConnectedSpace ht
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

omit ht in
/-- Uncountably many disjoint segments lie in one stratum. -/
theorem not_hasCountableDispersionSet {t : P → ℕ → I} {D : DenseStrata (ℕ → I) P}
    (ht : ∀ p, powerTail (t p) ⊆ D.rank ⁻¹' {p}) [Nonempty P] :
    ¬HasCountableDispersionSet D.Space := by
  obtain ⟨p⟩ := ‹Nonempty P›
  let g : I → I → ℕ → I := fun a b k ↦ if k = 0 then a else if k = 1 then b else t p k
  have hr : ∀ a b, D.rank (g a b) = p := fun a b ↦ ht p ⟨2, fun k hk ↦ by
    simp [g, show k ≠ 0 by lia, show k ≠ 1 by lia]⟩
  have hc : ∀ a, Continuous fun b ↦ D.forget.symm (g a b) := fun a ↦
    continuous_iff_continuousAt.2 fun b ↦ D.continuousAt_of
      (Continuous.continuousAt (continuous_pi fun k ↦ by
        change Continuous fun b ↦ g a b k
        by_cases h0 : k = 0
        · simpa only [g, h0, ite_true] using continuous_const
        by_cases h1 : k = 1
        · subst h1
          exact continuous_id
        · simpa only [g, h0, h1, ite_false] using continuous_const))
      (.of_forall fun c ↦ ((hr a b).trans (hr a c).symm).le)
  intro h
  obtain ⟨E, hE, ht⟩ := h.exists_set
  have : Uncountable I := Cardinal.aleph0_lt_mk_iff.1
    (Cardinal.mk_unitInterval ▸ Cardinal.aleph0_lt_continuum)
  obtain ⟨a, ha⟩ : ∃ a : I, a ∉ (fun x : D.Space ↦ D.forget x 0) '' E := by
    by_contra! hall
    exact Set.not_countable_univ ((hE.image _).mono fun a _ ↦ hall a)
  have := ht (range fun b ↦ D.forget.symm (g a b))
    (by rintro _ ⟨b, rfl⟩ hb; exact ha ⟨_, hb, rfl⟩) (isPreconnected_range (hc a))
    (mem_range_self 0) (mem_range_self 1)
  exact zero_ne_one (congrFun this 1)

end DenseStrata

end TopologyByExample
