/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle013
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Descending circles with cofinite fibres

Replace every point of the descending circles by a large fibre. The basic opens
are inverse images of opens with finitely many individual points removed.
Projections of paths and contractions can be lifted by giving each interior
spacetime point a distinct label. This gives a T₁ example with small
neighbourhoods contracting in larger ones but no simply connected open basis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology ContinuousMap unitInterval

namespace TopologyByExample.CofiniteDescendingCircles

open DescendingCircles (Point)

/-- Labels contain room for an additional natural number, point and time. -/
abbrev Code := ℕ → ℕ × Point × I

/-- The points of the descending circles with an additional label. -/
structure Space where
  /-- The original point. -/
  base : Point
  /-- The label within the fibre. -/
  code : Code

open Space

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ V : Set Point, IsOpen V ∧ x.base ∈ V ∧
    ∃ F : Set Space, F.Finite ∧ x ∉ F ∧ ∀ y, y.base ∈ V → y ∉ F → y ∈ U
  isOpen_univ _ _ :=
    ⟨univ, isOpen_univ, trivial, ∅, finite_empty, fun h ↦ h, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hs ht x hx := by
    obtain ⟨V, hv, hxv, F, hf, hxf, ha⟩ := hs x hx.1
    obtain ⟨W, hw, hxw, G, hg, hxg, hb⟩ := ht x hx.2
    exact ⟨V ∩ W, hv.inter hw, ⟨hxv, hxw⟩, F ∪ G, hf.union hg, fun h ↦ h.elim hxf hxg,
      fun y hy hn ↦ ⟨ha y hy.1 (fun h ↦ hn (.inl h)), hb y hy.2 (fun h ↦ hn (.inr h))⟩⟩
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, hxu⟩ := hx
    obtain ⟨V, hv, hxv, F, hf, hxf, ha⟩ := hs U hu x hxu
    exact ⟨V, hv, hxv, F, hf, hxf, fun y hy hn ↦ ⟨U, hu, ha y hy hn⟩⟩

instance : T1Space Space where
  t1 x := isOpen_compl_iff.mp fun _ hy ↦
    ⟨univ, isOpen_univ, trivial, {x}, finite_singleton x, hy, fun _ _ h ↦ h⟩

/-- Forgetting labels is continuous. -/
theorem continuous_base : Continuous base :=
  continuous_def.mpr fun U hu _ hx ↦
    ⟨U, hu, hx, ∅, finite_empty, fun h ↦ h, fun _ h _ ↦ h⟩

private def label (n : ℕ) (x : Space) (t : I) : Code
  | 0 => (n, x.base, t)
  | k + 1 => x.code k

private theorem label_eq {n m : ℕ} {x y : Space} {s t : I}
    (h : label n x s = label m y t) : x = y ∧ s = t := by
  have h0 := congrFun h 0
  have hc : x.code = y.code := funext fun k ↦ congrFun h (k + 1)
  cases x
  cases y
  simp only [label, Prod.mk.injEq] at h0
  exact ⟨by simpa [h0.2.1] using hc, h0.2.2⟩

private theorem fresh {F : Set Space} (hf : F.Finite) :
    ∃ n, ∀ b x t, (⟨b, label n x t⟩ : Space) ∉ F := by
  obtain ⟨n, hn⟩ := (hf.image fun y ↦ (y.code 0).1).exists_notMem
  exact ⟨n, fun b x t h ↦ hn ⟨⟨b, label n x t⟩, h, rfl⟩⟩

/-- The projection takes open sets to open sets. -/
theorem open_base : IsOpenMap base := by
  intro W hw
  apply isOpen_iff_forall_mem_open.mpr
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨V, hv, hxv, F, hf, -, ha⟩ := hw x hx
  obtain ⟨n, hn⟩ := fresh hf
  exact ⟨V, fun b hp ↦ ⟨⟨b, label n x 0⟩, ha _ hp (hn b x 0), rfl⟩, hv, hxv⟩

private theorem available {W : Set Space} (hw : IsOpen W) (b : base '' W) :
    ∃ n, ∀ x t, (⟨b.val, label n x t⟩ : Space) ∈ W := by
  obtain ⟨b, x, hx, rfl⟩ := b
  obtain ⟨V, _, hxv, F, hf, -, ha⟩ := hw x hx
  obtain ⟨n, hn⟩ := fresh hf
  exact ⟨n, fun y t ↦ ha _ hxv (hn _ y t)⟩

