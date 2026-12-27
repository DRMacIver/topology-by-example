/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.GuideProjection
public import TopologyByExample.Forcing.Model.Elements

/-!
# A variable in the last forcing

Any total slice of an element graph yields a name on the last forcing.
The comparison of two such readings is independent of both choices of
slice. It is computed from a single assertion on the augmented order,
namely that the two graph codes have a common true column.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureEvents CapturePatterns ForcingPoset.ElementName

variable {M : CTM.{u}} {T E F : ZFSet.{u}}

/-- Whether two open graphs have a common true column, on arbitrary filters. -/
theorem CaptureEvents.Code.common_column {V : Set ZFSet.{u}} [TransitiveModel V]
    {P : ForcingPoset V} (he : Code P T E) (hf : Code P T F) (ht : T ∈ V) :
    ∃ D, Code P ZFSet.omega D ∧ ∀ G, IsFilter P G →
      (Happens D G ∅ ↔ ∃ t, Happens E G t ∧ Happens F G t) := by
  have he' := he.mem
  have hf' := hf.mem
  have hd : Definable2 V fun p _ ↦ ∃ t ∈ T, At E p t ∧ At F p t := by unfold At; zfdef
  have hc := Code.of_pred (P := P) omega_mem hd fun _ _ _ _ h _ _ ⟨t, ht, h₁, h₂⟩ ↦
    ⟨t, ht, he.down h h₁, hf.down h h₂⟩
  refine ⟨_, hc, fun G hg ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨p, hp, ha⟩
    obtain ⟨-, -, t, -, h₁, h₂⟩ := pair_mem_pairSep.mp ha
    exact ⟨t, ⟨p, hp, h₁⟩, p, hp, h₂⟩
  rintro ⟨t, ⟨p, hp, ha⟩, hb⟩
  obtain ⟨q, hq, hqp, hh⟩ := hf.meet hg hp hb
  exact ⟨_, hq, pair_mem_pairSep.mpr
    ⟨hg.subset hq, ZFSet.omega_zero, t, (he.parts ha).2, he.down hqp ha, hh⟩⟩

namespace CaptureIteration.Plan.GuideLink

variable {wide : Bool} {C : Plan M.carrier wide} {G H : Set ZFSet.{u}}
  {j f X k s y : ZFSet.{u}} {I : C.Iter f (insert j j)} {W : I.prev.poset.Name}
  (B : GuideLink I W X) (hg : IsGeneric I.prev.poset G)
  {Q : ForcingPoset (M.extend _ hg).carrier} (hQ : GuideCover Q C.indices (W.eval hg))

/-- The variable name reads the original graph on the assigned suffix. -/
def Reads (s E : ZFSet.{u}) (a : Q.ElementName T) :=
  ∀ x : Q.Generics, ∀ t, Happens E (B.assigned hg hQ s x) t ↔ a.eval x = t

/-- The open graph obtained on fixing one old suffix and pulling to the final forcing. -/
def localGraph (T E y : ZFSet.{u}) :=
  (B.lastMap hg hQ).dense.pull T (I.slice y T E)

