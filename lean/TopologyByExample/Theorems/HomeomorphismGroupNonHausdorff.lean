/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Homogeneous strongly locally homogeneous `T₁` spaces that are not Hausdorff

Let `X` be a homogeneous, strongly locally homogeneous `T₁` space that is not Hausdorff. Call two
points *inseparable* (`NotSep`) when every neighbourhood of one meets every neighbourhood of the
other. Strong local homogeneity at a point `z ≠ x`, inside the open set `X \ {x}`, gives
homeomorphisms fixing `x` that move `z` around a neighbourhood of `z`; since homeomorphisms preserve
inseparability, the set of points other than `x` inseparable from `x` is open. From this:

* inseparability is an equivalence relation;
* its classes are open and closed (every class has at least two points, by homogeneity);
* the homeomorphisms fixing `x` act transitively on the other points of the class of `x`.

Hence `X` is bihomogeneous, and if `X` is connected it is a single class and `X` is strongly
2-homogeneous. If `X` is not connected, it has no fixed-point property for homeomorphisms.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.HomeoGroups.NonHausdorff

open Set Filter Topology

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Two points are inseparable when every neighbourhood of one meets every neighbourhood of the
other. -/
def NotSep (x y : X) : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → x ∈ U → y ∈ V → (U ∩ V).Nonempty

theorem NotSep.refl (x : X) : NotSep x x := fun _ _ _ _ hU hV ↦ ⟨x, hU, hV⟩

theorem NotSep.symm {x y : X} (h : NotSep x y) : NotSep y x := fun U V hU hV hxU hyV ↦ by
  rw [inter_comm]
  exact h V U hV hU hyV hxU

theorem NotSep.map {x y : X} (h : NotSep x y) (f : X ≃ₜ X) : NotSep (f x) (f y) := by
  intro U V hU hV hxU hyV
  obtain ⟨z, hzU, hzV⟩ := h _ _ (hU.preimage f.continuous) (hV.preimage f.continuous) hxU hyV
  exact ⟨f z, hzU, hzV⟩

theorem notSep_map_iff {x y : X} (f : X ≃ₜ X) : NotSep (f x) (f y) ↔ NotSep x y :=
  ⟨fun h ↦ by simpa using h.map f.symm, fun h ↦ h.map f⟩

/-- A space in which any two distinct points are separable is Hausdorff. -/
theorem exists_notSep_of_not_t2 (h : ¬T2Space X) : ∃ x y : X, x ≠ y ∧ NotSep x y := by
  by_contra! H
  refine h ⟨fun x y hxy ↦ ?_⟩
  have := H x y hxy
  simp only [NotSep, not_forall, Set.not_nonempty_iff_eq_empty] at this
  obtain ⟨U, V, hU, hV, hxU, hyV, he⟩ := this
  exact ⟨U, V, hU, hV, hxU, hyV, Set.disjoint_iff_inter_eq_empty.2 he⟩

section SLH

variable [T1Space X] [hS : StronglyLocallyHomogeneousSpace X]

/-- A neighbourhood of `z ≠ x` on which homeomorphisms fixing `x` act transitively. -/
theorem exists_patch {x z : X} (hz : z ≠ x) :
    ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ ∀ a ∈ U, ∀ b ∈ U, ∃ h : X ≃ₜ X, h a = b ∧ h x = x := by
  obtain ⟨U, hU, hzU, hUW, htr⟩ := hS.out z {x}ᶜ isOpen_compl_singleton hz
  refine ⟨U, hU, hzU, fun a ha b hb ↦ ?_⟩
  obtain ⟨h, hab, hfix⟩ := htr a ha b hb
  exact ⟨h, hab, hfix x fun hx ↦ hUW hx rfl⟩

/-- The points other than `x` that are inseparable from `x` form an open set. -/
theorem isOpen_setOf_notSep (x : X) : IsOpen {z : X | z ≠ x ∧ NotSep z x} := by
  rw [isOpen_iff_forall_mem_open]
  rintro z ⟨hzx, hz⟩
  obtain ⟨U, hU, hzU, htr⟩ := exists_patch hzx
  refine ⟨U, fun w hw ↦ ?_, hU, hzU⟩
  obtain ⟨h, hzw, hx⟩ := htr z hzU w hw
  have hw' : NotSep w x := by simpa [hzw, hx] using hz.map h
  refine ⟨fun hwx ↦ hzx ?_, hw'⟩
  apply h.injective
  rw [hzw, hx, hwx]

