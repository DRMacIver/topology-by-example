/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sequences
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# CH Counterexample to the Scarborough–Stone Problem (`TBE-OP-0011`, `TBE-OP-0742`)

This module formalizes, under the Continuum Hypothesis (`𝔠 = ℵ₁`), the following:

1. `TBE-OP-0011` (`ScarboroughStoneProblem`): it also re-derives the known CH counterexample related
   to `TBE-OP-0011`, which is not credited (see `Escape.lean`). Assuming CH, there
   exists a family `(X_p)_{p ∈ ℕ*}` of zero-dimensional Hausdorff (hence Tychonoff / completely
   regular and Urysohn / `T_{2.5}`) first-countable sequentially compact spaces whose Cartesian
   product `∏_p X_p` is not countably compact.
2. `TBE-OP-0742` (`VaughanScarboroughStoneUrysohnZfc`, A-tier, CH `consistent`): the exact same
   family of Urysohn (`T_{2.5}`) sequentially compact spaces has a non-countably-compact product.

## Construction overview (Rajagopalan–Woods 1977 / Vaughan 1976)

For each free ultrafilter `p` on `ℕ`, we construct by `ω₁`-transfinite recursion a locally compact,
zero-dimensional, first-countable Hausdorff topology on `Pt := ℕ ⊕ OmegaOne` by specifying a
decreasing countable clopen compact neighborhood basis `nbhd α : ℕ → Set Pt` at each `Sum.inr α`:

* At stage `α : OmegaOne`, the countable open initial segment `down α := ℕ ⊕ {β | β < α}` is
  partitioned into pairwise disjoint compact clopen pieces `C_0, C_1, ...` each satisfying
  `Sum.inl ⁻¹' C_k ∉ p`.
* Given the enumerated sequence `s : ℕ → Pt` at stage `α` (where every sequence in `Pt` is
  enumerated cofinally in `OmegaOne` using CH), if `range s ⊆ down α` has no convergent subsequence
  in `down α`, then `s` hits infinitely many distinct pieces `C_{k_r}`. Splitting `{C_{k_r}}` into
  even and odd blocks yields a disjoint union `⋃ r, D_r` whose intersection with `ℕ` is not in `p`
  (since `p` is an ultrafilter), and setting `nbhd α m := {Sum.inr α} ∪ ⋃ r ≥ m, D_r` adds a
  compact clopen neighborhood basis at `Sum.inr α` making a subsequence of `s` converge to
  `Sum.inr α` while keeping `Sum.inl ⁻¹' (nbhd α 0) ∉ p`.
* Every `X_p` is therefore `T₂`, zero-dimensional (hence `CompletelyRegularSpace` and `T25Space`),
  and `SeqCompactSpace`, yet `p` has no limit along `Sum.inl : ℕ → X_p`.
* In `∏_{p ∈ ℕ*} X_p`, any cluster point of the diagonal `n ↦ (fun _ => Sum.inl n)` would yield a
  free ultrafilter `u` converging in every factor `X_p`, contradicting `p = u`.

## References

* M. Rajagopalan and R. G. Woods, *Products of sequentially compact spaces and the V-process*,
  Trans. Amer. Math. Soc. 232 (1977), 245–253.
* J. E. Vaughan, *Products of perfectly normal, sequentially compact spaces*, J. London Math. Soc.
  (2) 14 (1976), 517–520.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryScarboroughStone

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SetTheoreticFlagship
open TopologyByExample.OpenProblems.Opit2Ch18To37

private abbrev W1 : Type := TopologyByExample.OmegaOne
private abbrev Pt : Type := ℕ ⊕ W1

private def down (α : W1) : Set Pt :=
  {x | ∀ γ : W1, x = Sum.inr γ → γ < α}

private def downEq (α : W1) : Set Pt :=
  {x | ∀ γ : W1, x = Sum.inr γ → γ ≤ α}

private theorem down_subset_downEq (α : W1) : down α ⊆ downEq α :=
  fun _ hx γ hγ => (hx γ hγ).le

private theorem downEq_subset_down {β α : W1} (hβα : β < α) : downEq β ⊆ down α :=
  fun _ hx γ hγ => lt_of_le_of_lt (hx γ hγ) hβα

private theorem inl_mem_down (α : W1) (n : ℕ) : Sum.inl n ∈ down α :=
  fun _ h => nomatch h

private theorem inl_mem_downEq (α : W1) (n : ℕ) : Sum.inl n ∈ downEq α :=
  fun _ h => nomatch h

private theorem countable_down (α : W1) : (down α).Countable := by
  have heq : down α = (range Sum.inl) ∪ (Sum.inr '' Iio α) := by
    ext x
    cases x with
    | inl n => simp [down]
    | inr γ => simp [down]
  rw [heq]
  exact (countable_range _).union
    (((TopologyByExample.OmegaOne.countable_Iic α).mono Iio_subset_Iic_self).image _)

private theorem exists_strict_upper_W1 (f : ℕ → W1) : ∃ γ : W1, ∀ n : ℕ, f n < γ := by
  by_contra h
  push Not at h
  have huniv : (univ : Set W1) ⊆ ⋃ n : ℕ, Iic (f n) := fun γ _ => by
    obtain ⟨n, hn⟩ := h γ
    exact mem_iUnion.mpr ⟨n, hn⟩
  have hcnt : (univ : Set W1).Countable :=
    (countable_iUnion fun n => TopologyByExample.OmegaOne.countable_Iic (f n)).mono huniv
  have hle : #W1 ≤ ℵ₀ := by
    rw [← Cardinal.mk_univ]
    exact Cardinal.le_aleph0_iff_set_countable.mpr hcnt
  rw [TopologyByExample.OrdinalCardinalities.omegaOne] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_aleph_one

private theorem exists_down_bound_seq (s : ℕ → Pt) : ∃ γ : W1, range s ⊆ down γ := by
  let base : W1 := TopologyByExample.OmegaOne.mk ⟨0, Ordinal.omega_pos 1⟩
  let g : ℕ → W1 := fun n => match s n with
    | Sum.inl _ => base
    | Sum.inr δ => δ
  obtain ⟨γ, hγ⟩ := exists_strict_upper_W1 g
  refine ⟨γ, ?_⟩
  rintro _ ⟨n, rfl⟩ δ hδ
  have hgn := hγ n
  dsimp only [g] at hgn
  rw [hδ] at hgn
  exact hgn

/-! ### 1. Cofinal enumeration of all sequences `ℕ → Pt` under CH -/

private theorem exists_cofinal_seq_enum_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ enum : W1 → (ℕ → Pt), ∀ (s : ℕ → Pt) (γ : W1), ∃ α : W1, γ ≤ α ∧ enum α = s := by
  classical
  have hPt : #Pt = ℵ₁ := by
    rw [Cardinal.mk_sum, Cardinal.mk_nat, TopologyByExample.OrdinalCardinalities.omegaOne,
      Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.add_eq_right Cardinal.aleph0_lt_aleph_one.le Cardinal.aleph0_lt_aleph_one.le]
  have hSeq : #(ℕ → Pt) ≤ #W1 := by
    simp only [Cardinal.mk_arrow, Cardinal.mk_nat, hPt, Cardinal.lift_id]
    rw [TopologyByExample.OrdinalCardinalities.omegaOne, ← hCH, ← Cardinal.two_power_aleph0,
      ← Cardinal.power_mul, Cardinal.mul_eq_self le_rfl]
  obtain ⟨ι, hιinj⟩ := (Cardinal.le_def (ℕ → Pt) W1).mp hSeq
  have hneSeq : Nonempty (ℕ → Pt) := ⟨fun _ => Sum.inl 0⟩
  let enum₀ : W1 → (ℕ → Pt) := Function.invFun ι
  have henum₀_surj : Surjective enum₀ := Function.invFun_surjective hιinj
  have hprod : #(W1 × W1) = #W1 := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id,
      TopologyByExample.OrdinalCardinalities.omegaOne]
    exact Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le
  obtain ⟨e⟩ := Cardinal.eq.mp hprod
  refine ⟨fun α => enum₀ (e.symm α).1, fun s γ => ?_⟩
  obtain ⟨β₀, rfl⟩ := henum₀_surj s
  let S : Set W1 := range fun δ : W1 => e (β₀, δ)
  have hS_not_sub : ¬ S ⊆ Iic γ := by
    intro hsub
    have hScnt : S.Countable := (TopologyByExample.OmegaOne.countable_Iic γ).mono hsub
    have hSinj : Injective (fun δ : W1 => (⟨e (β₀, δ), ⟨δ, rfl⟩⟩ : S)) := fun a b h => by
      have := e.injective (congrArg Subtype.val h)
      exact congrArg Prod.snd this
    have hle : #W1 ≤ ℵ₀ :=
      (Cardinal.mk_le_of_injective hSinj).trans (Cardinal.le_aleph0_iff_set_countable.mpr hScnt)
    rw [TopologyByExample.OrdinalCardinalities.omegaOne] at hle
    exact not_lt_of_ge hle Cardinal.aleph0_lt_aleph_one
  obtain ⟨α, ⟨δ, rfl⟩, hnotle⟩ := not_subset.mp hS_not_sub
  refine ⟨e (β₀, δ), le_of_lt (lt_of_not_ge hnotle), ?_⟩
  simp