/-- A total slice admits a reading in the last forcing, with the prescribed graph. -/
theorem read_slice (hs : C.Pattern j s) (ht : T ∈ M.carrier) (he : Graph I.augmented T E)
    (hy : y ∈ C.tails (insert j j)) (hys : y ⊆ s)
    (hd : TotalSlice I.poset.P I.poset.le T E y) :
    ∃ a : Q.ElementName T, a.Realizes (B.localGraph hg hQ T E y) ∧ B.Reads hg hQ s E a := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  let D := (B.lastMap hg hQ).dense
  have hp := D.pull_code (hv ht) (hv (I.slice_code hy ht he.1).mem)
  obtain ⟨b, hb⟩ := (graph_iff ht).mp (I.graph_slice ht he hy hd)
  have hG (x : Q.Generics) := I.from_quotient I.prev (subset_insert_self _) hg
    (D.inverse_generic x.property)
  have hr (x : Q.Generics) (t) :
      Happens (B.localGraph hg hQ T E y) x.val t ↔ b.eval ⟨_, hG x⟩ = t := by
    by_cases ht' : t ∈ T
    · exact (D.happens_pull x.property ht').trans (hb.iff ⟨_, hG x⟩ t)
    exact iff_of_false (fun ⟨_, _, ha⟩ ↦ ht' (hp.parts ha).2)
      (fun e ↦ ht' (e ▸ b.mem ⟨_, hG x⟩))
  obtain ⟨a, ha⟩ := of_unique (hv ht) hp (fun x ↦
    ⟨_, (hr x _).mpr rfl, fun t hh ↦ ((hr x t).mp hh).symm⟩)
  refine ⟨a, ha, fun x t ↦ ?_⟩
  have heq := I.happens_slice (hs.tail I.prev.mem I.mem (subset_insert_self _)) (hG x) ht he hy hys
    hd
    (t := t)
  exact heq.symm.trans ((hb.iff ⟨_, hG x⟩ t).trans ((hr x t).symm.trans (ha.iff x t)))

/-- A constant in every augmented generic remains constant on the assigned product. -/
theorem Reads.fixed (hs : C.Pattern j s)
    {a : I.augmented.ElementName T} {b : Q.ElementName T}
    (ha : a.Realizes E) (hb : B.Reads hg hQ s E b)
    {t} (h : ∀ x, a.eval x = t) (x) : b.eval x = t := by
  obtain ⟨p, hp, hv⟩ := (hb x _).mpr rfl
  obtain ⟨G, hG, hp'⟩ := exists_generic M I.augmented ((B.assigned_filter hg hQ hs x).subset hp)
  exact ((ha.iff ⟨G, hG⟩ _).mp ⟨_, hp', hv⟩).symm.trans (h _)

/-- Equality of the two readings is the assertion computing the pure projection
of equality of the original names. -/
theorem Reads.point_equal (ha : Answers I.prev I) (hc : C.Sound f (insert j j))
    (hh : IsGeneric (C.sys.tail I.prev.mem) H)
    (hx : IsGeneric I.prev.augmented (joint G H)) (hk : k ∈ C.indices)
    (hsk : ZFSet.pair j k ∈ System.total hh) (ht : T ∈ M.carrier)
    {a b : I.augmented.ElementName T} {c d : Q.ElementName T}
    (ha' : a.Realizes E) (hb : b.Realizes F)
    (he : B.Reads hg hQ (System.total hh) E c) (hf : B.Reads hg hQ (System.total hh) F d) :
    hx.point (ha.pureHom (subset_insert_self _) (a.name.equal b.name)) ↔
      ∃ p ∈ apply (W.eval hg) k, ∀ x : Q.Generics, p ∈ x.val → c.eval x = d.eval x := by
  obtain ⟨D, hd, hr⟩ := ha'.code.common_column hb.code ht
  have hv : a.name.equal b.name = hd.value (empty_mem _) := by
    refine ForcingPoset.eq_of_point fun L hL ↦ ?_
    rw [ForcingPoset.Name.point_equal, Code.point_value, hr L hL.toIsFilter]
    simp only [ha'.iff ⟨L, hL⟩, hb.iff ⟨L, hL⟩]
    exact ⟨fun h ↦ ⟨_, h, rfl⟩, fun ⟨_, e, e'⟩ ↦ e.trans e'.symm⟩
  rw [hv, B.point_pure hg hQ ha hc hh hx hk hsk omega_mem ZFSet.omega_zero hd]
  refine exists_congr fun _ ↦ and_congr_right fun _ ↦ forall_congr' fun x ↦
    imp_congr_right fun _ ↦ ?_
  rw [hr _ (B.assigned_filter hg hQ (pattern_of_generic hh) x)]
  simp only [he x, hf x]
  exact ⟨fun ⟨_, e, e'⟩ ↦ e.trans e'.symm, fun h ↦ ⟨_, h, rfl⟩⟩

end CaptureIteration.Plan.GuideLink

end TopologyByExample.Forcing
