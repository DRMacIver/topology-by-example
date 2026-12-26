/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.FillRow

/-!
# Solving finite requests from one earlier level

Treat the finitely many tails separately. The choices of the tuple
are on disjoint coordinates, and a strengthening of the source does
not spoil any earlier positive answer.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

/-- After exchanging the cones of a and p we can strengthen and return. -/
theorem across (hm : Merging D.T) (ha : a ∈ level D.T β) (hp : p ∈ level D.T β)
    (ht : t ∈ D.T) (hat : a ⊆ t) (hr : r ∈ D.T) (hsr : replacePrefix p t ⊆ r) :
    ∃ d ∈ D.T, t ⊆ d ∧ replacePrefix p d = r := by
  obtain ⟨ha', hda⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨hp', hdp⟩ := ZFSet.mem_sep.mp hp
  have he := hdp.trans hda.symm
  have hle : dom p ⊆ dom t := by rw [he]; exact dom_sub hat
  have hs := (D.bare hm).shifted hp' ht hle
  have hd : dom a ⊆ dom (replacePrefix p t) := by
    rw [(D.bare hm).shift_dom hp' ht hle]; exact dom_sub hat
  refine ⟨_, (D.bare hm).shifted ha' hr (fun _ h ↦ dom_sub hsr (hd h)), ?_,
    ((D.bare hm).switch ha' hp' hr he.symm (fun _ h ↦ hsr (prefix_sub _ _ h))).symm⟩
  have h := (D.bare hm).shift_mono hs hr hsr ha' hd
  rwa [← (D.bare hm).switch hp' ha' ht he hat] at h

/-- A finite set of classes, with one finite family of tests for all of them. -/
theorem groups (hm : Merging D.T) (hab : α ⊆ β)
    (ha : a ∈ level D.T β) (hb : b ∈ level D.T α)
    (hh : D.Full (level D.T α) b H) (hj : J ∈ b3FinSubsetsIn V H) (hy : y ∈ D.Y)
    (ht : t ∈ D.T) (hat : a ⊆ t) {P : Set ZFSet.{u}} (hP : P.Finite)
    (hp : ∀ p ∈ P, p ∈ level D.T β ∧ b ⊆ p) :
    ∃ d ∈ D.T, t ⊆ d ∧ ∃ z ∈ D.rows β,
      ∀ w ∈ level D.T β, replacePrefix b w ∈ P →
        Passes J (source b w d) (D.view (level D.T α) w z) := by
  have hα := D.ht_level hb
  have hβ := D.ht_level ha
  have hl := level_mem D.tree hα
  have hsub := ((mem_finSubsetsIn_iff hh.mem).mp hj).1
  have hlen {r} (har : a ⊆ r) : β ⊆ dom r := by rw [← (ZFSet.mem_sep.mp ha).2]; exact dom_sub har
  induction P, hP using Set.Finite.induction_on with
  | empty =>
    obtain ⟨x, hx, -⟩ := D.constant_row hβ hy
    exact ⟨t, ht, fun _ h ↦ h, x, hx, fun _ _ h ↦ (Set.notMem_empty _ h).elim⟩
  | @insert p P _ _ ih =>
    obtain ⟨hpl, hbp⟩ := hp p (Set.mem_insert _ _)
    obtain ⟨s, hs, hts, z, hz, he⟩ := ih (fun _ h ↦ hp _ (Set.mem_insert_of_mem _ h))
    have has : a ⊆ s := fun _ h ↦ hts (hat h)
    have hps := (D.bare hm).shifted (ZFSet.mem_sep.mp hpl).1 hs (by
      rw [(ZFSet.mem_sep.mp hpl).2]; exact hlen has)
    obtain ⟨r, hr, hsr, u, hu, hj'⟩ := D.full_frequent hl (trans hl hb) hh hj _ hps
      fun _ h ↦ prefix_sub _ _ (hbp h)
    obtain ⟨d, hd, hsd, hed⟩ := D.across hm ha hpl hs has hr hsr
    obtain ⟨x, hx, hx'⟩ := D.fill hm hab hb hpl hu hz
    refine ⟨d, hd, fun _ h ↦ hsd (hts h), x, hx, fun w hw hw' ↦ ?_⟩
    by_cases h : replacePrefix b w = p
    · rw [(hx' _ hw).1 h, source, h, hed]
      exact hj'
    rw [(hx' _ hw).2 h]
    have hu' := D.source_node hm hab hb hw hs (hlen has)
    have hd' := D.source_node hm hab hb hw hd (hlen fun _ h ↦ hsd (has h))
    have hw' := he _ hw ((Set.mem_insert_iff.mp hw').resolve_left h)
    obtain ⟨hv, hv'⟩ := ZFSet.mem_sep.mp (D.change_level hm hb hw hab)
    exact D.passes_up (fun _ h ↦ hh.sub (hsub h)) hu'.1 hu'.2 hd'.1
      ((D.bare hm).shift_mono hs hd hsd hv (by rw [hv']; exact hlen has))
      (D.view_row hm hα hab hw hz) hw'

end Chart

end TopologyByExample.Forcing.LevelSelection
