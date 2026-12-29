/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Family
public import TopologyByExample.Forcing.CompactPoints.Reflect
public import TopologyByExample.Forcing.FarRelationRows.Alternation
public import TopologyByExample.Forcing.FarRelationRows.GuessForm

/-!
# Sequentially compact families in the last model

We consider an iteration of length `ω₂` over a model of GCH with a book of guesses.

* `FreesGuesses B hG`: if the relation guessed at a limit stage describes a sequentially compact
  family which omits the point of an ultrafilter, then the relation of being far has a free sequence
  in the last model.
* `seqCompactPointsFullIn_of_freesGuesses`: under this hypothesis each sequentially compact family
  of points in the last model contains the points of all ultrafilters, unless the relation of being
  far has a free sequence of length `ω₁`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect FarRelationRows MillerReflect SymmetricSystems

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **The guessed families are treated.** If the relation guessed at a stage without a largest
element describes a sequentially compact family which omits the point of an ultrafilter, then the
relation of being far which it describes has a free sequence in the last model. -/
@[expose] def FreesGuesses (B : FarRelationRows.Book M) (hG : IsGeneric (full S) G) : Prop :=
  ∀ α (hα : α ∈ aleph2In M.carrier), α ∈ limits M → ∀ C p : ZFSet.{u},
    C = decodeRel (stage hG hα).carrier α (val (upTo (S := S) α G)
      (guessName B α (poset (S := S) hα).P)) →
    p = powersetIn (stage hG hα).carrier ZFSet.omega →
    Omits (stage hG hα).carrier (relOf p C) (famOf p C) (ultOf p C) →
      HasFreeSequenceOver (stage hG hα).carrier (finalModel hG).carrier (relOf p C)

/-- **The principle on sequentially compact families.** If the guessed families are treated, then
the last model satisfies the principle. -/
theorem seqCompactPointsFullIn_of_chStages {B : FarRelationRows.Book M} (hAll : CHStages S)
    (hGCH : GCHIn M.carrier) (hS : (full S).P ⊆ PartitionForcing.Small M.carrier)
    (hG : IsGeneric (full S) G) (h : FreesGuesses B hG) :
    SeqCompactPointsFullIn (finalModel hG).carrier := by
  refine seqCompactPointsFullIn_of_counterexample fun R hR F hF z hz hc ↦ ?_
  obtain ⟨c, hcm, ⟨hcf, hcs⟩, hcl⟩ :=
    exists_list_of_small hGCH B.W_mem B.listing B.e_mem B.pairing hS
  obtain ⟨ν, -, -, hν, hνG⟩ := exists_guessing_relations_of_chStages hAll B.g_mem B.guessing B.e_mem
    B.pairing hcm hcf hcs B.i_mem B.tripling
  obtain ⟨α, hα, hb, hRR, hc'⟩ := exists_stage_points hG hAll (hνG G hG) hR hF hz hc
  have hlast : NoLast α := fun y hy ↦ by
    have hyN := trans (ground_subset hG (trans aleph2In_mem hα)) hy
    obtain ⟨β, hβ, h⟩ := hb _ (singleton_mem hyN) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hy)
      (isCountableIn_singleton hyN)
    exact ⟨β, hβ, h (ZFSet.mem_singleton.mpr rfl)⟩
  have hv : val (upTo (S := S) α G) (guessName B α (poset (S := S) hα).P) =
      val (upTo (S := S) α G) (apply ν α) :=
    val_guessName_later B hG hα hα (fun _ h ↦ h) hcl (hν α hα).1 (hν α hα).2
  have hCm : decodeRel (stage hG hα).carrier α (val (upTo (S := S) α G) (apply ν α)) ∈
      (stage hG hα).carrier := decodeRel_mem (ground_stage hG hα (trans aleph2In_mem hα))
    ⟨_, trans (codes_mem _ triples_mem) (hν α hα).1, code_name _ triples_mem (hν α hα).1, rfl⟩
  exact (h α hα (ZFSet.mem_sep.mpr ⟨hα, hlast⟩) _ _ (by rw [hv]) rfl
    ⟨⟨relOf_mem hCm, hc'.far⟩, famOf_mem hCm, hc'.ultra, hc'.family, ultOf_mem hCm,
      hc'.ultra_point, hc'.not_point⟩).lift (stage_subset hG hα) (stage_subset hG hα)
        (fun _ h ↦ h) (stage_aleph1In_eq_of_proper hG hAll.proper hα) hRR

@[inherit_doc seqCompactPointsFullIn_of_chStages]
theorem seqCompactPointsFullIn_of_freesGuesses {B : FarRelationRows.Book M} (hAll : AllPic S)
    (hGCH : GCHIn M.carrier) (hS : (full S).P ⊆ PartitionForcing.Small M.carrier)
    (hG : IsGeneric (full S) G) (h : FreesGuesses B hG) :
    SeqCompactPointsFullIn (finalModel hG).carrier :=
  seqCompactPointsFullIn_of_chStages (hAll.chStages (gchIn_implies_chIn hGCH)) hGCH hS hG h

end TopologyByExample.Forcing.CompactPoints
