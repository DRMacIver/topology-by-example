/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ArclessAttachmentBase

/-!
# Contracting the attached copies onto the core

Choose a contraction of each attached copy fixing its root and apply all the
contractions coordinatewise. A root coordinate never becomes active, so the
deformation stays in the attachment and fixes the core. Product continuity
applies even at accumulation points of the roots.

For path connectedness alone it suffices that every point of an attached copy
can be joined to its root. Paths in the core then join the roots to each other.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set ContinuousMap

namespace TopologyByExample.ArclessAttachment

variable {X T : Type*} [TopologicalSpace X] [TopologicalSpace T] (d : ℕ → X) (r : ℕ → T)

/-- If the attached copies admit contractions relative to their roots, the attachment is homotopy
equivalent to its core. -/
public theorem nonempty_homotopyEquiv
    (h : ∀ t : T, (ContinuousMap.id T).HomotopicRel (ContinuousMap.const T t) {t}) :
    Nonempty (Space d r ≃ₕ X) := by
  let F (n : ℕ) : (ContinuousMap.id T).HomotopyRel (ContinuousMap.const T (r n)) {r n} :=
    Classical.choice (h (r n))
  let H (p : unitInterval × Space d r) :=
    (p.2.val.1, fun n ↦ F n (p.1, p.2.val.2 n))
  have hroot (p : unitInterval × Space d r) (n : ℕ) (hn : p.2.val.2 n = r n) :
      (H p).2 n = r n := by
    change F n (p.1, p.2.val.2 n) = r n
    rw [hn]
    exact (F n).eq_fst p.1 (mem_singleton _)
  have hgood (p : unitInterval × Space d r) : Good d r (H p) := by
    intro n hn
    obtain ⟨hd, hr⟩ := p.2.property n (fun he ↦ hn (hroot p n he))
    exact ⟨hd, fun m hm ↦ hroot p m (hr m hm)⟩
  have hc : Continuous H := by
    have hz : Continuous (fun p : unitInterval × Space d r ↦ p.2.val) :=
      continuous_subtypeVal.comp continuous_snd
    exact hz.fst.prodMk (continuous_pi fun n ↦ (F n).continuous.comp
      (continuous_fst.prodMk ((continuous_apply n).comp hz.snd)))
  let proj : C(Space d r, X) := ⟨fun z ↦ z.val.1, continuous_subtypeVal.fst⟩
  let incl : C(X, Space d r) := ⟨core d r, continuous_core d r⟩
  have hmove : (ContinuousMap.id _).Homotopic (incl.comp proj) :=
    ⟨{ toFun := fun p ↦ ⟨H p, hgood p⟩
       continuous_toFun := hc.subtype_mk _
       map_zero_left := fun z ↦ Subtype.ext (Prod.ext rfl
         (funext fun n ↦ (F n).apply_zero (z.val.2 n)))
       map_one_left := fun z ↦ Subtype.ext (Prod.ext rfl
         (funext fun n ↦ (F n).apply_one (z.val.2 n))) }⟩
  exact ⟨⟨proj, incl, hmove.symm, Homotopic.refl (ContinuousMap.id X)⟩⟩

/-- Attaching copies admitting contractions relative to their roots preserves and
reflects contractibility. -/
public theorem contractible_iff
    (h : ∀ t : T, (ContinuousMap.id T).HomotopicRel (ContinuousMap.const T t) {t}) :
    ContractibleSpace (Space d r) ↔ ContractibleSpace X :=
  (nonempty_homotopyEquiv d r h).elim fun e ↦ e.contractibleSpace_iff

/-- Attaching path-connected copies preserves and reflects path preconnectedness. -/
public theorem pathPreconnected_iff [PathConnectedSpace T] :
    PathPreconnectedSpace (Space d r) ↔ PathPreconnectedSpace X := by
  constructor
  · intro _
    have hp : Continuous (fun z : Space d r ↦ z.val.1) := continuous_subtypeVal.fst
    exact ⟨fun x y ↦ (PathPreconnectedSpace.joined (core d r x) (core d r y)).map hp⟩
  intro _
  have hj (z : Space d r) : Joined z (core d r z.val.1) := by
    rcases core_or_leaf z with ⟨x, rfl⟩ | ⟨n, t, rfl⟩
    · exact Joined.refl _
    · change Joined (leaf d r n t) (core d r (d n))
      rw [← leaf_root]
      exact (PathConnectedSpace.joined t (r n)).map (continuous_leaf d r n)
  exact ⟨fun x y ↦ (hj x).trans
    (((PathPreconnectedSpace.joined x.val.1 y.val.1).map (continuous_core d r)).trans
      (hj y).symm)⟩

end TopologyByExample.ArclessAttachment
