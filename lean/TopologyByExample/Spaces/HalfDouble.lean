/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.NonseparableRigidCW
public import TopologyByExample.Theorems.ArcSubspaceTools
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.CoherentTotallyDisconnected

/-!
# Doubling a cut point on one side

Let `R` be a connected Hausdorff space and `p` a point whose complement splits into two disjoint
nonempty open sets `A` and `B`. Add a twin of `p` whose neighbourhoods are the twin together with
the traces on `A` of the neighbourhoods of `p`. The new space is `T₁`; the only pair of points
without disjoint neighbourhoods is `p` and its twin, and deleting `p` disconnects the space while
deleting the twin does not, so every self-homeomorphism fixes both and restricts to a
self-homeomorphism of `R`. Hence rigidity passes from `R` to the new space, and so does local
arc connectedness. A compact connected set through `p` on the side of `A` and its copy through the
twin are compact, but their intersection misses the limit point `p`, so the space is not
coherent.

Applied to the component of a vertex of the rigid CW-complex, with `A` one of the branches at the
vertex, this gives a rigid, locally arc connected space that is not coherent.

The declarations are in the namespace `TopologyByExample.HalfDouble`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HalfDouble

/-- The space `R` with a twin of `p` attached on the side of `A`. -/
inductive Space {R : Type} (p : R) (A : Set R) : Type
  | base (r : R) : Space p A
  | twin : Space p A

variable {R : Type} {p : R} {A : Set R}

open Space

open scoped Classical in
/-- The closed half `insert p A` mapped into the new space, with `p` sent to the twin. -/
noncomputable def lift (s : (insert p A : Set R)) : Space p A :=
  if s.val = p then twin else base s.val

/-- The point `p` of the closed half goes to the twin. -/
theorem lift_of_eq {s : (insert p A : Set R)} (h : s.val = p) : lift s = twin := by
  simp [lift, h]

/-- A point of `A` goes to its copy in `R`. -/
theorem lift_of_ne {s : (insert p A : Set R)} (h : s.val ≠ p) : lift s = base s.val := by
  simp [lift, h]

/-- The inclusion of `R` is injective. -/
theorem base_injective : Function.Injective (base : R → Space p A) :=
  fun _ _ h ↦ Space.base.inj h

/-- A point of the closed half other than `p` lies in `A`. -/
theorem mem_A_of_ne {s : (insert p A : Set R)} (h : s.val ≠ p) : s.val ∈ A :=
  (mem_insert_iff.mp s.property).resolve_left h

/-- Collapse the twin back onto `p`. -/
def toBase : Space p A → R
  | base r => r
  | twin => p

variable [TopologicalSpace R]

/-- The topology: a set is open when both its traces on `R` and on the closed half are open. -/
noncomputable instance instTopologicalSpace : TopologicalSpace (Space p A) :=
  coinduced (base : R → Space p A) ‹_› ⊔ coinduced (lift (p := p) (A := A)) inferInstance

/-- Openness is tested on `R` and on the closed half. -/
theorem isOpen_iff {O : Set (Space p A)} :
    IsOpen O ↔ IsOpen (base ⁻¹' O) ∧ IsOpen (lift (p := p) (A := A) ⁻¹' O) := by
  exact Iff.rfl

/-- The inclusion of `R` is continuous. -/
theorem continuous_base : Continuous (base : R → Space p A) :=
  continuous_iff_coinduced_le.mpr le_sup_left

/-- The map from the closed half, sending `p` to the twin, is continuous. -/
theorem continuous_lift : Continuous (lift (p := p) (A := A)) :=
  continuous_iff_coinduced_le.mpr le_sup_right

/-- Collapsing the twin onto `p` is continuous. -/
theorem continuous_toBase : Continuous (toBase (p := p) (A := A)) := by
  rw [continuous_def]
  intro U hU
  refine isOpen_iff.mpr ⟨hU, ?_⟩
  have : lift (p := p) (A := A) ⁻¹' (toBase ⁻¹' U) = Subtype.val ⁻¹' U := by
    ext s
    by_cases h : s.val = p
    · simp [lift_of_eq h, toBase, h]
    · simp [lift_of_ne h, toBase]
  rw [this]
  exact hU.preimage continuous_subtypeVal

