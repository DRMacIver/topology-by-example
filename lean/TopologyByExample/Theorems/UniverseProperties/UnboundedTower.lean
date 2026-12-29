/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.ClubDominating
public import TopologyByExample.Theorems.UniverseProperties.CompactSeparation
public import TopologyByExample.Theorems.UniverseProperties.TowerIntervals
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.UniverseProperties.MengerProducts

/-!
# Menger products and unbounded towers

Suppose an increasing tower has completely normal tower space and the decreasing sequence of
complements is unbounded on some set of integers. If the continuum is `ℵ₂`, the Menger property
is not productive.

In Cantor space consider the two sets consisting of sequences which are eventually zero,
respectively one, on some member of the decreasing sequence. Menger productivity would give a
small compact cover separating them. For any compact set missing the zero side and any starting
index, compactness bounds how long one must wait for a one on the corresponding tower complement.
Unboundedness gives a later endpoint so that every sequence in the compact set has infinitely
many ones in the tower difference. An analogous test applies to compact sets missing the one
side. Choose disjoint intervals and prescribe zero on the first family and one on the second.
Complete normality would give a sequence passing all these prescriptions up to finite errors,
outside the whole cover.

More generally, if `𝔡 = 𝔠`, productivity would yield a club dominating family of fewer than
`𝔡` maps from `ω₁` to itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample.GammaNSpace

open CardinalCharacteristics CoverGames NSVTowers OrdinalCombinatorics

variable {A : OmegaOne → Set ℕ} {S : Set ℕ}

/-- On `S` all the tower complements are infinite and the functions sending `n` to their
next point at least `n` have no common eventual bound. -/
@[expose] def UnboundedTrace (A : OmegaOne → Set ℕ) (S : Set ℕ) : Prop :=
  (∀ s, (S \ A s).Infinite) ∧
    ∀ f : ℕ → ℕ, ∃ t, ∀ m, ∃ n ≥ m, ∀ k ∈ S, n ≤ k → k ≤ f n → k ∈ A t

private def tail (A : OmegaOne → Set ℕ) (S : Set ℕ) (b : Bool) (p : OmegaOne × ℕ) :
    Set (ℕ → Bool) := {x | ∀ k ≥ p.2, k ∈ S \ A p.1 → x k = b}

private theorem compact_tail (A : OmegaOne → Set ℕ) (S : Set ℕ) (b : Bool) (p : OmegaOne × ℕ) :
    IsCompact (tail A S b p) := by
  apply IsClosed.isCompact
  simp only [tail, ofPred_forall]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply k) continuous_const

private theorem disjoint_tails (hA : IsIncreasingOmega1Tower A) (hS : UnboundedTrace A S) :
    Disjoint (⋃ p, tail A S false p) (⋃ p, tail A S true p) := by
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  obtain ⟨p, hp⟩ := mem_iUnion.mp hx
  obtain ⟨q, hq⟩ := mem_iUnion.mp hy
  let t := max p.1 q.1
  have h := (tower_almostSubset_le hA (le_max_left p.1 q.1)).union
    (tower_almostSubset_le hA (le_max_right p.1 q.1))
  obtain ⟨k, ⟨hk, he⟩, hlt⟩ := ((hS.1 t).sdiff h).exists_gt (max p.2 q.2)
  have hx := hp k ((le_max_left ..).trans hlt.le)
    ⟨hk.1, fun hkp ↦ he (Or.inl ⟨hkp, hk.2⟩)⟩
  have hy := hq k ((le_max_right ..).trans hlt.le)
    ⟨hk.1, fun hkq ↦ he (Or.inr ⟨hkq, hk.2⟩)⟩
  exact Bool.false_ne_true (hx.symm.trans hy)

private theorem compact_test (hS : UnboundedTrace A S) {K : Set (ℕ → Bool)}
    (hK : IsCompact K) {b : Bool} (hb : Disjoint K (⋃ p, tail A S b p)) (s : OmegaOne) :
    ∃ t, ∀ x ∈ K, ∀ m, ∃ k ≥ m, k ∈ A t \ A s ∧ x k ≠ b := by
  let U (n k : ℕ) : Set (ℕ → Bool) := {x | n ≤ k ∧ k ∈ S \ A s ∧ x k ≠ b}
  have ho (n k) : IsOpen (U n k) := by
    have h : U n k = ⋃ (_ : n ≤ k ∧ k ∈ S \ A s),
        (fun x : ℕ → Bool ↦ x k) ⁻¹' {b}ᶜ := by
      ext x
      simp only [U, mem_ofPred_eq, mem_iUnion, mem_preimage, mem_compl_iff, mem_singleton_iff,
        exists_prop, and_assoc, ne_eq]
    rw [h]
    exact isOpen_iUnion fun _ ↦ isClosed_singleton.isOpen_compl.preimage (continuous_apply k)
  have hc (n) : ∀ x ∈ K, ∃ k, x ∈ U n k := by
    intro x hx
    by_contra h
    exact disjoint_left.mp hb hx (mem_iUnion.mpr ⟨(s, n), fun k hkn hk ↦
      by_contra fun hne ↦ h ⟨k, hkn, hk, hne⟩⟩)
  choose f hf using fun n ↦ bound_open_hits hK (U n) (ho n) (hc n)
  obtain ⟨t, ht⟩ := hS.2 f
  refine ⟨t, fun x hx m ↦ ?_⟩
  obtain ⟨n, hmn, hn⟩ := ht m
  obtain ⟨k, hle, hnk, hk, hne⟩ := hf n x hx
  exact ⟨k, hmn.trans hnk, ⟨hn k hk.1 hnk hle, hk.2⟩, hne⟩

