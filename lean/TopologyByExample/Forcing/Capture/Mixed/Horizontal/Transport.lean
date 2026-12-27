/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Product.Extension
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Generic
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Joint
public import TopologyByExample.Forcing.Capture.Frame.Patterns.OrderMatch
public import TopologyByExample.Forcing.Capture.Mixed.Horizontal.Split
public import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.Extension.ProductComm
import TopologyByExample.Forcing.NSVTower.CentredModel
import TopologyByExample.Forcing.NSVTower.CentredSentence
import TopologyByExample.Forcing.Souslin.ProductCCC

/-!
# Relabelling pattern systems and splitting preparations

An internal bijection between coordinate sets transports a coherent
pattern system to an order-isomorphic system on the new coordinates.
A partition of the coordinates splits a preparation generic into two
generics whose product generates the exact same extension.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureHorizontal

open TransitiveModel CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
variable {D D₀ D₁ E A B F f s t u v a b x y z : ZFSet.{u}} {wide : Bool}
variable {G : Set ZFSet.{u}}

/-- An internal bijection between `D` and `E`. -/
structure Bij (V : Set ZFSet.{u}) [TransitiveModel V] (D E f : ZFSet.{u}) : Prop where
  mem : f ∈ V
  inj : IsInjection D E f
  onto : ∀ y ∈ E, ∃ x ∈ D, ZFSet.pair x y ∈ f

namespace Bij

/-- The inverse graph of an internal bijection. -/
def inv (f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun y x ↦ ZFSet.pair x y ∈ f) (ran f) (dom f)

/-- Domain of a bijection equals its source set. -/
theorem dom_eq (h : Bij V D E f) : dom f = D :=
  dom_eq_of_isFunc h.inj.1

/-- Range of a bijection equals its target set. -/
theorem ran_eq (h : Bij V D E f) : ran f = E := by
  ext y
  rw [mem_ran]
  exact ⟨fun ⟨x, hx⟩ ↦ (ZFSet.pair_mem_prod.mp (h.inj.1.1 hx)).2,
    fun hy ↦ let ⟨x, _, hxy⟩ := h.onto y hy; ⟨x, hxy⟩⟩

/-- The inverse graph belongs to the model. -/
theorem inv_mem (h : Bij V D E f) : inv f ∈ V :=
  pairSep_mem (by
    have hf := h.mem
    have hd : Definable2 V (fun y x ↦ ZFSet.pair x y ∈ f) := by zfdef
    exact hd) (ran_mem h.mem) (dom_mem h.mem)

/-- Membership in the inverse graph. -/
theorem mem_inv (h : Bij V D E f) :
    ZFSet.pair y x ∈ inv f ↔ ZFSet.pair x y ∈ f := by
  rw [inv, pair_mem_pairSep, h.ran_eq, h.dom_eq]
  refine ⟨fun k ↦ k.2.2, fun hxy ↦ ?_⟩
  have hp := ZFSet.pair_mem_prod.mp (h.inj.1.1 hxy)
  exact ⟨hp.2, hp.1, hxy⟩

