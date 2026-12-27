/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.BasisName

/-!
# A branch reading of a noncompact space of countable spread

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

/-- A reading with all labels present which suffices on one branch. -/
structure Example (E : Reading M.carrier) (H : Set ZFSet.{u}) (hh : IsGeneric E.poset H) :
    Prop where
  /-- Full length of the point labels. -/
  points : E.X = aleph2In M.carrier
  /-- Full range of open labels. -/
  opens : E.I = aleph1In M.carrier
  /-- Regularity, sequential compactness and failure of finite coverage. -/
  good : Good (M.extend _ hh).carrier E.X (E.basis H)
  /-- The obstruction to an uncountable discrete set. -/
  thin : ThinAt (M.extend _ hh).carrier ZFSet.omega E.X (E.basis H)

/-- Existence on the branch under consideration. The incidence table
can be arbitrary on the other branches. -/
theorem on_branch (ht : T ∈ M.carrier) (hs : IsBinarySouslinTreeIn M.carrier T)
    (hh : IsGeneric (b3SouslinTreePoset T ht hs) H) (hp : PowBound (M.extend _ hh).carrier)
    (hn : ¬ SmallCompact.InModel (M.extend _ hh).carrier) :
    ∃ E : Reading M.carrier, E.T = T ∧ ∃ he : IsGeneric E.poset H, Example E H he := by
  let V := (M.extend _ hh).carrier
  have hsub : M.carrier ⊆ V := subset_genericExtension _ hh.one_mem
  unfold SmallCompact.InModel Principle at hn
  push Not at hn
  obtain ⟨X, hx, B, hb, hsmall, ⟨hbase, hsep, hreg⟩, hseq, hthin, hbad⟩ := hn
  have hB : Sized V 1 B := ⟨hb, hsmall⟩
  have hX := points_small hp hx hB hsep
  obtain ⟨D, hd, hdb, hgood⟩ := corefine hb hbase hreg hseq hbad
  have hthin' : ThinAt V ZFSet.omega X D := by
    intro A ha hax h
    refine hthin A ha hax fun a h' ↦ ?_
    obtain ⟨U, hu, ha', hh⟩ := h a h'
    exact ⟨_, hdb hu, ha', hh⟩
  have ho : aleph1In V = aleph1In M.carrier := souslinTree_aleph1In_eq M ht hs hh
  have hk : aleph2In V = aleph2In M.carrier :=
    ccc_aleph2In_eq M _ (b3SouslinTreePoset_hasCCC T ht hs) hh
  obtain ⟨d⟩ := labels hX (hB.sub hd hdb) hgood
  rw [ho, hk] at d
  let Q (i a : ZFSet.{u}) := apply d.q a ∈ apply d.g i
  have hQ : Definable2 V Q := by
    have hq := d.points
    have hg := d.opens
    unfold Q
    zfdef [Deck.def_apply (V := V)]
    all_goals exact fun _ ha _ hb ↦ apply_mem ha hb
  have hm := pairSep_mem hQ (hsub aleph1In_mem) (hsub aleph2In_mem)
  have hr : ZFSet.pairSep Q (aleph1In M.carrier) (aleph2In M.carrier) ⊆
      ZFSet.prod (aleph1In M.carrier) (aleph2In M.carrier) := by
    intro z hz
    obtain ⟨_, hi, _, ha, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩
  obtain ⟨R, hR, he⟩ := HighDiamond.ground_relation hh (prod_mem aleph1In_mem aleph2In_mem) hm hr
  let E : Reading M.carrier := ⟨T, _, _, R, ht, aleph2In_mem, aleph1In_mem, hR, hs⟩
  have heq (i) (hi : i ∈ E.I) (a) (ha : a ∈ E.X) :
      a ∈ E.basic H i ↔ apply d.q a ∈ apply d.g i := by
    have h := he (ZFSet.pair i a)
    rw [TreePoset.pair_mem_sep, ZFSet.pair_mem_prod, and_iff_right hi, and_iff_right ha,
      and_iff_right (And.intro hi ha)] at h
    exact ZFSet.mem_sep.trans ((and_iff_right ha).trans h.symm)
  have hd' : Pulled E.X X D d.q (E.basis H) := by
    refine ⟨d.onto, ?_, ?_, ?_⟩
    · intro U hu
      obtain ⟨i, _, rfl⟩ := E.basis_index hu
      exact ZFSet.sep_subset
    · intro U hu
      obtain ⟨i, hi, rfl⟩ := E.basis_index hu
      exact ⟨_, apply_mem_codomain d.all.1 hi, heq i hi⟩
    intro U hu
    obtain ⟨i, hi, h⟩ := d.all.2 _ hu
    exact ⟨_, E.mem_basis hi, apply_eq_of_mem (isFunction_of_isFunc d.all.1) h ▸ heq i hi⟩
  exact ⟨E, rfl, hh, rfl, rfl, hd'.good (hsub aleph2In_mem) hx hd d.points hgood,
    hd'.thin d.points hthin'⟩

end SpaceCase

end TopologyByExample.Forcing.TightIteration