private theorem aleph_one_lt_dominating_of_productive (hm : MengerProductive) :
    ℵ₁ < dominatingNumber :=
  lt_of_not_ge fun h ↦ ScaleSets.not_mengerProductive_of_dominatingNumber_le_reapingNumber
    (h.trans aleph_one_le_reapingNumber) hm

/-- For `𝔡 = 𝔠`, Menger productivity and an unbounded trace on a completely normal tower
give a club dominating family of size strictly below `𝔡`. -/
theorem UnboundedTrace.exists_small_clubDominating (hS : UnboundedTrace A S)
    (hA : IsIncreasingOmega1Tower A) [CompletelyNormalSpace (GammaN A)]
    (hm : MengerProductive) (hd : dominatingNumber = 𝔠) :
    ∃ F : Set (OmegaOne → OmegaOne), #F < dominatingNumber ∧ IsClubDominating F := by
  classical
  have hi : #(OmegaOne × ℕ) < dominatingNumber := by
    rw [mk_prod, lift_id, lift_id, OrdinalCardinalities.omegaOne, mk_nat,
      mul_aleph0_eq aleph0_lt_aleph_one.le]
    exact aleph_one_lt_dominating_of_productive hm
  obtain ⟨ι, K, hι, hK, hc⟩ := hm.exists_separating_compacts hd hi
    (compact_tail A S false) (compact_tail A S true) (disjoint_tails hA hS)
  have hex (i) : ∃ b, Disjoint (K i) (⋃ p, tail A S b p) :=
    (hK i).2.elim (fun h ↦ ⟨false, h⟩) (fun h ↦ ⟨true, h⟩)
  choose b hb using hex
  choose f hf using fun i ↦ compact_test hS (hK i).1 (hb i)
  by_contra h
  have hsmall (g : ι → OmegaOne → OmegaOne) : ¬IsClubDominating (range g) :=
    fun hg ↦ h ⟨_, mk_range_le.trans_lt hι, hg⟩
  obtain ⟨s, t, hst⟩ := disjoint_intervals_of_not_clubDominating hsmall f
  obtain ⟨x, hx, hy⟩ := separates_intervals hA s (fun i ↦ f i (s i)) t (fun i ↦ f i (t i)) hst
  let y (k : ℕ) : Bool := decide (k ∈ x)
  obtain ⟨i, hi⟩ := hc y
  cases he : b i with
  | false =>
    obtain ⟨m, hm⟩ := (hx i).bddAbove
    obtain ⟨k, hk, hks, hne⟩ := hf i (s i) y hi (m + 1)
    have hkx : k ∈ x := by
      by_contra hn
      exact hne ((decide_eq_false hn).trans he.symm)
    exact (hm ⟨hks, hkx⟩).not_gt hk
  | true =>
    obtain ⟨m, hm⟩ := (hy i).bddAbove
    obtain ⟨k, hk, hkt, hne⟩ := hf i (t i) y hi (m + 1)
    have hkx : k ∉ x := fun hn ↦ hne ((decide_eq_true hn).trans he.symm)
    exact (hm ⟨hkt, hkx⟩).not_gt hk

/-- When the continuum is `ℵ₂`, a completely normal tower with an unbounded trace refutes
Menger productivity. -/
theorem UnboundedTrace.not_mengerProductive (hS : UnboundedTrace A S)
    (hA : IsIncreasingOmega1Tower A) [CompletelyNormalSpace (GammaN A)]
    (hc : 𝔠 = (ℵ_ 2 : Cardinal.{0})) : ¬MengerProductive := by
  intro hm
  have he : 𝔠 = Order.succ (ℵ₁ : Cardinal.{0}) := by rw [hc, succ_aleph, one_add_one_eq_two]
  have hd : dominatingNumber = 𝔠 := dominatingNumber_le_continuum.antisymm
    (he.trans_le (Order.succ_le_of_lt (aleph_one_lt_dominating_of_productive hm)))
  obtain ⟨F, hF, hf⟩ := hS.exists_small_clubDominating hA hm hd
  exact not_isClubDominating_of_le_aleph_one (Order.lt_succ_iff.mp (hF.trans_eq (hd.trans he))) hf

/-- A completely normal tower whose complements miss arbitrarily prescribed long intervals
infinitely often rules out Menger productivity at continuum `ℵ₂`. -/
theorem not_mengerProductive_of_unbounded_complements (hA : IsIncreasingOmega1Tower A)
    [CompletelyNormalSpace (GammaN A)] (hc : 𝔠 = (ℵ_ 2 : Cardinal.{0}))
    (hu : ∀ f : ℕ → ℕ, ∃ t, ∀ m, ∃ n ≥ m, Icc n (f n) ⊆ A t) : ¬MengerProductive := by
  refine UnboundedTrace.not_mengerProductive (S := univ) ⟨fun s ↦ ?_, fun f ↦ ?_⟩ hA hc
  · exact (hA.2 s _ (Order.lt_succ s)).2.mono (sdiff_subset_sdiff (subset_univ _) Subset.rfl)
  obtain ⟨t, ht⟩ := hu f
  refine ⟨t, fun m ↦ ?_⟩
  obtain ⟨n, hmn, hn⟩ := ht m
  exact ⟨n, hmn, fun _ _ hk hk' ↦ hn ⟨hk, hk'⟩⟩

end TopologyByExample.GammaNSpace