/-- Inseparability is transitive. -/
theorem NotSep.trans {x y z : X} (hxy : NotSep x y) (hyz : NotSep y z) : NotSep x z := by
  by_cases hyz' : y = z
  · exact hyz' ▸ hxy
  intro U V hU hV hxU hzV
  obtain ⟨w, ⟨hwz, hw⟩, hwU⟩ :=
    hxy.symm _ _ (isOpen_setOf_notSep z) hU ⟨hyz', hyz⟩ hxU
  exact hw U V hU hV hwU hzV

/-- Two points other than `x`, both inseparable from `x`, are exchanged by a homeomorphism
fixing `x`. -/
theorem exists_fix {x y y' : X} (hy : y ≠ x) (hy' : y' ≠ x) (h1 : NotSep y x) (h2 : NotSep y' x) :
    ∃ h : X ≃ₜ X, h x = x ∧ h y = y' := by
  obtain ⟨V, hV, hyV, htrV⟩ := exists_patch hy
  obtain ⟨U, hU, hyU, htrU⟩ := exists_patch hy'
  obtain ⟨w, hwV, hwU⟩ := (h1.trans h2.symm) V U hV hU hyV hyU
  obtain ⟨h₁, hyw, hx₁⟩ := htrV y hyV w hwV
  obtain ⟨h₂, hwy, hx₂⟩ := htrU w hwU y' hyU
  exact ⟨h₁.trans h₂, by simp [hx₁, hx₂], by simp [hyw, hwy]⟩

variable [hH : HomogeneousSpace X]

omit [T1Space X] hS in
/-- Every point of a homogeneous non-Hausdorff space has an inseparable partner. -/
theorem exists_partner (hX : ¬T2Space X) (x : X) : ∃ y, y ≠ x ∧ NotSep y x := by
  obtain ⟨a, b, hab, h⟩ := exists_notSep_of_not_t2 hX
  obtain ⟨g, hg⟩ := hH.out a x
  refine ⟨g b, fun e ↦ hab (g.injective (hg.trans e.symm)), ?_⟩
  simpa [hg] using h.symm.map g

/-- The class of a point is open. -/
theorem isOpen_class (hX : ¬T2Space X) (x : X) : IsOpen {z : X | NotSep z x} := by
  obtain ⟨y, hyx, hy⟩ := exists_partner hX x
  have : {z : X | NotSep z x} = {z | z ≠ x ∧ NotSep z x} ∪ {z | z ≠ y ∧ NotSep z y} := by
    ext z
    constructor
    · intro hz
      by_cases hzx : z = x
      · exact Or.inr ⟨hzx ▸ hyx.symm, hzx ▸ hy.symm⟩
      · exact Or.inl ⟨hzx, hz⟩
    · rintro (⟨-, hz⟩ | ⟨-, hz⟩)
      · exact hz
      · exact hz.trans hy
  rw [this]
  exact (isOpen_setOf_notSep x).union (isOpen_setOf_notSep y)

/-- The class of a point is closed. -/
theorem isClosed_class (hX : ¬T2Space X) (x : X) : IsClosed {z : X | NotSep z x} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro z hz
  refine ⟨{w | NotSep w z}, fun w hw hwx ↦ hz (hw.symm.trans hwx), isOpen_class hX z, NotSep.refl z⟩

/-- A connected homogeneous strongly locally homogeneous `T₁` space that is not Hausdorff is
strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneousSpace [PreconnectedSpace X] (hX : ¬T2Space X) :
    StronglyTwoHomogeneousSpace X := by
  have hall : ∀ a b : X, NotSep a b := by
    intro a b
    have hc := isClopen_iff.1 ⟨isClosed_class hX b, isOpen_class hX b⟩
    rcases hc with hc | hc
    · exact absurd (hc ▸ (NotSep.refl b : b ∈ {z : X | NotSep z b})) (notMem_empty b)
    · exact (hc.symm ▸ mem_univ a : a ∈ {z : X | NotSep z b})
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨g, hg⟩ := hH.out x₁ y₁
  have hgx : g x₂ ≠ y₁ := fun e ↦ hx (g.injective (hg.trans e.symm))
  obtain ⟨k, hk1, hk2⟩ := exists_fix hgx hy.symm (hall _ _) (hall _ _)
  exact ⟨g.trans k, by simp [hg, hk1], by simp [hk2]⟩

