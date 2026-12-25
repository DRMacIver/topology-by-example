/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Order.Filter.Cofinite
import Mathlib.Topology.Ultrafilter
import Mathlib.Tactic.Linarith

/-!
# Continuous maps from a product to a zero-dimensional F-space

Let `X` and `Y` be compact and let `Z` be a Hausdorff space with a base of clopen sets in which
disjoint countable unions of clopen sets have disjoint closures. A continuous map `f : X × Y → Z`
depends locally on at most one coordinate (Farah, *Dimension phenomena associated with
`βℕ`-spaces*, Topology Appl. 125 (2002); the proof here is a direct one).

For sequences `a n`, `b n` and infinite `I ⊆ ℕ`, the values `f (a m, b n)` with `m, n ∈ I` and
`m < n`, with `m = n`, and with `m > n` have a common accumulation point. If `f` depends on both
coordinates near `(x, y)`, sequences converging to `x` and `y` can be chosen so that two of these
three sets lie in disjoint countable unions of clopen sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.OneCoordinate

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- The values above, on and below the diagonal of an infinite index set have a common
accumulation point. -/
private theorem exists_common [CompactSpace X] [CompactSpace Y] {f : X × Y → Z}
    (hf : Continuous f) (a : ℕ → X) (b : ℕ → Y) {I : Set ℕ} (hI : I.Infinite) :
    ∃ z : Z, (∀ S : Set Z, (∀ m ∈ I, ∀ n ∈ I, m < n → f (a m, b n) ∈ S) → z ∈ closure S) ∧
      (∀ S : Set Z, (∀ n ∈ I, f (a n, b n) ∈ S) → z ∈ closure S) ∧
      ∀ S : Set Z, (∀ m ∈ I, ∀ n ∈ I, n < m → f (a m, b n) ∈ S) → z ∈ closure S := by
  have : (cofinite ⊓ 𝓟 I).NeBot := cofinite_inf_principal_neBot_iff.mpr hI
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cofinite ⊓ 𝓟 I)
  obtain ⟨x, -, hx⟩ := isCompact_univ.ultrafilter_le_nhds (u.map a) (by simp)
  obtain ⟨y, -, hy⟩ := isCompact_univ.ultrafilter_le_nhds (u.map b) (by simp)
  have key : ∀ O ∈ 𝓝 (f (x, y)), ∃ J ⊆ I, J.Infinite ∧ ∀ m ∈ J, ∀ n ∈ J, f (a m, b n) ∈ O := by
    intro O hO
    have := hf.continuousAt.preimage_mem_nhds hO
    rw [nhds_prod_eq, mem_prod_iff] at this
    obtain ⟨U, hU, V, hV, hUV⟩ := this
    have hmem : {n | n ∈ I ∧ a n ∈ U ∧ b n ∈ V} ∈ u :=
      inter_mem (hu.trans inf_le_right (mem_principal_self I)) (inter_mem (hx hU) (hy hV))
    refine ⟨{n | n ∈ I ∧ a n ∈ U ∧ b n ∈ V}, fun n hn => hn.1, fun hfin => ?_,
      fun m hm n hn => hUV ⟨hm.2.1, hn.2.2⟩⟩
    exact Ultrafilter.compl_mem_iff_notMem.mp
      (hu.trans inf_le_left hfin.compl_mem_cofinite) hmem
  refine ⟨f (x, y), fun S hS => ?_, fun S hS => ?_, fun S hS => ?_⟩ <;>
    refine mem_closure_iff_nhds.mpr fun O hO => ?_ <;> obtain ⟨J, hJ, hi, h⟩ := key O hO <;>
    obtain ⟨m, hm⟩ := hi.nonempty <;> obtain ⟨n, hn, hmn⟩ := hi.exists_gt m
  · exact ⟨_, h m hm n hn, hS m (hJ hm) n (hJ hn) hmn⟩
  · exact ⟨_, h m hm m hm, hS m (hJ hm)⟩
  · exact ⟨_, h n hn m hm, hS n (hJ hn) m (hJ hm) hmn⟩

