/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Fan.Labelling

/-!
# Induction on fan labels and separation of tags

A label computed at a stem either came from the original alphabet
or has the tag of a descendant, possibly the stem itself. In
particular no child label uses the current tag.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan.Labelling

open TransitiveModel


open CaptureIteration CaptureEvents Capture.Trace CaptureSmall CaptureSmall.Germ Filter

open CaptureRank LabelRule

variable {M : CTM.{u}} {F : System M.carrier} {S X B T : ZFSet.{u}}
  {E A s t y z f x C : ZFSet.{u}} (p : Labelling F S X B T)

/-- Eventual truth on the children uses the filter of this very station. -/
theorem children_iff (hs : s ∈ finSeqs ZFSet.omega) (P : ZFSet.{u} → Prop) :
    (∀ᶠ n in (p.node s hs).filter, P (zfNat n)) ↔ Large (F.fan s) P := by
  rw [← p.letter s hs]
  exact roll_iff (p.node s hs).ultra fun _ ↦ Iff.rfl

/-- The rule only assigns configurations to actual stems. -/
theorem parts (hE : E ∈ M.carrier) (h : p.Computes E s y) :
    s ∈ finSeqs ZFSet.omega ∧ y ∈ S := by
  obtain ⟨A, ha⟩ := p.graph hE
  exact ZFSet.pair_mem_prod.mp (ha.sub (ha.holds_iff.mp h))

/-- Prove a property of every possible answer, retaining the child answers
on the large set used in the inference. -/
theorem induct (hE : E ∈ M.carrier) (P : ZFSet.{u} → ZFSet.{u} → Prop)
    (leaf : ∀ s ∈ finSeqs ZFSet.omega, ∀ y ∈ T, Value F (At E) s y → P s y)
    (branch : ∀ s, ∀ hs : s ∈ finSeqs ZFSet.omega, ∀ y ∈ S, p.Computes E s y →
      ∀ f, Germ.Array S B f →
      ∀ x ∈ S, (p.node s hs).Label f x y →
      (∀ᶠ n in (p.node s hs).filter,
        p.Computes E (snoc s (zfNat n)) (seq f x n) ∧ P (snoc s (zfNat n)) (seq f x n)) →
      P s y) (s y) (h : p.Computes E s y) : P s y := by
  obtain ⟨A, ha⟩ := p.graph hE
  refine ha.induction P ?_ s y (ha.holds_iff.mp h)
  intro C hC hc ih u hu z hz he
  have hav := ha.holds_iff.mpr (ha.step C hC hc u hu z hz he)
  rcases (p.step_iff hu).mp he with ⟨ht, hv⟩ | ⟨f, hf, x, hx, hl, hh⟩
  · exact leaf _ hu _ ht hv
  exact branch _ hu _ hz hav _ hf _ hx hl (hh.mono fun _ h ↦ ⟨ha.holds_iff.mpr (hc h), ih _ _ h⟩)

/-- The location of each possible fresh tag in the tree. -/
theorem range (hE : E ∈ M.carrier) (h : p.Computes E s y) :
    y ∈ T ∨ ∃ t ∈ finSeqs ZFSet.omega, s ⊆ t ∧ HasTag (ZFSet.pair p.b t) y := by
  refine p.induct hE (fun s y ↦ y ∈ T ∨
    ∃ t ∈ finSeqs ZFSet.omega, s ⊆ t ∧ HasTag (ZFSet.pair p.b t) y)
    (fun _ _ _ hy _ ↦ .inl hy) ?_ s y h
  intro u hu z hz _ f hf x hx hl hh
  rcases hl with he | ⟨-, ht⟩
  · obtain ⟨n, rfl, _, hs⟩ := (((p.node u hu).fixed_spec hf hx hz he).and hh).exists
    refine hs.imp_right ?_
    rintro ⟨t, ht, hsub, hk⟩
    exact ⟨_, ht, fun _ h ↦ hsub (subset_snoc _ _ h), hk⟩
  exact .inr ⟨_, hu, fun _ h ↦ h, p.tag u hu ▸ ht.hasTag⟩

/-- Passing to a child strictly moves beyond the current tag. -/
theorem fresh_child {k} (hE : E ∈ M.carrier) (hs : s ∈ finSeqs ZFSet.omega)
    (h : p.Computes E (snoc s k) y) : ¬ HasTag (p.node s hs).k y := by
  rw [p.tag s hs]
  rcases p.range hE h with hy | ⟨t, _, hsub, z, rfl⟩
  · exact p.fresh _ hs _ hy
  rintro ⟨a, he⟩
  obtain rfl := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).1).2
  have hm : ZFSet.pair (dom t) k ∈ t := hsub (mem_snoc.mpr (.inl rfl))
  exact ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k, hm⟩)

end TopologyByExample.Forcing.CaptureFan.Labelling
