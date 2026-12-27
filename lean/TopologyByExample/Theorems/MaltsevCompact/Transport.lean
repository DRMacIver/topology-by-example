/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Connected.Clopen

/-!
# Lifting small translations on compact covers

Lift all sufficiently small translations simultaneously, choosing the
unique output close to the input. The maps are open by deck transitivity.
This argument needs no local path connectedness of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

variable {W G : Type} [TopologicalSpace W] [TopologicalSpace G]

/-- A compact cover with transitive deck transformations and a neighbourhood
of the diagonal whose sections separate the sheets. -/
structure RegularCover (q : W → G) : Prop where
  cont : Continuous q
  surj : Surjective q
  move : ∀ x y, q x = q y → ∃ f : W → W, Continuous f ∧ f x = y ∧ ∀ w, q (f w) = q w
  apart : ∃ A : Set (W × W), IsOpen A ∧ (∀ x, (x, x) ∈ A) ∧
    ∀ x y z, (x, y) ∈ A → (x, z) ∈ A → q y = q z → y = z

namespace RegularCover

variable {q : W → G} (h : RegularCover q)
include h

theorem openMap [CompactSpace W] [T2Space G] : IsOpenMap q := by
  have hq : IsQuotientMap q := .of_surjective_continuous h.surj h.cont
  intro U hu
  rw [← hq.isOpen_preimage]
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨y, hy, he⟩ := hx
  obtain ⟨f, hf, e, hqf⟩ := h.move x y he.symm
  have hx : x ∈ f ⁻¹' U := show f x ∈ U from e.symm ▸ hy
  exact mem_of_superset ((hu.preimage hf).mem_nhds hx)
    (fun z hz ↦ ⟨f z, hz, hqf z⟩)

theorem unique [PreconnectedSpace W] [T2Space W]
    {f g : W → W} (hf : Continuous f) (hg : Continuous g)
    (he : ∀ x, q (f x) = q (g x)) {a : W} (ha : f a = g a) : f = g := by
  obtain ⟨A, ho, hd, hu⟩ := h.apart
  have eq : {x | f x = g x} = (fun x ↦ (f x, g x)) ⁻¹' A := by
    ext x
    exact ⟨fun hx ↦ by
      change f x = g x at hx
      change (f x, g x) ∈ A
      rw [hx]
      exact hd _, fun hx ↦ hu _ _ _ (hd _) hx (he x)⟩
  have hs : IsClopen {x | f x = g x} :=
    ⟨isClosed_eq hf hg, by rw [eq]; exact ho.preimage (hf.prodMk hg)⟩
  exact funext fun x ↦ show x ∈ {x | f x = g x} from
    hs.eq_univ ⟨a, ha⟩ ▸ mem_univ x

variable [Group G] [IsTopologicalGroup G] [CompactSpace W] [T2Space G]

