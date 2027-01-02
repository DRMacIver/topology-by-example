/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.Compactness.Compact

/-!
# Homeomorphisms that interchange two points

A fan at a point `p` is a sequence of pairwise disjoint clopen sets that do not contain `p` such
that `p` together with the union of any tail of the sequence is clopen. In a compact Hausdorff
space the tails converge to `p`. If two different points have fans and homeomorphisms of order two
interchange the members with the same index, then there is a homeomorphism that interchanges the
two points and fixes every point outside given neighbourhoods of the points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.FanSwap

variable {K : Type*} [TopologicalSpace K]

/-- A sequence of pairwise disjoint clopen sets that converges to a point. -/
public structure Fan (p : K) (A : ℕ → Set K) : Prop where
  clopen : ∀ n, IsClopen (A n)
  disjoint : ∀ m n x, x ∈ A m → x ∈ A n → m = n
  notMem : ∀ n, p ∉ A n
  tail : ∀ m, IsClopen (insert p (⋃ n ≥ m, A n))

omit [TopologicalSpace K] in
theorem mem_tail {p : K} {A : ℕ → Set K} {m : ℕ} {x : K} :
    x ∈ insert p (⋃ n ≥ m, A n) ↔ x = p ∨ ∃ n, m ≤ n ∧ x ∈ A n := by
  simp

variable [CompactSpace K]

public theorem Fan.exists_subset {p : K} {A : ℕ → Set K} (h : Fan p A) {U : Set K}
    (hU : U ∈ 𝓝 p) : ∃ m, insert p (⋃ n ≥ m, A n) ⊆ U := by
  let V (m : ℕ) : Set K := insert p (⋃ n ≥ m, A n)
  have hV : Antitone V := by
    intro m n hmn x hx
    rw [mem_tail] at hx ⊢
    exact hx.imp_right fun ⟨k, hk, hx⟩ ↦ ⟨k, hmn.trans hk, hx⟩
  refine exists_subset_nhds_of_compactSpace hV.directed_ge (fun m ↦ (h.tail m).isClosed) ?_
  rintro _ ⟨x, hx, rfl⟩
  rw [mem_iInter] at hx
  rcases mem_tail.1 (hx 0) with rfl | ⟨n, -, hn⟩
  · exact hU
  · rcases mem_tail.1 (hx (n + 1)) with rfl | ⟨k, hk, hk'⟩
    · exact hU
    · have := h.disjoint _ _ _ hn hk'
      omega

variable [T2Space K]