/-- The hypotheses on the point `p` and the side `A`: `A` is open, `p ∉ A`, `insert p A` is
closed, and both `A` and the complement of `insert p A` are nonempty. -/
structure Hyp (p : R) (A : Set R) : Prop where
  /-- The side `A` is open. -/
  isOpenA : IsOpen A
  /-- The point `p` is not in `A`. -/
  notMem : p ∉ A
  /-- The closed half `insert p A` is closed. -/
  isClosedHalf : IsClosed (insert p A)
  /-- The other side is nonempty. -/
  complNonempty : (insert p A)ᶜ.Nonempty
  /-- The side `A` is nonempty. -/
  nonempty : A.Nonempty

/-- The inclusion of `R` is an open map. -/
theorem isOpenMap_base (H : Hyp p A) : IsOpenMap (base : R → Space p A) := by
  intro U hU
  refine isOpen_iff.mpr ⟨by rwa [preimage_image_eq _ base_injective], ?_⟩
  have : lift (p := p) (A := A) ⁻¹' (base '' U) = Subtype.val ⁻¹' (U ∩ A) := by
    ext s
    by_cases h : s.val = p
    · simp only [mem_preimage, lift_of_eq h, mem_image, reduceCtorEq, and_false,
        exists_false, false_iff, mem_inter_iff, not_and]
      intro _
      rw [h]
      exact H.notMem
    · simp only [mem_preimage, lift_of_ne h, mem_image, Space.base.injEq, exists_eq_right,
        mem_inter_iff, iff_self_and]
      exact fun _ ↦ mem_A_of_ne h
  rw [this]
  exact (hU.inter H.isOpenA).preimage continuous_subtypeVal

/-- The inclusion of `R` is an open embedding. -/
theorem isOpenEmbedding_base (H : Hyp p A) : IsOpenEmbedding (base : R → Space p A) :=
  .of_continuous_injective_isOpenMap continuous_base base_injective (isOpenMap_base H)

/-- The basic neighbourhood of the twin coming from a neighbourhood `V` of `p`. -/
def twinNbhd (p : R) (A : Set R) (V : Set R) : Set (Space p A) :=
  insert twin (base '' (V ∩ A))

/-- The twin together with the trace on `A` of an open set containing `p` is open. -/
theorem isOpen_twinNbhd (H : Hyp p A) {V : Set R} (hV : IsOpen V) (hp : p ∈ V) :
    IsOpen (twinNbhd p A V) := by
  refine isOpen_iff.mpr ⟨?_, ?_⟩
  · have : base ⁻¹' twinNbhd p A V = V ∩ A := by
      ext r
      simp [twinNbhd]
    rw [this]
    exact hV.inter H.isOpenA
  · have : lift (p := p) (A := A) ⁻¹' twinNbhd p A V = Subtype.val ⁻¹' V := by
      ext s
      by_cases h : s.val = p
      · simp only [mem_preimage, lift_of_eq h, twinNbhd, mem_insert_iff, true_or, true_iff]
        rw [h]
        exact hp
      · simp only [mem_preimage, lift_of_ne h, twinNbhd, mem_insert_iff, reduceCtorEq,
          mem_image, Space.base.injEq, exists_eq_right, mem_inter_iff, false_or,
          and_iff_left_iff_imp]
        exact fun _ ↦ mem_A_of_ne h
    rw [this]
    exact hV.preimage continuous_subtypeVal

/-- A point of `R` other than `p` and any other point of the new space have disjoint
neighbourhoods. -/
theorem separatedNhds_base [T2Space R] (H : Hyp p A) {r : R} (hr : r ≠ p) {w : Space p A}
    (hw : w ≠ base r) : SeparatedNhds {base r} {w} := by
  cases w with
  | base r' =>
    have hne : r ≠ r' := fun h ↦ hw (h ▸ rfl)
    obtain ⟨U, V, hU, hV, hrU, hrV, hUV⟩ := t2_separation hne
    exact ⟨base '' U, base '' V, isOpenMap_base H U hU, isOpenMap_base H V hV,
      singleton_subset_iff.mpr (mem_image_of_mem _ hrU),
      singleton_subset_iff.mpr (mem_image_of_mem _ hrV),
      (disjoint_image_iff base_injective).mpr hUV⟩
  | twin =>
    obtain ⟨U, V, hU, hV, hrU, hpV, hUV⟩ := t2_separation hr
    refine ⟨base '' U, twinNbhd p A V, isOpenMap_base H U hU,
      isOpen_twinNbhd H hV hpV, singleton_subset_iff.mpr (mem_image_of_mem _ hrU),
      singleton_subset_iff.mpr (mem_insert _ _), ?_⟩
    rw [twinNbhd, disjoint_insert_right]
    refine ⟨fun ⟨_, _, h⟩ ↦ (nomatch h), ?_⟩
    exact (disjoint_image_iff base_injective).mpr (hUV.mono_right inter_subset_left)

