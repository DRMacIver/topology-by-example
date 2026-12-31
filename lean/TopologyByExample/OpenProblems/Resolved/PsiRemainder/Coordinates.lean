/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiRemainder.Diagonal
public import Mathlib.Data.Nat.Pairing

/-!
# Adding one coordinate

Choose representatives in the compactum for the old almost disjoint
members. A sequence of points of the compactum can approximate the old
coordinates and eventually take the chosen value on each member. A
subsequence avoiding the old members realizes every limit in the
enlarged projection. Reading the new coordinate on this sequence gives
the required extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.PsiRemainder

open Set Filter Topology

open TopologicalSpace

variable {K : Type} {c : K → OmegaOne → unitInterval}
  {d e : Frame} {p q : Ultrafilter ℕ} {A B : Set ℕ} {x : K}

private theorem assignment [Nonempty K] (hs : Small d) (hd : Valid c d) (y : ℕ → K) :
    ∃ (z : ℕ → K) (t : ℕ → ℕ), StrictMono t ∧ (∀ i, z (t i) = y i) ∧
      (∀ A ∈ d.sets, ∀ᶠ i in atTop, t i ∉ A) ∧
      (∀ A ∈ d.sets, ∃ x, ∀ᶠ n in atTop, n ∈ A → z n = x) ∧
      ∀ r ∈ d.coords, ∀ m, ∀ᶠ n in atTop, Close (r.2 n) (c (z n) r.1) m := by
  classical
  have : Countable d.sets := hs.1.to_subtype
  have : Countable d.coords := hs.2.to_subtype
  have hA (a : d.sets) : ∃ p, Free p ∧ a.val ∈ p := free_mem (hd.inf _ a.prop)
  choose p hp hpa using hA
  choose l hl using fun a ↦ hd.total _ (hp a)
  let J := d.sets ⊕ (d.coords × ℕ)
  let R : J → ℕ → K → Prop := Sum.elim (fun a n x ↦ n ∈ a.val → x = l a)
    (fun r n x ↦ Close (r.1.val.2 n) (c x r.1.val.1) r.2)
  let W : J → ℕ → Prop := Sum.elim (fun a n ↦ n ∉ a.val) (fun _ _ ↦ True)
  have hmatch (u) (x) (hx : Matches c d u x)
      (r : d.coords) (m : ℕ) : ∀ᶠ n in u, R (.inr (r, m)) n x := by
    have h := ext_lim r.val.2 u
    rw [hx _ r.prop] at h
    exact close_of_tendsto h m
  have hrep (u) (hu : Free u) : ∃ x, ∀ j, ∀ᶠ n in u, R j n x := by
    by_cases H : Avoids d u
    · obtain ⟨x, hx⟩ := hd.total u hu
      refine ⟨x, ?_⟩
      rintro (a | ⟨r, m⟩)
      · filter_upwards [Ultrafilter.compl_mem_iff_notMem.mpr (H _ a.prop)] with n hn
        exact fun ha ↦ (hn ha).elim
      · exact hmatch _ _ hx r m
    · unfold Avoids at H
      push Not at H
      obtain ⟨A, hA, hAu⟩ := H
      let a : d.sets := ⟨A, hA⟩
      have hx : Matches c d u (l a) := fun r hr ↦
        (hd.agrees A hA u _ hu (hp a) hAu (hpa a) r hr).trans (hl a r hr)
      refine ⟨l a, ?_⟩
      rintro (b | ⟨r, m⟩)
      · by_cases h : A = b.val
        · have he : a = b := Subtype.ext h
          exact Eventually.of_forall fun _ _ ↦ congrArg l he
        · filter_upwards [hAu, hu (hd.ad _ hA _ b.prop h).compl_mem_cofinite] with n hn hn'
          exact fun hb ↦ (hn' ⟨hn, hb⟩).elim
      · exact hmatch _ _ hx r m
  have hr (s : Set J) (hf : s.Finite) :
      ∀ᶠ n in atTop, ∃ x, ∀ j ∈ s, R j n x := by
    apply eventual_of_free
    intro u hu
    obtain ⟨x, hx⟩ := hrep u hu
    filter_upwards [(eventually_all_finite hf).mpr (fun j _ ↦ hx j)] with n hn
    exact ⟨x, hn⟩
  have hw (s : Set J) (hf : s.Finite) (x : K) (M : ℕ) :
      ∃ n > M, ∀ j ∈ s, R j n x ∧ W j n := by
    obtain ⟨u, hu, ha, hx⟩ := hd.onto x
    have hv (j : J) : ∀ᶠ n in u, R j n x ∧ W j n := by
      rcases j with a | ⟨r, m⟩
      · filter_upwards [Ultrafilter.compl_mem_iff_notMem.mpr (ha _ a.prop)] with n hn
        exact ⟨fun h ↦ (hn h).elim, hn⟩
      · exact (hmatch u x hx r m).mono fun _ h ↦ ⟨h, trivial⟩
    have hn : ∀ᶠ n in u, M < n := hu.atTop_le (eventually_gt_atTop M)
    exact (hn.and ((eventually_all_finite hf).mpr fun j _ ↦ hv j)).exists
  obtain ⟨z, t, ht, hz, hr, hw⟩ := diagonal R W hr hw y
  exact ⟨z, t, ht, hz, fun A hA ↦ hw (.inl ⟨A, hA⟩),
    fun A hA ↦ ⟨_, hr (.inl ⟨A, hA⟩)⟩, fun r ht m ↦ hr (.inr (⟨r, ht⟩, m))⟩

private theorem recurrent {J : Type} [Nonempty K] (f : K → J) [TopologicalSpace J]
    [SecondCountableTopology J] :
    ∃ y : ℕ → K, ∀ x : K, ∃ p, Free p ∧ Tendsto (f ∘ y) (p : Filter ℕ) (𝓝 (f x)) := by
  let F := range f
  have : Nonempty F := (range_nonempty f).to_subtype
  choose z hz using fun n ↦ (denseSeq F n).prop
  let y (n : ℕ) := z n.unpair.1
  refine ⟨y, fun x ↦ ?_⟩
  obtain ⟨w, hw, hm⟩ := mem_closure_iff_seq_limit.mp
    (denseRange_denseSeq F ⟨f x, mem_range_self x⟩)
  choose g hg using hw
  let t (n : ℕ) := Nat.pair (g n) n
  have ht : Tendsto t atTop atTop := tendsto_atTop_mono
    (fun n ↦ by simpa [t] using Nat.unpair_right_le (t n)) tendsto_id
  obtain ⟨u, hu⟩ := (atTop : Filter ℕ).exists_ultrafilter_le
  refine ⟨u.map t, ?_, ?_⟩
  · unfold Free
    rw [Nat.cofinite_eq_atTop]
    exact ht.mono_left hu
  · change Tendsto (f ∘ y) (Filter.map t (u : Filter ℕ)) _
    rw [tendsto_map'_iff]
    have he : (f ∘ y) ∘ t = Subtype.val ∘ w := by
      ext n
      simp only [Function.comp_apply, y, t, Nat.unpair_pair, hz, hg]
    rw [he]
    exact (continuous_subtypeVal.continuousAt.tendsto.comp hm).mono_left hu

theorem extend_coord [TopologicalSpace K] [CompactSpace K] [T2Space K] [Nonempty K]
    (hc : Continuous c) (hd : Valid c d) (hs : Small d) (i : OmegaOne) :
    ∃ e, Grows d e ∧ Valid c e ∧ Small e ∧ ∃ f, (i, f) ∈ e.coords := by
  have : Countable d.coords := hs.2.to_subtype
  let J := Option d.coords
  let π : J → OmegaOne := fun j ↦ j.elim i fun t ↦ t.val.1
  let g (x : K) (j : J) := c x (π j)
  obtain ⟨y, hy⟩ := recurrent g
  obtain ⟨z, t, ht, hzt, hav, hset, hclose⟩ := assignment hs hd y
  let u (j : OmegaOne) (n : ℕ) := c (z n) j
  let e : Frame := ⟨d.sets, insert (i, u i) d.coords⟩
  have holds (p : Ultrafilter ℕ) (hp : Free p) (r) (hr : r ∈ d.coords) :
      Ultrafilter.extend r.2 p = Ultrafilter.extend (u r.1) p :=
    eq_of_close fun m ↦ hp.atTop_le (hclose r hr m)
  have he (p : Ultrafilter ℕ) (j) : Ultrafilter.extend (u j) p = c (Ultrafilter.extend z p) j :=
    ultrafilter_extend_eq_iff.mpr
      ((((continuous_apply j).comp hc).tendsto _).comp (ext_lim z p))
  refine ⟨e, ⟨Subset.rfl, subset_insert ..⟩, ⟨hd.inf, hd.ad, ?_, ?_, ?_⟩,
    ⟨hs.1, hs.2.insert _⟩, u i, mem_insert ..⟩
  · rintro A hA p q hp hq hpa hqa r (rfl | hr)
    · obtain ⟨x, hx⟩ := hset A hA
      have h (p) (hp : Free p) (ha : A ∈ p) : Ultrafilter.extend z p = x := by
        apply ultrafilter_extend_eq_iff.mpr
        change Tendsto z (p : Filter ℕ) _
        apply tendsto_const_nhds.congr'
        filter_upwards [hp.atTop_le hx, ha] with n hn hn'
        exact (hn hn').symm
      exact (he p i).trans (by rw [h p hp hpa, he, h q hq hqa])
    · exact hd.agrees _ hA _ _ hp hq hpa hqa r hr
  · intro p hp
    refine ⟨Ultrafilter.extend z p, ?_⟩
    rintro r (rfl | hr)
    · exact he p i
    · exact (holds p hp r hr).trans (he _ _)
  · intro x
    obtain ⟨p, hp, hlim⟩ := hy x
    have ht' : Free (p.map t) := by
      unfold Free
      rw [Nat.cofinite_eq_atTop]
      exact ht.tendsto_atTop.mono_left hp.atTop_le
    have hval (j : J) : Ultrafilter.extend (u (π j)) (p.map t) = c x (π j) := by
      apply ultrafilter_extend_eq_iff.mpr
      change Tendsto (u (π j)) (Filter.map t (p : Filter ℕ)) _
      rw [tendsto_map'_iff]
      have he' : u (π j) ∘ t = (fun w ↦ w j) ∘ g ∘ y := by
        funext n
        simp [u, hzt, g]
      rw [he']
      exact ((continuous_apply j).tendsto _).comp hlim
    refine ⟨p.map t, ht', fun A hA ↦ ?_, ?_⟩
    · exact Ultrafilter.compl_mem_iff_notMem.mp (hp.atTop_le (hav A hA))
    · rintro r (rfl | hr)
      · exact hval none
      · exact (holds _ ht' _ hr).trans (hval (some ⟨r, hr⟩))

end TopologyByExample.OpenProblems.Resolved.PsiRemainder