/-- Two points with fans whose members are interchanged by homeomorphisms of order two are
interchanged by a homeomorphism of order two. A point that is moved lies in one of the given
neighbourhoods and its image in the other one, and unless it is one of the two points, it is moved
by one of the given homeomorphisms. -/
public theorem exists_swap_full {p q : K} (hpq : p ≠ q) {A B : ℕ → Set K} (hA : Fan p A)
    (hB : Fan q B) (T : ℕ → K ≃ₜ K) (hT : ∀ n x, T n (T n x) = x)
    (hAB : ∀ n, ∀ x ∈ A n, T n x ∈ B n) (hBA : ∀ n, ∀ x ∈ B n, T n x ∈ A n)
    {U V : Set K} (hU : U ∈ 𝓝 p) (hV : V ∈ 𝓝 q) :
    ∃ h : K ≃ₜ K, h p = q ∧ h q = p ∧ (∀ x, h (h x) = x) ∧ ∀ x, h x = x ∨
      ((x ∈ U ∧ h x ∈ V) ∨ (x ∈ V ∧ h x ∈ U)) ∧ (x = p ∨ x = q ∨ ∃ n, h x = T n x) := by
  classical
  obtain ⟨U', V', hU', hV', hpU, hqV, hd⟩ := t2_separation hpq
  obtain ⟨m₁, hm₁⟩ := hA.exists_subset (inter_mem hU (hU'.mem_nhds hpU))
  obtain ⟨m₂, hm₂⟩ := hB.exists_subset (inter_mem hV (hV'.mem_nhds hqV))
  obtain ⟨m, h1, h2⟩ : ∃ m, m₁ ≤ m ∧ m₂ ≤ m := ⟨max m₁ m₂, le_max_left _ _, le_max_right _ _⟩
  have hAU {n : ℕ} (hn : m ≤ n) {x : K} (hx : x ∈ A n) : x ∈ U ∩ U' :=
    hm₁ (mem_tail.2 (.inr ⟨n, h1.trans hn, hx⟩))
  have hBV {n : ℕ} (hn : m ≤ n) {x : K} (hx : x ∈ B n) : x ∈ V ∩ V' :=
    hm₂ (mem_tail.2 (.inr ⟨n, h2.trans hn, hx⟩))
  have hUV {x : K} (hx : x ∈ U') (hx' : x ∈ V') : False := disjoint_left.1 hd hx hx'
  let P (x : K) (n : ℕ) : Prop := m ≤ n ∧ (x ∈ A n ∨ x ∈ B n)
  have hP {x : K} {n k : ℕ} (hn : P x n) (hk : P x k) : n = k := by
    rcases hn with ⟨hn, hx | hx⟩ <;> rcases hk with ⟨hk, hy | hy⟩
    · exact hA.disjoint _ _ _ hx hy
    · exact (hUV (hAU hn hx).2 (hBV hk hy).2).elim
    · exact (hUV (hAU hk hy).2 (hBV hn hx).2).elim
    · exact hB.disjoint _ _ _ hx hy
  have hPp {n : ℕ} : ¬P p n := by
    rintro ⟨hn, hx | hx⟩
    · exact hA.notMem _ hx
    · exact hUV hpU (hBV hn hx).2
  have hPq {n : ℕ} : ¬P q n := by
    rintro ⟨hn, hx | hx⟩
    · exact hUV (hAU hn hx).2 hqV
    · exact hB.notMem _ hx
  let f (x : K) : K := if x = p then q else if x = q then p else
    if h : ∃ n, P x n then T h.choose x else x
  have fp : f p = q := by simp [f]
  have fq : f q = p := by simp [f, hpq.symm]
  have fP {x : K} {n : ℕ} (h : P x n) : f x = T n x := by
    have hx : x ≠ p := fun e ↦ hPp (e ▸ h)
    have hx' : x ≠ q := fun e ↦ hPq (e ▸ h)
    have he : ∃ n, P x n := ⟨n, h⟩
    simp only [f, ite_eq_right hx, ite_eq_right hx', dite_eq_left he]
    rw [hP he.choose_spec h]
  have fo {x : K} (hx : x ≠ p) (hx' : x ≠ q) (h : ¬∃ n, P x n) : f x = x := by
    simp only [f, ite_eq_right hx, ite_eq_right hx', dite_eq_right h]
  have PT {x : K} {n : ℕ} (h : P x n) : P (T n x) n :=
    ⟨h.1, h.2.elim (fun h ↦ .inr (hAB n x h)) fun h ↦ .inl (hBA n x h)⟩
  have ff : Function.Involutive f := by
    intro x
    by_cases hx : x = p
    · rw [hx, fp, fq]
    by_cases hx' : x = q
    · rw [hx', fq, fp]
    by_cases h : ∃ n, P x n
    · obtain ⟨n, h⟩ := h
      rw [fP h, fP (PT h), hT]
    · rw [fo hx hx' h, fo hx hx' h]
  have hc : Continuous f := by
    refine continuous_iff_continuousAt.2 fun x ↦ ?_
    by_cases hx : x = p
    · subst hx
      rw [ContinuousAt, fp]
      intro W hW
      obtain ⟨k, hk⟩ := hB.exists_subset hW
      refine mem_map.2 (mem_of_superset
        ((hA.tail (max m k)).isOpen.mem_nhds (mem_insert _ _)) fun y hy ↦ ?_)
      rcases mem_tail.1 hy with rfl | ⟨n, hn, hy⟩
      · exact hk (mem_tail.2 (.inl fp))
      · refine hk (mem_tail.2 (.inr ⟨n, (le_max_right _ _).trans hn, ?_⟩))
        rw [fP ⟨(le_max_left _ _).trans hn, .inl hy⟩]
        exact hAB n y hy
    by_cases hx' : x = q
    · subst hx'
      rw [ContinuousAt, fq]
      intro W hW
      obtain ⟨k, hk⟩ := hA.exists_subset hW
      refine mem_map.2 (mem_of_superset
        ((hB.tail (max m k)).isOpen.mem_nhds (mem_insert _ _)) fun y hy ↦ ?_)
      rcases mem_tail.1 hy with rfl | ⟨n, hn, hy⟩
      · exact hk (mem_tail.2 (.inl fq))
      · refine hk (mem_tail.2 (.inr ⟨n, (le_max_right _ _).trans hn, ?_⟩))
        rw [fP ⟨(le_max_left _ _).trans hn, .inr hy⟩]
        exact hBA n y hy
    by_cases h : ∃ n, P x n
    · obtain ⟨n, h⟩ := h
      refine (T n).continuous.continuousAt.congr ?_
      have : A n ∪ B n ∈ 𝓝 x := ((hA.clopen n).isOpen.union (hB.clopen n).isOpen).mem_nhds h.2
      exact mem_of_superset this fun y hy ↦ (fP ⟨h.1, hy⟩).symm
    · refine continuousAt_id.congr ?_
      have : (insert p (⋃ n ≥ m, A n))ᶜ ∩ (insert q (⋃ n ≥ m, B n))ᶜ ∈ 𝓝 x := by
        refine ((hA.tail m).compl.isOpen.inter (hB.tail m).compl.isOpen).mem_nhds
          ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩
        · exact (mem_tail.1 hy).elim hx fun ⟨n, hn, hy⟩ ↦ h ⟨n, hn, .inl hy⟩
        · exact (mem_tail.1 hy).elim hx' fun ⟨n, hn, hy⟩ ↦ h ⟨n, hn, .inr hy⟩
      refine mem_of_superset this fun y hy ↦ (fo (fun e ↦ ?_) (fun e ↦ ?_) ?_).symm
      · exact hy.1 (mem_tail.2 (.inl e))
      · exact hy.2 (mem_tail.2 (.inl e))
      · rintro ⟨n, hn, h | h⟩
        · exact hy.1 (mem_tail.2 (.inr ⟨n, hn, h⟩))
        · exact hy.2 (mem_tail.2 (.inr ⟨n, hn, h⟩))
  refine ⟨⟨ff.toPerm f, hc, hc⟩, fp, fq, ff, fun x ↦ ?_⟩
  change f x = x ∨ ((x ∈ U ∧ f x ∈ V) ∨ (x ∈ V ∧ f x ∈ U)) ∧ (x = p ∨ x = q ∨ ∃ n, f x = T n x)
  by_cases hx : x = p
  · subst hx
    exact .inr ⟨.inl ⟨mem_of_mem_nhds hU, fp ▸ mem_of_mem_nhds hV⟩, .inl rfl⟩
  by_cases hx' : x = q
  · subst hx'
    exact .inr ⟨.inr ⟨mem_of_mem_nhds hV, fq ▸ mem_of_mem_nhds hU⟩, .inr (.inl rfl)⟩
  by_cases h : ∃ n, P x n
  · obtain ⟨n, h⟩ := h
    refine .inr ⟨?_, .inr (.inr ⟨n, fP h⟩)⟩
    rw [fP h]
    exact h.2.imp (fun hx ↦ ⟨(hAU h.1 hx).1, (hBV h.1 (hAB n x hx)).1⟩)
      fun hx ↦ ⟨(hBV h.1 hx).1, (hAU h.1 (hBA n x hx)).1⟩
  · exact .inl (fo hx hx' h)

end TopologyByExample.FanSwap
