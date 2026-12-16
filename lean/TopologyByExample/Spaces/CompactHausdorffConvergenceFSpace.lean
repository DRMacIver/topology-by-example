/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UrysohnsLemma
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Spaces.LambdaCompactHulls
public import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.AlmostDisjointFamily
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.StoneCechClosedCopies

/-!
# Landmark Convergence and F-Space ZFC Compact Hausdorff Spaces

This file constructs three landmark ZFC compact Hausdorff spaces in `Type 0` and determines all 28
properties of the Compact Hausdorff study for each:

1. `TopologyByExample.FranklinCompact`: Franklin's sequential non-Fréchet–Urysohn compactum,
   constructed as the one-point compactification of the Mrówka Ψ-space over a maximal almost
   disjoint family of cardinality `𝔠` on `ℕ`. It is separable, sequential, scattered,
   zero-dimensional, of cardinality `𝔠`, not Fréchet–Urysohn, not radial, not completely normal,
   not hereditarily paracompact, not hereditarily separable, and not dyadic.
2. `TopologyByExample.BetaNatIdentifiedPair`: the quotient of `βℕ` identifying two distinct
   non-principal ultrafilters. It is separable, zero-dimensional, contains `βℕ`, has no nontrivial
   convergent sequence, and is not an F-space.
3. `TopologyByExample.BetaHalfLineRemainder`: the Stone–Čech remainder `β[0, ∞) \ [0, ∞)` of the
   closed half-line `[0, ∞)`. It is a connected compact Hausdorff F-space of weight at most `𝔠`
   containing `βℕ` and failing the countable chain condition.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function OnePoint
open scoped unitInterval

namespace TopologyByExample

/-! ## Helper: Uncountable Δ-system lemma for finite sets -/

