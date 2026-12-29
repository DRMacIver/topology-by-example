/-
Copyright (c) 2026 Lucas Wiman and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerSparse.Intervals
public import TopologyByExample.OpenProblems.Resolved.MillerSparse.Blocks

/-!
# Selecting one open set per coordinate in a finite block

Iterate the interval lemma on countable initial pieces. At the supremum of the
chosen indices a single marker works for all the resulting interval sequences.
Fit one sufficiently late string of consecutive intervals around each finite
block of the ultrafilter partition. Earlier points are covered by a countable
diagonalization. Each later point can miss at most one choice per late block.

Adapted from the interval and tower proofs by Claude (Anthropic's AI model) working
under the direction of Lucas Wiman.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.MillerSparse

open Set Filter SelectionPrinciples SparseTower

namespace Matrix

private theorem omegaLike : IsOmegaOneLike OmegaOne := by
  refine ⟨OmegaOne.countable_Iio, fun s hs ↦ ?_⟩
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hs
  obtain ⟨b, hb⟩ := exists_gt a
  exact ⟨b, fun _ hx ↦ (ha hx).trans_lt hb⟩

variable (M : Matrix) (j : OmegaOne)

private theorem stages (m : OmegaOne → ℕ → ℕ) :
    ∃ a : ℕ → OmegaOne, StrictMono a ∧ ∃ δ : OmegaOne,
      (∀ n, a n < δ) ∧ (∀ i < δ, ∃ k, i < a k) ∧
      ∀ k l : ℕ, ∃ n ≥ l, (Icc n (m (a k) (n + n)) ∩ M.Y δ).Subsingleton := by
  choose g hg using fun i ↦ M.marker (fun n ↦ m i (n + n))
  let a (k : ℕ) := (fun i ↦ Order.succ (max i (g i)))^[k] (⊥ : OmegaOne)
  have ha (k) : a (k + 1) = Order.succ (max (a k) (g (a k))) :=
    Function.iterate_succ_apply' _ _ _
  have hm : StrictMono a := strictMono_nat_of_lt_succ fun k ↦ by
    rw [ha]
    exact (le_max_left _ _).trans_lt (Order.lt_succ _)
  have hne : {δ | ∀ n, a n < δ}.Nonempty := by
    obtain ⟨b, hb⟩ := omegaLike.exists_gt _ (countable_range a)
    exact ⟨b, fun n ↦ hb _ (mem_range_self n)⟩
  let δ := wellFounded_lt.min _ hne
  have hd : ∀ n, a n < δ := wellFounded_lt.min_mem _ hne
  refine ⟨a, hm, δ, hd, fun i hi ↦ ?_, fun k ↦ hg (a k) δ ?_⟩
  · by_contra! h
    have hl : ∀ n, a n < i := fun n ↦ (hm (Nat.lt_succ_self n)).trans_le (h _)
    exact wellFounded_lt.not_lt_min _ (show i ∈ {δ | ∀ n, a n < δ} from hl) hi
  have := hd (k + 1)
  rw [ha] at this
  exact (le_max_right _ _).trans ((Order.lt_succ _).trans this).le

private theorem selection {p : Ultrafilter ℕ} (P : Blocks p)
    (V : ℕ → Set (ℕ → Bool)) (ho : ∀ n, IsOpen (V n))
    (hω : ∀ F : Finset (ℕ → Bool), ↑F ⊆ towerSet (M.tail j) → ∃ n, ↑F ⊆ V n) :
    ∃ u : ℕ → ℕ, ∀ z ∈ towerSet (M.tail j), {t | z ∈ V (u t)} ∈ p := by
  classical
  let x := M.tail j
  choose m v hm hv hs using fun i ↦ exists_interval_selection
    (towerSeg_countable omegaLike x i) (fun _ h ↦ indicatorBool_mem_towerSeg x i h)
    V ho fun _ h ↦ hω _ (h.trans (towerSeg_subset x i))
  obtain ⟨a, ha, δ, hδ, hd, hy⟩ := M.stages m
  obtain ⟨e, he⟩ := (towerSeg_countable omegaLike x δ).exists_eq_range
    ⟨_, indicatorBool_mem_towerSeg x δ finite_empty⟩
  have firstTerms (k : ℕ) : ∀ᶠ n in atTop, ∀ l ∈ Iic k,
      e l ∈ towerSeg x (a k) → e l ∈ V (v (a k) n) := by
    refine (eventually_all_finite (finite_Iic k)).mpr fun l _ ↦ ?_
    by_cases h : e l ∈ towerSeg x (a k)
    · exact (hv _ _ h).mono fun _ hn _ ↦ hn
    exact .of_forall fun _ h' ↦ (h h').elim
  choose b hb using fun k ↦ eventually_atTop.1 (firstTerms k)
  choose r hr hrY using fun k ↦ hy k (max k (max (P.L k) (b k)))
  let idx (k t : ℕ) := r k + t
  let u (t : ℕ) := v (a (P.d t)) (idx (P.d t) t)
  refine ⟨u, fun z hz ↦ ?_⟩
  by_contra hn
  have hc : {t | z ∈ V (u t)}ᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.mpr hn
  by_cases h : ∃ k, z ∈ towerSeg x (a k)
  · obtain ⟨k, hk⟩ := h
    obtain ⟨l, rfl⟩ := (show z ∈ range e from he ▸
      towerSeg_mono x (hδ k).le hk)
    obtain ⟨t, ht, _, _, _, hkt, _⟩ := P.double _ hc (max k l)
    refine ht (hb (P.d t) (idx (P.d t) t) ?_ l ((le_max_right _ _).trans hkt)
      (towerSeg_mono x (ha.monotone ((le_max_left _ _).trans hkt)) hk))
    exact (le_max_right _ _).trans ((le_max_right _ _).trans
      ((hr _).trans (Nat.le_add_right _ _)))
  push Not at h
  obtain ⟨s, hs', rfl⟩ := hz
  rcases hs' with hfin | ⟨i, rfl⟩
  · exact h 0 (indicatorBool_mem_towerSeg x (a 0) hfin)
  have hi : δ ≤ i := by
    by_contra! hlt
    obtain ⟨k, hk⟩ := hd i hlt
    exact h k (mem_image_of_mem _ (Or.inr (mem_image_of_mem x (show i ∈ Iio (a k) from hk))))
  obtain ⟨k, hk⟩ := eventually_atTop.1 (M.tail_spaced j i δ hi).transfer
  obtain ⟨s, hsu, t, htu, hst, hks, hdt⟩ := P.double _ hc k
  let q := P.d s
  have hq : k ≤ r q := hks.trans ((le_max_left _ _).trans (hr q))
  have small := hk (r q) hq _ (hrY q)
  have hit (n : ℕ) (hn : indicatorBool (x i) ∉ V (u n)) (hnq : P.d n = q) :
      ∃ w ∈ Icc (r q) (m (a q) (r q + r q)) ∩ x i,
        m (a q) (idx q n) < w ∧ w < m (a q) (idx q n + 1) := by
    unfold u at hn
    rw [hnq] at hn
    have hh := mt (hs (a q) (idx q n) (indicatorBool (x i))) hn
    push Not at hh
    obtain ⟨w, hw, hw', ht⟩ := hh
    have hn' := P.bound n
    rw [hnq] at hn'
    have hL : P.L q ≤ r q := (le_max_left _ _).trans ((le_max_right _ _).trans (hr q))
    refine ⟨w, ⟨⟨?_, ?_⟩, (indicatorBool_apply _ _).mp (by simpa using ht)⟩, hw, hw'⟩
    · exact (show r q ≤ idx q n from Nat.le_add_right _ _).trans
        ((hm _).le_apply.trans hw.le)
    exact hw'.le.trans ((hm _).monotone (by unfold idx; omega))
  obtain ⟨w, hw, _, hw'⟩ := hit s hsu rfl
  obtain ⟨w', hw2, hw2', _⟩ := hit t htu hdt.symm
  have hlt := hw'.trans_le ((hm _).monotone (show idx q s + 1 ≤ idx q t by unfold idx; omega))
  exact (hlt.trans hw2').ne (small hw hw2)

/-- Each tail joined to the finite subsets has the property γₚ for every free
ultrafilter `p` in the Miller model. -/
theorem gamma_p (h : MillerPrinciples) {p : Ultrafilter ℕ} (hp : (p : Filter ℕ) ≤ cofinite)
    {𝒰 : Set (Set ↥(towerSet (M.tail j)))} (h𝒰 : 𝒰 ∈ omegaCovers ↥(towerSet (M.tail j))) :
    ∃ U : ℕ → Set ↥(towerSet (M.tail j)), (∀ n, U n ∈ 𝒰) ∧
      ∀ z, {t | z ∈ U t} ∈ (p : Filter ℕ) := by
  classical
  obtain ⟨P⟩ := blocks h hp
  obtain ⟨𝒲, hw, hc, hW⟩ := exists_countable_subset_mem_omegaCovers h𝒰
  obtain ⟨W, rfl⟩ := hc.exists_eq_range hW.1.nonempty
  choose V hopen he using fun n ↦ isOpen_induced_iff.mp (hW.1.isOpen _ (mem_range_self n))
  have hω (F : Finset (ℕ → Bool)) (hF : ↑F ⊆ towerSet (M.tail j)) : ∃ n, ↑F ⊆ V n := by
    obtain ⟨_, ⟨n, rfl⟩, h⟩ := hW.2.finite_subset (F.subtype (· ∈ towerSet (M.tail j)))
    refine ⟨n, fun z hz ↦ ?_⟩
    have h' : (⟨z, hF hz⟩ : towerSet (M.tail j)) ∈ W n := h (by simpa using hz)
    rw [← he n] at h'
    exact h'
  obtain ⟨u, hu⟩ := M.selection j P V hopen hω
  refine ⟨fun t ↦ W (u t), fun t ↦ hw (mem_range_self _), fun z ↦ ?_⟩
  exact mem_of_superset (hu z.val z.property) fun t ht ↦ by
    change z ∈ W (u t)
    rw [← he]
    exact ht

end Matrix

end TopologyByExample.Forcing.MillerSparse
