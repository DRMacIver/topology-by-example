/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.FusionMix
public import TopologyByExample.Forcing.TreeIteration.LocalSuccessor

/-!
# Splicing and density along an initial segment

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreeIterPrefix

variable [TreeIteration.{u}]

open TreeIterLocal

export CSIter (le_concat)

/-- Every extension of the prefix can be strengthened to put the splice into `D`. -/
def Success {M : CTM.{u}} {δ : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (D q : ZFSet.{u}) : Prop :=
  let P := csIterPoset M (TreeIteration.spec M) hδ
  ∀ r, P.Le r (restrict q δ) → ∃ s, P.Le s r ∧ csIterConcat s δ q ∈ D

/-- Protect the prescribed level at each member of a finite family. -/
def Protect (M : CTM.{u}) (n : ℕ) (E : Finset ZFSet.{u}) (q p : ZFSet.{u}) : Prop :=
  ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ E → TreeIterKeep M hξ (zfNat n) q p

/-- The two closure assumptions used in the prefix induction. -/
structure Goal (M : CTM.{u}) {δ β : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (n : ℕ) (L : Finset ZFSet.{u}) (p D : ZFSet.{u}) : Prop where
  sub : δ ⊆ β
  later : ∀ ξ ∈ L, ξ ∈ dom p ∧ ξ ∉ δ
  mem : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P
  internal : D ∈ M.carrier
  dense : ∀ r, (csIterPoset M (TreeIteration.spec M) hδ).Le r (restrict p δ) →
    ∃ u, (csIterPoset M (TreeIteration.spec M) hβ).Le u p ∧
      (csIterPoset M (TreeIteration.spec M) hδ).Le (restrict u δ) r ∧ u ∈ D ∧ Protect M n L u p
  down : ∀ u, (csIterPoset M (TreeIteration.spec M) hβ).Le u p → u ∈ D →
    ∀ v, (csIterPoset M (TreeIteration.spec M) hβ).Le v u → v ∈ D

variable {M : CTM.{u}} {β δ η ξ p q r s t A f D : ZFSet.{u}}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hη : η ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {n : ℕ} {L : Finset ZFSet.{u}}

/-- Splicing below the protected coordinates leaves their comparison unchanged. -/
theorem protect_concat {E : Finset ZFSet.{u}}
    (hp : IsFunction p) (hv : IsFunction (csIterConcat s η p))
    (hE : ∀ ξ ∈ E, ξ ∈ dom p ∧ ξ ∉ η) :
    Protect M n E q (csIterConcat s η p) ↔ Protect M n E q p := by
  unfold Protect
  refine forall_congr' fun ξ => forall_congr' fun hξ => imp_congr_right fun h => ?_
  unfold TreeIterKeep
  rw [concat_apply hp hv (hE ξ h).1 (hE ξ h).2]

/-- The induction hypotheses survive strengthening an initial segment up to `δ`. -/
theorem Goal.splice (H : Goal M hδ hβ n L p D) (hsub : η ⊆ δ)
    (hs : (csIterPoset M (TreeIteration.spec M) hη).Le s (restrict p η)) :
    Goal M hδ hβ n L (csIterConcat s η p) D := by
  let S := TreeIteration.spec M
  have hηβ : η ⊆ β := fun _ h => H.sub (hsub h)
  obtain ⟨hv, hres, hvp, _⟩ := csIterConcat_props S hη hβ hηβ hs.mem_left H.mem hs
  have hdom := ((csIterPoset_le_iff S hβ).mp hvp).2.2.1
  refine ⟨H.sub, fun ξ h => ⟨hdom (H.later ξ h).1, (H.later ξ h).2⟩, hv, H.internal,
    fun r hr => ?_, fun u hu => H.down u (hu.trans hvp)⟩
  obtain ⟨u, hu, hur, huD, huL⟩ := H.dense r (hr.trans (csIter_le_restrict S hδ hβ hvp))
  have hus := csIter_le_restrict S hη hδ (hur.trans hr)
  rw [restrict_restrict_of_subset hsub, restrict_restrict_of_subset hsub, hres] at hus
  refine ⟨u, le_concat S hη hβ hηβ hs hu hus, hur, huD, ?_⟩
  exact (protect_concat ((mem_csIterP S hβ).mp H.mem).2.1 ((mem_csIterP S hβ).mp hv).2.1
    (fun ξ h => ⟨(H.later ξ h).1, fun hx => (H.later ξ h).2 (hsub hx)⟩)).mpr huL

end TopologyByExample.Forcing.TreeIterPrefix
