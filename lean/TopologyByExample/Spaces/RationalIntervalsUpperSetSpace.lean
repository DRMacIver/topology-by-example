/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# A homogeneous non-T₁ space with a compact-open topological homeomorphism group

Take the nonempty bounded open intervals with rational endpoints, ordered by inclusion
and given the upper-set topology. Positive affine transformations act transitively.
If an automorphism enlarges an interval and both intervals immediately adjacent to it
in a chosen three-interval partition, it fixes the middle interval. Indeed, no image of
a neighboring interval can overlap the image of the middle interval. Thus point stabilizers
are open in the compact-open topology. Each compact family of intervals has a finite
coinitial subset, so pointwise agreement on finite sets also controls every compact-open
neighborhood. Composition and inversion are consequently continuous.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/
@[expose] public section

open Topology TopologicalSpace Set Filter Function

namespace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace

/-- Nonempty bounded open rational intervals with the upper-set topology under inclusion. -/
public structure Interval where
  /-- Left endpoint of the open rational interval. -/
  l : ℚ
  /-- Right endpoint of the open rational interval. -/
  r : ℚ
  /-- Proof that the interval is nonempty. -/
  lt : l < r

/-- Extensionality for open rational intervals by endpoints. -/
public theorem endpoints {x y : Interval} (hl : x.l = y.l) (hr : x.r = y.r) : x = y := by
  cases x
  cases y
  simp_all

public instance : PartialOrder Interval where
  le x y := y.l ≤ x.l ∧ x.r ≤ y.r
  le_refl _ := ⟨le_rfl, le_rfl⟩
  le_trans _ _ _ h k := ⟨k.1.trans h.1, h.2.trans k.2⟩
  le_antisymm _ _ h k := endpoints (le_antisymm k.1 h.1) (le_antisymm h.2 k.2)

public instance : TopologicalSpace Interval := Topology.upperSet Interval
public instance : Topology.IsUpperSet Interval := ⟨rfl⟩

private theorem isOpen_up (x : Interval) : IsOpen (Ici x) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (_root_.IsUpperSet.Ici x)

private theorem mono_of_homeo (f : Interval ≃ₜ Interval) : Monotone f := fun _ _ h =>
  Topology.IsUpperSet.specializes_iff_le.mp
    ((Topology.IsUpperSet.specializes_iff_le.mpr h).map f.continuous)

private theorem cont_of_mono {f : Interval → Interval} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ hu => Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage hf)