/-- The new space is `T₁`. -/
theorem t1Space [T1Space R] (H : Hyp p A) : T1Space (Space p A) := by
  refine ⟨fun z ↦ ?_⟩
  rw [← isOpen_compl_iff]
  cases z with
  | base r =>
    refine isOpen_iff.mpr ⟨?_, ?_⟩
    · have : base ⁻¹' ({base r}ᶜ : Set (Space p A)) = {r}ᶜ := by
        ext x
        simp
      rw [this]
      exact isOpen_compl_singleton
    · have : lift (p := p) (A := A) ⁻¹' {base r}ᶜ = Subtype.val ⁻¹' ({r}ᶜ ∪ {p}) := by
        ext s
        by_cases h : s.val = p
        · simp [lift_of_eq h, h]
        · simp [lift_of_ne h, h]
      rw [this]
      by_cases hr : r = p
      · rw [hr, compl_union_self, preimage_univ]
        exact isOpen_univ
      · rw [union_eq_left.mpr (singleton_subset_iff.mpr (Ne.symm hr))]
        exact isOpen_compl_singleton.preimage continuous_subtypeVal
  | twin =>
    have : ({twin}ᶜ : Set (Space p A)) = base '' univ := by
      ext z
      cases z <;> simp
    rw [this]
    exact isOpenMap_base H _ isOpen_univ

/-- In a connected space, `p` lies in the closure of `A`. -/
theorem mem_closure_A [PreconnectedSpace R] (H : Hyp p A) : p ∈ closure A := by
  by_contra h
  have hcl : IsClosed A := by
    refine closure_subset_iff_isClosed.mp fun x hx ↦ ?_
    rcases mem_insert_iff.mp (closure_minimal (subset_insert p A) H.isClosedHalf hx) with
      rfl | hx'
    · exact (h hx).elim
    · exact hx'
  obtain ⟨a, ha⟩ := H.nonempty
  rcases isClopen_iff.mp ⟨hcl, H.isOpenA⟩ with h0 | h1
  · exact (h0 ▸ ha : a ∈ (∅ : Set R))
  · obtain ⟨b, hb⟩ := H.complNonempty
    exact hb (mem_insert_of_mem p (h1 ▸ mem_univ b))