/-! ### 2. Prefix topologies `prefixTop`, `prefixTopLe`, and `globalTop` on `Pt` -/

/-- Topology on `Pt` determined by neighborhood bases `nbhd β` for `β < α`. -/
@[instance_reducible]
private def prefixTop (α : W1) (nbhd : (β : W1) → β < α → ℕ → Set Pt)
    (hanti : ∀ β h m, nbhd β h (m + 1) ⊆ nbhd β h m) : TopologicalSpace Pt where
  IsOpen U := ∀ (β : W1) (h : β < α), Sum.inr β ∈ U → ∃ m : ℕ, nbhd β h m ⊆ U
  isOpen_univ := fun _ _ _ => ⟨0, subset_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ β hβ hmem := by
    obtain ⟨m₁, hm₁⟩ := h₁ β hβ hmem.1
    obtain ⟨m₂, hm₂⟩ := h₂ β hβ hmem.2
    have hmono : ∀ {a b : ℕ}, a ≤ b → nbhd β hβ b ⊆ nbhd β hβ a := fun hab => by
      induction hab with
      | refl => exact Subset.rfl
      | @step k _ ih => exact (hanti β hβ k).trans ih
    exact ⟨max m₁ m₂, subset_inter ((hmono (le_max_left _ _)).trans hm₁)
      ((hmono (le_max_right _ _)).trans hm₂)⟩
  isOpen_sUnion 𝒮 h𝒮 β hβ hmem := by
    obtain ⟨U, hU𝒮, hβU⟩ := hmem
    obtain ⟨m, hm⟩ := h𝒮 U hU𝒮 β hβ hβU
    exact ⟨m, hm.trans (subset_sUnion_of_mem hU𝒮)⟩

/-- Global topology on `Pt` determined by neighborhood bases `nbhd β` for all `β : W1`. -/
@[instance_reducible]
private def globalTop (nbhd : W1 → ℕ → Set Pt)
    (hanti : ∀ β m, nbhd β (m + 1) ⊆ nbhd β m) : TopologicalSpace Pt where
  IsOpen U := ∀ β : W1, Sum.inr β ∈ U → ∃ m : ℕ, nbhd β m ⊆ U
  isOpen_univ := fun _ _ => ⟨0, subset_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ β hmem := by
    obtain ⟨m₁, hm₁⟩ := h₁ β hmem.1
    obtain ⟨m₂, hm₂⟩ := h₂ β hmem.2
    have hmono : ∀ {a b : ℕ}, a ≤ b → nbhd β b ⊆ nbhd β a := fun hab => by
      induction hab with
      | refl => exact Subset.rfl
      | @step k _ ih => exact (hanti β k).trans ih
    exact ⟨max m₁ m₂, subset_inter ((hmono (le_max_left _ _)).trans hm₁)
      ((hmono (le_max_right _ _)).trans hm₂)⟩
  isOpen_sUnion 𝒮 h𝒮 β hmem := by
    obtain ⟨U, hU𝒮, hβU⟩ := hmem
    obtain ⟨m, hm⟩ := h𝒮 U hU𝒮 β hβU
    exact ⟨m, hm.trans (subset_sUnion_of_mem hU𝒮)⟩

/-- Prefix invariants maintained by the `ω₁`-recursion up to (strictly below) stage `α`. -/
private structure GoodPrefix (p : Ultrafilter ℕ) (α : W1)
    (nbhd : (β : W1) → β < α → ℕ → Set Pt) : Prop where
  mem : ∀ β h m, Sum.inr β ∈ nbhd β h m
  anti : ∀ β h m, nbhd β h (m + 1) ⊆ nbhd β h m
  sub_downEq : ∀ β h m, nbhd β h m ⊆ downEq β
  not_mem_p : ∀ β h, Sum.inl ⁻¹' (nbhd β h 0) ∉ p
  open_step : ∀ β hβ m γ hγ, Sum.inr γ ∈ nbhd β hβ m → ∃ k, nbhd γ hγ k ⊆ nbhd β hβ m
  closed_step : ∀ β hβ m γ hγ, Sum.inr γ ∉ nbhd β hβ m → ∃ k, Disjoint (nbhd γ hγ k) (nbhd β hβ m)
  compact_step : ∀ β hβ m, @IsCompact Pt (prefixTop α nbhd anti) (nbhd β hβ m)
  inter_eq : ∀ β h x, (∀ m, x ∈ nbhd β h m) → x = Sum.inr β

/-- Every `prefixTop α` from a `GoodPrefix` is first-countable. -/
private theorem firstCountable_prefixTop {p : Ultrafilter ℕ} {α : W1}
    {nbhd : (β : W1) → β < α → ℕ → Set Pt} (hg : GoodPrefix p α nbhd) :
    @FirstCountableTopology Pt (prefixTop α nbhd hg.anti) := by
  let _ : TopologicalSpace Pt := prefixTop α nbhd hg.anti
  refine ⟨fun x => ?_⟩
  cases x with
  | inl n =>
    have hsing : IsOpen ({(Sum.inl n : Pt)} : Set Pt) := fun _ _ h => nomatch h
    have hnhds : 𝓝 (Sum.inl n : Pt) = pure (Sum.inl n : Pt) := by
      refine le_antisymm ?_ (pure_le_nhds _)
      intro U hU
      exact mem_of_superset (hsing.mem_nhds rfl) (singleton_subset_iff.mpr hU)
    rw [hnhds]
    exact Filter.isCountablyGenerated_pure _
  | inr β =>
    by_cases hβ : β < α
    · have hbasis : (𝓝 (Sum.inr β : Pt)).HasBasis (fun _ : ℕ => True) (nbhd β hβ) := by
        refine ⟨fun U => ?_⟩
        constructor
        · intro hU
          obtain ⟨V, hVU, hVo, hβV⟩ := mem_nhds_iff.mp hU
          obtain ⟨m, hm⟩ := hVo β hβ hβV
          exact ⟨m, trivial, hm.trans hVU⟩
        · rintro ⟨m, -, hmU⟩
          have hopen : IsOpen (nbhd β hβ m) := fun γ hγ hmem => hg.open_step β hβ m γ hγ hmem
          exact mem_of_superset (hopen.mem_nhds (hg.mem β hβ m)) hmU
      exact hbasis.isCountablyGenerated
    · have hsing : IsOpen ({(Sum.inr β : Pt)} : Set Pt) := fun γ hγ h => by
        rw [mem_singleton_iff] at h
        exact (hβ (Sum.inr.inj h ▸ hγ)).elim
      have hnhds : 𝓝 (Sum.inr β : Pt) = pure (Sum.inr β : Pt) := by
        refine le_antisymm ?_ (pure_le_nhds _)
        intro U hU
        exact mem_of_superset (hsing.mem_nhds rfl) (singleton_subset_iff.mpr hU)
      rw [hnhds]
      exact Filter.isCountablyGenerated_pure _

/-! ### 3. Stage extension lemma: adding `Sum.inr α` while preserving all invariants -/

