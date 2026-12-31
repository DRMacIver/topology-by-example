/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupSmall
public import TopologyByExample.Spaces.AlphaTwoGroupFusion

/-!
# Fusion with fewer than 𝔭 old commitments

For each finite part of the old family, use countable fusion with
that part and the countably many sets absorbing initial errors. An
infinite set refining each solution modulo finite sets works for all
old commitments at once. The few extra indices add only controlled
initial errors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.RamseyGroup

variable {A : Set (Set V)} {B : Set C} {x : ℕ → ℕ → V}

private theorem select_null (hb : Small B)
    (h : ∀ c ∈ B, ∀ i, ∀ᶠ j in atTop, c (x i j) = 0) :
    ∃ S : Set ℕ, S.Infinite ∧ ∀ c ∈ B, ByColumn x S c := by
  let P (c : B) (L : Set ℕ) := ∀ i ∈ L, ∀ j ∈ L, i < j → c.val (x i j) = 0
  have hd (c : B) (L : Set ℕ) (_ : L ⊆ univ) (hl : L.Infinite) :
      ∃ N ⊆ L, N.Infinite ∧ P c N := by
    let Q (s : Finset ℕ) (m : ℕ) := m ∈ L ∧ ∀ i ∈ s, c.val (x i m) = 0
    have he (s : Finset ℕ) : ∀ᶠ m in atTop, (∀ i ∈ s, i < m) ∧ ∀ i ∈ s, c.val (x i m) = 0 :=
      ((eventually_all_finset s).mpr fun i _ ↦ eventually_gt_atTop i).and
        ((eventually_all_finset s).mpr fun i _ ↦ h _ c.property i)
    obtain ⟨f, hf, hq, -⟩ := sparse_choices (fun _ ↦ True) trivial Q (fun _ _ ↦ ∅) (by
      intro s _ _
      obtain ⟨n, hn⟩ := eventually_atTop.mp (he s)
      obtain ⟨m, hm, hnm⟩ := hl.exists_gt n
      exact ⟨m, (hn m hnm.le).1, trivial, ⟨hm, (hn m hnm.le).2⟩, by simp⟩)
    refine ⟨range f, range_subset_iff.mpr fun j ↦ (hq j).1,
      infinite_range_of_injective hf.injective, ?_⟩
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    exact (hq j).2 _ (prior_mem (hf.lt_iff_lt.mp hij))
  obtain ⟨S, -, hs, hS⟩ := refine_many hb infinite_univ P hd
  refine ⟨S, hs, fun c hc ↦ ?_⟩
  obtain ⟨L, hl, he⟩ := hS ⟨c, hc⟩
  obtain ⟨b, hb⟩ := he.bddAbove
  filter_upwards [eventually_gt_atTop b, (eventually_all_finite he).mpr
    fun i _ ↦ h _ hc i] with j hj he'
  intro h' i hi hij
  by_cases hm : i ∈ L
  · exact hl i hm j (by_contra fun h ↦ hj.not_ge (hb ⟨h', h⟩)) hij
  exact he' i ⟨hi, hm⟩

private theorem member {P : Set V} (h : P ∈ A) : Controlled A P := by
  refine ⟨{P}, singleton_subset_iff.mpr h, finite_singleton _, ∅,
    finite_empty, fun _ _ hk ↦ ?_⟩
  simpa only [sUnion_singleton, union_empty] using hk

private theorem fuse (ha : Small A) (hg : Good A) (hx : RowsNull x)
    {S : Set ℕ} (hs : S.Infinite) (W : Set ℕ → Set V) (E : ℕ → Set V)
    (he : ∀ i, Controlled A (E i)) (ht : ∀ N, triangle x N ⊆ W N)
    (hw : ∀ (M : Set ℕ) (b : ℕ) (L : Set ℕ) (r : ℕ), r ∈ L →
      (∀ m ∈ M, b < m → m ∈ L ∧ r < m) → W M ⊆ E b ∪ triangle x L) :
    ∃ f : ℕ → ℕ, StrictMono f ∧ range f ⊆ S ∧ Good (insert (W (range f)) A) := by
  classical
  let R (s : Finset A) := Subtype.val '' (s : Set A) ∪ range E
  let Q (s : Finset A) (L : Set ℕ) := L.Infinite ∧ Good (insert (W L) (R s))
  have hd (s : Finset A) (L : Set ℕ) (_ : L ⊆ S) (hl : L.Infinite) :
      ∃ N ⊆ L, N.Infinite ∧ Q s N := by
    have hc : (R s).Countable := (s.finite_toSet.image _).countable.union (countable_range _)
    have hr (P) (hp : P ∈ R s) : Controlled A P := by
      rcases hp with ⟨p, -, rfl⟩ | ⟨i, rfl⟩
      · exact member p.property
      exact he i
    have hgood : Good (R s) := by
      apply Good.of_basic
      intro H h hh F hf
      rw [sUnion_eq_biUnion]
      exact hg _ ((Controlled.biUnion hh fun P hp ↦ hr P (h hp)).union (Controlled.finite A hf))
    obtain ⟨f, hf, hsub, hf'⟩ := fuse_countable hc hgood hx hl W E
      (fun i ↦ member (.inr (mem_range_self i))) hw
    have hi := infinite_range_of_injective hf.injective
    exact ⟨_, hsub, hi, hi, hf'⟩
  obtain ⟨M, hM, hi, hm⟩ := refine_many ha.finsets hs Q hd
  let f := Nat.nth (· ∈ M)
  have hf : range f = M := Nat.range_nth_of_infinite hi
  refine ⟨f, Nat.nth_strictMono hi, hf.le.trans hM, ?_⟩
  rw [hf]
  apply Good.insert
  rintro P ⟨H, hH, hh, F, hF, hp⟩
  let s := (hh.preimage (Subtype.val_injective (p := (· ∈ A))).injOn).toFinset
  obtain ⟨L, ⟨hl, hg'⟩, hd'⟩ := hm s
  obtain ⟨r, hr⟩ := hl.nonempty
  obtain ⟨b, hb⟩ := hd'.bddAbove
  have hw' := hw M (max r b) L r hr fun _ hm h ↦
    ⟨by_contra fun hn ↦ (max_lt_iff.mp h).2.not_ge (hb ⟨hm, hn⟩), (max_lt_iff.mp h).1⟩
  have hsub : H ⊆ insert (W L) (R s) := by
    intro p hm
    exact mem_insert_of_mem _ (.inl ⟨⟨p, hH hm⟩, (Set.Finite.mem_toFinset _).mpr hm, rfl⟩)
  have hP : Controlled (insert (W L) (R s)) P := ⟨H, hsub, hh, F, hF, hp⟩
  have hE : E (max r b) ∈ insert (W L) (R s) :=
    mem_insert_of_mem _ (.inr (mem_range_self _))
  exact (hg' _ (hP.union ((member hE).union (member (mem_insert _ _))))).mono
    (union_subset_union Subset.rfl (hw'.trans (union_subset_union Subset.rfl (ht L))))

/-- A Ramsey task whose rows are already controlled. -/
theorem fuse_triangle (ha : Small A) (hg : Good A) (hb : Small B)
    (hcoord : ∀ t, coord t ∈ B) (h : ∀ c ∈ B, ∀ i, ∀ᶠ j in atTop, c (x i j) = 0)
    (hc : ∀ i, Controlled A (range (x i))) :
    ∃ M : Set ℕ, M.Infinite ∧ Good (insert (triangle x M) A) ∧ ∀ c ∈ B, ByColumn x M c := by
  obtain ⟨S, hs, hn⟩ := select_null hb h
  let E (b : ℕ) := ⋃ i ∈ Iic b, range (x i)
  have he (b) : Controlled A (E b) := Controlled.biUnion (finite_Iic b) fun i _ ↦ hc i
  have hx : RowsNull x := fun i t ↦ h _ (hcoord t) i
  obtain ⟨f, hf, hr, hh⟩ := fuse ha hg hx hs (triangle x) E he (fun _ ↦ Subset.rfl) (by
    rintro M b L r _ h v ⟨i, hi, j, hj, hij, rfl⟩
    rcases le_or_gt i b with h' | h'
    · exact Or.inl (mem_iUnion₂.mpr ⟨i, h', mem_range_self _⟩)
    exact Or.inr ⟨i, (h _ hi h').1, j, (h _ hj (h'.trans hij)).1, hij, rfl⟩)
  exact ⟨_, infinite_range_of_injective hf.injective, hh, fun c hc ↦ (hn c hc).mono hr⟩

/-- A set meets every common kernel of a finite group of tests. -/
def Adherent (B : Set C) (T : Set V) : Prop :=
  ∀ s ⊆ B, s.Finite → ∃ v ∈ T, ∀ c ∈ s, c v = 0

/-- A Fréchet task. An arbitrary sequence null under the old characters
has a subsequence that can be preserved throughout the construction. -/
theorem fuse_sequence (ha : Small A) (hg : Good A) (hb : Small B)
    (hcoord : ∀ t, coord t ∈ B) {T : Set V} (ht : Adherent B T) :
    ∃ v : ℕ → V, (∀ i, v i ∈ T) ∧ Good (insert (range v) A) ∧
      ∀ c ∈ B, ∀ᶠ i in atTop, c (v i) = 0 := by
  obtain ⟨u, hu⟩ := exists_eventually_of_lt_pseudoIntersectionNumber hb
    (fun (c : B) (v : T) ↦ c.val v.val = 0) (by
      intro J
      obtain ⟨v, hv, he⟩ := ht _ (image_subset_iff.mpr fun c _ ↦ c.property)
        (J.finite_toSet.image Subtype.val)
      exact ⟨⟨v, hv⟩, fun c hc ↦ he _ ⟨c, hc, rfl⟩⟩)
  let v i := (u i).val
  have hv (i) : v i ∈ T := (u i).property
  have hn (c) (hc : c ∈ B) : ∀ᶠ i in atTop, c (v i) = 0 := hu ⟨c, hc⟩
  have hx : RowsNull (fun _ ↦ v) := fun _ t ↦ hn _ (hcoord t)
  obtain ⟨f, hf, -, hh⟩ := fuse ha hg hx infinite_univ (fun M ↦ v '' M)
    (fun b ↦ v '' Iic b) (fun b ↦ Controlled.finite A ((finite_Iic _).image _))
    (by rintro L _ ⟨_, -, j, hj, -, rfl⟩; exact ⟨j, hj, rfl⟩) (by
      rintro M b S r hr h _ ⟨i, hi, rfl⟩
      rcases le_or_gt i b with h' | h'
      · exact Or.inl ⟨i, h', rfl⟩
      exact Or.inr ⟨r, hr, i, (h _ hi h').1, (h _ hi h').2, rfl⟩)
  rw [← range_comp] at hh
  exact ⟨v ∘ f, fun n ↦ hv _, hh, fun c hc ↦ hf.tendsto_atTop.eventually (hn c hc)⟩

end TopologyByExample.Alpha.RamseyGroup