/-- The inverse of an internal bijection is an internal bijection. -/
theorem symm (h : Bij V D E f) : Bij V E D (inv f) where
  mem := h.inv_mem
  inj := by
    refine ⟨⟨?_, fun y hy ↦ ?_⟩, fun y₁ _ y₂ _ x _ h₁ h₂ ↦ ?_⟩
    · intro z hz
      obtain ⟨y, hy, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      rw [h.ran_eq] at hy
      rw [h.dom_eq] at hx
      exact ZFSet.pair_mem_prod.mpr ⟨hy, hx⟩
    · obtain ⟨x, hx, hxy⟩ := h.onto y hy
      refine ⟨x, h.mem_inv.mpr hxy, fun x' hx' ↦ ?_⟩
      exact h.inj.2 x' (ZFSet.pair_mem_prod.mp (h.inj.1.1 (h.mem_inv.mp hx'))).1 x hx y hy
        (h.mem_inv.mp hx') hxy
    · exact (isFunction_of_isFunc h.inj.1).2 x y₁ y₂ (h.mem_inv.mp h₁) (h.mem_inv.mp h₂)
  onto := fun x hx ↦ by
    obtain ⟨y, hy, -⟩ := h.inj.1.2 x hx
    exact ⟨y, (ZFSet.pair_mem_prod.mp (h.inj.1.1 hy)).2, h.mem_inv.mpr hy⟩

/-- Evaluation at a paired element. -/
theorem apply_eq (h : Bij V D E f) (hx : ZFSet.pair x y ∈ f) : apply f x = y :=
  apply_eq_of_mem (isFunction_of_isFunc h.inj.1) hx

/-- Image of a subset under a bijection. -/
def img (f A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y ↦ ∃ x ∈ A, ZFSet.pair x y ∈ f) (ran f)

/-- Membership in `img`. -/
theorem mem_img (_h : Bij V D E f) :
    y ∈ img f A ↔ ∃ x ∈ A, ZFSet.pair x y ∈ f := by
  rw [img, ZFSet.mem_sep]
  refine ⟨And.right, fun ⟨x, hx, hxy⟩ ↦ ⟨mem_ran.mpr ⟨x, hxy⟩, x, hx, hxy⟩⟩

/-- `img` preserves membership in the model. -/
theorem img_mem (hf : f ∈ V) (hA : A ∈ V) : img f A ∈ V := by
  exact sep_mem_of_definable (by zfdef) (ran_mem hf)

/-- `img` preserves countability. -/
theorem img_countable (h : Bij V D E f) (hA : A ∈ V) (hc : IsCountableIn V A) :
    IsCountableIn V (img f A) := by
  have hf := h.mem
  refine SouslinPair.countable_of_relation (img_mem h.mem hA) hA hc
    (R := fun y x ↦ ZFSet.pair x y ∈ f) (by zfdef)
    (fun _ hy ↦ (h.mem_img.mp hy).imp fun _ k ↦ ⟨k.1, k.2⟩) ?_
  intro y₁ _ y₂ _ x _ h₁ h₂
  exact (isFunction_of_isFunc h.inj.1).2 x y₁ y₂ h₁ h₂

/-- `img` of `inv f` inverts `img` of `f` on subsets of `D`. -/
theorem img_inv_img (h : Bij V D E f) (hA : A ⊆ D) : img (inv f) (img f A) = A := by
  ext x
  rw [h.symm.mem_img]
  constructor
  · rintro ⟨y, hy, hxy⟩
    obtain ⟨x', hx', h'⟩ := h.mem_img.mp hy
    have he := h.inj.2 x' (hA hx') x (ZFSet.pair_mem_prod.mp (h.inj.1.1 (h.mem_inv.mp hxy))).1
      y (ZFSet.pair_mem_prod.mp (h.inj.1.1 h')).2 h' (h.mem_inv.mp hxy)
    exact he ▸ hx'
  · intro hx
    obtain ⟨y, hy, -⟩ := h.inj.1.2 x (hA hx)
    exact ⟨y, h.mem_img.mpr ⟨x, hx, hy⟩, h.mem_inv.mpr hy⟩

/-- Relabel the domain of a partial assignment along a function graph `f`. -/
def relabel (f s : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun y v ↦ ∃ x ∈ dom s, ZFSet.pair x y ∈ f ∧ ZFSet.pair x v ∈ s) (ran f) (ran s)

/-- `relabel` preserves membership in the model. -/
theorem relabel_mem (h : Bij V D E f) (hs : s ∈ V) : relabel f s ∈ V := by
  have hf := h.mem
  have hd := dom_mem hs
  have hdef : Definable2 V (fun y v ↦ ∃ x ∈ dom s, ZFSet.pair x y ∈ f ∧ ZFSet.pair x v ∈ s) := by
    zfdef
  exact pairSep_mem hdef (ran_mem hf) (ran_mem hs)

/-- `relabel` is definable in its second argument when `f ∈ V`. -/
theorem definable_relabel (h : Bij V D E f) :
    Definable2 V (fun s t ↦ t = relabel f s) := by
  have hf := h.mem
  have hrf := ran_mem hf
  have hr : Definable2 V (fun s t ↦
      (∀ z ∈ V, z ∈ t → ∃ y ∈ ran f, ∃ v ∈ V,
        (∃ x ∈ s, ∃ w ∈ V, w = fst x ∧ x = ZFSet.pair w v) ∧
        z = ZFSet.pair y v ∧ ∃ x ∈ V, ZFSet.pair x y ∈ f ∧ ZFSet.pair x v ∈ s) ∧
      (∀ y ∈ ran f, ∀ x ∈ V, ∀ v ∈ V,
        ZFSet.pair x y ∈ f → ZFSet.pair x v ∈ s → ZFSet.pair y v ∈ t)) := by
    zfdef [definable_fst (V := V)]
  refine hr.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 1 = relabel f (ρ 0)
  constructor
  · rintro ⟨h₁, h₂⟩
    ext z
    constructor
    · intro hz
      obtain ⟨y, hy, v, -, -, rfl, x, -, hxy, hxv⟩ := h₁ z (TransitiveModel.trans (hρ 1) hz) hz
      exact pair_mem_pairSep.mpr
        ⟨hy, mem_ran.mpr ⟨x, hxv⟩, x, mem_dom.mpr ⟨v, hxv⟩, hxy, hxv⟩
    · intro hz
      obtain ⟨y, hy, v, -, rfl, x, -, hxy, hxv⟩ := ZFSet.mem_pairSep.mp hz
      have hxm : x ∈ V := fst_pair x v ▸ fst_mem (TransitiveModel.trans (hρ 0) hxv)
      have hvm : v ∈ V := snd_pair x v ▸ snd_mem (TransitiveModel.trans (hρ 0) hxv)
      exact h₂ y hy x hxm v hvm hxy hxv
  · intro he
    rw [he]
    refine ⟨fun z _ hz ↦ ?_, fun y hy x _ v _ hxy hxv ↦ ?_⟩
    · obtain ⟨y, hy, v, -, rfl, x, -, hxy, hxv⟩ := ZFSet.mem_pairSep.mp hz
      have hvm : v ∈ V := snd_pair x v ▸ snd_mem (TransitiveModel.trans (hρ 0) hxv)
      have hxm : x ∈ V := fst_pair x v ▸ fst_mem (TransitiveModel.trans (hρ 0) hxv)
      exact ⟨y, hy, v, hvm, ⟨ZFSet.pair x v, hxv, x, hxm, (fst_pair x v).symm, rfl⟩, rfl,
        x, hxm, hxy, hxv⟩
    · exact pair_mem_pairSep.mpr
        ⟨hy, mem_ran.mpr ⟨x, hxv⟩, x, mem_dom.mpr ⟨v, hxv⟩, hxy, hxv⟩

/-- Pair membership in `relabel`. -/
theorem pair_mem_relabel (_h : Bij V D E f) :
    ZFSet.pair y v ∈ relabel f s ↔ ∃ x, ZFSet.pair x y ∈ f ∧ ZFSet.pair x v ∈ s := by
  rw [relabel, pair_mem_pairSep]
  constructor
  · rintro ⟨-, -, x, -, hxy, hxv⟩
    exact ⟨x, hxy, hxv⟩
  · rintro ⟨x, hxy, hxv⟩
    exact ⟨mem_ran.mpr ⟨x, hxy⟩, mem_ran.mpr ⟨x, hxv⟩, x, mem_dom.mpr ⟨v, hxv⟩, hxy, hxv⟩

/-- Elements of `relabel` are ordered pairs. -/
theorem mem_relabel (_h : Bij V D E f) :
    z ∈ relabel f s ↔ ∃ x y v, ZFSet.pair x y ∈ f ∧ ZFSet.pair x v ∈ s ∧ z = ZFSet.pair y v := by
  rw [relabel, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨y, -, v, -, rfl, x, -, hxy, hxv⟩
    exact ⟨x, y, v, hxy, hxv, rfl⟩
  · rintro ⟨x, y, v, hxy, hxv, rfl⟩
    exact ⟨y, mem_ran.mpr ⟨x, hxy⟩, v, mem_ran.mpr ⟨x, hxv⟩, rfl, x, mem_dom.mpr ⟨v, hxv⟩,
      hxy, hxv⟩

/-- `relabel` commutes with `∅`. -/
theorem relabel_empty (h : Bij V D E f) : relabel f ∅ = ∅ := by
  ext z
  simp [h.mem_relabel]

/-- `relabel` preserves inclusion. -/
theorem relabel_mono (h : Bij V D E f) (hs : s ⊆ t) : relabel f s ⊆ relabel f t := by
  intro z hz
  obtain ⟨x, y, v, hxy, hxv, rfl⟩ := h.mem_relabel.mp hz
  exact h.pair_mem_relabel.mpr ⟨x, hxy, hs hxv⟩

/-- `relabel (inv f)` is left inverse to `relabel f` on graphs with domain in `D`. -/
theorem relabel_inv_relabel (h : Bij V D E f) (hs : dom s ⊆ D)
    (hpair : ∀ z ∈ s, ∃ x v, z = ZFSet.pair x v) :
    relabel (inv f) (relabel f s) = s := by
  ext z
  constructor
  · intro hz
    obtain ⟨y, x, v, hyx, hyv, rfl⟩ := h.symm.mem_relabel.mp hz
    obtain ⟨x', hxy, hxv⟩ := h.pair_mem_relabel.mp hyv
    have hx := (ZFSet.pair_mem_prod.mp (h.inj.1.1 (h.mem_inv.mp hyx))).1
    have hx' := (ZFSet.pair_mem_prod.mp (h.inj.1.1 hxy)).1
    have hy := (ZFSet.pair_mem_prod.mp (h.inj.1.1 hxy)).2
    have he := h.inj.2 x' hx' x hx y hy hxy (h.mem_inv.mp hyx)
    exact he ▸ hxv
  · intro hz
    obtain ⟨x, v, rfl⟩ := hpair z hz
    have hx := hs (mem_dom.mpr ⟨v, hz⟩)
    obtain ⟨y, hy, -⟩ := h.inj.1.2 x hx
    exact h.symm.pair_mem_relabel.mpr ⟨y, h.mem_inv.mpr hy, h.pair_mem_relabel.mpr ⟨x, hy, hz⟩⟩

/-- Domain of `relabel f s`. -/
theorem dom_relabel (h : Bij V D E f) (_hs : dom s ⊆ D) :
    dom (relabel f s) = img f (dom s) := by
  ext y
  rw [mem_dom, h.mem_img]
  constructor
  · rintro ⟨v, hv⟩
    obtain ⟨x, hxy, hxv⟩ := h.pair_mem_relabel.mp hv
    exact ⟨x, mem_dom.mpr ⟨v, hxv⟩, hxy⟩
  · rintro ⟨x, hx, hxy⟩
    obtain ⟨v, hxv⟩ := mem_dom.mp hx
    exact ⟨v, h.pair_mem_relabel.mpr ⟨x, hxy, hxv⟩⟩

/-- `relabel` sends assignments on `D` to assignments on `E`. -/
theorem relabel_assignment (h : Bij V D E f) (hs : s ∈ assignments V D wide) :
    relabel f s ∈ assignments V E wide := by
  obtain ⟨hm, hsub, hfn, hcnt⟩ := (mem_assignments (h.dom_eq ▸ dom_mem h.mem)).mp hs
  have hdom : dom s ⊆ D := dom_sub (h.dom_eq ▸ dom_mem h.mem) hs
  have hE : E ∈ V := h.ran_eq ▸ ran_mem h.mem
  refine (mem_assignments hE).mpr ⟨h.relabel_mem hm, ?_, ?_, ?_⟩
  · intro z hz
    obtain ⟨x, y, v, hxy, hxv, rfl⟩ := h.mem_relabel.mp hz
    exact ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp (h.inj.1.1 hxy)).2, (ZFSet.pair_mem_prod.mp (hsub hxv)).2⟩
  · refine ⟨fun z hz ↦ ?_, fun y v₁ v₂ h₁ h₂ ↦ ?_⟩
    · obtain ⟨_, y, v, -, -, rfl⟩ := h.mem_relabel.mp hz
      exact ⟨y, v, rfl⟩
    · obtain ⟨x₁, hx₁, hv₁⟩ := h.pair_mem_relabel.mp h₁
      obtain ⟨x₂, hx₂, hv₂⟩ := h.pair_mem_relabel.mp h₂
      have he := h.inj.2 x₁ (ZFSet.pair_mem_prod.mp (h.inj.1.1 hx₁)).1
        x₂ (ZFSet.pair_mem_prod.mp (h.inj.1.1 hx₂)).1 y
        (ZFSet.pair_mem_prod.mp (h.inj.1.1 hx₁)).2 hx₁ hx₂
      exact hfn.2 x₂ v₁ v₂ (he ▸ hv₁) hv₂
  · rw [h.dom_relabel hdom]
    exact h.img_countable (dom_mem hm) hcnt

/-- `relabel` preserves coherence. -/
theorem relabel_coherent (h : Bij V D E f) (hs : Coherent s t) :
    Coherent (relabel f s) (relabel f t) := by
  have hsub : clashes (relabel f s) (relabel f t) ⊆ (fun x ↦ apply f x) '' clashes s t := by
    rintro y ⟨v₁, v₂, h₁, h₂, hne⟩
    obtain ⟨x₁, hx₁, hv₁⟩ := h.pair_mem_relabel.mp h₁
    obtain ⟨x₂, hx₂, hv₂⟩ := h.pair_mem_relabel.mp h₂
    have he := h.inj.2 x₁ (ZFSet.pair_mem_prod.mp (h.inj.1.1 hx₁)).1
      x₂ (ZFSet.pair_mem_prod.mp (h.inj.1.1 hx₂)).1 y
      (ZFSet.pair_mem_prod.mp (h.inj.1.1 hx₁)).2 hx₁ hx₂
    exact ⟨x₁, ⟨v₁, v₂, hv₁, he ▸ hv₂, hne⟩, h.apply_eq hx₁⟩
  exact (hs.image (fun x ↦ apply f x)).subset hsub

/-- Relabel a family of assignments along a bijection `f`. -/
def relabelSet (f B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun s : B ↦ relabel f s.val)

/-- Membership in `relabelSet`. -/
theorem mem_relabelSet : t ∈ relabelSet f B ↔ ∃ s ∈ B, relabel f s = t := by
  unfold relabelSet
  rw [ZFSet.mem_range]
  exact ⟨fun ⟨⟨s, hs⟩, he⟩ ↦ ⟨s, hs, he⟩, fun ⟨s, hs, he⟩ ↦ ⟨⟨s, hs⟩, he⟩⟩

/-- `relabelSet` preserves membership in the model. -/
theorem relabelSet_mem (h : Bij V D E f) (hB : B ∈ V) : relabelSet f B ∈ V := by
  obtain ⟨C, hC, hv⟩ := replacement_of_definable h.definable_relabel hB
    (fun s hs ↦ ⟨relabel f s, ⟨h.relabel_mem (TransitiveModel.trans hB hs), rfl⟩,
      fun _ h' ↦ h'.2⟩)
  have he : relabelSet f B = C := by
    ext t
    rw [mem_relabelSet, hv]
    exact ⟨fun ⟨s, hs, he⟩ ↦ ⟨h.relabel_mem (TransitiveModel.trans hB hs) |> (he ▸ ·),
      s, hs, he.symm⟩, fun ⟨_, s, hs, he⟩ ↦ ⟨s, hs, he.symm⟩⟩
  rwa [he]

/-- Transport a coherent pattern system along an internal bijection. -/
theorem map_system (h : Bij V D E f) (H : System V D B wide) :
    System V E (relabelSet f B) wide where
  coords := h.ran_eq ▸ ran_mem h.mem
  mem := h.relabelSet_mem H.mem
  sub := by
    intro t ht
    obtain ⟨s, hs, rfl⟩ := mem_relabelSet.mp ht
    exact h.relabel_assignment (H.sub hs)
  coh := by
    intro t₁ ht₁ t₂ ht₂
    obtain ⟨s₁, hs₁, rfl⟩ := mem_relabelSet.mp ht₁
    obtain ⟨s₂, hs₂, rfl⟩ := mem_relabelSet.mp ht₂
    exact h.relabel_coherent (H.coh s₁ hs₁ s₂ hs₂)
  cover := by
    intro X hX hXE hXc
    have hX' := img_mem h.symm.mem hX
    have hXD : img (inv f) X ⊆ D := by
      intro x hx
      obtain ⟨y, -, hxy⟩ := h.symm.mem_img.mp hx
      exact (ZFSet.pair_mem_prod.mp (h.inj.1.1 (h.mem_inv.mp hxy))).1
    obtain ⟨s, hs, hcov⟩ := H.cover _ hX' hXD (h.symm.img_countable hX hXc)
    refine ⟨relabel f s, mem_relabelSet.mpr ⟨s, hs, rfl⟩, ?_⟩
    intro y hy
    obtain ⟨x, hx, hxy⟩ := h.onto y (hXE hy)
    have hx' : x ∈ dom s := hcov (h.symm.mem_img.mpr ⟨y, hy, h.mem_inv.mpr hxy⟩)
    obtain ⟨v, hxv⟩ := mem_dom.mp hx'
    exact mem_dom.mpr ⟨v, h.pair_mem_relabel.mpr ⟨x, hxy, hxv⟩⟩

/-- Transporting a pattern poset along a bijection yields an internal order isomorphism. -/
theorem map_orderMatch (h : Bij V D E f) (H : System V D B wide)
    (hA : A ∈ V) (hAD : A ⊆ D) :
    OrderMatch (H.poset hA) ((h.map_system H).poset (img_mem h.mem hA))
      (fun s t ↦ t = relabel f s) := by
  have hE : E ∈ V := h.ran_eq ▸ ran_mem h.mem
  have fwd_mem {s} (hs : s ∈ (H.poset hA).P) :
      relabel f s ∈ ((h.map_system H).poset (img_mem h.mem hA)).P := by
    obtain ⟨hsp, hsd⟩ := System.mem_poset.mp hs
    obtain ⟨hsa, hsc⟩ := H.mem_patterns.mp hsp
    refine System.mem_poset.mpr ⟨(h.map_system H).mem_patterns.mpr
      ⟨h.relabel_assignment hsa, fun u hu ↦ ?_⟩, ?_⟩
    · obtain ⟨v, hv, rfl⟩ := mem_relabelSet.mp hu
      exact h.relabel_coherent (hsc v hv)
    · rw [h.dom_relabel (H.dom_subset hsp)]
      intro y hy
      obtain ⟨x, hx, hxy⟩ := h.mem_img.mp hy
      exact h.mem_img.mpr ⟨x, hsd hx, hxy⟩
  have back_mem {t} (ht : t ∈ ((h.map_system H).poset (img_mem h.mem hA)).P) :
      relabel (inv f) t ∈ (H.poset hA).P ∧ relabel f (relabel (inv f) t) = t := by
    obtain ⟨htp, htd⟩ := System.mem_poset.mp ht
    obtain ⟨hta, htc⟩ := (h.map_system H).mem_patterns.mp htp
    have hre := h.symm.relabel_assignment hta
    have hinv_eq : relabel f (relabel (inv f) t) = t := by
      have hh := h.symm.relabel_inv_relabel ((h.map_system H).dom_subset htp)
        (fun z hz ↦ ((mem_assignments hE).mp hta).2.2.1.1 z hz)
      have hsym : inv (inv f) = f := by
        ext z
        constructor
        · intro hz
          obtain ⟨x, _, y, _, rfl, hp⟩ := ZFSet.mem_pairSep.mp hz
          exact h.mem_inv.mp hp
        · intro hz
          obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (h.inj.1.1 hz)
          exact pair_mem_pairSep.mpr
            ⟨h.symm.ran_eq.symm ▸ hx, h.symm.dom_eq.symm ▸ hy, h.mem_inv.mpr hz⟩
      rwa [hsym] at hh
    have hcoh : ∀ u ∈ B, Coherent (relabel (inv f) t) u := by
      intro u hu
      have hc := h.symm.relabel_coherent (htc (relabel f u) (mem_relabelSet.mpr ⟨u, hu, rfl⟩))
      rwa [h.relabel_inv_relabel (dom_sub H.coords (H.sub hu))
        (fun z hz ↦ ((mem_assignments H.coords).mp (H.sub hu)).2.2.1.1 z hz)] at hc
    have hdom : dom (relabel (inv f) t) ⊆ A := by
      rw [h.symm.dom_relabel ((h.map_system H).dom_subset htp)]
      intro x hx
      obtain ⟨y, hy, hxy⟩ := h.symm.mem_img.mp hx
      obtain ⟨x', hx', h'⟩ := h.mem_img.mp (htd hy)
      have := h.inj.2 x' (hAD hx') x
        (ZFSet.pair_mem_prod.mp (h.inj.1.1 (h.mem_inv.mp hxy))).1 y
        (ZFSet.pair_mem_prod.mp (h.inj.1.1 h')).2 h' (h.mem_inv.mp hxy)
      exact this ▸ hx'
    exact ⟨System.mem_poset.mpr ⟨H.mem_patterns.mpr ⟨hre, hcoh⟩, hdom⟩, hinv_eq⟩
  refine ⟨h.definable_relabel, ?_, ?_, h.relabel_empty.symm, ?_⟩
  · exact fun s hs ↦ ⟨relabel f s, ⟨fwd_mem hs, rfl⟩, fun _ k ↦ k.2⟩
  · intro t ht
    obtain ⟨hsm, he⟩ := back_mem ht
    refine ⟨relabel (inv f) t, ⟨hsm, he.symm⟩, ?_⟩
    rintro s ⟨hs, rfl⟩
    have hsp := (System.mem_poset.mp hs).1
    rw [h.relabel_inv_relabel (H.dom_subset hsp) (fun z hz ↦ (H.function hsp).1 z hz)]
  · rintro s₁ hs₁ s₂ hs₂ _ _ _ _ rfl rfl
    rw [System.le_iff, System.le_iff]
    constructor
    · rintro ⟨_, _, hsub⟩
      exact ⟨fwd_mem hs₁, fwd_mem hs₂, h.relabel_mono hsub⟩
    · rintro ⟨_, _, hsub⟩
      have h₁ := (System.mem_poset.mp hs₁).1
      have h₂ := (System.mem_poset.mp hs₂).1
      refine ⟨hs₁, hs₂, ?_⟩
      have hm := h.symm.relabel_mono hsub
      rwa [h.relabel_inv_relabel (H.dom_subset h₁) (fun z hz ↦ (H.function h₁).1 z hz),
        h.relabel_inv_relabel (H.dom_subset h₂) (fun z hz ↦ (H.function h₂).1 z hz)] at hm

end Bij

/-! ## Splitting a preparation generic along a partition of coordinates -/

/-- Restrict every assignment in a preparation condition to a subset `E` of coordinates. -/
def restrictFamily (a E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun s : a ↦ restrict s.val E)

/-- Membership in `restrictFamily`. -/
theorem mem_restrictFamily : t ∈ restrictFamily a E ↔ ∃ s ∈ a, restrict s E = t := by
  unfold restrictFamily
  rw [ZFSet.mem_range]
  exact ⟨fun ⟨⟨s, hs⟩, he⟩ ↦ ⟨s, hs, he⟩, fun ⟨s, hs, he⟩ ↦ ⟨⟨s, hs⟩, he⟩⟩

theorem definable_restrict_eq (hE : E ∈ V) :
    Definable2 V (fun s t ↦ t = restrict s E) := by
  have hr : Definable2 V (fun s t ↦
      ∀ z ∈ V, z ∈ t ↔ z ∈ s ∧ ∃ x ∈ E, ∃ y ∈ V, z = ZFSet.pair x y) := by
    zfdef
  refine hr.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 1 = restrict (ρ 0) E
  constructor
  · intro he
    ext z
    by_cases hz : z ∈ V
    · rw [he z hz, mem_restrict]
      refine and_congr_right fun _ ↦ exists_congr fun x ↦ and_congr_right fun _ ↦
        exists_congr fun y ↦ ⟨And.right, fun hp ↦ ⟨snd_pair x y ▸ snd_mem (hp ▸ hz), hp⟩⟩
    · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 1) h)).elim,
        fun h ↦ (hz (TransitiveModel.trans (restrict_mem (hρ 0) hE) h)).elim⟩
  · intro he z hz
    rw [he, mem_restrict]
    refine and_congr_right fun _ ↦ exists_congr fun x ↦ and_congr_right fun _ ↦
      exists_congr fun y ↦ ⟨fun hp ↦ ⟨snd_pair x y ▸ snd_mem (hp ▸ hz), hp⟩, And.right⟩

