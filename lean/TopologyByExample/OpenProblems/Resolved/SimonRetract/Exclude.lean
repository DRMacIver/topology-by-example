/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SimonRetract.Projection

/-!
# Excluding one candidate map from the integers

A sequence is compatible with the current coordinates if every point
of the compactum is its limit along a matching free ultrafilter. Given
a compatible sequence, choose a nonempty clopen set whose complement
still realizes every old coordinate pattern. The next coordinate can
take the value one on the integers only where the sequence misses
that clopen set. Compatibility then fails there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.SimonRetract

open Set Filter Topology

open PsiRemainder

variable {e : OmegaOne ≃ Set ℕ} {d a : Frame} {g : ℕ → K}

/-- Every point has a matching free ultrafilter along which the sequence converges to it. -/
def Compatible (e : OmegaOne ≃ Set ℕ) (d : Frame) (g : ℕ → K) : Prop :=
  ∀ x, ∃ p, Free p ∧ Matches (coord e) d p x ∧ Ultrafilter.extend g p = x

theorem Compatible.restrict (h : Compatible e a g) (ha : Grows d a) :
    Compatible e d g := by
  intro x
  obtain ⟨p, hp, hx, hg⟩ := h x
  exact ⟨p, hp, hx.restrict ha, hg⟩

