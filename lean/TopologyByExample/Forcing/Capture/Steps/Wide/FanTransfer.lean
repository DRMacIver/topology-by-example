/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.RowTransfer
public import TopologyByExample.Forcing.Capture.Steps.Wide.Accurate

/-!
# The same fan table after a closed enlargement

In paired extensions by the same ccc prefix order, there are no new
sets of naturals. The filters at the nodes therefore remain ultrafilters.
Every nice name for a tree is countable, so the table still includes all
nice names in the larger model. The test for the prescribed stem has the
same truth value for each such name in both extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureStart CaptureWide

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M N : CTM.{u}} {P : ForcingPoset M.carrier} {m U X a s : ZFSet.{u}} {wide : Bool}

/-- An old free ultrafilter is still an ultrafilter if no new reals are added. -/
theorem Narrow.IsUltra.lift (hu : Narrow.IsUltra V U) (h : FixedCounts V W) :
    Narrow.IsUltra W U :=
  ⟨hu.top, h.reals.symm ▸ hu.sub, hu.unbounded, hu.inter, h.reals.symm ▸ hu.ultra⟩

namespace CaptureIteration

/-- The larger ground has exactly the same nice tree names. -/
theorem nice_lift_eq {P : ForcingPoset V} (h : FixedCounts V W)
    (hc : HasCCC W (P.lift h.sub)) : laverNiceB W P.P P.le = laverNiceB V P.P P.le := by
  have he : finSeqsCkImg W = finSeqsCkImg V := by
    ext
    rw [mem_finSeqsCkImg, mem_finSeqsCkImg]
  ext a
  constructor
  · intro ha
    have hn := nice_countable hc ha
    rw [mem_laverNiceB (h.sub P.P_mem), he] at ha
    exact (mem_laverNiceB P.P_mem).mpr
      ⟨h.old _ (prod_mem (finSeqsCkImg_mem V) P.P_mem) _ ha.1 ha.2.1 hn, ha.2⟩
  rw [mem_laverNiceB (h.sub P.P_mem), he, mem_laverNiceB P.P_mem]
  exact fun ha ↦ ⟨h.sub ha.1, ha.2⟩

/-- A prescribed-stem test on a fixed name works over either ground. -/
theorem good_lift_iff (h : M.carrier ⊆ N.carrier) (ho : P.one = ∅) (hu : Name P U)
    (hs : s ∈ finSeqs ZFSet.omega) (ha : Name P a) :
    Good N.carrier P.P P.le U s a ↔ Good M.carrier P.P P.le U s a := by
  have ht := finSeqs_mem_of_mem (omega_mem (M := M.carrier))
  exact treeTest.forced_lift_iff h ha (check_name ho (trans ht hs)) hu
    (check_name ho ht) (ho ▸ P.one_mem_P) fun _ _ _ ↦ Iff.rfl

/-- The name still supplies node ultrafilters in every generic extension. -/
theorem FanName.lift (H : FanName P U) (h : ClosedOver M N) (hc : HasCCC M.carrier P) :
    FanName (P.lift h.fixed.sub) U :=
  ⟨H.toName.lift h.fixed.sub, fun _ hg t ht ↦
    (H.filters _ hg.of_lift t ht).lift (h.fixed_after hc hg)⟩

/-- A table remains valid with the same codes, the same indices and the
same enumeration of the names at each stem. -/
theorem Table.lift (L : Table P m U X wide) (h : ClosedOver M N) (hc : HasCCC M.carrier P) :
    Table (P.lift h.fixed.sub) m U X wide := by
  have H := h.fixed
  refine ⟨L.top, ⟨H.sub L.numbering.mem, L.numbering.fn, L.numbering.onto⟩, L.fan.lift h hc,
    H.sub L.mem, ?_⟩
  change Indexes N.carrier m P.P P.le U X wide
  unfold Indexes
  rw [entries_eq H.aleph1, letters_eq H.aleph1, H.aleph1, nice_lift_eq H (h.ccc hc)]
  refine ⟨L.indexes.1, fun n hn ξ hξ ↦ ?_, fun n hn a ha ht ↦ ?_⟩
  · exact (good_lift_iff H.sub L.top L.fan.toName (L.numbering.stem_at n)
      (L.name (ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩))).mpr (L.indexes.2.1 n hn ξ hξ)
  exact L.indexes.2.2 n hn a ha ((good_lift_iff H.sub L.top L.fan.toName
    (L.numbering.stem_at n) (nice_name L.top ha)).mp ht)

end CaptureIteration

end TopologyByExample.Forcing
