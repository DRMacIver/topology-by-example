/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.SpaceLetters

/-!
# Validity of the space name at the guessed stage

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

/-- All tests for the iterand on the smaller model. -/
theorem Cut.valid {N : CTM.{u}} {E : Reading M.carrier} (d : Cut N.carrier E δ x)
    (l : N.carrier ⊆ M.carrier) (hm : Merging E.T) (hs : Small N.carrier δ)
    (hall : OnAll E) (hconv : Converges E N δ)
    (hmiss : ∀ K, IsGeneric E.poset K → Misses E K δ) : d.earlier.Valid := by
  have hu : OnAll d.earlier := by
    apply all_of_larger d.earlier l E.souslin
    intro K hk
    have hh : IsGeneric E.poset K := hk
    have hk' : IsGeneric d.earlier.poset K := TreeTrace.restrict_generic l d.tree d.souslin hh
    have h := d.agrees (H := K) (fun _ h ↦ hh.subset h)
    have hbase := (hall K hh).1
    refine ⟨⟨h.base hbase.1, h.regular hbase.2⟩, ?_,
      (uncovered_iff d.earlier hk').mpr (h.misses (hmiss K hh))⟩
    intro f hf hfn
    have hfm := souslinTree_sequence_mem _ _ _ hk' d.points hf hfn
    obtain ⟨a, ha, r, hr, hr', hi, hc⟩ := hconv K hh _ hfm hfn
    exact ⟨a, ha, r, subset_genericExtension _ hk'.one_mem hr, hr', hi, h.convergence ha hc⟩
  exact ⟨hm, hs, fun _ h ↦ d.indices ▸ (show _ ∈ E.I from h), fun K hk ↦ (hu K hk).1,
    fun K hk ↦ (hu K hk).2.1, fun K hk ↦ (uncovered_iff _ hk).mp (hu K hk).2.2⟩

/-- Guess a final space and carry out both tests at the very same cut. -/
theorem at_cut (c : Campaign hg T) (E : Reading (M.extend _ hg).carrier)
    (hT : E.T = T) (hm : Merging T) (hx : E.X = aleph2In M.carrier)
    (hi : E.I = aleph1In M.carrier) (hall : OnAll E) :
    ∃ δ, ∃ hd : δ ∈ aleph2In M.carrier, ∃ x, ∃ d : Cut (stage hg hd).carrier E δ x,
      d.earlier.Valid ∧ ResponseAt hg T
        (tab (aleph2In M.carrier) (aleph1In M.carrier) T False (writes E)) δ x hd := by
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hb := tab_mem (mode := False) (hsub aleph2In_mem) (hsub aleph1In_mem) c.last (writes_def E)
  have hr := (convergence c E hT hx hall).and (misses c E hT hx (hi.trans c.one.symm) hall)
  obtain ⟨δ, hd, ho, hconv, x, h⟩ := c.choose hr hb tab_sub
  have hN := ground_subset hg hd
  have hl := c.lift hd
  have he := hl.one.symm.trans c.one
  have hread : ReadAt E.X E.I E.T δ x False (writes E) := by
    rw [hx, hi, hT]
    exact ⟨isOrdinal_aleph2In.isTransitive _ hd,
      (isOrdinal_aleph2In.mem hd).isTransitive _ ho (omega_subset_aleph1In ZFSet.omega_zero),
      h.reads⟩
  have d : Cut (stage hg hd).carrier E δ x :=
    ⟨hT.symm ▸ hN c.tree, hT.symm ▸ c.earlier hd, hi.trans he.symm,
      hN (trans aleph2In_mem hd), h.mem, hT.symm ▸ h.tag, hread⟩
  refine ⟨δ, hd, x, d, d.valid hl.sub (by rw [hT]; exact hm) ?_ hall
    (hconv.1 hd) hconv.2, h⟩
  unfold CohenSymmetry.Small SmallIn
  rw [he]
  exact (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hd).in_larger_model hN

end SpaceCase

end TopologyByExample.Forcing.TightIteration