/-- `restrictFamily` preserves membership in the model. -/
theorem restrictFamily_mem (ha : a ∈ V) (hE : E ∈ V) : restrictFamily a E ∈ V := by
  obtain ⟨C, hC, hv⟩ := replacement_of_definable (definable_restrict_eq hE) ha
    (fun s hs ↦ ⟨restrict s E, ⟨restrict_mem (TransitiveModel.trans ha hs) hE, rfl⟩,
      fun _ h' ↦ h'.2⟩)
  have he : restrictFamily a E = C := by
    ext t
    rw [mem_restrictFamily, hv]
    exact ⟨fun ⟨s, hs, he⟩ ↦ ⟨he ▸ restrict_mem (TransitiveModel.trans ha hs) hE,
      s, hs, he.symm⟩, fun ⟨_, s, hs, he⟩ ↦ ⟨s, hs, he.symm⟩⟩
  rwa [he]

/-- Restriction of a preparation condition to a subset of coordinates is a condition there. -/
theorem restrictFamily_mem_prep {hD : D ∈ V} {hE : E ∈ V} (_hED : E ⊆ D)
    (ha : a ∈ (prep hD wide).P) : restrictFamily a E ∈ (prep hE wide).P := by
  obtain ⟨hm, hsub, hc, hcoh⟩ := mem_prep.mp ha
  refine mem_prep.mpr ⟨restrictFamily_mem hm hE, ?_, ?_, ?_⟩
  · intro t ht
    obtain ⟨s, hs, rfl⟩ := mem_restrictFamily.mp ht
    exact restrict_assignment hD hE (hsub hs)
  · have hdef : Definable2 V (fun t s ↦ t = restrict s E) :=
      (definable_restrict_eq hE).reindex (fun | 0 => 1 | 1 => 0 | _ => 0)
    refine SouslinPair.countable_of_relation (restrictFamily_mem hm hE) hm hc
      (R := fun t s ↦ t = restrict s E) hdef
      (fun _ ht ↦ (mem_restrictFamily.mp ht).imp fun _ k ↦ ⟨k.1, k.2.symm⟩)
      (fun _ _ _ _ _ _ h₁ h₂ ↦ h₁.trans h₂.symm)
  · intro t₁ ht₁ t₂ ht₂
    obtain ⟨s₁, hs₁, rfl⟩ := mem_restrictFamily.mp ht₁
    obtain ⟨s₂, hs₂, rfl⟩ := mem_restrictFamily.mp ht₂
    exact (hcoh s₁ hs₁ s₂ hs₂).mono (fun _ h ↦ (mem_restrict.mp h).1)
      (fun _ h ↦ (mem_restrict.mp h).1)