private theorem continuous_of_base {A : Type} [TopologicalSpace A] {f : A → Space}
    (hb : Continuous (base ∘ f)) (hc : ∀ x : Space, IsClosed (f ⁻¹' {x})) :
    Continuous f := by
  apply continuous_def.mpr
  intro U hu
  refine isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
  obtain ⟨V, hv, hxv, F, hf, hzF, ha⟩ := hu (f z) hz
  have hd : IsClosed (f ⁻¹' F) := by
    rw [show f ⁻¹' F = ⋃ x ∈ F, f ⁻¹' {x} by ext; simp]
    exact hf.isClosed_biUnion fun x _ ↦ hc x
  exact ⟨(base ∘ f) ⁻¹' V \ f ⁻¹' F, fun y hy ↦ ha _ hy.1 hy.2,
    (hv.preimage hb).sdiff hd, hxv, hzF⟩

private theorem lift_family {A : Type} [TopologicalSpace A] [T1Space A]
    {W : Set Space} (hw : IsOpen W) (F : C(I × A, ↥(base '' W)))
    (f g : C(A, W)) (hi : Function.Injective f)
    (h0 : ∀ a, (F (0, a)).val = (f a).val.base)
    (h1 : ∀ a, (F (1, a)).val = (g a).val.base) :
    ∃ H : C(I × A, W), (∀ a, H (0, a) = f a) ∧ (∀ a, H (1, a) = g a) ∧
      ∀ z, (H z).val.base = (F z).val := by
  classical
  choose n hn using available hw
  let L (z : I × A) : Space :=
    ⟨(F z).val, label (n (F z)) (f z.2).val z.1⟩
  have hinj : Function.Injective L := by
    intro z w h
    obtain ⟨ha, ht⟩ := label_eq (congrArg Space.code h)
    exact Prod.ext ht (hi (Subtype.ext ha))
  let H (z : I × A) : Space :=
    if z.1 = 0 then (f z.2).val else if z.1 = 1 then (g z.2).val else L z
  have hm (z) : H z ∈ W := by
    unfold H
    split_ifs
    · exact (f z.2).property
    · exact (g z.2).property
    · exact hn (F z) (f z.2).val z.1
  have hb (z) : (H z).base = (F z).val := by
    obtain ⟨t, a⟩ := z
    by_cases ht : t = 0
    · subst t
      simpa [H] using (h0 a).symm
    by_cases ht' : t = 1
    · subst t
      simpa [H] using (h1 a).symm
    simp [H, ht, ht', L]
  have hc : Continuous H := by
    apply continuous_of_base
    · rw [show base ∘ H = fun z ↦ (F z).val from funext hb]
      exact continuous_subtypeVal.comp F.continuous
    intro x
    let s := {z : I × A | z.1 ≠ 0 ∧ z.1 ≠ 1 ∧ L z = x}
    have hs : s.Subsingleton := fun _ ha _ hb ↦ hinj (ha.2.2.trans hb.2.2.symm)
    have he : H ⁻¹' {x} =
        ({0} ×ˢ ((Subtype.val ∘ f) ⁻¹' {x})) ∪
        ({1} ×ˢ ((Subtype.val ∘ g) ⁻¹' {x})) ∪ s := by
      ext ⟨t, a⟩
      by_cases h : t = 0
      · simp [h, H, s]
      by_cases h' : t = 1
      · simp [h', H, s]
      simp [h, h', H, s]
    rw [he]
    exact ((isClosed_singleton.prod (isClosed_singleton.preimage
      (continuous_subtypeVal.comp f.continuous))).union
        (isClosed_singleton.prod (isClosed_singleton.preimage
          (continuous_subtypeVal.comp g.continuous)))).union hs.finite.isClosed
  refine ⟨⟨fun z ↦ ⟨H z, hm z⟩, hc.subtype_mk hm⟩, ?_, ?_, hb⟩
  · intro a
    exact Subtype.ext (show H (0, a) = _ by simp [H])
  · intro a
    exact Subtype.ext (show H (1, a) = _ by simp [H])

private def project (W : Set Space) : C(W, ↥(base '' W)) :=
  ⟨fun x ↦ ⟨x.val.base, mem_image_of_mem _ x.property⟩,
    (continuous_base.comp continuous_subtypeVal).subtype_mk _⟩

private theorem onto (W : Set Space) : Function.Surjective (project W) := by
  rintro ⟨_, x, hx, rfl⟩
  exact ⟨⟨x, hx⟩, rfl⟩

private theorem lift_path {W : Set Space} (hw : IsOpen W) {x y : W}
    (γ : Path (project W x) (project W y)) :
    ∃ δ : Path x y, δ.map (project W).continuous = γ := by
  let F : C(I × Unit, ↥(base '' W)) := ⟨fun z ↦ γ z.1, γ.continuous.comp continuous_fst⟩
  obtain ⟨H, h0, h1, hb⟩ := lift_family hw F (ContinuousMap.const Unit x)
    (ContinuousMap.const Unit y) (fun _ _ _ ↦ Subsingleton.elim _ _)
    (fun _ ↦ congrArg Subtype.val γ.source) (fun _ ↦ congrArg Subtype.val γ.target)
  let δ : Path x y :=
    { toFun := fun t ↦ H (t, ())
      continuous_toFun := H.continuous.comp (continuous_id.prodMk continuous_const)
      source' := h0 ()
      target' := h1 () }
  refine ⟨δ, ?_⟩
  ext t
  exact hb (t, ())

private theorem simply_image {W : Set Space} (hw : IsOpen W) (hs : SimplyConnectedSpace W) :
    SimplyConnectedSpace ↥(base '' W) := by
  refine simply_connected_iff_paths_homotopic'.mpr
    ⟨(onto W).pathConnectedSpace (project W).continuous, ?_⟩
  intro x y
  obtain ⟨a, rfl⟩ := onto W x
  obtain ⟨b, rfl⟩ := onto W y
  intro p₁ p₂
  obtain ⟨q₁, rfl⟩ := lift_path hw p₁
  obtain ⟨q₂, rfl⟩ := lift_path hw p₂
  exact (SimplyConnectedSpace.paths_homotopic q₁ q₂).map (project W)

/-- A simply connected open basis would project to simply connected neighbourhoods. -/
theorem not_localSimple : ¬LocalHomotopy.LocalSimple Space := by
  intro h
  apply DescendingCircles.not_weak
  intro x
  let y : Space := ⟨x, fun _ ↦ (0, x, 0)⟩
  obtain ⟨W, hy, hw, _, hs⟩ := h y univ Filter.univ_mem
  exact ⟨_, open_base.image_mem_nhds hy, simply_image hw hs⟩

/-- Hence there is no basis of contractible open sets. -/
theorem not_localContractible : ¬LocalHomotopy.LocalContractible Space :=
  fun h ↦ not_localSimple (LocalHomotopy.simple_of_local h)

/-- A smaller neighbourhood contracts inside any prescribed neighbourhood. -/
theorem lc : LocallyContractibleSpace Space := by
  intro x U hu
  obtain ⟨W, hwu, hw, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨V, hvw, hv, b, ⟨F⟩⟩ := DescendingCircles.lc x.base (base '' W)
    ((open_base W hw).mem_nhds (mem_image_of_mem _ hx))
  let A := W ∩ base ⁻¹' V
  have haw : A ⊆ W := inter_subset_left
  have ha : A ∈ 𝓝 x := Filter.inter_mem (hw.mem_nhds hx)
    (continuous_base.continuousAt.preimage_mem_nhds hv)
  let q : C(A, V) := ⟨fun a ↦ ⟨a.val.base, a.property.2⟩,
    (continuous_base.comp continuous_subtypeVal).subtype_mk _⟩
  let G : C(I × A, ↥(base '' W)) :=
    ⟨fun z ↦ F (z.1, q z.2),
      F.continuous.comp (continuous_fst.prodMk (q.continuous.comp continuous_snd))⟩
  obtain ⟨y, rfl⟩ := onto W b
  obtain ⟨H, h0, h1, _⟩ := lift_family hw G (ContinuousMap.inclusion haw)
    (ContinuousMap.const A y)
    (fun _ _ h ↦ Subtype.ext (congrArg (fun z : W ↦ z.val) h))
    (fun a ↦ congrArg Subtype.val (F.map_zero_left (q a)))
    (fun a ↦ congrArg Subtype.val (F.map_one_left (q a)))
  have ht : (ContinuousMap.inclusion haw).Nullhomotopic := ⟨y, ⟨⟨H, h0, h1⟩⟩⟩
  exact ⟨A, haw.trans hwu, ha, ht.comp_right (ContinuousMap.inclusion hwu)⟩

end TopologyByExample.CofiniteDescendingCircles