/-- Simultaneous transport along all sufficiently small translations. -/
theorem small_lifts :
    ∃ (V : Set G) (T : G → W → W), IsOpen V ∧ (1 : G) ∈ V ∧
      (∀ g ∈ V, ∀ w, q (T g w) = g * q w ∧ ContinuousAt (uncurry T) (g, w)) ∧
      ∀ w, T 1 w = w := by
  obtain ⟨A, ho, hd, hu⟩ := h.apart
  let p := Prod.map (id : W → W) q
  have hp : IsOpenMap p := (show IsOpenMap (id : W → W) from fun _ h ↦ by simpa).prodMap h.openMap
  let f : G × W → W × G := fun z ↦ (z.2, z.1 * q z.2)
  have hf : Continuous f := continuous_snd.prodMk (continuous_fst.mul (h.cont.comp continuous_snd))
  have ha : ({1} : Set G) ×ˢ univ ⊆ f ⁻¹' (p '' A) := by
    rintro ⟨g, w⟩ ⟨hg, -⟩
    obtain rfl : g = 1 := hg
    exact ⟨(w, w), hd w, Prod.ext rfl (one_mul (q w)).symm⟩
  obtain ⟨V, _, hv, -, h₁, hw, hsub⟩ := generalized_tube_lemma
    isCompact_singleton isCompact_univ ((hp A ho).preimage hf) ha
  have ex (g : G) (w : W) : ∃ y, g ∈ V → (w, y) ∈ A ∧ q y = g * q w := by
    by_cases hg : g ∈ V
    · obtain ⟨⟨x, y⟩, hxy, he⟩ := hsub (show (g, w) ∈ V ×ˢ _ from ⟨hg, hw (mem_univ _)⟩)
      obtain rfl : x = w := congrArg Prod.fst he
      exact ⟨y, fun _ ↦ ⟨hxy, congrArg Prod.snd he⟩⟩
    · exact ⟨w, fun h ↦ (hg h).elim⟩
  choose T ht using ex
  have h1 := singleton_subset_iff.mp h₁
  refine ⟨V, T, hv, h1, fun g hg w ↦ ⟨(ht g w hg).2, ?_⟩, fun w ↦ ?_⟩
  · refine tendsto_nhds.mpr fun U ho' hu' ↦ ?_
    let B := A ∩ Prod.snd ⁻¹' U
    have hb : IsOpen B := ho.inter (ho'.preimage continuous_snd)
    have hmem : (g, w) ∈ f ⁻¹' (p '' B) :=
      ⟨(w, T g w), ⟨(ht g w hg).1, hu'⟩, Prod.ext rfl (ht g w hg).2⟩
    filter_upwards [((hp B hb).preimage hf).mem_nhds hmem,
      (hv.preimage continuous_fst).mem_nhds (show (g, w) ∈ Prod.fst ⁻¹' V from hg)]
      with z hz hvz
    obtain ⟨⟨x, y⟩, hxy, he⟩ := hz
    obtain rfl : x = z.2 := congrArg Prod.fst he
    have eq := hu _ _ _ (ht z.1 z.2 hvz).1 hxy.1
      ((ht z.1 z.2 hvz).2.trans (congrArg Prod.snd he).symm)
    change T z.1 z.2 ∈ U
    exact eq.symm ▸ (show y ∈ U from hxy.2)
  · exact hu _ _ _ (ht 1 w h1).1 (hd w) ((ht 1 w h1).2.trans (one_mul _))

end RegularCover

namespace RegularCover

variable [Group G] [IsTopologicalGroup G] [CompactSpace W] [T2Space G]
  {q : W → G} (h : RegularCover q)
include h

/-- Lift a translation to take a prescribed value at a prescribed input. -/
theorem lift [PreconnectedSpace G] (x y : W) (g : G) (e : q y = g * q x) :
    ∃ f : W → W, Continuous f ∧ f x = y ∧ ∀ w, q (f w) = g * q w := by
  obtain ⟨V, T, hv, h1, ht, -⟩ := h.small_lifts
  let A := {a : G | ∃ f : W → W, Continuous f ∧ ∀ w, q (f w) = a * q w}
  have step (a b : G) (ha : a ∈ A) (hb : b * a⁻¹ ∈ V) : b ∈ A := by
    obtain ⟨f, hf, he⟩ := ha
    have hc : Continuous (T (b * a⁻¹)) := continuous_iff_continuousAt.mpr fun w ↦
      (ht _ hb w).2.comp (f := fun z ↦ (b * a⁻¹, z)) (x := w)
        (continuous_const.prodMk continuous_id).continuousAt
    refine ⟨_, hc.comp hf, fun w ↦ ?_⟩
    rw [comp_apply, (ht _ hb _).1, he, ← mul_assoc, inv_mul_cancel_right]
  have hA : IsClopen A := by
    constructor
    · apply isOpen_compl_iff.mp
      refine isOpen_iff_mem_nhds.mpr fun b hb ↦ ?_
      have ho := hv.preimage (show Continuous (fun a ↦ b * a⁻¹) from
        continuous_const.mul continuous_inv)
      exact mem_of_superset (ho.mem_nhds (show b * b⁻¹ ∈ V from by rwa [mul_inv_cancel]))
        (fun a ha ha' ↦ hb (step a b ha' ha))
    · refine isOpen_iff_mem_nhds.mpr fun a ha ↦ ?_
      have ho := hv.preimage (show Continuous (fun b ↦ b * a⁻¹) from
        continuous_id.mul continuous_const)
      exact mem_of_superset (ho.mem_nhds (show a * a⁻¹ ∈ V from by rwa [mul_inv_cancel]))
        (fun b hb ↦ step a b ha hb)
  have hne : A.Nonempty := ⟨1, id, continuous_id, fun _ ↦ (one_mul _).symm⟩
  obtain ⟨f, hf, hq⟩ : g ∈ A := hA.eq_univ hne ▸ mem_univ g
  obtain ⟨k, hk, he, hq'⟩ := h.move (f x) y ((hq x).trans e.symm)
  exact ⟨k ∘ f, hk.comp hf, he, fun w ↦ (hq' _).trans (hq w)⟩

/-- A family of lifts of translations normalized at the identity varies continuously. -/
theorem joint [PreconnectedSpace W] [T2Space W] {o : W} (ho : q o = 1)
    {M : W → W → W} (hc : ∀ x, Continuous (M x)) (hu : ∀ x, M x o = x)
    (he : ∀ x y, q (M x y) = q x * q y) : Continuous (uncurry M) := by
  obtain ⟨V, T, hv, h1, ht, ht1⟩ := h.small_lifts
  obtain ⟨A, ha, hd, hap⟩ := h.apart
  refine continuous_iff_continuousAt.mpr ?_
  rintro ⟨x, y⟩
  let d := fun w ↦ q w * (q x)⁻¹
  have cd : Continuous d := h.cont.mul continuous_const
  have dx : d x = 1 := mul_inv_cancel _
  have vx : d x ∈ V := dx ▸ h1
  have c (z : W) : ContinuousAt (uncurry T) (d x, z) := (ht _ vx z).2
  have ce : ContinuousAt (fun w ↦ T (d w) x) x :=
    (c x).comp (f := fun w ↦ (d w, x)) (cd.prodMk continuous_const).continuousAt
  have ev : ∀ᶠ w in 𝓝 x, M w = T (d w) ∘ M x := by
    have ax : (x, T (d x) x) ∈ A := by rw [dx, ht1]; exact hd _
    filter_upwards [(hv.preimage cd).mem_nhds vx,
      (ha.preimage (continuous_const.prodMk continuous_id)).mem_nhds (hd x),
      (continuousAt_const.prodMk_nhds ce) (ha.mem_nhds ax)] with w hw hw' hw''
    have cq (z : W) : q (T (d w) (M x z)) = q w * q z := by
      rw [(ht _ hw _).1, he]
      unfold d
      rw [← mul_assoc, inv_mul_cancel_right]
    have ct : Continuous (T (d w)) := continuous_iff_continuousAt.mpr fun z ↦
      (ht _ hw z).2.comp (f := fun v ↦ (d w, v)) (x := z)
        (continuous_const.prodMk continuous_id).continuousAt
    refine h.unique (hc _) (ct.comp (hc x)) (fun z ↦ (he w z).trans (cq z).symm) (a := o) ?_
    rw [comp_apply, hu, hu]
    apply hap x _ _ hw' hw''
    simpa only [ho, mul_one, hu, id_eq] using (cq o).symm
  have cp : ContinuousAt (fun p : W × W ↦ T (d p.1) (M x p.2)) (x, y) :=
    (c (M x y)).comp (x := (x, y)) (f := fun p : W × W ↦ (d p.1, M x p.2))
      ((cd.comp continuous_fst).prodMk ((hc x).comp continuous_snd)).continuousAt
  apply cp.congr
  filter_upwards [continuous_fst.continuousAt (x := (x, y)) ev] with p hp
  exact (congrFun hp p.2).symm

end RegularCover

end TopologyByExample.MaltsevCompact
