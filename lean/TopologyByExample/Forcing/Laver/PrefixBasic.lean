/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.FusionMix
public import TopologyByExample.Forcing.Laver.LocalSuccessor

/-!
# Splicing and density along an initial segment

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverIterPrefix

open LaverIterLocal

/-- A condition extends a splice as soon as it extends the original condition
and its prefix extends the replacement prefix. -/
theorem le_concat {M : CTM.{u}} {κ δ β p r v : ZFSet.{u}} (S : CSIterSpec M κ)
    (hδ : δ ∈ insert κ κ) (hβ : β ∈ insert κ κ) (hsub : δ ⊆ β)
    (hr : (csIterPoset M S hδ).Le r (restrict p δ))
    (hv : (csIterPoset M S hβ).Le v p) (hvr : (csIterPoset M S hδ).Le (restrict v δ) r) :
    (csIterPoset M S hβ).Le v (csIterConcat r δ p) := by
  obtain ⟨hu, hres, _, _⟩ := csIterConcat_props S hδ hβ hsub hr.mem_left hv.mem_right hr
  have hvS := (mem_csIterP S hβ).mp hv.mem_left
  have hpS := (mem_csIterP S hβ).mp hv.mem_right
  have huS := (mem_csIterP S hβ).mp hu
  have hinit := (csIterPoset_le_iff S hδ).mp hvr
  have htail := (csIterPoset_le_iff S hβ).mp hv
  have hdr (ξ) (hx : ξ ∈ dom (csIterConcat r δ p)) (hd : ξ ∈ δ) : ξ ∈ dom r := by
    rw [← hres, dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨hx, hd⟩
  have hdp (ξ) (hx : ξ ∈ dom (csIterConcat r δ p)) (hd : ξ ∉ δ) : ξ ∈ dom p := by
    obtain ⟨σ, hσ⟩ := mem_dom.mp hx
    rcases ZFSet.mem_union.mp hσ with h | h
    · exact (hd (((mem_csIterP S hδ).mp hr.mem_left).2.2.1 (mem_dom.mpr ⟨_, h⟩))).elim
    exact mem_dom.mpr ⟨_, (ZFSet.mem_sep.mp h).1⟩
  have hdom : dom (csIterConcat r δ p) ⊆ dom v := by
    intro ξ hx
    by_cases hd : ξ ∈ δ
    · have hvd := hinit.2.2.1 (hdr ξ hx hd)
      rw [dom_restrict] at hvd
      exact (ZFSet.mem_inter.mp hvd).1
    exact htail.2.2.1 (hdp ξ hx hd)
  refine (csIterPoset_le_iff S hβ).mpr ⟨hv.mem_left, hu, hdom, fun ξ hξβ hx => ?_⟩
  by_cases hd : ξ ∈ δ
  · have h := hinit.2.2.2 ξ hd (hdr ξ hx hd)
    rw [← hres, apply_restrict hvS.2.1 (hdom hx) hd, apply_restrict huS.2.1 hx hd,
      restrict_restrict_of_subset ((csIter_isOrdinal S hδ).isTransitive _ hd)] at h
    exact h
  · rw [concat_apply hpS.2.1 huS.2.1 (hdp ξ hx hd) hd]
    exact htail.2.2.2 ξ hξβ (hdp ξ hx hd)

/-- Every extension of the prefix can be strengthened to put the splice into `D`. -/
def Success {M : CTM.{u}} {δ : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (D q : ZFSet.{u}) : Prop :=
  let P := csIterPoset M (laverIterSpec M) hδ
  ∀ r, P.Le r (restrict q δ) → ∃ s, P.Le s r ∧ csIterConcat s δ q ∈ D

/-- Protect the prescribed level at each member of a finite family. -/
def Protect (M : CTM.{u}) (n : ℕ) (E : Finset ZFSet.{u}) (q p : ZFSet.{u}) : Prop :=
  ∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ E → LaverIterKeep M hξ (zfNat n) q p

/-- The two closure assumptions used in the prefix induction. -/
structure Goal (M : CTM.{u}) {δ β : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (n : ℕ) (L : Finset ZFSet.{u}) (p D : ZFSet.{u}) : Prop where
  sub : δ ⊆ β
  later : ∀ ξ ∈ L, ξ ∈ dom p ∧ ξ ∉ δ
  mem : p ∈ (csIterPoset M (laverIterSpec M) hβ).P
  internal : D ∈ M.carrier
  dense : ∀ r, (csIterPoset M (laverIterSpec M) hδ).Le r (restrict p δ) →
    ∃ u, (csIterPoset M (laverIterSpec M) hβ).Le u p ∧
      (csIterPoset M (laverIterSpec M) hδ).Le (restrict u δ) r ∧ u ∈ D ∧ Protect M n L u p
  down : ∀ u, (csIterPoset M (laverIterSpec M) hβ).Le u p → u ∈ D →
    ∀ v, (csIterPoset M (laverIterSpec M) hβ).Le v u → v ∈ D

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
  unfold LaverIterKeep
  rw [concat_apply hp hv (hE ξ h).1 (hE ξ h).2]

/-- The induction hypotheses survive strengthening an initial segment up to `δ`. -/
theorem Goal.splice (H : Goal M hδ hβ n L p D) (hsub : η ⊆ δ)
    (hs : (csIterPoset M (laverIterSpec M) hη).Le s (restrict p η)) :
    Goal M hδ hβ n L (csIterConcat s η p) D := by
  let S := laverIterSpec M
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

end TopologyByExample.Forcing.LaverIterPrefix
