/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StrongFrechetUrysohn
public import TopologyByExample.Theorems.CpFanAlpha
import all TopologyByExample.Theorems.CpFanAlpha
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.StrongFanProducts

/-!
# Fréchet–Urysohn selection and the α-properties

For a Fréchet–Urysohn space, strong selection is equivalent to α₄ and
strict selection to α₂. We treat points belonging to every neighbourhood
of the limit separately so no separation axiom is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If the selected row indices tend to infinity, a subsequence gives a
selection from all rows of a decreasing sequence. -/
theorem StronglyFrechetUrysohn.reindex {A : ℕ → Set X} {x : X} (hd : Antitone A)
    {k : ℕ → ℕ} {u : ℕ → X} (hk : Tendsto k atTop atTop) (ht : Tendsto u atTop (𝓝 x))
    (hu : ∀ i, u i ∈ A (k i)) :
    ∃ a : ℕ → X, (∀ n, a n ∈ A n) ∧ Tendsto a atTop (𝓝 x) := by
  choose j hj he using fun n ↦ ((eventually_ge_atTop n).and (hk.eventually_ge_atTop n)).exists
  exact ⟨u ∘ j, fun n ↦ hd (he n) (hu _), ht.comp (tendsto_atTop_mono hj tendsto_id)⟩

/-- A selection from decreasing tail unions yields finitely many choices per row. -/
theorem StronglyFrechetUrysohn.fan (h : StronglyFrechetUrysohn X) : FanTightness .fin X := by
  constructor
  intro x A hx
  let B (n : ℕ) := ⋃ i ≥ n, A i
  have hd : Antitone B := fun _ _ h ↦
    iUnion₂_subset fun i hi _ hy ↦ mem_iUnion₂.mpr ⟨i, h.trans hi, hy⟩
  have hs (n : ℕ) : A n ⊆ B n := fun _ hy ↦ mem_iUnion₂.mpr ⟨n, le_rfl, hy⟩
  obtain ⟨u, hu, ht⟩ := h B x hd fun n ↦ closure_mono (hs n) (hx n)
  choose k hk hm using fun n ↦ mem_iUnion₂.mp (hu n)
  refine ⟨fun i ↦ u '' {j | k j = i}, fun i ↦ ?_, fun i ↦ ?_, ?_⟩
  · rintro _ ⟨j, hj, rfl⟩
    exact (show k j = i from hj) ▸ hm j
  · exact ((finite_Iic i).subset fun j hj ↦ (hk j).trans_eq hj).image u
  exact isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun n ↦
    subset_closure (mem_iUnion.mpr ⟨k n, mem_image_of_mem _ rfl⟩))

/-- Strong Fréchet–Urysohn selection implies α₄. -/
theorem StronglyFrechetUrysohn.alphaFour (h : StronglyFrechetUrysohn X) :
    Alpha.Space .four X := by
  have := h.frechet
  exact h.fan.alphaFour

/-- Fréchet–Urysohn spaces with countable strong fan tightness have strong selection. -/
theorem StronglyFrechetUrysohn.of_strongFan [FrechetUrysohnSpace X]
    (h : FanTightness .one X) : StronglyFrechetUrysohn X := by
  intro A x hd hx
  obtain ⟨k, u, hk, ht, hu⟩ := h.exists_tendsto hx
  exact reindex hd hk ht hu

/-- Among Fréchet–Urysohn spaces, strong selection is equivalent to α₄. -/
theorem StronglyFrechetUrysohn.of_alphaFour [FrechetUrysohnSpace X] [Alpha.Space .four X] :
    StronglyFrechetUrysohn X :=
  of_strongFan (FanTightness.of_frechet_alphaFour inferInstance)

private theorem converges_range {x : X} {a : ℕ → X} (ht : Tendsto a atTop (𝓝 x)) :
    Alpha.Converges x (range a) := by
  intro U hu
  have hf : (a ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
    rw [Nat.cofinite_eq_atTop]
    exact ht hu)
  exact (hf.image a).subset (by rintro _ ⟨⟨i, rfl⟩, h⟩; exact ⟨i, h, rfl⟩)

