/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenPairs.Pairs
public import TopologyByExample.Theorems.BanachCK.Pairs
import all TopologyByExample.Forcing.Bridge.CantorTreeCoding
import TopologyByExample.Forcing.Layer011

/-!
# From dense relations on finite strings to a Luzin set on pairs

A closed nowhere dense set in the Cantor square determines a dense set
of pairs of finite strings by taking all basic rectangles missing the set.
Decode the rows of the array in the ambient universe, filling missing bits
with zero. They have the Luzin property on pairs. Applying it to the diagonal
before taking the range shows that the range is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing.CohenPairs

open Set Cardinal CantorTree CohenSymmetry

private abbrev U := (Set.univ : Set ZFSet.{0})
private abbrev I := (Ordinal.omega 1 : Ordinal.{0}).ToType
private abbrev X := ℕ → Bool

private def index (i : I) : ZFSet.{0} := aleph1InUnivOrderIso i

private theorem index_mem (i : I) : index i ∈ aleph1In U := (aleph1InUnivOrderIso i).property

private theorem index_injective : Function.Injective index :=
  Subtype.val_injective.comp aleph1InUnivOrderIso.injective

private theorem countable_indices {C : ZFSet.{0}} (hc : HasInjectionIn U C ZFSet.omega) :
    {i | index i ∈ C}.Countable := by
  have : Countable C := by
    rw [hasInjectionIn_univ_iff, card_omega] at hc
    rw [← Cardinal.mk_le_aleph0_iff, ZFSet.cardinalMk_coe_sort]
    simpa using hc
  have hs : {x | x ∈ C}.Countable := countable_coe_iff.mp this
  exact hs.preimage index_injective

private def row (E : ZFSet.{0}) (i : I) (n : ℕ) : Bool := by
  classical
  exact decide (Bit E (index i) (zfNat n) (zfNat 1))

private theorem row_mem_basic {E s : ZFSet.{0}} {i : I} (hv : Valid ZFSet.omega (aleph1In U) E)
    (hs : s ∈ rndBinSeqs) (hw : Writes ZFSet.omega E (index i) s) :
    row E i ∈ basic s := by
  obtain ⟨k, hk, hf⟩ := mem_finSeqs.mp hs
  intro p hp
  obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hk hn)
  obtain ⟨b, rfl⟩ := (alphabet.mem_iff _).mp hb
  have h := hw _ (zfNat_mem_omega m) _ (zfNat_mem_omega b.toNat) hp
  apply pair_mem_iff.mpr
  apply congrArg alphabet.enc
  cases b
  · have h0 : ¬ Bit E (index i) (zfNat m) (zfNat 1) := fun h' ↦ by
      have he := hv _ (index_mem i) _ (zfNat_mem_omega m) _ (zfNat_mem_omega 0)
        _ (zfNat_mem_omega 1) h h'
      exact Nat.zero_ne_one (zfNat_injective he)
    simp [row, h0]
  · change Bit E (index i) (zfNat m) (zfNat 1) at h
    simp [row, h]

private def rectangles (F : Set (X × X)) : ZFSet.{0} :=
  ZFSet.sep (fun p ↦ ∃ s t, p = ZFSet.pair s t ∧ basic s ×ˢ basic t ⊆ Fᶜ)
    (ZFSet.prod rndBinSeqs rndBinSeqs)

private theorem rectangles_dense {F : Set (X × X)} (hc : IsClosed F) (hf : IsNowhereDense F) :
    DenseRelation rndBinSeqs (rectangles F) := by
  intro s hs t ht
  have ho := (isOpen_basic hs).prod (isOpen_basic ht)
  obtain ⟨⟨x, y⟩, ⟨hx, hy⟩, hxy⟩ :
      ∃ p ∈ basic s ×ˢ basic t, p ∉ F := by
    by_contra! hall
    have hsub : basic s ×ˢ basic t ⊆ interior F :=
      interior_maximal (fun p hp ↦ hall p hp) ho
    rw [hc.isNowhereDense_iff.mp hf] at hsub
    exact ((exists_branch hs).prod (exists_branch ht)).ne_empty (eq_empty_of_subset_empty hsub)
  obtain ⟨m, rfl⟩ := eq_initial hs hx
  obtain ⟨n, rfl⟩ := eq_initial ht hy
  obtain ⟨A, B, ha, hb, hxa, hyb, hab⟩ := isOpen_prod_iff.mp hc.isOpen_compl x y hxy
  obtain ⟨k, hk⟩ := exists_initial ha hxa
  obtain ⟨l, hl⟩ := exists_initial hb hyb
  refine ⟨_, initial_mem x (max m k), _, initial_mem y (max n l), initial_mono x (le_max_left ..),
    initial_mono y (le_max_left ..), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨initial_mem .., initial_mem ..⟩, _, _, rfl, ?_⟩⟩
  rintro ⟨u, v⟩ ⟨hu, hv⟩
  exact hab ⟨hk (fun _ hp ↦ hu (initial_mono x (le_max_right ..) hp)),
    hl (fun _ hp ↦ hv (initial_mono y (le_max_right ..) hp))⟩

