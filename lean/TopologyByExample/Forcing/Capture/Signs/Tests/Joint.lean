/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Tests.Preserves
public import TopologyByExample.Forcing.Capture.Signs.Tests.RecordNames
public import TopologyByExample.Forcing.Model.Elements

/-!
# Joint positivity of finite requests

Fold the finitely many old columns into the earlier restrictions
and apply the joint sign test for the remaining columns. This proves
full positivity for any finite collection of feasible demands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

namespace Diagram

open Check Germ Walsh Program CaptureGuides CaptureVertices Filter

variable {E W Y U Z f g u x t l : ZFSet.{u}} {R T : ZFSet.{u} → Prop}

variable {A c H δ q r : ZFSet.{u}} {σ : Name.{u} → Prop} {d n : ℕ}
  {D : Device.{u}} {P J : Size.{u}} {K : Columns.{u}}

theorem Naming.distinct (h : Naming S B E W U t A c) (hu : Ultra V U) :
    ∀ᶠ l in letters hu, ∀ f ∈ A, ∀ g ∈ A, atLetter f t l = atLetter g t l → f = g := by
  refine h.listed.1.eventually_all.mpr fun f hf ↦ h.listed.1.eventually_all.mpr fun g hg ↦ ?_
  by_cases he : f = g
  · exact Eventually.of_forall fun _ _ ↦ he
  exact hu.mono (h.apart f hf g hg he) fun _ _ hn h ↦ (hn h).elim