/-- Repeat each row infinitely often, removing a growing finite initial
segment. Strict selection then yields infinitely many points in every row. -/
theorem StrictlyFrechetUrysohn.alphaTwo (h : StrictlyFrechetUrysohn X) :
    Alpha.Space .two X := by
  constructor
  intro x S hs _
  obtain ⟨f, hf⟩ := countable_iff_exists_injOn.mp (countable_iUnion fun n ↦ (hs n).1)
  let E (i : ℕ) := {y ∈ ⋃ n, S n | f y < i}
  have he (i) : (E i).Finite :=
    ((finite_Iio i).subset (show f '' E i ⊆ Iio i from
      image_subset_iff.mpr fun _ hy ↦ hy.2)).of_finite_image (hf.mono fun _ hy ↦ hy.1)
  let T (i : ℕ) := S i.unpair.1 \ E i
  have hc (i) : x ∈ closure (T i) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨y, hy, hn⟩ := (hs i.unpair.1).2.1.exists_notMem_finite
      ((he i).union ((hs i.unpair.1).2.2 U hu))
    exact ⟨y, by_contra fun hm ↦ hn (.inr ⟨hy, hm⟩), hy, fun hi ↦ hn (.inl hi)⟩
  obtain ⟨a, hm, ht⟩ := h T x hc
  have hs' : range a ⊆ ⋃ n, S n :=
    range_subset_iff.mpr fun i ↦ mem_iUnion.mpr ⟨_, (hm i).1⟩
  have hi (n) : (S n ∩ range a).Infinite := by
    intro hfin
    obtain ⟨m, hb⟩ := (hfin.image f).bddAbove
    let i := Nat.pair n (m + 1)
    have hy : a i ∈ S n := by simpa only [i, Nat.unpair_pair] using (hm i).1
    have hle : f (a i) ≤ m := hb (mem_image_of_mem _ ⟨hy, mem_range_self i⟩)
    exact (hm i).2 ⟨hs' (mem_range_self i), (Nat.lt_succ_of_le hle).trans_le
      (Nat.right_le_pair _ _)⟩
  exact ⟨range a, hs', countable_range _, (hi 0).mono inter_subset_right,
    converges_range ht, hi⟩

/-- In a Fréchet–Urysohn space α₂ gives strict selection, even when some
of the rows admit constant choices converging to the limit. -/
theorem StrictlyFrechetUrysohn.of_alphaTwo [FrechetUrysohnSpace X] [ha : Alpha.Space .two X] :
    StrictlyFrechetUrysohn X := by
  classical
  intro A x hx
  let P (n : ℕ) := ∃ y ∈ A n, y ⤳ x
  by_cases hp : ∀ n, P n
  · choose a hm hs using hp
    exact ⟨a, hm, tendsto_nhds.mpr fun _ ho hy ↦
      Eventually.of_forall fun n ↦ (hs n).mem_open ho hy⟩
  obtain ⟨k, hk⟩ := not_forall.mp hp
  let r (n : ℕ) := if P n then k else n
  have hr (n) : ¬P (r n) := by
    unfold r
    split
    · exact hk
    · assumption
  choose S hs hc hi ht using fun n ↦ FanTightness.convergent_subset (hx (r n))
    (fun y hy he ↦ hr n ⟨y, hy, specializes_iff_mem_closure.mpr he⟩)
  obtain ⟨B, _, _, _, hb, hh⟩ := ha.out x S
    (fun n ↦ ⟨hc n, hi n, ht n⟩) (by nofun)
  obtain ⟨b, hbi, hbm⟩ := Alpha.choose_distinct (fun n ↦ S n ∩ B) hh
  have ex (n) : ∃ y ∈ A n, y ⤳ x ∨ y = b n := by
    by_cases hn : P n
    · obtain ⟨y, hy, he⟩ := hn
      exact ⟨y, hy, .inl he⟩
    exact ⟨b n, by simpa only [r, ite_eq_right hn] using hs n (hbm n).1, .inr rfl⟩
  choose a ha he using ex
  refine ⟨a, ha, tendsto_nhds.mpr fun U ho hu ↦ ?_⟩
  have hf := (hb U (ho.mem_nhds hu)).preimage hbi.injOn
  have hev : ∀ᶠ n in atTop, b n ∉ B \ U := by
    rw [← Nat.cofinite_eq_atTop]
    change (b ⁻¹' (B \ U))ᶜ ∈ cofinite
    exact mem_cofinite.mpr (by simpa only [compl_compl] using hf)
  filter_upwards [hev] with i h
  rcases he i with hi | hi
  · exact hi.mem_open ho hu
  change a i ∈ U
  rw [hi]
  exact by_contra fun e ↦ h ⟨(hbm i).2, e⟩

end TopologyByExample