/-- Partition of `down α` into pairwise disjoint compact clopen subsets `C k` with
`Sum.inl ⁻¹' (C k) ∉ p`. -/
private theorem exists_clopen_compact_partition {p : Ultrafilter ℕ}
    (hp_free : ∀ n : ℕ, p ≠ pure n) {α : W1}
    {nbhd : (β : W1) → β < α → ℕ → Set Pt} (hg : GoodPrefix p α nbhd) :
    ∃ C : ℕ → Set Pt,
      (∀ k, C k ⊆ down α) ∧
      (∀ k, IsOpen[prefixTop α nbhd hg.anti] (C k)) ∧
      (∀ k, IsClosed[prefixTop α nbhd hg.anti] (C k)) ∧
      (∀ k, @IsCompact Pt (prefixTop α nbhd hg.anti) (C k)) ∧
      (∀ k, Sum.inl ⁻¹' (C k) ∉ p) ∧
      Pairwise (Disjoint on C) ∧
      ⋃ k : ℕ, C k = down α := by
  classical
  let _ : TopologicalSpace Pt := prefixTop α nbhd hg.anti
  have hcnt : Countable (down α) := (countable_down α).to_subtype
  have hne : Nonempty (down α) := ⟨⟨Sum.inl 0, inl_mem_down α 0⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (down α)
  let K : ℕ → Set Pt := fun k =>
    match (e k).val with
    | Sum.inl n => {Sum.inl n}
    | Sum.inr β => if h : β < α then nbhd β h 0 else ∅
  have hK_mem : ∀ k, (e k).val ∈ K k := by
    intro k
    dsimp only [K]
    cases h : (e k).val with
    | inl n => rfl
    | inr β =>
      dsimp only
      have hβα : β < α := (e k).property β h
      rw [dite_eq_left hβα]
      exact hg.mem β hβα 0
  have hK_sub : ∀ k, K k ⊆ down α := by
    intro k
    dsimp only [K]
    cases h : (e k).val with
    | inl n => exact singleton_subset_iff.mpr (inl_mem_down α n)
    | inr β =>
      dsimp only
      split_ifs with hβα
      · exact (hg.sub_downEq β hβα 0).trans (downEq_subset_down hβα)
      · exact empty_subset _
  have hK_open : ∀ k, IsOpen (K k) := by
    intro k
    dsimp only [K]
    cases h : (e k).val with
    | inl n => exact fun _ _ hmem => nomatch hmem
    | inr β =>
      dsimp only
      split_ifs with hβα
      · exact fun γ hγ hmem => hg.open_step β hβα 0 γ hγ hmem
      · exact isOpen_empty
  have hK_closed : ∀ k, IsClosed (K k) := by
    intro k
    dsimp only [K]
    cases h : (e k).val with
    | inl n =>
      rw [← isOpen_compl_iff]
      intro γ hγ _
      by_contra hall
      push Not at hall
      have hmem_all : ∀ m, Sum.inl n ∈ nbhd γ hγ m := fun m => by
        by_contra hnot
        exact hall m fun x hx hxn => hnot (hxn ▸ hx)
      exact nomatch hg.inter_eq γ hγ (Sum.inl n) hmem_all
    | inr β =>
      dsimp only
      split_ifs with hβα
      · rw [← isOpen_compl_iff]
        intro γ hγ hnot
        obtain ⟨m, hm⟩ := hg.closed_step β hβα 0 γ hγ hnot
        exact ⟨m, fun x hx hmem => Set.disjoint_left.mp hm hx hmem⟩
      · exact isClosed_empty
  have hK_comp : ∀ k, IsCompact (K k) := by
    intro k
    dsimp only [K]
    cases h : (e k).val with
    | inl n => exact isCompact_singleton
    | inr β =>
      dsimp only
      split_ifs with hβα
      · exact hg.compact_step β hβα 0
      · exact isCompact_empty
  have hK_notp : ∀ k, Sum.inl ⁻¹' (K k) ∉ p := by
    intro k
    dsimp only [K]
    cases h : (e k).val with
    | inl n =>
      intro hmem
      have hsing : {n} ∈ p := by
        convert hmem using 1
        ext m; simp
      exact hp_free n (Ultrafilter.eq_of_le (show (p : Filter ℕ) ≤ (pure n : Ultrafilter ℕ) from
        le_pure_iff.mpr hsing))
    | inr β =>
      dsimp only
      split_ifs with hβα
      · exact hg.not_mem_p β hβα
      · exact Ultrafilter.empty_notMem
  let C : ℕ → Set Pt := fun k => K k \ ⋃ i ∈ Finset.range k, K i
  refine ⟨C, fun k => sdiff_subset.trans (hK_sub k), fun k => ?_, fun k => ?_, fun k => ?_,
    fun k hmem => hK_notp k (p.sets_of_superset hmem (preimage_mono sdiff_subset)), ?_, ?_⟩
  · exact (hK_open k).sdiff (isClosed_biUnion_finset fun i _ => hK_closed i)
  · exact (hK_closed k).sdiff (isOpen_biUnion fun i _ => hK_open i)
  · exact (hK_comp k).diff (isOpen_biUnion fun i _ => hK_open i)
  · intro a b hab
    change Disjoint (C a) (C b)
    rw [Set.disjoint_left]
    intro x hxa hxb
    rcases lt_or_gt_of_ne hab with hlt | hgt
    · exact hxb.2 (mem_biUnion (Finset.mem_range.mpr hlt) hxa.1)
    · exact hxa.2 (mem_biUnion (Finset.mem_range.mpr hgt) hxb.1)
  · ext x
    constructor
    · rintro ⟨_, ⟨k, rfl⟩, hxk⟩
      exact hK_sub k hxk.1
    · intro hx
      have hex : ∃ k : ℕ, x ∈ K k := by
        obtain ⟨k, hk⟩ := he ⟨x, hx⟩
        exact ⟨k, by have := hK_mem k; rw [hk] at this; exact this⟩
      let k := Nat.find hex
      refine mem_iUnion.mpr ⟨k, Nat.find_spec hex, ?_⟩
      intro hmem
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hmem
      exact Nat.find_min hex (Finset.mem_range.mp hi) hxi

/-- Given a clopen compact partition `C` of `down α` and a sequence `s : ℕ → Pt` in `down α`
with no convergent subsequence in `down α`, extract pairwise disjoint compact clopen pieces `D r`
and a strictly increasing `φ : ℕ → ℕ` such that `s (φ r) ∈ D r`, each `D r` equals `C (idx r)`
for a strictly increasing `idx : ℕ → ℕ`, and `Sum.inl ⁻¹' (⋃ r, D r) ∉ p`. -/
private theorem exists_disjoint_clopen_subseq_avoiding_p {p : Ultrafilter ℕ} {α : W1}
    (s : ℕ → Pt) {nbhd : (β : W1) → β < α → ℕ → Set Pt} (hg : GoodPrefix p α nbhd)
    (hs_sub : range s ⊆ down α)
    (hs_noconv : ¬ ∃ a ∈ down α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      @Tendsto ℕ Pt (s ∘ φ) atTop (@nhds Pt (prefixTop α nbhd hg.anti) a))
    (C : ℕ → Set Pt) (hCsub : ∀ k, C k ⊆ down α)
    (hCcomp : ∀ k, @IsCompact Pt (prefixTop α nbhd hg.anti) (C k))
    (hCdisj : Pairwise (Disjoint on C)) (hCunion : ⋃ k : ℕ, C k = down α) :
    ∃ (φ idx : ℕ → ℕ), StrictMono φ ∧ StrictMono idx ∧
      (∀ r, s (φ r) ∈ C (idx r)) ∧ Sum.inl ⁻¹' (⋃ r : ℕ, C (idx r)) ∉ p := by
  classical
  let _ : TopologicalSpace Pt := prefixTop α nbhd hg.anti
  have : FirstCountableTopology Pt := firstCountable_prefixTop hg
  have hfin_hit : ∀ k : ℕ, {n : ℕ | s n ∈ C k}.Finite := by
    intro k
    by_contra hinf
    let ψ : ℕ → ℕ := Nat.nth (fun n => s n ∈ C k)
    have hψ_mono : StrictMono ψ := Nat.nth_strictMono hinf
    have hψ_mem : ∀ r, s (ψ r) ∈ C k := fun r => Nat.nth_mem_of_infinite hinf r
    obtain ⟨a, haC, χ, hχ_mono, hχ_conv⟩ := (hCcomp k).isSeqCompact hψ_mem
    exact hs_noconv ⟨a, hCsub k haC, ψ ∘ χ, hψ_mono.comp hχ_mono, hχ_conv⟩
  have hstep_nk : ∀ (N K : ℕ), ∃ n k, N < n ∧ K < k ∧ s n ∈ C k := by
    intro N K
    have hbad : (⋃ k ≤ K, {n : ℕ | s n ∈ C k}).Finite :=
      (finite_le_nat K).biUnion fun k _ => hfin_hit k
    obtain ⟨M, hM⟩ := hbad.bddAbove
    let n := max (N + 1) (M + 1)
    have hn_down : s n ∈ down α := hs_sub ⟨n, rfl⟩
    rw [← hCunion] at hn_down
    obtain ⟨k, hk⟩ := mem_iUnion.mp hn_down
    have hk_gt : K < k := by
      by_contra hle
      have hmem : n ∈ ⋃ j ≤ K, {m : ℕ | s m ∈ C j} :=
        mem_iUnion₂.mpr ⟨k, le_of_not_gt hle, hk⟩
      have := hM hmem
      omega
    exact ⟨n, k, by omega, hk_gt, hk⟩
  let recPair : ℕ → ℕ × ℕ :=
    Nat.rec
      (let h0 := hstep_nk 0 0; (h0.choose, h0.choose_spec.choose))
      (fun _ prev =>
        let h := hstep_nk prev.1 prev.2
        (h.choose, h.choose_spec.choose))
  let idxN (r : ℕ) : ℕ := (recPair r).1
  let idxK (r : ℕ) : ℕ := (recPair r).2
  have hnk_mono : StrictMono idxN ∧ StrictMono idxK := by
    constructor
    · refine strictMono_nat_of_lt_succ fun r => ?_
      exact (hstep_nk (recPair r).1 (recPair r).2).choose_spec.choose_spec.1
    · refine strictMono_nat_of_lt_succ fun r => ?_
      exact (hstep_nk (recPair r).1 (recPair r).2).choose_spec.choose_spec.2.1
  have hnk_mem : ∀ r, s (idxN r) ∈ C (idxK r) := by
    intro r
    cases r with
    | zero => exact (hstep_nk 0 0).choose_spec.choose_spec.2.2
    | succ r => exact (hstep_nk (recPair r).1 (recPair r).2).choose_spec.choose_spec.2.2
  let E : Set Pt := ⋃ r : ℕ, C (idxK (2 * r))
  let O : Set Pt := ⋃ r : ℕ, C (idxK (2 * r + 1))
  have hEO_disj : Disjoint E O := by
    rw [Set.disjoint_left]
    intro x hxE hxO
    obtain ⟨r₁, hr₁⟩ := mem_iUnion.mp hxE
    obtain ⟨r₂, hr₂⟩ := mem_iUnion.mp hxO
    have hne : idxK (2 * r₁) ≠ idxK (2 * r₂ + 1) := by
      intro h
      have heq : 2 * r₁ = 2 * r₂ + 1 := hnk_mono.2.injective h
      omega
    exact Set.disjoint_left.mp (hCdisj hne) hr₁ hr₂
  have hnot_both : ¬ (Sum.inl ⁻¹' E ∈ p ∧ Sum.inl ⁻¹' O ∈ p) := by
    rintro ⟨hEp, hOp⟩
    have hinter : Sum.inl ⁻¹' E ∩ Sum.inl ⁻¹' O ∈ p := p.inter_sets hEp hOp
    have hempty : Sum.inl ⁻¹' E ∩ Sum.inl ⁻¹' O = ∅ := by
      ext n
      simp only [mem_inter_iff, mem_preimage, mem_empty_iff_false, iff_false, not_and]
      exact fun h1 h2 => Set.disjoint_left.mp hEO_disj h1 h2
    rw [hempty] at hinter
    exact Ultrafilter.empty_notMem hinter
  by_cases hEp : Sum.inl ⁻¹' E ∉ p
  · exact ⟨fun r => idxN (2 * r), fun r => idxK (2 * r),
      fun a b h => hnk_mono.1 (show 2 * a < 2 * b by omega),
      fun a b h => hnk_mono.2 (show 2 * a < 2 * b by omega),
      fun r => hnk_mem (2 * r), hEp⟩
  · have hOp : Sum.inl ⁻¹' O ∉ p := fun h => hnot_both ⟨not_not.mp hEp, h⟩
    exact ⟨fun r => idxN (2 * r + 1), fun r => idxK (2 * r + 1),
      fun a b h => hnk_mono.1 (show 2 * a + 1 < 2 * b + 1 by omega),
      fun a b h => hnk_mono.2 (show 2 * a + 1 < 2 * b + 1 by omega),
      fun r => hnk_mem (2 * r + 1), hOp⟩

/-- Non-convergent branch of `exists_stage_extension`: given `s : ℕ → Pt` with `range s ⊆ down α`
and no convergent subsequence in `down α`, extract a disjoint sequence `D r` of compact clopen
pieces avoiding `p` and define `W m := {Sum.inr α} ∪ ⋃ r ≥ m, D r`. -/
private theorem exists_stage_extension_noconv {p : Ultrafilter ℕ}
    (hp_free : ∀ n : ℕ, p ≠ pure n) {α : W1}
    (s : ℕ → Pt) {nbhd : (β : W1) → β < α → ℕ → Set Pt} (hg : GoodPrefix p α nbhd)
    (hs_sub : range s ⊆ down α)
    (hs_noconv : ¬ ∃ a ∈ down α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      @Tendsto ℕ Pt (s ∘ φ) atTop (@nhds Pt (prefixTop α nbhd hg.anti) a)) :
    ∃ W : ℕ → Set Pt,
      (∀ m, Sum.inr α ∈ W m) ∧
      (∀ m, W (m + 1) ⊆ W m) ∧
      (∀ m, W m ⊆ downEq α) ∧
      Sum.inl ⁻¹' (W 0) ∉ p ∧
      (∀ m γ (hγ : γ < α), Sum.inr γ ∈ W m → ∃ k, nbhd γ hγ k ⊆ W m) ∧
      (∀ m γ (hγ : γ < α), Sum.inr γ ∉ W m → ∃ k, Disjoint (nbhd γ hγ k) (W m)) ∧
      (∀ β (hβ : β < α) m, ∃ M, Disjoint (W M) (nbhd β hβ m)) ∧
      (∀ x, (∀ m, x ∈ W m) → x = Sum.inr α) ∧
      (∀ m (𝒰 : Set (Set Pt)),
        (∀ U ∈ 𝒰, (∀ β (hβ : β < α), Sum.inr β ∈ U → ∃ k, nbhd β hβ k ⊆ U) ∧
          (Sum.inr α ∈ U → ∃ k, W k ⊆ U)) →
        W m ⊆ ⋃₀ 𝒰 → ∃ ℱ : Finset (Set Pt), (↑ℱ : Set (Set Pt)) ⊆ 𝒰 ∧ W m ⊆ ⋃ U ∈ ℱ, U) ∧
      (range s ⊆ down α →
        ∃ a ∈ downEq α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
          ∀ U : Set Pt, (∀ β (hβ : β < α), Sum.inr β ∈ U → ∃ k, nbhd β hβ k ⊆ U) →
            (Sum.inr α ∈ U → ∃ k, W k ⊆ U) → a ∈ U → ∃ N, ∀ r ≥ N, s (φ r) ∈ U) := by
  classical
  let _ : TopologicalSpace Pt := prefixTop α nbhd hg.anti
  obtain ⟨C, hCsub, hCopen, -, hCcomp, -, hCdisj, hCunion⟩ :=
    exists_clopen_compact_partition hp_free hg
  obtain ⟨φ, idx, hφ_mono, hidx_mono, hφ_mem, hD_notp⟩ :=
    exists_disjoint_clopen_subseq_avoiding_p s hg hs_sub hs_noconv C hCsub hCcomp hCdisj hCunion
  let D (r : ℕ) : Set Pt := C (idx r)
  have hD_disj : Pairwise (Disjoint on D) := fun r₁ r₂ hne =>
    hCdisj (fun h => hne (hidx_mono.injective h))
  let W (m : ℕ) : Set Pt := {Sum.inr α} ∪ ⋃ r ≥ m, D r
  have hW_tail_open : ∀ m, IsOpen (⋃ r ≥ m, D r) := fun m =>
    isOpen_iUnion fun r => isOpen_iUnion fun _ => hCopen (idx r)
  have hW_tail_compl_open : ∀ m, IsOpen (down α \ ⋃ r ≥ m, D r) := by
    intro m
    have heq : down α \ ⋃ r ≥ m, D r =
        ⋃ k ∈ {k : ℕ | ∀ r ≥ m, k ≠ idx r}, C k := by
      ext x
      constructor
      · rintro ⟨hxdown, hxnot⟩
        rw [← hCunion] at hxdown
        obtain ⟨k, hxk⟩ := mem_iUnion.mp hxdown
        refine mem_iUnion₂.mpr ⟨k, fun r hrm heqk => ?_, hxk⟩
        exact hxnot (mem_iUnion₂.mpr ⟨r, hrm, show x ∈ C (idx r) from heqk ▸ hxk⟩)
      · rintro hx
        obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hx
        refine ⟨hCsub k hxk, fun hmem => ?_⟩
        obtain ⟨r, hrm, hxr⟩ := mem_iUnion₂.mp hmem
        exact Set.disjoint_left.mp (hCdisj (hk r hrm)) hxk hxr
    rw [heq]
    exact isOpen_biUnion fun k _ => hCopen k
  refine ⟨W, fun m => Or.inl rfl, fun m x hx => ?_, fun m x hx => ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rcases hx with rfl | hx
    · exact Or.inl rfl
    · obtain ⟨r, hr, hxr⟩ := mem_iUnion₂.mp hx
      exact Or.inr (mem_iUnion₂.mpr ⟨r, by omega, hxr⟩)
  · rcases hx with rfl | hx
    · intro γ hγ; exact (Sum.inr.inj hγ).symm.le
    · obtain ⟨r, -, hxr⟩ := mem_iUnion₂.mp hx
      exact down_subset_downEq α (hCsub _ hxr)
  · have heq : Sum.inl ⁻¹' (W 0) = Sum.inl ⁻¹' (⋃ r : ℕ, D r) := by
      ext n; simp [W]
    rw [heq]; exact hD_notp
  · intro m γ hγ hmem
    have htail : Sum.inr γ ∈ ⋃ r ≥ m, D r := by
      rcases hmem with heq | htail
      · exact (ne_of_lt hγ (Sum.inr.inj heq)).elim
      · exact htail
    obtain ⟨k, hk⟩ := hW_tail_open m γ hγ htail
    exact ⟨k, hk.trans subset_union_right⟩
  · intro m γ hγ hnot
    have hcompl : Sum.inr γ ∈ down α \ ⋃ r ≥ m, D r :=
      ⟨fun _ h => (Sum.inr.inj h) ▸ hγ, fun h => hnot (Or.inr h)⟩
    obtain ⟨k, hk⟩ := hW_tail_compl_open m γ hγ hcompl
    refine ⟨k, Set.disjoint_left.mpr fun x hxk hxW => ?_⟩
    rcases hxW with rfl | hxtail
    · exact not_lt_of_ge (hg.sub_downEq γ hγ k hxk α rfl) hγ
    · exact (hk hxk).2 hxtail
  · intro β hβ m
    have hsubC : nbhd β hβ m ⊆ ⋃ k : ℕ, C k := by
      rw [hCunion]
      exact (hg.sub_downEq β hβ m).trans (downEq_subset_down hβ)
    obtain ⟨F, hF⟩ := (hg.compact_step β hβ m).elim_finite_subcover C hCopen hsubC
    let M : ℕ := if h : F.Nonempty then F.max' h + 1 else 0
    refine ⟨M, Set.disjoint_left.mpr fun x hxW hxnb => ?_⟩
    rcases hxW with rfl | hxtail
    · have hle : α ≤ β := hg.sub_downEq β hβ m hxnb α rfl
      exact not_lt_of_ge hle hβ
    · obtain ⟨r, hrM, hxr⟩ := mem_iUnion₂.mp hxtail
      obtain ⟨k, hkF, hxk⟩ := mem_iUnion₂.mp (hF hxnb)
      have hk_lt : k < idx r := by
        have hne : F.Nonempty := ⟨k, hkF⟩
        have h1 : k ≤ F.max' hne := Finset.le_max' F k hkF
        have h2 : M = F.max' hne + 1 := by dsimp only [M]; rw [dite_eq_left hne]
        have h3 : r ≤ idx r := hidx_mono.id_le r
        omega
      exact Set.disjoint_left.mp (hCdisj (ne_of_lt hk_lt)) hxk hxr
  · intro x hall
    by_contra hne
    have h0 : x ∈ ⋃ r ≥ 0, D r := (hall 0).resolve_left hne
    obtain ⟨r₀, -, hxr₀⟩ := mem_iUnion₂.mp h0
    have h1 : x ∈ ⋃ r ≥ r₀ + 1, D r := (hall (r₀ + 1)).resolve_left hne
    obtain ⟨r₁, hr₁, hxr₁⟩ := mem_iUnion₂.mp h1
    exact Set.disjoint_left.mp (hD_disj (by omega)) hxr₀ hxr₁
  · intro m 𝒰 h𝒰open h𝒰cov
    obtain ⟨U₀, hU₀𝒰, hαU₀⟩ := h𝒰cov (Or.inl rfl)
    obtain ⟨M₀, hM₀⟩ := (h𝒰open U₀ hU₀𝒰).2 hαU₀
    let M := max m M₀
    have hM_sub : W M ⊆ U₀ := fun x hx => by
      apply hM₀
      rcases hx with rfl | hxtail
      · exact Or.inl rfl
      · obtain ⟨r, hr, hxr⟩ := mem_iUnion₂.mp hxtail
        exact Or.inr (mem_iUnion₂.mpr ⟨r, le_trans (le_max_right _ _) hr, hxr⟩)
    have hfin_cov : ∀ r ∈ Finset.Ico m M, ∃ ℱ : Finset (Set Pt),
        (↑ℱ : Set (Set Pt)) ⊆ 𝒰 ∧ D r ⊆ ⋃ U ∈ ℱ, U := by
      intro r hr
      have hDr_sub : D r ⊆ ⋃ U : 𝒰, U.val := fun x hx => by
        obtain ⟨U, hU𝒰, hxU⟩ := h𝒰cov (Or.inr (mem_iUnion₂.mpr ⟨r, (Finset.mem_Ico.mp hr).1, hx⟩))
        exact mem_iUnion.mpr ⟨⟨U, hU𝒰⟩, hxU⟩
      obtain ⟨ℱ₀, hℱ₀⟩ := (hCcomp (idx r)).elim_finite_subcover
        (fun U : 𝒰 => U.val) (fun U => (h𝒰open U.val U.property).1) hDr_sub
      refine ⟨ℱ₀.image Subtype.val, ?_, fun x hx => ?_⟩
      · rintro _ hU
        obtain ⟨U, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hU)
        exact U.property
      · obtain ⟨U, hUℱ, hxU⟩ := mem_iUnion₂.mp (hℱ₀ hx)
        exact mem_iUnion₂.mpr ⟨U.val, Finset.mem_image.mpr ⟨U, hUℱ, rfl⟩, hxU⟩
    choose Fsub hFsub_sub hFsub_cov using hfin_cov
    let ℱ : Finset (Set Pt) :=
      insert U₀ ((Finset.Ico m M).attach.biUnion fun r => Fsub r.val r.property)
    refine ⟨ℱ, ?_, fun x hx => ?_⟩
    · intro U hU
      rcases Finset.mem_insert.mp (Finset.mem_coe.mp hU) with rfl | hmem
      · exact hU₀𝒰
      · obtain ⟨r, -, hUr⟩ := Finset.mem_biUnion.mp hmem
        exact hFsub_sub r.val r.property hUr
    · rcases hx with rfl | hxtail
      · exact mem_iUnion₂.mpr ⟨U₀, Finset.mem_insert_self _ _, hM_sub (Or.inl rfl)⟩
      · obtain ⟨r, hrm, hxr⟩ := mem_iUnion₂.mp hxtail
        by_cases hrM : r < M
        · have hrIco : r ∈ Finset.Ico m M := Finset.mem_Ico.mpr ⟨hrm, hrM⟩
          obtain ⟨U, hUF, hxU⟩ := mem_iUnion₂.mp (hFsub_cov r hrIco hxr)
          refine mem_iUnion₂.mpr ⟨U, Finset.mem_insert_of_mem ?_, hxU⟩
          exact Finset.mem_biUnion.mpr ⟨⟨r, hrIco⟩, Finset.mem_attach _ _, hUF⟩
        · refine mem_iUnion₂.mpr ⟨U₀, Finset.mem_insert_self _ _, hM_sub ?_⟩
          exact Or.inr (mem_iUnion₂.mpr ⟨r, le_of_not_gt hrM, hxr⟩)
  · intro _
    refine ⟨Sum.inr α, fun γ hγ => (Sum.inr.inj hγ).symm.le, φ, hφ_mono,
      fun U _ hUα hαU => ?_⟩
    obtain ⟨M, hM⟩ := hUα hαU
    refine ⟨M, fun r hr => hM (Or.inr (mem_iUnion₂.mpr ⟨r, hr, hφ_mem r⟩))⟩