private theorem exists_uncountable_deltaSystem {α ι : Type*} [DecidableEq ι] :
    ∀ (k : ℕ) (S : Set α) (F : α → Finset ι),
      ¬S.Countable → (∀ a ∈ S, (F a).card = k) →
      ∃ (T : Set α) (R : Finset ι),
        T ⊆ S ∧ ¬T.Countable ∧ (∀ a ∈ T, R ⊆ F a) ∧
        T.Pairwise fun a b ↦ Disjoint (F a \ R) (F b \ R) := by
  intro k
  induction k with
  | zero =>
    intro S F hS hcard
    refine ⟨S, ∅, Subset.rfl, hS, fun _ _ ↦ Finset.empty_subset _, fun a ha b hb _ ↦ ?_⟩
    have ha0 : F a = ∅ := Finset.card_eq_zero.1 (hcard a ha)
    change Disjoint (F a \ ∅) (F b \ ∅)
    rw [ha0, Finset.empty_sdiff]
    exact Finset.disjoint_empty_left _
  | succ k ih =>
    intro S F hS hcard
    by_cases hex : ∃ i : ι, ¬({a ∈ S | i ∈ F a}).Countable
    · obtain ⟨i, hi⟩ := hex
      let S' : Set α := {a ∈ S | i ∈ F a}
      let F' : α → Finset ι := fun a ↦ (F a).erase i
      have hcard' : ∀ a ∈ S', (F' a).card = k := by
        intro a ha
        change ((F a).erase i).card = k
        rw [Finset.card_erase_of_mem ha.2, hcard a ha.1]
        rfl
      obtain ⟨T, R', hTS', hTunc, hR'sub, hdisj⟩ := ih S' F' hi hcard'
      refine ⟨T, insert i R', hTS'.trans (fun _ h ↦ h.1), hTunc, fun a ha ↦ ?_, ?_⟩
      · refine Finset.insert_subset (hTS' ha).2 ?_
        exact (hR'sub a ha).trans (Finset.erase_subset i (F a))
      · intro a ha b hb hab
        have hsub : ∀ c, F c \ insert i R' ⊆ F' c \ R' := by
          intro c x hx
          rw [Finset.mem_sdiff, Finset.mem_insert, not_or] at hx
          exact Finset.mem_sdiff.2 ⟨Finset.mem_erase.2 ⟨hx.2.1, hx.1⟩, hx.2.2⟩
        exact (hdisj ha hb hab).mono (hsub a) (hsub b)
    · push Not at hex
      let Good : Set (Set α) :=
        {T : Set α | T ⊆ S ∧ T.Pairwise fun a b ↦ Disjoint (F a) (F b)}
      have hchain : ∀ c ⊆ Good, IsChain (· ⊆ ·) c →
          ∃ ub ∈ Good, ∀ T ∈ c, T ⊆ ub := by
        intro c hc hch
        refine ⟨⋃₀ c, ⟨sUnion_subset fun T hT ↦ (hc hT).1, ?_⟩,
          fun T hT ↦ subset_sUnion_of_mem hT⟩
        intro a ha b hb hab
        obtain ⟨T₁, hT₁c, haT₁⟩ := mem_sUnion.1 ha
        obtain ⟨T₂, hT₂c, hbT₂⟩ := mem_sUnion.1 hb
        rcases hch.total hT₁c hT₂c with h12 | h21
        · exact (hc hT₂c).2 (h12 haT₁) hbT₂ hab
        · exact (hc hT₁c).2 haT₁ (h21 hbT₂) hab
      obtain ⟨T, hTmax⟩ := zorn_subset Good hchain
      refine ⟨T, ∅, hTmax.prop.1, ?_, fun _ _ ↦ Finset.empty_subset _, ?_⟩
      · intro hTcnt
        let U : Set α := ⋃ a ∈ T, ⋃ i ∈ F a, {b ∈ S | i ∈ F b}
        have hUcnt : U.Countable :=
          hTcnt.biUnion fun a _ ↦ (F a).countable_toSet.biUnion fun i _ ↦ hex i
        have hnsub : ¬(S ⊆ U) := fun hsub ↦ hS (hUcnt.mono hsub)
        rw [not_subset] at hnsub
        obtain ⟨c, hcS, hcU⟩ := hnsub
        have hcdisj : ∀ a ∈ T, Disjoint (F c) (F a) := by
          intro a haT
          rw [Finset.disjoint_left]
          intro i hic hia
          exact hcU (mem_iUnion₂.2 ⟨a, haT, mem_iUnion₂.2 ⟨i, hia, hcS, hic⟩⟩)
        have hins : insert c T ∈ Good := by
          refine ⟨insert_subset hcS hTmax.prop.1, ?_⟩
          intro a ha b hb hab
          rcases mem_insert_iff.1 ha with rfl | haT <;>
            rcases mem_insert_iff.1 hb with rfl | hbT
          · exact False.elim (hab rfl)
          · exact hcdisj b hbT
          · exact (hcdisj a haT).symm
          · exact hTmax.prop.2 haT hbT hab
        have hcT : c ∈ T := (hTmax.eq_of_subset hins (subset_insert c T)) ▸ mem_insert c T
        have hne : (F c).Nonempty := Finset.card_pos.1 (by rw [hcard c hcS]; exact Nat.succ_pos k)
        obtain ⟨i, hi⟩ := hne
        exact hcU (mem_iUnion₂.2 ⟨c, hcT, mem_iUnion₂.2 ⟨i, hi, hcS, hi⟩⟩)
      · intro a ha b hb hab
        simpa only [Finset.sdiff_empty] using hTmax.prop.2 ha hb hab

/-! ## 1. Franklin's sequential non-Fréchet–Urysohn compactum -/

namespace FranklinCompact

/-- The continuum-sized almost-disjoint family of Cantor tree branch codes on `ℕ`. -/
def branchFamily : Set (Set ℕ) :=
  range fun f : ℕ → Bool ↦ range (StoneCechNaturals.branchCode f)

private theorem branchFamily_inj :
    Injective (fun f : ℕ → Bool ↦ range (StoneCechNaturals.branchCode f)) := by
  intro f g hfg
  have hEq : range (StoneCechNaturals.branchCode f) = range (StoneCechNaturals.branchCode g) := hfg
  by_contra hne
  have hfin := StoneCechNaturals.finite_range_branchCode_inter hne
  rw [hEq, inter_self] at hfin
  exact (infinite_range_of_injective (StoneCechNaturals.branchCode_injective g)) hfin

/-- `branchFamily` is an almost-disjoint family of infinite subsets of `ℕ`. -/
theorem isAlmostDisjoint_branchFamily : IsAlmostDisjointFamily branchFamily := by
  constructor
  · rintro _ ⟨f, rfl⟩
    exact infinite_range_of_injective (StoneCechNaturals.branchCode_injective f)
  · rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hne
    exact StoneCechNaturals.finite_range_branchCode_inter
      fun h ↦ hne (congrArg (fun u ↦ range (StoneCechNaturals.branchCode u)) h)

/-- A maximal almost-disjoint family on `ℕ` of cardinality `𝔠`, extending `branchFamily`. -/
def madFamily : Set (Set ℕ) :=
  Classical.choose isAlmostDisjoint_branchFamily.exists_maximal_extension

/-- `madFamily` contains the continuum-sized Cantor tree branch family. -/
theorem branchFamily_subset_madFamily : branchFamily ⊆ madFamily :=
  (Classical.choose_spec isAlmostDisjoint_branchFamily.exists_maximal_extension).1

/-- `madFamily` is a maximal almost-disjoint family on `ℕ`. -/
theorem isMaximalAlmostDisjoint_madFamily : IsMaximalAlmostDisjointFamily madFamily :=
  (Classical.choose_spec isAlmostDisjoint_branchFamily.exists_maximal_extension).2

/-- `madFamily` has cardinality `𝔠`. -/
theorem mk_madFamily : #madFamily = 𝔠 := by
  apply le_antisymm
  · calc
      #madFamily ≤ #(Set ℕ) := Cardinal.mk_subtype_le _
      _ = 2 ^ #ℕ := Cardinal.mk_set
      _ = 𝔠 := by rw [Cardinal.mk_nat, Cardinal.two_power_aleph0]
  · let emb : (ℕ → Bool) → madFamily := fun f ↦
      ⟨range (StoneCechNaturals.branchCode f),
        branchFamily_subset_madFamily ⟨f, rfl⟩⟩
    have hinj : Injective emb := fun f g h ↦
      branchFamily_inj (congrArg Subtype.val h)
    calc
      𝔠 = #(ℕ → Bool) := by simp
      _ ≤ #madFamily := Cardinal.mk_le_of_injective hinj

/-- The underlying type of the Mrówka Ψ-space over `madFamily`, living in `Type 0`. -/
inductive Psi : Type
  /-- An isolated point indexed by a natural number. -/
  | nat (n : ℕ)
  /-- A limit point indexed by a member of the maximal almost-disjoint family. -/
  | mad (a : madFamily)

private theorem psi_nat_inj : Injective Psi.nat := fun _ _ h ↦ Psi.nat.inj h

private theorem psi_mad_inj : Injective Psi.mad := fun _ _ h ↦ Psi.mad.inj h

/-- Equivalence identifying `Psi` with `ℕ ⊕ madFamily`. -/
def psiEquivSum : Psi ≃ ℕ ⊕ madFamily where
  toFun
    | Psi.nat n => Sum.inl n
    | Psi.mad a => Sum.inr a
  invFun
    | Sum.inl n => Psi.nat n
    | Sum.inr a => Psi.mad a
  left_inv := by rintro (n | a) <;> rfl
  right_inv := by rintro (n | a) <;> rfl

/-- The Mrówka Ψ-space topology: points of `ℕ` are isolated, and a neighbourhood of `a ∈ madFamily`
contains all but finitely many points of `a`. -/
instance instTopologicalSpacePsi : TopologicalSpace Psi where
  IsOpen U := ∀ a : madFamily, Psi.mad a ∈ U → (a.val \ (Psi.nat ⁻¹' U)).Finite
  isOpen_univ := fun a _ ↦ by
    have h : a.val \ (Psi.nat ⁻¹' (Set.univ : Set Psi)) = ∅ := by ext n; simp
    rw [h]
    exact finite_empty
  isOpen_inter U V hU hV := fun a ha ↦ by
    have hsub : a.val \ (Psi.nat ⁻¹' (U ∩ V)) ⊆
        (a.val \ (Psi.nat ⁻¹' U)) ∪ (a.val \ (Psi.nat ⁻¹' V)) := by
      intro n ⟨hna, hnUV⟩
      by_cases hnU : Psi.nat n ∈ U
      · exact Or.inr ⟨hna, fun hnV ↦ hnUV ⟨hnU, hnV⟩⟩
      · exact Or.inl ⟨hna, hnU⟩
    exact ((hU a ha.1).union (hV a ha.2)).subset hsub
  isOpen_sUnion S hS := fun a ha ↦ by
    rcases mem_sUnion.1 ha with ⟨U, hUS, haU⟩
    refine (hS U hUS a haU).subset fun n ⟨hna, hnS⟩ ↦ ⟨hna, fun hnU ↦ hnS ?_⟩
    exact mem_sUnion.2 ⟨U, hUS, hnU⟩

/-- Basic clopen compact neighbourhood of `a ∈ madFamily` omitting a finite set `F ⊆ ℕ`. -/
def nhdSet (a : madFamily) (F : Set ℕ) : Set Psi :=
  {Psi.mad a} ∪ Psi.nat '' (a.val \ F)

/-- Each natural number is isolated in the Ψ-space. -/
theorem isOpen_singleton_nat (n : ℕ) : IsOpen ({Psi.nat n} : Set Psi) :=
  fun _ h ↦ False.elim (Psi.noConfusion (mem_singleton_iff.1 h))

private theorem isClosed_singleton_nat (n : ℕ) : IsClosed ({Psi.nat n} : Set Psi) := by
  rw [← isOpen_compl_iff]
  intro a _
  refine (finite_singleton n).subset fun m ⟨_, hm⟩ ↦ ?_
  by_contra hmn
  exact hm (fun h ↦ hmn (Psi.nat.inj (mem_singleton_iff.1 h)))

/-- Deleting finitely many isolated points preserves openness of the basic neighbourhood. -/
theorem isOpen_nhdSet (a : madFamily) {F : Set ℕ} (hF : F.Finite) :
    IsOpen (nhdSet a F) := by
  intro b hb
  have hba : b = a := by
    rcases hb with h1 | ⟨_, _, h2⟩
    · exact Psi.mad.inj (mem_singleton_iff.1 h1)
    · exact False.elim (Psi.noConfusion h2)
  subst hba
  refine hF.subset fun n ⟨hna, hnotin⟩ ↦ ?_
  by_contra hnF
  exact hnotin (Or.inr ⟨n, ⟨hna, hnF⟩, rfl⟩)

private theorem isClosed_nhdSet (a : madFamily) (F : Set ℕ) :
    IsClosed (nhdSet a F) := by
  rw [← isOpen_compl_iff]
  intro b hb
  have hba : b ≠ a := fun h ↦ hb (by rw [h]; exact Or.inl rfl)
  have hfin : (b.val ∩ a.val).Finite :=
    isMaximalAlmostDisjoint_madFamily.finite_inter b.property a.property
      (Subtype.coe_ne_coe.2 hba)
  refine hfin.subset fun n ⟨hnb, hnotin⟩ ↦ ?_
  have hmem : Psi.nat n ∈ nhdSet a F := by
    by_contra h
    exact hnotin h
  rcases hmem with h1 | ⟨m, ⟨hma, _⟩, hm⟩
  · exact False.elim (Psi.noConfusion (mem_singleton_iff.1 h1))
  · exact ⟨hnb, Psi.nat.inj hm ▸ hma⟩

/-- The basic neighbourhoods are compact. -/
theorem isCompact_nhdSet (a : madFamily) (F : Set ℕ) :
    IsCompact (nhdSet a F) := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (Or.inl rfl : Psi.mad a ∈ nhdSet a F))
  have hfin : (a.val \ (Psi.nat ⁻¹' U i₀)).Finite := hUo i₀ a hi₀
  have hdiff : (nhdSet a F \ U i₀).Finite := by
    refine (hfin.image Psi.nat).subset ?_
    rintro (n | b) ⟨hmem, hnot⟩
    · rcases hmem with h1 | ⟨m, ⟨hma, _⟩, hm⟩
      · exact False.elim (Psi.noConfusion (mem_singleton_iff.1 h1))
      · exact ⟨n, ⟨Psi.nat.inj hm ▸ hma, hnot⟩, rfl⟩
    · rcases hmem with h1 | ⟨_, _, hm⟩
      · rw [Psi.mad.inj (mem_singleton_iff.1 h1)] at hnot
        exact False.elim (hnot hi₀)
      · exact False.elim (Psi.noConfusion hm)
  have hpick : ∀ x ∈ nhdSet a F \ U i₀, ∃ i, x ∈ U i := fun x hx ↦ mem_iUnion.1 (hcov hx.1)
  choose idx hidx using hpick
  let G : Finset ι := insert i₀ (hdiff.toFinset.attach.image fun x ↦
    idx x.val (hdiff.mem_toFinset.1 x.property))
  refine ⟨G, fun x hx ↦ ?_⟩
  by_cases hx0 : x ∈ U i₀
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hx0⟩
  · have hxm : x ∈ hdiff.toFinset := hdiff.mem_toFinset.2 ⟨hx, hx0⟩
    exact mem_iUnion₂.2 ⟨idx x ⟨hx, hx0⟩,
      Finset.mem_insert_of_mem (Finset.mem_image.2 ⟨⟨x, hxm⟩, Finset.mem_attach _ _, rfl⟩),
      hidx x ⟨hx, hx0⟩⟩

/-- The Mrówka Ψ-space is Hausdorff. -/
instance instT2SpacePsi : T2Space Psi := by
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases x with m | a <;> rcases y with n | b
  · refine ⟨{Psi.nat m}, {Psi.nat n}, isOpen_singleton_nat m, isOpen_singleton_nat n, rfl, rfl, ?_⟩
    exact disjoint_singleton.2 hxy
  · refine ⟨{Psi.nat m}, nhdSet b {m}, isOpen_singleton_nat m,
      isOpen_nhdSet b (finite_singleton m), rfl, Or.inl rfl, ?_⟩
    rw [disjoint_singleton_left]
    rintro (h1 | ⟨k, ⟨_, hkm⟩, hk⟩)
    · exact Psi.noConfusion (mem_singleton_iff.1 h1)
    · exact hkm (mem_singleton_iff.2 (Psi.nat.inj hk))
  · refine ⟨nhdSet a {n}, {Psi.nat n}, isOpen_nhdSet a (finite_singleton n),
      isOpen_singleton_nat n, Or.inl rfl, rfl, ?_⟩
    rw [disjoint_singleton_right]
    rintro (h1 | ⟨k, ⟨_, hkn⟩, hk⟩)
    · exact Psi.noConfusion (mem_singleton_iff.1 h1)
    · exact hkn (mem_singleton_iff.2 (Psi.nat.inj hk))
  · have hab : a ≠ b := fun h ↦ hxy (congrArg Psi.mad h)
    have hfin : (a.val ∩ b.val).Finite :=
      isMaximalAlmostDisjoint_madFamily.finite_inter a.property b.property
        (Subtype.coe_ne_coe.2 hab)
    refine ⟨nhdSet a (a.val ∩ b.val), nhdSet b (a.val ∩ b.val),
      isOpen_nhdSet a hfin, isOpen_nhdSet b hfin, Or.inl rfl, Or.inl rfl, ?_⟩
    rw [disjoint_left]
    rintro (k | c) h1 h2
    · rcases h1 with h1' | ⟨m, ⟨hma, hmab⟩, hm⟩
      · exact Psi.noConfusion (mem_singleton_iff.1 h1')
      · rcases h2 with h2' | ⟨n, ⟨hnb, _⟩, hn⟩
        · exact Psi.noConfusion (mem_singleton_iff.1 h2')
        · have hmn : m = n := (Psi.nat.inj hm).trans (Psi.nat.inj hn).symm
          exact hmab ⟨hma, hmn ▸ hnb⟩
    · rcases h1 with h1' | ⟨_, _, hm⟩
      · rcases h2 with h2' | ⟨_, _, hn⟩
        · exact hab ((Psi.mad.inj (mem_singleton_iff.1 h1')).symm.trans
            (Psi.mad.inj (mem_singleton_iff.1 h2')))
        · exact Psi.noConfusion hn
      · exact Psi.noConfusion hm

/-- The Mrówka Ψ-space is weakly locally compact. -/
instance instWeaklyLocallyCompactSpacePsi : WeaklyLocallyCompactSpace Psi where
  exists_compact_mem_nhds x := by
    rcases x with n | a
    · exact ⟨{Psi.nat n}, isCompact_singleton, (isOpen_singleton_nat n).mem_nhds rfl⟩
    · exact ⟨nhdSet a ∅, isCompact_nhdSet a ∅,
        (isOpen_nhdSet a finite_empty).mem_nhds (Or.inl rfl)⟩

/-- The Mrówka Ψ-space is zero-dimensional. -/
instance instZeroDimensionalSpacePsi : ZeroDimensionalSpace Psi := by
  let B : Set (Set Psi) :=
    (range fun n : ℕ ↦ ({Psi.nat n} : Set Psi)) ∪
      range fun p : madFamily × Finset ℕ ↦ nhdSet p.1 (p.2 : Set ℕ)
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := B) ?_ ?_
  · rintro _ (⟨n, rfl⟩ | ⟨⟨a, F⟩, rfl⟩)
    · exact ⟨isClosed_singleton_nat n, isOpen_singleton_nat n⟩
    · exact ⟨isClosed_nhdSet a F, isOpen_nhdSet a F.finite_toSet⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ (⟨n, rfl⟩ | ⟨⟨a, F⟩, rfl⟩)
      · exact isOpen_singleton_nat n
      · exact isOpen_nhdSet a F.finite_toSet
    · rintro (n | a) U hxU hUo
      · exact ⟨{Psi.nat n}, Or.inl ⟨n, rfl⟩, rfl, singleton_subset_iff.2 hxU⟩
      · have hfin : (a.val \ (Psi.nat ⁻¹' U)).Finite := hUo a hxU
        refine ⟨nhdSet a (hfin.toFinset : Set ℕ), Or.inr ⟨(a, hfin.toFinset), rfl⟩, Or.inl rfl, ?_⟩
        rintro _ (rfl | ⟨m, ⟨hma, hmnot⟩, rfl⟩)
        · exact hxU
        · by_contra hnot
          exact hmnot (hfin.mem_toFinset.2 ⟨hma, hnot⟩)

/-- The Mrówka Ψ-space is separable (`ℕ` is dense). -/
instance instSeparableSpacePsi : SeparableSpace Psi := by
  refine ⟨⟨range (Psi.nat : ℕ → Psi), countable_range _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  rcases x with n | a
  · exact ⟨Psi.nat n, hxU, ⟨n, rfl⟩⟩
  · have hinf : a.val.Infinite :=
      isMaximalAlmostDisjoint_madFamily.infinite_members a.val a.property
    have hfin : (a.val \ (Psi.nat ⁻¹' U)).Finite := hUo a hxU
    obtain ⟨m, hma, hmnot⟩ := (hinf.sdiff hfin).nonempty
    have hmU : Psi.nat m ∈ U := by
      by_contra h
      exact hmnot ⟨hma, h⟩
    exact ⟨Psi.nat m, hmU, ⟨m, rfl⟩⟩

/-- The Mrówka Ψ-space is scattered. -/
theorem scatteredSpace_psi : ScatteredSpace Psi := by
  rw [scatteredSpace_iff_exists_isolated]
  intro A hAne
  by_cases hnat : ∃ n : ℕ, Psi.nat n ∈ A
  · obtain ⟨n, hn⟩ := hnat
    refine ⟨Psi.nat n, hn, {Psi.nat n}, (isOpen_singleton_nat n).mem_nhds rfl, inter_subset_left⟩
  · push Not at hnat
    obtain ⟨x, hxA⟩ := hAne
    rcases x with n | a
    · exact False.elim (hnat n hxA)
    · refine ⟨Psi.mad a, hxA, nhdSet a ∅, (isOpen_nhdSet a finite_empty).mem_nhds (Or.inl rfl), ?_⟩
      rintro (m | b) ⟨h1, h2⟩
      · exact False.elim (hnat m h2)
      · rcases h1 with h1' | ⟨_, _, hm⟩
        · exact h1'
        · exact False.elim (Psi.noConfusion hm)

/-- Franklin's sequential non-Fréchet–Urysohn compactum: the one-point compactification of the
Mrówka Ψ-space (`Type 0`). -/
abbrev Space : Type := OnePoint Psi

/-- Franklin's compactum is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- Franklin's compactum is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- Franklin's compactum is nonempty. -/
theorem nonempty_space : Nonempty Space := ⟨OnePoint.infty⟩

/-- Every compact subset of `Psi` meets `range Psi.mad` in a finite set. -/
private theorem finite_inter_range_mad_of_isCompact {K : Set Psi} (hK : IsCompact K) :
    {a : madFamily | Psi.mad a ∈ K}.Finite := by
  have hclosed : IsClosed (range (Psi.mad : madFamily → Psi)) := by
    rw [← isOpen_compl_iff]
    intro a ha
    exact False.elim (ha ⟨a, rfl⟩)
  have hKc : IsCompact (K ∩ range (Psi.mad : madFamily → Psi)) := hK.inter_right hclosed
  have hcov : K ∩ range (Psi.mad : madFamily → Psi) ⊆
      ⋃ a : madFamily, nhdSet a ∅ := by
    rintro _ ⟨_, ⟨a, rfl⟩⟩
    exact mem_iUnion.2 ⟨a, Or.inl rfl⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover (fun a : madFamily ↦ nhdSet a ∅)
    (fun a ↦ isOpen_nhdSet a finite_empty) hcov
  refine t.finite_toSet.subset fun a haK ↦ ?_
  obtain ⟨b, hbt, hab⟩ := mem_iUnion₂.1 (ht ⟨haK, ⟨a, rfl⟩⟩)
  rcases hab with h1 | ⟨_, _, hm⟩
  · exact Psi.mad.inj (mem_singleton_iff.1 h1) ▸ hbt
  · exact False.elim (Psi.noConfusion hm)

/-- Any injective sequence in `a.val` converges to `OnePoint.some (Psi.mad a)` in `Space`. -/
private theorem tendsto_some_mad_of_inj {a : madFamily} {f : ℕ → ℕ}
    (hf : ∀ k, f k ∈ a.val) (hinj : Injective f) :
    Tendsto (fun k ↦ (OnePoint.some (Psi.nat (f k)) : Space)) atTop
      (𝓝 (OnePoint.some (Psi.mad a))) := by
  rw [tendsto_nhds]
  intro U hUo haU
  have hUpsi : IsOpen ((OnePoint.some : Psi → Space) ⁻¹' U) :=
    hUo.preimage OnePoint.continuous_coe
  have hfin : (a.val \ (Psi.nat ⁻¹' ((OnePoint.some : Psi → Space) ⁻¹' U))).Finite :=
    hUpsi a haU
  have hfinIdx : {k : ℕ | f k ∉ Psi.nat ⁻¹' ((OnePoint.some : Psi → Space) ⁻¹' U)}.Finite :=
    (hfin.preimage hinj.injOn).subset fun k hk ↦ ⟨hf k, hk⟩
  obtain ⟨N, hN⟩ := hfinIdx.bddAbove
  refine eventually_atTop.2 ⟨N + 1, fun k hk ↦ ?_⟩
  by_contra hnot
  have hle : k ≤ N := hN hnot
  omega

/-- Any injective sequence in `madFamily` converges to `∞` in `Space`. -/
private theorem tendsto_infty_of_inj_mad {g : ℕ → madFamily} (hinj : Injective g) :
    Tendsto (fun k ↦ (OnePoint.some (Psi.mad (g k)) : Space)) atTop (𝓝 OnePoint.infty) := by
  rw [tendsto_nhds]
  intro U hUo hinfU
  have hKc : IsCompact ((OnePoint.some : Psi → Space) ⁻¹' Uᶜ) :=
    ((OnePoint.isOpen_iff_of_mem hinfU).1 hUo).2
  have hfin : {a : madFamily | Psi.mad a ∈ (OnePoint.some : Psi → Space) ⁻¹' Uᶜ}.Finite :=
    finite_inter_range_mad_of_isCompact hKc
  have hfinIdx : {k : ℕ | OnePoint.some (Psi.mad (g k)) ∉ U}.Finite :=
    hfin.preimage hinj.injOn
  obtain ⟨N, hN⟩ := hfinIdx.bddAbove
  refine eventually_atTop.2 ⟨N + 1, fun k hk ↦ ?_⟩
  by_contra hnot
  have hle : k ≤ N := hN hnot
  omega

/-- Franklin's compactum is sequential. -/
theorem sequentialSpace : SequentialSpace Space := by
  refine ⟨fun S hS ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  rintro (x | x) hx
  · let B : Set madFamily := {a : madFamily | OnePoint.some (Psi.mad a) ∈ S}
    have hBfin : B.Finite := by
      by_contra hBinf
      let e := (Set.Infinite.natEmbedding B hBinf)
      have htend := tendsto_infty_of_inj_mad (Subtype.val_injective.comp e.injective)
      exact hx (hS (fun k ↦ (e k).property) htend)
    let R : Set ℕ := {n : ℕ | OnePoint.some (Psi.nat n) ∈ S ∧ ∀ a ∈ B, n ∉ a.val}
    have hRfin : R.Finite := by
      by_contra hRinf
      obtain ⟨b, hbM, hinf⟩ := isMaximalAlmostDisjoint_madFamily.meets_infinite R hRinf
      let b' : madFamily := ⟨b, hbM⟩
      let e := (Set.Infinite.natEmbedding (b ∩ R) hinf)
      have htend := tendsto_some_mad_of_inj (a := b') (f := fun k ↦ (e k).val)
        (fun k ↦ (e k).property.1) (Subtype.val_injective.comp e.injective)
      have hbS : OnePoint.some (Psi.mad b') ∈ S := hS (fun k ↦ (e k).property.2.1) htend
      exact (e 0).property.2.2 b' hbS (e 0).property.1
    let K : Set Psi := (⋃ a ∈ B, nhdSet a ∅) ∪ (Psi.nat '' R)
    have hKcomp : IsCompact K :=
      (hBfin.isCompact_biUnion fun a _ ↦ isCompact_nhdSet a ∅).union
        (hRfin.image Psi.nat).isCompact
    have hKclosed : IsClosed K := hKcomp.isClosed
    have hinf_mem : (OnePoint.infty : Space) ∈ (OnePoint.some '' K)ᶜ :=
      fun ⟨_, _, h⟩ ↦ OnePoint.coe_ne_infty _ h
    have hUopen : IsOpen ((OnePoint.some '' K)ᶜ : Set Space) := by
      rw [OnePoint.isOpen_iff_of_mem hinf_mem, preimage_compl, compl_compl,
        preimage_image_eq _ OnePoint.coe_injective]
      exact ⟨hKclosed, hKcomp⟩
    refine ⟨(OnePoint.some '' K)ᶜ, ?_, hUopen, hinf_mem⟩
    intro z hz hzS
    rcases z with _ | (n | a)
    · exact hx hzS
    · by_cases hex : ∃ a ∈ B, n ∈ a.val
      · obtain ⟨a, haB, hna⟩ := hex
        exact hz ⟨Psi.nat n, Or.inl (mem_iUnion₂.2 ⟨a, haB, Or.inr ⟨n, ⟨hna, id⟩, rfl⟩⟩), rfl⟩
      · push Not at hex
        exact hz ⟨Psi.nat n, Or.inr ⟨n, ⟨hzS, hex⟩, rfl⟩, rfl⟩
    · exact hz ⟨Psi.mad a, Or.inl (mem_iUnion₂.2 ⟨a, hzS, Or.inl rfl⟩), rfl⟩
  · rcases x with n | a
    · refine ⟨{OnePoint.some (Psi.nat n)}, singleton_subset_iff.2 hx, ?_, rfl⟩
      have h1 := OnePoint.isOpenEmbedding_coe.isOpenMap ({Psi.nat n} : Set Psi)
        (isOpen_singleton_nat n)
      rwa [image_singleton] at h1
    · let T : Set ℕ := {n ∈ a.val | OnePoint.some (Psi.nat n) ∈ S}
      have hTfin : T.Finite := by
        by_contra hTinf
        let e := Set.Infinite.natEmbedding T hTinf
        have htend := tendsto_some_mad_of_inj (a := a) (f := fun k ↦ (e k).val)
          (fun k ↦ (e k).property.1) (Subtype.val_injective.comp e.injective)
        exact hx (hS (fun k ↦ (e k).property.2) htend)
      refine ⟨OnePoint.some '' nhdSet a T, ?_,
        OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_nhdSet a hTfin),
        ⟨Psi.mad a, Or.inl rfl, rfl⟩⟩
      rintro _ ⟨_, (rfl | ⟨n, ⟨hna, hnT⟩, rfl⟩), rfl⟩ hmem
      · exact hx hmem
      · exact hnT ⟨hna, hmem⟩

/-- `∞` lies in the closure of `ℕ` inside Franklin's compactum. -/
private theorem infty_mem_closure_nat :
    (OnePoint.infty : Space) ∈ closure (range fun n : ℕ ↦ (OnePoint.some (Psi.nat n) : Space)) := by
  rw [mem_closure_iff]
  intro U hUo hinfU
  have hKc : IsCompact ((OnePoint.some : Psi → Space) ⁻¹' Uᶜ) :=
    ((OnePoint.isOpen_iff_of_mem hinfU).1 hUo).2
  let K : Set Psi := (OnePoint.some : Psi → Space) ⁻¹' Uᶜ
  have hBfin : {a : madFamily | Psi.mad a ∈ K}.Finite := finite_inter_range_mad_of_isCompact hKc
  have hRemK : IsCompact (K \ ⋃ a ∈ {a : madFamily | Psi.mad a ∈ K}, nhdSet a ∅) :=
    hKc.diff (isOpen_biUnion fun a _ ↦ isOpen_nhdSet a finite_empty)
  have hRemFin : (K \ ⋃ a ∈ {a : madFamily | Psi.mad a ∈ K}, nhdSet a ∅).Finite := by
    have hcov : K \ ⋃ a ∈ {a : madFamily | Psi.mad a ∈ K}, nhdSet a ∅ ⊆
        ⋃ n : ℕ, ({Psi.nat n} : Set Psi) := by
      rintro (n | a) ⟨haK, hanot⟩
      · exact mem_iUnion.2 ⟨n, rfl⟩
      · exact False.elim (hanot (mem_iUnion₂.2 ⟨a, haK, Or.inl rfl⟩))
    obtain ⟨t, ht⟩ := hRemK.elim_finite_subcover (fun n : ℕ ↦ ({Psi.nat n} : Set Psi))
      (fun n ↦ isOpen_singleton_nat n) hcov
    exact (t.finite_toSet.biUnion fun n _ ↦ finite_singleton (Psi.nat n)).subset ht
  have hmad_inf : (Set.univ : Set madFamily).Infinite := by
    intro hfin
    have : Finite madFamily := Set.finite_univ_iff.1 hfin
    have hle : #madFamily ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [mk_madFamily] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  obtain ⟨b, -, hbnot⟩ := (hmad_inf.sdiff hBfin).nonempty
  have hbad_fin : (b.val ∩ (Psi.nat ⁻¹' K)).Finite := by
    have hsub : b.val ∩ (Psi.nat ⁻¹' K) ⊆
        (⋃ a ∈ {a : madFamily | Psi.mad a ∈ K}, b.val ∩ a.val) ∪
          (Psi.nat ⁻¹' (K \ ⋃ a ∈ {a : madFamily | Psi.mad a ∈ K}, nhdSet a ∅)) := by
      intro n ⟨hnb, hnK⟩
      by_cases hex : ∃ a ∈ {a : madFamily | Psi.mad a ∈ K}, n ∈ a.val
      · obtain ⟨a, haK, hna⟩ := hex
        exact Or.inl (mem_iUnion₂.2 ⟨a, haK, hnb, hna⟩)
      · push Not at hex
        refine Or.inr ⟨hnK, fun hmem ↦ ?_⟩
        obtain ⟨a, haK, hna⟩ := mem_iUnion₂.1 hmem
        rcases hna with h1 | ⟨m, ⟨hma, _⟩, hm⟩
        · exact Psi.noConfusion (mem_singleton_iff.1 h1)
        · exact hex a haK (Psi.nat.inj hm ▸ hma)
    refine ((hBfin.biUnion fun a haK ↦ ?_).union (hRemFin.preimage psi_nat_inj.injOn)).subset
      hsub
    have hba : b ≠ a := fun h ↦ hbnot (h ▸ haK)
    exact isMaximalAlmostDisjoint_madFamily.finite_inter b.property a.property
      (Subtype.coe_ne_coe.2 hba)
  have hbinf : b.val.Infinite :=
    isMaximalAlmostDisjoint_madFamily.infinite_members b.val b.property
  obtain ⟨n, hnb, hnnot⟩ := (hbinf.sdiff hbad_fin).nonempty
  have hnU : OnePoint.some (Psi.nat n) ∈ U := by
    by_contra hnot
    exact hnnot ⟨hnb, hnot⟩
  exact ⟨OnePoint.some (Psi.nat n), hnU, ⟨n, rfl⟩⟩

/-- Franklin's compactum is not Fréchet–Urysohn: `∞` lies in the closure of `ℕ`, yet no sequence
in `ℕ` converges to `∞`. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace Space := by
  intro hFU
  obtain ⟨f, hf, hftend⟩ :=
    hFU.closure_subset_seqClosure _ infty_mem_closure_nat
  choose g hg using hf
  by_cases hfin : (range g).Finite
  · let K : Set Psi := Psi.nat '' range g
    have hKcomp : IsCompact K := (hfin.image Psi.nat).isCompact
    have hinf_mem : (OnePoint.infty : Space) ∈ (OnePoint.some '' K)ᶜ :=
      fun ⟨_, _, h⟩ ↦ OnePoint.coe_ne_infty _ h
    have hUopen : IsOpen ((OnePoint.some '' K)ᶜ : Set Space) := by
      rw [OnePoint.isOpen_iff_of_mem hinf_mem, preimage_compl, compl_compl,
        preimage_image_eq _ OnePoint.coe_injective]
      exact ⟨hKcomp.isClosed, hKcomp⟩
    obtain ⟨N, hN⟩ := eventually_atTop.1 ((tendsto_nhds.1 hftend) _ hUopen hinf_mem)
    exact hN N le_rfl ⟨Psi.nat (g N), ⟨g N, ⟨N, rfl⟩, rfl⟩, hg N⟩
  · obtain ⟨a, haM, hinf⟩ := isMaximalAlmostDisjoint_madFamily.meets_infinite (range g) hfin
    let a' : madFamily := ⟨a, haM⟩
    have hKcomp : IsCompact (nhdSet a' ∅) := isCompact_nhdSet a' ∅
    have hinf_mem : (OnePoint.infty : Space) ∈ (OnePoint.some '' nhdSet a' ∅)ᶜ :=
      fun ⟨_, _, h⟩ ↦ OnePoint.coe_ne_infty _ h
    have hUopen : IsOpen ((OnePoint.some '' nhdSet a' ∅)ᶜ : Set Space) := by
      rw [OnePoint.isOpen_iff_of_mem hinf_mem, preimage_compl, compl_compl,
        preimage_image_eq _ OnePoint.coe_injective]
      exact ⟨hKcomp.isClosed, hKcomp⟩
    obtain ⟨N, hN⟩ := eventually_atTop.1 ((tendsto_nhds.1 hftend) _ hUopen hinf_mem)
    have hsmall : ((a ∩ range g) \ (g '' Iio N)).Nonempty :=
      (hinf.sdiff ((finite_lt_nat N).image g)).nonempty
    obtain ⟨m, ⟨hma, ⟨k, rfl⟩⟩, hknot⟩ := hsmall
    have hkge : N ≤ k := by
      by_contra hlt
      exact hknot ⟨k, lt_of_not_ge hlt, rfl⟩
    exact hN k hkge ⟨Psi.nat (g k), Or.inr ⟨g k, ⟨hma, id⟩, rfl⟩, hg k⟩

/-- Franklin's compactum has cardinality at most `𝔠`. -/
theorem cardinalityAtMostContinuum : #Space ≤ 𝔠 := by
  have heq : Space ≃ Option (ℕ ⊕ madFamily) := Equiv.optionCongr psiEquivSum
  rw [Cardinal.mk_congr heq, Cardinal.mk_option, Cardinal.mk_sum, Cardinal.lift_id,
    Cardinal.lift_id, Cardinal.mk_nat, mk_madFamily]
  have h1 : (ℵ₀ : Cardinal) + 𝔠 = 𝔠 := by
    rw [add_comm, Cardinal.add_eq_left Cardinal.aleph0_lt_continuum.le
      Cardinal.aleph0_lt_continuum.le]
  rw [h1]
  have h2 : (1 : Cardinal) ≤ 𝔠 :=
    le_of_lt (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum)
  exact (add_le_add_right h2 𝔠).trans_eq
    (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le)

/-- Franklin's compactum is separable. -/
theorem separableSpace : SeparableSpace Space :=
  separableSpace_onePoint_iff.2 instSeparableSpacePsi

/-- Franklin's compactum has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  have := separableSpace
  CompactHausdorff.separable_regular_weightAtMostContinuum

/-- Franklin's compactum satisfies the countable chain condition. -/
theorem countableChainCondition :
    ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := separableSpace
  countableChainCondition_of_separableSpace

/-- Franklin's compactum is scattered. -/
theorem scatteredSpace : ScatteredSpace Space :=
  scatteredSpace_onePoint_iff.2 scatteredSpace_psi

/-- Franklin's compactum is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space :=
  zeroDimensionalSpace_onePoint

/-- Franklin's compactum has countable tightness. -/
theorem countablyTightSpace : CountablyTightSpace Space :=
  have := sequentialSpace
  CompactHausdorff.sequential_countablyTight

/-- Franklin's compactum is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace Space :=
  have := scatteredSpace
  CompactHausdorff.compact_t2_scattered_seqCompact

/-- Franklin's compactum is not countable. -/
theorem not_countable : ¬Countable Space := by
  intro h
  have : Countable Space := h
  have hinj : Injective (fun a : madFamily ↦ (OnePoint.some (Psi.mad a) : Space)) :=
    OnePoint.coe_injective.comp psi_mad_inj
  have : Countable madFamily := hinj.countable
  have hle : #madFamily ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [mk_madFamily] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

/-- Franklin's compactum is not finite. -/
theorem not_finite : ¬Finite Space := fun _ ↦ not_countable inferInstance

/-- Franklin's compactum is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  have : Infinite Space := not_finite_iff_infinite.1 not_finite
  inferInstance

/-- Franklin's compactum has a nontrivial convergent sequence. -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space :=
  have := seqCompactSpace
  CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence not_finite

/-- Franklin's compactum is not radial. -/
theorem not_radialSpace : ¬RadialSpace Space := fun h ↦
  have := h
  have := countablyTightSpace
  not_frechetUrysohnSpace CompactHausdorff.radial_countablyTight_frechetUrysohn

/-- Franklin's compactum is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := fun _ ↦
  not_frechetUrysohnSpace inferInstance

/-- Franklin's compactum is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace Space := fun _ ↦
  not_firstCountableTopology inferInstance

/-- Franklin's compactum does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat : ¬ContainsBetaNat Space := fun h ↦
  have := h
  CompactHausdorff.containsBetaNat_not_countablyTight countablyTightSpace

/-- The subspace `madFamily` inside Franklin's compactum is discrete of cardinality `𝔠`. -/
private theorem discrete_madFamily_subspace :
    DiscreteTopology (range fun a : madFamily ↦ (OnePoint.some (Psi.mad a) : Space)) := by
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨_, a, rfl⟩
  rw [isOpen_induced_iff]
  refine ⟨OnePoint.some '' nhdSet a ∅,
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_nhdSet a finite_empty), ?_⟩
  ext ⟨_, b, rfl⟩
  simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff]
  constructor
  · rintro ⟨x, hx, h2⟩
    have hxb : x = Psi.mad b := OnePoint.coe_injective h2
    subst hxb
    rcases hx with h1 | ⟨_, _, hm⟩
    · exact congrArg OnePoint.some (mem_singleton_iff.1 h1)
    · exact False.elim (Psi.noConfusion hm)
  · intro h
    exact ⟨Psi.mad a, Or.inl rfl, h.symm⟩

private theorem mk_madFamily_subspace :
    #(range fun a : madFamily ↦ (OnePoint.some (Psi.mad a) : Space)) = 𝔠 := by
  have hinj : Injective (fun a : madFamily ↦ (OnePoint.some (Psi.mad a) : Space)) :=
    OnePoint.coe_injective.comp psi_mad_inj
  rw [Cardinal.mk_range_eq _ hinj, mk_madFamily]

/-- Franklin's compactum is not completely normal (Jones's lemma on its discrete copy of
`madFamily`). -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Space := by
  have := separableSpace
  have := discrete_madFamily_subspace
  exact not_completelyNormalSpace_of_continuum_le_mk mk_madFamily_subspace.ge

/-- Franklin's compactum is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace Space := fun _ ↦
  not_completelyNormalSpace inferInstance

/-- Franklin's compactum is not hereditarily paracompact. -/
theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace Space := fun h ↦
  have := h
  not_completelyNormalSpace CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

/-- Franklin's compactum is not hereditarily separable (it contains a discrete subspace of
cardinality `𝔠`). -/
theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace Space := by
  intro ⟨hHS⟩
  let S : Set Space := range fun a : madFamily ↦ (OnePoint.some (Psi.mad a) : Space)
  have hSsep : SeparableSpace S := hHS S
  have hSdisc : DiscreteTopology S := discrete_madFamily_subspace
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense S
  have hDuniv : D = Set.univ := by
    rw [← hDd.closure_eq, closure_eq_iff_isClosed.2 (isClosed_discrete D)]
  have hcnt : Countable S := countable_univ_iff.1 (hDuniv ▸ hDc)
  have hle : #S ≤ ℵ₀ := Cardinal.mk_le_aleph0
  change #(range fun a : madFamily ↦ (OnePoint.some (Psi.mad a) : Space)) ≤ ℵ₀ at hle
  rw [mk_madFamily_subspace] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

/-- Franklin's compactum is not an F-space. -/
theorem not_fSpace : ¬FSpace Space := fun h ↦
  have := h
  CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence
    hasNontrivialConvergentSequence

/-- Franklin's compactum is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space := fun _ ↦
  not_fSpace CompactHausdorff.extremallyDisconnected_fSpace

/-- Franklin's compactum is not linearly orderable. -/
theorem not_linearlyOrderable :
    ¬∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder := fun h ↦
  not_radialSpace (CompactHausdorff.linearlyOrderable_radial h)

/-- Franklin's compactum is not Corson compact. -/
theorem not_corsonCompactSpace : ¬CorsonCompactSpace Space := fun h ↦
  have := h
  have := separableSpace
  not_metrizableSpace CompactHausdorff.corsonCompact_separable_metrizable

/-- Franklin's compactum is not Eberlein compact. -/
theorem not_eberleinCompactSpace : ¬EberleinCompactSpace Space := fun h ↦
  have := h
  not_corsonCompactSpace CompactHausdorff.eberleinCompact_corsonCompact

/-- Franklin's compactum is not preconnected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  intro h
  let U : Set Space := {OnePoint.some (Psi.nat 0)}
  have hUclopen : IsClopen U := by
    refine ⟨isCompact_singleton.isClosed, ?_⟩
    have h1 := OnePoint.isOpenEmbedding_coe.isOpenMap ({Psi.nat 0} : Set Psi)
      (isOpen_singleton_nat 0)
    rwa [image_singleton] at h1
  rcases isClopen_iff.1 hUclopen with h0 | h1
  · exact (singleton_nonempty _).ne_empty h0
  · have hmem : (OnePoint.infty : Space) ∈ U := h1.symm ▸ mem_univ _
    exact OnePoint.coe_ne_infty _ (mem_singleton_iff.1 hmem).symm

/-- Helper: every clopen subset of a Cantor cube `ι → Bool` depends on finitely many coordinates. -/
private theorem exists_finset_support_of_isClopen {ι : Type*} {W : Set (ι → Bool)}
    (hW : IsClopen W) :
    ∃ H : Finset ι, ∀ u v : ι → Bool, (∀ i ∈ H, u i = v i) → (u ∈ W ↔ v ∈ W) := by
  classical
  have hcyl : ∀ u ∈ W, ∃ F : Finset ι, {v : ι → Bool | ∀ i ∈ F, v i = u i} ⊆ W := by
    intro u hu
    have hnhd : W ∈ 𝓝 u := hW.isOpen.mem_nhds hu
    rw [nhds_pi, Filter.mem_pi'] at hnhd
    rcases hnhd with ⟨F, t, ht, hFt⟩
    refine ⟨F, fun v hv ↦ hFt fun i hi ↦ ?_⟩
    rw [hv i hi]
    exact mem_of_mem_nhds (ht i)
  choose F hF using hcyl
  let C : W → Set (ι → Bool) := fun u ↦ {v | ∀ i ∈ F u.val u.property, v i = u.val i}
  have hCo : ∀ u : W, IsOpen (C u) := fun u ↦ by
    have hEq : C u = ⋂ i ∈ F u.val u.property, (fun v : ι → Bool ↦ v i) ⁻¹' {u.val i} := by
      ext v; simp [C]
    rw [hEq]
    exact isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage (continuous_apply i)
  obtain ⟨t, ht⟩ := hW.isClosed.isCompact.elim_finite_subcover C hCo
    (fun u hu ↦ mem_iUnion.2 ⟨⟨u, hu⟩, fun _ _ ↦ rfl⟩)
  refine ⟨t.biUnion fun u ↦ F u.val u.property, fun u v huv ↦ ?_⟩
  constructor
  · intro hu
    obtain ⟨w, hwt, huw⟩ := mem_iUnion₂.1 (ht hu)
    exact hF w.val w.property fun i hi ↦
      (huv i (Finset.mem_biUnion.2 ⟨w, hwt, hi⟩)).symm.trans (huw i hi)
  · intro hv
    obtain ⟨w, hwt, hvw⟩ := mem_iUnion₂.1 (ht hv)
    exact hF w.val w.property fun i hi ↦
      (huv i (Finset.mem_biUnion.2 ⟨w, hwt, hi⟩)).trans (hvw i hi)

/-- Franklin's compactum is not dyadic (proved via the uncountable Δ-system lemma on basic
cylinders inside the clopen preimages of the Mrówka neighbourhoods). -/
theorem not_dyadicSpace : ¬DyadicSpace Space := by
  classical
  intro ⟨_, _, hdyad⟩
  rcases hdyad with hemp | ⟨ι, f, hf_cont, hf_surj⟩
  · exact hemp.false OnePoint.infty
  have hpick : ∀ a : madFamily, ∃ (z : ι → Bool) (G : Finset ι),
      f z = OnePoint.some (Psi.mad a) ∧
      ∀ w : ι → Bool, (∀ i ∈ G, w i = z i) → f w ∈ OnePoint.some '' nhdSet a ∅ := by
    intro a
    obtain ⟨z, hz⟩ := hf_surj (OnePoint.some (Psi.mad a))
    have hUo : IsOpen (f ⁻¹' (OnePoint.some '' nhdSet a ∅)) :=
      (OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_nhdSet a finite_empty)).preimage hf_cont
    have hzU : z ∈ f ⁻¹' (OnePoint.some '' nhdSet a ∅) := by
      change f z ∈ (OnePoint.some '' nhdSet a ∅ : Set Space)
      rw [hz]; exact ⟨Psi.mad a, Or.inl rfl, rfl⟩
    have hnhd : f ⁻¹' (OnePoint.some '' nhdSet a ∅) ∈ 𝓝 z := hUo.mem_nhds hzU
    rw [nhds_pi, Filter.mem_pi'] at hnhd
    rcases hnhd with ⟨G, t, ht, hGt⟩
    refine ⟨z, G, hz, fun w hw ↦ hGt fun i hi ↦ ?_⟩
    rw [hw i hi]; exact mem_of_mem_nhds (ht i)
  choose z G hfz hGsub using hpick
  have hH_ex : ∀ n : ℕ, ∃ H : Finset ι, ∀ u v : ι → Bool,
      (∀ i ∈ H, u i = v i) →
        (f u = OnePoint.some (Psi.nat n) ↔ f v = OnePoint.some (Psi.nat n)) := by
    intro n
    have hclopen : IsClopen (f ⁻¹' ({OnePoint.some (Psi.nat n)} : Set Space)) := by
      refine ⟨isClosed_singleton.preimage hf_cont, ?_⟩
      have h1 := OnePoint.isOpenEmbedding_coe.isOpenMap ({Psi.nat n} : Set Psi)
        (isOpen_singleton_nat n)
      rw [image_singleton] at h1
      exact h1.preimage hf_cont
    obtain ⟨H, hH⟩ := exists_finset_support_of_isClopen hclopen
    exact ⟨H, fun u v huv ↦ by simpa only [mem_preimage, mem_singleton_iff] using hH u v huv⟩
  choose H hHdep using hH_ex
  have hmad_unc : ¬(Set.univ : Set madFamily).Countable := by
    intro hc
    have hle : #madFamily ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hc)
    rw [mk_madFamily] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hk_ex : ∃ k : ℕ, ¬({a : madFamily | (G a).card = k}).Countable := by
    by_contra hall
    push Not at hall
    have huniv : (Set.univ : Set madFamily) ⊆ ⋃ k : ℕ, {a : madFamily | (G a).card = k} :=
      fun a _ ↦ mem_iUnion.2 ⟨(G a).card, rfl⟩
    exact hmad_unc ((countable_iUnion hall).mono huniv)
  obtain ⟨k, hk⟩ := hk_ex
  obtain ⟨T, R, _, hTunc, hRsub, hTdisj⟩ :=
    exists_uncountable_deltaSystem k {a : madFamily | (G a).card = k} G hk (fun _ h ↦ h)
  have hφ_ex : ∃ φ : R → Bool, ¬({a ∈ T | ∀ i : R, z a i.val = φ i}).Countable := by
    by_contra hall
    push Not at hall
    have hTsub : T ⊆ ⋃ φ : R → Bool, {a ∈ T | ∀ i : R, z a i.val = φ i} :=
      fun a ha ↦ mem_iUnion.2 ⟨fun i : R ↦ z a i.val, ha, fun _ ↦ rfl⟩
    exact hTunc ((countable_iUnion hall).mono hTsub)
  obtain ⟨φ, hT'unc⟩ := hφ_ex
  let T' : Set madFamily := {a ∈ T | ∀ i : R, z a i.val = φ i}
  have hT'unc' : ¬T'.Countable := hT'unc
  have hT'ne : T'.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.1 h] at hT'unc'
    exact hT'unc' countable_empty
  obtain ⟨a₀, ha₀⟩ := hT'ne
  let D : Set ι := ⋃ n : ℕ, (H n : Set ι)
  have hDc : D.Countable := countable_iUnion fun n ↦ (H n).countable_toSet
  have hbad_cnt : ({a ∈ T' | ∃ i ∈ D, i ∈ G a \ R}).Countable := by
    have hsub : {a ∈ T' | ∃ i ∈ D, i ∈ G a \ R} ⊆
        ⋃ i ∈ D, {a ∈ T' | i ∈ G a \ R} := by
      rintro a ⟨haT', i, hiD, hiGa⟩
      exact mem_iUnion₂.2 ⟨i, hiD, haT', hiGa⟩
    refine (hDc.biUnion fun i _ ↦ ?_).mono hsub
    refine Set.Subsingleton.countable fun a ha b hb ↦ ?_
    by_contra hab
    exact (Finset.disjoint_left.1 (hTdisj ha.1.1 hb.1.1 hab)) ha.2 hb.2
  have hrem_unc : ¬(T' \ ({a₀} ∪ {a ∈ T' | ∃ i ∈ D, i ∈ G a \ R})).Countable := fun hc ↦
    hT'unc' ((hc.union ((countable_singleton a₀).union hbad_cnt)).mono fun a ha ↦ by
      by_cases hmem : a ∈ {a₀} ∪ {a ∈ T' | ∃ i ∈ D, i ∈ G a \ R}
      · exact Or.inr hmem
      · exact Or.inl ⟨ha, hmem⟩)
  have hrem_ne : (T' \ ({a₀} ∪ {a ∈ T' | ∃ i ∈ D, i ∈ G a \ R})).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.1 h] at hrem_unc
    exact hrem_unc countable_empty
  obtain ⟨a₁, ha₁T', ha₁not⟩ := hrem_ne
  have ha₁ne : a₁ ≠ a₀ := fun h ↦ ha₁not (Or.inl h)
  have ha₁disjD : ∀ i ∈ D, i ∉ G a₁ \ R := fun i hiD hiG ↦
    ha₁not (Or.inr ⟨ha₁T', i, hiD, hiG⟩)
  let w : ι → Bool := fun i ↦ if i ∈ G a₁ \ R then z a₁ i else z a₀ i
  have hw0 : f w ∈ OnePoint.some '' nhdSet a₀ ∅ := by
    refine hGsub a₀ w fun i hi ↦ ?_
    have hnot : i ∉ G a₁ \ R := by
      intro hi1
      by_cases hiR : i ∈ R
      · exact (Finset.mem_sdiff.1 hi1).2 hiR
      · exact (Finset.disjoint_left.1 (hTdisj ha₀.1 ha₁T'.1 ha₁ne.symm))
          (Finset.mem_sdiff.2 ⟨hi, hiR⟩) hi1
    simp only [w, hnot, ite_false]
  have hw1 : f w ∈ OnePoint.some '' nhdSet a₁ ∅ := by
    refine hGsub a₁ w fun i hi ↦ ?_
    by_cases hiR : i ∈ R
    · have hnot : i ∉ G a₁ \ R := fun h ↦ (Finset.mem_sdiff.1 h).2 hiR
      simp only [w, hnot, ite_false]
      exact (ha₀.2 ⟨i, hiR⟩).trans (ha₁T'.2 ⟨i, hiR⟩).symm
    · have hmem : i ∈ G a₁ \ R := Finset.mem_sdiff.2 ⟨hi, hiR⟩
      simp only [w, hmem, ite_true]
  rcases hw0 with ⟨x₀, hx₀, hfx₀⟩
  rcases hw1 with ⟨x₁, hx₁, hfx₁⟩
  have hx01 : x₀ = x₁ := OnePoint.coe_injective (hfx₀.trans hfx₁.symm)
  subst hx01
  rcases hx₀ with h0 | ⟨n, _, rfl⟩
  · have hx0eq : x₀ = Psi.mad a₀ := mem_singleton_iff.1 h0
    subst hx0eq
    rcases hx₁ with h1 | ⟨_, _, hm⟩
    · exact ha₁ne (Psi.mad.inj (mem_singleton_iff.1 h1)).symm
    · exact Psi.noConfusion hm
  · have hagree : ∀ i ∈ H n, w i = z a₀ i := fun i hi ↦ by
      have hnot : i ∉ G a₁ \ R := ha₁disjD i (mem_iUnion.2 ⟨n, hi⟩)
      simp only [w, hnot, ite_false]
    have hfa0 : f (z a₀) = OnePoint.some (Psi.nat n) :=
      (hHdep n w (z a₀) hagree).1 hfx₀.symm
    rw [hfz a₀] at hfa0
    exact Psi.noConfusion (OnePoint.coe_injective hfa0)

end FranklinCompact

/-! ## 2. `βℕ` with two distinct non-principal ultrafilters identified -/

namespace BetaNatIdentifiedPair

/-- Multiples of `4` in `ℕ`. -/
def mod4Zero : Set ℕ := {n : ℕ | n % 4 = 0}

/-- Naturals congruent to `1` mod `4`. -/
def mod4One : Set ℕ := {n : ℕ | n % 4 = 1}

/-- Naturals congruent to `2` mod `4`. -/
def mod4Two : Set ℕ := {n : ℕ | n % 4 = 2}

/-- `{4k | k : ℕ}` is infinite. -/
theorem infinite_mod4Zero : mod4Zero.Infinite :=
  (infinite_range_of_injective (f := fun k : ℕ ↦ 4 * k) (fun _ _ h ↦ by dsimp at h; omega)).mono
    (by rintro _ ⟨k, rfl⟩; change (4 * k) % 4 = 0; omega)

/-- `{4k + 1 | k : ℕ}` is infinite. -/
theorem infinite_mod4One : mod4One.Infinite :=
  (infinite_range_of_injective (f := fun k : ℕ ↦ 4 * k + 1)
    (fun _ _ h ↦ by dsimp at h; omega)).mono
    (by rintro _ ⟨k, rfl⟩; change (4 * k + 1) % 4 = 1; omega)

/-- A fixed non-principal ultrafilter supported on `{4k | k : ℕ}`. -/
def pointP : Ultrafilter ℕ :=
  @Ultrafilter.of ℕ (cofinite ⊓ 𝓟 mod4Zero) infinite_mod4Zero.cofinite_inf_principal_neBot

/-- A fixed non-principal ultrafilter supported on `{4k + 1 | k : ℕ}`. -/
def pointQ : Ultrafilter ℕ :=
  @Ultrafilter.of ℕ (cofinite ⊓ 𝓟 mod4One) infinite_mod4One.cofinite_inf_principal_neBot

private theorem pointP_le_cofinite : (pointP : Filter ℕ) ≤ cofinite :=
  (@Ultrafilter.of_le ℕ (cofinite ⊓ 𝓟 mod4Zero)
    infinite_mod4Zero.cofinite_inf_principal_neBot).trans inf_le_left

private theorem pointQ_le_cofinite : (pointQ : Filter ℕ) ≤ cofinite :=
  (@Ultrafilter.of_le ℕ (cofinite ⊓ 𝓟 mod4One)
    infinite_mod4One.cofinite_inf_principal_neBot).trans inf_le_left

private theorem mod4Zero_mem_pointP : mod4Zero ∈ pointP :=
  (@Ultrafilter.of_le ℕ (cofinite ⊓ 𝓟 mod4Zero)
    infinite_mod4Zero.cofinite_inf_principal_neBot) (mem_inf_of_right (mem_principal_self _))

private theorem mod4One_mem_pointQ : mod4One ∈ pointQ :=
  (@Ultrafilter.of_le ℕ (cofinite ⊓ 𝓟 mod4One)
    infinite_mod4One.cofinite_inf_principal_neBot) (mem_inf_of_right (mem_principal_self _))

private theorem mod4Zero_notMem_pointQ : mod4Zero ∉ pointQ := by
  intro h
  obtain ⟨n, h0, h1⟩ := Ultrafilter.nonempty_of_mem (inter_mem h mod4One_mem_pointQ)
  change n % 4 = 0 at h0
  change n % 4 = 1 at h1
  omega

private theorem pointP_ne_pointQ : pointP ≠ pointQ :=
  fun h ↦ mod4Zero_notMem_pointQ (h ▸ mod4Zero_mem_pointP)

private theorem pointP_ne_pure (n : ℕ) : pointP ≠ pure n := by
  intro h
  have h1 : ({n}ᶜ : Set ℕ) ∈ pointP := pointP_le_cofinite (finite_singleton n).compl_mem_cofinite
  rw [h] at h1
  exact h1 rfl

private theorem pointQ_ne_pure (n : ℕ) : pointQ ≠ pure n := by
  intro h
  have h1 : ({n}ᶜ : Set ℕ) ∈ pointQ := pointQ_le_cofinite (finite_singleton n).compl_mem_cofinite
  rw [h] at h1
  exact h1 rfl

/-- Equivalence relation on `Ultrafilter ℕ` identifying only `pointP` and `pointQ`. -/
def pairSetoid : Setoid (Ultrafilter ℕ) where
  r u v := u = v ∨ (u = pointP ∧ v = pointQ) ∨ (u = pointQ ∧ v = pointP)
  iseqv :=
    { refl := fun _ ↦ Or.inl rfl
      symm := by
        rintro u v (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
        · exact Or.inl rfl
        · exact Or.inr (Or.inr ⟨rfl, rfl⟩)
        · exact Or.inr (Or.inl ⟨rfl, rfl⟩)
      trans := by
        rintro u v w (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) (rfl | ⟨h1, rfl⟩ | ⟨h1, rfl⟩)
        · exact Or.inl rfl
        · exact Or.inr (Or.inl ⟨h1, rfl⟩)
        · exact Or.inr (Or.inr ⟨h1, rfl⟩)
        · exact Or.inr (Or.inl ⟨rfl, rfl⟩)
        · exact False.elim (pointP_ne_pointQ h1.symm)
        · exact Or.inl rfl
        · exact Or.inr (Or.inr ⟨rfl, rfl⟩)
        · exact Or.inl rfl
        · exact False.elim (pointP_ne_pointQ h1) }

/-- The quotient of `βℕ` identifying `pointP` and `pointQ` (`Type 0`). -/
abbrev Space : Type := Quotient pairSetoid

/-- The quotient projection `βℕ → Space`. -/
def proj : Ultrafilter ℕ → Space := Quotient.mk pairSetoid

private theorem proj_surjective : Surjective proj := fun x ↦ Quotient.exists_rep x

/-- `Space` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `Space` is nonempty. -/
theorem nonempty_space : Nonempty Space := ⟨proj pointP⟩

private theorem proj_pointP_eq_pointQ : proj pointP = proj pointQ :=
  Quotient.sound (Or.inr (Or.inl ⟨rfl, rfl⟩))

private theorem proj_eq_iff {u v : Ultrafilter ℕ} :
    proj u = proj v ↔ u = v ∨ (u = pointP ∧ v = pointQ) ∨ (u = pointQ ∧ v = pointP) :=
  Quotient.eq (r := pairSetoid)

private theorem preimage_image_proj_of_saturated {U : Set (Ultrafilter ℕ)}
    (hsat : pointP ∈ U ↔ pointQ ∈ U) : proj ⁻¹' (proj '' U) = U := by
  ext v
  constructor
  · rintro ⟨u, hu, huv⟩
    rcases proj_eq_iff.1 huv with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact hu
    · exact hsat.1 hu
    · exact hsat.2 hu
  · intro hv
    exact ⟨v, hv, rfl⟩

private theorem isOpen_proj_image_of_saturated {U : Set (Ultrafilter ℕ)}
    (hUo : IsOpen U) (hsat : pointP ∈ U ↔ pointQ ∈ U) : IsOpen (proj '' U) := by
  have hq : IsQuotientMap proj := isQuotientMap_quotient_mk'
  rw [← hq.isOpen_preimage, preimage_image_proj_of_saturated hsat]
  exact hUo

private theorem isClopen_proj_image_of_saturated {U : Set (Ultrafilter ℕ)}
    (hUc : IsClopen U) (hsat : pointP ∈ U ↔ pointQ ∈ U) : IsClopen (proj '' U) := by
  refine ⟨?_, isOpen_proj_image_of_saturated hUc.isOpen hsat⟩
  rw [← isOpen_compl_iff]
  have hcompl : (proj '' U)ᶜ = proj '' Uᶜ := by
    ext x
    obtain ⟨u, rfl⟩ := Quotient.exists_rep x
    constructor
    · intro h
      refine ⟨u, fun hu ↦ h ⟨u, hu, rfl⟩, rfl⟩
    · rintro ⟨v, hv, hvu⟩ ⟨w, hw, hwu⟩
      have hvw : proj v = proj w := hvu.trans hwu.symm
      rcases proj_eq_iff.1 hvw with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact hv hw
      · exact hv (hsat.2 hw)
      · exact hv (hsat.1 hw)
  rw [hcompl]
  exact isOpen_proj_image_of_saturated hUc.isClosed.isOpen_compl hsat.not

/-- Helper: given distinct ultrafilters `u ≠ v`, pick `A ∈ u` with `A ∉ v`. -/
theorem exists_mem_notMem_of_ne {u v : Ultrafilter ℕ} (huv : u ≠ v) :
    ∃ A : Set ℕ, A ∈ u ∧ A ∉ v := by
  by_contra hall
  push Not at hall
  apply huv
  apply Ultrafilter.coe_injective
  ext A
  constructor
  · intro hAu
    exact hall A hAu
  · intro hAv
    by_contra hAnu
    exact (Ultrafilter.compl_mem_iff_notMem.1 (hall Aᶜ (Ultrafilter.compl_mem_iff_notMem.2 hAnu)))
      hAv

/-- The quotient `Space` is Hausdorff. -/
instance instT2SpaceSpace : T2Space Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨u, rfl⟩ := Quotient.exists_rep x
  obtain ⟨v, rfl⟩ := Quotient.exists_rep y
  have huv : u ≠ v := fun h ↦ hxy (congrArg proj h)
  by_cases hu : u = pointP ∨ u = pointQ
  · have hvp : v ≠ pointP := fun h ↦ hxy (by
      rcases hu with rfl | rfl
      · exact congrArg proj h.symm
      · exact (proj_pointP_eq_pointQ.symm.trans (congrArg proj h.symm)))
    have hvq : v ≠ pointQ := fun h ↦ hxy (by
      rcases hu with rfl | rfl
      · exact (proj_pointP_eq_pointQ.trans (congrArg proj h.symm))
      · exact congrArg proj h.symm)
    obtain ⟨Ap, hApv, hApp⟩ := exists_mem_notMem_of_ne hvp
    obtain ⟨Aq, hAqv, hAqq⟩ := exists_mem_notMem_of_ne hvq
    let A : Set ℕ := Ap ∩ Aq
    have hAv : A ∈ v := inter_mem hApv hAqv
    have hAp : A ∉ pointP := fun h ↦ hApp (mem_of_superset h inter_subset_left)
    have hAq : A ∉ pointQ := fun h ↦ hAqq (mem_of_superset h inter_subset_right)
    let V : Set (Ultrafilter ℕ) := {w | A ∈ w}
    have hsat : pointP ∈ V ↔ pointQ ∈ V := iff_of_false hAp hAq
    have hVclopen : IsClopen V := ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩
    have hprojV := isClopen_proj_image_of_saturated hVclopen hsat
    refine ⟨(proj '' V)ᶜ, proj '' V, hprojV.isClosed.isOpen_compl, hprojV.isOpen, ?_,
      ⟨v, hAv, rfl⟩, disjoint_compl_left⟩
    rintro ⟨w, hw, hwu⟩
    rcases proj_eq_iff.1 hwu with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · rcases hu with rfl | rfl
      · exact hAp hw
      · exact hAq hw
    · exact hAp hw
    · exact hAq hw
  · push Not at hu
    obtain ⟨Ap, hApu, hApp⟩ := exists_mem_notMem_of_ne hu.1
    obtain ⟨Aq, hAqu, hAqq⟩ := exists_mem_notMem_of_ne hu.2
    obtain ⟨Av, hAvu, hAvv⟩ := exists_mem_notMem_of_ne huv
    let A : Set ℕ := Ap ∩ Aq ∩ Av
    have hAu : A ∈ u := inter_mem (inter_mem hApu hAqu) hAvu
    have hAp : A ∉ pointP :=
      fun h ↦ hApp (mem_of_superset h (inter_subset_left.trans inter_subset_left))
    have hAq : A ∉ pointQ :=
      fun h ↦ hAqq (mem_of_superset h (inter_subset_left.trans inter_subset_right))
    have hAv : A ∉ v := fun h ↦ hAvv (mem_of_superset h inter_subset_right)
    let U : Set (Ultrafilter ℕ) := {w | A ∈ w}
    have hsat : pointP ∈ U ↔ pointQ ∈ U := iff_of_false hAp hAq
    have hUclopen : IsClopen U := ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩
    have hprojU := isClopen_proj_image_of_saturated hUclopen hsat
    refine ⟨proj '' U, (proj '' U)ᶜ, hprojU.isOpen, hprojU.isClosed.isOpen_compl,
      ⟨u, hAu, rfl⟩, ?_, disjoint_compl_right⟩
    rintro ⟨w, hw, hwv⟩
    rcases proj_eq_iff.1 hwv with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact hAv hw
    · exact hAp hw
    · exact hAq hw

/-- `Space` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- The quotient `Space` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := by
  let B : Set (Set Space) :=
    {W : Set Space | ∃ A : Set ℕ, (A ∈ pointP ↔ A ∈ pointQ) ∧
      W = proj '' {w : Ultrafilter ℕ | A ∈ w}}
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := B) ?_ ?_
  · rintro W ⟨A, hsat, rfl⟩
    exact isClopen_proj_image_of_saturated
      ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩ hsat
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro W ⟨A, hsat, rfl⟩
      exact isOpen_proj_image_of_saturated (ultrafilter_isOpen_basic A) hsat
    · intro x W hxW hWo
      obtain ⟨u, rfl⟩ := Quotient.exists_rep x
      have hpre : IsOpen (proj ⁻¹' W) := hWo.preimage continuous_quotient_mk'
      by_cases hu : u = pointP ∨ u = pointQ
      · have hpW : pointP ∈ proj ⁻¹' W := by
          rcases hu with rfl | rfl
          · exact hxW
          · change proj pointP ∈ W; rw [proj_pointP_eq_pointQ]; exact hxW
        have hqW : pointQ ∈ proj ⁻¹' W := by
          rcases hu with rfl | rfl
          · change proj pointQ ∈ W; rw [← proj_pointP_eq_pointQ]; exact hxW
          · exact hxW
        obtain ⟨_, ⟨Ap, rfl⟩, hApp, hApW⟩ :=
          ultrafilterBasis_is_basis.mem_nhds_iff.1 (hpre.mem_nhds hpW)
        obtain ⟨_, ⟨Aq, rfl⟩, hAqq, hAqW⟩ :=
          ultrafilterBasis_is_basis.mem_nhds_iff.1 (hpre.mem_nhds hqW)
        let A : Set ℕ := Ap ∪ Aq
        have hAp : A ∈ pointP := mem_of_superset hApp subset_union_left
        have hAq : A ∈ pointQ := mem_of_superset hAqq subset_union_right
        refine ⟨proj '' {w | A ∈ w}, ⟨A, iff_of_true hAp hAq, rfl⟩,
          ⟨u, by rcases hu with rfl | rfl <;> assumption, rfl⟩, ?_⟩
        rintro _ ⟨w, hw, rfl⟩
        rcases Ultrafilter.union_mem_iff.1 hw with h1 | h2
        · exact hApW h1
        · exact hAqW h2
      · push Not at hu
        obtain ⟨_, ⟨A₀, rfl⟩, hA₀u, hA₀W⟩ :=
          ultrafilterBasis_is_basis.mem_nhds_iff.1 (hpre.mem_nhds hxW)
        obtain ⟨Ap, hApu, hApp⟩ := exists_mem_notMem_of_ne hu.1
        obtain ⟨Aq, hAqu, hAqq⟩ := exists_mem_notMem_of_ne hu.2
        let A : Set ℕ := A₀ ∩ Ap ∩ Aq
        have hAu : A ∈ u := inter_mem (inter_mem hA₀u hApu) hAqu
        have hAp : A ∉ pointP :=
          fun h ↦ hApp (mem_of_superset h (inter_subset_left.trans inter_subset_right))
        have hAq : A ∉ pointQ := fun h ↦ hAqq (mem_of_superset h inter_subset_right)
        refine ⟨proj '' {w | A ∈ w}, ⟨A, iff_of_false hAp hAq, rfl⟩, ⟨u, hAu, rfl⟩, ?_⟩
        rintro _ ⟨w, hw, rfl⟩
        exact hA₀W (mem_of_superset hw (inter_subset_left.trans inter_subset_left))

/-- The quotient `Space` is separable. -/
theorem separableSpace : SeparableSpace Space :=
  have := StoneCechNaturals.separableSpace
  proj_surjective.denseRange.separableSpace continuous_quotient_mk'

/-- The quotient `Space` contains a copy of `βℕ` (supported on `{4k + 2 | k : ℕ}`). -/
theorem containsBetaNat : ContainsBetaNat Space := by
  let q : ℕ → ℕ := fun n ↦ 4 * n + 2
  have hq_inj : Injective q := fun a b h ↦ by dsimp [q] at h; omega
  let e : Ultrafilter ℕ → Space := fun u ↦ proj (u.map q)
  have he_cont : Continuous e :=
    continuous_quotient_mk'.comp (StoneCechNaturals.continuous_map_nat q)
  have hmem2 : ∀ u : Ultrafilter ℕ, mod4Two ∈ u.map q := fun u ↦
    Ultrafilter.mem_map.2 (mem_of_superset univ_mem fun n _ ↦ by change (4 * n + 2) % 4 = 2; omega)
  have hneP : ∀ u : Ultrafilter ℕ, u.map q ≠ pointP := fun u h ↦ by
    obtain ⟨n, h2, h0⟩ := Ultrafilter.nonempty_of_mem (inter_mem (h ▸ hmem2 u) mod4Zero_mem_pointP)
    change n % 4 = 2 at h2; change n % 4 = 0 at h0; omega
  have hneQ : ∀ u : Ultrafilter ℕ, u.map q ≠ pointQ := fun u h ↦ by
    obtain ⟨n, h2, h1⟩ := Ultrafilter.nonempty_of_mem (inter_mem (h ▸ hmem2 u) mod4One_mem_pointQ)
    change n % 4 = 2 at h2; change n % 4 = 1 at h1; omega
  have he_inj : Injective e := by
    intro u v huv
    rcases proj_eq_iff.1 huv with hEq | ⟨hP, _⟩ | ⟨hQ, _⟩
    · obtain ⟨r, hr⟩ := hq_inj.hasLeftInverse
      have hmap := congrArg (Ultrafilter.map r) hEq
      simpa only [Ultrafilter.map_map, hr.comp_eq_id, Ultrafilter.map_id] using hmap
    · exact False.elim (hneP u hP)
    · exact False.elim (hneQ u hQ)
  exact ⟨⟨e, (he_cont.isClosedEmbedding he_inj).isEmbedding⟩⟩

/-- Helper: if `proj ∘ u` converges to `proj pointP` for an injective sequence
`u : ℕ → Ultrafilter ℕ`, then a subsequence converges to `pointP` or `pointQ`. -/
private theorem not_injective_tendsto_proj_pointP {u : ℕ → Ultrafilter ℕ} (hu_inj : Injective u)
    (htend : Tendsto (proj ∘ u) atTop (𝓝 (proj pointP))) : False := by
  let S₁ : Set ℕ := {n : ℕ | mod4Zero ∈ u n}
  let S₂ : Set ℕ := {n : ℕ | mod4Zero ∉ u n}
  have hsplit : S₁.Infinite ∨ S₂.Infinite := by
    by_contra h
    push Not at h
    have huniv : (Set.univ : Set ℕ) ⊆ S₁ ∪ S₂ := fun n _ ↦ by
      by_cases hn : mod4Zero ∈ u n
      · exact Or.inl hn
      · exact Or.inr hn
    exact infinite_univ ((h.1.union h.2).subset huniv)
  rcases hsplit with h1 | h2
  · let φ : ℕ → ℕ := Nat.nth (· ∈ S₁)
    have hφ_mono : StrictMono φ := Nat.nth_strictMono h1
    have hφ_mem : ∀ k, mod4Zero ∈ u (φ k) := Nat.nth_mem_of_infinite h1
    have htendP : Tendsto (u ∘ φ) atTop (𝓝 pointP) := by
      rw [tendsto_nhds]
      intro W hWo hpW
      obtain ⟨_, ⟨A, rfl⟩, hAp, hAW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 (hWo.mem_nhds hpW)
      let B : Set ℕ := (A ∩ mod4Zero) ∪ mod4Zeroᶜ
      have hBp : B ∈ pointP :=
        mem_of_superset (inter_mem hAp mod4Zero_mem_pointP) subset_union_left
      have hBq : B ∈ pointQ :=
        mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 mod4Zero_notMem_pointQ)
          subset_union_right
      have hopen : IsOpen (proj '' {w : Ultrafilter ℕ | B ∈ w}) :=
        isOpen_proj_image_of_saturated (ultrafilter_isOpen_basic B) (iff_of_true hBp hBq)
      have hmem : proj pointP ∈ proj '' {w : Ultrafilter ℕ | B ∈ w} := ⟨pointP, hBp, rfl⟩
      have hev : ∀ᶠ k in atTop, proj (u (φ k)) ∈ proj '' {w : Ultrafilter ℕ | B ∈ w} :=
        (tendsto_nhds.1 (htend.comp hφ_mono.tendsto_atTop)) _ hopen hmem
      refine hev.mono fun k hk ↦ ?_
      have hBuk : B ∈ u (φ k) := by
        have hpre : u (φ k) ∈ proj ⁻¹' (proj '' {w | B ∈ w}) := hk
        rwa [preimage_image_proj_of_saturated (iff_of_true hBp hBq)] at hpre
      have hAuk : A ∈ u (φ k) := by
        refine mem_of_superset (inter_mem hBuk (hφ_mem k)) ?_
        rintro n ⟨(⟨hnA, _⟩ | hnc), hn0⟩
        · exact hnA
        · exact False.elim (hnc hn0)
      exact hAW hAuk
    exact StoneCechNaturals.not_injective_of_tendsto htendP (hu_inj.comp hφ_mono.injective)
  · let φ : ℕ → ℕ := Nat.nth (· ∈ S₂)
    have hφ_mono : StrictMono φ := Nat.nth_strictMono h2
    have hφ_mem : ∀ k, mod4Zeroᶜ ∈ u (φ k) := fun k ↦
      Ultrafilter.compl_mem_iff_notMem.2 (Nat.nth_mem_of_infinite h2 k)
    have htendQ : Tendsto (u ∘ φ) atTop (𝓝 pointQ) := by
      rw [tendsto_nhds]
      intro W hWo hqW
      obtain ⟨_, ⟨A, rfl⟩, hAq, hAW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 (hWo.mem_nhds hqW)
      let B : Set ℕ := (A ∩ mod4Zeroᶜ) ∪ mod4Zero
      have hBp : B ∈ pointP := mem_of_superset mod4Zero_mem_pointP subset_union_right
      have hBq : B ∈ pointQ :=
        mem_of_superset (inter_mem hAq (Ultrafilter.compl_mem_iff_notMem.2 mod4Zero_notMem_pointQ))
          subset_union_left
      have hopen : IsOpen (proj '' {w : Ultrafilter ℕ | B ∈ w}) :=
        isOpen_proj_image_of_saturated (ultrafilter_isOpen_basic B) (iff_of_true hBp hBq)
      have hmem : proj pointP ∈ proj '' {w : Ultrafilter ℕ | B ∈ w} := ⟨pointP, hBp, rfl⟩
      have hev : ∀ᶠ k in atTop, proj (u (φ k)) ∈ proj '' {w : Ultrafilter ℕ | B ∈ w} :=
        (tendsto_nhds.1 (htend.comp hφ_mono.tendsto_atTop)) _ hopen hmem
      refine hev.mono fun k hk ↦ ?_
      have hBuk : B ∈ u (φ k) := by
        have hpre : u (φ k) ∈ proj ⁻¹' (proj '' {w | B ∈ w}) := hk
        rwa [preimage_image_proj_of_saturated (iff_of_true hBp hBq)] at hpre
      have hAuk : A ∈ u (φ k) := by
        refine mem_of_superset (inter_mem hBuk (hφ_mem k)) ?_
        rintro n ⟨(⟨hnA, _⟩ | hn0), hnc⟩
        · exact hnA
        · exact False.elim (hnc hn0)
      exact hAW hAuk
    exact StoneCechNaturals.not_injective_of_tendsto htendQ (hu_inj.comp hφ_mono.injective)

/-- `Space` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence : ¬HasNontrivialConvergentSequence Space := by
  classical
  rintro ⟨⟨f, y, hinj, hftend⟩⟩
  obtain ⟨N₀, hN₀⟩ : ∃ N₀ : ℕ, ∀ n ≥ N₀, f n ≠ proj pointP := by
    by_cases hex : ∃ n₀ : ℕ, f n₀ = proj pointP
    · obtain ⟨n₀, hn₀⟩ := hex
      exact ⟨n₀ + 1, fun n hn heq ↦ by have := hinj (heq.trans hn₀.symm); omega⟩
    · push Not at hex
      exact ⟨0, fun n _ ↦ hex n⟩
  let g : ℕ → Space := fun n ↦ f (n + N₀)
  have hginj : Injective g := fun a b h ↦ by have := hinj h; omega
  have hgtend : Tendsto g atTop (𝓝 y) := hftend.comp (tendsto_add_atTop_nat N₀)
  choose u hu using fun n : ℕ ↦ Quotient.exists_rep (g n)
  have hu_inj : Injective u := fun a b h ↦
    hginj ((hu a).symm.trans ((congrArg proj h).trans (hu b)))
  have hcomp : proj ∘ u = g := funext hu
  by_cases hy : y = proj pointP
  · rw [hy, ← hcomp] at hgtend
    exact not_injective_tendsto_proj_pointP hu_inj hgtend
  · obtain ⟨v, rfl⟩ := Quotient.exists_rep y
    have hvp : v ≠ pointP := fun h ↦ hy (congrArg proj h)
    have hvq : v ≠ pointQ := fun h ↦ hy ((congrArg proj h).trans proj_pointP_eq_pointQ.symm)
    have htendV : Tendsto u atTop (𝓝 v) := by
      rw [tendsto_nhds]
      intro W hWo hvW
      obtain ⟨_, ⟨A₀, rfl⟩, hA₀v, hA₀W⟩ :=
        ultrafilterBasis_is_basis.mem_nhds_iff.1 (hWo.mem_nhds hvW)
      obtain ⟨Ap, hApv, hApp⟩ := exists_mem_notMem_of_ne hvp
      obtain ⟨Aq, hAqv, hAqq⟩ := exists_mem_notMem_of_ne hvq
      let A : Set ℕ := A₀ ∩ Ap ∩ Aq
      have hAv : A ∈ v := inter_mem (inter_mem hA₀v hApv) hAqv
      have hAp : A ∉ pointP :=
        fun h ↦ hApp (mem_of_superset h (inter_subset_left.trans inter_subset_right))
      have hAq : A ∉ pointQ := fun h ↦ hAqq (mem_of_superset h inter_subset_right)
      have hopen : IsOpen (proj '' {w : Ultrafilter ℕ | A ∈ w}) :=
        isOpen_proj_image_of_saturated (ultrafilter_isOpen_basic A) (iff_of_false hAp hAq)
      have hev : ∀ᶠ n in atTop, g n ∈ proj '' {w : Ultrafilter ℕ | A ∈ w} :=
        (tendsto_nhds.1 hgtend) _ hopen ⟨v, hAv, rfl⟩
      refine hev.mono fun n hn ↦ ?_
      have hpre : u n ∈ proj ⁻¹' (proj '' {w | A ∈ w}) := by
        have hgun : proj (u n) = g n := hu n
        change proj (u n) ∈ (proj '' {w | A ∈ w} : Set Space)
        rw [hgun]
        exact hn
      rw [preimage_image_proj_of_saturated (iff_of_false hAp hAq)] at hpre
      exact hA₀W (mem_of_superset hpre (inter_subset_left.trans inter_subset_left))
    exact StoneCechNaturals.not_injective_of_tendsto htendV hu_inj

/-- Helper: unit-interval decaying function on `ℕ` supported on `S`. -/
private def decayingUnit (S : Set ℕ) (n : ℕ) : I :=
  open Classical in
  ⟨if n ∈ S then 1 / ((n : ℝ) + 1) else 0, by
    split_ifs
    · exact ⟨by positivity,
        div_le_one_of_le₀ (by linarith [Nat.cast_nonneg (α := ℝ) n]) (by positivity)⟩
    · exact ⟨le_rfl, zero_le_one⟩⟩

/-- Helper: continuous function on `βℕ` supported on `S ⊆ ℕ` decaying like `1 / (n + 1)` and
vanishing at every non-principal ultrafilter. -/
private def decayingExt (S : Set ℕ) : Ultrafilter ℕ → ℝ :=
  fun u ↦ ((Ultrafilter.extend (decayingUnit S) u : I) : ℝ)

private theorem continuous_decayingExt (S : Set ℕ) : Continuous (decayingExt S) :=
  continuous_subtypeVal.comp (continuous_ultrafilter_extend (decayingUnit S))

private theorem decayingExt_pure (S : Set ℕ) (n : ℕ) :
    decayingExt S (pure n) = (decayingUnit S n : ℝ) := by
  dsimp only [decayingExt]
  have h : Ultrafilter.extend (decayingUnit S) (pure n) = decayingUnit S n :=
    congrFun (ultrafilter_extend_extends (decayingUnit S)) n
  exact congrArg Subtype.val h

private theorem decayingExt_eq_zero_of_compl_mem {S : Set ℕ} {u : Ultrafilter ℕ}
    (hu : Sᶜ ∈ u) : decayingExt S u = 0 := by
  classical
  have hcl : u ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' Sᶜ) := by
    rw [mem_closure_iff_nhds]
    intro W hW
    obtain ⟨_, ⟨B, rfl⟩, hBu, hBW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hW
    obtain ⟨n, hnB, hnSc⟩ := Ultrafilter.nonempty_of_mem (inter_mem hBu hu)
    exact ⟨pure n, hBW (by simpa using hnB), ⟨n, hnSc, rfl⟩⟩
  have hEqOn : EqOn (decayingExt S) 0 ((pure : ℕ → Ultrafilter ℕ) '' Sᶜ) := by
    rintro _ ⟨n, hnSc, rfl⟩
    rw [decayingExt_pure]
    change (if n ∈ S then 1 / ((n : ℝ) + 1) else 0) = 0
    exact ite_eq_right_iff.2 fun hnS ↦ False.elim (hnSc hnS)
  exact hEqOn.closure (continuous_decayingExt S) continuous_const hcl

private theorem decayingExt_eq_zero_of_le_cofinite {S : Set ℕ} {u : Ultrafilter ℕ}
    (hu : (u : Filter ℕ) ≤ cofinite) : decayingExt S u = 0 := by
  classical
  have hnonneg : 0 ≤ decayingExt S u := (Ultrafilter.extend (decayingUnit S) u : I).property.1
  have hle_all : ∀ ε : ℝ, 0 < ε → decayingExt S u ≤ ε := by
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    let T : Set ℕ := {n : ℕ | N ≤ n}
    have hTcf : T ∈ cofinite := by
      have hfin : Tᶜ.Finite := (finite_lt_nat N).subset fun n (hn : ¬N ≤ n) ↦ lt_of_not_ge hn
      simpa only [compl_compl] using hfin.compl_mem_cofinite
    have hTu : T ∈ u := hu hTcf
    have hcl : u ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' T) := by
      rw [mem_closure_iff_nhds]
      intro W hW
      obtain ⟨_, ⟨B, rfl⟩, hBu, hBW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hW
      obtain ⟨n, hnB, hnT⟩ := Ultrafilter.nonempty_of_mem (inter_mem hBu hTu)
      exact ⟨pure n, hBW (by simpa using hnB), ⟨n, hnT, rfl⟩⟩
    have hclosed : IsClosed {w : Ultrafilter ℕ | decayingExt S w ≤ ε} :=
      isClosed_le (continuous_decayingExt S) continuous_const
    have hsub : (pure : ℕ → Ultrafilter ℕ) '' T ⊆ {w : Ultrafilter ℕ | decayingExt S w ≤ ε} := by
      rintro _ ⟨n, hnT, rfl⟩
      change decayingExt S (pure n) ≤ ε
      rw [decayingExt_pure]
      change (if n ∈ S then 1 / ((n : ℝ) + 1) else 0) ≤ ε
      split_ifs
      · have hle : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
          one_div_le_one_div_of_le (Nat.cast_add_one_pos N)
            (by exact_mod_cast Nat.add_le_add_right hnT 1)
        exact hle.trans hN.le
      · exact hε.le
    exact closure_minimal hsub hclosed hcl
  apply le_antisymm _ hnonneg
  by_contra hpos
  have hgt : 0 < decayingExt S u := lt_of_not_ge hpos
  linarith [hle_all (decayingExt S u / 2) (half_pos hgt)]

/-- `Space` is not an F-space: decaying functions supported on `mod4Zero` and `mod4One` descend to
`Space` with disjoint cozero sets whose closures both contain `proj pointP = proj pointQ`. -/
theorem not_fSpace : ¬FSpace Space := by
  classical
  intro ⟨hF⟩
  have hf_resp : ∀ u v : Ultrafilter ℕ, pairSetoid.r u v →
      decayingExt mod4Zero u = decayingExt mod4Zero v := by
    rintro u v (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · rw [decayingExt_eq_zero_of_le_cofinite pointP_le_cofinite,
        decayingExt_eq_zero_of_le_cofinite pointQ_le_cofinite]
    · rw [decayingExt_eq_zero_of_le_cofinite pointQ_le_cofinite,
        decayingExt_eq_zero_of_le_cofinite pointP_le_cofinite]
  have hg_resp : ∀ u v : Ultrafilter ℕ, pairSetoid.r u v →
      decayingExt mod4One u = decayingExt mod4One v := by
    rintro u v (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · rw [decayingExt_eq_zero_of_le_cofinite pointP_le_cofinite,
        decayingExt_eq_zero_of_le_cofinite pointQ_le_cofinite]
    · rw [decayingExt_eq_zero_of_le_cofinite pointQ_le_cofinite,
        decayingExt_eq_zero_of_le_cofinite pointP_le_cofinite]
  have hq : IsQuotientMap proj := isQuotientMap_quotient_mk'
  let f : C(Space, ℝ) :=
    ⟨Quotient.lift (decayingExt mod4Zero) hf_resp,
      hq.continuous_iff.2 (continuous_decayingExt mod4Zero)⟩
  let g : C(Space, ℝ) :=
    ⟨Quotient.lift (decayingExt mod4One) hg_resp,
      hq.continuous_iff.2 (continuous_decayingExt mod4One)⟩
  have hdisj : Disjoint {x : Space | f x ≠ 0} {x : Space | g x ≠ 0} := by
    rw [disjoint_left]
    intro x hfx hgx
    obtain ⟨u, rfl⟩ := Quotient.exists_rep x
    have h0 : mod4Zero ∈ u := by
      by_contra hnot
      exact hfx (decayingExt_eq_zero_of_compl_mem (Ultrafilter.compl_mem_iff_notMem.2 hnot))
    have h1 : mod4One ∈ u := by
      by_contra hnot
      exact hgx (decayingExt_eq_zero_of_compl_mem (Ultrafilter.compl_mem_iff_notMem.2 hnot))
    obtain ⟨n, hn0, hn1⟩ := Ultrafilter.nonempty_of_mem (inter_mem h0 h1)
    change n % 4 = 0 at hn0; change n % 4 = 1 at hn1; omega
  have hcl_disj := hF f g hdisj
  have hp_cl : proj pointP ∈ closure {x : Space | f x ≠ 0} := by
    have hp : pointP ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' mod4Zero) := by
      rw [mem_closure_iff_nhds]
      intro W hW
      obtain ⟨_, ⟨B, rfl⟩, hBp, hBW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hW
      obtain ⟨n, hnB, hn0⟩ := Ultrafilter.nonempty_of_mem (inter_mem hBp mod4Zero_mem_pointP)
      exact ⟨pure n, hBW (by simpa using hnB), ⟨n, hn0, rfl⟩⟩
    have himg := image_closure_subset_closure_image continuous_quotient_mk'
      (mem_image_of_mem proj hp)
    refine closure_mono ?_ himg
    rintro _ ⟨_, ⟨n, hn0, rfl⟩, rfl⟩
    change decayingExt mod4Zero (pure n) ≠ 0
    rw [decayingExt_pure]
    change (if n ∈ mod4Zero then 1 / ((n : ℝ) + 1) else 0) ≠ 0
    rw [ite_eq_left_iff.2 fun h ↦ False.elim (h hn0)]
    positivity
  have hq_cl : proj pointQ ∈ closure {x : Space | g x ≠ 0} := by
    have hq' : pointQ ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' mod4One) := by
      rw [mem_closure_iff_nhds]
      intro W hW
      obtain ⟨_, ⟨B, rfl⟩, hBq, hBW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hW
      obtain ⟨n, hnB, hn1⟩ := Ultrafilter.nonempty_of_mem (inter_mem hBq mod4One_mem_pointQ)
      exact ⟨pure n, hBW (by simpa using hnB), ⟨n, hn1, rfl⟩⟩
    have himg := image_closure_subset_closure_image continuous_quotient_mk'
      (mem_image_of_mem proj hq')
    refine closure_mono ?_ himg
    rintro _ ⟨_, ⟨n, hn1, rfl⟩, rfl⟩
    change decayingExt mod4One (pure n) ≠ 0
    rw [decayingExt_pure]
    change (if n ∈ mod4One then 1 / ((n : ℝ) + 1) else 0) ≠ 0
    rw [ite_eq_left_iff.2 fun h ↦ False.elim (h hn1)]
    positivity
  rw [← proj_pointP_eq_pointQ] at hq_cl
  exact (disjoint_left.1 hcl_disj) hp_cl hq_cl

/-- `Space` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum : ¬(#Space ≤ 𝔠) :=
  have := containsBetaNat
  CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum

/-- `Space` is not countable. -/
theorem not_countable : ¬Countable Space := fun _ ↦
  not_cardinalityAtMostContinuum (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- `Space` is not finite. -/
theorem not_finite : ¬Finite Space := fun _ ↦ not_countable inferInstance

/-- `Space` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  have : Infinite Space := not_finite_iff_infinite.1 not_finite
  inferInstance

/-- `Space` has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  have := separableSpace
  CompactHausdorff.separable_regular_weightAtMostContinuum

/-- `Space` satisfies the countable chain condition. -/
theorem countableChainCondition :
    ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := separableSpace
  countableChainCondition_of_separableSpace

/-- `Space` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space :=
  have := containsBetaNat
  CompactHausdorff.containsBetaNat_not_countablyTight

/-- `Space` is not sequential. -/
theorem not_sequentialSpace : ¬SequentialSpace Space := fun _ ↦
  not_countablyTightSpace CompactHausdorff.sequential_countablyTight

/-- `Space` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace Space := fun _ ↦
  not_sequentialSpace inferInstance

/-- `Space` is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := fun _ ↦
  not_frechetUrysohnSpace inferInstance

/-- `Space` is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace Space := fun _ ↦
  not_firstCountableTopology inferInstance

/-- `Space` is not sequentially compact. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace Space :=
  have := containsBetaNat
  CompactHausdorff.containsBetaNat_t2_not_seqCompact

/-- `Space` is not radial. -/
theorem not_radialSpace : ¬RadialSpace Space := fun h ↦
  have := h
  not_seqCompactSpace CompactHausdorff.radial_compact_t2_seqCompact

/-- `Space` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Space :=
  have := containsBetaNat
  CompactHausdorff.containsBetaNat_not_completelyNormal

/-- `Space` is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace Space := fun _ ↦
  not_completelyNormalSpace inferInstance

/-- `Space` is not hereditarily paracompact. -/
theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace Space := fun h ↦
  have := h
  not_completelyNormalSpace CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

/-- `Space` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace Space := fun h ↦
  have := h
  not_countablyTightSpace CompactHausdorff.hereditarilySeparable_countablyTight

/-- `Space` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := fun _ ↦
  not_seqCompactSpace CompactHausdorff.compact_t2_scattered_seqCompact

/-- `Space` is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space := fun _ ↦
  not_fSpace CompactHausdorff.extremallyDisconnected_fSpace

/-- `Space` is not linearly orderable. -/
theorem not_linearlyOrderable :
    ¬∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder := fun h ↦
  not_radialSpace (CompactHausdorff.linearlyOrderable_radial h)

/-- `Space` is not dyadic. -/
theorem not_dyadicSpace : ¬DyadicSpace Space := fun h ↦
  have := h
  not_hasNontrivialConvergentSequence
    (CompactHausdorff.dyadic_infinite_hasNontrivialConvergentSequence not_finite)

/-- `Space` is not Corson compact. -/
theorem not_corsonCompactSpace : ¬CorsonCompactSpace Space := fun h ↦
  have := h
  not_frechetUrysohnSpace CompactHausdorff.corsonCompact_frechetUrysohn

/-- `Space` is not Eberlein compact. -/
theorem not_eberleinCompactSpace : ¬EberleinCompactSpace Space := fun h ↦
  have := h
  not_corsonCompactSpace CompactHausdorff.eberleinCompact_corsonCompact

/-- `Space` is not preconnected (`{proj (pure 0)}` is nontrivial clopen). -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  intro h
  have hsat :
      pointP ∈ ({pure 0} : Set (Ultrafilter ℕ)) ↔ pointQ ∈ ({pure 0} : Set (Ultrafilter ℕ)) :=
    iff_of_false (pointP_ne_pure 0) (pointQ_ne_pure 0)
  have h0clopen : IsClopen ({pure 0} : Set (Ultrafilter ℕ)) := by
    have hEq : ({pure 0} : Set (Ultrafilter ℕ)) = {u | ({0} : Set ℕ) ∈ u} := by
      ext u
      simp only [mem_singleton_iff, mem_ofPred_eq]
      constructor
      · rintro rfl; exact mem_singleton 0
      · intro hu; exact Ultrafilter.eq_of_le (Filter.le_pure_iff.2 hu)
    rw [hEq]
    exact ⟨ultrafilter_isClosed_basic {0}, ultrafilter_isOpen_basic {0}⟩
  have hclopen := isClopen_proj_image_of_saturated h0clopen hsat
  rcases isClopen_iff.1 hclopen with h0 | h1
  · exact (Set.Nonempty.image proj (singleton_nonempty _)).ne_empty h0
  · have hmem : proj pointP ∈ proj '' ({pure 0} : Set (Ultrafilter ℕ)) := h1.symm ▸ mem_univ _
    rcases hmem with ⟨u, hu, hup⟩
    rw [mem_singleton_iff.1 hu] at hup
    rcases proj_eq_iff.1 hup with hEq | ⟨hP, _⟩ | ⟨hQ, _⟩
    · exact pointP_ne_pure 0 hEq.symm
    · exact pointP_ne_pure 0 hP.symm
    · exact pointQ_ne_pure 0 hQ.symm

end BetaNatIdentifiedPair

/-! ## 3. Connected compact F-space `β[0, ∞) \ [0, ∞)` -/

namespace BetaHalfLineRemainder

/-- The closed half-line `[0, ∞)` in `Type 0`. -/
abbrev HalfLine : Type := Set.Ici (0 : ℝ)

/-- Helper: cutoff function on `HalfLine` equal to `0` at `x` and `1` for `t ≥ x + 1`. -/
private def cutoff (x : HalfLine) (t : HalfLine) : I :=
  Set.projIcc (0 : ℝ) 1 zero_le_one (t.val - x.val)

private theorem continuous_cutoff (x : HalfLine) : Continuous (cutoff x) :=
  continuous_projIcc.comp (continuous_subtypeVal.sub continuous_const)

/-- The compact bounded initial segment `[0, r]` in `HalfLine`. -/
private def boundedSeg (r : ℝ) : Set HalfLine := {t : HalfLine | t.val ≤ r}

private theorem isCompact_boundedSeg (r : ℝ) : IsCompact (boundedSeg r) := by
  have hEq : boundedSeg r = Subtype.val ⁻¹' Icc (0 : ℝ) r := by
    ext t
    simp only [boundedSeg, mem_ofPred_eq, mem_preimage, mem_Icc]
    exact ⟨fun h ↦ ⟨t.property, h⟩, fun h ↦ h.2⟩
  rw [hEq]
  exact isClosed_Ici.isClosedEmbedding_subtypeVal.isCompact_preimage isCompact_Icc

/-- `range stoneCechUnit` is open in `StoneCech HalfLine`. -/
theorem isOpen_range_stoneCechUnit :
    IsOpen (range (stoneCechUnit : HalfLine → StoneCech HalfLine)) := by
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨x, rfl⟩
  let Φ : StoneCech HalfLine → I := stoneCechExtend (continuous_cutoff x)
  have hΦ : Continuous Φ := continuous_stoneCechExtend (continuous_cutoff x)
  let W : Set (StoneCech HalfLine) := {z | (Φ z : ℝ) < 1}
  have hWo : IsOpen W := isOpen_lt (continuous_subtypeVal.comp hΦ) continuous_const
  have hxW : stoneCechUnit x ∈ W := by
    change ((stoneCechExtend (continuous_cutoff x) (stoneCechUnit x) : I) : ℝ) < 1
    rw [stoneCechExtend_stoneCechUnit]
    change (Set.projIcc (0 : ℝ) 1 zero_le_one (x.val - x.val) : ℝ) < 1
    rw [sub_self, Set.projIcc_left]
    exact zero_lt_one
  refine ⟨W, ?_, hWo, hxW⟩
  intro z hzW
  have hKclosed : IsClosed (stoneCechUnit '' boundedSeg (x.val + 1)) :=
    ((isCompact_boundedSeg (x.val + 1)).image continuous_stoneCechUnit).isClosed
  suffices hzK : z ∈ stoneCechUnit '' boundedSeg (x.val + 1) by
    rcases hzK with ⟨t, _, rfl⟩
    exact ⟨t, rfl⟩
  rw [← hKclosed.closure_eq, mem_closure_iff]
  intro U hUo hzU
  obtain ⟨_, ⟨htU, htW⟩, ⟨t, rfl⟩⟩ := denseRange_stoneCechUnit.inter_open_nonempty (U ∩ W)
    (hUo.inter hWo) ⟨z, hzU, hzW⟩
  refine ⟨stoneCechUnit t, htU, t, ?_, rfl⟩
  change t.val ≤ x.val + 1
  by_contra hgt
  have hle : (1 : ℝ) ≤ t.val - x.val := by linarith
  have hval : (Φ (stoneCechUnit t) : ℝ) = 1 := by
    change ((stoneCechExtend (continuous_cutoff x) (stoneCechUnit t) : I) : ℝ) = 1
    rw [stoneCechExtend_stoneCechUnit]
    change (Set.projIcc (0 : ℝ) 1 zero_le_one (t.val - x.val) : ℝ) = 1
    rw [Set.projIcc_of_right_le zero_le_one hle]
  have hlt : (Φ (stoneCechUnit t) : ℝ) < 1 := htW
  linarith

/-- The Stone–Čech remainder `β[0, ∞) \ [0, ∞)` in `Type 0`. -/
abbrev Space : Type := ↥((range (stoneCechUnit : HalfLine → StoneCech HalfLine))ᶜ)

/-- `β[0, ∞) \ [0, ∞)` is compact (a closed subspace of `StoneCech HalfLine`). -/
instance instCompactSpaceSpace : CompactSpace Space :=
  isCompact_iff_compactSpace.1 isOpen_range_stoneCechUnit.isClosed_compl.isCompact

/-- `β[0, ∞) \ [0, ∞)` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `β[0, ∞) \ [0, ∞)` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- Helper: the tail closures `K n := closure (stoneCechUnit '' {t | n ≤ t})` in
`StoneCech HalfLine`. -/
private def tailHull (n : ℕ) : Set (StoneCech HalfLine) :=
  closure (stoneCechUnit '' {t : HalfLine | (n : ℝ) ≤ t.val})

/-- The remainder `(range stoneCechUnit)ᶜ` equals the decreasing intersection `⋂ n, tailHull n`. -/
private theorem compl_range_eq_iInter_tailHull :
    (range (stoneCechUnit : HalfLine → StoneCech HalfLine))ᶜ = ⋂ n : ℕ, tailHull n := by
  ext z
  simp only [mem_compl_iff, mem_iInter]
  constructor
  · intro hz n
    rw [tailHull, mem_closure_iff]
    intro U hUo hzU
    have hKclosed : IsClosed (stoneCechUnit '' boundedSeg (n : ℝ)) :=
      ((isCompact_boundedSeg (n : ℝ)).image continuous_stoneCechUnit).isClosed
    have hzK : z ∉ stoneCechUnit '' boundedSeg (n : ℝ) := fun ⟨t, _, ht⟩ ↦ hz ⟨t, ht⟩
    obtain ⟨_, ⟨htU, htK⟩, ⟨t, rfl⟩⟩ := denseRange_stoneCechUnit.inter_open_nonempty
      (U ∩ (stoneCechUnit '' boundedSeg (n : ℝ))ᶜ) (hUo.inter hKclosed.isOpen_compl) ⟨z, hzU, hzK⟩
    refine ⟨stoneCechUnit t, htU, t, ?_, rfl⟩
    change (n : ℝ) ≤ t.val
    by_contra hlt
    exact htK ⟨t, le_of_not_ge hlt, rfl⟩
  · rintro hz ⟨x, rfl⟩
    obtain ⟨N, hN⟩ := exists_nat_ge (x.val + 1)
    let Φ : StoneCech HalfLine → I := stoneCechExtend (continuous_cutoff x)
    have hΦ : Continuous Φ := continuous_stoneCechExtend (continuous_cutoff x)
    let W : Set (StoneCech HalfLine) := {w | (Φ w : ℝ) < 1}
    have hWo : IsOpen W := isOpen_lt (continuous_subtypeVal.comp hΦ) continuous_const
    have hxW : stoneCechUnit x ∈ W := by
      change ((stoneCechExtend (continuous_cutoff x) (stoneCechUnit x) : I) : ℝ) < 1
      rw [stoneCechExtend_stoneCechUnit]
      change (Set.projIcc (0 : ℝ) 1 zero_le_one (x.val - x.val) : ℝ) < 1
      rw [sub_self, Set.projIcc_left]
      exact zero_lt_one
    obtain ⟨_, hW, ⟨t, htN, rfl⟩⟩ := mem_closure_iff.1 (hz N) W hWo hxW
    have htN' : (N : ℝ) ≤ t.val := htN
    have hle : (1 : ℝ) ≤ t.val - x.val := by linarith
    have hval : (Φ (stoneCechUnit t) : ℝ) = 1 := by
      change ((stoneCechExtend (continuous_cutoff x) (stoneCechUnit t) : I) : ℝ) = 1
      rw [stoneCechExtend_stoneCechUnit]
      change (Set.projIcc (0 : ℝ) 1 zero_le_one (t.val - x.val) : ℝ) = 1
      rw [Set.projIcc_of_right_le zero_le_one hle]
    have hlt : (Φ (stoneCechUnit t) : ℝ) < 1 := hW
    linarith

/-- Every `tailHull n` is preconnected. -/
private theorem isPreconnected_tailHull (n : ℕ) : IsPreconnected (tailHull n) := by
  let g : ℝ → HalfLine := fun r ↦ ⟨max r 0, le_max_right _ _⟩
  have hg : Continuous g := (continuous_id.max continuous_const).subtype_mk _
  have himg : g '' Ici (n : ℝ) = {t : HalfLine | (n : ℝ) ≤ t.val} := by
    ext t
    constructor
    · rintro ⟨r, hr, rfl⟩
      exact (le_max_left r 0).trans' hr
    · intro ht
      refine ⟨t.val, ht, Subtype.ext (max_eq_left t.property)⟩
  have hpre : IsPreconnected ({t : HalfLine | (n : ℝ) ≤ t.val}) := by
    rw [← himg]
    exact isPreconnected_Ici.image g hg.continuousOn
  exact (hpre.image stoneCechUnit continuous_stoneCechUnit.continuousOn).closure

/-- `β[0, ∞) \ [0, ∞)` is preconnected (decreasing intersection of compact connected sets in a
compact Hausdorff space). -/
theorem preconnectedSpace : PreconnectedSpace Space := by
  rw [preconnectedSpace_iff_clopen]
  intro S hSclopen
  by_contra hneither
  push Not at hneither
  obtain ⟨hSne, hSnu⟩ := hneither
  have hAne : (Subtype.val '' S : Set (StoneCech HalfLine)).Nonempty := hSne.image _
  have hBne : (Subtype.val '' Sᶜ : Set (StoneCech HalfLine)).Nonempty :=
    (Set.nonempty_compl.2 hSnu).image _
  have hAcl : IsClosed (Subtype.val '' S : Set (StoneCech HalfLine)) :=
    (isOpen_range_stoneCechUnit.isClosed_compl.isClosedEmbedding_subtypeVal).isClosedMap _
      hSclopen.isClosed
  have hBcl : IsClosed (Subtype.val '' Sᶜ : Set (StoneCech HalfLine)) :=
    (isOpen_range_stoneCechUnit.isClosed_compl.isClosedEmbedding_subtypeVal).isClosedMap _
      hSclopen.isOpen.isClosed_compl
  have hABdisj : Disjoint (Subtype.val '' S : Set (StoneCech HalfLine)) (Subtype.val '' Sᶜ) :=
    (disjoint_compl_right).image Subtype.val_injective.injOn (subset_univ _) (subset_univ _)
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUVdisj⟩ := normal_separation hAcl hBcl hABdisj
  have hunion : (⋂ n : ℕ, tailHull n) ⊆ U ∪ V := by
    rw [← compl_range_eq_iInter_tailHull]
    intro z hz
    by_cases hmem : (⟨z, hz⟩ : Space) ∈ S
    · exact Or.inl (hAU ⟨⟨z, hz⟩, hmem, rfl⟩)
    · exact Or.inr (hBV ⟨⟨z, hz⟩, hmem, rfl⟩)
  have hanti : Antitone fun n : ℕ ↦ tailHull n \ (U ∪ V) := by
    intro m n hmn
    refine sdiff_subset_sdiff (closure_mono (image_mono ?_)) Subset.rfl
    intro t ht
    change (n : ℝ) ≤ t.val at ht
    exact le_trans (Nat.cast_le.2 hmn) ht
  have hex : ∃ n : ℕ, tailHull n \ (U ∪ V) = ∅ := by
    by_contra hall
    push Not at hall
    have hne := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ tailHull n \ (U ∪ V)) (fun n ↦ hanti (Nat.le_succ n))
      hall
      (isClosed_closure.sdiff (hUo.union hVo)).isCompact
      (fun n ↦ isClosed_closure.sdiff (hUo.union hVo))
    obtain ⟨z, hz⟩ := hne
    have hz_all : z ∈ ⋂ n : ℕ, tailHull n := mem_iInter.2 fun n ↦ (mem_iInter.1 hz n).1
    have hz_not : z ∉ U ∪ V := (mem_iInter.1 hz 0).2
    exact hz_not (hunion hz_all)
  obtain ⟨N, hN⟩ := hex
  have hKNsub : tailHull N ⊆ U ∪ V := Set.sdiff_eq_empty.1 hN
  have hsubA : Subtype.val '' S ⊆ tailHull N := by
    rintro _ ⟨x, _, rfl⟩
    have hx : x.val ∈ ⋂ n : ℕ, tailHull n := compl_range_eq_iInter_tailHull ▸ x.property
    exact mem_iInter.1 hx N
  have hsubB : Subtype.val '' Sᶜ ⊆ tailHull N := by
    rintro _ ⟨x, _, rfl⟩
    have hx : x.val ∈ ⋂ n : ℕ, tailHull n := compl_range_eq_iInter_tailHull ▸ x.property
    exact mem_iInter.1 hx N
  obtain ⟨z, _, hzU, hzV⟩ := isPreconnected_tailHull N U V hUo hVo hKNsub
    (hAne.mono (subset_inter hsubA hAU)) (hBne.mono (subset_inter hsubB hBV))
  exact (disjoint_left.1 hUVdisj) hzU hzV

/-- Helper: locally finite closedness of interval-sliced subsets of `HalfLine`. -/
private theorem isClosed_iUnion_unitSlices {P : ℕ → Set HalfLine}
    (hPclosed : ∀ n, IsClosed (P n))
    (hPbound : ∀ n, P n ⊆ {t : HalfLine | (n : ℝ) ≤ t.val ∧ t.val ≤ (n : ℝ) + 1}) :
    IsClosed (⋃ n : ℕ, P n) := by
  have hlf : LocallyFinite P := by
    intro t
    refine ⟨{s : HalfLine | s.val < t.val + 1},
      (isOpen_lt continuous_subtypeVal continuous_const).mem_nhds
        (show t.val < t.val + 1 by linarith), ?_⟩
    refine (finite_lt_nat (⌊t.val⌋₊ + 2)).subset fun n hn ↦ ?_
    obtain ⟨s, hsP, hsU⟩ := hn
    have hns : (n : ℝ) ≤ s.val := (hPbound n hsP).1
    have hst : s.val < t.val + 1 := hsU
    have hfl : t.val < (⌊t.val⌋₊ : ℝ) + 1 := Nat.lt_floor_add_one t.val
    have hlt : (n : ℝ) < ((⌊t.val⌋₊ + 2 : ℕ) : ℝ) := by push_cast; linarith
    exact_mod_cast hlt
  exact hlf.isClosed_iUnion hPclosed

/-- `β[0, ∞) \ [0, ∞)` is an F-space (via Tietze extension on `β[0, ∞)` and separation of closed
subsets of `[0, ∞)` by `disjoint_stoneCech_hulls`). -/
theorem fSpace : FSpace Space := ⟨fun f g hdisj ↦ by
  let h : C(Space, ℝ) := ⟨fun x ↦ |f x| - |g x|, f.continuous.abs.sub g.continuous.abs⟩
  obtain ⟨H, _, hHext⟩ := h.exists_restrict_eq_forall_mem_of_closed (t := Set.univ)
    (fun _ ↦ trivial) ⟨0, trivial⟩ isOpen_range_stoneCechUnit.isClosed_compl
  let An : ℕ → Set HalfLine := fun n ↦
    {t : HalfLine | (n : ℝ) ≤ t.val ∧ t.val ≤ (n : ℝ) + 1 ∧
      1 / ((n : ℝ) + 1) ≤ H (stoneCechUnit t)}
  let Bn : ℕ → Set HalfLine := fun n ↦
    {t : HalfLine | (n : ℝ) ≤ t.val ∧ t.val ≤ (n : ℝ) + 1 ∧
      H (stoneCechUnit t) ≤ -(1 / ((n : ℝ) + 1))}
  have hAclosed : IsClosed (⋃ n : ℕ, An n) := by
    refine isClosed_iUnion_unitSlices (fun n ↦ ?_) (fun n _ h ↦ ⟨h.1, h.2.1⟩)
    exact (isClosed_le continuous_const continuous_subtypeVal).inter
      ((isClosed_le continuous_subtypeVal continuous_const).inter
        (isClosed_le continuous_const (H.continuous.comp continuous_stoneCechUnit)))
  have hBclosed : IsClosed (⋃ n : ℕ, Bn n) := by
    refine isClosed_iUnion_unitSlices (fun n ↦ ?_) (fun n _ h ↦ ⟨h.1, h.2.1⟩)
    exact (isClosed_le continuous_const continuous_subtypeVal).inter
      ((isClosed_le continuous_subtypeVal continuous_const).inter
        (isClosed_le (H.continuous.comp continuous_stoneCechUnit) continuous_const))
  have hABdisj : Disjoint (⋃ n : ℕ, An n) (⋃ n : ℕ, Bn n) := by
    rw [disjoint_left]
    intro t htA htB
    obtain ⟨m, hm⟩ := mem_iUnion.1 htA
    obtain ⟨n, hn⟩ := mem_iUnion.1 htB
    have h1 : (0 : ℝ) < 1 / ((m : ℝ) + 1) := one_div_pos.2 (Nat.cast_add_one_pos m)
    have h2 : (0 : ℝ) < 1 / ((n : ℝ) + 1) := one_div_pos.2 (Nat.cast_add_one_pos n)
    linarith [hm.2.2, hn.2.2]
  have hhulls := disjoint_stoneCech_hulls hAclosed hBclosed hABdisj
  have hsubA : Subtype.val '' {x : Space | f x ≠ 0} ⊆
      closure (stoneCechUnit '' ⋃ n : ℕ, An n) := by
    rintro _ ⟨x, hfx, rfl⟩
    have hgx : g x = 0 := by
      by_contra hne; exact (disjoint_left.1 hdisj) hfx hne
    have hHx : H x.val = |f x| := by
      have h1 : H x.val = h x := congrArg (fun φ : C(Space, ℝ) ↦ φ x) hHext
      simpa only [h, ContinuousMap.coe_mk, hgx, abs_zero, sub_zero] using h1
    have hpos : 0 < H x.val := by rw [hHx]; exact abs_pos.2 hfx
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hpos
    rw [mem_closure_iff]
    intro W hWo hxW
    let U : Set (StoneCech HalfLine) := {z | 1 / ((N : ℝ) + 1) < H z}
    have hUo : IsOpen U := isOpen_lt continuous_const H.continuous
    have hKcl : IsClosed (stoneCechUnit '' boundedSeg (N : ℝ)) :=
      ((isCompact_boundedSeg (N : ℝ)).image continuous_stoneCechUnit).isClosed
    have hxK : x.val ∉ stoneCechUnit '' boundedSeg (N : ℝ) := fun ⟨t, _, ht⟩ ↦ x.property ⟨t, ht⟩
    obtain ⟨_, ⟨⟨htW, htU⟩, htK⟩, ⟨t, rfl⟩⟩ := denseRange_stoneCechUnit.inter_open_nonempty
      ((W ∩ U) ∩ (stoneCechUnit '' boundedSeg (N : ℝ))ᶜ)
      ((hWo.inter hUo).inter hKcl.isOpen_compl) ⟨x.val, ⟨hxW, hN⟩, hxK⟩
    have hNt : (N : ℝ) < t.val := by
      by_contra hle; exact htK ⟨t, le_of_not_gt hle, rfl⟩
    let n : ℕ := ⌊t.val⌋₊
    have hNn : N ≤ n := Nat.le_floor hNt.le
    have h1 : (n : ℝ) ≤ t.val := Nat.floor_le t.property
    have h2 : t.val ≤ (n : ℝ) + 1 := (Nat.lt_floor_add_one t.val).le
    have h3 : 1 / ((n : ℝ) + 1) ≤ H (stoneCechUnit t) := by
      have hdiv : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
        one_div_le_one_div_of_le (Nat.cast_add_one_pos N)
          (by exact_mod_cast Nat.add_le_add_right hNn 1)
      exact hdiv.trans (le_of_lt htU)
    exact ⟨stoneCechUnit t, htW, t, mem_iUnion.2 ⟨n, h1, h2, h3⟩, rfl⟩
  have hsubB : Subtype.val '' {x : Space | g x ≠ 0} ⊆
      closure (stoneCechUnit '' ⋃ n : ℕ, Bn n) := by
    rintro _ ⟨x, hgx, rfl⟩
    have hfx : f x = 0 := by
      by_contra hne; exact (disjoint_left.1 hdisj) hne hgx
    have hHx : H x.val = -|g x| := by
      have h1 : H x.val = h x := congrArg (fun φ : C(Space, ℝ) ↦ φ x) hHext
      simpa only [h, ContinuousMap.coe_mk, hfx, abs_zero, zero_sub] using h1
    have hpos : 0 < -H x.val := by rw [hHx, neg_neg]; exact abs_pos.2 hgx
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hpos
    rw [mem_closure_iff]
    intro W hWo hxW
    let U : Set (StoneCech HalfLine) := {z | H z < -(1 / ((N : ℝ) + 1))}
    have hUo : IsOpen U := isOpen_lt H.continuous continuous_const
    have hKcl : IsClosed (stoneCechUnit '' boundedSeg (N : ℝ)) :=
      ((isCompact_boundedSeg (N : ℝ)).image continuous_stoneCechUnit).isClosed
    have hxK : x.val ∉ stoneCechUnit '' boundedSeg (N : ℝ) := fun ⟨t, _, ht⟩ ↦ x.property ⟨t, ht⟩
    obtain ⟨_, ⟨⟨htW, htU⟩, htK⟩, ⟨t, rfl⟩⟩ := denseRange_stoneCechUnit.inter_open_nonempty
      ((W ∩ U) ∩ (stoneCechUnit '' boundedSeg (N : ℝ))ᶜ)
      ((hWo.inter hUo).inter hKcl.isOpen_compl)
      ⟨x.val, ⟨hxW, show H x.val < -(1 / ((N : ℝ) + 1)) by linarith⟩, hxK⟩
    have hNt : (N : ℝ) < t.val := by
      by_contra hle; exact htK ⟨t, le_of_not_gt hle, rfl⟩
    let n : ℕ := ⌊t.val⌋₊
    have hNn : N ≤ n := Nat.le_floor hNt.le
    have h1 : (n : ℝ) ≤ t.val := Nat.floor_le t.property
    have h2 : t.val ≤ (n : ℝ) + 1 := (Nat.lt_floor_add_one t.val).le
    have h3 : H (stoneCechUnit t) ≤ -(1 / ((n : ℝ) + 1)) := by
      have hdiv : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
        one_div_le_one_div_of_le (Nat.cast_add_one_pos N)
          (by exact_mod_cast Nat.add_le_add_right hNn 1)
      have htU' : H (stoneCechUnit t) < -(1 / ((N : ℝ) + 1)) := htU
      linarith
    exact ⟨stoneCechUnit t, htW, t, mem_iUnion.2 ⟨n, h1, h2, h3⟩, rfl⟩
  rw [disjoint_left]
  intro x hx1 hx2
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image] at hx1 hx2
  exact (disjoint_left.1 hhulls)
    (closure_minimal hsubA isClosed_closure hx1)
    (closure_minimal hsubB isClosed_closure hx2)⟩

/-- Helper: any subset of `ℕ` embedded into `HalfLine` is closed. -/
private theorem isClosed_nat_image_halfLine (S : Set ℕ) :
    IsClosed ((fun n : ℕ ↦ (⟨(n : ℝ), Nat.cast_nonneg n⟩ : HalfLine)) '' S) := by
  classical
  let natHL : ℕ → HalfLine := fun n ↦ ⟨(n : ℝ), Nat.cast_nonneg n⟩
  have hEq : natHL '' S = ⋃ n : ℕ, if n ∈ S then {natHL n} else ∅ := by
    ext t
    simp only [mem_image, mem_iUnion]
    constructor
    · rintro ⟨n, hnS, rfl⟩
      exact ⟨n, by simp [hnS]⟩
    · rintro ⟨n, hn⟩
      split_ifs at hn with hnS
      · exact ⟨n, hnS, (mem_singleton_iff.1 hn).symm⟩
      · exact False.elim hn
  rw [hEq]
  refine isClosed_iUnion_unitSlices (fun n ↦ by split_ifs <;> simp) ?_
  intro n t ht
  split_ifs at ht
  · rw [mem_singleton_iff.1 ht]
    exact ⟨le_rfl, by linarith⟩
  · exact False.elim ht

/-- `β[0, ∞) \ [0, ∞)` contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat Space := by
  let natHL : ℕ → HalfLine := fun n ↦ ⟨(n : ℝ), Nat.cast_nonneg n⟩
  let natExt : Ultrafilter ℕ → StoneCech HalfLine :=
    Ultrafilter.extend (fun n : ℕ ↦ stoneCechUnit (natHL n))
  have hcont : Continuous natExt := continuous_ultrafilter_extend _
  have hinj : Injective natExt := by
    intro p q hpq
    by_contra hne
    obtain ⟨A, hAp, hAq⟩ := BetaNatIdentifiedPair.exists_mem_notMem_of_ne hne
    have hAcq : Aᶜ ∈ q := Ultrafilter.compl_mem_iff_notMem.2 hAq
    have hdisj : Disjoint (natHL '' A) (natHL '' Aᶜ) := by
      rw [disjoint_left]
      rintro _ ⟨m, hmA, rfl⟩ ⟨n, hnAc, hmn⟩
      have heq : m = n := by
        have h1 : (n : ℝ) = (m : ℝ) := congrArg Subtype.val hmn
        exact_mod_cast h1.symm
      exact hnAc (heq ▸ hmA)
    have hhulls := disjoint_stoneCech_hulls (isClosed_nat_image_halfLine A)
      (isClosed_nat_image_halfLine Aᶜ) hdisj
    have hp_cl : natExt p ∈ closure (stoneCechUnit '' (natHL '' A)) := by
      have hp : p ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' A) := by
        rw [mem_closure_iff_nhds]
        intro W hW
        obtain ⟨_, ⟨B, rfl⟩, hBp, hBW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hW
        obtain ⟨n, hnB, hnA⟩ := Ultrafilter.nonempty_of_mem (inter_mem hBp hAp)
        exact ⟨pure n, hBW (by simpa using hnB), ⟨n, hnA, rfl⟩⟩
      refine closure_mono ?_ (image_closure_subset_closure_image hcont (mem_image_of_mem natExt hp))
      rintro _ ⟨_, ⟨n, hnA, rfl⟩, rfl⟩
      have hext := congrFun (ultrafilter_extend_extends (fun k : ℕ ↦ stoneCechUnit (natHL k))) n
      change natExt (pure n) ∈ _
      rw [show natExt (pure n) = stoneCechUnit (natHL n) from hext]
      exact ⟨natHL n, ⟨n, hnA, rfl⟩, rfl⟩
    have hq_cl : natExt q ∈ closure (stoneCechUnit '' (natHL '' Aᶜ)) := by
      have hq : q ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' Aᶜ) := by
        rw [mem_closure_iff_nhds]
        intro W hW
        obtain ⟨_, ⟨B, rfl⟩, hBq, hBW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hW
        obtain ⟨n, hnB, hnAc⟩ := Ultrafilter.nonempty_of_mem (inter_mem hBq hAcq)
        exact ⟨pure n, hBW (by simpa using hnB), ⟨n, hnAc, rfl⟩⟩
      refine closure_mono ?_ (image_closure_subset_closure_image hcont (mem_image_of_mem natExt hq))
      rintro _ ⟨_, ⟨n, hnAc, rfl⟩, rfl⟩
      have hext :=
        congrFun (ultrafilter_extend_extends (fun k : ℕ ↦ stoneCechUnit (natHL k))) n
      change natExt (pure n) ∈ _
      rw [show natExt (pure n) = stoneCechUnit (natHL n) from hext]
      exact ⟨natHL n, ⟨n, hnAc, rfl⟩, rfl⟩
    exact (disjoint_left.1 hhulls) hp_cl (hpq ▸ hq_cl)
  have hrem : ∀ u : StoneCechRemainder, natExt u.val ∈
      (range (stoneCechUnit : HalfLine → StoneCech HalfLine))ᶜ := by
    intro u
    rw [compl_range_eq_iInter_tailHull, mem_iInter]
    intro N
    have htail : {n : ℕ | N ≤ n} ∈ u.val := by
      by_contra hnot
      have hlt : {n : ℕ | n < N} ∈ u.val :=
        mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 hnot) fun n (hn : ¬N ≤ n) ↦
          lt_of_not_ge hn
      exact StoneCechRemainder.notMem_of_finite u (finite_lt_nat N) hlt
    have hu_cl : u.val ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' {n : ℕ | N ≤ n}) := by
      rw [mem_closure_iff_nhds]
      intro W hW
      obtain ⟨_, ⟨B, rfl⟩, hBu, hBW⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.1 hW
      obtain ⟨n, hnB, hnN⟩ := Ultrafilter.nonempty_of_mem (inter_mem hBu htail)
      exact ⟨pure n, hBW (by simpa using hnB), ⟨n, hnN, rfl⟩⟩
    refine closure_mono ?_
      (image_closure_subset_closure_image hcont (mem_image_of_mem natExt hu_cl))
    rintro _ ⟨_, ⟨n, hnN, rfl⟩, rfl⟩
    have hext := congrFun (ultrafilter_extend_extends (fun k : ℕ ↦ stoneCechUnit (natHL k))) n
    change natExt (pure n) ∈ _
    rw [show natExt (pure n) = stoneCechUnit (natHL n) from hext]
    exact ⟨natHL n, show (N : ℝ) ≤ (natHL n).val from Nat.cast_le.2 hnN, rfl⟩
  let emb : Ultrafilter ℕ → Space := fun v ↦
    ⟨natExt (StoneCechRemainder.betaEmbedding v).val, hrem (StoneCechRemainder.betaEmbedding v)⟩
  have hemb_cont : Continuous emb :=
    (hcont.comp (continuous_subtypeVal.comp StoneCechRemainder.continuous_betaEmbedding)).subtype_mk
      _
  have hemb_inj : Injective emb := fun u v huv ↦
    StoneCechRemainder.isClosedEmbedding_betaEmbedding.injective
      (Subtype.ext (hinj (congrArg Subtype.val huv)))
  exact ⟨⟨emb, (hemb_cont.isClosedEmbedding hemb_inj).isEmbedding⟩⟩

/-- `β[0, ∞) \ [0, ∞)` is nonempty. -/
theorem nonempty_space : Nonempty Space := by
  obtain ⟨e, _⟩ := containsBetaNat.out
  exact ⟨e (pure 0)⟩

/-- `β[0, ∞) \ [0, ∞)` has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space := by
  have hsep : SeparableSpace (StoneCech HalfLine) :=
    denseRange_stoneCechUnit.separableSpace continuous_stoneCechUnit
  have hw : WeightAtMostContinuum (StoneCech HalfLine) :=
    CompactHausdorff.separable_regular_weightAtMostContinuum
  obtain ⟨B, hB, hBc⟩ := hw.out
  refine ⟨⟨(fun U ↦ Subtype.val ⁻¹' U) '' B, ?_, Cardinal.mk_image_le.trans hBc⟩⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨U, hUB, rfl⟩
    exact (hB.isOpen hUB).preimage continuous_subtypeVal
  · intro x W hxW hWo
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hWo
    obtain ⟨U, hUB, hxU, hUV⟩ := hB.isOpen_iff.1 hVo x.val hxW
    exact ⟨Subtype.val ⁻¹' U, ⟨U, hUB, rfl⟩, hxU, preimage_mono hUV⟩

/-- Helper: midpoint `k + 1/2` in `HalfLine`. -/
private def halfPoint (k : ℕ) : HalfLine :=
  ⟨(k : ℝ) + 1 / 2, show (0 : ℝ) ≤ (k : ℝ) + 1 / 2 by positivity⟩

/-- Helper: given an infinite subset `A ⊆ ℕ`, build a continuous function `HalfLine → I` that is
`1` at `k + 1/2` for all `k ∈ A` and `0` on `[k, k + 1]` for all `k ∉ A`. -/
private theorem exists_branch_bump (A : Set ℕ) :
    ∃ φ : HalfLine → I, Continuous φ ∧
      (∀ k ∈ A, φ (halfPoint k) = 1) ∧
      (∀ k ∉ A, ∀ t : HalfLine, (k : ℝ) ≤ t.val → t.val ≤ (k : ℝ) + 1 → φ t = 0) := by
  classical
  let P : Set HalfLine := halfPoint '' A
  let Q : Set HalfLine := ⋃ k : ℕ, if k ∈ A then ∅ else
    {t : HalfLine | (k : ℝ) ≤ t.val ∧ t.val ≤ (k : ℝ) + 1}
  have hPcl : IsClosed P := by
    have hEq : P = ⋃ k : ℕ, if k ∈ A then {halfPoint k} else ∅ := by
      ext t
      simp only [P, mem_image, mem_iUnion]
      constructor
      · rintro ⟨k, hkA, rfl⟩; exact ⟨k, by simp [hkA]⟩
      · rintro ⟨k, hk⟩
        split_ifs at hk with hkA
        · exact ⟨k, hkA, (mem_singleton_iff.1 hk).symm⟩
        · exact False.elim hk
    rw [hEq]
    refine isClosed_iUnion_unitSlices (fun k ↦ by split_ifs <;> simp) ?_
    intro k t ht
    split_ifs at ht
    · rw [mem_singleton_iff.1 ht]
      exact ⟨by dsimp [halfPoint]; linarith, by dsimp [halfPoint]; linarith⟩
    · exact False.elim ht
  have hQcl : IsClosed Q := by
    refine isClosed_iUnion_unitSlices (fun k ↦ ?_) (fun k t ht ↦ by
      split_ifs at ht
      · exact False.elim ht
      · exact ht)
    split_ifs
    · exact isClosed_empty
    · exact (isClosed_le continuous_const continuous_subtypeVal).inter
        (isClosed_le continuous_subtypeVal continuous_const)
  have hPQdisj : Disjoint Q P := by
    rw [disjoint_left]
    rintro t htQ ⟨k, hkA, rfl⟩
    obtain ⟨m, hm⟩ := mem_iUnion.1 htQ
    split_ifs at hm with hmA
    · exact False.elim hm
    · have h1 : (m : ℝ) ≤ (k : ℝ) + 1 / 2 := hm.1
      have h2 : (k : ℝ) + 1 / 2 ≤ (m : ℝ) + 1 := hm.2
      have hmk : m = k := by
        have hlt1 : (m : ℝ) < (k : ℝ) + 1 := by linarith
        have hlt2 : (k : ℝ) < (m : ℝ) + 1 := by linarith
        have hm1 : m < k + 1 := by exact_mod_cast hlt1
        have hk1 : k < m + 1 := by exact_mod_cast hlt2
        omega
      exact hmA (hmk ▸ hkA)
  obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isClosed hQcl hPcl hPQdisj
  refine ⟨fun t ↦ ⟨f t, hfI t⟩, f.continuous.subtype_mk _, fun k hkA ↦ ?_, fun k hkA t h1 h2 ↦ ?_⟩
  · exact Subtype.ext (hf1 ⟨k, hkA, rfl⟩)
  · exact Subtype.ext (hf0 (mem_iUnion.2 ⟨k, by simp [hkA, h1, h2]⟩))

/-- `β[0, ∞) \ [0, ∞)` does not satisfy the countable chain condition (a continuum-sized almost
disjoint family on `ℕ` induces `𝔠` pairwise disjoint nonempty open subsets). -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  classical
  intro hccc
  let A : (ℕ → Bool) → Set ℕ := fun f ↦ range (StoneCechNaturals.branchCode f)
  choose φ hφ_cont hφ_one hφ_zero using fun f : ℕ → Bool ↦ exists_branch_bump (A f)
  let Φ : (ℕ → Bool) → StoneCech HalfLine → I := fun f ↦ stoneCechExtend (hφ_cont f)
  let U : (ℕ → Bool) → Set Space := fun f ↦ {x : Space | (1 / 2 : ℝ) < (Φ f x.val : ℝ)}
  have hUo : ∀ f, IsOpen (U f) := fun f ↦
    (isOpen_lt continuous_const
      (continuous_subtypeVal.comp (continuous_stoneCechExtend (hφ_cont f)))).preimage
      continuous_subtypeVal
  have hUne : ∀ f, (U f).Nonempty := by
    intro f
    have hAinf : (A f).Infinite :=
      infinite_range_of_injective (StoneCechNaturals.branchCode_injective f)
    let C : ℕ → Set (StoneCech HalfLine) := fun n ↦
      closure (stoneCechUnit '' (halfPoint '' (A f ∩ Ici n)))
    have hCne : ∀ n, (C n).Nonempty := fun n ↦ by
      obtain ⟨k, hkA, hkn⟩ := (hAinf.sdiff (finite_lt_nat n)).nonempty
      have hge : n ≤ k := le_of_not_gt hkn
      exact ⟨stoneCechUnit (halfPoint k),
        subset_closure ⟨halfPoint k, ⟨k, ⟨hkA, hge⟩, rfl⟩, rfl⟩⟩
    have hCanti : ∀ n, C (n + 1) ⊆ C n := fun n ↦
      closure_mono (image_mono (image_mono (inter_subset_inter_right _ (Ici_subset_Ici.2
        (Nat.le_succ n)))))
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      C hCanti hCne isClosed_closure.isCompact (fun _ ↦ isClosed_closure)
    have hz_rem : z ∈ (range (stoneCechUnit : HalfLine → StoneCech HalfLine))ᶜ := by
      rw [compl_range_eq_iInter_tailHull, mem_iInter]
      intro n
      refine closure_mono (image_mono ?_) (mem_iInter.1 hz n)
      rintro _ ⟨k, ⟨_, hkn⟩, rfl⟩
      have hkn' : (n : ℝ) ≤ (k : ℝ) := Nat.cast_le.2 hkn
      change (n : ℝ) ≤ (k : ℝ) + 1 / 2
      linarith
    have hval1 : (Φ f z : ℝ) = 1 := by
      have hEqOn : EqOn (fun w ↦ (Φ f w : ℝ)) (fun _ ↦ (1 : ℝ))
          (stoneCechUnit '' (halfPoint '' (A f ∩ Ici 0))) := by
        rintro _ ⟨_, ⟨k, ⟨hkA, _⟩, rfl⟩, rfl⟩
        change ((stoneCechExtend (hφ_cont f) (stoneCechUnit (halfPoint k)) : I) : ℝ) = 1
        rw [stoneCechExtend_stoneCechUnit]
        exact congrArg Subtype.val (hφ_one f k hkA)
      exact hEqOn.closure (continuous_subtypeVal.comp (continuous_stoneCechExtend (hφ_cont f)))
        continuous_const (mem_iInter.1 hz 0)
    exact ⟨⟨z, hz_rem⟩, by change (1 / 2 : ℝ) < (Φ f z : ℝ); rw [hval1]; norm_num⟩
  have hUdisj : Pairwise fun f g : ℕ → Bool ↦ Disjoint (U f) (U g) := by
    intro f g hfg
    rw [disjoint_left]
    intro x hxf hxg
    have hfin : (A f ∩ A g).Finite := StoneCechNaturals.finite_range_branchCode_inter hfg
    obtain ⟨M, hM⟩ := hfin.bddAbove
    let N : ℕ := M + 1
    let W : Set (StoneCech HalfLine) :=
      {z | (1 / 2 : ℝ) < (Φ f z : ℝ)} ∩ {z | (1 / 2 : ℝ) < (Φ g z : ℝ)} ∩
        (stoneCechUnit '' boundedSeg (N : ℝ))ᶜ
    have hKcl : IsClosed (stoneCechUnit '' boundedSeg (N : ℝ)) :=
      ((isCompact_boundedSeg (N : ℝ)).image continuous_stoneCechUnit).isClosed
    have hWo : IsOpen W :=
      ((isOpen_lt continuous_const
          (continuous_subtypeVal.comp (continuous_stoneCechExtend (hφ_cont f)))).inter
        (isOpen_lt continuous_const
          (continuous_subtypeVal.comp (continuous_stoneCechExtend (hφ_cont g))))).inter
        hKcl.isOpen_compl
    have hxW : x.val ∈ W := ⟨⟨hxf, hxg⟩, fun ⟨t, _, ht⟩ ↦ x.property ⟨t, ht⟩⟩
    obtain ⟨_, ⟨⟨htf, htg⟩, htK⟩, ⟨t, rfl⟩⟩ :=
      denseRange_stoneCechUnit.inter_open_nonempty W hWo ⟨x.val, hxW⟩
    have hNt : (N : ℝ) < t.val := by
      by_contra hle; exact htK ⟨t, le_of_not_gt hle, rfl⟩
    let k : ℕ := ⌊t.val⌋₊
    have hNk : N ≤ k := Nat.le_floor hNt.le
    have hk1 : (k : ℝ) ≤ t.val := Nat.floor_le t.property
    have hk2 : t.val ≤ (k : ℝ) + 1 := (Nat.lt_floor_add_one t.val).le
    have hkf : k ∈ A f := by
      by_contra hnot
      have h0 : (Φ f (stoneCechUnit t) : ℝ) = 0 := by
        change ((stoneCechExtend (hφ_cont f) (stoneCechUnit t) : I) : ℝ) = 0
        rw [stoneCechExtend_stoneCechUnit]
        exact congrArg Subtype.val (hφ_zero f k hnot t hk1 hk2)
      have hgt : (1 / 2 : ℝ) < (Φ f (stoneCechUnit t) : ℝ) := htf
      linarith
    have hkg : k ∈ A g := by
      by_contra hnot
      have h0 : (Φ g (stoneCechUnit t) : ℝ) = 0 := by
        change ((stoneCechExtend (hφ_cont g) (stoneCechUnit t) : I) : ℝ) = 0
        rw [stoneCechExtend_stoneCechUnit]
        exact congrArg Subtype.val (hφ_zero g k hnot t hk1 hk2)
      have hgt : (1 / 2 : ℝ) < (Φ g (stoneCechUnit t) : ℝ) := htg
      linarith
    have hleM : k ≤ M := hM ⟨hkf, hkg⟩
    omega
  have hUinj : Injective U := by
    intro f g hEq
    by_contra hfg
    have hd : Disjoint (U f) (U g) := hUdisj hfg
    rw [hEq] at hd
    exact (hUne g).ne_empty (disjoint_self.1 hd)
  have hrcnt : (range U).Countable := hccc (range U)
    (by rintro _ ⟨f, rfl⟩; exact ⟨hUo f, hUne f⟩)
    (by rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hne; exact hUdisj fun h ↦ hne (congrArg U h))
  have hcnt : (Set.univ : Set (ℕ → Bool)).Countable :=
    countable_of_injective_of_countable_image hUinj.injOn (by simpa using hrcnt)
  have hcard := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hcnt)
  have heq : #(ℕ → Bool) = 𝔠 := by simp
  rw [heq] at hcard
  exact Cardinal.aleph0_lt_continuum.not_ge hcard

/-- `β[0, ∞) \ [0, ∞)` is not separable. -/
theorem not_separableSpace : ¬SeparableSpace Space := fun _ ↦
  not_countableChainCondition countableChainCondition_of_separableSpace

/-- `β[0, ∞) \ [0, ∞)` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum : ¬(#Space ≤ 𝔠) :=
  have := containsBetaNat
  CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum

/-- `β[0, ∞) \ [0, ∞)` is not countable. -/
theorem not_countable : ¬Countable Space := fun _ ↦
  not_cardinalityAtMostContinuum (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- `β[0, ∞) \ [0, ∞)` is not finite. -/
theorem not_finite : ¬Finite Space := fun _ ↦ not_countable inferInstance

/-- `β[0, ∞) \ [0, ∞)` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  have : Infinite Space := not_finite_iff_infinite.1 not_finite
  inferInstance

/-- `β[0, ∞) \ [0, ∞)` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence : ¬HasNontrivialConvergentSequence Space :=
  have := fSpace
  CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence

/-- `β[0, ∞) \ [0, ∞)` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space :=
  have := containsBetaNat
  CompactHausdorff.containsBetaNat_not_countablyTight

/-- `β[0, ∞) \ [0, ∞)` is not sequential. -/
theorem not_sequentialSpace : ¬SequentialSpace Space := fun _ ↦
  not_countablyTightSpace CompactHausdorff.sequential_countablyTight

/-- `β[0, ∞) \ [0, ∞)` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace Space := fun _ ↦
  not_sequentialSpace inferInstance

/-- `β[0, ∞) \ [0, ∞)` is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := fun _ ↦
  not_frechetUrysohnSpace inferInstance

/-- `β[0, ∞) \ [0, ∞)` is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace Space := fun _ ↦
  not_firstCountableTopology inferInstance

/-- `β[0, ∞) \ [0, ∞)` is not sequentially compact. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace Space :=
  have := containsBetaNat
  CompactHausdorff.containsBetaNat_t2_not_seqCompact

/-- `β[0, ∞) \ [0, ∞)` is not radial. -/
theorem not_radialSpace : ¬RadialSpace Space := fun h ↦
  have := h
  not_seqCompactSpace CompactHausdorff.radial_compact_t2_seqCompact

/-- `β[0, ∞) \ [0, ∞)` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Space :=
  have := containsBetaNat
  CompactHausdorff.containsBetaNat_not_completelyNormal

/-- `β[0, ∞) \ [0, ∞)` is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace Space := fun _ ↦
  not_completelyNormalSpace inferInstance

/-- `β[0, ∞) \ [0, ∞)` is not hereditarily paracompact. -/
theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace Space := fun h ↦
  have := h
  not_completelyNormalSpace CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

/-- `β[0, ∞) \ [0, ∞)` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace Space := fun h ↦
  have := h
  not_separableSpace CompactHausdorff.hereditarilySeparable_separable

/-- `β[0, ∞) \ [0, ∞)` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := fun _ ↦
  not_seqCompactSpace CompactHausdorff.compact_t2_scattered_seqCompact

/-- `β[0, ∞) \ [0, ∞)` is not zero-dimensional (it is connected Hausdorff with at least two
points). -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace Space := by
  intro hZD
  have := hZD
  have := preconnectedSpace
  have : Infinite Space := not_finite_iff_infinite.1 not_finite
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Space
  obtain ⟨U, hUclopen, hxU, hUsub⟩ :=
    exists_isClopen_mem_of_isOpen isClosed_singleton.isOpen_compl hxy
  rcases isClopen_iff.1 hUclopen with h0 | h1
  · exact (Set.Nonempty.ne_empty ⟨x, hxU⟩) h0
  · exact hUsub (h1.symm ▸ mem_univ y) rfl

/-- `β[0, ∞) \ [0, ∞)` is not extremally disconnected (it is connected Hausdorff with at least two
points). -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space := by
  intro hED
  have := preconnectedSpace
  have : Infinite Space := not_finite_iff_infinite.1 not_finite
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Space
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hxy
  have hclopen : IsClopen (closure U) := ⟨isClosed_closure, hED.open_closure U hUo⟩
  rcases isClopen_iff.1 hclopen with h0 | h1
  · exact (Set.Nonempty.ne_empty ⟨x, subset_closure hxU⟩) h0
  · have hycl : y ∈ closure U := h1.symm ▸ mem_univ y
    obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.1 hycl V hVo hyV
    exact (disjoint_left.1 hUV) hzU hzV

/-- `β[0, ∞) \ [0, ∞)` is not linearly orderable. -/
theorem not_linearlyOrderable :
    ¬∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder := fun h ↦
  not_radialSpace (CompactHausdorff.linearlyOrderable_radial h)

/-- `β[0, ∞) \ [0, ∞)` is not dyadic. -/
theorem not_dyadicSpace : ¬DyadicSpace Space := fun h ↦
  have := h
  not_countableChainCondition CompactHausdorff.dyadic_ccc

/-- `β[0, ∞) \ [0, ∞)` is not Corson compact. -/
theorem not_corsonCompactSpace : ¬CorsonCompactSpace Space := fun h ↦
  have := h
  not_frechetUrysohnSpace CompactHausdorff.corsonCompact_frechetUrysohn

/-- `β[0, ∞) \ [0, ∞)` is not Eberlein compact. -/
theorem not_eberleinCompactSpace : ¬EberleinCompactSpace Space := fun h ↦
  have := h
  not_corsonCompactSpace CompactHausdorff.eberleinCompact_corsonCompact

end BetaHalfLineRemainder

end TopologyByExample
