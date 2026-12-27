/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.BadReading
public import TopologyByExample.OpenProblems.Resolved.TightModel.BasisName
public import TopologyByExample.OpenProblems.Resolved.TightModel.Labels
public import TopologyByExample.OpenProblems.Resolved.TightModel.Truth

/-!
# Globally valid readings and the larger model test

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

/-- The branch property required on every generic. -/
def OnAll (E : Reading M.carrier) :=
  ∀ K, ∀ hk : IsGeneric E.poset K, Good (M.extend _ hk).carrier E.X (E.basis K)

/-- Testing only generics over a larger model suffices. -/
theorem all_of_larger {N : CTM.{u}} (E : Reading M.carrier) (l : M.carrier ⊆ N.carrier)
    (hs : IsBinarySouslinTreeIn N.carrier E.T)
    (h : ∀ K, ∀ hk : IsGeneric (b3SouslinTreePoset E.T (l E.tree) hs) K,
      Good (M.extend _ (TreeTrace.restrict_generic l E.tree E.souslin hk)).carrier
        E.X (E.basis K)) : OnAll E := by
  have h0 := b2_empty_mem_souslinTree E.souslin
  obtain ⟨σ, hm, hn, hv⟩ := basis_name E
  intro H hh
  have h' := Through.all_branches (F := fun V _ ↦ Good V) l E.tree E.souslin hs uniform
    (check_mem (empty_mem _) E.points) hm (isName_check h0 _) hn (fun K hk ↦ by
      rw [val_check (show ∅ ∈ K from hk.one_mem), hv K
        (TreeTrace.restrict_generic l E.tree E.souslin hk)]
      exact h K hk) hh
  rwa [val_check (show ∅ ∈ H from hh.one_mem), hv H hh] at h'

omit [TransitiveModel V] in
/-- Move validity between two equal extensions. -/
theorem good_eq (he : V = W) (h : Good V X B) : Good W X B := by
  subst W
  exact h

/-- Reading a space through a prescribed condition. -/
def shifted (D : Reading V) (h : v ∈ D.T) : Reading V :=
  ⟨D.T, D.X, D.I, _, D.tree, D.points, D.opens,
    Through.pull_mem D.tree h (prod_mem D.opens D.points) D.table, D.souslin⟩

/-- The basis of the modified reading is exactly the old basis on the shifted branch. -/
theorem shift_basis (D : Reading V) (hv : v ∈ D.T)
    (hh : IsGeneric D.poset H) (hk : IsGeneric D.poset K)
    (h : Through.Shift D.T v H K) : (shifted D hv).basis H = D.basis K := by
  have he (i) (hi : i ∈ D.I) : (shifted D hv).basic H i = D.basic K i := by
    ext a
    rw [Reading.basic, Reading.basic, ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right fun ha ↦ h.labels (fun _ h ↦ hh.subset h) (fun _ h ↦ hk.subset h)
      (ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩)
  ext U
  constructor
  · intro hu
    obtain ⟨i, hi, rfl⟩ := (shifted D hv).basis_index hu
    rw [he _ hi]
    exact D.mem_basis hi
  intro hu
  obtain ⟨i, hi, rfl⟩ := D.basis_index hu
  rw [← he _ hi]
  exact (shifted D hv).mem_basis hi

/-- A noncompact thin example on one branch gives one name which
works on all branches and remains thin on this branch. -/
theorem reading (ht : T ∈ M.carrier) (hs : IsBinarySouslinTreeIn M.carrier T) (hm : Merging T)
    (hh : IsGeneric (b3SouslinTreePoset T ht hs) H) (hp : PowBound (M.extend _ hh).carrier)
    (hn : ¬ SmallCompact.InModel (M.extend _ hh).carrier) :
    ∃ E : Reading M.carrier, E.T = T ∧ E.X = aleph2In M.carrier ∧ E.I = aleph1In M.carrier ∧
      OnAll E ∧ ThinAt (M.extend _ hh).carrier ZFSet.omega E.X (E.basis H) := by
  obtain ⟨D, hT, hd, h⟩ := on_branch ht hs hh hp hn
  obtain ⟨σ, hσ, hn, he⟩ := basis_name D
  have h0 := b2_empty_mem_souslinTree D.souslin
  obtain ⟨v, hv, hcone⟩ := Through.cone (F := fun V _ ↦ Good V) uniform
    (check_mem (empty_mem _) D.points)
    hσ (isName_check h0 _) hn hd (by
      rw [val_check (show ∅ ∈ H from hd.one_mem), he H hd]
      exact h.good)
  have hv' : v ∈ D.T := hd.subset hv
  have hm' : Merging D.T := by rw [hT]; exact hm
  refine ⟨shifted D hv', hT, h.points, h.opens, ?_, ?_⟩
  · intro K hk
    obtain ⟨L, hl, hvl, d, hw⟩ := Through.shift D.tree D.souslin hm' hv' hk
    have hgood := hcone L hl hvl
    rw [val_check (show ∅ ∈ L from hl.one_mem), he L hl] at hgood
    rw [shift_basis D hv' hk hl d]
    exact good_eq hw hgood
  obtain ⟨K, hk, _, d, _⟩ := Through.shift D.tree D.souslin hm' hv' hd
  rw [shift_basis D hv' hd hk d, d.same hv]
  subst T
  exact h.thin

end SpaceCase

end TopologyByExample.Forcing.TightIteration
