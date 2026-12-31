/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupExhaust
public import TopologyByExample.Spaces.AlphaTwoGroupTriangle
public import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# Countable fusion of triangular selections

At each stage choose one index and thin the remaining infinite set.
For a Ramsey task include the controlled rows up to the chosen index
in the current vanishing requirement. For a sequence task include the
finite initial segment of values and leave a spare earlier row in the
thinned set to witness every later column.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.RamseyGroup

variable {A : Set (Set V)} {B : Set C} {x : ℕ → ℕ → V} {M : Set ℕ}

/-- Convergence as the column tends to infinity, uniformly over all
selected earlier rows. -/
def ByColumn (x : ℕ → ℕ → V) (M : Set ℕ) (c : C) : Prop :=
  ∀ᶠ j in atTop, j ∈ M → ∀ i ∈ M, i < j → c (x i j) = 0

theorem ByColumn.mono {c : C} (h : ByColumn x M c) {N : Set ℕ} (hn : N ⊆ M) :
    ByColumn x N c :=
  Eventually.mono h fun _ hj h' i hi ↦ hj (hn h') i (hn hi)

theorem ByColumn.null {c : C} (h : ByColumn x M c) : Null c (triangle x M) := by
  obtain ⟨n, hn⟩ := eventually_atTop.1 h
  refine ((finite_Iic n).biUnion fun i _ ↦ (finite_Iic n).image (x i)).subset ?_
  rintro _ ⟨⟨i, hi, j, hj, hij, rfl⟩, hz⟩
  have hlt : j < n := lt_of_not_ge fun he ↦ hz (hn j he hj i hi hij)
  exact mem_iUnion₂.mpr ⟨i, (hij.trans hlt).le, j, hlt.le, rfl⟩

theorem null_range {c : C} {v : ℕ → V} (h : ∀ᶠ n in atTop, c (v n) = 0) :
    Null c (range v) := by
  obtain ⟨n, hn⟩ := eventually_atTop.1 h
  refine ((finite_Iic n).image v).subset ?_
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact ⟨i, (lt_of_not_ge fun he ↦ hi (hn i he)).le, rfl⟩