private theorem restrict_eq_self (hE : E ∈ V) (hs : s ∈ assignments V E wide) :
    restrict s E = s := by
  ext z
  rw [mem_restrict]
  refine ⟨And.left, fun hz ↦ ?_⟩
  obtain ⟨x, y, rfl⟩ := ((mem_assignments hE).mp hs).2.2.1.1 z hz
  exact ⟨hz, x, dom_sub hE hs (mem_dom.mpr ⟨y, hz⟩), y, rfl⟩

/-- For a subset `E ⊆ D`, `prep hE` embeds into `prep hD` and projects by `restrictFamily`. -/
theorem prep_sub_generic {hD : D ∈ M.carrier} {hE : E ∈ M.carrier} (hED : E ⊆ D)
    (hG : IsGeneric (prep hD wide) G) :
    IsGeneric (prep hE wide) (G ∩ (prep hE wide).P) := by
  have hsub : ∀ a ∈ (prep hE wide).P, a ∈ (prep hD wide).P := by
    intro a ha
    obtain ⟨hm, hp, hc, hcoh⟩ := mem_prep.mp ha
    exact mem_prep.mpr ⟨hm, fun _ h ↦ assignments_mono hE hD hED (hp h), hc, hcoh⟩
  refine ⟨⟨fun _ h ↦ h.2, ⟨hG.one_mem, (prep hE wide).one_mem_P⟩, ?_, ?_⟩, ?_⟩
  · intro a b ha hb hl
    obtain ⟨-, -, hba⟩ := prep_le.mp hl
    exact ⟨hG.upward ha.1 (hsub b hb) (prep_le.mpr ⟨hsub a ha.2, hsub b hb, hba⟩), hb⟩
  · intro a b ha hb
    obtain ⟨c, hc, hca, hcb⟩ := hG.directed ha.1 hb.1
    let c' := restrictFamily c E
    have hc' : c' ∈ (prep hE wide).P := restrictFamily_mem_prep hED (hG.subset hc)
    have ha_le : (prep hE wide).Le c' a := prep_le.mpr ⟨hc', ha.2, fun s hs ↦
      mem_restrictFamily.mpr ⟨s, (prep_le.mp hca).2.2 hs,
        restrict_eq_self hE ((mem_prep.mp ha.2).2.1 hs)⟩⟩
    have hb_le : (prep hE wide).Le c' b := prep_le.mpr ⟨hc', hb.2, fun s hs ↦
      mem_restrictFamily.mpr ⟨s, (prep_le.mp hcb).2.2 hs,
        restrict_eq_self hE ((mem_prep.mp hb.2).2.1 hs)⟩⟩
    have hc'G : c' ∈ G := by
      refine (mem_generic_iff (hG := hG) (hsub c' hc')).mpr fun t ht ↦ ?_
      obtain ⟨s, hs, rfl⟩ := mem_restrictFamily.mp ht
      have hsr : restrict s E ∈ assignments M.carrier D wide :=
        assignments_mono hE hD hED (restrict_assignment hD hE ((mem_prep.mp (hG.subset hc)).2.1 hs))
      refine mem_anchors_of_coherent hsr fun u hu ↦ ?_
      exact ((generic_system hG).coh s (mem_anchors.mpr ⟨c, hc, hs⟩) u hu).mono
        (fun _ h ↦ (mem_restrict.mp h).1) (fun _ h ↦ h)
    exact ⟨c', ⟨hc'G, hc'⟩, ha_le, hb_le⟩
  · intro F hF hFd
    have hEP := (prep hE wide).P_mem
    let F' := ZFSet.sep (fun a ↦ ∃ b ∈ (prep hE wide).P, b ∈ F ∧ b ⊆ a) (prep hD wide).P
    have hF' : F' ∈ M.carrier := sep_mem_of_definable (by zfdef) (prep hD wide).P_mem
    have hF'd : (prep hD wide).IsDense F' := by
      intro a ha
      obtain ⟨b, hbF, hba⟩ := hFd _ (restrictFamily_mem_prep hED ha)
      obtain ⟨hbE, -, hsub_b⟩ := prep_le.mp hba
      have hbu : a ∪ b ∈ (prep hD wide).P := by
        refine union_prep ha (hsub b hbE) fun s hs t ht ↦ ?_
        have hsr : restrict s E ∈ restrictFamily a E := mem_restrictFamily.mpr ⟨s, hs, rfl⟩
        refine ((mem_prep.mp hbE).2.2.2 _ (hsub_b hsr) _ ht).subset ?_
        rintro x ⟨y, z, hxy, hxz, hyz⟩
        have hxE := dom_sub hE ((mem_prep.mp hbE).2.1 ht) (mem_dom.mpr ⟨z, hxz⟩)
        exact ⟨y, z, pair_mem_restrict.mpr ⟨hxy, hxE⟩, hxz, hyz⟩
      exact ⟨a ∪ b, ZFSet.mem_sep.mpr ⟨hbu, b, hbE, hbF, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩,
        prep_le.mpr ⟨hbu, ha, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩⟩
    obtain ⟨a, haG, haF'⟩ := hG.meets_dense F' hF' hF'd
    obtain ⟨_, b, hbE, hbF, hba⟩ := ZFSet.mem_sep.mp haF'
    exact ⟨b, ⟨hG.upward haG (hsub b hbE) (prep_le.mpr ⟨hG.subset haG, hsub b hbE, hba⟩), hbE⟩, hbF⟩