/-- The twin and `p` have no disjoint neighbourhoods. -/
theorem not_separatedNhds_twin [PreconnectedSpace R] (H : Hyp p A) :
    ¬ SeparatedNhds {(twin : Space p A)} {base p} := by
  rintro ⟨U, V, hU, hV, hTU, hpV, hUV⟩
  obtain ⟨W, hW, hWU⟩ := isOpen_induced_iff.mp (isOpen_iff.mp hU).right
  have hpW : p ∈ W := by
    have : (⟨p, mem_insert p A⟩ : (insert p A : Set R)) ∈ lift ⁻¹' U := by
      rw [mem_preimage, lift_of_eq rfl]
      exact hTU rfl
    rw [← hWU] at this
    exact this
  have hV' : IsOpen (base ⁻¹' V) := (isOpen_iff.mp hV).left
  obtain ⟨x, ⟨hxW, hxV⟩, hxA⟩ := _root_.mem_closure_iff.mp (mem_closure_A H) _
    (hW.inter hV') ⟨hpW, hpV rfl⟩
  have hxp : x ≠ p := fun h ↦ H.notMem (h ▸ hxA)
  have hxU : base x ∈ U := by
    have : (⟨x, mem_insert_of_mem p hxA⟩ : (insert p A : Set R)) ∈ lift ⁻¹' U := by
      rw [← hWU]
      exact hxW
    rwa [mem_preimage, lift_of_ne hxp] at this
  exact hUV.le_bot ⟨hxU, hxV⟩

/-- Deleting `p` disconnects the new space. -/
theorem not_isPreconnected_compl_base (H : Hyp p A) :
    ¬ IsPreconnected ({base p}ᶜ : Set (Space p A)) := by
  intro hpc
  obtain ⟨b, hb⟩ := H.complNonempty
  have hbp : b ≠ p := fun h ↦ hb (h ▸ mem_insert p A)
  obtain ⟨_, ⟨-, h1, h2⟩⟩ := hpc (base '' (insert p A)ᶜ) (twinNbhd p A univ)
    (isOpenMap_base H _ H.isClosedHalf.isOpen_compl) (isOpen_twinNbhd H isOpen_univ trivial)
    (by
      intro z hz
      cases z with
      | base r =>
        have hr : r ≠ p := fun h ↦ hz (h ▸ rfl)
        by_cases hrA : r ∈ A
        · exact Or.inr (mem_insert_of_mem _ ⟨r, ⟨trivial, hrA⟩, rfl⟩)
        · refine Or.inl ⟨r, ?_, rfl⟩
          rintro (h | h)
          · exact hr h
          · exact hrA h
      | twin => exact Or.inr (mem_insert _ _))
    ⟨base b, fun h ↦ hbp (base_injective h), b, hb, rfl⟩
    ⟨twin, fun h ↦ (nomatch h), mem_insert _ _⟩
  obtain ⟨r, hr, rfl⟩ := h1
  rcases h2 with h | ⟨r', ⟨-, hr'⟩, h⟩
  · exact nomatch h
  · obtain rfl := base_injective h
    exact hr (mem_insert_of_mem p hr')

omit [TopologicalSpace R] in
/-- Deleting the twin leaves the copy of `R`. -/
theorem compl_twin : ({twin}ᶜ : Set (Space p A)) = range base := by
  ext z
  cases z <;> simp

/-- A homeomorphism sends a point without a Hausdorff partner to the twin or to `p`. -/
theorem homeomorph_mem_of_not_separated [T2Space R] (H : Hyp p A) (h : Space p A ≃ₜ Space p A)
    {z w : Space p A} (hzw : z ≠ w) (hn : ¬ SeparatedNhds {z} {w}) :
    h z = twin ∨ h z = base p := by
  by_contra hc
  push Not at hc
  obtain ⟨hc1, hc2⟩ := hc
  obtain ⟨r, hr⟩ : ∃ r, h z = base r := by
    cases hhz : h z with
    | base r => exact ⟨r, rfl⟩
    | twin => exact (hc1 hhz).elim
  have hrp : r ≠ p := fun e ↦ hc2 (hr.trans (e ▸ rfl))
  have hsep := separatedNhds_base H hrp (w := h w) (by
    rw [← hr]
    exact fun e ↦ hzw (h.injective e).symm)
  rw [← hr] at hsep
  have hpre := hsep.preimage h.continuous
  rw [← image_singleton, ← image_singleton, h.preimage_image, h.preimage_image] at hpre
  exact hn hpre

/-- Every self-homeomorphism fixes the twin. -/
theorem homeomorph_twin [T2Space R] [PreconnectedSpace R] (H : Hyp p A)
    (h : Space p A ≃ₜ Space p A) : h twin = twin := by
  rcases homeomorph_mem_of_not_separated H h (z := twin) (w := base p) (fun e ↦ (nomatch e))
    (not_separatedNhds_twin H) with e | e
  · exact e
  · refine (not_isPreconnected_compl_base H ?_).elim
    have himg := (compl_twin (p := p) (A := A) ▸ isPreconnected_range continuous_base).image h
      h.continuous.continuousOn
    rwa [h.image_compl, image_singleton, e] at himg

/-- A self-homeomorphism maps the copy of `R` into itself. -/
theorem base_toBase_homeomorph [T2Space R] [PreconnectedSpace R] (H : Hyp p A)
    (h : Space p A ≃ₜ Space p A) (r : R) : base (toBase (h (base r))) = h (base r) := by
  have hne : h (base r) ≠ twin := by
    intro e
    rw [← homeomorph_twin H h] at e
    exact nomatch h.injective e
  cases hh : h (base r) with
  | base r' => rfl
  | twin => exact (hne hh).elim

/-- Rigidity passes from `R` to the new space. -/
theorem rigidSpace [T2Space R] [PreconnectedSpace R] [RigidSpace R] (H : Hyp p A) :
    RigidSpace (Space p A) := by
  refine ⟨fun h ↦ ?_⟩
  let g : R ≃ₜ R :=
    { toFun := fun r ↦ toBase (h (base r))
      invFun := fun r ↦ toBase (h.symm (base r))
      left_inv := fun r ↦ by
        change toBase (h.symm (base (toBase (h (base r))))) = r
        rw [base_toBase_homeomorph H h, h.symm_apply_apply]
        rfl
      right_inv := fun r ↦ by
        change toBase (h (base (toBase (h.symm (base r))))) = r
        rw [base_toBase_homeomorph H h.symm, h.apply_symm_apply]
        rfl
      continuous_toFun := continuous_toBase.comp (h.continuous.comp continuous_base)
      continuous_invFun := continuous_toBase.comp (h.symm.continuous.comp continuous_base) }
  have hg : g = Homeomorph.refl R := RigidSpace.out g
  ext z
  cases z with
  | base r =>
    rw [← base_toBase_homeomorph H h r]
    have : toBase (h (base r)) = r := congrArg (fun f : R ≃ₜ R ↦ f r) hg
    rw [this]
    rfl
  | twin => exact homeomorph_twin H h

/-- The retraction of `R` onto the closed half `insert p A`, collapsing the rest to `p`. -/
noncomputable def retractHalf (p : R) (A : Set R) (r : R) : (insert p A : Set R) := by
  classical
  exact if hr : r ∈ insert p A then ⟨r, hr⟩ else ⟨p, mem_insert p A⟩

omit [TopologicalSpace R] in
open scoped Classical in
/-- The value of the retraction onto the closed half. -/
theorem retractHalf_val (r : R) :
    (retractHalf p A r).val = if r ∈ insert p A then r else p := by
  classical
  by_cases hr : r ∈ insert p A <;> simp [retractHalf, hr]

omit [TopologicalSpace R] in
/-- The retraction fixes the closed half. -/
theorem retractHalf_of_mem {r : R} (hr : r ∈ insert p A) : (retractHalf p A r).val = r := by
  classical
  simp [retractHalf, hr]

omit [TopologicalSpace R] in
/-- The retraction sends a point to itself or to `p`. -/
theorem retractHalf_eq_or (r : R) : (retractHalf p A r).val = r ∨ (retractHalf p A r).val = p := by
  classical
  by_cases hr : r ∈ insert p A
  · exact Or.inl (retractHalf_of_mem hr)
  · right
    simp [retractHalf, hr]

/-- The retraction onto the closed half is continuous. -/
theorem continuous_retractHalf (H : Hyp p A) : Continuous (retractHalf p A) := by
  classical
  refine continuous_induced_rng.mpr ?_
  change Continuous fun r ↦ (retractHalf p A r).val
  simp_rw [retractHalf_val]
  refine continuous_if ?_ continuous_id.continuousOn continuous_const.continuousOn
  intro r hr
  have hr' : r ∉ A := by
    intro hrA
    have : r ∈ interior (insert p A) :=
      interior_mono (subset_insert p A) (by rwa [H.isOpenA.interior_eq])
    exact hr.right this
  have hrc : r ∈ insert p A := by
    have := hr.left
    exact H.isClosedHalf.closure_eq ▸ this
  rcases mem_insert_iff.mp hrc with rfl | h
  · rfl
  · exact (hr' h).elim

omit [TopologicalSpace R] in
/-- A continuous map of the unit interval inside `F` joins its endpoints in `F`. -/
theorem joinedIn_of_map {X : Type*} [TopologicalSpace X] {F : Set X} {x y : X}
    {γ : unitInterval → X} (hγ : Continuous γ) (h0 : γ 0 = x) (h1 : γ 1 = y)
    (hF : ∀ s, γ s ∈ F) : JoinedIn F x y := by
  subst h0 h1
  exact ⟨⟨⟨γ, hγ⟩, rfl, rfl⟩, hF⟩

/-- The basic neighbourhoods of the twin are Hausdorff. -/
theorem t2Space_twinNbhd [T2Space R] (H : Hyp p A) (V : Set R) :
    T2Space (twinNbhd p A V) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hxy' : x.val ≠ y.val := fun e ↦ hxy (Subtype.ext e)
  obtain ⟨U₁, U₂, hU₁, hU₂, hx, hy, hd⟩ : SeparatedNhds {x.val} {y.val} := by
    rcases x.property with hx | ⟨a', ⟨-, ha'⟩, hxa⟩
    · rcases y.property with hy | ⟨b', ⟨-, hb'⟩, hyb⟩
      · exact (hxy' (hx.trans hy.symm)).elim
      · rw [← hyb]
        exact (separatedNhds_base H (fun e ↦ H.notMem (e ▸ hb'))
          (by rw [hyb]; exact fun e ↦ hxy' e)).symm
    · rw [← hxa]
      exact separatedNhds_base H (fun e ↦ H.notMem (e ▸ ha'))
        (by rw [hxa]; exact fun e ↦ hxy' e.symm)
  exact ⟨Subtype.val ⁻¹' U₁, Subtype.val ⁻¹' U₂, hU₁.preimage continuous_subtypeVal,
    hU₂.preimage continuous_subtypeVal, hx rfl, hy rfl, hd.preimage _⟩

/-- The basic neighbourhood of the twin over a path-connected set is path connected.
-/
theorem isPathConnected_twinNbhd (H : Hyp p A) {V : Set R} (hpV : p ∈ V)
    (hV : IsPathConnected V) : IsPathConnected (twinNbhd p A V) := by
  refine ⟨twin, mem_insert _ _, fun {y} hy ↦ ?_⟩
  rcases hy with rfl | ⟨x, ⟨hxV, hxA⟩, rfl⟩
  · exact JoinedIn.refl (mem_insert _ _)
  have hxp : x ≠ p := fun h ↦ H.notMem (h ▸ hxA)
  obtain ⟨δ, hδ⟩ := hV.joinedIn x hxV p hpV
  let γ : unitInterval → (insert p A : Set R) := fun s ↦ retractHalf p A (δ s)
  have hγ : Continuous γ := (continuous_retractHalf H).comp δ.continuous
  refine (joinedIn_of_map (γ := fun s ↦ lift (γ s)) (continuous_lift.comp hγ) ?_ ?_ ?_).symm
  · have : (γ 0).val = x := by
      simp only [γ, δ.source, retractHalf_of_mem (mem_insert_of_mem p hxA)]
    rw [lift_of_ne (this ▸ hxp), this]
  · have : (γ 1).val = p := by
      simp only [γ, δ.target, retractHalf_of_mem (mem_insert p A)]
    exact lift_of_eq this
  · intro s
    by_cases hs : (γ s).val = p
    · rw [lift_of_eq hs]
      exact mem_insert _ _
    · rw [lift_of_ne hs]
      refine mem_insert_of_mem _ ⟨(γ s).val, ⟨?_, mem_A_of_ne hs⟩, rfl⟩
      rcases retractHalf_eq_or (p := p) (A := A) (δ s) with e | e
      · change (retractHalf p A (δ s)).val ∈ V
        rw [e]
        exact hδ s
      · exact (hs e).elim

/-- Local arc connectedness passes from `R` to the new space. -/
theorem locallyArcConnectedSpace [T2Space R] [LocallyArcConnectedSpace R] (H : Hyp p A) :
    LocallyArcConnectedSpace (Space p A) := by
  refine ⟨fun z U hU hz ↦ ?_⟩
  cases z with
  | base r =>
    obtain ⟨W, hW, hrW, hWU, hWa⟩ := LocallyArcConnectedSpace.exists_open r (base ⁻¹' U)
      (hU.preimage (isOpenEmbedding_base H).continuous) hz
    exact ⟨base '' W, (isOpenEmbedding_base H).isOpenMap W hW, mem_image_of_mem base hrW,
      image_subset_iff.mpr hWU,
      (Homeomorph.arcConnectedSpace_iff
        ((isOpenEmbedding_base H).isEmbedding.homeomorphImage W)).mp hWa⟩
  | twin =>
    obtain ⟨W, hW, hWU⟩ := isOpen_induced_iff.mp (isOpen_iff.mp hU).right
    have hpW : p ∈ W := by
      have : (⟨p, mem_insert p A⟩ : (insert p A : Set R)) ∈ lift ⁻¹' U := by
        rw [mem_preimage, lift_of_eq rfl]
        exact hz
      rw [← hWU] at this
      exact this
    obtain ⟨V, hV, hpV, hVW, hVa⟩ := LocallyArcConnectedSpace.exists_open p W hW hpW
    refine ⟨twinNbhd p A V, isOpen_twinNbhd H hV hpV, mem_insert _ _, ?_, ?_⟩
    · rintro _ (rfl | ⟨x, ⟨hxV, hxA⟩, rfl⟩)
      · exact hz
      · have hxp : x ≠ p := fun h ↦ H.notMem (h ▸ hxA)
        have : (⟨x, mem_insert_of_mem p hxA⟩ : (insert p A : Set R)) ∈ lift ⁻¹' U := by
          rw [← hWU]
          exact hVW hxV
        rwa [mem_preimage, lift_of_ne hxp] at this
    · have := t2Space_twinNbhd H V
      have hVp : IsPathConnected V := by
        have := hVa
        have : Nonempty V := ⟨⟨p, hpV⟩⟩
        have : PathConnectedSpace V := PathPreconnectedSpace.pathConnectedSpace
        exact isPathConnected_iff_pathConnectedSpace.mpr inferInstance
      have : PathConnectedSpace (twinNbhd p A V) :=
        isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_twinNbhd H hpV hVp)
      have : InjectivelyPathConnectedSpace (twinNbhd p A V) :=
        injectivelyPathConnectedSpace_of_t2_pathPreconnected
      exact .of_injectivelyPathConnectedSpace

/-- The new space is not coherent. -/
theorem not_coherentSpace [T2Space R] [PathConnectedSpace R] (H : Hyp p A) :
    ¬ CoherentSpace (Space p A) := by
  intro hcoh
  have := t1Space H
  obtain ⟨a, ha⟩ := H.nonempty
  have hap : a ≠ p := fun h ↦ H.notMem (h ▸ ha)
  obtain ⟨δ⟩ := PathConnectedSpace.joined a p
  let γ : unitInterval → (insert p A : Set R) := fun s ↦ retractHalf p A (δ s)
  have hγ : Continuous γ := (continuous_retractHalf H).comp δ.continuous
  let K : Set R := range fun s ↦ (γ s).val
  have hKc : IsConnected K := isConnected_range (continuous_subtypeVal.comp hγ)
  have haK : a ∈ K := ⟨0, by simp [γ, retractHalf_of_mem (mem_insert_of_mem p ha)]⟩
  have hpK : p ∈ K := ⟨1, by simp [γ, retractHalf_of_mem (mem_insert p A)]⟩
  have hcl : p ∈ closure (K \ {p}) := by
    by_contra hn
    obtain ⟨x, hxK, hxu, hxv⟩ := hKc.isPreconnected _ _ isClosed_closure.isOpen_compl
      isOpen_compl_singleton (fun x _ ↦ by
        by_cases hx : x = p
        · exact Or.inl (hx ▸ hn)
        · exact Or.inr hx) ⟨p, hpK, hn⟩ ⟨a, haK, hap⟩
    exact hxu (subset_closure ⟨hxK, hxv⟩)
  let K₁ : Set (Space p A) := range fun s ↦ base (γ s).val
  let K₂ : Set (Space p A) := range fun s ↦ lift (γ s)
  have hK₁ : IsCompact K₁ :=
    isCompact_range (continuous_base.comp (continuous_subtypeVal.comp hγ))
  have hK₂ : IsCompact K₂ := isCompact_range (continuous_lift.comp hγ)
  have hint := hcoh.isCompact_inter K₁ K₂ hK₁ (CoherentTotallyDisconnected.isSaturated_of_t1 _)
    hK₂ (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  have himg : toBase '' (K₁ ∩ K₂) = K \ {p} := by
    ext x
    constructor
    · rintro ⟨_, ⟨⟨s, rfl⟩, t, ht⟩, rfl⟩
      change lift (γ t) = base (γ s).val at ht
      by_cases hp : (γ t).val = p
      · rw [lift_of_eq hp] at ht
        exact nomatch ht
      · rw [lift_of_ne hp] at ht
        refine ⟨⟨s, rfl⟩, ?_⟩
        change toBase (base (γ s).val) ≠ p
        rw [← base_injective ht]
        exact hp
    · rintro ⟨⟨s, rfl⟩, hx⟩
      exact ⟨base (γ s).val, ⟨⟨s, rfl⟩, s, lift_of_ne hx⟩, rfl⟩
  have hclosed : IsClosed (K \ {p}) := by
    rw [← himg]
    exact (hint.image continuous_toBase).isClosed
  exact (hclosed.closure_eq ▸ hcl).right rfl

end TopologyByExample.HalfDouble