/-- Extend a `GoodPrefix` at `α` by a neighborhood basis `W : ℕ → Set Pt` for `Sum.inr α`,
handling an enumerated sequence `s : ℕ → Pt` whenever `range s ⊆ down α`. -/
private theorem exists_stage_extension {p : Ultrafilter ℕ}
    (hp_free : ∀ n : ℕ, p ≠ pure n) {α : W1}
    (s : ℕ → Pt) {nbhd : (β : W1) → β < α → ℕ → Set Pt} (hg : GoodPrefix p α nbhd) :
    ∃ W : ℕ → Set Pt,
      (∀ m, Sum.inr α ∈ W m) ∧
      (∀ m, W (m + 1) ⊆ W m) ∧
      (∀ m, W m ⊆ downEq α) ∧
      Sum.inl ⁻¹' (W 0) ∉ p ∧
      (∀ m γ (hγ : γ < α), Sum.inr γ ∈ W m → ∃ k, nbhd γ hγ k ⊆ W m) ∧
      (∀ m γ (hγ : γ < α), Sum.inr γ ∉ W m → ∃ k, Disjoint (nbhd γ hγ k) (W m)) ∧
      (∀ β (hβ : β < α) m, ∃ M, Disjoint (W M) (nbhd β hβ m)) ∧
      (∀ x, (∀ m, x ∈ W m) → x = Sum.inr α) ∧
      (∀ m (𝒰 : Set (Set Pt)),
        (∀ U ∈ 𝒰, (∀ β (hβ : β < α), Sum.inr β ∈ U → ∃ k, nbhd β hβ k ⊆ U) ∧
          (Sum.inr α ∈ U → ∃ k, W k ⊆ U)) →
        W m ⊆ ⋃₀ 𝒰 → ∃ ℱ : Finset (Set Pt), (↑ℱ : Set (Set Pt)) ⊆ 𝒰 ∧ W m ⊆ ⋃ U ∈ ℱ, U) ∧
      (range s ⊆ down α →
        ∃ a ∈ downEq α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
          ∀ U : Set Pt, (∀ β (hβ : β < α), Sum.inr β ∈ U → ∃ k, nbhd β hβ k ⊆ U) →
            (Sum.inr α ∈ U → ∃ k, W k ⊆ U) → a ∈ U → ∃ N, ∀ r ≥ N, s (φ r) ∈ U) := by
  classical
  let _ : TopologicalSpace Pt := prefixTop α nbhd hg.anti
  by_cases hcase : range s ⊆ down α ∧
      ¬ ∃ a ∈ down α, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (s ∘ φ) atTop (𝓝 a)
  · exact exists_stage_extension_noconv hp_free s hg hcase.1 hcase.2
  · -- Isolated-point fallback: either `range s ⊄ down α` or `s` already has a convergent subseq.
    let W (_ : ℕ) : Set Pt := {Sum.inr α}
    refine ⟨W, fun _ => rfl, fun _ => Subset.rfl,
      fun _ x hx => by
        rw [mem_singleton_iff] at hx; subst hx; exact fun _ h => (Sum.inr.inj h).symm.le,
      by have : Sum.inl ⁻¹' (W 0) = ∅ := by ext n; simp [W]
         rw [this]; exact Ultrafilter.empty_notMem,
      fun _ γ hγ hmem => (ne_of_lt hγ (Sum.inr.inj (mem_singleton_iff.mp hmem))).elim,
      fun _ γ hγ _ => ⟨0, Set.disjoint_left.mpr fun x hx hxa => by
        rw [mem_singleton_iff] at hxa; subst hxa
        exact not_lt_of_ge (hg.sub_downEq γ hγ 0 hx α rfl) hγ⟩,
      fun β hβ m => ⟨0, Set.disjoint_left.mpr fun x hxa hxnb => by
        rw [mem_singleton_iff] at hxa; subst hxa
        exact not_lt_of_ge (hg.sub_downEq β hβ m hxnb α rfl) hβ⟩,
      fun _ h => mem_singleton_iff.mp (h 0),
      fun _ 𝒰 _ hcov => by
        obtain ⟨U, hU𝒰, hαU⟩ := hcov rfl
        exact ⟨{U}, by simpa using hU𝒰, by simpa [W] using hαU⟩,
      fun hs_sub => by
        have hconv : ∃ a ∈ down α, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (s ∘ φ) atTop (𝓝 a) := by
          by_contra hno; exact hcase ⟨hs_sub, hno⟩
        obtain ⟨a, ha, φ, hφ, hconv⟩ := hconv
        refine ⟨a, down_subset_downEq α ha, φ, hφ, fun U hUopen _ haU => ?_⟩
        have hU_nhds : U ∈ 𝓝 a := IsOpen.mem_nhds hUopen haU
        exact Filter.eventually_atTop.mp (hconv hU_nhds)⟩