variable (hF : ∀ S T : ℕ → Set Z, (∀ n, IsClopen (S n)) → (∀ n, IsClopen (T n)) →
    (∀ m n, Disjoint (S m) (T n)) → Disjoint (closure (⋃ n, S n)) (closure (⋃ n, T n)))
  (hZ : ∀ (G : Set Z) (z : Z), IsOpen G → z ∈ G → ∃ C, IsClopen C ∧ z ∈ C ∧ C ⊆ G)

include hF in
/-- A point outside pairwise disjoint clopen sets is outside the closure of the union of the
even or of the odd ones. -/
private theorem exists_half (p : Z) (C : ℕ → Set Z) (hC : ∀ n, IsClopen (C n))
    (hd : ∀ m n, m < n → Disjoint (C m) (C n)) :
    ∃ I : Set ℕ, I.Infinite ∧ p ∉ closure (⋃ n ∈ I, C n) := by
  have hd' : ∀ m n, m ≠ n → Disjoint (C m) (C n) := fun m n h =>
    h.lt_or_gt.elim (hd m n) fun h => (hd n m h).symm
  have := hF (fun n => C (2 * n)) (fun n => C (2 * n + 1)) (fun _ => hC _) (fun _ => hC _)
    fun m n => hd' _ _ (by omega)
  have key (g : ℕ → ℕ) (hg : Function.Injective g) (hp : p ∉ closure (⋃ n, C (g n))) :
      ∃ I : Set ℕ, I.Infinite ∧ p ∉ closure (⋃ n ∈ I, C n) :=
    ⟨range g, infinite_range_of_injective hg, by rwa [biUnion_range]⟩
  by_cases hp : p ∈ closure (⋃ n, C (2 * n))
  · exact key (fun n => 2 * n + 1) (fun _ _ h => by simpa using h)
      (disjoint_left.mp this hp)
  · exact key (fun n => 2 * n) (fun _ _ h => by simpa using h) hp

variable [T1Space Z] [CompactSpace X] [CompactSpace Y]

include hZ in
/-- A clopen neighbourhood of a point avoiding a finite union of clopen sets and a point. -/
private theorem exists_nhd {p z : Z} (hz : z ≠ p) {K : Set Z} (hK : IsClosed K) (hzK : z ∉ K) :
    ∃ C, IsClopen C ∧ z ∈ C ∧ p ∉ C ∧ Disjoint C K := by
  obtain ⟨C, hC, hzC, hCs⟩ := hZ ({p}ᶜ ∩ Kᶜ) z (isOpen_compl_singleton.inter hK.isOpen_compl)
    ⟨hz, hzK⟩
  exact ⟨C, hC, hzC, fun h => (hCs h).1 rfl, disjoint_left.mpr fun w hw => (hCs hw).2⟩