private theorem definable_restrictFamily_sub {W : Set ZFSet.{u}} [TransitiveModel W]
    {E' : ZFSet.{u}} (hE' : E' ∈ W) :
    Definable2 W (fun c a ↦ restrictFamily c E' ⊆ a) := by
  have h : Definable2 W (fun c a ↦ ∀ s ∈ c, ∃ t ∈ a, ∀ z ∈ W,
      z ∈ t ↔ z ∈ s ∧ ∃ x ∈ E', ∃ y ∈ W, z = ZFSet.pair x y) := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ restrictFamily (ρ 0) E' ⊆ ρ 1
  constructor
  · intro hh t ht
    obtain ⟨s, hs, rfl⟩ := mem_restrictFamily.mp ht
    obtain ⟨t', ht', heq⟩ := hh s hs
    have hsm := TransitiveModel.trans (hρ 0) hs
    have htm := TransitiveModel.trans (hρ 1) ht'
    have he : t' = restrict s E' := by
      ext z
      by_cases hz : z ∈ W
      · rw [heq z hz, mem_restrict]
        refine and_congr_right fun _ ↦ exists_congr fun x ↦ and_congr_right fun _ ↦
          exists_congr fun y ↦ ⟨And.right, fun hp ↦ ⟨snd_pair x y ▸ snd_mem (hp ▸ hz), hp⟩⟩
      · exact ⟨fun h ↦ (hz (TransitiveModel.trans htm h)).elim,
          fun h ↦ (hz (TransitiveModel.trans (restrict_mem hsm hE') h)).elim⟩
    exact he ▸ ht'
  · intro hsub s hs
    refine ⟨restrict s E', hsub (mem_restrictFamily.mpr ⟨s, hs, rfl⟩), fun z hz ↦ ?_⟩
    rw [mem_restrict]
    refine and_congr_right fun _ ↦ exists_congr fun x ↦ and_congr_right fun _ ↦
      exists_congr fun y ↦ ⟨fun hp ↦ ⟨snd_pair x y ▸ snd_mem (hp ▸ hz), hp⟩, And.right⟩

/-- For a partition `D = D₀ ⊔ D₁`, a generic for `prep hD` splits into a generic for `prep hD₀`
followed by a generic for `prep hD₁` generating the exact same universe. -/
theorem split_prep_generic {hD : D ∈ M.carrier} {h₀ : D₀ ∈ M.carrier} {h₁ : D₁ ∈ M.carrier}
    (hdisj : ∀ x ∈ D₀, x ∉ D₁) (hunion : D₀ ∪ D₁ = D)
    (hG : IsGeneric (prep hD wide) G) :
    let G₀ := G ∩ (prep h₀ wide).P
    let G₁ := G ∩ (prep h₁ wide).P
    ∃ (hg₀ : IsGeneric (prep h₀ wide) G₀)
      (hg₁ : IsGeneric ((prep h₁ wide).lift (N := (M.extend _ hg₀).carrier)
        (subset_genericExtension _ hg₀.one_mem)) G₁),
      ((M.extend _ hg₀).extend _ hg₁).carrier = (M.extend _ hG).carrier := by
  have h0D : D₀ ⊆ D := fun x hx ↦ hunion ▸ ZFSet.mem_union.mpr (.inl hx)
  have h1D : D₁ ⊆ D := fun x hx ↦ hunion ▸ ZFSet.mem_union.mpr (.inr hx)
  have sub0 : ∀ a ∈ (prep h₀ wide).P, a ∈ (prep hD wide).P := fun a ha ↦ by
    obtain ⟨hm, hp, hc, hcoh⟩ := mem_prep.mp ha
    exact mem_prep.mpr ⟨hm, fun _ h ↦ assignments_mono h₀ hD h0D (hp h), hc, hcoh⟩
  have sub1 : ∀ a ∈ (prep h₁ wide).P, a ∈ (prep hD wide).P := fun a ha ↦ by
    obtain ⟨hm, hp, hc, hcoh⟩ := mem_prep.mp ha
    exact mem_prep.mpr ⟨hm, fun _ h ↦ assignments_mono h₁ hD h1D (hp h), hc, hcoh⟩
  let P₀ := prep h₀ wide
  let P₁ := prep h₁ wide
  let G₀ : Set ZFSet.{u} := G ∩ P₀.P
  let G₁ : Set ZFSet.{u} := G ∩ P₁.P
  have hg₀ : IsGeneric P₀ G₀ := prep_sub_generic h0D hG
  have hg₁_g : IsGeneric P₁ G₁ := prep_sub_generic h1D hG
  have hprod : IsGeneric (prodPoset P₀ P₁) (joint G₀ G₁) := by
    refine ⟨joint_filter hg₀.toIsFilter hg₁_g.toIsFilter, ?_⟩
    intro F hF hFd
    have hP₀M := P₀.P_mem
    have hP₁M := P₁.P_mem
    let F' := ZFSet.sep (fun c ↦ ∃ a ∈ P₀.P, ∃ b ∈ P₁.P,
      ZFSet.pair a b ∈ F ∧ a ⊆ c ∧ b ⊆ c) (prep hD wide).P
    have hF' : F' ∈ M.carrier := sep_mem_of_definable (by zfdef) (prep hD wide).P_mem
    have hF'd : (prep hD wide).IsDense F' := by
      intro c hc
      let c₀ := restrictFamily c D₀
      let c₁ := restrictFamily c D₁
      have hc₀ : c₀ ∈ P₀.P := restrictFamily_mem_prep h0D hc
      have hc₁ : c₁ ∈ P₁.P := restrictFamily_mem_prep h1D hc
      obtain ⟨z, hz, hle⟩ := hFd _ (ZFSet.pair_mem_prod.mpr ⟨hc₀, hc₁⟩)
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hle.mem_left
      obtain ⟨hla, hlb⟩ := prodPoset_le_iff.mp hle
      have hcoh_ab : ∀ s ∈ a, ∀ t ∈ b, Coherent s t := by
        intro s hs t ht
        refine Set.finite_empty.subset ?_
        rintro x ⟨y₁, y₂, hy₁, hy₂, -⟩
        exact (hdisj x (dom_sub h₀ ((mem_prep.mp ha).2.1 hs) (mem_dom.mpr ⟨y₁, hy₁⟩))
          (dom_sub h₁ ((mem_prep.mp hb).2.1 ht) (mem_dom.mpr ⟨y₂, hy₂⟩))).elim
      have hab := union_prep (sub0 a ha) (sub1 b hb) hcoh_ab
      have hcoh_cab : ∀ s ∈ c, ∀ t ∈ a ∪ b, Coherent s t := by
        intro s hs t ht
        rcases ZFSet.mem_union.mp ht with ht | ht
        · have hsr : restrict s D₀ ∈ c₀ := mem_restrictFamily.mpr ⟨s, hs, rfl⟩
          refine ((mem_prep.mp ha).2.2.2 _ ((prep_le.mp hla).2.2 hsr) _ ht).subset ?_
          rintro x ⟨y₁, y₂, hy₁, hy₂, hne⟩
          have hx0 := dom_sub h₀ ((mem_prep.mp ha).2.1 ht) (mem_dom.mpr ⟨y₂, hy₂⟩)
          exact ⟨y₁, y₂, pair_mem_restrict.mpr ⟨hy₁, hx0⟩, hy₂, hne⟩
        · have hsr : restrict s D₁ ∈ c₁ := mem_restrictFamily.mpr ⟨s, hs, rfl⟩
          refine ((mem_prep.mp hb).2.2.2 _ ((prep_le.mp hlb).2.2 hsr) _ ht).subset ?_
          rintro x ⟨y₁, y₂, hy₁, hy₂, hne⟩
          have hx1 := dom_sub h₁ ((mem_prep.mp hb).2.1 ht) (mem_dom.mpr ⟨y₂, hy₂⟩)
          exact ⟨y₁, y₂, pair_mem_restrict.mpr ⟨hy₁, hx1⟩, hy₂, hne⟩
      have hc' := union_prep hc hab hcoh_cab
      refine ⟨c ∪ (a ∪ b), ZFSet.mem_sep.mpr ⟨hc', a, ha, b, hb, hz,
        fun _ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h))),
        fun _ h ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h)))⟩,
        prep_le.mpr ⟨hc', hc, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩⟩
    obtain ⟨c, hcG, hcF'⟩ := hG.meets_dense F' hF' hF'd
    obtain ⟨_, a, haP, b, hbP, habF, hac, hbc⟩ := ZFSet.mem_sep.mp hcF'
    exact ⟨ZFSet.pair a b, mem_joint.mpr
      ⟨⟨hG.upward hcG (sub0 a haP) (prep_le.mpr ⟨hG.subset hcG, sub0 a haP, hac⟩), haP⟩,
       ⟨hG.upward hcG (sub1 b hbP) (prep_le.mpr ⟨hG.subset hcG, sub1 b hbP, hbc⟩), hbP⟩⟩, habF⟩
  have hg₁ : IsGeneric (P₁.lift (N := (M.extend _ hg₀).carrier)
      (subset_genericExtension _ hg₀.one_mem)) G₁ :=
    second_generic hg₀ hg₁_g hprod
  refine ⟨hg₀, hg₁, ?_⟩
  rw [← joint_extension hg₀ hg₁]
  have hsub1 : (M.extend (prodPoset P₀ P₁) (joint_generic hg₀ hg₁)).carrier ⊆
      (M.extend _ hG).carrier := by
    let W := M.extend (prep hD wide) hG
    exact genericExtension_subset_of_mem (N := W.carrier)
      (prodPoset P₀ P₁) hprod.subset (subset_genericExtension _ hG.one_mem) (by
    have hg_mem : genericSet (prep hD wide) G ∈ W.carrier :=
      genericSet_mem_genericExtension (prep hD wide) hG.toIsFilter
    have hP₀ : P₀.P ∈ W.carrier := subset_genericExtension _ hG.one_mem P₀.P_mem
    have hP₁ : P₁.P ∈ W.carrier := subset_genericExtension _ hG.one_mem P₁.P_mem
    have he : genericSet (prodPoset P₀ P₁) (joint G₀ G₁) =
        ZFSet.sep (fun z ↦ ∃ a ∈ P₀.P, ∃ b ∈ P₁.P,
          z = ZFSet.pair a b ∧ a ∈ genericSet (prep hD wide) G ∧ b ∈ genericSet (prep hD wide) G)
          (ZFSet.prod P₀.P P₁.P) := by
      ext z
      rw [mem_genericSet hprod.subset, ZFSet.mem_sep]
      constructor
      · rintro ⟨a, ha, b, hb, rfl⟩
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha.2, hb.2⟩, a, ha.2, b, hb.2, rfl,
          (mem_genericSet hG.subset).mpr ha.1, (mem_genericSet hG.subset).mpr hb.1⟩
      · rintro ⟨_, a, ha, b, hb, rfl, ha', hb'⟩
        exact ⟨a, ⟨(mem_genericSet hG.subset).mp ha', ha⟩,
          b, ⟨(mem_genericSet hG.subset).mp hb', hb⟩, rfl⟩
    rw [he]
    have hdef : Definable1 W.carrier (fun z ↦ ∃ a ∈ P₀.P, ∃ b ∈ P₁.P,
        z = ZFSet.pair a b ∧ a ∈ genericSet (prep hD wide) G ∧
          b ∈ genericSet (prep hD wide) G) := by
      zfdef
    exact sep_mem_of_definable hdef (prod_mem hP₀ hP₁))
  have hsub2 : (M.extend _ hG).carrier ⊆
      (M.extend (prodPoset P₀ P₁) (joint_generic hg₀ hg₁)).carrier := by
    let W := M.extend (prodPoset P₀ P₁) (joint_generic hg₀ hg₁)
    exact genericExtension_subset_of_mem (N := W.carrier)
      (prep hD wide) hG.subset (subset_genericExtension _ hprod.one_mem) (by
    have hJ_mem := genericSet_mem_genericExtension (prodPoset P₀ P₁) hprod.toIsFilter
    have hPD := subset_genericExtension _ hprod.one_mem (prep hD wide).P_mem
    have hD₀ := subset_genericExtension _ hprod.one_mem h₀
    have hD₁ := subset_genericExtension _ hprod.one_mem h₁
    have he : genericSet (prep hD wide) G =
        ZFSet.sep (fun c ↦ ∃ a ∈ P₀.P, ∃ b ∈ P₁.P,
          ZFSet.pair a b ∈ genericSet (prodPoset P₀ P₁) (joint G₀ G₁) ∧
          restrictFamily c D₀ ⊆ a ∧ restrictFamily c D₁ ⊆ b) (prep hD wide).P := by
      ext c
      rw [mem_genericSet hG.subset, ZFSet.mem_sep]
      constructor
      · intro hcG
        have hcP := hG.subset hcG
        have hc₀ : restrictFamily c D₀ ∈ P₀.P := restrictFamily_mem_prep h0D hcP
        have hc₁ : restrictFamily c D₁ ∈ P₁.P := restrictFamily_mem_prep h1D hcP
        have hc₀G : restrictFamily c D₀ ∈ G₀ := by
          refine ⟨(mem_generic_iff (hG := hG) (sub0 _ hc₀)).mpr fun t ht ↦ ?_, hc₀⟩
          obtain ⟨s, hs, rfl⟩ := mem_restrictFamily.mp ht
          exact mem_anchors_of_coherent
            (assignments_mono h₀ hD h0D (restrict_assignment hD h₀ ((mem_prep.mp hcP).2.1 hs)))
            fun u hu ↦ ((generic_system hG).coh s (mem_anchors.mpr ⟨c, hcG, hs⟩) u hu).mono
              (fun _ h ↦ (mem_restrict.mp h).1) (fun _ h ↦ h)
        have hc₁G : restrictFamily c D₁ ∈ G₁ := by
          refine ⟨(mem_generic_iff (hG := hG) (sub1 _ hc₁)).mpr fun t ht ↦ ?_, hc₁⟩
          obtain ⟨s, hs, rfl⟩ := mem_restrictFamily.mp ht
          exact mem_anchors_of_coherent
            (assignments_mono h₁ hD h1D (restrict_assignment hD h₁ ((mem_prep.mp hcP).2.1 hs)))
            fun u hu ↦ ((generic_system hG).coh s (mem_anchors.mpr ⟨c, hcG, hs⟩) u hu).mono
              (fun _ h ↦ (mem_restrict.mp h).1) (fun _ h ↦ h)
        exact ⟨hcP, _, hc₀, _, hc₁, (mem_genericSet hprod.subset).mpr
          (mem_joint.mpr ⟨hc₀G, hc₁G⟩), fun _ h ↦ h, fun _ h ↦ h⟩
      · rintro ⟨hcP, a, haP, b, hbP, habJ, hra, hrb⟩
        obtain ⟨haG, hbG⟩ := mem_joint.mp ((mem_genericSet hprod.subset).mp habJ)
        refine (mem_generic_iff (hG := hG) hcP).mpr fun s hs ↦ ?_
        have hs0 := mem_anchors.mp ((mem_generic_iff (hG := hG) (sub0 a haP)).mp haG.1
          (hra (mem_restrictFamily.mpr ⟨s, hs, rfl⟩)))
        have hs1 := mem_anchors.mp ((mem_generic_iff (hG := hG) (sub1 b hbP)).mp hbG.1
          (hrb (mem_restrictFamily.mpr ⟨s, hs, rfl⟩)))
        have hsd : s = restrict s D₀ ∪ restrict s D₁ := by
          ext z
          rw [ZFSet.mem_union, mem_restrict, mem_restrict]
          constructor
          · intro hz
            obtain ⟨x, y, rfl⟩ := ((mem_assignments hD).mp ((mem_prep.mp hcP).2.1 hs)).2.2.1.1 z hz
            have hxD := dom_sub hD ((mem_prep.mp hcP).2.1 hs) (mem_dom.mpr ⟨y, hz⟩)
            rcases ZFSet.mem_union.mp (hunion.symm ▸ hxD) with hx0 | hx1
            · exact .inl ⟨hz, x, hx0, y, rfl⟩
            · exact .inr ⟨hz, x, hx1, y, rfl⟩
          · rintro (⟨hz, -⟩ | ⟨hz, -⟩) <;> exact hz
        refine mem_anchors_of_coherent ((mem_prep.mp hcP).2.1 hs) fun u hu ↦ ?_
        rw [hsd]
        exact ((generic_system hG).coh _ (mem_anchors.mpr hs0) u hu).union
          ((generic_system hG).coh _ (mem_anchors.mpr hs1) u hu)
    rw [he]
    have hP₀ : P₀.P ∈ W.carrier := subset_genericExtension _ hprod.one_mem P₀.P_mem
    have hP₁ : P₁.P ∈ W.carrier := subset_genericExtension _ hprod.one_mem P₁.P_mem
    have hdef0 : Definable2 W.carrier (fun c a ↦ restrictFamily c D₀ ⊆ a) :=
      definable_restrictFamily_sub (W := W.carrier) hD₀
    have hdef1 : Definable2 W.carrier (fun c b ↦ restrictFamily c D₁ ⊆ b) :=
      definable_restrictFamily_sub (W := W.carrier) hD₁
    have hdef : Definable1 W.carrier (fun c ↦ ∃ a ∈ P₀.P, ∃ b ∈ P₁.P,
        ZFSet.pair a b ∈ genericSet (prodPoset P₀ P₁) (joint G₀ G₁) ∧
        restrictFamily c D₀ ⊆ a ∧ restrictFamily c D₁ ⊆ b) := by
      have h0 : DefinablePred W.carrier (fun ρ ↦ restrictFamily (ρ 2) D₀ ⊆ ρ 1) :=
        hdef0.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)
      have h1 : DefinablePred W.carrier (fun ρ ↦ restrictFamily (ρ 2) D₁ ⊆ ρ 0) :=
        hdef1.reindex (fun | 0 => 2 | 1 => 0 | _ => 0)
      have hp : DefinablePred W.carrier (fun ρ ↦
          ∃ z ∈ genericSet (prodPoset P₀ P₁) (joint G₀ G₁), z = ZFSet.pair (ρ 1) (ρ 0)) := by
        exact (DefinablePred.bex_const (M := W.carrier) TransitiveModel.trans hJ_mem
          ((Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 2 1 0).toDefinable))
      have hp' : DefinablePred W.carrier (fun ρ ↦
          ZFSet.pair (ρ 1) (ρ 0) ∈ genericSet (prodPoset P₀ P₁) (joint G₀ G₁)) :=
        hp.of_iff fun _ _ ↦ ⟨fun ⟨_, hz, he⟩ ↦ he ▸ hz, fun hz ↦ ⟨_, hz, rfl⟩⟩
      exact (DefinablePred.bex_const (M := W.carrier) TransitiveModel.trans hP₀
        (DefinablePred.bex_const (M := W.carrier) TransitiveModel.trans hP₁
          (hp'.and (h0.and h1)))).of_iff fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable hdef hPD)
  exact Set.Subset.antisymm hsub1 hsub2

end TopologyByExample.Forcing.CaptureHorizontal