/-- Any finite set of exceptional nonzero vectors can be excluded using
just finitely many coordinates. -/
private theorem upgrade {T : Set V} {c : C} (hc : Null c T) (P : ℕ → V → Prop)
    (h : ∀ t, ∀ᶠ n in atTop, ∀ v, P n v → coord t v = 0) :
    ∀ᶠ n in atTop, ∀ v ∈ T, P n v → c v = 0 := by
  have he (v) (hv : v ∈ {v ∈ T | c v ≠ 0}) : ∀ᶠ n in atTop, ¬P n v := by
    have hn : v ≠ 0 := fun h ↦ hv.2 (h ▸ map_zero _)
    have ht : ∃ t, coord t v ≠ 0 := by
      by_contra h'
      exact hn (Finsupp.ext fun t ↦ by_contra fun he ↦ h' ⟨t, he⟩)
    obtain ⟨t, ht⟩ := ht
    exact (h t).mono fun n hm hp ↦ ht (hm v hp)
  filter_upwards [(eventually_all_finite hc).mpr he] with n hn
  exact fun v hv hp ↦ by_contra fun he ↦ hn v ⟨hv, he⟩ hp

theorem upgrade_range {v : ℕ → V} (h : ∀ t, ∀ᶠ n in atTop, coord t (v n) = 0)
    {c : C} (hc : Null c (range v)) : ∀ᶠ n in atTop, c (v n) = 0 := by
  refine (upgrade hc (fun n w ↦ w = v n) ?_).mono fun n hn ↦ hn _ (mem_range_self n) rfl
  exact fun t ↦ (h t).mono fun _ hn _ he ↦ he.symm ▸ hn

theorem upgrade_column (h : ∀ t, ByColumn x M (coord t))
    {c : C} (hc : Null c (triangle x M)) : ByColumn x M c := by
  let P (j : ℕ) (v : V) := j ∈ M ∧ ∃ i ∈ M, i < j ∧ x i j = v
  refine (upgrade hc P ?_).mono fun j hj hm i hi hij ↦ hj _ ⟨i, hi, j, hm, hij, rfl⟩
    ⟨hm, i, hi, hij, rfl⟩
  intro t
  filter_upwards [h t] with j hj
  rintro _ ⟨hm, i, hi, hij, rfl⟩
  exact hj hm i hi hij

private abbrev Pool := {S : Set ℕ // S.Infinite}

private structure Refine (x : ℕ → ℕ → V) (H : ℕ → Set V) (E : ℕ → Set V)
    (n : ℕ) (S : Pool) (b : ℕ) (T : Pool) : Prop where
  mem : b ∈ S.val
  sub : T.val ⊆ S.val
  lt : ∀ m ∈ T.val, b < m
  witness : ∃ L : Set ℕ, Free ((H n ∪ E b) ∪ triangle x L) ∧
    ∃ r ∈ L, ∀ m ∈ T.val, m ∈ L ∧ r < m

/-- For countably many old sets one increasing finite exhaustion suffices. -/
theorem fuse_countable (ha : A.Countable) (hg : Good A) (hx : RowsNull x)
    {S : Set ℕ} (hs : S.Infinite) (W : Set ℕ → Set V) (E : ℕ → Set V)
    (he : ∀ i, Controlled A (E i))
    (hw : ∀ (M : Set ℕ) (b : ℕ) (L : Set ℕ) (r : ℕ), r ∈ L →
      (∀ m ∈ M, b < m → m ∈ L ∧ r < m) → W M ⊆ E b ∪ triangle x L) :
    ∃ f : ℕ → ℕ, StrictMono f ∧ range f ⊆ S ∧ Good (insert (W (range f)) A) := by
  obtain ⟨H, hh⟩ := exhaustion ha
  have hstep (n : ℕ) (S : Pool) : ∃ b T, Refine x H E n S b T := by
    obtain ⟨b, hb⟩ := S.property.nonempty
    obtain ⟨L, hl, hi, hf⟩ := (hg _ ((hh.control n).union (he b))).thin hx S.property
    obtain ⟨r, hr⟩ := hi.nonempty
    let T : Pool := ⟨L \ Iic (max b r), hi.sdiff (finite_Iic _)⟩
    have ht (m) (hm : m ∈ T.val) : max b r < m := lt_of_not_ge hm.2
    exact ⟨b, T, hb, fun m hm ↦ hl hm.1,
      fun m hm ↦ (le_max_left _ _).trans_lt (ht m hm), L, hf, r, hr, fun m hm ↦
        ⟨hm.1, (le_max_right _ _).trans_lt (ht m hm)⟩⟩
  obtain ⟨f, s, h₀, h⟩ := steps ⟨S, hs⟩ (Refine x H E) hstep
  have hm : Antitone (fun n ↦ (s n).val) := antitone_nat_of_succ_le fun n ↦ (h n).sub
  have hf : StrictMono f := fun i j hij ↦ (h i).lt _ (hm hij (h j).mem)
  refine ⟨f, hf, ?_, hh.insert (Q := W (range f)) fun n ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    have hi : f i ∈ (s 0).val := hm (Nat.zero_le i) (h i).mem
    rwa [h₀] at hi
  obtain ⟨L, hl, r, hr, ht⟩ := (h n).witness
  have hw' : W (range f) ⊆ E (f n) ∪ triangle x L := by
    refine hw _ _ _ _ hr ?_
    rintro _ ⟨j, rfl⟩ hj
    exact ht _ (hm (hf.lt_iff_lt.mp hj) (h j).mem)
  apply hl.mono
  rintro v (hv | hv)
  · exact Or.inl (Or.inl hv)
  exact (hw' hv).imp_left Or.inr

end TopologyByExample.Alpha.RamseyGroup