/-- The rational open intervals upper-set space is homogeneous. -/
public theorem homogeneous : TopologyByExample.HomogeneousSpace Interval := by
  refine ⟨fun x y => ?_⟩
  let s := (y.r - y.l) / (x.r - x.l)
  have hs : 0 < s := div_pos (sub_pos.mpr y.lt) (sub_pos.mpr x.lt)
  let f (z : Interval) : Interval :=
    ⟨s * (z.l - x.l) + y.l, s * (z.r - x.l) + y.l, by linarith [mul_pos hs (sub_pos.mpr z.lt)]⟩
  let g (z : Interval) : Interval :=
    ⟨(z.l - y.l) / s + x.l, (z.r - y.l) / s + x.l, by gcongr; exact z.lt⟩
  have hf : Monotone f := fun a b h =>
    ⟨by dsimp [f]; gcongr; exact h.1, by dsimp [f]; gcongr; exact h.2⟩
  have hg : Monotone g := fun a b h =>
    ⟨by dsimp [g]; gcongr; exact h.1, by dsimp [g]; gcongr; exact h.2⟩
  let e : Interval ≃ₜ Interval := {
    toFun := f
    invFun := g
    left_inv := fun z => by apply endpoints <;> dsimp [g, f] <;> field_simp <;> ring
    right_inv := fun z => by apply endpoints <;> dsimp [g, f] <;> field_simp <;> ring
    continuous_toFun := cont_of_mono hf
    continuous_invFun := cont_of_mono hg }
  refine ⟨e, endpoints (by simp [e, f]) ?_⟩
  change s * (x.r - x.l) + y.l = y.r
  rw [show s * (x.r - x.l) = y.r - y.l from div_mul_cancel₀ _ (sub_ne_zero.mpr x.lt.ne')]
  ring

/-- The rational open intervals upper-set space is not `T₁`. -/
public theorem nonT1 : ¬ T1Space Interval := by
  intro h
  let x : Interval := ⟨0, 1, by norm_num⟩
  let y : Interval := ⟨0, 2, by norm_num⟩
  have hxy : x ≤ y := ⟨le_rfl, by norm_num [x, y]⟩
  have he := specializes_iff_eq.mp (Topology.IsUpperSet.specializes_iff_le.mpr hxy)
  have hr := congrArg Interval.r he
  norm_num [x, y] at hr

private def leftOf (x : Interval) : Interval := ⟨x.l - 1, x.l, by linarith⟩
private def rightOf (x : Interval) : Interval := ⟨x.r, x.r + 1, by linarith⟩

private theorem no_overlap (f : Interval ≃ₜ Interval) {a b : Interval} (hab : a.r ≤ b.l)
    (h₁ : (f a).l < (f b).r) (h₂ : (f b).l < (f a).r) : False := by
  let z : Interval := ⟨max (f a).l (f b).l, min (f a).r (f b).r,
    max_lt (lt_min (f a).lt h₁) (lt_min h₂ (f b).lt)⟩
  have hz₁ : z ≤ f a := ⟨le_max_left .., min_le_left ..⟩
  have hz₂ : z ≤ f b := ⟨le_max_right .., min_le_right ..⟩
  have ha : f.symm z ≤ a := by simpa using mono_of_homeo f.symm hz₁
  have hb : f.symm z ≤ b := by simpa using mono_of_homeo f.symm hz₂
  exact (f.symm z).lt.not_ge (ha.2.trans (hab.trans hb.1))

private theorem pinned (f : Interval ≃ₜ Interval) (x : Interval)
    (h : x ≤ f x) (hl : leftOf x ≤ f (leftOf x)) (hr : rightOf x ≤ f (rightOf x)) : f x = x := by
  apply endpoints
  · apply le_antisymm h.1
    by_contra! hn
    apply no_overlap f (a := leftOf x) (b := x) le_rfl
    · exact hl.1.trans_lt ((leftOf x).lt.trans (x.lt.trans_le h.2))
    · exact hn.trans_le hl.2
  · apply le_antisymm _ h.2
    by_contra! hn
    apply no_overlap f (a := x) (b := rightOf x) le_rfl
    · exact h.1.trans_lt (x.lt.trans ((rightOf x).lt.trans_le hr.2))
    · exact hr.1.trans_lt hn

private abbrev H := Interval ≃ₜ Interval

section
private instance : TopologicalSpace H := compactOpenHomeoTopology Interval

private theorem enlarges (h : H) (x : Interval) : ∀ᶠ k : H in 𝓝 h, h x ≤ k x := by
  have hev : Continuous (fun k : H => k x) :=
    (continuous_eval_const (F := C(Interval, Interval)) x).comp
      (show Continuous (Homeomorph.toContinuousMap : H → C(Interval, Interval)) from
        continuous_induced_dom)
  exact (hev.continuousAt.tendsto ((isOpen_up _).mem_nhds (Set.mem_Ici.mpr (le_refl (h x)))))

private theorem agrees (h : H) (x : Interval) : ∀ᶠ k : H in 𝓝 h, k x = h x := by
  filter_upwards [enlarges h x, enlarges h (leftOf x), enlarges h (rightOf x)] with k hx hl hr
  have pull (z : Interval) (hz : h z ≤ k z) : z ≤ (k.trans h.symm) z := by
    simpa using mono_of_homeo h.symm hz
  exact h.symm_apply_eq.mp (pinned (k.trans h.symm) x (pull _ hx) (pull _ hl) (pull _ hr))

private theorem cont_of_agrees {Y : Type} [TopologicalSpace Y] {f : Y → H}
    (hf : ∀ y x, ∀ᶠ z in 𝓝 y, f z x = f y x) : Continuous f := by
  rw [continuous_induced_rng, continuous_iff_continuousAt]
  intro y
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hU hKU
  obtain ⟨t, htK, hfin, hcover⟩ := hK.elim_finite_subcover_image (b := K) (c := Ici)
    (fun a _ => isOpen_up a) (fun a ha => mem_iUnion₂.mpr ⟨a, ha, Set.mem_Ici.mpr (le_refl a)⟩)
  filter_upwards [(eventually_all_finite hfin).mpr (fun x _ => hf y x)] with z hz
  intro k hk
  obtain ⟨i, hi, hik⟩ := mem_iUnion₂.mp (hcover hk)
  have hm : f z i ∈ U := hz i hi ▸ hKU (htK hi)
  exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU) (mono_of_homeo (f z) hik) hm

/-- The homeomorphism group of `Interval` is topological in the compact-open topology. -/
public theorem compact_open : CompactOpenHomeoGroup Interval := by
  constructor
  · apply cont_of_agrees
    rintro ⟨h, k⟩ x
    filter_upwards [(continuous_fst.continuousAt (x := (h, k))).tendsto (agrees h x),
      (continuous_snd.continuousAt (x := (h, k))).tendsto (agrees k (h x))]
      with p hp hq
    change p.2 (p.1 x) = k (h x)
    rw [show p.1 x = h x from hp, show p.2 (h x) = k (h x) from hq]
  · apply cont_of_agrees
    intro h x
    filter_upwards [agrees h (h.symm x)] with k hk
    exact k.symm_apply_eq.mpr (by simpa using hk.symm)

end

/-- The rational open intervals upper-set space is `T₀`. -/
public theorem t0Space : T0Space Interval :=
  (t0Space_iff_inseparable _).2 fun _ _ hab ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.symm.specializes)
      (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)

end TopologyByExample.Spaces.RationalIntervalsUpperSetSpace
