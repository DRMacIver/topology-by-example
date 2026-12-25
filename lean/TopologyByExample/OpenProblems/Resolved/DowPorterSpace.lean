/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import Mathlib.Topology.Instances.ENat

/-!
# The Dow–Porter space

The planks `L k`, for integers `k`, are copies of the deleted Tychonoff plank. The plank `L k` is
glued to `L (k + 1)` along the top edge if `k` is even and along the right edge if `k` is odd. This
gives a corkscrew without ends. The space consists of

* the corkscrew at the level `∞` and, for every natural number `n`, the part of the corkscrew formed
  by the planks `L k` with `-n ≤ k` at the level `n`; the levels converge to the level `∞`;
* a point `q n` at the upper end of the level `n`;
* a point `s`, the limit of the upper ends of all levels and of the points `q n`;
* a point `r`, the limit of the lower end.

This file contains the definition of the space, and proofs that it is regular and `T₁` and that the
points of the corkscrews have neighbourhood bases of clopen sets. The space is due to A. Dow and
J. Porter, *Embeddings in R-closed spaces*; the description used here is from the survey of
L. Friedler, M. Girou, D. Pettey and J. Porter, *A survey of R-, U-, and CH-closed spaces*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DowPorter

/-- The deleted Tychonoff plank. -/
abbrev Plank : Type := DeletedTychonoffPlank

/-- The edge along which the plank `k` is glued to the plank `k + 1`. -/
def edge (k : ℤ) : Set Plank :=
  {x | if Even k then x.val.2 = OnePoint.infty else x.val.1 = OnePoint.infty}

/-- The plank `k` is present at the level `n`. -/
def Pres (k : ℤ) (n : ℕ∞) : Prop := ((-k).toNat : ℕ∞) ≤ n

/-- The points of the space. A point of a common edge of two planks is written as a point of the
second plank. -/
inductive Space : Type
  /-- The points of the corkscrews. -/
  | pt (x : Plank) (k : ℤ) (n : ℕ∞) (h : x ∉ edge k ∧ Pres k n)
  /-- The upper ends of the finite levels. -/
  | q (n : ℕ)
  /-- The limit of the upper ends. -/
  | s
  /-- The limit of the lower ends. -/
  | r

theorem isClosed_edge (k : ℤ) : IsClosed (edge k) := by
  by_cases h : Even k
  · simp only [edge, h, ite_true]
    exact isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  · simp only [edge, h, ite_false]
    exact isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)

theorem edge_add_two (k : ℤ) : edge (k + 2) = edge k := by
  have h : Even (k + 2) ↔ Even k := by simp [parity_simps]
  simp only [edge, h]

