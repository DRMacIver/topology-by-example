/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Spaces.BingPart02

/-!
# Separating functions and countable dense subspaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

private theorem submetrizable_of_map {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [MetrizableSpace Y] {f : X → Y} (hf : Continuous f) (hi : Function.Injective f) :
    SubmetrizableSpace X := by
  refine ⟨_, continuous_iff_le_induced.mp hf, ?_⟩
  let : TopologicalSpace X := induced f inferInstance
  exact (IsEmbedding.induced hi).metrizableSpace

namespace KatetovSubspace

/-- The ultrafilter limit of the rational enumeration separates the chosen points. -/
theorem submetrizable : SubmetrizableSpace (KatetovSubspace (hyperfilter ℕ)) := by
  let v := hyperfilter ℕ
  have choice (x : KatetovSubspace v) : ∃ r : ℝ,
      (∃ k, x.val = pure k ∧ r = rat k) ∨ (Irrational r ∧ x.val = point v r) := by
    rcases x.property with ⟨k, hk⟩ | ⟨r, hr, he⟩
    · exact ⟨_, Or.inl ⟨k, hk.symm, rfl⟩⟩
    · exact ⟨r, Or.inr ⟨hr, he.symm⟩⟩
  choose f hf using choice
  have tend (x : KatetovSubspace v) : Tendsto (fun k ↦ (rat k : ℝ)) x.val (𝓝 (f x)) := by
    rcases hf x with ⟨k, hk, he⟩ | ⟨_, he⟩
    · rw [hk, he]
      exact tendsto_pure_nhds _ _
    · rw [he]
      exact fun _ h ↦ setOf_mem_point hyperfilter_le_cofinite h
  apply submetrizable_of_map (f := f)
  · refine continuous_iff_continuousAt.mpr fun x s hs ↦ ?_
    obtain ⟨u, hu, huc, hus⟩ := exists_mem_nhds_isClosed_subset hs
    change f ⁻¹' s ∈ 𝓝 x
    filter_upwards [mem_map.mp (continuous_subtypeVal.continuousAt
      ((ultrafilter_isOpen_basic {k | (rat k : ℝ) ∈ u}).mem_nhds (tend x hu)))] with y hy
    exact hus (huc.mem_of_tendsto (tend y) hy)
  · intro x y h
    apply Subtype.ext
    rcases hf x with ⟨k, hk, ek⟩ | ⟨hx, ex⟩ <;> rcases hf y with ⟨l, hl, el⟩ | ⟨hy, ey⟩
    · have e : k = l := rat.injective (Rat.cast_injective (ek.symm.trans (h.trans el)))
      rw [hk, hl, e]
    · exact (hy.ne_rat _ (h.symm.trans ek)).elim
    · exact (hx.ne_rat _ (h.trans el)).elim
    · rw [ex, ey, h]

end KatetovSubspace

namespace DeletedRadius

/-- In each ordinary basic open set sample points coinitial in horizontal coordinate. -/
theorem hereditarilySeparable : HereditarilySeparableSpace DeletedRadius := by
  refine ⟨fun s ↦ ?_⟩
  let g (p : s) := toPlane p.val
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis (ℝ × ℝ)
  have pick (u : Set (ℝ × ℝ)) : ∃ t : Set s, t.Countable ∧
      ∀ x : s, g x ∈ u → ∃ y ∈ t, g y ∈ u ∧ (g y).1 ≤ (g x).1 := by
    let R := (fun x ↦ (g x).1) '' (g ⁻¹' u)
    obtain ⟨A, ha, hA⟩ := RightOrderTopologies.countableCoinitial_of_embeds
      (X := R) ⟨Subtype.val, fun _ _ h ↦ h⟩
    have rep (r : R) : ∃ y : s, g y ∈ u ∧ (g y).1 = r := r.property
    choose y hy hey using rep
    refine ⟨y '' A, ha.image y, fun x hx ↦ ?_⟩
    obtain ⟨r, hr, hle⟩ := hA ⟨_, x, hx, rfl⟩
    exact ⟨y r, mem_image_of_mem _ hr, hy r, (hey r).le.trans hle⟩
  choose t ht h using pick
  refine ⟨⋃ u ∈ B, t u, hc.biUnion (fun u _ ↦ ht u), fun x ↦ ?_⟩
  rw [mem_closure_iff]
  intro U hU hx
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨r, hr, hsub⟩ := hv x.val hx
  obtain ⟨u, hu, hxu, hud⟩ := hb.exists_subset_of_mem_open
    (DeletedDiscPlane.mem_disc_self (g x) hr) (DeletedDiscPlane.isOpen_disc _ _)
  obtain ⟨y, hy, hyu, hle⟩ := h u x hxu
  refine ⟨y, hsub ⟨g y, ⟨hud hyu, fun hh ↦ ?_⟩, rfl⟩, mem_biUnion hu hy⟩
  exact (sub_nonpos.mpr hle).not_gt hh.2

end DeletedRadius

namespace BingExampleG

private theorem miss_cut {x : Michael} (hx : x.val.support.Finite) :
    ∃ q : ℚ, Iio (q : ℝ) ∉ x.val.support ∧ Ici (q : ℝ) ∉ x.val.support := by
  have h₁ := hx.preimage (f := fun q : ℚ ↦ Iio (q : ℝ))
    (fun _ _ _ _ h ↦ Rat.cast_injective (Iio_injective h))
  have h₂ := hx.preimage (f := fun q : ℚ ↦ Ici (q : ℝ))
    (fun _ _ _ _ h ↦ Rat.cast_injective (Ici_injective h))
  obtain ⟨q, hq⟩ := (h₁.union h₂).exists_notMem
  exact ⟨q, not_or.mp hq⟩

/-- Each rational cut either separates principal points or records an isolated
point that rejects both sides. -/
theorem michael_submetrizable : SubmetrizableSpace Michael := by
  classical
  let code (x : Michael) (q : ℚ) : Bool ⊕ Michael :=
    if Iio (q : ℝ) ∈ x.val.support then Sum.inl true
    else if Ici (q : ℝ) ∈ x.val.support then Sum.inl false else Sum.inr x
  let f (x : Michael) (q : ℚ) := WithTopology.toTopology ⊥ (code x q)
  apply submetrizable_of_map (f := f)
  · refine continuous_pi fun q ↦ continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases hp : x.val ∈ range point
    · have hm : cyl x.val {Iio (q : ℝ), Ici (q : ℝ)} ∈ 𝓝 x.val :=
        (isClopen_cyl _ _).2.mem_nhds (mem_cyl_self _ _)
      apply (continuousAt_const (y := f x q)).congr_of_eventuallyEq
      filter_upwards [mem_map.mp (continuous_subtypeVal.continuousAt hm)] with y hy
      have h₁ := hy (Iio (q : ℝ)) (by simp)
      have h₂ := hy (Ici (q : ℝ)) (by simp)
      have h₃ : Iio (q : ℝ) ∈ x.val.support ∨ Ici (q : ℝ) ∈ x.val.support := by
        obtain ⟨r, hr⟩ := hp
        rw [← hr]
        exact lt_or_ge r _
      rcases h₃ with h | h
      · simp [f, code, h, h₁.mpr h]
      · simp [f, code, h, h₁, h₂.mpr h]
    · have hm := (isOpen_singleton_of_not_principal hp).mem_nhds (mem_singleton x.val)
      apply (continuousAt_const (y := f x q)).congr_of_eventuallyEq
      filter_upwards [mem_map.mp (continuous_subtypeVal.continuousAt hm)] with y hy
      rw [show y = x from Subtype.ext hy]
  · have separate {x y : Michael} (h : f x = f y) (hx : x.val.support.Finite) : x = y := by
      obtain ⟨q, h₁, h₂⟩ := miss_cut hx
      have he : code x q = code y q := congrArg WithTopology.ofTopology (congrFun h q)
      simp only [code, ite_eq_right h₁, ite_eq_right h₂] at he
      split_ifs at he
      simp_all only [Sum.inr.injEq]
    intro x y h
    rcases x.property with ⟨a, ha⟩ | hx
    · rcases y.property with ⟨b, hb⟩ | hy
      · have cuts (q : ℚ) : a < q ↔ b < q := by
          have he : code x q = code y q := congrArg WithTopology.ofTopology (congrFun h q)
          simp only [code, ← ha, ← hb, point, mem_ofPred_eq, mem_Iio, mem_Ici] at he
          split_ifs at he <;> simp_all only [reduceCtorEq, Sum.inl.injEq]
        have eq : a = b := by
          rcases lt_trichotomy a b with h | h | h
          · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
            exact (hq'.not_gt ((cuts q).mp hq)).elim
          · exact h
          · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
            exact (hq'.not_gt ((cuts q).mpr hq)).elim
        exact Subtype.ext (ha.symm.trans ((congrArg point eq).trans hb))
      · exact (separate h.symm hy).symm
    · exact separate h hx

end BingExampleG

end TopologyByExample