include hF hZ in
/-- Near `(x, y)` the function is constant on one of the two lines through `(x, y)`. -/
private theorem step_one {f : X × Y → Z} (hf : Continuous f) (x : X) (y : Y) :
    (∀ᶠ a in 𝓝 x, f (a, y) = f (x, y)) ∨ ∀ᶠ b in 𝓝 y, f (x, b) = f (x, y) := by
  by_contra! hn
  obtain ⟨h₁, h₂⟩ := hn
  set p := f (x, y) with hp
  have fa (b : Y) : Tendsto (fun a => f (a, b)) (𝓝 x) (𝓝 (f (x, b))) :=
    (hf.comp (.prodMk_left b)).tendsto x
  have fb (a : X) : Tendsto (fun b => f (a, b)) (𝓝 y) (𝓝 (f (a, y))) :=
    (hf.comp (.prodMk_right a)).tendsto y
  obtain ⟨s, hs, hr⟩ := exists_seq_of_forall_finset_exists
    (fun t : X × Y × Set Z × Set Z => IsClopen t.2.2.1 ∧ IsClopen t.2.2.2 ∧ p ∉ t.2.2.1 ∧
      p ∉ t.2.2.2 ∧ f (t.1, y) ∈ t.2.2.1 ∧ f (x, t.2.1) ∈ t.2.2.2 ∧ Disjoint t.2.2.1 t.2.2.2)
    (fun t t' => Disjoint t.2.2.1 t'.2.2.2 ∧ Disjoint t'.2.2.1 t.2.2.2 ∧
      f (t'.1, t.2.1) ∈ t.2.2.2 ∧ f (t.1, t'.2.1) ∈ t.2.2.1) (by
    intro s hs
    have hK : IsClosed (⋃ t ∈ s, (t.2.2.1 ∪ t.2.2.2)) :=
      s.finite_toSet.isClosed_biUnion fun t ht => (hs t ht).1.isClosed.union (hs t ht).2.1.isClosed
    have hpK : p ∉ ⋃ t ∈ s, (t.2.2.1 ∪ t.2.2.2) := by
      simp only [mem_iUnion, not_exists]
      exact fun t ht h => h.elim (hs t ht).2.2.1 (hs t ht).2.2.2.1
    obtain ⟨a, ha, haK, ha'⟩ := (h₁.and_eventually
      (((fa y).eventually (hK.isOpen_compl.mem_nhds hpK)).and
        ((Filter.eventually_all_finset s).mpr fun t ht =>
          (fa t.2.1).eventually ((hs t ht).2.1.isOpen.mem_nhds (hs t ht).2.2.2.2.2.1)))).exists
    obtain ⟨C, hC, haC, hpC, hCK⟩ := exists_nhd hZ ha hK haK
    obtain ⟨b, hb, hbK, hb'⟩ := (h₂.and_eventually
      (((fb x).eventually ((hK.union hC.isClosed).isOpen_compl.mem_nhds
        (fun h => h.elim hpK hpC))).and
        ((Filter.eventually_all_finset s).mpr fun t ht =>
          (fb t.1).eventually ((hs t ht).1.isOpen.mem_nhds (hs t ht).2.2.2.2.1)))).exists
    obtain ⟨D, hD, hbD, hpD, hDK⟩ := exists_nhd hZ hb (hK.union hC.isClosed) hbK
    refine ⟨(a, b, C, D), ⟨hC, hD, hpC, hpD, haC, hbD, (hDK.mono_right subset_union_right).symm⟩,
      fun t ht => ⟨?_, ?_, ha' t ht, hb' t ht⟩⟩
    · exact (hDK.mono_right ((subset_union_left.trans (subset_biUnion_of_mem
        (u := fun t : X × Y × Set Z × Set Z => t.2.2.1 ∪ t.2.2.2) ht)).trans
          subset_union_left)).symm
    · exact hCK.mono_right (subset_union_right.trans (subset_biUnion_of_mem
        (u := fun t : X × Y × Set Z × Set Z => t.2.2.1 ∪ t.2.2.2) ht)))
  obtain ⟨z, hz₁, -, hz₂⟩ := exists_common hf (fun n => (s n).1) (fun n => (s n).2.1) infinite_univ
  refine (hF (fun n => (s n).2.2.1) (fun n => (s n).2.2.2) (fun n => (hs n).1)
    (fun n => (hs n).2.1) fun m n => ?_).le_bot 
      ⟨hz₁ _ fun m _ n _ h => ?_, hz₂ _ fun m _ n _ h => ?_⟩
  · rcases lt_trichotomy m n with h | rfl | h
    · exact (hr m n h).1
    · exact (hs m).2.2.2.2.2.2
    · exact (hr n m h).2.1
  · exact mem_iUnion.mpr ⟨m, (hr m n h).2.2.2⟩
  · exact mem_iUnion.mpr ⟨n, (hr n m h).2.2.1⟩