theorem notMem_edge_succ {x : Plank} {k : ℤ} (h : x ∈ edge k) : x ∉ edge (k + 1) := by
  intro h'
  have h1 : Even (k + 1) ↔ ¬ Even k := by simp [parity_simps]
  simp only [edge, mem_ofPred_eq, h1] at h h'
  by_cases hk : Even k
  · simp only [hk, ite_true, not_true, ite_false] at h h'
    exact x.property (Prod.ext h' h)
  · simp only [hk, ite_false, not_false_eq_true, ite_true] at h h'
    exact x.property (Prod.ext h h')

theorem Pres.mono {k l : ℤ} {n : ℕ∞} (h : Pres k n) (hkl : k ≤ l) : Pres l n :=
  (Nat.cast_le.2 (Int.toNat_le_toNat (neg_le_neg hkl))).trans h

open Classical in
/-- The number of the plank in which a point of the plank `k` is written. -/
noncomputable def num (x : Plank) (k : ℤ) : ℤ := if x ∈ edge k then k + 1 else k

theorem num_of_mem {x : Plank} {k : ℤ} (h : x ∈ edge k) : num x k = k + 1 := ite_eq_left h

theorem num_of_notMem {x : Plank} {k : ℤ} (h : x ∉ edge k) : num x k = k := ite_eq_right h

theorem le_num (x : Plank) (k : ℤ) : k ≤ num x k := by
  unfold num
  split <;> omega

theorem num_le (x : Plank) (k : ℤ) : num x k ≤ k + 1 := by
  unfold num
  split <;> omega

theorem notMem_edge_num (x : Plank) (k : ℤ) : x ∉ edge (num x k) := by
  by_cases h : x ∈ edge k
  · rw [num_of_mem h]
    exact notMem_edge_succ h
  · rwa [num_of_notMem h]

namespace Space

open Classical in
/-- The point `x` of the plank `k` at the level `n`; the value is `r` if this plank is absent. -/
noncomputable def place (k : ℤ) (p : Plank × ℕ∞) : Space :=
  if h : Pres k p.2 then pt p.1 (num p.1 k) p.2 ⟨notMem_edge_num _ _, h.mono (le_num _ _)⟩ else r

theorem place_of_pres {k : ℤ} {p : Plank × ℕ∞} (h : Pres k p.2) : place k p =
    pt p.1 (num p.1 k) p.2 ⟨notMem_edge_num _ _, h.mono (le_num _ _)⟩ := dite_eq_left h

theorem place_of_not_pres {k : ℤ} {p : Plank × ℕ∞} (h : ¬ Pres k p.2) : place k p = r :=
  dite_eq_right h

theorem place_eq_pt {x : Plank} {k : ℤ} {n : ℕ∞} (h : x ∉ edge k ∧ Pres k n) :
    place k (x, n) = pt x k n h := by
  rw [place_of_pres (p := (x, n)) h.2]
  congr 1
  exact num_of_notMem h.1

/-- The two planks are glued along the edge. -/
theorem place_succ {x : Plank} {k : ℤ} {n : ℕ∞} (hx : x ∈ edge k) (h : Pres k n) :
    place (k + 1) (x, n) = place k (x, n) := by
  rw [place_of_pres (p := (x, n)) h, place_of_pres (p := (x, n)) (h.mono (by omega))]
  congr 1
  exact (num_of_notMem (notMem_edge_succ hx)).trans (num_of_mem hx).symm

/-- A set is open if its trace on each plank is open and it contains neighbourhoods of its ends. -/
instance : TopologicalSpace Space where
  IsOpen U := (∀ k, IsOpen (place k ⁻¹' U)) ∧
    (∀ n, q n ∈ U → ∃ K : ℤ, ∀ k ≥ K, ∀ x, place k (x, (n : ℕ∞)) ∈ U) ∧
    (s ∈ U → ∃ (K : ℤ) (N : ℕ), (∀ k ≥ K, ∀ x, ∀ n ≥ (N : ℕ∞), place k (x, n) ∈ U) ∧
      ∀ n ≥ N, q n ∈ U) ∧
    (r ∈ U → ∃ K : ℤ, ∀ k ≤ K, ∀ p, place k p ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩,
    fun _ ↦ ⟨0, 0, fun _ _ _ _ _ ↦ trivial, fun _ _ ↦ trivial⟩, fun _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V := by
    rintro ⟨a, b, c, d⟩ ⟨a', b', c', d'⟩
    refine ⟨fun k ↦ (a k).inter (a' k), fun n hn ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨K, hK⟩ := b n hn.1
      obtain ⟨L, hL⟩ := b' n hn.2
      exact ⟨max K L, fun k hk x ↦
        ⟨hK k ((le_max_left _ _).trans hk) x, hL k ((le_max_right _ _).trans hk) x⟩⟩
    · obtain ⟨K, N, hK, hN⟩ := c h.1
      obtain ⟨L, M, hL, hM⟩ := c' h.2
      refine ⟨max K L, max N M, fun k hk x n hn ↦ ?_, fun n hn ↦
        ⟨hN n ((le_max_left _ _).trans hn), hM n ((le_max_right _ _).trans hn)⟩⟩
      exact ⟨hK k ((le_max_left _ _).trans hk) x n
          ((Nat.cast_le.2 (le_max_left _ _)).trans hn),
        hL k ((le_max_right _ _).trans hk) x n ((Nat.cast_le.2 (le_max_right _ _)).trans hn)⟩
    · obtain ⟨K, hK⟩ := d h.1
      obtain ⟨L, hL⟩ := d' h.2
      exact ⟨min K L, fun k hk p ↦
        ⟨hK k (hk.trans (min_le_left _ _)) p, hL k (hk.trans (min_le_right _ _)) p⟩⟩
  isOpen_sUnion 𝒰 h := by
    refine ⟨fun k ↦ ?_, fun n ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1 k
    · rintro ⟨U, hU, hn⟩
      obtain ⟨K, hK⟩ := (h U hU).2.1 n hn
      exact ⟨K, fun k hk x ↦ ⟨U, hU, hK k hk x⟩⟩
    · rintro ⟨U, hU, hn⟩
      obtain ⟨K, N, hK, hN⟩ := (h U hU).2.2.1 hn
      exact ⟨K, N, fun k hk x n hn ↦ ⟨U, hU, hK k hk x n hn⟩, fun n hn ↦ ⟨U, hU, hN n hn⟩⟩
    · rintro ⟨U, hU, hn⟩
      obtain ⟨K, hK⟩ := (h U hU).2.2.2 hn
      exact ⟨K, fun k hk p ↦ ⟨U, hU, hK k hk p⟩⟩

theorem continuous_place (k : ℤ) : Continuous (place k) := ⟨fun _ h ↦ h.1 k⟩

/-! ### Sets given by conditions -/

/-- The condition given by a condition for the points of the corkscrews and conditions for the
ends. -/
def Cond (Φ : Plank → ℤ → ℕ∞ → Prop) (Q : ℕ → Prop) (S R : Prop) : Space → Prop
  | pt x k n _ => Φ x k n
  | q n => Q n
  | s => S
  | r => R

/-- The set described by a condition for the points of the corkscrews and by its ends. -/
def cut (Φ : Plank → ℤ → ℕ∞ → Prop) (Q : ℕ → Prop) (S R : Prop) : Set Space :=
  {z | Cond Φ Q S R z}

variable {Φ : Plank → ℤ → ℕ∞ → Prop} {Q : ℕ → Prop} {S R : Prop}

theorem compl_cut : (cut Φ Q S R)ᶜ = cut (fun x k n ↦ ¬ Φ x k n) (fun n ↦ ¬ Q n) (¬ S) (¬ R) := by
  ext z
  cases z <;> exact Iff.rfl

theorem place_mem_cut {k : ℤ} {p : Plank × ℕ∞} (h : Pres k p.2) :
    place k p ∈ cut Φ Q S R ↔ Φ p.1 (num p.1 k) p.2 := by
  rw [place_of_pres h]
  exact Iff.rfl

theorem isClopen_ici (N : ℕ) : IsClopen {n : ℕ∞ | (N : ℕ∞) ≤ n} := by
  refine ⟨isClosed_Ici, ?_⟩
  have h : {n : ℕ∞ | (N : ℕ∞) ≤ n}ᶜ = (Nat.cast : ℕ → ℕ∞) '' Iio N := by
    ext n
    constructor
    · intro hn
      have hn : n < (N : ℕ∞) := not_le.1 hn
      lift n to ℕ using ne_top_of_lt hn
      exact ⟨n, ENat.natCast_lt_natCast.1 hn, rfl⟩
    · rintro ⟨m, hm, rfl⟩
      exact not_le.2 (ENat.natCast_lt_natCast.2 hm)
  exact isClosed_compl_iff.1 (h ▸ ((finite_Iio N).image (Nat.cast : ℕ → ℕ∞)).isClosed)

theorem isClopen_pres (k : ℤ) : IsClopen {p : Plank × ℕ∞ | Pres k p.2} :=
  (isClopen_ici _).preimage continuous_snd

/-- A criterion for open sets. -/
theorem isOpen_cut (h : ∀ k, IsOpen {p : Plank × ℕ∞ | Φ p.1 (num p.1 k) p.2})
    (hq : ∀ n, Q n → ∃ K : ℤ, ∀ k ≥ K, ∀ x, Φ x k n)
    (hs : S → ∃ (K : ℤ) (N : ℕ), (∀ k ≥ K, ∀ x, ∀ n ≥ (N : ℕ∞), Φ x k n) ∧ ∀ n ≥ N, Q n)
    (hr : R → ∃ K : ℤ, ∀ k ≤ K, ∀ x n, Pres k n → Φ x k n) : IsOpen (cut Φ Q S R) := by
  refine ⟨fun k ↦ ?_, fun n hn ↦ ?_, fun h' ↦ ?_, fun h' ↦ ?_⟩
  · by_cases hR : R
    · have h1 : place k ⁻¹' cut Φ Q S R =
          {p | Φ p.1 (num p.1 k) p.2} ∪ {p : Plank × ℕ∞ | Pres k p.2}ᶜ := by
        ext p
        by_cases hp : Pres k p.2
        · simp only [mem_preimage, place_mem_cut hp, mem_union, mem_ofPred_eq, mem_compl_iff, hp,
            not_true, or_false]
        · simp only [mem_preimage, place_of_not_pres hp, mem_union, mem_ofPred_eq, mem_compl_iff,
            hp, not_false_eq_true, or_true, iff_true]
          exact hR
      rw [h1]
      exact (h k).union (isClopen_pres k).compl.isOpen
    · have h1 : place k ⁻¹' cut Φ Q S R =
          {p | Φ p.1 (num p.1 k) p.2} ∩ {p : Plank × ℕ∞ | Pres k p.2} := by
        ext p
        by_cases hp : Pres k p.2
        · simp only [mem_preimage, place_mem_cut hp, mem_inter_iff, mem_ofPred_eq, hp, and_true]
        · simp only [mem_preimage, place_of_not_pres hp, mem_inter_iff, mem_ofPred_eq, hp,
            and_false, iff_false]
          exact hR
      rw [h1]
      exact (h k).inter (isClopen_pres k).isOpen
  · obtain ⟨K, hK⟩ := hq n hn
    refine ⟨max K 0, fun k hk x ↦ (place_mem_cut ?_).2
      (hK _ ((le_max_left _ _).trans (hk.trans (le_num _ _))) x)⟩
    have h0 : (-k).toNat = 0 := by omega
    simp [Pres, h0]
  · obtain ⟨K, N, hK, hN⟩ := hs h'
    refine ⟨max K 0, N, fun k hk x n hn ↦ (place_mem_cut ?_).2
      (hK _ ((le_max_left _ _).trans (hk.trans (le_num _ _))) x n hn), hN⟩
    have h0 : (-k).toNat = 0 := by omega
    simp [Pres, h0]
  · obtain ⟨K, hK⟩ := hr h'
    refine ⟨K - 1, fun k hk p ↦ ?_⟩
    by_cases hp : Pres k p.2
    · refine (place_mem_cut hp).2 (hK _ ?_ _ _ (hp.mono (le_num _ _)))
      have := num_le p.1 k
      omega
    · rw [place_of_not_pres hp]
      exact h'

/-- The condition that a point does not belong to a plank with a number less than `M`. -/
def Low (M : ℤ) (x : Plank) (k : ℤ) : Prop := M ≤ k ∧ (k = M → x ∉ edge (M - 1))

theorem isOpen_low (M k : ℤ) : IsOpen {p : Plank × ℕ∞ | Low M p.1 (num p.1 k)} := by
  have h : {p : Plank × ℕ∞ | Low M p.1 (num p.1 k)} =
      {p | M ≤ k ∧ (k = M → p.1 ∉ edge (M - 1))} := by
    ext ⟨x, n⟩
    simp only [Low, mem_ofPred_eq]
    by_cases hx : x ∈ edge k
    · rw [num_of_mem hx]
      constructor
      · rintro ⟨h1, h2⟩
        have h3 : M ≠ k + 1 := fun h3 ↦ h2 h3.symm (by rwa [h3, add_sub_cancel_right])
        refine ⟨by omega, ?_⟩
        rintro rfl h4
        exact notMem_edge_succ h4 (by rwa [sub_add_cancel])
      · rintro ⟨h1, -⟩
        exact ⟨by omega, fun h ↦ by omega⟩
    · rw [num_of_notMem hx]
  rw [h]
  by_cases h1 : M ≤ k
  · by_cases h2 : k = M
    · simp only [h2, true_and, forall_const, le_refl]
      exact (isClosed_edge _).isOpen_compl.preimage continuous_fst
    · simp only [h1, h2, true_and, false_imp_iff]
      exact isOpen_univ
  · simp only [h1, false_and]
    exact isOpen_empty

theorem isOpen_lt (M k : ℤ) : IsOpen {p : Plank × ℕ∞ | num p.1 k < M} := by
  by_cases h1 : k + 1 < M
  · convert isOpen_univ
    refine iff_true_intro ((num_le _ _).trans_lt h1)
  by_cases h2 : k < M
  · have h : {p : Plank × ℕ∞ | num p.1 k < M} = Prod.fst ⁻¹' (edge k)ᶜ := by
      ext p
      by_cases hx : p.1 ∈ edge k
      · simp only [mem_ofPred_eq, num_of_mem hx, mem_preimage, mem_compl_iff, hx, not_true,
          iff_false]
        exact h1
      · simp only [mem_ofPred_eq, num_of_notMem hx, mem_preimage, mem_compl_iff, hx,
          not_false_eq_true, iff_true]
        exact h2
    rw [h]
    exact (isClosed_edge _).isOpen_compl.preimage continuous_fst
  · convert isOpen_empty
    refine iff_false_intro fun h ↦ ?_
    have h3 := le_num (Prod.fst ‹_›) k
    omega

/-! ### Clopen sets -/

theorem isClopen_singleton_coe (n : ℕ) : IsClopen ({(n : ℕ∞)} : Set ℕ∞) := by
  refine ⟨isClosed_singleton, ?_⟩
  have h : ({(n : ℕ∞)} : Set ℕ∞) =
      {m : ℕ∞ | (n : ℕ∞) ≤ m} \ {m : ℕ∞ | ((n + 1 : ℕ) : ℕ∞) ≤ m} := by
    ext m
    induction m using ENat.recTopCoe with
    | top => simp
    | coe m =>
      simp only [mem_singleton_iff, Set.mem_sdiff, mem_ofPred_eq, Nat.cast_inj, Nat.cast_le]
      omega
  rw [h]
  exact (isClopen_ici n).isOpen.sdiff (isClopen_ici (n + 1)).isClosed

theorem isClopen_eq (n : ℕ) : IsClopen {p : Plank × ℕ∞ | p.2 = n} :=
  (isClopen_singleton_coe n).preimage continuous_snd

/-- The points of the level `n` and its upper end. -/
def level (n : ℕ) : Set Space := cut (fun _ _ m ↦ m = n) (· = n) False False

theorem isClopen_level (n : ℕ) : IsClopen (level n) := by
  constructor
  · rw [level, ← isOpen_compl_iff, compl_cut]
    refine isOpen_cut (fun _ ↦ (isClopen_eq n).compl.isOpen) (fun m hm ↦ ⟨0, fun _ _ _ h ↦
      hm (Nat.cast_injective h)⟩) (fun _ ↦ ⟨0, n + 1, fun _ _ _ m hm h ↦ ?_, fun m hm h ↦ ?_⟩)
      fun _ ↦ ?_
    · rw [h] at hm
      exact absurd (Nat.cast_le.1 hm) (by omega)
    · omega
    · refine ⟨-n - 1, fun k hk _ m hm h ↦ ?_⟩
      rw [h, Pres, Nat.cast_le] at hm
      omega
  · exact isOpen_cut (fun _ ↦ (isClopen_eq n).isOpen) (fun m hm ↦ ⟨0, fun _ _ _ ↦ by rw [hm]⟩)
      False.elim False.elim

theorem cut_mono {Φ' : Plank → ℤ → ℕ∞ → Prop} {Q' : ℕ → Prop} {S' R' : Prop}
    (h : ∀ x k n, x ∉ edge k → Pres k n → Φ x k n → Φ' x k n) (hq : ∀ n, Q n → Q' n)
    (hs : S → S') (hr : R → R') : cut Φ Q S R ⊆ cut Φ' Q' S' R' := by
  intro z hz
  cases z with
  | pt x k n h' => exact h x k n h'.1 h'.2 hz
  | q n => exact hq n hz
  | s => exact hs hz
  | r => exact hr hz

theorem cut_subset {U : Set Space} (h : ∀ x k n, Pres k n → Φ x k n → place k (x, n) ∈ U)
    (hq : ∀ n, Q n → q n ∈ U) (hs : S → s ∈ U) (hr : R → r ∈ U) : cut Φ Q S R ⊆ U := by
  intro z hz
  cases z with
  | pt x k n h' => exact place_eq_pt h' ▸ h x k n h'.2 hz
  | q n => exact hq n hz
  | s => exact hs hz
  | r => exact hr hz

/-- A point of the corkscrews has arbitrarily small clopen neighbourhoods. -/
theorem exists_isClopen_subset {U : Set Space} (hU : IsOpen U) {x : Plank} {k : ℤ} {n : ℕ∞}
    (h : x ∉ edge k ∧ Pres k n) (hz : pt x k n h ∈ U) :
    ∃ V, IsClopen V ∧ pt x k n h ∈ V ∧ V ⊆ U := by
  let I : Set ℤ := {l | l = k ∨ x ∈ edge (k - 1) ∧ l = k - 1}
  -- the traces of `U` on the planks of the point
  have h1 (l : ℤ) : {p : Plank × ℕ∞ | Pres l p.2 → place l p ∈ U} =
      place l ⁻¹' U ∪ {p : Plank × ℕ∞ | Pres l p.2}ᶜ := by
    ext p
    simp only [mem_ofPred_eq, mem_union, mem_preimage, mem_compl_iff]
    tauto
  have h2 (l : ℤ) : IsOpen {p : Plank × ℕ∞ | Pres l p.2 → place l p ∈ U} := by
    rw [h1]
    exact (hU.preimage (continuous_place l)).union (isClopen_pres l).compl.isOpen
  have h3 (l : ℤ) (hl : l ∈ I) :
      {p : Plank × ℕ∞ | Pres l p.2 → place l p ∈ U} ∈ 𝓝 (x, n) := by
    refine (h2 l).mem_nhds fun hp ↦ ?_
    rcases hl with rfl | ⟨hx, rfl⟩
    · rwa [place_eq_pt h]
    · rw [← place_succ hx hp, sub_add_cancel, place_eq_pt h]
      exact hz
  have h4 : {p : Plank × ℕ∞ | (Pres k p.2 → place k p ∈ U) ∧
      (x ∈ edge (k - 1) → Pres (k - 1) p.2 → place (k - 1) p ∈ U)} ∈ 𝓝 (x, n) := by
    suffices h : {p : Plank × ℕ∞ | x ∈ edge (k - 1) → Pres (k - 1) p.2 → place (k - 1) p ∈ U} ∈
        𝓝 (x, n) by
      filter_upwards [h3 k (Or.inl rfl), h] with p hp hp' using ⟨hp, hp'⟩
    by_cases hx : x ∈ edge (k - 1)
    · exact mem_of_superset (h3 (k - 1) (Or.inr ⟨hx, rfl⟩)) fun p hp _ ↦ hp
    · exact mem_of_superset univ_mem fun p _ hx' ↦ (hx hx').elim
  rw [nhds_prod_eq] at h4
  obtain ⟨B₀, hB₀, N₀, hN₀, hBN⟩ := mem_prod_iff.1 h4
  have : LocallyCompactSpace Plank := inferInstance
  have hbase := isTopologicalBasis_isClopen (X := Plank)
  have h5 : B₀ ∩ (edge k)ᶜ ∩ {y | x ∉ edge (k - 1) → y ∉ edge (k - 1)} ∈ 𝓝 x := by
    refine Filter.inter_mem (Filter.inter_mem hB₀ ((isClosed_edge k).isOpen_compl.mem_nhds h.1)) ?_
    by_cases hx : x ∈ edge (k - 1)
    · exact mem_of_superset univ_mem fun p _ hx' ↦ (hx' hx).elim
    · exact mem_of_superset ((isClosed_edge (k - 1)).isOpen_compl.mem_nhds hx) fun y hy _ ↦ hy
  obtain ⟨B, hB, hxB, hBs⟩ := hbase.mem_nhds_iff.1 h5
  obtain ⟨N, hN, hnN, hNs⟩ : ∃ N : Set ℕ∞, IsClopen N ∧ n ∈ N ∧ N ⊆ N₀ := by
    induction n using ENat.recTopCoe with
    | top =>
      obtain ⟨a, ha, haN⟩ := (nhds_top_basis (α := ℕ∞)).mem_iff.1 hN₀
      lift a to ℕ using ne_top_of_lt ha
      refine ⟨{m : ℕ∞ | ((a + 1 : ℕ) : ℕ∞) ≤ m}, isClopen_ici (a + 1),
        le_top (a := ((a + 1 : ℕ) : ℕ∞)), fun m hm ↦ haN ?_⟩
      exact (ENat.natCast_lt_natCast.2 (Nat.lt_succ_self a)).trans_le hm
    | coe n =>
      refine ⟨_, (isClopen_singleton_coe n), rfl, ?_⟩
      rintro _ rfl
      exact mem_of_mem_nhds hN₀
  -- the trace of the clopen set
  have h6 (l : ℤ) (y : Plank) (hy : y ∈ B) : num y l ∈ I ↔ l ∈ I := by
    have hyk := (hBs hy).1.2
    by_cases hyl : y ∈ edge l
    · rw [num_of_mem hyl]
      have hlk : l ≠ k := fun h ↦ hyk (h ▸ hyl)
      have hlk' : l ≠ k - 2 := fun h ↦ hyk (by
        rw [← sub_add_cancel k 2, edge_add_two, ← h]
        exact hyl)
      constructor
      · rintro (h | ⟨-, h⟩)
        · obtain rfl : l = k - 1 := by omega
          exact Or.inr ⟨by_contra fun h ↦ (hBs hy).2 h hyl, rfl⟩
        · omega
      · rintro (h | ⟨-, h⟩)
        · omega
        · exact Or.inl (by omega)
    · rw [num_of_notMem hyl]
  have h7 (l : ℤ) : IsClopen {p : Plank × ℕ∞ | p.1 ∈ B ∧ p.2 ∈ N ∧ num p.1 l ∈ I} := by
    have h8 : {p : Plank × ℕ∞ | p.1 ∈ B ∧ p.2 ∈ N ∧ num p.1 l ∈ I} =
        {p | (p.1 ∈ B ∧ p.2 ∈ N) ∧ l ∈ I} := by
      ext p
      simp only [mem_ofPred_eq, and_assoc]
      exact and_congr_right fun hy ↦ and_congr_right fun _ ↦ h6 l _ hy
    rw [h8]
    by_cases hl : l ∈ I
    · simp only [hl, and_true]
      exact hB.prod hN
    · simp only [hl, and_false]
      exact isClopen_empty
  refine ⟨cut (fun y l m ↦ y ∈ B ∧ m ∈ N ∧ l ∈ I) (fun _ ↦ False) False False, ⟨?_, ?_⟩,
    ⟨hxB, hnN, Or.inl rfl⟩, ?_⟩
  · rw [← isOpen_compl_iff, compl_cut]
    have h9 (l : ℤ) (hl : l > k ∨ l < k - 1) (y m) : ¬ (y ∈ B ∧ m ∈ N ∧ l ∈ I) := by
      rintro ⟨-, -, h | ⟨-, h⟩⟩ <;> omega
    exact isOpen_cut (fun l ↦ (h7 l).compl.isOpen)
      (fun _ _ ↦ ⟨k + 1, fun l hl _ ↦ h9 l (Or.inl (by omega)) _ _⟩)
      (fun _ ↦ ⟨k + 1, 0, fun l hl _ _ _ ↦ h9 l (Or.inl (by omega)) _ _, fun _ _ ↦ not_false⟩)
      (fun _ ↦ ⟨k - 2, fun l hl _ _ _ ↦ h9 l (Or.inr (by omega)) _ _⟩)
  · exact isOpen_cut (fun l ↦ (h7 l).isOpen) (fun _ ↦ False.elim) False.elim False.elim
  · refine cut_subset ?_ (fun _ ↦ False.elim) False.elim False.elim
    rintro y l m hlm ⟨hy, hm, hl⟩
    have h9 := hBN (Set.mk_mem_prod (hBs hy).1.1 (hNs hm))
    rcases hl with rfl | ⟨hx, rfl⟩
    exacts [And.left h9 hlm, And.right h9 hx hlm]

/-! ### Separation -/

/-- An open neighbourhood of a point contains a closed neighbourhood. -/
theorem exists_isClosed_subset {U : Set Space} (hU : IsOpen U) {z : Space} (hz : z ∈ U) :
    ∃ O C, IsOpen O ∧ IsClosed C ∧ z ∈ O ∧ O ⊆ C ∧ C ⊆ U := by
  cases z with
  | pt x k n h =>
    obtain ⟨V, hV, hzV, hVU⟩ := exists_isClopen_subset hU h hz
    exact ⟨V, V, hV.isOpen, hV.isClosed, hzV, Subset.rfl, hVU⟩
  | q n =>
    obtain ⟨K, hK⟩ := hU.2.1 n hz
    refine ⟨cut (fun x k m ↦ Low (K + 1) x k ∧ m = n) (· = n) False False,
      cut (fun x k m ↦ ¬ (k < K + 1 ∨ m ≠ n)) (fun m ↦ ¬ m ≠ n) (¬ True) (¬ True), ?_, ?_, rfl,
      cut_mono ?_ (fun _ h ↦ not_not.2 h) False.elim False.elim, cut_subset ?_ ?_ ?_ ?_⟩
    · refine isOpen_cut (fun k ↦ (isOpen_low _ k).inter (isClopen_eq n).isOpen) ?_ False.elim
        False.elim
      rintro _ rfl
      exact ⟨K + 2, fun k hk x ↦ ⟨⟨by omega, fun h ↦ by omega⟩, rfl⟩⟩
    · rw [← compl_cut]
      refine IsOpen.isClosed_compl (isOpen_cut (fun k ↦ (isOpen_lt _ k).union
        (isClopen_eq n).compl.isOpen) (fun m hm ↦ ⟨0, fun _ _ _ ↦ Or.inr fun h ↦
          hm (Nat.cast_injective h)⟩) (fun _ ↦ ⟨0, n + 1, fun _ _ _ m hm ↦ Or.inr ?_,
            fun m hm ↦ ?_⟩) (fun _ ↦ ⟨K, fun k hk _ _ _ ↦ Or.inl (by omega)⟩))
      · rintro rfl
        exact absurd (Nat.cast_le.1 hm) (by omega)
      · omega
    · rintro x k m - - ⟨h1, h2⟩ (h3 | h3)
      exacts [absurd h1.1 (not_le.2 h3), h3 h2]
    · intro x k m _ h1
      rw [not_or, not_lt, not_not] at h1
      obtain ⟨h1, rfl⟩ := h1
      exact hK k (by omega) x
    · intro m h1
      rwa [not_not.1 h1]
    · exact fun h ↦ (h trivial).elim
    · exact fun h ↦ (h trivial).elim
  | s =>
    obtain ⟨K, N, hK, hN⟩ := hU.2.2.1 hz
    refine ⟨cut (fun x k m ↦ Low (K + 1) x k ∧ (N : ℕ∞) ≤ m) (N ≤ ·) True False,
      cut (fun x k m ↦ ¬ (k < K + 1 ∨ ¬ (N : ℕ∞) ≤ m)) (fun m ↦ ¬ m < N) (¬ False) (¬ True), ?_,
      ?_, trivial, cut_mono ?_ (fun _ ↦ not_lt.2) (fun _ ↦ not_false) False.elim,
      cut_subset ?_ ?_ (fun _ ↦ hz) fun h ↦ (h trivial).elim⟩
    · refine isOpen_cut (fun k ↦ (isOpen_low _ k).inter
        ((isClopen_ici N).isOpen.preimage continuous_snd)) ?_ (fun _ ↦ ?_) False.elim
      · exact fun n hn ↦ ⟨K + 2, fun k hk x ↦
          ⟨⟨by omega, fun h ↦ by omega⟩, Nat.cast_le.2 hn⟩⟩
      · exact ⟨K + 2, N, fun k hk x n hn ↦ ⟨⟨by omega, fun h ↦ by omega⟩, hn⟩, fun _ h ↦ h⟩
    · rw [← compl_cut]
      exact IsOpen.isClosed_compl (isOpen_cut (fun k ↦ (isOpen_lt _ k).union
        ((isClopen_ici N).compl.isOpen.preimage continuous_snd))
        (fun m hm ↦ ⟨0, fun _ _ _ ↦ Or.inr fun h ↦ not_le.2 hm (Nat.cast_le.1 h)⟩)
        False.elim (fun _ ↦ ⟨K, fun k hk _ _ _ ↦ Or.inl (by omega)⟩))
    · rintro x k m - - ⟨h1, h2⟩ (h3 | h3)
      exacts [absurd h1.1 (not_le.2 h3), h3 h2]
    · intro x k m _ h1
      rw [not_or, not_lt, not_not] at h1
      exact hK k (by omega) x m h1.2
    · exact fun m h1 ↦ hN m (not_lt.1 h1)
  | r =>
    obtain ⟨K, hK⟩ := hU.2.2.2 hz
    refine ⟨cut (fun _ k _ ↦ k < K) (fun _ ↦ False) False True,
      cut (fun x k _ ↦ ¬ Low K x k) (fun _ ↦ ¬ True) (¬ True) (¬ False), ?_, ?_, trivial,
      cut_mono (fun x k m _ _ h1 h2 ↦ absurd h2.1 (not_le.2 h1)) (fun _ ↦ False.elim) False.elim
        (fun _ ↦ not_false),
      cut_subset ?_ (fun _ h ↦ (h trivial).elim) (fun h ↦ (h trivial).elim) fun _ ↦ hz⟩
    · exact isOpen_cut (fun k ↦ isOpen_lt K k) (fun _ ↦ False.elim) False.elim
        fun _ ↦ ⟨K - 1, fun k hk _ _ _ ↦ by omega⟩
    · rw [← compl_cut]
      exact IsOpen.isClosed_compl (isOpen_cut (fun k ↦ isOpen_low K k)
        (fun _ _ ↦ ⟨K + 1, fun k hk x ↦ ⟨by omega, fun h ↦ by omega⟩⟩)
        (fun _ ↦ ⟨K + 1, 0, fun k hk x _ _ ↦ ⟨by omega, fun h ↦ by omega⟩, fun _ _ ↦ trivial⟩)
        False.elim)
    · intro x k m _ h1
      refine hK k (not_lt.1 fun h2 ↦ h1 ⟨h2.le, fun h3 ↦ ?_⟩) _
      omega

instance : RegularSpace Space := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun z W hW ↦ ?_
  obtain ⟨U, hUW, hU, hz⟩ := mem_nhds_iff.1 hW
  obtain ⟨O, C, hO, hC, hzO, hOC, hCU⟩ := exists_isClosed_subset hU hz
  exact ⟨C, mem_of_superset (hO.mem_nhds hzO) hOC, hC, hCU.trans hUW⟩

instance : T1Space Space := by
  refine ⟨fun z ↦ ?_⟩
  have key (Φ : Plank → ℤ → ℕ∞ → Prop) (Q : ℕ → Prop) (S R : Prop)
      (hz : {z} = cut Φ Q S R) (h : IsOpen (cut Φ Q S R)ᶜ) : IsClosed {z} := by
    rw [hz]
    exact isOpen_compl_iff.1 h
  cases z with
  | pt x k n h =>
    refine key (fun y l m ↦ y = x ∧ l = k ∧ m = n) (fun _ ↦ False) False False ?_ ?_
    · ext z
      cases z with
      | pt y l m h' =>
        change pt y l m h' = pt x k n h ↔ y = x ∧ l = k ∧ m = n
        simp
      | q m => exact iff_of_false (by simp) id
      | s => exact iff_of_false (by simp) id
      | r => exact iff_of_false (by simp) id
    · rw [compl_cut]
      refine isOpen_cut (fun l ↦ ?_) (fun _ _ ↦ ⟨k + 1, fun l hl _ h ↦ by omega⟩)
        (fun _ ↦ ⟨k + 1, 0, fun l hl _ _ _ h ↦ by omega, fun _ _ ↦ not_false⟩)
        fun _ ↦ ⟨k - 1, fun l hl _ _ _ h ↦ by omega⟩
      have h1 : {p : Plank × ℕ∞ | p.1 = x ∧ num p.1 l = k ∧ p.2 = n}.Subsingleton := by
        rintro ⟨y, m⟩ ⟨rfl, -, rfl⟩ ⟨y', m'⟩ ⟨h1, -, h2⟩
        exact Prod.ext h1.symm h2.symm
      exact h1.isClosed.isOpen_compl
  | q n =>
    refine key (fun _ _ _ ↦ False) (· = n) False False ?_ ?_
    · ext z
      cases z with
      | pt y l m h' => exact iff_of_false (by simp) id
      | q m =>
        change q m = q n ↔ m = n
        simp
      | s => exact iff_of_false (by simp) id
      | r => exact iff_of_false (by simp) id
    · rw [compl_cut]
      exact isOpen_cut (fun l ↦ by simp) (fun _ _ ↦ ⟨0, fun _ _ _ ↦ not_false⟩)
        (fun _ ↦ ⟨0, n + 1, fun _ _ _ _ _ ↦ not_false, fun m hm h ↦ by omega⟩)
        fun _ ↦ ⟨0, fun _ _ _ _ _ ↦ not_false⟩
  | s =>
    refine key (fun _ _ _ ↦ False) (fun _ ↦ False) True False ?_ ?_
    · ext z
      cases z with
      | pt y l m h' => exact iff_of_false (by simp) id
      | q m => exact iff_of_false (by simp) id
      | s => exact iff_of_true rfl trivial
      | r => exact iff_of_false (by simp) id
    · rw [compl_cut]
      exact isOpen_cut (fun l ↦ by simp) (fun _ _ ↦ ⟨0, fun _ _ _ ↦ not_false⟩)
        (fun h ↦ (h trivial).elim) fun _ ↦ ⟨0, fun _ _ _ _ _ ↦ not_false⟩
  | r =>
    refine key (fun _ _ _ ↦ False) (fun _ ↦ False) False True ?_ ?_
    · ext z
      cases z with
      | pt y l m h' => exact iff_of_false (by simp) id
      | q m => exact iff_of_false (by simp) id
      | s => exact iff_of_false (by simp) id
      | r => exact iff_of_true rfl trivial
    · rw [compl_cut]
      exact isOpen_cut (fun l ↦ by simp) (fun _ _ ↦ ⟨0, fun _ _ _ ↦ not_false⟩)
        (fun _ ↦ ⟨0, 0, fun _ _ _ _ _ ↦ not_false, fun _ _ ↦ not_false⟩)
        fun h ↦ (h trivial).elim

end Space

end TopologyByExample.OpenProblems.Resolved.DowPorter

end
