/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTests
public import Mathlib.Order.Filter.Ultrafilter.Basic
import all TopologyByExample.Theorems.AlphaTests
import all TopologyByExample.Theorems.AlphaTestKernel
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Ultrafilters and positive codes for convergence

An ultrafilter avoiding all the tests has a decreasing sequence of
members from which arbitrary converging sets can be drawn simultaneously
while keeping the entire union convergent. This uses α₄ on the support
and the open membership sets of a positive parametrisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Control

variable {X P : Type*} [TopologicalSpace X] {x : X} {D S : Set X}
    {B : P → Set X} {μ : Ultrafilter X}

/-- The parameters in K suffice to contain each countable converging set in S. -/
def Codes (x : X) (B : P → Set X) (S : Set X) (K : Set P) : Prop :=
  ∀ A ⊆ S, A.Countable → Converges x A → ∃ p ∈ K, A ⊆ B p

/-- An ultrafilter meeting no set orthogonal to all converging subsets of D. -/
def Avoids (x : X) (D : Set X) (μ : Ultrafilter X) : Prop :=
  ∀ Y ∈ μ, Y ∉ Tests.testFamily x D

/-- Every member of such an ultrafilter contains a row. -/
theorem Avoids.row (ha : Avoids x D μ) {Y : Set X} (hy : Y ∈ μ) :
    ∃ A ⊆ D, A ⊆ Y ∧ A.Countable ∧ A.Infinite ∧ Converges x A := by
  have hn : ¬∀ A ⊆ D, Converges x A → (A ∩ Y).Finite := ha Y hy
  push Not at hn
  obtain ⟨A, hd, hc, hi⟩ := hn
  obtain ⟨T, ht, htc, hti⟩ := Set.Infinite.exists_subset_countable_infinite hi
  exact ⟨T, (ht.trans inter_subset_left).trans hd, ht.trans inter_subset_right, htc, hti,
    fun U hu ↦ (hc U hu).subset (sdiff_subset_sdiff (ht.trans inter_subset_left) Subset.rfl)⟩

/-- No countable cover of the parameter space can have all the unions
of its corresponding converging sets outside the ultrafilter. -/
theorem no_cover (h : SelectsOn .four x D) (hc : Codes x B D univ)
    (ha : Avoids x D μ) :
    ¬Tests.Small {W : Set P | (⋃ p ∈ W, B p) ∉ μ} univ := by
  rintro ⟨G, hg, hgc, hcov⟩
  obtain ⟨p, -, -⟩ := hc ∅ (empty_subset _) countable_empty fun _ _ ↦ finite_empty.sdiff
  obtain ⟨U, hu, -⟩ := hcov (mem_univ p)
  obtain ⟨v, hv⟩ := hgc.exists_eq_range ⟨U, hu⟩
  subst G
  let E (i : ℕ) := ⋃ q ∈ v i, B q
  have hy (n : ℕ) : (⋂ i ≤ n, (E i)ᶜ) ∈ (μ : Filter X) :=
    (biInter_mem (finite_Iic n)).mpr fun i _ ↦
      Ultrafilter.compl_mem_iff_notMem.mpr (hg (mem_range_self i))
  choose s sd hs sc si sl using fun n ↦ ha.row (hy n)
  obtain ⟨A, hA, hAc, -, hAl, hcap⟩ :=
    h s (fun n ↦ ⟨sc n, si n, sl n⟩) sd (by intro e; cases e)
  obtain ⟨q, -, hq⟩ := hc A (hA.trans (iUnion_subset sd)) hAc hAl
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hcov (mem_univ q)
  apply hcap
  refine (finite_Iio i).subset ?_
  rintro n ⟨z, hz, hza⟩
  exact lt_of_not_ge fun hin ↦ (mem_iInter₂.mp (hs n hz) i hin)
    (mem_iUnion₂.mpr ⟨q, hi, hq hza⟩)

variable [TopologicalSpace P] [SecondCountableTopology P]

/-- Within some closed set of parameters every nonempty open patch
has union belonging to the ultrafilter. -/
theorem kernel (h : SelectsOn .four x D) (hc : Codes x B D univ)
    (ha : Avoids x D μ) :
    ∃ K : Set P, IsClosed K ∧ K.Nonempty ∧
      ∀ V : Set K, IsOpen V → V.Nonempty → (⋃ p ∈ V, B p.val) ∈ μ := by
  obtain ⟨K, hk, hne, hpatch⟩ := Tests.remainder (no_cover h hc ha)
  refine ⟨K, hk, hne, fun V ho hv ↦ ?_⟩
  by_contra hn
  apply hpatch V ho hv (Subtype.val '' V) _ Subset.rfl
  intro hu
  refine hn (μ.mem_of_superset hu ?_)
  intro z hz
  obtain ⟨_, ⟨p, hp, rfl⟩, hzb⟩ := mem_iUnion₂.mp hz
  exact mem_iUnion₂.mpr ⟨p, hp, hzb⟩

/-- From successive members of the ultrafilter one may select arbitrary
converging subsets and retain convergence of the entire union. -/
theorem diagonal_unions (h : SelectsOn .four x D)
    (baire : ∀ K : Set P, IsClosed K → BaireSpace K)
    (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p}) (hf : ∀ p, Converges x (B p))
    (hc : Codes x B D univ) (ha : Avoids x D μ) (hd : D ∈ μ) :
    ∃ Y : ℕ → Set X, (∀ n, Y n ∈ μ) ∧ Antitone Y ∧
      ∀ A : ℕ → Set X, (∀ n, A n ⊆ Y n) → (∀ n, Converges x (A n)) →
        Converges x (⋃ n, A n) := by
  obtain ⟨K, hk, hne, hpatch⟩ := kernel h hc ha
  have : Nonempty K := hne.to_subtype
  have : BaireSpace K := baire K hk
  obtain ⟨v, hv, hnv⟩ := Tests.basis K
  let E n := ⋃ p ∈ v n, B p.val
  let Y n := D ∩ ⋂ i ≤ n, E i
  have hy (n) : Y n ∈ μ := inter_mem hd ((biInter_mem (finite_Iic n)).mpr fun i _ ↦
    hpatch _ (hv.isOpen (mem_range_self i)) (hnv i))
  refine ⟨Y, hy, fun i j hij ↦ inter_subset_inter Subset.rfl
    (iInter₂_mono' fun k hk ↦ ⟨k, le_trans hk hij, Subset.rfl⟩), ?_⟩
  intro A hA hl U hu
  obtain ⟨V, hV, hne, hs⟩ := Tests.uniform (B := fun p : K ↦ B p.val) (A := D \ U)
    (fun z hz ↦ (ho z hz.1).preimage continuous_subtypeVal)
    (fun p ↦ (hf p.val U hu).subset fun _ hz ↦ ⟨hz.2, hz.1.2⟩)
  obtain ⟨_, ⟨m, rfl⟩, -, hm⟩ := hv.exists_nonempty_subset hne hV
  refine (hs.union ((finite_Iio m).biUnion (t := fun i ↦ A i \ U)
    fun i _ ↦ hl i U hu)).subset ?_
  rintro z ⟨hz, hz'⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hz
  rcases lt_or_ge n m with hlt | hge
  · exact .inr (mem_iUnion₂.mpr ⟨n, hlt, hn, hz'⟩)
  obtain ⟨p, hp, hzb⟩ := mem_iUnion₂.mp (mem_iInter₂.mp (hA n hn).2 m hge)
  exact .inl ⟨⟨(hA n hn).1, hz'⟩, p, hm hp, hzb⟩

end TopologyByExample.Alpha.Control
