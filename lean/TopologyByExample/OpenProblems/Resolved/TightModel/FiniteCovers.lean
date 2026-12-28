/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.SpaceTests

/-!
# Finite covers and avoidance on a whole cone of the tree

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open SmallCompact CohenSymmetry

namespace SpaceCase

variable {U U' D' F Z m n w k s v : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- A finite set of ground labels is itself a ground set. -/
theorem fin_mem (hi : X ∈ V) (hs : F ⊆ X) (hf : Set.Finite {x | x ∈ F}) :
    F ∈ finSubsetsIn V X := by
  obtain ⟨B, hb, hfin, he⟩ := exists_isFiniteIn_of_finite (M := V) hf (fun _ h ↦ trans hi (hs h))
  obtain rfl : B = F := ZFSet.ext he
  exact (mem_finSubsetsIn hi).mpr ⟨hb, hs, hfin⟩

/-- There is a point outside each finite list of named open sets. -/
def Misses (D : Reading V) (H : Set ZFSet.{u}) (X : ZFSet.{u}) :=
  ∀ F ∈ finSubsetsIn V D.I, ∃ a ∈ X, ∀ i ∈ F, ¬ D.InOpen H a i

/-- Finite subcovers can be tested on the ground family of finite lists. -/
theorem uncovered_iff (E : Reading M.carrier) (hh : IsGeneric E.poset H) :
    Uncovered (M.extend _ hh).carrier E.X (E.basis H) ↔ Misses E H E.X := by
  constructor
  · intro h F hf
    obtain ⟨_, hs, hfin⟩ := (mem_finSubsetsIn E.opens).mp hf
    obtain ⟨D, hd, hsub, hi, he⟩ := finite_select (basis_mem E hh) (IsFiniteIn.finite hfin)
      (R := fun i U ↦ U = E.basic H i) (fun _ hi ↦ ⟨_, E.mem_basis (hs hi), rfl⟩)
    by_contra! hc
    refine h D hd hsub hi fun a ha ↦ ?_
    obtain ⟨i, hi, h⟩ := hc a ha
    obtain ⟨U, hu, rfl⟩ := he _ hi
    exact ⟨_, hu, ZFSet.mem_sep.mpr ⟨ha, h⟩⟩
  intro h D _ hs hfin hcov
  obtain ⟨F, hf, hsub, hi, he⟩ := finite_select E.opens (IsFiniteIn.finite hfin)
    (R := fun U i ↦ U = E.basic H i) (fun _ hu ↦ E.basis_index (hs hu))
  obtain ⟨a, ha, ha'⟩ := h F ((mem_finSubsetsIn E.opens).mpr ⟨hf, hsub, hi⟩)
  obtain ⟨U, hu, hau⟩ := hcov a ha
  obtain ⟨i, hi, rfl⟩ := he U hu
  exact ha' i hi (ZFSet.mem_sep.mp hau).2

/-- No node above t can witness membership in one of the specified opens. -/
def Avoid (D : Reading V) (t F a : ZFSet.{u}) :=
  ∀ r ∈ D.T, t ⊆ r → ∀ s ∈ D.T, s ⊆ r → ∀ i ∈ F, ZFSet.pair s (ZFSet.pair i a) ∉ D.R

/-- On each generic branch avoidance is witnessed on one cone. -/
theorem avoid_iff (E : Reading M.carrier) (hh : IsGeneric E.poset H)
    (hf : F ∈ M.carrier) (ha : a ∈ E.X) :
    (∀ i ∈ F, ¬ E.InOpen H a i) ↔ ∃ t ∈ H, Avoid E t F a := by
  have hle := @souslinTreePoset_le_iff _ _ E.T E.tree E.souslin
  constructor
  · intro h
    let Q (r : ZFSet.{u}) := ∃ s ∈ E.T, s ⊆ r ∧ ∃ i ∈ F, ZFSet.pair s (ZFSet.pair i a) ∈ E.R
    have ht := E.tree
    have hr := E.table
    have ha' := trans E.points ha
    have hd : Definable1 M.carrier Q := by unfold Q; zfdef
    obtain ⟨t, ht, hn⟩ := Prefix.avoids hh hd (by
      rintro r hr ⟨s, hs, hsr, i, hi, hsa⟩
      exact h _ hi ⟨_, hh.upward hr hs (hle.mpr ⟨hh.subset hr, hs, hsr⟩), hsa⟩)
    exact ⟨_, ht, fun r hr htr s hs hsr i hi hsi ↦ hn r
      (hle.mpr ⟨hr, hh.subset ht, htr⟩) ⟨s, hs, hsr, i, hi, hsi⟩⟩
  rintro ⟨t, ht, h⟩ i hi ⟨s, hs, hsi⟩
  obtain ⟨r, hr, hrt, hrs⟩ := hh.directed ht hs
  exact h r (hh.subset hr) (hle.mp hrt).2.2 s (hh.subset hs) (hle.mp hrs).2.2 i hi hsi

end SpaceCase

end TopologyByExample.Forcing.TightIteration
