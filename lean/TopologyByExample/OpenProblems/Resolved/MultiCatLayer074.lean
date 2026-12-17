/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer073
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.Instances.AddCircle.Defs
import Mathlib.Topology.Instances.ZMultiples
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer074`

DAG-level domain-clustered bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SingularFibers/Resolution.lean
section _Consolidated_001

/-!
# Resolving closed sets at distinct heights

Over a compact totally disconnected parameter space times the interval, replace
certain points at countably many heights by copies of a fixed compactum.
Only one auxiliary coordinate can vary over any point. The resolution preserves
every subspace missing the chosen points, even if it is not closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.SingularFibers

variable {C : Type} [TopologicalSpace C]

/-- A sequence of closed sets, one per height, given by continuous nonnegative
functions vanishing exactly there. The union is dense in each vertical interval. -/
structure Levels (C : Type) [TopologicalSpace C] where
  /-- Defining functions of the closed sets. -/
  d : ℕ → C × unitInterval → ℝ
  /-- Each parameter is continuous. -/
  cont : ∀ n, Continuous (d n)
  /-- Only nonnegative parameters are used. -/
  nonneg : ∀ n p, 0 ≤ d n p
  /-- Each point has at most one free coordinate. -/
  unique : ∀ p m n, d m p = 0 → d n p = 0 → m = n
  /-- Each zero set meets a vertical line at most once. -/
  single : ∀ n c t s, d n (c, t) = 0 → d n (c, s) = 0 → t = s
  /-- Every open vertical interval contains a zero. -/
  dense : ∀ c x y, x < y → ∃ n t, x < t ∧ t < y ∧ d n (c, t) = 0

private theorem defining_function {X : Type} [TopologicalSpace X] [MetrizableSpace X]
    {F : Set X} (hf : IsClosed F) :
    ∃ d : X → ℝ, Continuous d ∧ (∀ p, 0 ≤ d p) ∧ ∀ p, d p = 0 ↔ p ∈ F := by
  let := metrizableSpaceMetric X
  rcases F.eq_empty_or_nonempty with rfl | h
  · exact ⟨fun _ ↦ 1, continuous_const, fun _ ↦ zero_le_one, by simp⟩
  · exact ⟨fun p ↦ Metric.infDist p F, Metric.continuous_infDist_pt _,
      fun _ ↦ Metric.infDist_nonneg, fun _ ↦ (hf.mem_iff_infDist_zero h).symm⟩

/-- Put the singularities over the chosen closed sets at distinct heights. -/
theorem levels_of_heights [MetrizableSpace C] {G : Set (C × unitInterval)}
    {r : ℕ → unitInterval} {D : ℕ → Set C} (hr : Function.Injective r)
    (hD : ∀ n, IsClosed (D n)) (hG : ∀ n c, c ∈ D n → (c, r n) ∉ G)
    (hd : ∀ (c : C) (x y : unitInterval), x < y → ∃ n, c ∈ D n ∧ x < r n ∧ r n < y) :
    ∃ l : Levels C, ∀ n p, p ∈ G → 0 < l.d n p := by
  choose d hc hn hz using fun n ↦ defining_function
    ((hD n).prod (isClosed_singleton (x := r n)))
  refine ⟨⟨d, hc, hn, ?_, ?_, ?_⟩, ?_⟩
  · intro p m n hm h
    exact hr (((hz m p).mp hm).2.symm.trans ((hz n p).mp h).2)
  · intro n c t s ht hs
    exact ((hz n _).mp ht).2.trans ((hz n _).mp hs).2.symm
  · intro c x y h
    obtain ⟨n, hc', hx, hy⟩ := hd c x y h
    exact ⟨n, r n, hx, hy, (hz n _).mpr ⟨hc', rfl⟩⟩
  · rintro n ⟨c, t⟩ hp
    refine lt_of_le_of_ne (hn n _) fun he ↦ ?_
    obtain ⟨hc', ht⟩ := (hz n _).mp he.symm
    change t = r n at ht
    exact hG n c hc' (ht ▸ hp)

namespace Levels

variable (l : Levels C) (o : Oscillation)

/-- A point of the resolution records the base point and all auxiliary values. -/
def resolution : Set ((C × unitInterval) × (ℕ → Cube)) :=
  {z | ∀ n, o.Allows (l.d n z.1) (z.2 n)}

/-- The resolution is closed, including above accumulation points of the chosen heights. -/
theorem closed_resolution : IsClosed (l.resolution o) := by
  unfold resolution
  rw [ofPred_forall]
  refine isClosed_iInter fun n ↦ ?_
  let f : ((C × unitInterval) × (ℕ → Cube)) → ℝ × Cube := fun z ↦ (l.d n z.1, z.2 n)
  have hf : Continuous f :=
    ((l.cont n).comp continuous_fst).prodMk ((continuous_apply n).comp continuous_snd)
  have h := o.closed.preimage hf
  exact h

/-- A subspace missing the singularities lifts homeomorphically. -/
theorem lift {G : Set (C × unitInterval)} (h : ∀ n p, p ∈ G → 0 < l.d n p) :
    ∃ f : G → l.resolution o, IsEmbedding f := by
  let f : G → l.resolution o := fun p ↦
    ⟨(p.val, fun n ↦ o.g (l.d n p.val)), fun n ↦ Or.inr ⟨h n p.val p.property, rfl⟩⟩
  have hf : Continuous f :=
    (continuous_subtypeVal.prodMk (continuous_pi fun n ↦
      o.cont.comp_continuous ((l.cont n).comp continuous_subtypeVal)
        (fun p ↦ h n p.val p.property))).subtype_mk _
  exact ⟨f, IsEmbedding.of_comp hf (continuous_fst.comp continuous_subtypeVal)
    IsEmbedding.subtypeVal⟩

/-- Over a singularity at level `n`, that coordinate determines the whole point. -/
theorem eq_of_coord {z w : l.resolution o} (hp : z.val.1 = w.val.1)
    {n : ℕ} (hn : l.d n z.val.1 = 0) (he : z.val.2 n = w.val.2 n) : z = w := by
  refine Subtype.ext (Prod.ext hp (funext fun m ↦ ?_))
  by_cases h : m = n
  · exact h.symm ▸ he
  have hne : l.d m z.val.1 ≠ 0 := fun hm ↦ h (l.unique _ m n hm hn)
  have hw := w.property m
  rw [← hp] at hw
  exact ((z.property m).resolve_left fun ha ↦ hne ha.1).2.trans
    ((hw.resolve_left fun ha ↦ hne ha.1).2.symm)

end Levels

end TopologyByExample.OpenProblems.SingularFibers

end

end _Consolidated_001

-- Source: TbeOp0336/Descent.lean
section _Consolidated_002

/-!
# The two labels descend through the lifted coordinate

The real interval parameter can only be ambiguous at the endpoints.
Agreement there gives a continuous label on the original domain.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua TbeOp0502

variable {X : Type} [MetricSpace X] [CompactSpace X] {D : Set X} {z : X → Circ}
    {ρ : ℝ} {H : ℝ × X → Bool}

/-- A closed traversal on the double cover yields labels on the domain. -/
theorem descend (hd : IsClosed D) (hf : Run D z ρ 0 4 H)
    (he : ∀ x ∈ level D z 0, H (0, x) = H (4, x))
    {u : X → Doub} (hu : Continuous u) (hp : ∀ x t, u x = q t → z x = p t) :
    ∃ g : X → Bool, ContinuousOn g D ∧ ∀ x ∈ D, ∀ y ∈ D, u x = u y →
      g x = g y → dist x y < ρ / 2 := by
  choose r hr er using fun x => AddCircle.eq_coe_Ico (u x)
  let g (x : X) := H (r x, x)
  have spec (x : X) (hx : x ∈ D) (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 4)
      (et : u x = q t) : g x = H (t, x) := by
    rcases ht.2.eq_or_lt with e | h
    · subst t
      have hz : u x = q 0 := et.trans (by simp [q])
      have ez : r x = 0 := AddCircle.injOn_coe_Ico 4 0 (by simpa using hr x)
        (by norm_num) ((er x).trans hz)
      unfold g
      rw [ez]
      exact he x ⟨hx, hp x _ hz⟩
    · have eq : r x = t := AddCircle.injOn_coe_Ico 4 0 (by simpa using hr x)
        (by simpa using (show t ∈ Ico (0 : ℝ) 4 from ⟨ht.1, h⟩)) ((er x).trans et)
      exact congrArg (fun a => H (a, x)) eq
  refine ⟨g, ?_, ?_⟩
  · let T : Set (ℝ × X) := Icc (0 : ℝ) 4 ×ˢ D ∩ {w | u w.2 = q w.1}
    have hc : IsCompact T := (isCompact_Icc.prod hd.isCompact).inter_right
      (isClosed_eq (hu.comp continuous_snd) (cq.comp continuous_fst))
    let := isCompact_iff_compactSpace.mp hc
    let π (w : T) : D := ⟨w.val.2, w.property.1.2⟩
    have hπ : Continuous π := continuous_subtypeVal.snd.subtype_mk _
    have hs : Surjective π := fun x =>
      ⟨⟨(r x.val, x.val), ⟨Ico_subset_Icc_self (hr x.val), x.property⟩, (er x.val).symm⟩, rfl⟩
    apply continuousOn_iff_continuous_domRestrict.mpr
    apply (hπ.isClosedMap.isQuotientMap hπ hs).continuous_iff.mpr
    have sub (w : T) : w.val ∈ track D z 0 4 :=
      ⟨w.property.1.1, w.property.1.2, hp _ _ w.property.2⟩
    apply (hf.cont.comp_continuous continuous_subtypeVal sub).congr
    intro w
    exact (spec _ w.property.1.2 _ w.property.1.1 w.property.2).symm
  · intro x hx y hy eu eg
    have ht := Ico_subset_Icc_self (hr x)
    have ey : u y = q (r x) := eu.symm.trans (er x).symm
    exact (hf.lab _ ht x ⟨hx, hp x _ (er x).symm⟩ y ⟨hy, hp y _ ey⟩).mp
      (eg.trans (spec _ hy _ ht ey))

private theorem lower {a b : ℝ} (h : q a = q b) : p a = p b := by
  have hper : Periodic p 4 := fun x => by
    rw [show x + 4 = x + 2 + 2 by ring, addTwo, addTwo]
  exact congrArg hper.lift h

/-- The bonding map lifts to the double cover, so over any connected
restriction the two sheets would give a nonconstant continuous bit. -/
theorem no_separated {v : Scalar} {f : X → Sol v} {K : Set (Sol v)}
    (hf : Continuous f) (h : IsExactlyKToOne 2 f) (hk : Reduced f K)
    (hr : 0 < ρ) (hg : ∀ z ∈ K, Gap f ρ z) : False := by
  obtain ⟨n, hn⟩ := charts hf h hk hr hg
  have hz := (coord v n).continuous.comp hf
  have hd := hk.closed.preimage hf
  obtain ⟨F, hF⟩ := first_turn hd hz hn
  obtain ⟨G, hG, he⟩ := twice hd hz hF
  let u := up v ∘ coord v (n + 1) ∘ f
  have hu : Continuous u := (up v).continuous.comp ((coord v (n + 1)).continuous.comp hf)
  have hp (x : X) (t : ℝ) (e : u x = q t) : (coord v n ∘ f) x = p t := by
    obtain ⟨a, _, ha⟩ := AddCircle.eq_coe_Ico (coord v (n + 1) (f x))
    change up v (coord v (n + 1) (f x)) = q t at e
    change p a = _ at ha
    rw [← ha, up_p] at e
    have h' : bond v (coord v (n + 1) (f x)) = coord v n (f x) :=
      TreeLike.proj_succ _ _ _
    rw [comp_apply, ← h', ← ha, bond_p]
    exact lower e
  obtain ⟨g, hc, hlabel⟩ := descend hd hG he hu hp
  obtain ⟨z, hzk⟩ := hk.conn.1
  obtain ⟨x, y, hxy, hx, hy, _⟩ := pair h z
  have hxd : x ∈ f ⁻¹' K := show f x ∈ K from hx.symm ▸ hzk
  have hyd : y ∈ f ⁻¹' K := show f y ∈ K from hy.symm ▸ hzk
  have eu : u x = u y := by simp only [u, comp_apply, hx, hy]
  have hlt := hlabel x hxd y hyd eu (hk.pre.2.constant hc hxd hyd)
  linarith [hg z hzk _ _ hx hy hxy]

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end

end _Consolidated_002