private theorem diagonal_nowhere_dense : IsNowhereDense (diagonal X) := by
  apply isClosed_diagonal.isNowhereDense_iff.mpr
  refine eq_empty_iff_forall_notMem.mpr ?_
  rintro ⟨x, y⟩ h
  obtain ⟨A, B, ha, _, hx, hy, hab⟩ := isOpen_prod_iff.mp isOpen_interior x y h
  obtain ⟨n, hn⟩ := exists_initial ha hx
  let z (i : ℕ) := if i = n then !y i else x i
  have hz : z ∈ basic (initial x n) := by
    rw [basic_initial]
    exact PiNat.mem_cylinder_iff.mpr fun i hi ↦ ite_eq_right hi.ne
  have he : z = y := interior_subset (hab (show (z, y) ∈ A ×ˢ B from ⟨hn hz, hy⟩))
  have hbad := congrFun he n
  simp [z] at hbad

/-- In the full universe the array gives an uncountable Luzin set on pairs
of cardinality at most ℵ₁. -/
public theorem exists_luzinOnPairs (h : HypothesisIn (Set.univ : Set ZFSet.{0})) :
    ∃ s : Set (ℕ → Bool), IsLuzinOnPairs s ∧ ¬s.Countable ∧ #s ≤ ℵ₁ := by
  obtain ⟨E, -, hv, hh⟩ := h
  have avoid (F : Set (X × X)) (hc : IsClosed F) (hf : IsNowhereDense F) :
      ∃ D : Set I, D.Countable ∧ ∀ i ∉ D, ∀ j ∉ D, i ≠ j → (row E i, row E j) ∉ F := by
    obtain ⟨C, -, hC, h⟩ := hh _ (mem_univ _) (rectangles_dense hc hf)
    refine ⟨_, countable_indices hC, fun i hi j hj hij ↦ ?_⟩
    obtain ⟨s, hs, t, ht, hst, hw, hw'⟩ := h _ (index_mem i) _ (index_mem j) hi hj
      (fun h ↦ hij (index_injective h))
    obtain ⟨a, b, he, hsub⟩ := (ZFSet.mem_sep.mp hst).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hsub ⟨row_mem_basic hv hs hw, row_mem_basic hv ht hw'⟩
  have hi : #I = ℵ₁ := by rw [mk_toType, Ordinal.card_omega]
  refine ⟨range (row E), ?_, ?_, mk_range_le.trans_eq hi⟩
  · intro F hc hf
    obtain ⟨D, hD, ha⟩ := avoid F hc hf
    refine ⟨_, hD.image (row E), ?_⟩
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij hF
    by_cases h₁ : i ∈ D
    · exact Or.inl ⟨i, h₁, rfl⟩
    by_cases h₂ : j ∈ D
    · exact Or.inr ⟨j, h₂, rfl⟩
    exact (ha i h₁ j h₂ (mt (congrArg _) hij) hF).elim
  · intro hcount
    obtain ⟨D, hD, ha⟩ := avoid _ isClosed_diagonal diagonal_nowhere_dense
    have hd : Dᶜ.Countable := by
      refine countable_of_injective_of_countable_image ?_ (hcount.mono (image_subset_range _ _))
      exact fun i h j k h' ↦ by_contra fun hij ↦ ha i h j k hij h'
    have hu := hD.union hd
    rw [union_compl_self, countable_univ_iff, ← mk_le_aleph0_iff, hi] at hu
    exact aleph0_lt_aleph_one.not_ge hu

/-- If CH also fails then the Luzin set has size strictly below the continuum. -/
public theorem exists_smallLuzinOnPairs (h : HypothesisIn (Set.univ : Set ZFSet.{0}))
    (hn : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) : ExistsSmallLuzinOnPairs := by
  obtain ⟨s, hs, hu, hc⟩ := exists_luzinOnPairs h
  exact ⟨s, hs, hu, hc.trans_lt (lt_of_le_of_ne aleph_one_le_continuum (Ne.symm hn))⟩

end TopologyByExample.Forcing.CohenPairs