/-! ### 4. Transfinite recursion on `W1` building the space `X_p` -/

/-- Transfinite recursion state up to `α` (using `WellFounded.fix` on `W1`). -/
private def buildNbhd (p : Ultrafilter ℕ) (hp_free : ∀ n : ℕ, p ≠ pure n)
    (enum : W1 → (ℕ → Pt)) : W1 → ℕ → Set Pt :=
  open scoped Classical in
  WellFounded.fix wellFounded_lt fun α prev =>
    if hg : GoodPrefix p α prev then
      (exists_stage_extension hp_free (enum α) hg).choose
    else fun _ => {Sum.inr α}

/-- All invariants hold globally for `buildNbhd p hp_free enum`. -/
private theorem buildNbhd_good (p : Ultrafilter ℕ) (hp_free : ∀ n : ℕ, p ≠ pure n)
    (enum : W1 → (ℕ → Pt)) :
    let nbhd := buildNbhd p hp_free enum
    ∃ hanti : ∀ α m, nbhd α (m + 1) ⊆ nbhd α m,
      (∀ α m, Sum.inr α ∈ nbhd α m) ∧
      (∀ α m, nbhd α m ⊆ downEq α) ∧
      (∀ α, Sum.inl ⁻¹' (nbhd α 0) ∉ p) ∧
      (∀ α m γ, Sum.inr γ ∈ nbhd α m → ∃ k, nbhd γ k ⊆ nbhd α m) ∧
      (∀ α m γ, Sum.inr γ ∉ nbhd α m → ∃ k, Disjoint (nbhd γ k) (nbhd α m)) ∧
      (∀ α x, (∀ m, x ∈ nbhd α m) → x = Sum.inr α) ∧
      (∀ α, range (enum α) ⊆ down α →
        ∃ a ∈ downEq α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
          @Tendsto ℕ Pt (enum α ∘ φ) atTop (@nhds Pt (globalTop nbhd hanti) a)) := by
  classical
  let nbhd := buildNbhd p hp_free enum
  have hfix : ∀ α, nbhd α =
      if hg : GoodPrefix p α (fun β _ => nbhd β) then
        (exists_stage_extension hp_free (enum α) hg).choose
      else fun _ => {Sum.inr α} := fun α =>
    WellFounded.fix_eq wellFounded_lt _ α
  -- Prove by well-founded induction that `GoodPrefix p α` and `compact_le` hold for every `α`.
  have hind : ∀ α : W1,
      GoodPrefix p α (fun β _ => nbhd β) ∧
      (∀ m, Sum.inr α ∈ nbhd α m) ∧
      (∀ m, nbhd α (m + 1) ⊆ nbhd α m) ∧
      (∀ m, nbhd α m ⊆ downEq α) ∧
      Sum.inl ⁻¹' (nbhd α 0) ∉ p ∧
      (∀ m γ, γ < α → Sum.inr γ ∈ nbhd α m → ∃ k, nbhd γ k ⊆ nbhd α m) ∧
      (∀ m γ, γ < α → Sum.inr γ ∉ nbhd α m → ∃ k, Disjoint (nbhd γ k) (nbhd α m)) ∧
      (∀ β, β < α → ∀ m, ∃ M, Disjoint (nbhd α M) (nbhd β m)) ∧
      (∀ x, (∀ m, x ∈ nbhd α m) → x = Sum.inr α) ∧
      (∀ m (𝒰 : Set (Set Pt)),
        (∀ U ∈ 𝒰, (∀ β, β < α → Sum.inr β ∈ U → ∃ k, nbhd β k ⊆ U) ∧
          (Sum.inr α ∈ U → ∃ k, nbhd α k ⊆ U)) →
        nbhd α m ⊆ ⋃₀ 𝒰 → ∃ ℱ : Finset (Set Pt), (↑ℱ : Set (Set Pt)) ⊆ 𝒰 ∧
          nbhd α m ⊆ ⋃ U ∈ ℱ, U) ∧
      (range (enum α) ⊆ down α →
        ∃ a ∈ downEq α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
          ∀ U : Set Pt, (∀ β, β < α → Sum.inr β ∈ U → ∃ k, nbhd β k ⊆ U) →
            (Sum.inr α ∈ U → ∃ k, nbhd α k ⊆ U) → a ∈ U → ∃ N, ∀ r ≥ N, enum α (φ r) ∈ U) := by
    intro α
    refine WellFounded.induction
      (C := fun α =>
        GoodPrefix p α (fun β _ => nbhd β) ∧
        (∀ m, Sum.inr α ∈ nbhd α m) ∧
        (∀ m, nbhd α (m + 1) ⊆ nbhd α m) ∧
        (∀ m, nbhd α m ⊆ downEq α) ∧
        Sum.inl ⁻¹' (nbhd α 0) ∉ p ∧
        (∀ m γ, γ < α → Sum.inr γ ∈ nbhd α m → ∃ k, nbhd γ k ⊆ nbhd α m) ∧
        (∀ m γ, γ < α → Sum.inr γ ∉ nbhd α m → ∃ k, Disjoint (nbhd γ k) (nbhd α m)) ∧
        (∀ β, β < α → ∀ m, ∃ M, Disjoint (nbhd α M) (nbhd β m)) ∧
        (∀ x, (∀ m, x ∈ nbhd α m) → x = Sum.inr α) ∧
        (∀ m (𝒰 : Set (Set Pt)),
          (∀ U ∈ 𝒰, (∀ β, β < α → Sum.inr β ∈ U → ∃ k, nbhd β k ⊆ U) ∧
            (Sum.inr α ∈ U → ∃ k, nbhd α k ⊆ U)) →
          nbhd α m ⊆ ⋃₀ 𝒰 → ∃ ℱ : Finset (Set Pt), (↑ℱ : Set (Set Pt)) ⊆ 𝒰 ∧
            nbhd α m ⊆ ⋃ U ∈ ℱ, U) ∧
        (range (enum α) ⊆ down α →
          ∃ a ∈ downEq α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
            ∀ U : Set Pt, (∀ β, β < α → Sum.inr β ∈ U → ∃ k, nbhd β k ⊆ U) →
              (Sum.inr α ∈ U → ∃ k, nbhd α k ⊆ U) → a ∈ U → ∃ N, ∀ r ≥ N, enum α (φ r) ∈ U))
      wellFounded_lt α fun α ih => ?_
    have hgp : GoodPrefix p α (fun β _ => nbhd β) := by
      refine ⟨fun β hβ => (ih β hβ).2.1,
        fun β hβ => (ih β hβ).2.2.1,
        fun β hβ => (ih β hβ).2.2.2.1,
        fun β hβ => (ih β hβ).2.2.2.2.1,
        fun β hβ m γ hγ hmem => ?_,
        fun β hβ m γ hγ hnot => ?_,
        fun β hβ m => ?_,
        fun β hβ => (ih β hβ).2.2.2.2.2.2.2.2.1⟩
      · rcases lt_trichotomy γ β with hlt | rfl | hgt
        · exact (ih β hβ).2.2.2.2.2.1 m γ hlt hmem
        · exact ⟨m, Subset.rfl⟩
        · exfalso
          exact not_lt_of_ge ((ih β hβ).2.2.2.1 m hmem γ rfl) hgt
      · rcases lt_trichotomy γ β with hlt | rfl | hgt
        · exact (ih β hβ).2.2.2.2.2.2.1 m γ hlt hnot
        · exact (hnot ((ih γ hγ).2.1 m)).elim
        · exact (ih γ hγ).2.2.2.2.2.2.2.1 β hgt m
      · rw [@isCompact_iff_finite_subcover Pt
          (prefixTop α (fun β _ => nbhd β) (fun β hβ => (ih β hβ).2.2.1))]
        intro ι U hUopen hUcov
        have hspec := (ih β hβ).2.2.2.2.2.2.2.2.2.1 m (range U)
        have hopen' : ∀ V ∈ range U,
            (∀ δ, δ < β → Sum.inr δ ∈ V → ∃ k, nbhd δ k ⊆ V) ∧
            (Sum.inr β ∈ V → ∃ k, nbhd β k ⊆ V) := by
          rintro _ ⟨i, rfl⟩
          exact ⟨fun δ hδ hmem => hUopen i δ (hδ.trans hβ) hmem,
            fun hmem => hUopen i β hβ hmem⟩
        obtain ⟨ℱ, hℱsub, hℱcov⟩ := hspec hopen' (by rwa [sUnion_range])
        have hchoose : ∀ V ∈ ℱ, ∃ i : ι, U i = V := fun V hV => hℱsub hV
        choose idx hidx using hchoose
        refine ⟨ℱ.attach.image fun V => idx V.val V.property, fun x hx => ?_⟩
        obtain ⟨V, hVℱ, hxV⟩ := mem_iUnion₂.mp (hℱcov hx)
        refine mem_iUnion₂.mpr
          ⟨idx V hVℱ, Finset.mem_image.mpr ⟨⟨V, hVℱ⟩, Finset.mem_attach _ _, rfl⟩, ?_⟩
        rw [hidx V hVℱ]; exact hxV
    have hstep := (exists_stage_extension hp_free (enum α) hgp).choose_spec
    have heq : nbhd α = (exists_stage_extension hp_free (enum α) hgp).choose := by
      rw [hfix α, dite_eq_left hgp]
    rw [← heq] at hstep
    exact ⟨hgp, hstep.1, hstep.2.1, hstep.2.2.1, hstep.2.2.2.1,
      fun m γ hγ => hstep.2.2.2.2.1 m γ hγ,
      fun m γ hγ => hstep.2.2.2.2.2.1 m γ hγ,
      fun β hβ => hstep.2.2.2.2.2.2.1 β hβ,
      hstep.2.2.2.2.2.2.2.1,
      fun m 𝒰 h𝒰 hcov => hstep.2.2.2.2.2.2.2.2.1 m 𝒰 (fun U hU =>
        ⟨fun β hβ => (h𝒰 U hU).1 β hβ, (h𝒰 U hU).2⟩) hcov,
      fun hs => hstep.2.2.2.2.2.2.2.2.2 hs⟩
  have hanti : ∀ α m, nbhd α (m + 1) ⊆ nbhd α m := fun α => (hind α).2.2.1
  refine ⟨hanti, fun α => (hind α).2.1, fun α => (hind α).2.2.2.1,
    fun α => (hind α).2.2.2.2.1, ?_, ?_, fun α => (hind α).2.2.2.2.2.2.2.2.1, ?_⟩
  · intro α m γ hmem
    rcases lt_trichotomy γ α with hlt | rfl | hgt
    · exact (hind α).2.2.2.2.2.1 m γ hlt hmem
    · exact ⟨m, Subset.rfl⟩
    · exact (not_lt_of_ge ((hind α).2.2.2.1 m hmem γ rfl) hgt).elim
  · intro α m γ hnot
    rcases lt_trichotomy γ α with hlt | rfl | hgt
    · exact (hind α).2.2.2.2.2.2.1 m γ hlt hnot
    · exact (hnot ((hind γ).2.1 m)).elim
    · exact (hind γ).2.2.2.2.2.2.2.1 α hgt m
  · intro α hs
    obtain ⟨a, ha, φ, hφ, hconv⟩ := (hind α).2.2.2.2.2.2.2.2.2.2 hs
    refine ⟨a, ha, φ, hφ, ?_⟩
    let _ : TopologicalSpace Pt := globalTop nbhd hanti
    rw [tendsto_nhds]
    intro U hUopen haU
    exact Filter.eventually_atTop.mpr (hconv U (fun β _ => hUopen β) (hUopen α) haU)

/-! ### 5. Single factor space `FactorSpace p` and its topological properties -/

/-- For a free ultrafilter `p` on `ℕ` (under CH), construct a zero-dimensional `T₂` (hence
completely regular and `T_{2.5}`) sequentially compact space containing `ℕ` via `ι` in which
`p` has no limit. -/
private theorem exists_seqCompact_factor_not_pCompact (hCH : Cardinal.continuum.{0} = ℵ₁)
    (p : Ultrafilter ℕ) (hp_free : ∀ n : ℕ, p ≠ pure n) :
    ∃ (τ : TopologicalSpace Pt),
      @T2Space Pt τ ∧
      @CompletelyRegularSpace Pt τ ∧
      @T25Space Pt τ ∧
      @SeqCompactSpace Pt τ ∧
      ∀ x : Pt, ¬ @Tendsto ℕ Pt Sum.inl p (@nhds Pt τ x) := by
  obtain ⟨enum, henum⟩ := exists_cofinal_seq_enum_of_ch hCH
  let nbhd := buildNbhd p hp_free enum
  obtain ⟨hanti, hmem, hsub, hnotp, hopen_s, hclosed_s, hinter, hseq_conv⟩ :=
    buildNbhd_good p hp_free enum
  let _ : TopologicalSpace Pt := globalTop nbhd hanti
  have hnbhd_open : ∀ α m, IsOpen (nbhd α m) := fun α m γ hγ => hopen_s α m γ hγ
  have hnbhd_closed : ∀ α m, IsClosed (nbhd α m) := fun α m => by
    rw [← isOpen_compl_iff]
    intro γ hnot
    obtain ⟨k, hk⟩ := hclosed_s α m γ hnot
    exact ⟨k, fun x hxk hx => Set.disjoint_left.mp hk hxk hx⟩
  have hinl_clopen : ∀ n : ℕ, IsClopen ({Sum.inl n} : Set Pt) := fun n => by
    refine ⟨?_, fun _ h => nomatch h⟩
    rw [← isOpen_compl_iff]
    intro γ _
    by_contra hall
    push Not at hall
    have hmem_all : ∀ m, Sum.inl n ∈ nbhd γ m := fun m => by
      by_contra hnot
      exact hall m fun x hx hxn => hnot (hxn ▸ hx)
    exact nomatch hinter γ (Sum.inl n) hmem_all
  have ht2 : T2Space Pt := by
    refine ⟨fun x y hxy => ?_⟩
    cases x with
    | inl n =>
      exact ⟨{Sum.inl n}, {Sum.inl n}ᶜ, (hinl_clopen n).2, (hinl_clopen n).1.isOpen_compl,
        rfl, fun h => hxy (mem_singleton_iff.mp h).symm, disjoint_compl_right⟩
    | inr α =>
      cases y with
      | inl n =>
        exact ⟨{Sum.inl n}ᶜ, {Sum.inl n}, (hinl_clopen n).1.isOpen_compl, (hinl_clopen n).2,
          fun h => hxy (mem_singleton_iff.mp h), rfl, disjoint_compl_left⟩
      | inr β =>
        have hne : α ≠ β := fun h => hxy (congrArg Sum.inr h)
        rcases lt_or_gt_of_ne hne with hlt | hgt
        · have hnot : Sum.inr β ∉ nbhd α 0 := fun h =>
            not_lt_of_ge (hsub α 0 h β rfl) hlt
          obtain ⟨k, hk⟩ := hclosed_s α 0 β hnot
          exact ⟨nbhd α 0, nbhd β k, hnbhd_open α 0, hnbhd_open β k,
            hmem α 0, hmem β k, hk.symm⟩
        · have hnot : Sum.inr α ∉ nbhd β 0 := fun h =>
            not_lt_of_ge (hsub β 0 h α rfl) hgt
          obtain ⟨k, hk⟩ := hclosed_s β 0 α hnot
          exact ⟨nbhd α k, nbhd β 0, hnbhd_open α k, hnbhd_open β 0,
            hmem α k, hmem β 0, hk⟩
  have hzd : ZeroDimensionalSpace Pt :=
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
      (isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.2) fun x U hxU hUopen => by
        cases x with
        | inl n =>
          exact ⟨{Sum.inl n}, hinl_clopen n, rfl, singleton_subset_iff.mpr hxU⟩
        | inr α =>
          obtain ⟨m, hm⟩ := hUopen α hxU
          exact ⟨nbhd α m, ⟨hnbhd_closed α m, hnbhd_open α m⟩, hmem α m, hm⟩)
  have hcr : CompletelyRegularSpace Pt := inferInstance
  have ht25 : T25Space Pt := inferInstance
  have hsc : SeqCompactSpace Pt := by
    rw [← isSeqCompact_univ_iff]
    intro s _
    obtain ⟨γ, hγ⟩ := exists_down_bound_seq s
    obtain ⟨α, hγα, hαeq⟩ := henum s γ
    have hs_down : range (enum α) ⊆ down α := by
      rw [hαeq]
      intro x hx γ' hγ'
      exact lt_of_lt_of_le (hγ hx γ' hγ') hγα
    obtain ⟨a, -, φ, hφ, hconv⟩ := hseq_conv α hs_down
    rw [hαeq] at hconv
    exact ⟨a, mem_univ a, φ, hφ, hconv⟩
  have hnop : ∀ x : Pt, ¬ Tendsto Sum.inl p (𝓝 x) := by
    intro x hlim
    cases x with
    | inl n =>
      have hmem_p : Sum.inl ⁻¹' ({Sum.inl n} : Set Pt) ∈ p :=
        hlim ((hinl_clopen n).2.mem_nhds rfl)
      have hsing : ({n} : Set ℕ) ∈ p := by convert hmem_p using 1; ext m; simp
      exact hp_free n (Ultrafilter.eq_of_le (show (p : Filter ℕ) ≤ (pure n : Ultrafilter ℕ) from
        le_pure_iff.mpr hsing))
    | inr α =>
      have hmem_p : Sum.inl ⁻¹' (nbhd α 0) ∈ p :=
        hlim ((hnbhd_open α 0).mem_nhds (hmem α 0))
      exact hnotp α hmem_p
  exact ⟨globalTop nbhd hanti, ht2, hcr, ht25, hsc, hnop⟩

