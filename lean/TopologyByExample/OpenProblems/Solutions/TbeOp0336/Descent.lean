/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0336.Transport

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
