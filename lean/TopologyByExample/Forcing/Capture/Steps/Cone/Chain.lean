/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Overlap
public import TopologyByExample.Forcing.Capture.Localize.Transport.Apart
public import TopologyByExample.Forcing.Capture.Steps.Cone.Induction
public import TopologyByExample.Forcing.Capture.Steps.Cone.Positive

/-!
# Positive cones preserve the trace chain condition

Read a proposed sequence of disjoint positive tests in the ground model.
The readings overlap positively on the joint power. A positive fibre then
makes two distinct tests in the sequence accept the same old tuple in
one generic extension, contradicting their uniform separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureStart CaptureVertices Filter

open CaptureFrame CaptureEvents

variable {M : CTM.{u}} {X m n E A : ZFSet.{u}} {G : Set ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} {C : PositiveCone M.carrier X n}

open CaptureTransport

variable {I g : ZFSet.{u}} {S : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Joint readings of an indexed family of Borel events can be chosen in the ground. -/
theorem read_family (C : PositiveCone M.carrier X n) (hc : TraceCCC M.carrier X)
    (hm : m ∈ ZFSet.omega) (hi : I ∈ M.carrier) (hg : g ∈ M.carrier)
    (he : ∀ i ∈ I, Borel C.poset X m (apply g i)) :
    ∃ f ∈ M.carrier, ∀ i ∈ I,
      C.Reading m (apply g i) (fun x z ↦ ZFSet.pair x z ∈ apply f i) := by
  have ht := tuples_mem _ C.ground _ (trans omega_mem hm)
  have hd : Definable2 M.carrier fun i A ↦ C.Represents m (apply g i) A := by
    zfdef [C.def_represents hm, def_app, app_mem]
  obtain ⟨f, hf, -, hs⟩ := exists_selector_of_definable hi
    (powersetIn_mem (prod_mem ht C.domain_mem)) hd fun i h ↦ by
      obtain ⟨_, hR⟩ := C.read hc hm (he _ h)
      exact hR.exists_code hm (he _ h).toCode
  exact ⟨_, hf, fun i h ↦ (represents_iff hm (he i h).toCode).mp (hs i h)⟩

/-- A joint overlap yields a common old parameter accepted in one extension. -/
theorem Reading.meet (h : C.Reading m E R) (h' : C.Reading m A S)
    (hr : X ⊆ omegaFunsIn M.carrier)
    (hs : Sections M.carrier X) (hf : FreshSections M.carrier X)
    (hm : m ∈ ZFSet.omega)
    (hp : JointPositive M.carrier X m n
      (fun x z ↦ (z ∈ C.base ∧ R x z) ∧ z ∈ C.base ∧ S x z)) :
    ∃ x ∈ tuples M.carrier X m, ∃ G, IsGeneric C.poset G ∧ Happens E G x ∧ Happens A G x := by
  have hb := h.joint.and h'.joint C.ground
  have hi : JointPositive M.carrier X m n (fun x z ↦ z ∈ C.base ∧ R x z ∧ S x z) := by
    intro D hd
    obtain ⟨x, hx, z, hz, dx, ax, dz, az, hxz, ⟨hz', h₁⟩, -, h₂⟩ := hp _ hd
    exact ⟨_, hx, _, hz, dx, ax, dz, az, hxz, hz', h₁, h₂⟩
  have hu := (joint_over_fibres C.ground hr hs hf hm C.arity C.base_borel hb).mp hi
  obtain ⟨x, hx, -, -, ha⟩ := hu _ (empty_mem M.carrier) (ZFSet.empty_subset _) isCountableIn_empty
  have hc : C.base ∈ C.poset.P := C.poset.one_mem_P
  obtain ⟨G, hg, -, he⟩ := (C.possible hc (hb.fibre C.ground hm C.arity hx)).mpr
    (ZFSet.mem_sep.mp ha).2
  exact ⟨_, hx, G, hg, (h.reads _ hx G hg).mpr (he.mono fun _ hh ↦ hh.1),
    (h'.reads _ hx G hg).mpr (he.mono fun _ hh ↦ hh.2)⟩

/-- Passing to a generic point of a positive cone preserves the chain condition
on every finite power modulo thin sets. -/
theorem traceCCC (C : PositiveCone M.carrier X n) (hr : X ⊆ omegaFunsIn M.carrier)
    (hc : TraceCCC M.carrier X) (hs : Sections M.carrier X) (hf : FreshSections M.carrier X)
    (hg : IsGeneric C.poset G) :
    TraceCCC (M.extend _ hg).carrier X := by
  by_contra hn
  obtain ⟨m, hm, f, h⟩ := separate (hg.base_subset C.ground) hn
  obtain ⟨g, ha, he⟩ := h.name (C.ccc hc) C.ground hm hg
  obtain ⟨F, hF, hR⟩ := C.read_family hc hm aleph1In_mem ha.mem ha.test
  let T α x z := z ∈ C.base ∧ ZFSet.pair x z ∈ apply F α
  have hd : Definable3 M.carrier T := by
    have hb := trans (borel_mem _ C.ground _ C.arity_mem) C.base_borel
    unfold T
    zfdef [def_app, app_mem]
  have hp (α) (hα : α ∈ aleph1In M.carrier) : JointPositive M.carrier X m n (T α) := by
    apply ((hR _ hα).possible_positive hr hc hs hf hm (ha.test _ hα).toCode).mp
    refine ⟨G, hg, ?_⟩
    rw [he _ hα]
    exact h.positive _ (by rw [ccc_aleph1In_eq M _ (C.ccc hc) hg]; exact hα)
  obtain ⟨α, hα, β, hβ, hne, hi⟩ := hc.overlap C.ground hm C.arity hd (fun _ h ↦
    (BorelPair.right C.ground C.arity C.base_borel).and (hR _ h).joint C.ground) hp
  obtain ⟨x, hx, H, hH, ⟨p, hpg, hpx⟩, q, hqg, hqx⟩ :=
    (hR _ hα).meet (hR _ hβ) hr hs hf hm hi
  obtain ⟨r, hrg, hrp, hrq⟩ := hH.directed hpg hqg
  exact hne (ha.disjoint _ hα _ hβ _ (hH.subset hrg) _ hx
    ((ha.test _ hα).down hrp hpx) ((ha.test _ hβ).down hrq hqx))

end TopologyByExample.Forcing.PositiveCone
