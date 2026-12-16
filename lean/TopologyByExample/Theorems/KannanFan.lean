/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableMapsPairs
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# An extra limit at the positive end of the Kannan–Rajagopalan–Hart space

Partition the nonnegative roots into sequences converging to an extra point.
The projection identifying the two limits gives a way to count all continuous
self-maps even though the new point fails the fourth α-property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.KannanFan

open Kannan.Space

/-- Add a second limit for each sequence of roots. -/
inductive Space
  | old (x : Kannan.Space)
  | tip

open Space

instance : Countable Space := by
  let f : Space → Option Kannan.Space
    | old x => some x
    | tip => none
  exact Function.Injective.countable (f := f) (by
    intro a b h
    cases a <;> cases b <;> simp_all [f])

instance : Nontrivial Space := ⟨old top, tip, by simp⟩

/-- The nth sequence of roots. -/
def ray (n k : ℕ) : Space := old (pt (Nat.pair n k) [])

private theorem ray_inj (n m i j : ℕ) (h : ray n i = ray m j) : n = m ∧ i = j := by
  simpa [ray, Nat.pair_eq_pair] using h

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (tip ∈ U → ∀ n, ∀ᶠ k in atTop, ray n k ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hu hv :=
    ⟨hu.1.inter hv.1, fun h n ↦ (hu.2 h.1 n).and (hv.2 h.2 n)⟩
  isOpen_sUnion U hu := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (hu V hv).1
    intro h n
    obtain ⟨V, hv, ht⟩ := mem_sUnion.mp h
    exact ((hu V hv).2 ht n).mono fun _ hm ↦ mem_sUnion.mpr ⟨_, hv, hm⟩

/-- The topology prescribes one tail on each ray at the new point. -/
theorem open_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (old ⁻¹' U) ∧ (tip ∈ U → ∀ n, ∀ᶠ k in atTop, ray n k ∈ U) := Iff.rfl

private theorem continuous_old : Continuous old :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

private theorem ray_tip (n : ℕ) : Tendsto (ray n) atTop (𝓝 tip) :=
  tendsto_nhds.mpr fun _ ho ht ↦ (open_iff.mp ho).2 ht n

private theorem ray_top (n : ℕ) : Tendsto (ray n) atTop (𝓝 (old top)) := by
  apply tendsto_nhds.mpr
  intro U hu ht
  have h : Tendsto (fun k ↦ (Nat.pair n k : ℤ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp (tendsto_atTop_mono (Nat.right_le_pair n) tendsto_id)
  exact (h.eventually ((Kannan.open_iff.mp (open_iff.mp hu).1).upper ht)).mono fun _ hk ↦ hk []

instance : T1Space Space := by
  constructor
  intro p
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  cases p with
  | tip => exact ⟨by rw [show old ⁻¹' {tip}ᶜ = univ by ext x; simp]; exact isOpen_univ, by simp⟩
  | old x =>
    constructor
    · rw [show old ⁻¹' {old x}ᶜ = {x}ᶜ by ext z; simp]
      exact isOpen_compl_singleton
    intro _ n
    have hf : ((ray n) ⁻¹' {old x}).Finite :=
      (finite_singleton _).preimage (fun _ _ _ _ e ↦ (ray_inj _ _ _ _ e).2)
    have h := hf.compl_mem_cofinite
    rw [Nat.cofinite_eq_atTop] at h
    exact h

/-- Collapse the additional limit onto the old positive end. -/
def project : Space → Kannan.Space
  | old x => x
  | tip => top

private theorem continuous_project : Continuous project := by
  apply continuous_def.mpr
  intro U hu
  refine open_iff.mpr ⟨hu, fun ht n ↦ ?_⟩
  have ho : IsOpen (old '' U) := by
    refine open_iff.mpr ⟨?_, by simp⟩
    rw [preimage_image_eq _ (show Function.Injective old from fun _ _ h ↦ old.inj h)]
    exact hu
  filter_upwards [(ray_top n) (ho.mem_nhds (mem_image_of_mem old
    (show top ∈ U from ht)))] with k hk
  obtain ⟨y, hy, e⟩ := hk
  change pt (Nat.pair n k) [] ∈ U
  exact (show y = pt (Nat.pair n k) [] from old.inj e) ▸ hy

private theorem constant_lift {f : Kannan.Space → Space} (hf : Continuous f)
    {t : Kannan.Space} (ht : ∀ z, project (f z) = t) (x : Kannan.Space) : f x = f top := by
  let S := f ⁻¹' {tip}
  have hS : IsClopen S := by
    have he : S = f ⁻¹' {old t}ᶜ := by
      ext y
      have h := ht y
      cases e : f y <;> simp_all [S, project]
    exact ⟨isClosed_singleton.preimage hf, he.symm ▸ (isOpen_compl_singleton.preimage hf)⟩
  have h : f x = tip ↔ f top = tip := by
    change x ∈ S ↔ top ∈ S
    rcases preconnectedSpace_iff_clopen.mp Kannan.connected S hS with h | h <;> simp [h]
  have hx := ht x
  have hy := ht top
  cases ex : f x <;> cases ey : f top <;> simp_all [project]

/-- The projection of a self-map on the old subspace and its values at the two
limits determine it everywhere. -/
theorem countableMaps : CountableEndomorphisms Space := by
  have : Countable C(Kannan.Space, Kannan.Space) := CountableEndomorphisms.out
  let restrict : C(Space, Space) → C(Kannan.Space, Kannan.Space) := fun f ↦
    ⟨project ∘ f ∘ old, continuous_project.comp (f.continuous.comp continuous_old)⟩
  refine ⟨Function.Injective.countable (f := fun f ↦ (restrict f, f (old top), f tip)) ?_⟩
  intro f g he
  obtain ⟨he, ht, hp⟩ := Prod.mk.inj he |>.imp_right Prod.mk.inj
  ext x
  cases x with
  | tip => exact hp
  | old x =>
    rcases Kannan.rigid (restrict f) (restrict f).continuous with h | ⟨t, h⟩
    · by_cases hx : x = top
      · exact hx.symm ▸ ht
      have hf : project (f (old x)) = x := congrFun h x
      have hg : project (g (old x)) = x := DFunLike.congr_fun he.symm x |>.trans hf
      cases ef : f (old x) <;> cases eg : g (old x) <;> simp_all [project]
    · exact (constant_lift (f.continuous.comp continuous_old) h x).trans (ht.trans
        (constant_lift (g.continuous.comp continuous_old)
          (fun y ↦ (DFunLike.congr_fun he.symm y).trans (h y)) x).symm)

/-- A diagonal choosing one root per ray can be excluded at the extra point. -/
theorem not_alphaFour : ¬ Alpha.Space .four Space := by
  apply Alpha.not_four_of_fan tip ray ray_inj ray_tip
  intro d
  let U := (insert (old top) (range (fun n ↦ ray n (d n))))ᶜ
  have hu : IsOpen U := by
    apply open_iff.mpr
    constructor
    · apply Kannan.open_iff.mpr
      constructor
      · intro i x _
        exact Eventually.of_forall fun a ↦ by simp [U, ray]
      · intro i _ x _ _ s
        apply Eventually.of_forall
        intro b y hy
        have h : y ≠ [] := fun e ↦ by simpa [e] using hy.length_le
        simp [U, ray, Ne.symm h]
      · intro _
        filter_upwards [eventually_lt_atBot (0 : ℤ)] with i hi x
        simp [U, ray]
        grind
      · simp [U]
    intro _ n
    filter_upwards [eventually_gt_atTop (d n)] with k hk
    rintro (he | ⟨m, he⟩)
    · cases he
    obtain ⟨rfl, rfl⟩ := ray_inj _ _ _ _ he
    exact hk.false
  exact ⟨U, hu.mem_nhds (by simp [U, ray]), fun n h ↦ h (.inr ⟨n, rfl⟩)⟩

/-- Intersecting a ray compactified by its two limits separately leaves a
noncompact set. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro h
  have hsat (A : Set Space) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  have hc := h.isCompact_inter _ _ (ray_tip 0).isCompact_insert_range (hsat _)
    (ray_top 0).isCompact_insert_range (hsat _)
  have he : insert tip (range (ray 0)) ∩ insert (old top) (range (ray 0)) = range (ray 0) := by
    ext x
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  rw [he] at hc
  have hm : project (old top) ∈ project '' range (ray 0) :=
    (hc.image continuous_project).isClosed.mem_of_tendsto
      ((continuous_project.tendsto _).comp (ray_top 0))
      (Eventually.of_forall fun n ↦ mem_image_of_mem _ (mem_range_self n))
  obtain ⟨_, ⟨k, rfl⟩, he'⟩ := hm
  cases he'

/-- Every ray converges to two different points. -/
theorem not_t2 : ¬ T2Space Space := by
  intro h
  exact absurd (tendsto_nhds_unique (ray_tip 0) (ray_top 0)) (by simp)

end TopologyByExample.KannanFan