theorem Naming.fresh (h : Naming S B E W U t A c) (ht : t ∈ S)
    (hu : Ultra V U) {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∀ᶠ l in letters hu, ∀ f ∈ A, ∀ g ∈ A, ∀ i ∈ m, atLetter f t l ≠ atLetter g t i := by
  refine h.listed.1.eventually_all.mpr fun f hf ↦ h.listed.1.eventually_all.mpr fun g hg ↦ ?_
  exact (finite_of_mem_omega hm).eventually_all.mpr fun i hi ↦
    h.moving f hf _ ((h.arrays _ hg).name ht (isOrdinal_omega.isTransitive _ hm hi))

/-- A row passes all the tests based on earlier pools. -/
def Approved (S B E Y Z : ZFSet.{u}) :=
  ∀ W ∈ E, ZFSet.omega ⊆ W → W ⊆ Y → Graded S B E W Z

/-- Every finite template at the earlier stages has a sufficient test. -/
def Closed (V : Set ZFSet.{u}) [TransitiveModel V] (S B r δ : ZFSet.{u})
    (D : Device.{u}) (q : ZFSet.{u}) (J : Size.{u}) (K : Columns.{u}) :=
  ∀ u ∈ templates B r δ, Preserves V S B r D q J K u δ

theorem joint (hδ : δ ∈ aleph1In V) (hc : Closed V S B r δ D q J K)
    (hD : D.Correct q) (hu : Ultra V U) (hp : Positive S B P)
    (hl : ∀ A ∈ U, P fun l ↦ l ∈ A) (hr : Reserve V P J K)
    (hw : W ∈ early B r δ) (hω : ZFSet.omega ⊆ W) (ht : t ∈ S)
    (hg : g ∈ early B r δ) (ho : Large U (row g t))
    (ha : Naming S B (early B r δ) W U t A c)
    (hh : Listing S B (early B r δ) W U t H d)
    (hz : Z ∈ B) (hgrade : Graded S B (early B r δ) W Z) (n : ℕ) :
    P (fun l ↦ row g t l ∧ (∀ f ∈ A, atLetter f t l ∈ Z ↔ f ∈ c) ∧
      ∀ z ∈ H, |value (series (unpack z).2 (ZFSet.pair t l)) (signs Z (unpack z).1 t)| <
        threshold n) := by
  refine (hr.positive _).mpr fun m hm ↦ ?_
  let a := m ∩ δ
  let b := m \ δ
  let k := {x | x ∈ b}.ncard
  have hma : Small δ a := ⟨(mem_pool.mp hm).1.subset fun _ h ↦ (ZFSet.mem_inter.mp h).1,
    fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  have hmb : Small (aleph1In V) b :=
    (mem_pool.mp hm).subset (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)
  have hmh (x) (hx : x ∈ b) : δ ⊆ x :=
    ((isOrdinal_aleph1In.mem (hmb.2 hx)).mem_or_subset (isOrdinal_aleph1In.mem hδ)).resolve_left
      (ZFSet.mem_sdiff.mp hx).2
  have hme : m = a ∪ b := by
    ext x
    simp only [a, b, ZFSet.mem_union, ZFSet.mem_inter, ZFSet.mem_sdiff]
    tauto
  have he := hc _ (mem_templates.mpr ⟨⟨⟨hw, hg⟩, ha.listed, ha.yes⟩, ⟨hh.written, hma⟩,
    zfNat_mem_omega d, zfNat_mem_omega n, zfNat_mem_omega k⟩)
  unfold Preserves Suitable Allowed Check.Screen Check.Works Earlier scope older atoms fields
    low bound tolerance Check.quota yes key at he
  simp only [unpack_pair] at he
  have hs := he ⟨hω, fun _ hf ↦ mem_arrays.mpr (ha.arrays _ hf),
    fun _ hz ↦ basis_iff.mpr (hh.basis _ hz)⟩ _ ht ha.allowed
  have hm' : Small (aleph1In V) a :=
    (mem_pool.mp hm).subset (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
  have hd : ∀ᶠ l in letters hu, ∀ z ∈ H, D.bounded q (unpack z).2 t l (zfNat d) :=
    hh.written.1.eventually_all.mpr fun z hz ↦ hu.mono (hh.bounded z hz)
      fun _ _ h ↦ (hD.bounded ..).mpr h
  have hf (m : ℕ) : ∀ᶠ l in letters hu, ∀ z ∈ H, D.faint q (unpack z).2 t l (zfNat m) :=
    hh.written.1.eventually_all.mpr fun z hz ↦ hu.mono (hh.faint z hz m)
      fun _ _ h ↦ (hD.faint ..).mpr h
  refine hr.mono (hs ?_ Z hz hgrade b (mem_pool.mpr hmb) ((bound_iff hmb).mpr le_rfl) hmh) ?_
  · intro i hi
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hi
    have ho' : ∀ᶠ l in letters hu, l ∈ ZFSet.omega ∧ row g t l ∧ K a l :=
      (natural hu).and (Eventually.and ho (hr.eventual hp hu hl hm'))
    obtain ⟨L, hL, he⟩ := ho'.and ((ha.distinct hu).and
      (hd.and ((ha.fresh ht hu hi).and (hf m))))
    exact hr.mono (hr.basic (hl L hL)) fun _ _ h ↦ he _ h
  rintro l _ ⟨⟨_, hg, hk⟩, hA, hH, hK⟩
  exact ⟨⟨hg, hA, fun _ h ↦ (hD.pass ..).mp (hH _ h)⟩, hme.symm ▸
    (hr.union a b l).mpr ⟨hk, hK⟩⟩

theorem Feasible.positive (a : Domain S) (hs : Stored V S B) (k : Ops S B (early B r δ))
    (hδ : δ ∈ aleph1In V) (hc : Closed V S B r δ D q J K) (hD : D.Correct q)
    (hu : Ultra V U) (hp : Positive S B P) (hl : ∀ A ∈ U, P fun l ↦ l ∈ A)
    (hr : Reserve V P J K) (hz : Z ∈ B) (hgrade : Approved S B (early B r δ) Y Z)
    (hσ : Compatible U σ) (h : Feasible S B (early B r δ) Y U Z σ R) : P R := by
  obtain ⟨W, hw, hω, hy, h⟩ := h
  obtain ⟨T, ho, ht, A, ha, hsep, hm, H, hf, d, n, hb, h⟩ := h.reduce a hs k hu hσ
  have hn := Tracked.all a ha (p := Names S B (early B r δ)) fun F hF ↦ (hm _ hF).code
  have hh := Tracked.all a hf (p := Reads S B (early B r δ) W) fun G hG ↦ (hb _ hG).code
  obtain ⟨t, ht', ⟨g, hg, he⟩, hn, hh⟩ := (ho.and a (hn.and a hh)).point
  obtain ⟨A', c, ha', ha''⟩ := record_names hu hσ ha hsep hm hn
  obtain ⟨H', hh', hh''⟩ := record_fields hu hf hb hh
  have ho' : Large U (row g t) := hu.mono ht fun _ hl h ↦ (he _ hl).mpr h
  exact hp.mono (joint hδ hc hD hu hp hl hr hw hω ht' hg ho' ha' hh' hz
    (hgrade _ hw hω hy) n) fun _ hl hx ↦ h _ hl ((he _ hl).mp hx.1)
      (ha'' _ _ hl hx.2.1) (hh'' _ _ _ hl hx.2.2)

end Diagram

end TopologyByExample.Forcing.CaptureSmall
