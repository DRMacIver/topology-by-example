/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Start.FixedAfter
public import TopologyByExample.Forcing.Capture.Steps.Wide.Accurate
public import TopologyByExample.Forcing.Capture.Frame.Start.Choice

/-!
# Preserving a choice between a tree and a positive trace

For a forcing adding no countable subsets of old sets, preservation of
the trace chain condition is equivalent to preservation of the chain
condition of each old positive order. Thus the preservation decision
moves upwards by the product criterion. In the other case a condition
forcing destruction of an old order keeps doing so by agreement on
countable sets in the two extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureStart CaptureEvents CapturePatterns

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X m B : ZFSet.{u}}

namespace CaptureStart.FixedCounts

/-- The positive Borel traces are the same in the two models. -/
theorem positives_eq (h : FixedCounts V W) (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    positives W X m = positives V X m := by
  ext A
  rw [mem_positives, mem_positives, h.borel_eq hx hm, h.positive_iff hx hm]

/-- Equality of the positive forcing orders, including the top elements. -/
theorem positiveOrder_eq (h : FixedCounts V W) (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (hp : Positive V X m (tuples V X m)) (hp' : Positive W X m (tuples W X m)) :
    positiveOrder (h.sub hx) (trans omega_mem hm) hp' =
      (positiveOrder hx (trans omega_mem hm) hp).lift h.sub := by
  apply CaptureWide.poset_eq
  · exact h.positives_eq hx hm
  · change ZFSet.pairSep _ (positives W X m) (positives W X m) = _
    rw [h.positives_eq hx hm]
    rfl
  exact tuples_ext h.sub hx hm

/-- The chain condition in the larger model amounts to preserving all the
positive orders from the smaller one. -/
theorem traceCCC_iff (h : FixedCounts V W) (hx : X ∈ V) :
    TraceCCC W X ↔ ∀ m, ∀ hm : m ∈ ZFSet.omega, ∀ hp : Positive V X m (tuples V X m),
      ThinIn W (positiveOrder hx (trans omega_mem hm) hp) := by
  constructor
  · intro ht m hm hp C hc hs hd
    have hs' : C ⊆ positives W X m := by rw [h.positives_eq hx hm]; exact hs
    refine ht m hm C hc (fun _ ha ↦ (mem_positives.mp (hs' ha)).1)
      (fun _ ha ↦ (mem_positives.mp (hs' ha)).2) fun A ha B hb hn hab ↦ ?_
    exact hd _ ha _ hb hn ((positiveOrder_compat (hs ha) (hs hb)).mpr
      ((h.positive_iff hx hm).mp hab))
  intro ht m hm C hc hs ha hd
  have hs' : C ⊆ positives V X m := by
    rw [← h.positives_eq hx hm]
    exact fun _ h ↦ mem_positives.mpr ⟨hs h, ha _ h⟩
  rcases ZFSet.eq_empty_or_nonempty C with rfl | ⟨A, hA⟩
  · exact isCountableIn_empty
  have hpos := positive_mono (mem_positives.mp (hs' hA)).2
    (borel_sub hx (trans omega_mem hm) (mem_positives.mp (hs' hA)).1)
  refine ht _ hm hpos _ hc hs' fun A hA B hB hn hab ↦ ?_
  exact hd _ hA _ hB hn ((h.positive_iff hx hm).mpr
    ((positiveOrder_compat (hs' hA) (hs' hB)).mp hab))

end CaptureStart.FixedCounts

namespace CaptureWide.Accurate

variable {M N : CTM.{u}} {G : Set ZFSet.{u}} {P Q : ForcingPoset M.carrier}

/-- Old ccc orders stay ccc. -/
theorem ccc (h : Accurate V W) {P : ForcingPoset V} (hc : HasCCC V P) :
    HasCCC W (P.lift h.sub) :=
  fun _ ha hh ↦ h.thin P hc _ ha hh.1 hh.2

/-- When an old forcing preserves the chain condition of a second old
order, that assertion is still true in the larger model. -/
theorem thin_after (h : Accurate M.carrier N.carrier) (hc : HasCCC M.carrier P)
    (ht : ∀ G, ∀ hg : IsGeneric P G, ThinIn (M.extend _ hg).carrier Q)
    (hg : IsGeneric (P.lift h.sub) G) : ThinIn (N.extend _ hg).carrier Q :=
  thinIn_of_prod_hasCCC (Q := Q.lift h.sub) (h.ccc hc) (h.ccc (prod_hasCCC_of_thinIn hc ht)) hg

/-- The preserving side of the choice rule passes to the larger preparation. -/
theorem trace_after (h : Accurate M.carrier N.carrier) (hc : HasCCC M.carrier P)
    (hx : X ∈ M.carrier)
    (hf : ∀ G, ∀ hg : IsGeneric P G, FixedCounts M.carrier (M.extend _ hg).carrier)
    (ht : ∀ G, ∀ hg : IsGeneric P G, TraceCCC (M.extend _ hg).carrier X)
    (hg : IsGeneric (P.lift h.sub) G) (hf' : FixedCounts N.carrier (N.extend _ hg).carrier) :
    TraceCCC (N.extend _ hg).carrier X := by
  apply ((h.toFixedCounts.transitive hf').traceCCC_iff hx).mpr
  exact fun m hm hp ↦ h.thin_after hc
    (fun _ hG ↦ ((hf _ hG).traceCCC_iff hx).mp (ht _ hG) m hm hp) hg

/-- The destructive side keeps the very same condition in the positive order. -/
theorem destroy_after (h : Accurate M.carrier N.carrier) (hx : X ∈ M.carrier)
    (hc : TraceCCC M.carrier X) (hm : m ∈ ZFSet.omega)
    (hp : Positive M.carrier X m (tuples M.carrier X m))
    (hp' : Positive N.carrier X m (tuples N.carrier X m))
    (ht : ∀ G, ∀ hg : IsGeneric (positiveOrder hx (trans omega_mem hm) hp) G, B ∈ G →
      ¬ HasCCC (M.extend _ hg).carrier (P.lift (subset_genericExtension _ hg.one_mem))) :
    ∀ G, ∀ hg : IsGeneric (positiveOrder (h.sub hx) (trans omega_mem hm) hp') G, B ∈ G →
      ¬ HasCCC (N.extend _ hg).carrier
        ((P.lift h.sub).lift (subset_genericExtension _ hg.one_mem)) := by
  rw [h.toFixedCounts.positiveOrder_eq hx hm hp hp']
  exact fun _ hg ↦ h.toFixedCounts.forces_not_ccc (h.ccc (positiveOrder_ccc hx hm hp hc)) ht hg

end CaptureWide.Accurate

end TopologyByExample.Forcing
