/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.TrivialLabels
public import TopologyByExample.Forcing.HereditaryRows.UnboundedBook
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FilledTowers.Unbounded
import TopologyByExample.Forcing.MixedIteration.Rule
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Keeping an unbounded family through free set stages

A family of sets below graphs is unbounded if and only if it is
unbounded with one empty label. The labelled preservation theorem
for free set forcing now applies, even when other stages are only
known to preserve ordinary unboundedness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel CanjarIteration CanjarQSet FreePoset

variable {M : CTM.{u}} {A : ZFSet.{u}} {B : Book M}

/-- In a finite support iteration keeping an increasing family below
graphs unbounded, one can freely intersperse free set forcings. -/
theorem unbounded_of_free_or_keep (hA : A ∈ M.carrier) (hi : Increasing (aleph1In M.carrier) A)
    (hd : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ A →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ A)
    (hu : Unbounded M.carrier (aleph1In M.carrier) A)
    (step : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β →
      ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) A →
        (∃ S, Thin (M.extend _ hK).carrier S ∧ ∃ e ∈ (M.extend _ hK).carrier,
          IsCopy (freeParts (M.extend _ hK).carrier S) (promises (M.extend _ hK).carrier S)
            (B.rel hβ K) (aleph1In (M.extend _ hK).carrier) e) ∨
        CanjarIteration.KeepsFamily (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K)
          (aleph1In M.carrier) A)
    (α : ZFSet.{u}) (hα : B.Index α) (G) (hG : IsGeneric (B.poset hα) G) :
    Unbounded (M.extend _ hG).carrier (aleph1In M.carrier) A := by
  have hw := omega_mem (M := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have hz := singleton_mem (empty_mem M.carrier)
  have hc := isCountableIn_prod (prod_mem hw hw) hw
    (isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega) isCountableIn_omega
  refine (labelledUnbounded_extend hz hw ZFSet.omega_zero hc hA hi ?_ (hu.labelled hw)
    α hα G hG).unbounded h0 ZFSet.omega_zero
  intro β hβ hg K hK
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 := B.aleph1_stage (B.index_lt hβ) hK
  have hr : B.rel hβ K ∈ (M.extend _ hK).carrier := B.listed_mem _ (B.name_mem hβ) hK
  refine .inl fun hu ↦ ?_
  rcases step β hβ hg K hK (hu.unbounded h0 ZFSet.omega_zero) with ⟨S, hS, e, he, hcopy⟩ | ht
  · refine .inl fun k hk ↦ ?_
    have ha := hu.catches (N₀ := M.carrier) hi (hs aleph1In_mem) (hs hz) (hs hw)
      ZFSet.omega_zero (hs hA) hk
    have hsp : Spined (M.extend _ hK).carrier (aleph1In M.carrier)
        (ZFSet.prod ZFSet.omega ZFSet.omega) A (starts M.carrier k) :=
      (MixedTower.spined_starts hd).mono hs
    rw [← h1] at ha hsp ⊢
    refine hcopy.keepsLabels hS hr he (hs hz) (hs hw) (hs (prod_mem hw hw))
      (hc.in_larger_model hs) (fun n hn ↦ ⟨n, hn, fun _ h ↦ h⟩) ?_
      (fun _ h ↦ subset_of_mem_starts h) (hs hA) hsp ha
    intro y hy m hm
    obtain rfl := ZFSet.mem_singleton.mp hy
    rwa [show m \ (∅ : ZFSet.{u}) = m from ZFSet.ext fun _ ↦ ZFSet.mem_sdiff.trans
      (and_iff_left (ZFSet.notMem_empty _))]
  obtain ⟨hrefl, -, htr⟩ :=
    (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) (B.name_mem hβ)).mp hg.1 _ hK
  exact .inr (ht.labelled (hs aleph1In_mem) (hs hw) hr hrefl htr)

assert_standard_axioms unbounded_of_free_or_keep

end TopologyByExample.Forcing.Book
