/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Certificate
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.SetTheoreticFlagship

/-!
# The topology of the generic rows

Each test involves only finitely many bits. They generate the topology induced
from the binary cube. Among the rows, precisely the row with label x has only
zeros in column x.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CoverRows

open ZFSet

open scoped Cardinal

/-- The small type of labels of L. -/
abbrev Points (L : ZFSet.{0}) : Type := Shrink L

/-- The label of a point. -/
def label {L : ZFSet.{0}} (x : Points L) : ZFSet.{0} := (equivShrink L).symm x

variable {L m b : ZFSet.{0}}

theorem label_mem (x : Points L) : label x ∈ L := ((equivShrink L).symm x).property

theorem label_inj : Function.Injective (label (L := L)) :=
  fun _ _ h ↦ (equivShrink L).symm.injective (Subtype.ext h)

theorem label_surj {j : ZFSet.{0}} (hj : j ∈ L) : ∃ x : Points L, label x = j := by
  refine ⟨equivShrink L ⟨j, hj⟩, ?_⟩
  simp [label]

/-- The topology of agreement on finitely many bits. -/
@[instance_reducible] def cube (L m : ZFSet.{0}) : TopologicalSpace (Points L) where
  IsOpen V := ∀ x ∈ V, ∃ s ∈ finSubsetsIn Set.univ (bits L),
    ∀ y, EqOn s (line m (label y)) (line m (label x)) → y ∈ V
  isOpen_univ := fun _ _ ↦ ⟨_, empty_mem_finSubsetsIn (Set.mem_univ _),
    fun _ _ ↦ Set.mem_univ _⟩
  isOpen_inter := by
    intro V W hV hW x hx
    obtain ⟨s, hs, h⟩ := hV x hx.1
    obtain ⟨t, ht, k⟩ := hW x hx.2
    exact ⟨_, union_mem_finSubsetsIn (Set.mem_univ _) hs ht, fun y he ↦
      ⟨h _ (he.mono (fun _ hi ↦ mem_union.mpr (.inl hi))),
        k _ (he.mono (fun _ hi ↦ mem_union.mpr (.inr hi)))⟩⟩
  isOpen_sUnion := by
    intro V hV x hx
    obtain ⟨W, hW, hx⟩ := Set.mem_sUnion.mp hx
    obtain ⟨s, hs, h⟩ := hV W hW x hx
    exact ⟨s, hs, fun y he ↦ Set.mem_sUnion.mpr ⟨W, hW, h _ he⟩⟩

/-- Bit b is one. -/
def basic (L m b : ZFSet.{0}) := {x : Points L | b ∈ line m (label x)}

theorem basic_open (m : ZFSet.{0}) (hb : b ∈ bits L) :
    @IsOpen _ (cube L m) (basic L m b) :=
  fun _ hx ↦ ⟨_, singleton_mem_finSubsetsIn (Set.mem_univ _) hb,
    fun _ he ↦ (he b (mem_singleton.mpr rfl)).mpr hx⟩

theorem basic_compl (m : ZFSet.{0}) (hb : b ∈ bits L) :
    @IsOpen _ (cube L m) (basic L m b)ᶜ :=
  fun _ hx ↦ ⟨_, singleton_mem_finSubsetsIn (Set.mem_univ _) hb,
    fun _ he h ↦ hx ((he b (mem_singleton.mpr rfl)).mp h)⟩

/-- The diagonal condition. -/
def Diagonal (L m : ZFSet.{0}) : Prop :=
  ∀ x ∈ L, ∀ j ∈ L, ((∃ n ∈ omega, pair j n ∈ line m x) ↔ x ≠ j)

theorem Diagonal.hausdorff (h : Diagonal L m) : @T2Space (Points L) (cube L m) := by
  let _ := cube L m
  constructor
  intro x y hxy
  obtain ⟨n, hn, he⟩ := (h _ (label_mem x) _ (label_mem y)).mpr (label_inj.ne hxy)
  have hb := pair_mem_bits.mpr ⟨label_mem y, hn⟩
  exact ⟨_, _, basic_open m hb, basic_compl m hb, he,
    fun hy ↦ (h _ (label_mem y) _ (label_mem y)).mp ⟨_, hn, hy⟩ rfl, disjoint_compl_right⟩

theorem Diagonal.gdelta (h : Diagonal L m) (x : Points L) :
    @IsGδ (Points L) (cube L m) {x} := by
  let _ := cube L m
  have he : ({x} : Set (Points L)) = ⋂ n : ℕ, (basic L m (pair (label x) (zfNat n)))ᶜ := by
    ext y
    rw [Set.mem_singleton_iff, Set.mem_iInter]
    constructor
    · rintro rfl n hn
      exact (h _ (label_mem y) _ (label_mem y)).mp ⟨_, zfNat_mem_omega n, hn⟩ rfl
    intro hy
    by_contra hne
    obtain ⟨n, hn, hv⟩ := (h _ (label_mem y) _ (label_mem x)).mpr (label_inj.ne hne)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact hy k hv
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n ↦ basic_compl m
    (pair_mem_bits.mpr ⟨label_mem x, zfNat_mem_omega n⟩)

/-- A basic test as a subset of the space of rows. -/
def cylinder (L m u : ZFSet.{0}) := {x : Points L | Hits (line m (label x)) u}

theorem refine_open {V : Set (Points L)} (hV : @IsOpen _ (cube L m) V) {x : Points L}
    (hx : x ∈ V) :
    ∃ u ∈ tests Set.univ L, x ∈ cylinder L m u ∧ cylinder L m u ⊆ V := by
  obtain ⟨s, hs, h⟩ := hV _ hx
  let t := s ∩ line m (label x)
  have ht : t ∈ finSubsetsIn Set.univ (bits L) :=
    mem_finSubsetsIn_of_subset (Set.mem_univ _) hs (fun _ hi ↦ (mem_inter.mp hi).1)
  have hh : Hits (line m (label x)) (pair s t) := by
    unfold Hits
    rw [left_pair, right_pair]
    exact fun _ hi ↦ ⟨fun he ↦ mem_inter.mpr ⟨hi, he⟩, fun he ↦ (mem_inter.mp he).2⟩
  refine ⟨_, pair_mem_prod.mpr ⟨hs, ht⟩, hh, fun y hy ↦ h y ?_⟩
  have he := EqOn.trans hy (EqOn.symm hh)
  rwa [left_pair] at he

end TopologyByExample.Forcing.CoverRows