/-- The homeomorphism acting by `g` on the class `A`, by `g⁻¹` on the class `B = g(A)`, and by the
identity elsewhere. -/
theorem exists_swap_classes (hX : ¬T2Space X) {x y : X} (hxy : ¬NotSep x y) (g : X ≃ₜ X)
    (hg : g x = y) : ∃ h : X ≃ₜ X, h x = y ∧ h y = x := by
  classical
  set A := {z : X | NotSep z x}
  set B := {z : X | NotSep z y}
  have hA : IsOpen A := isOpen_class hX x
  have hB : IsOpen B := isOpen_class hX y
  have hAB : ∀ z, z ∈ A → z ∉ B := fun z hzA hzB ↦ hxy (hzA.symm.trans hzB)
  have hgA : ∀ z, g z ∈ B ↔ z ∈ A := fun z ↦ by
    change NotSep (g z) y ↔ NotSep z x
    rw [← hg, notSep_map_iff]
  have hgB : ∀ z, g.symm z ∈ A ↔ z ∈ B := fun z ↦ by
    rw [← hgA, Homeomorph.apply_symm_apply]
  let f : X → X := fun z ↦ if z ∈ A then g z else if z ∈ B then g.symm z else z
  have hf : Function.Involutive f := by
    intro z
    by_cases hzA : z ∈ A
    · have h1 : g z ∈ B := (hgA z).2 hzA
      have h1' : g z ∉ A := fun h ↦ hAB _ h h1
      simp [f, hzA, h1, h1']
    · by_cases hzB : z ∈ B
      · have h1 : g.symm z ∈ A := (hgB z).2 hzB
        simp [f, hzA, hzB, h1]
      · simp [f, hzA, hzB]
  have hcont : Continuous f := by
    have hAc : IsClosed A := isClosed_class hX x
    have hBc : IsClosed B := isClosed_class hX y
    refine continuous_iff_continuousAt.2 fun z ↦ ?_
    by_cases hzA : z ∈ A
    · refine g.continuous.continuousAt.congr ?_
      filter_upwards [hA.mem_nhds hzA] with w hw
      simp [f, hw]
    by_cases hzB : z ∈ B
    · refine g.symm.continuous.continuousAt.congr ?_
      filter_upwards [hB.mem_nhds hzB] with w hw
      have hwA : w ∉ A := fun h ↦ hAB w h hw
      simp [f, hw, hwA]
    · refine continuousAt_id.congr ?_
      filter_upwards [(hAc.union hBc).isOpen_compl.mem_nhds (by simp [hzA, hzB])] with w hw
      simp only [mem_compl_iff, mem_union, not_or] at hw
      simp [f, hw.1, hw.2]
  let h : X ≃ₜ X :=
    { toFun := f, invFun := f, left_inv := hf, right_inv := hf,
      continuous_toFun := hcont, continuous_invFun := hcont }
  have hxA : x ∈ A := NotSep.refl x
  have hyB : y ∈ B := NotSep.refl y
  refine ⟨h, ?_, ?_⟩
  · change f x = y
    simp [f, hxA, hg]
  · change f y = x
    have hyA : y ∉ A := fun h ↦ hAB y h hyB
    have hfy : f y = g.symm y := by simp [f, hyA, hyB]
    rw [hfy, ← hg, Homeomorph.symm_apply_apply]

/-- A homogeneous strongly locally homogeneous `T₁` space that is not Hausdorff is
bihomogeneous. -/
theorem bihomogeneousSpace (hX : ¬T2Space X) : BihomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨g, hg⟩ := hH.out x y
  by_cases hxy : NotSep x y
  · by_cases he : x = y
    · exact ⟨Homeomorph.refl X, he ▸ rfl, he ▸ rfl⟩
    have hgy : g y ≠ y := fun e ↦ he (g.injective (hg.trans e.symm))
    have h1 : NotSep (g y) y := by simpa [hg] using (hxy.map g).symm
    obtain ⟨k, hk1, hk2⟩ := exists_fix hgy he h1 hxy
    exact ⟨g.trans k, by simp [hg, hk1], by simp [hk2]⟩
  · exact exists_swap_classes hX hxy g hg

/-- Inseparability, as an equivalence relation. -/
def notSepSetoid : Setoid X where
  r := NotSep
  iseqv := ⟨NotSep.refl, NotSep.symm, NotSep.trans⟩

omit [T1Space X] hS in
/-- A type with two distinct elements has a permutation without fixed points. -/
theorem exists_perm_forall_ne (Y : Type*) [Nontrivial Y] : ∃ e : Equiv.Perm Y, ∀ y, e y ≠ y := by
  by_contra! h
  let _ : TopologicalSpace Y := ⊥
  have : DiscreteTopology Y := ⟨rfl⟩
  have : HomeomorphismFixedPointProperty Y := ⟨fun g ↦ h g.toEquiv⟩
  exact not_subsingleton Y discrete_hfpp_subsingleton

/-- A disconnected homogeneous strongly locally homogeneous `T₁` space that is not Hausdorff has a
homeomorphism without fixed points. -/
theorem not_homeomorphismFixedPointProperty (hX : ¬T2Space X) (hc : ¬PreconnectedSpace X) :
    ¬HomeomorphismFixedPointProperty X := by
  classical
  rintro ⟨hfp⟩
  obtain ⟨x, y, hxy⟩ : ∃ x y : X, ¬NotSep x y := by
    by_contra! H
    have hirr : IsPreirreducible (univ : Set X) := fun u v hu hv hu' hv' ↦ by
      obtain ⟨a, -, ha⟩ := hu'
      obtain ⟨b, -, hb⟩ := hv'
      obtain ⟨w, hwu, hwv⟩ := H a b u v hu hv ha hb
      exact ⟨w, mem_univ _, hwu, hwv⟩
    exact hc ⟨hirr.isPreconnected⟩
  let S : Setoid X := notSepSetoid
  have hS' : ∀ a b : X, Quotient.mk S a = Quotient.mk S b ↔ NotSep a b :=
    fun a b ↦ ⟨@Quotient.exact _ S a b, @Quotient.sound _ S a b⟩
  have : Nontrivial (Quotient S) := ⟨⟨_, _, fun e ↦ hxy ((hS' x y).1 e)⟩⟩
  obtain ⟨τ, hτ⟩ := exists_perm_forall_ne (Quotient S)
  choose g hg using fun q : Quotient S ↦ hH.out q.out (τ q).out
  have hmk : ∀ q z, Quotient.mk S (g q z) = τ q ↔ Quotient.mk S z = q := by
    intro q z
    conv_lhs => rw [← Quotient.out_eq (τ q), ← hg q]
    conv_rhs => rw [← Quotient.out_eq q]
    rw [hS', hS', notSep_map_iff]
  let F : X → X := fun z ↦ g (Quotient.mk S z) z
  let G : X → X := fun z ↦ (g (τ.symm (Quotient.mk S z))).symm z
  have hF : ∀ z, Quotient.mk S (F z) = τ (Quotient.mk S z) := fun z ↦ (hmk _ z).2 rfl
  have hG : ∀ z, Quotient.mk S (G z) = τ.symm (Quotient.mk S z) := fun z ↦ by
    refine (hmk _ _).1 ?_
    simp [G]
  have hFG : ∀ z, F (G z) = z := fun z ↦ by
    change g _ (G z) = z
    rw [hG]
    simp [G]
  have hGF : ∀ z, G (F z) = z := fun z ↦ by
    change (g (τ.symm _)).symm (F z) = z
    rw [hF, Equiv.symm_apply_apply]
    simp [F]
  have hloc : ∀ a : X, ∀ᶠ z in 𝓝 a, Quotient.mk S z = Quotient.mk S a := fun a ↦ by
    filter_upwards [(isOpen_class hX a).mem_nhds (NotSep.refl a)] with z hz
    exact @Quotient.sound _ S z a hz
  have hFc : Continuous F := continuous_iff_continuousAt.2 fun a ↦
    (g (Quotient.mk S a)).continuous.continuousAt.congr (by
      filter_upwards [hloc a] with z hz
      simp [F, hz])
  have hGc : Continuous G := continuous_iff_continuousAt.2 fun a ↦
    (g (τ.symm (Quotient.mk S a))).symm.continuous.continuousAt.congr (by
      filter_upwards [hloc a] with z hz
      simp [G, hz])
  obtain ⟨z, hz⟩ := hfp
    { toFun := F, invFun := G, left_inv := hGF, right_inv := hFG,
      continuous_toFun := hFc, continuous_invFun := hGc }
  have := hF z
  rw [show F z = z from hz] at this
  exact hτ _ this.symm

end SLH

end TopologyByExample.HomeoGroups.NonHausdorff
