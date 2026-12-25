/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.Compactification.StoneCech

/-!
# Weakly `σ`-point-finite families of open sets in function spaces

Let `X` be an extremally disconnected compact Hausdorff space. We show that every weakly
`σ`-point-finite family of nonempty open subsets of `C_p(X)` is countable. In particular this
holds for the Čech–Stone compactification of a discrete space.

If `a k ≠ b k` for all `k`, then there is an infinite set of indices on which the closures of the
ranges of `a` and `b` are disjoint. So, given a sequence of injective `m`-tuples of
points, there is an infinite set of indices for which the closures of the `m` ranges are pairwise
disjoint, and a continuous function may have prescribed values on them. Every nonempty open subset
of `C_p(X)` contains all functions with some rational values at some finite tuple of points.
Therefore every uncountable family of nonempty open sets has an uncountable subfamily in which
every sequence has a common point of infinitely many members. A counting argument with finite
intersections of the given families completes the proof.

This answers two questions from Tkachuk's problem book.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.WeaklyPointFinite

open TkachukCpOpenProblems

section Sequences

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

omit [CompactSpace X] in
/-- Points which converge to `y` along a filter have disjoint neighbourhoods after thinning. -/
private theorem exists_layers {l : Filter ℕ} [l.NeBot] (hl : l ≤ atTop) {a b : ℕ → X} {y : X}
    (ha : Tendsto a l (𝓝 y)) (hb : Tendsto b l (𝓝 y)) {K : Set ℕ} (hK : K ∈ l)
    (hy : ∀ k ∈ K, a k ≠ y ∧ b k ≠ y) :
    ∃ (φ : ℕ → ℕ) (W : ℕ → Set X), StrictMono φ ∧ (∀ n, φ n ∈ K) ∧ (∀ n, IsOpen (W n)) ∧
      (∀ n, a (φ n) ∈ W n ∧ b (φ n) ∈ W n) ∧ Pairwise (Function.onFun Disjoint W) := by
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists
    (fun p : ℕ × Set X ↦ p.1 ∈ K ∧ IsOpen p.2 ∧ a p.1 ∈ p.2 ∧ b p.1 ∈ p.2 ∧ y ∉ closure p.2)
    (fun p q ↦ p.1 < q.1 ∧ Disjoint p.2 q.2) fun s hs ↦ by
      have hC : (⋃ p ∈ s, closure p.2)ᶜ ∈ 𝓝 y := by
        refine IsOpen.mem_nhds ?_ ?_
        · exact (s.finite_toSet.isClosed_biUnion fun _ _ ↦ isClosed_closure).isOpen_compl
        · simp only [mem_compl_iff, mem_iUnion, not_exists]
          exact fun p hp ↦ (hs p hp).2.2.2.2
      have h1 : ∀ᶠ k in l, ∀ p ∈ s, p.1 < k :=
        hl ((eventually_all_finset s).2 fun p _ ↦ eventually_gt_atTop p.1)
      obtain ⟨k, hk, hak, hbk, hkK⟩ :=
        (h1.and ((ha.eventually_mem hC).and ((hb.eventually_mem hC).and hK))).exists
      have h2 {z : X} (hz : z ≠ y) : ∃ V, IsOpen V ∧ z ∈ V ∧ y ∉ closure V := by
        obtain ⟨V, V', hV, hV', hzV, hyV, hd⟩ := t2_separation hz
        exact ⟨V, hV, hzV, fun h ↦ (hd.closure_left hV').notMem_of_mem_left h hyV⟩
      obtain ⟨V, hV, haV, hyV⟩ := h2 (hy k hkK).1
      obtain ⟨V', hV', hbV, hyV'⟩ := h2 (hy k hkK).2
      refine ⟨(k, (⋃ p ∈ s, closure p.2)ᶜ ∩ (V ∪ V')), ⟨hkK, ?_, ⟨hak, .inl haV⟩, ⟨hbk, .inr hbV⟩,
        fun h ↦ ?_⟩, fun p hp ↦ ⟨hk p hp, ?_⟩⟩
      · exact (s.finite_toSet.isClosed_biUnion fun _ _ ↦ isClosed_closure).isOpen_compl.inter
          (hV.union hV')
      · have := closure_mono inter_subset_right h
        rw [closure_union] at this
        exact this.elim hyV hyV'
      · exact disjoint_left.2 fun z hz hz' ↦ hz'.1 (mem_biUnion hp (subset_closure hz))
  refine ⟨fun n ↦ (f n).1, fun n ↦ (f n).2, fun m n h ↦ (hr m n h).1, fun n ↦ (hf n).1,
    fun n ↦ (hf n).2.1, fun n ↦ ⟨(hf n).2.2.1, (hf n).2.2.2.1⟩, fun m n h ↦ ?_⟩
  rcases h.lt_or_gt with h | h
  · exact (hr m n h).2
  · exact (hr n m h).2.symm

variable [ExtremallyDisconnected X]

omit [CompactSpace X] [T2Space X] in
private theorem disjoint_closure {A B G H : Set X} (hG : IsOpen G) (hH : IsOpen H)
    (hd : Disjoint G H) (hA : A ⊆ G) (hB : B ⊆ H) : Disjoint (closure A) (closure B) :=
  (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd hG hH).mono (closure_mono hA)
    (closure_mono hB)

omit [CompactSpace X] in
/-- A sequence of points different from its limit has a subsequence which stays away from it. -/
private theorem exists_thin_const {l : Filter ℕ} [l.NeBot] (hl : l ≤ atTop) {a b : ℕ → X} {y : X}
    (hb : Tendsto b l (𝓝 y)) {K : Set ℕ} (hK : K ∈ l) (hy : ∀ k ∈ K, a k = y ∧ b k ≠ y) :
    ∃ I ⊆ K, I.Infinite ∧ Disjoint (closure (a '' I)) (closure (b '' I)) := by
  obtain ⟨φ, W, hφ, hφK, hW, hab, hd⟩ := exists_layers hl hb hb hK fun k hk ↦
    ⟨(hy k hk).2, (hy k hk).2⟩
  have key (c : ℕ → ℕ) (hc : StrictMono c) (h : y ∉ closure (b '' range fun n ↦ φ (c n))) :
      ∃ I ⊆ K, I.Infinite ∧ Disjoint (closure (a '' I)) (closure (b '' I)) := by
    have hI : range (fun n ↦ φ (c n)) ⊆ K := range_subset_iff.2 fun n ↦ hφK _
    refine ⟨_, hI, infinite_range_of_injective (hφ.comp hc).injective, ?_⟩
    have h1 : closure (a '' range fun n ↦ φ (c n)) ⊆ {y} :=
      closure_minimal (image_subset_iff.2 fun k hk ↦ (hy k (hI hk)).1) isClosed_singleton
    exact (disjoint_singleton_left.2 h).mono_left h1
  have h2 : Disjoint (closure (b '' range fun n ↦ φ (2 * n)))
      (closure (b '' range fun n ↦ φ (2 * n + 1))) := by
    refine disjoint_closure (isOpen_iUnion fun n ↦ hW (2 * n))
      (isOpen_iUnion fun n ↦ hW (2 * n + 1)) ?_ ?_ ?_
    · exact disjoint_iUnion_left.2 fun m ↦ disjoint_iUnion_right.2 fun n ↦ hd (by omega)
    · rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
      exact mem_iUnion.2 ⟨n, (hab _).1⟩
    · rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
      exact mem_iUnion.2 ⟨n, (hab _).1⟩
  by_cases h : y ∈ closure (b '' range fun n ↦ φ (2 * n))
  · exact key (fun n ↦ 2 * n + 1) (fun m n h ↦ by change 2 * m + 1 < 2 * n + 1; omega)
      (h2.notMem_of_mem_left h)
  · exact key (fun n ↦ 2 * n) (fun m n h ↦ by change 2 * m < 2 * n; omega) h

/-- Two sequences without coincidences have disjoint closures after thinning. -/
private theorem exists_thin_pair {a b : ℕ → X} (hab : ∀ k, a k ≠ b k) {I : Set ℕ}
    (hI : I.Infinite) : ∃ I' ⊆ I, I'.Infinite ∧
      Disjoint (closure (a '' I')) (closure (b '' I')) := by
  have hne : (atTop ⊓ 𝓟 I).NeBot := by
    rw [← frequently_mem_iff_neBot]
    exact Nat.frequently_atTop_iff_infinite.2 hI
  let u := Ultrafilter.of (atTop ⊓ 𝓟 I)
  have hu : (u : Filter ℕ) ≤ atTop := (Ultrafilter.of_le _).trans inf_le_left
  have huI : I ∈ (u : Filter ℕ) :=
    (Ultrafilter.of_le (atTop ⊓ 𝓟 I)).trans inf_le_right (mem_principal_self I)
  have hinf {S : Set ℕ} (hS : S ∈ (u : Filter ℕ)) : S.Infinite :=
    Nat.frequently_atTop_iff_infinite.1 ((Eventually.frequently hS).filter_mono hu)
  obtain ⟨y, -, hy⟩ := isCompact_univ.ultrafilter_le_nhds (u.map a) (by simp)
  obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (u.map b) (by simp)
  have hy : Tendsto a u (𝓝 y) := hy
  have hz : Tendsto b u (𝓝 z) := hz
  by_cases hyz : y = z
  · subst hyz
    by_cases h1 : ∀ᶠ k in (u : Filter ℕ), a k = y
    · obtain ⟨J, hJ, hJi, hd⟩ := exists_thin_const hu hz (inter_mem huI h1) fun k hk ↦
        ⟨hk.2, fun h ↦ hab k (hk.2.trans h.symm)⟩
      exact ⟨J, hJ.trans inter_subset_left, hJi, hd⟩
    by_cases h2 : ∀ᶠ k in (u : Filter ℕ), b k = y
    · obtain ⟨J, hJ, hJi, hd⟩ := exists_thin_const hu hy (inter_mem huI h2) fun k hk ↦
        ⟨hk.2, fun h ↦ hab k (h.trans hk.2.symm)⟩
      exact ⟨J, hJ.trans inter_subset_left, hJi, hd.symm⟩
    have h1 : ∀ᶠ k in (u : Filter ℕ), a k ≠ y := Ultrafilter.eventually_not.2 h1
    have h2 : ∀ᶠ k in (u : Filter ℕ), b k ≠ y := Ultrafilter.eventually_not.2 h2
    obtain ⟨φ, W, hφ, hφK, hW, hW', hd⟩ := exists_layers hu hy hz
      (inter_mem huI (h1.and h2)) fun k hk ↦ hk.2
    choose P Q hP hQ haP hbQ hPQ using fun n ↦ t2_separation (hab (φ n))
    refine ⟨range φ, range_subset_iff.2 fun n ↦ (hφK n).1,
      infinite_range_of_injective hφ.injective, disjoint_closure
        (isOpen_iUnion fun n ↦ (hW n).inter (hP n)) (isOpen_iUnion fun n ↦ (hW n).inter (hQ n))
        (disjoint_iUnion_left.2 fun m ↦ disjoint_iUnion_right.2 fun n ↦ ?_) ?_ ?_⟩
    · by_cases h : m = n
      · subst h
        exact (hPQ m).mono inter_subset_right inter_subset_right
      · exact (hd h).mono inter_subset_left inter_subset_left
    · rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
      exact mem_iUnion.2 ⟨n, (hW' n).1, haP n⟩
    · rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
      exact mem_iUnion.2 ⟨n, (hW' n).2, hbQ n⟩
  · obtain ⟨P, hyP, hP, Q, hzQ, hQ, hPQ⟩ := exists_open_nhds_disjoint_closure hyz
    refine ⟨I ∩ (a ⁻¹' P ∩ b ⁻¹' Q), inter_subset_left, hinf (inter_mem huI (inter_mem
      (hy.eventually_mem (hP.mem_nhds hyP)) (hz.eventually_mem (hQ.mem_nhds hzQ)))),
      hPQ.mono (closure_mono ?_) (closure_mono ?_)⟩
    · exact image_subset_iff.2 fun k hk ↦ hk.2.1
    · exact image_subset_iff.2 fun k hk ↦ hk.2.2

omit [CompactSpace X] [T2Space X] [ExtremallyDisconnected X] in
/-- Prescribed values on finitely many disjoint closed sets. -/
private theorem exists_values [NormalSpace X] {ι : Type} {E : ι → Set X}
    (hE : ∀ i, IsClosed (E i)) (hd : Pairwise (Function.onFun Disjoint E)) (r : ι → ℝ)
    (s : Finset ι) : ∃ f : C(X, ℝ), ∀ i ∈ s, ∀ z ∈ E i, f z = r i := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | insert i s hi ih =>
    obtain ⟨f, hf⟩ := ih
    obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed
      (s.finite_toSet.isClosed_biUnion fun j _ ↦ hE j) (hE i)
      (disjoint_iUnion₂_left.2 fun j hj ↦ hd fun h ↦ hi (h ▸ hj))
    refine ⟨f + g * (.const X (r i) - f), fun j hj z hz ↦ ?_⟩
    simp only [ContinuousMap.add_apply, ContinuousMap.mul_apply, ContinuousMap.sub_apply,
      ContinuousMap.const_apply]
    rcases Finset.mem_insert.1 hj with rfl | hj
    · have : g z = 1 := hg1 hz
      rw [this]
      ring
    · have : g z = 0 := hg0 (mem_biUnion hj hz)
      rw [this, zero_mul, add_zero, hf j hj z hz]

/-- A continuous function takes prescribed values at infinitely many tuples of a sequence. -/
private theorem exists_frequently {m : ℕ} (x : ℕ → Fin m → X) (hx : ∀ k, (x k).Injective)
    (r : Fin m → ℝ) : ∃ (f : C(X, ℝ)) (I : Set ℕ), I.Infinite ∧ ∀ k ∈ I, ∀ i, f (x k i) = r i := by
  have key (s : Finset (Fin m × Fin m)) : ∃ I : Set ℕ, I.Infinite ∧ ∀ p ∈ s, p.1 ≠ p.2 →
      Disjoint (closure ((x · p.1) '' I)) (closure ((x · p.2) '' I)) := by
    induction s using Finset.induction_on with
    | empty => exact ⟨univ, infinite_univ, by simp⟩
    | insert p s hp ih =>
      obtain ⟨I, hI, h⟩ := ih
      by_cases hpp : p.1 = p.2
      · refine ⟨I, hI, fun q hq hqq ↦ ?_⟩
        rcases Finset.mem_insert.1 hq with rfl | hq
        · exact (hqq hpp).elim
        · exact h q hq hqq
      · obtain ⟨J, hJI, hJ, hd⟩ := exists_thin_pair (a := (x · p.1)) (b := (x · p.2))
          (fun k ↦ (hx k).ne hpp) hI
        refine ⟨J, hJ, fun q hq hqq ↦ ?_⟩
        rcases Finset.mem_insert.1 hq with rfl | hq
        · exact hd
        · exact (h q hq hqq).mono (closure_mono (image_mono hJI)) (closure_mono (image_mono hJI))
  obtain ⟨I, hI, h⟩ := key Finset.univ
  obtain ⟨f, hf⟩ := exists_values (E := fun i ↦ closure ((x · i) '' I)) (fun _ ↦ isClosed_closure)
    (fun i j hij ↦ h (i, j) (Finset.mem_univ _) hij) r Finset.univ
  exact ⟨f, I, hI, fun k hk i ↦ hf i (Finset.mem_univ i) _ (subset_closure ⟨k, hk, rfl⟩)⟩

end Sequences

/-- A nonempty open set of functions contains all functions with some rational values at some
finite tuple of points. -/
private theorem exists_tuple {X : Type} [TopologicalSpace X] {U : Set (CpSpace X)}
    (hU : IsOpen U) (hne : U.Nonempty) : ∃ (c : Σ m, Fin m → ℚ) (x : Fin c.1 → X), x.Injective ∧
      ∀ f : CpSpace X, (∀ i, f.val (x i) = c.2 i) → f ∈ U := by
  obtain ⟨f, hf⟩ := hne
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨S, u, hu, hSV⟩ := isOpen_pi_iff.1 hV f.val hf
  choose q hq using fun i : S ↦ Rat.denseRange_cast.exists_mem_open (hu i i.property).1
    ⟨_, (hu i i.property).2⟩
  let e := S.equivFin
  refine ⟨⟨S.card, fun i ↦ q (e.symm i)⟩, fun i ↦ (e.symm i).val,
    Subtype.val_injective.comp e.symm.injective, fun g hg ↦ hSV fun z hz ↦ ?_⟩
  have h := hg (e ⟨z, hz⟩)
  simp only [Equiv.symm_apply_apply] at h
  rw [h]
  exact hq ⟨z, hz⟩

/-- An infinite choice of different members of infinite sets. -/
private theorem exists_seq_mem {α : Type} (T : ℕ → Set α) (hT : ∀ k, (T k).Infinite) :
    ∃ (V : ℕ → α) (c : ℕ → ℕ), V.Injective ∧ StrictMono c ∧ ∀ n, V n ∈ T (c n) := by
  classical
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists (fun p : ℕ × α ↦ p.2 ∈ T p.1)
    (fun p q ↦ p.1 < q.1 ∧ p.2 ≠ q.2) fun s _ ↦ by
      obtain ⟨k, hk⟩ : ∃ k, ∀ p ∈ s, p.1 < k :=
        ⟨s.sup Prod.fst + 1, fun p hp ↦ Nat.lt_succ_of_le (Finset.le_sup hp)⟩
      obtain ⟨V, hV, hVs⟩ := (hT k).exists_notMem_finset (s.image Prod.snd)
      exact ⟨(k, V), hV, fun p hp ↦ ⟨hk p hp, fun h ↦ hVs (Finset.mem_image.2 ⟨p, hp, h⟩)⟩⟩
  refine ⟨fun n ↦ (f n).2, fun n ↦ (f n).1, fun m n h ↦ ?_, fun m n h ↦ (hr m n h).1, hf⟩
  by_contra hmn
  rcases Ne.lt_or_gt hmn with hlt | hlt
  · exact (hr m n hlt).2 h
  · exact (hr n m hlt).2 h.symm

/-- **TBE-OP-3904**, positive answer. -/
theorem op3904 : CpExtremallyDisconnectedCompactWeaklySigmaPointFiniteOpenCountable := by
  intro X _ 𝒜 _ _ _ _ h𝒜 hw
  by_contra hunc
  have h1 : ∀ U ∈ ⋃ n, 𝒜 n, ∃ (c : Σ m, Fin m → ℚ) (x : Fin c.1 → X), x.Injective ∧
      ∀ f : CpSpace X, (∀ i, f.val (x i) = c.2 i) → f ∈ U := fun U hU ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.1 hU
    exact exists_tuple (h𝒜 n U hn).1 (h𝒜 n U hn).2
  -- an uncountable subfamily with the same values
  obtain ⟨c, hc⟩ : ∃ c : Σ m, Fin m → ℚ, ¬ {U ∈ ⋃ n, 𝒜 n | ∃ x : Fin c.1 → X, x.Injective ∧
      ∀ f : CpSpace X, (∀ i, f.val (x i) = c.2 i) → f ∈ U}.Countable := by
    by_contra! h
    refine hunc ((countable_iUnion h).mono fun U hU ↦ ?_)
    obtain ⟨c, hc⟩ := h1 U hU
    exact mem_iUnion.2 ⟨c, hU, hc⟩
  set ℬ := {U ∈ ⋃ n, 𝒜 n | ∃ x : Fin c.1 → X, x.Injective ∧
      ∀ f : CpSpace X, (∀ i, f.val (x i) = c.2 i) → f ∈ U}
  obtain ⟨U, hU, hinf⟩ : ∃ U ∈ ℬ, ∀ F : Finset ℕ, (∀ n ∈ F, U ∈ 𝒜 n) →
      {V ∈ ℬ | ∀ n ∈ F, V ∈ 𝒜 n}.Infinite := by
    by_contra! h
    refine hc (((countable_univ (α := Finset ℕ)).biUnion (t := fun F _ ↦
      {V | {V ∈ ℬ | ∀ n ∈ F, V ∈ 𝒜 n}.Finite ∧ V ∈ {V ∈ ℬ | ∀ n ∈ F, V ∈ 𝒜 n}})
        fun F _ ↦ ?_).mono fun U hU ↦ ?_)
    · by_cases hF : {V ∈ ℬ | ∀ n ∈ F, V ∈ 𝒜 n}.Finite
      · exact hF.countable.mono fun V hV ↦ hV.2
      · exact countable_empty.mono fun V hV ↦ hF hV.1
    · obtain ⟨F, hF, hfin⟩ := h U hU
      exact mem_iUnion₂.2 ⟨F, mem_univ _, hfin, hU, hF⟩
  classical
  obtain ⟨V, d, hV, hd, hVd⟩ := exists_seq_mem
    (fun k ↦ {V ∈ ℬ | ∀ n ∈ (Finset.range k).filter (U ∈ 𝒜 ·), V ∈ 𝒜 n})
    fun k ↦ hinf _ fun n hn ↦ (Finset.mem_filter.1 hn).2
  choose x hx hxV using fun k ↦ (hVd k).1.2
  obtain ⟨f, I, hI, hf⟩ := exists_frequently x hx fun i ↦ (c.2 i : ℝ)
  obtain ⟨n, hn, hfin⟩ := hw ⟨f, f.continuous⟩ U hU.1
  have h2 : (V '' (I \ Iic n)).Infinite := (hI.sdiff (finite_Iic n)).image hV.injOn
  refine h2 (hfin.subset ?_)
  rintro _ ⟨k, ⟨hk, hkn⟩, rfl⟩
  exact ⟨(hVd k).2 n (Finset.mem_filter.2 ⟨Finset.mem_range.2
    ((not_le.1 hkn).trans_le (hd.le_apply)), hn⟩), hxV k _ (hf k hk)⟩

/-- The space of ultrafilters on a set is extremally disconnected. -/
theorem extremallyDisconnected_ultrafilter (D : Type) : ExtremallyDisconnected (Ultrafilter D) := by
  refine ⟨fun U hU ↦ ?_⟩
  have h : closure U = {u : Ultrafilter D | {a | pure a ∈ U} ∈ u} := by
    refine Subset.antisymm (closure_minimal (fun u hu ↦ ?_) (ultrafilter_isClosed_basic _))
      fun u hu ↦ ?_
    · exact u.tendsto_pure_self.eventually_mem (hU.mem_nhds hu)
    · exact mem_closure_of_tendsto u.tendsto_pure_self hu
  rw [h]
  exact ultrafilter_isOpen_basic _

/-- A point-finite family of nonempty open subsets of `C_p(X)` is countable. -/
theorem countable_of_pointFinite {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ExtremallyDisconnected X] {𝒱 : Set (Set (CpSpace X))} (ho : ∀ V ∈ 𝒱, IsOpen V ∧ V.Nonempty)
    (hf : ∀ f, {V ∈ 𝒱 | f ∈ V}.Finite) : 𝒱.Countable := by
  have h := op3904 X (fun _ ↦ 𝒱) inferInstance inferInstance inferInstance inferInstance
    (fun _ ↦ ho) fun f V hV ↦ ⟨0, (mem_iUnion.1 hV).elim fun _ h ↦ h, hf f⟩
  exact h.mono (subset_iUnion (fun _ : ℕ ↦ 𝒱) 0)

/-- **TBE-OP-3538**, positive answer. -/
theorem op3538 : CpStoneCechDiscreteWeaklySigmaPointFiniteOpenCountable := fun D 𝒜 h𝒜 hw ↦
  op3904 (Ultrafilter D) 𝒜 inferInstance inferInstance inferInstance
    (extremallyDisconnected_ultrafilter D) h𝒜 hw

end TopologyByExample.OpenProblems.Resolved.WeaklyPointFinite

end
