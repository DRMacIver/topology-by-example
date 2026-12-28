/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.Coherent
public import TopologyByExample.Forcing.Capture.Signs.Germs.Induct
public import TopologyByExample.Forcing.Model.Elements

/-!
# Projections ending at a successor

First project through the last step, then use the preceding segment.
Induction on the simultaneous relation shows that even a derivation
using different intermediate cuts agrees with this choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i m k f δ Y E A t : ZFSet.{u}} {K : C.Iter f δ}
  (L : LabelPlan K o Y E) (J : C.Iter f (insert m m))
  (hj : insert m m ⊆ δ) (D : L.Below J hj) (hm : o ⊆ m)

include J in
theorem below_last (hk : k ∈ insert m m) : k ⊆ m :=
  (ZFSet.mem_insert_iff.mp hk).elim (fun h ↦ h ▸ (fun _ e ↦ e : m ⊆ m))
    (J.prev.ord.isTransitive k)

/-- Earlier projection after the prescribed last step. -/
def throughLast (I : C.Iter f i) (ho : o ⊆ i) (h : i ⊆ m) :
    GermMap (L.hom I J ho (fun _ e ↦ subset_insert_self m (h e)) hj) (apply Y (insert m m))
    (apply Y i) :=
  ((D I J.prev ho h (ZFSet.mem_insert _ _)).map.comp (L.one J hm hj)).rebase
    (L.hom_comp I J.prev J ho h (subset_insert_self m) hj)

private theorem sound_last (a : Variable Y J) (ha : a.Realizes A)
    (I : C.Iter f i) (ho : o ⊆ i) (h : i ⊆ m) (x : I.augmented.Generics)
    (ht : Happens (L.result i (insert m m) A) x.val t) :
    ((L.throughLast J hj D hm I ho h).label a).eval x = t := by
  let R (i) (I : C.Iter f i) (ho : o ⊆ i) (_ : i ⊆ insert m m)
      (x : I.augmented.Generics) (t : ZFSet.{u}) :=
    ∀ h : i ⊆ m, ((L.throughLast J hj D hm I ho h).label a).eval x = t
  refine L.induction hj ha R ⟨?_, ?_, ?_⟩ ho (fun _ e ↦ subset_insert_self m (h e)) x ht h
  · intro i I ho _ x t ht h
    exact (L.throughLast J hj D hm I ho h).fixed a x t ht
  · intro i I ho _ x t p hp hs h
    have e : m ∈ insert i i := by rw [← hs.1]; exact ZFSet.mem_insert _ _
    have ei : m = i := (ZFSet.mem_insert_iff.mp e).resolve_right
      fun e ↦ ZFSet.mem_irrefl _ (h e)
    subst i
    exact ((D I J.prev ho h (ZFSet.mem_insert _ _)).self _ x).trans
      (L.single_value hm hj ha x hp hs)
  intro i I ho k N hik hk x t H b hb ht he h
  have hkm := below_last J hk
  let P := D I N ho hik hk
  let Q := D N J.prev (fun _ e ↦ hik (ho e)) hkm (ZFSet.mem_insert _ _)
  let R' := D I J.prev ho h (ZFSet.mem_insert _ _)
  let c := (L.one J hm hj).label a
  have heq : (P.map.label (Q.map.label c)).eval x = (P.map.label b).eval x :=
    (P.map.eq_iff _ _ _).mpr (he.mono fun _ hy ↦ hy.2 hkm)
  exact (P.coherent Q R' c x).symm.trans (heq.trans (((P.realizes b H hb).iff x _).mp ht))

/-- Each candidate value occurs by the composition rule with the penultimate cut. -/
def successor (I : C.Iter f i) (ho : o ⊆ i) (hi : i ∈ insert m m) :
    L.Projection I J ho (J.ord.isTransitive _ hi) hj where
  map := L.throughLast J hj D hm I ho (below_last J hi)
  realizes a A ha := by
    have h := below_last J hi
    refine ⟨L.code I J ha.code.mem,
      fun x t ↦ ⟨L.sound_last J hj D hm a ha I ho h x, fun ht ↦ ?_⟩⟩
    let c := (L.one J hm hj).label a
    obtain ⟨H, hc⟩ := c.exists_realizes (L.alphabet J.prev)
    have hr := (D I J.prev ho h (ZFSet.mem_insert _ _)).realizes c H hc
    exact L.compose ho h (ZFSet.mem_insert _ _) hj ha hc x ((hr.iff x _).mpr ht)
      (.of_forall fun y ↦ L.direct hm hj ha y)

/-- The generated projection through a single step is the prescribed operation. -/
theorem one_eq
    (P : L.Projection J.prev J hm (subset_insert_self m) hj)
    (a : Variable Y J) (x : J.prev.augmented.Generics) :
    (P.map.label a).eval x = ((L.one J hm hj).label a).eval x := by
  obtain ⟨A, ha⟩ := a.exists_realizes (L.alphabet J)
  exact ((P.realizes a A ha).iff x _).mp (L.direct hm hj ha x)

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