include hF hZ in
/-- Near `(x, y)`, on each horizontal line the function has the value `f (x, y)` over `x`, or
does not depend on the first coordinate. -/
private theorem step_two {f : X × Y → Z} (hf : Continuous f) (x : X) (y : Y) :
    ∀ᶠ q in 𝓝 (x, y), f (x, q.2) = f (x, y) ∨ f q = f (x, q.2) := by
  by_contra! hn
  set p := f (x, y) with hp
  have hq : Tendsto (fun q : X × Y => f (x, q.2)) (𝓝 (x, y)) (𝓝 p) :=
    (hf.comp (.prodMk continuous_const continuous_snd)).tendsto (x, y)
  have hq' : Tendsto f (𝓝 (x, y)) (𝓝 p) := hf.tendsto _
  have fa (b : Y) : Tendsto (fun q : X × Y => f (q.1, b)) (𝓝 (x, y)) (𝓝 (f (x, b))) :=
    (hf.comp (.prodMk continuous_fst continuous_const)).tendsto (x, y)
  have hsplit : (∃ᶠ q in 𝓝 (x, y), (f (x, q.2) ≠ p ∧ f q ≠ f (x, q.2)) ∧ f q ≠ p) ∨
      ∃ᶠ q in 𝓝 (x, y), (f (x, q.2) ≠ p ∧ f q ≠ f (x, q.2)) ∧ f q = p := by
    rw [← frequently_or_distrib]
    exact hn.mono fun q h => (em (f q = p)).symm.imp (⟨h, ·⟩) (⟨h, ·⟩)
  rcases hsplit with hn | hn
  · obtain ⟨s, hs, hr⟩ := exists_seq_of_forall_finset_exists
      (fun t : (X × Y) × Set Z × Set Z => IsClopen t.2.1 ∧ IsClopen t.2.2 ∧ p ∉ t.2.1 ∧
        p ∉ t.2.2 ∧ f t.1 ∈ t.2.1 ∧ f (x, t.1.2) ∈ t.2.2 ∧ Disjoint t.2.1 t.2.2)
      (fun t t' => Disjoint t.2.1 t'.2.2 ∧ Disjoint t'.2.1 t.2.2 ∧
        f (t'.1.1, t.1.2) ∈ t.2.2) (by
      intro s hs
      have hK : IsClosed (⋃ t ∈ s, (t.2.1 ∪ t.2.2)) :=
        s.finite_toSet.isClosed_biUnion fun t ht =>
          (hs t ht).1.isClosed.union (hs t ht).2.1.isClosed
      have hpK : p ∉ ⋃ t ∈ s, (t.2.1 ∪ t.2.2) := by
        simp only [mem_iUnion, not_exists]
        exact fun t ht h => h.elim (hs t ht).2.2.1 (hs t ht).2.2.2.1
      obtain ⟨q, ⟨⟨h₁, h₂⟩, h₃⟩, h₄, h₅, h₆⟩ := (hn.and_eventually
        ((hq.eventually (hK.isOpen_compl.mem_nhds hpK)).and
          ((hq'.eventually (hK.isOpen_compl.mem_nhds hpK)).and
          ((Filter.eventually_all_finset s).mpr fun t ht =>
            (fa t.1.2).eventually ((hs t ht).2.1.isOpen.mem_nhds (hs t ht).2.2.2.2.2.1))))).exists
      obtain ⟨C, hC, hqC, hpC, hCK⟩ := exists_nhd hZ h₃ (hK.union isClosed_singleton)
        (fun h : f q ∈ (_ : Set Z) ∪ {f (x, q.2)} => h.elim h₅ h₂)
      obtain ⟨D, hD, hqD, hpD, hDK⟩ := exists_nhd hZ h₁ (hK.union hC.isClosed)
        (fun h => h.elim h₄ fun h => disjoint_left.mp hCK h (Or.inr rfl))
      refine ⟨(q, C, D), ⟨hC, hD, hpC, hpD, hqC, hqD,
        (hDK.mono_right subset_union_right).symm⟩, fun t ht => ⟨?_, ?_, h₆ t ht⟩⟩
      · exact (hDK.mono_right ((subset_union_left.trans (subset_biUnion_of_mem
          (u := fun t : (X × Y) × Set Z × Set Z => t.2.1 ∪ t.2.2) ht)).trans
            subset_union_left)).symm
      · exact hCK.mono_right ((subset_union_right.trans (subset_biUnion_of_mem
          (u := fun t : (X × Y) × Set Z × Set Z => t.2.1 ∪ t.2.2) ht)).trans subset_union_left))
    obtain ⟨z, -, hz₁, hz₂⟩ :=
      exists_common hf (fun n => (s n).1.1) (fun n => (s n).1.2) infinite_univ
    refine (hF (fun n => (s n).2.1) (fun n => (s n).2.2) (fun n => (hs n).1)
      (fun n => (hs n).2.1) fun m n => ?_).le_bot ⟨hz₁ _ fun n _ => ?_, hz₂ _ fun m _ n _ h => ?_⟩
    · rcases lt_trichotomy m n with h | rfl | h
      · exact (hr m n h).1
      · exact (hs m).2.2.2.2.2.2
      · exact (hr n m h).2.1
    · exact mem_iUnion.mpr ⟨n, (hs n).2.2.2.2.1⟩
    · exact mem_iUnion.mpr ⟨n, (hr n m h).2.2⟩
  · obtain ⟨s, hs, hr⟩ := exists_seq_of_forall_finset_exists
      (fun t : (X × Y) × Set Z => IsClopen t.2 ∧ p ∉ t.2 ∧ f t.1 = p ∧ f (x, t.1.2) ∈ t.2)
      (fun t t' => Disjoint t.2 t'.2 ∧ f (t'.1.1, t.1.2) ∈ t.2) (by
      intro s hs
      have hK : IsClosed (⋃ t ∈ s, t.2) :=
        s.finite_toSet.isClosed_biUnion fun t ht => (hs t ht).1.isClosed
      have hpK : p ∉ ⋃ t ∈ s, t.2 := by
        simp only [mem_iUnion, not_exists]
        exact fun t ht => (hs t ht).2.1
      obtain ⟨q, ⟨⟨h₁, -⟩, h₃⟩, h₄, h₆⟩ := (hn.and_eventually
        ((hq.eventually (hK.isOpen_compl.mem_nhds hpK)).and
          ((Filter.eventually_all_finset s).mpr fun t ht =>
            (fa t.1.2).eventually ((hs t ht).1.isOpen.mem_nhds (hs t ht).2.2.2)))).exists
      obtain ⟨D, hD, hqD, hpD, hDK⟩ := exists_nhd hZ h₁ hK h₄
      exact ⟨(q, D), ⟨hD, hpD, h₃, hqD⟩, fun t ht => ⟨(hDK.mono_right (subset_biUnion_of_mem
        (u := fun t : (X × Y) × Set Z => t.2) ht)).symm, h₆ t ht⟩⟩)
    obtain ⟨I, hI, hpI⟩ := exists_half hF p (fun n => (s n).2) (fun n => (hs n).1)
      fun m n h => (hr m n h).1
    obtain ⟨z, -, hz₁, hz₂⟩ := exists_common hf (fun n => (s n).1.1) (fun n => (s n).1.2) hI
    have h₁ := hz₁ {p} fun n _ => (hs n).2.2.1
    rw [closure_singleton, mem_singleton_iff] at h₁
    refine hpI (h₁ ▸ hz₂ _ fun m _ n hn h => ?_)
    exact mem_iUnion₂.mpr ⟨n, hn, (hr n m h).2⟩

include hF hZ in
/-- If the function is constant near `x` on the line through `y`, it does not depend on the first
coordinate near `(x, y)`. -/
private theorem step_three {f : X × Y → Z} (hf : Continuous f) (x : X) (y : Y)
    (h₀ : ∀ᶠ a in 𝓝 x, f (a, y) = f (x, y)) : ∀ᶠ q in 𝓝 (x, y), f q = f (x, q.2) := by
  by_contra hn
  set p := f (x, y) with hp
  have hT : ∃ᶠ q in 𝓝 (x, y), f (x, q.2) = p ∧ f q ≠ p :=
    ((not_eventually.mp hn).and_eventually (step_two hF hZ hf x y)).mono fun q h =>
      have h₁ := h.2.resolve_right h.1
      ⟨h₁, fun h₂ => h.1 (h₂.trans h₁.symm)⟩
  have fa (b : Y) : Tendsto (fun a => f (a, b)) (𝓝 x) (𝓝 (f (x, b))) :=
    (hf.comp (.prodMk_left b)).tendsto x
  have fb (a : X) : Tendsto (fun b => f (a, b)) (𝓝 y) (𝓝 (f (a, y))) :=
    (hf.comp (.prodMk_right a)).tendsto y
  by_cases hc : ∃ᶠ b in 𝓝 y, f (x, b) = p ∧ ∃ᶠ a in 𝓝 x, f (a, b) ≠ p
  · obtain ⟨s, hs, hr⟩ := exists_seq_of_forall_finset_exists
      (fun t : (X × Y) × Set Z × Set Z => IsClopen t.2.1 ∧ IsClopen t.2.2 ∧ p ∉ t.2.1 ∧
        p ∉ t.2.2 ∧ f t.1 ∈ t.2.1 ∧ f (t.1.1, y) = p ∧ Disjoint t.2.1 t.2.2)
      (fun t t' => Disjoint t.2.1 t'.2.1 ∧ Disjoint t.2.1 t'.2.2 ∧ Disjoint t'.2.1 t.2.2 ∧
        (f (t.1.1, t'.1.2) = p ∨ f (t.1.1, t'.1.2) ∈ t'.2.2)) (by
      classical
      intro s hs
      have hK : IsClosed (⋃ t ∈ s, t.2.1) :=
        s.finite_toSet.isClosed_biUnion fun t ht => (hs t ht).1.isClosed
      have hpK : p ∉ ⋃ t ∈ s, t.2.1 := by
        simp only [mem_iUnion, not_exists]
        exact fun t ht => (hs t ht).2.2.1
      have hL : IsClosed (⋃ t ∈ s, t.2.2) :=
        s.finite_toSet.isClosed_biUnion fun t ht => (hs t ht).2.1.isClosed
      have hpL : p ∉ ⋃ t ∈ s, t.2.2 := by
        simp only [mem_iUnion, not_exists]
        exact fun t ht => (hs t ht).2.2.2.1
      obtain ⟨b, ⟨hb, hb'⟩, hbK⟩ := (hc.and_eventually
        ((Filter.eventually_all_finset s).mpr fun t ht => (fb t.1.1).eventually
          (hK.isOpen_compl.mem_nhds (by rw [(hs t ht).2.2.2.2.2.1]; exact hpK)))).exists
      have hE (t : (X × Y) × Set Z × Set Z) : ∃ E, IsClopen E ∧ p ∉ E ∧
          Disjoint E (⋃ t ∈ s, t.2.1) ∧ (t ∈ s → f (t.1.1, b) = p ∨ f (t.1.1, b) ∈ E) := by
        by_cases h : t ∈ s ∧ f (t.1.1, b) ≠ p
        · obtain ⟨E, h₁, h₂, h₃, h₄⟩ := exists_nhd hZ h.2 hK (hbK t h.1)
          exact ⟨E, h₁, h₃, h₄, fun _ => Or.inr h₂⟩
        · exact ⟨∅, isClopen_empty, notMem_empty _, disjoint_bot_left, fun ht =>
            Or.inl (by_contra fun h' => h ⟨ht, h'⟩)⟩
      choose E hE₁ hE₂ hE₃ hE₄ using hE
      have hEc : IsClopen (⋃ t ∈ s, E t) := isClopen_biUnion_finset fun t _ => hE₁ t
      have hpE : p ∉ ⋃ t ∈ s, E t := by
        simp only [mem_iUnion, not_exists]
        exact fun t _ => hE₂ t
      obtain ⟨a, ha, haK, ha'⟩ := (hb'.and_eventually
        (((fa b).eventually (((hK.union hL).union hEc.isClosed).isOpen_compl.mem_nhds (by
          rw [hb]
          exact fun h => h.elim (fun h => h.elim hpK hpL) hpE))).and h₀)).exists
      obtain ⟨C, hC, haC, hpC, hCK⟩ := exists_nhd hZ ha ((hK.union hL).union hEc.isClosed) haK
      refine ⟨((a, b), C, ⋃ t ∈ s, E t), ⟨hC, hEc, hpC, hpE, haC, ha',
        hCK.mono_right subset_union_right⟩, fun t ht => ⟨?_, ?_, ?_, ?_⟩⟩
      · exact (hCK.mono_right (((subset_biUnion_of_mem
          (u := fun t : (X × Y) × Set Z × Set Z => t.2.1) ht).trans subset_union_left).trans
            subset_union_left)).symm
      · exact (disjoint_iUnion₂_left.mpr fun t' _ => (hE₃ t').mono_right (subset_biUnion_of_mem
          (u := fun t : (X × Y) × Set Z × Set Z => t.2.1) ht)).symm
      · exact hCK.mono_right (((subset_biUnion_of_mem
          (u := fun t : (X × Y) × Set Z × Set Z => t.2.2) ht).trans subset_union_right).trans
            subset_union_left)
      · exact (hE₄ t ht).imp_right fun h => mem_iUnion₂.mpr ⟨t, ht, h⟩)
    obtain ⟨I, hI, hpI⟩ := exists_half hF p (fun n => (s n).2.1) (fun n => (hs n).1)
      fun m n h => (hr m n h).1
    obtain ⟨z, hz₂, hz₁, -⟩ := exists_common hf (fun n => (s n).1.1) (fun n => (s n).1.2) hI
    have h₁ := hz₁ (⋃ n ∈ I, (s n).2.1) fun n hn => mem_iUnion₂.mpr ⟨n, hn, (hs n).2.2.2.2.1⟩
    have h₂ := hz₂ ({p} ∪ ⋃ n, (s n).2.2) fun m _ n _ h =>
      (hr m n h).2.2.2.imp_right fun h => mem_iUnion.mpr ⟨n, h⟩
    rw [closure_union, closure_singleton] at h₂
    rcases h₂ with h₂ | h₂
    · exact hpI (mem_singleton_iff.mp h₂ ▸ h₁)
    · refine (hF (fun n => (s n).2.1) (fun n => (s n).2.2) (fun n => (hs n).1)
        (fun n => (hs n).2.1) fun m n => ?_).le_bot
          ⟨closure_mono (iUnion₂_subset fun n _ => subset_iUnion (fun n => (s n).2.1) n) h₁, h₂⟩
      rcases lt_trichotomy m n with h | rfl | h
      · exact (hr m n h).2.1
      · exact (hs m).2.2.2.2.2.2
      · exact (hr n m h).2.2.1
  · have hc' : ∀ᶠ b in 𝓝 y, f (x, b) = p → ∀ᶠ a in 𝓝 x, f (a, b) = p := by
      refine (not_frequently.mp hc).mono fun b h h' => ?_
      by_contra h''
      exact h ⟨h', not_eventually.mp h''⟩
    have hq' : Tendsto f (𝓝 (x, y)) (𝓝 p) := hf.tendsto _
    obtain ⟨s, hs, hr⟩ := exists_seq_of_forall_finset_exists
      (fun t : (X × Y) × Set Z => IsClopen t.2 ∧ p ∉ t.2 ∧ f t.1 ∈ t.2 ∧
        ∀ᶠ a in 𝓝 x, f (a, t.1.2) = p)
      (fun t t' => Disjoint t.2 t'.2 ∧ f (t'.1.1, t.1.2) = p) (by
      intro s hs
      have hK : IsClosed (⋃ t ∈ s, t.2) :=
        s.finite_toSet.isClosed_biUnion fun t ht => (hs t ht).1.isClosed
      have hpK : p ∉ ⋃ t ∈ s, t.2 := by
        simp only [mem_iUnion, not_exists]
        exact fun t ht => (hs t ht).2.1
      obtain ⟨q, ⟨h₁, h₂⟩, h₃, h₄, h₅⟩ := (hT.and_eventually
        ((hq'.eventually (hK.isOpen_compl.mem_nhds hpK)).and
          (((continuous_snd.tendsto (x, y)).eventually hc').and
          ((Filter.eventually_all_finset s).mpr fun t ht =>
            (continuous_fst.tendsto (x, y)).eventually (hs t ht).2.2.2)))).exists
      obtain ⟨D, hD, hqD, hpD, hDK⟩ := exists_nhd hZ h₂ hK h₃
      exact ⟨(q, D), ⟨hD, hpD, hqD, h₄ h₁⟩, fun t ht => ⟨(hDK.mono_right (subset_biUnion_of_mem
        (u := fun t : (X × Y) × Set Z => t.2) ht)).symm, h₅ t ht⟩⟩)
    obtain ⟨I, hI, hpI⟩ := exists_half hF p (fun n => (s n).2) (fun n => (hs n).1)
      fun m n h => (hr m n h).1
    obtain ⟨z, -, hz₁, hz₂⟩ := exists_common hf (fun n => (s n).1.1) (fun n => (s n).1.2) hI
    have h₁ := hz₂ {p} fun m _ n _ h => (hr n m h).2
    rw [closure_singleton, mem_singleton_iff] at h₁
    exact hpI (h₁ ▸ hz₁ _ fun n hn => mem_iUnion₂.mpr ⟨n, hn, (hs n).2.2.1⟩)

include hF hZ in
/-- A continuous map from a product of compact spaces to a zero-dimensional F-space depends
locally on at most one coordinate. -/
theorem exists_nhds {f : X × Y → Z} (hf : Continuous f) (x : X) (y : Y) :
    ∃ U ∈ 𝓝 x, ∃ V ∈ 𝓝 y, (∀ a ∈ U, ∀ b₁ ∈ V, ∀ b₂ ∈ V, f (a, b₁) = f (a, b₂)) ∨
      ∀ a₁ ∈ U, ∀ a₂ ∈ U, ∀ b ∈ V, f (a₁, b) = f (a₂, b) := by
  rcases step_one hF hZ hf x y with h | h
  · have := step_three hF hZ hf x y h
    rw [nhds_prod_eq] at this
    obtain ⟨U, hU, V, hV, hUV⟩ := mem_prod_iff.mp this
    exact ⟨U, hU, V, hV, Or.inr fun a₁ h₁ a₂ h₂ b hb =>
      (hUV (mk_mem_prod h₁ hb)).trans (hUV (mk_mem_prod h₂ hb)).symm⟩
  · have := step_three hF hZ (hf.comp continuous_swap) y x h
    rw [nhds_prod_eq] at this
    obtain ⟨V, hV, U, hU, hUV⟩ := mem_prod_iff.mp this
    exact ⟨U, hU, V, hV, Or.inl fun a ha b₁ h₁ b₂ h₂ =>
      (hUV (mk_mem_prod h₁ ha)).trans (hUV (mk_mem_prod h₂ ha)).symm⟩

end TopologyByExample.OpenProblems.Resolved.OneCoordinate