private theorem assign (hd : Valid (coord e) d) (hs : Small d) (hg : Compatible e d g)
    (A : Set ℕ) (ha : ∀ x, ∃ y ∉ patch A, ∀ r ∈ d.coords, coord e y r.1 = coord e x r.1) :
    ∃ z : ℕ → K, (∀ᶠ n in atTop, z n ∈ patch A → g n ∉ patch A) ∧
      (∀ p, Free p → Matches (coord e) d p (Ultrafilter.extend z p)) ∧
      ∀ x, ∃ p, Free p ∧ Ultrafilter.extend z p = x := by
  have : Countable d.coords := hs.2.to_subtype
  let J := Option (d.coords × ℕ)
  let R : J → ℕ → K → Prop
    | none, n, x => x ∈ patch A → g n ∉ patch A
    | some (r, m), n, x => Close (r.val.2 n) (coord e x r.val.1) m
  have hmatch (x : K) (p : Ultrafilter ℕ) (hx : Matches (coord e) d p x)
      (hn : ∀ᶠ n in p, R none n x) (j) : ∀ᶠ n in p, R j n x := by
    rcases j with _ | ⟨r, m⟩
    · exact hn
    · have ht := ext_lim r.val.2 p
      rw [hx _ r.prop] at ht
      exact close_of_tendsto ht m
  have hr (s : Set J) (hf : s.Finite) :
      ∀ᶠ n in atTop, ∃ x, ∀ j ∈ s, R j n x := by
    apply eventual_of_free
    intro p hp
    obtain ⟨x, hx⟩ := hd.total _ hp
    obtain ⟨y, hy, he⟩ := ha x
    have hym : Matches (coord e) d p y := fun r h ↦ (hx r h).trans (he r h).symm
    have hy' : ∀ᶠ n in p, R none n y := Eventually.of_forall fun _ h ↦ (hy h).elim
    filter_upwards [(eventually_all_finite hf).mpr (fun j _ ↦ hmatch y p hym hy' j)] with n hn
    exact ⟨y, hn⟩
  have hw (s : Set J) (hf : s.Finite) (x : K) (m : ℕ) :
      ∃ n > m, ∀ j ∈ s, R j n x ∧ True := by
    obtain ⟨y, hy, he⟩ := ha x
    obtain ⟨p, hp, hmatch', hg⟩ := hg y
    have hx : Matches (coord e) d p x := fun r h ↦ (hmatch' r h).trans (he r h)
    have ht := ext_lim g p
    rw [hg] at ht
    have hn : ∀ᶠ n in p, R none n x := by
      filter_upwards [ht ((clopen_patch A).compl.isOpen.mem_nhds hy)] with n h
      exact fun _ ↦ h
    have hm : ∀ᶠ n in p, m < n := hp.atTop_le (eventually_gt_atTop m)
    exact (hm.and ((eventually_all_finite hf).mpr fun j _ ↦
      (hmatch x p hx hn j).mono fun _ h ↦ ⟨h, trivial⟩)).exists
  obtain ⟨y, hy⟩ := recurrent
  obtain ⟨z, t, ht, hz, hR, _⟩ := diagonal R (fun _ _ ↦ True) hr hw y
  refine ⟨z, hR none, ?_, ?_⟩
  · intro p hp r hr
    let f (n) := coord e (z n) r.1
    have he : Ultrafilter.extend r.2 p = Ultrafilter.extend f p :=
      eq_of_close fun m ↦ hp.atTop_le (hR (some (⟨r, hr⟩, m)))
    exact he.trans (ultrafilter_extend_eq_iff.mpr
      ((((continuous_apply r.1).comp (continuous_coord e)).tendsto _).comp (ext_lim z p)))
  · intro x
    obtain ⟨p, hp, hy⟩ := hy x
    refine ⟨p.map t, ?_, ?_⟩
    · rw [Free, Nat.cofinite_eq_atTop]
      exact ht.tendsto_atTop.mono_left hp.atTop_le
    · apply ultrafilter_extend_eq_iff.mpr
      change Tendsto z (Filter.map t (p : Filter ℕ)) _
      rw [tendsto_map'_iff, show z ∘ t = y from funext hz]
      exact ultrafilter_extend_eq_iff.mp hy

theorem exclude_map (hd : Valid (coord e) d) (hs : Small d) (hn : d.sets = ∅)
    (g : ℕ → K) : ∃ a, Grows d a ∧ Valid (coord e) a ∧ Small a ∧ a.sets = ∅ ∧
      ¬ Compatible e a g := by
  by_cases hg : Compatible e d g
  · obtain ⟨i, ⟨x, hx⟩, hi⟩ := spare e d hs
    obtain ⟨z, hz, hmatch, hon⟩ := assign hd hs hg (e i) hi
    let f (n) := coord e (z n) i
    let a : Frame := ⟨∅, insert (i, f) d.coords⟩
    have he (p) : Ultrafilter.extend f p = coord e (Ultrafilter.extend z p) i :=
      ultrafilter_extend_eq_iff.mpr
        ((((continuous_apply i).comp (continuous_coord e)).tendsto _).comp (ext_lim z p))
    have hv (p) (hp : Free p) : Matches (coord e) a p (Ultrafilter.extend z p) := by
      rintro r (rfl | hr)
      · exact he p
      · exact hmatch p hp r hr
    refine ⟨a, ⟨hn.subset, subset_insert ..⟩,
      ⟨fun _ h ↦ h.elim, fun _ h ↦ h.elim, fun _ h ↦ h.elim,
        fun p hp ↦ ⟨_, hv p hp⟩, ?_⟩,
      ⟨countable_empty, hs.2.insert _⟩, rfl, ?_⟩
    · intro y
      obtain ⟨p, hp, rfl⟩ := hon y
      exact ⟨p, hp, fun _ h ↦ h.elim, hv _ hp⟩
    · intro h
      obtain ⟨p, hp, hm, he'⟩ := h x
      have hy := equal_coord ((he p).symm.trans (hm (i, f) (mem_insert ..))) |>.mpr hx
      have ht := ext_lim g p
      rw [he'] at ht
      have hh : ∀ᶠ n in p, z n ∈ patch (e i) → g n ∉ patch (e i) := hp.atTop_le hz
      have h₁ : ∀ᶠ n in p, z n ∈ patch (e i) := (ext_lim z p)
        ((clopen_patch _).isOpen.mem_nhds hy)
      have h₂ : ∀ᶠ n in p, g n ∈ patch (e i) := ht ((clopen_patch _).isOpen.mem_nhds hx)
      obtain ⟨_, h, ha, hb⟩ := (hh.and (h₁.and h₂)).exists
      exact h ha hb
  · exact ⟨d, .refl _, hd, hs, hn, hg⟩

end TopologyByExample.OpenProblems.Resolved.SimonRetract