/-! ### 6. Main theorems: `TBE-OP-0011` and `TBE-OP-0742` under CH -/

/-- Under CH (`𝔠 = ℵ₁`), there exists a family of `T₂`, completely regular, `T_{2.5}`,
sequentially compact spaces whose product is not countably compact. -/
private theorem exists_seqCompact_family_not_countablyCompact_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ (ι : Type) (X : ι → Type) (_ : ∀ i, TopologicalSpace (X i)),
      (∀ i, T2Space (X i) ∧ CompletelyRegularSpace (X i) ∧ T25Space (X i) ∧ SeqCompactSpace (X i)) ∧
      ¬ CountablyCompactSpace (∀ i, X i) := by
  let FreeU : Type := {p : Ultrafilter ℕ // ∀ n : ℕ, p ≠ pure n}
  have hfac : ∀ p : FreeU, ∃ τ : TopologicalSpace Pt,
      @T2Space Pt τ ∧ @CompletelyRegularSpace Pt τ ∧ @T25Space Pt τ ∧ @SeqCompactSpace Pt τ ∧
      ∀ x : Pt, ¬ @Tendsto ℕ Pt Sum.inl p.val (@nhds Pt τ x) :=
    fun p => exists_seqCompact_factor_not_pCompact hCH p.val p.property
  choose τ hτ using hfac
  let tProd : TopologicalSpace (FreeU → Pt) := @Pi.topologicalSpace FreeU (fun _ => Pt) τ
  refine ⟨FreeU, fun _ => Pt, τ,
    fun p => ⟨(hτ p).1, (hτ p).2.1, (hτ p).2.2.1, (hτ p).2.2.2.1⟩, fun hcc => ?_⟩
  let d : ℕ → (FreeU → Pt) := fun n _ => Sum.inl n
  obtain ⟨x, -, hx⟩ :=
    (@CountablyCompactSpace.isCountablyCompact_univ (FreeU → Pt) tProd hcc).seq_clusterPt d
      (Filter.Eventually.of_forall fun _ => mem_univ _)
  -- Extend `comap d (𝓝 x) ⊓ atTop` to a free ultrafilter `u` on `ℕ`.
  have hneBot : (comap d (@nhds (FreeU → Pt) tProd x) ⊓ atTop).NeBot := by
    have hcl : (@nhds (FreeU → Pt) tProd x ⊓ map d atTop).NeBot := hx
    rw [Filter.neBot_iff]
    intro hbot
    rw [Filter.inf_eq_bot_iff] at hbot
    obtain ⟨U, hU, V, hV, hUV⟩ := hbot
    obtain ⟨W, hW, hWU⟩ := Filter.mem_comap.mp hU
    have hdisj : W ∩ d '' V = ∅ := by
      ext y
      simp only [mem_inter_iff, mem_image, mem_empty_iff_false, iff_false, not_and, not_exists]
      intro hyW n hnV hdn
      have hnU : n ∈ U := hWU (show d n ∈ W from hdn.symm ▸ hyW)
      have : n ∈ (∅ : Set ℕ) := hUV ▸ ⟨hnU, hnV⟩
      exact this
    have hmem_inf : W ∩ d '' V ∈ @nhds (FreeU → Pt) tProd x ⊓ map d atTop :=
      Filter.inter_mem (Filter.mem_inf_of_left hW)
        (Filter.mem_inf_of_right (Filter.image_mem_map hV))
    rw [hdisj] at hmem_inf
    exact @Filter.empty_notMem _ _ hcl hmem_inf
  let u : Ultrafilter ℕ := Ultrafilter.of (comap d (@nhds (FreeU → Pt) tProd x) ⊓ atTop)
  have hu_le : (u : Filter ℕ) ≤ comap d (@nhds (FreeU → Pt) tProd x) ⊓ atTop := Ultrafilter.of_le _
  have hu_free : ∀ n : ℕ, u ≠ pure n := by
    intro n heq
    have hgt : {m : ℕ | n < m} ∈ (u : Filter ℕ) :=
      (hu_le.trans inf_le_right) (Filter.eventually_gt_atTop n)
    rw [heq] at hgt
    exact lt_irrefl n hgt
  let u' : FreeU := ⟨u, hu_free⟩
  have htend : @Tendsto ℕ (FreeU → Pt) d u (@nhds (FreeU → Pt) tProd x) :=
    Filter.tendsto_iff_comap.mpr (hu_le.trans inf_le_left)
  have hcont_ev : @Continuous (FreeU → Pt) Pt tProd (τ u') (fun f => f u') :=
    @continuous_apply FreeU (fun _ => Pt) τ u'
  have hcoord : @Tendsto ℕ Pt Sum.inl u (@nhds Pt (τ u') (x u')) := by
    rw [@tendsto_nhds Pt (τ u') ℕ]
    intro V hVopen hxu'V
    have hpre_open : @IsOpen (FreeU → Pt) tProd ((fun f : FreeU → Pt => f u') ⁻¹' V) :=
      @Continuous.isOpen_preimage (FreeU → Pt) Pt tProd (τ u') (fun f => f u') hcont_ev V hVopen
    have hpre_nhds : (fun f : FreeU → Pt => f u') ⁻¹' V ∈ @nhds (FreeU → Pt) tProd x :=
      @IsOpen.mem_nhds (FreeU → Pt) tProd x _ hpre_open hxu'V
    exact htend hpre_nhds
  exact (hτ u').2.2.2.2 (x u') hcoord

/-- Under CH (`𝔠 = ℵ₁`), the Scarborough–Stone conjecture fails (`TBE-OP-0011`,
Rajagopalan–Woods 1977 / Vaughan 1976). -/
theorem scarboroughStoneProblem_not_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ ScarboroughStoneProblem := by
  intro hSS
  obtain ⟨ι, X, inst, hprops, hnotcc⟩ :=
    exists_seqCompact_family_not_countablyCompact_of_ch hCH
  exact hnotcc (hSS ι X (fun i => ⟨(hprops i).1, (hprops i).2.1, (hprops i).2.2.2⟩))

/-- Under CH (`𝔠 = ℵ₁`), there exists a family of Urysohn (`T_{2.5}`) sequentially compact spaces
whose product is not countably compact (`TBE-OP-0742`). -/
theorem vaughanScarboroughStoneUrysohnZfc_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    VaughanScarboroughStoneUrysohnZfc := by
  obtain ⟨ι, X, inst, hprops, hnotcc⟩ :=
    exists_seqCompact_family_not_countablyCompact_of_ch hCH
  exact ⟨ι, X, inst, fun i => ⟨(hprops i).2.2.1, (hprops i).2.2.2⟩, hnotcc⟩

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryScarboroughStone
