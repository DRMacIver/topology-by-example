/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.Comparison
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideTable

/-!
# A named guide cover in the two prefix extensions

The old guide cover consists of exactly the same sets when its order
is lifted. If another presentation uses the same condition set and
inclusion order, the same guides work for it as well. For a name with
small rows, the full table of names and all comparisons between them
are preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open CaptureIteration CapturePatterns

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {D S X y : ZFSet.{u}} {wide : Bool}

/-- A guide cover depends only on the carrier of its inclusion order. -/
theorem CaptureIteration.GuideCover.transfer {P : ForcingPoset V} {Q : ForcingPoset W}
    (H : GuideCover P D S) (ho : Q.SetOrder) (he : Q.P = P.P) : GuideCover Q D S :=
  ⟨ho, fun _ hd _ hp ↦ he.symm ▸ H.subset hd hp, H.meet, fun _ hp ↦ H.cover (he ▸ hp)⟩

/-- The very same cover works on the lifted order. -/
theorem CaptureIteration.GuideCover.lift {P : ForcingPoset V} (H : GuideCover P D S)
    (h : V ⊆ W) : GuideCover (P.lift h) D S :=
  H.transfer ⟨H.order.nonempty, H.order.le_iff⟩ rfl

namespace CaptureWide.Comparison

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcingPoset N.carrier}
  {A : P.Name} (c : Comparison P Q)

include c

/-- The old names remain valid at every index. -/
theorem entries (H : EntryNames P X wide) : EntryNames Q X wide := by
  refine ⟨c.over.fixed.sub H.mem, fun _ he ↦ ?_⟩
  rw [entries_eq c.over.fixed.aleph1] at he
  rw [c.eq]
  exact (H.name he).lift _

/-- The same table covers all names for the guides in the larger model. -/
theorem guides (H : GuideTable P A X wide) (hs : A.SmallRows (letters M.carrier wide)) :
    GuideTable Q (c.name A) X wide := by
  have he := c.over.fixed.aleph1
  refine ⟨?_, fun G hg ↦ ?_⟩
  · rw [letters_eq he, he]
    exact c.enumeration H.table hs
  obtain ⟨R, hR⟩ := H.covers G (c.ground hg)
  rw [letters_eq he, c.eval_name]
  exact ⟨_, hR.lift (c.accurate hg).sub⟩

/-- Transfer the table and its row together, retaining the original code. -/
theorem guide_row (H : GuideTable P A X wide) (hs : A.SmallRows (letters M.carrier wide))
    (hy : y = row M.carrier P.P P.le X wide) :
    GuideTable Q (c.name A) X wide ∧ y = row N.carrier Q.P Q.le X wide :=
  ⟨c.guides H hs, hy.trans (c.row_eq H.names.name).symm⟩

end CaptureWide.Comparison

end TopologyByExample.Forcing
