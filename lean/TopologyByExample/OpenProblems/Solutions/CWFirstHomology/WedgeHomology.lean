/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CWFirstHomology.WedgeBasic
import TopologyByExample.Theorems.CWComplexOperators

/-!
# Rational acyclicity of a wedge with contractible coordinate neighborhoods

An open cover of the wedge is obtained by enlarging each summand by a contractible
neighborhood of the opposite basepoint. The added neighborhoods retract to their
basepoints, and their wedge is contractible. Mayer–Vietoris then gives vanishing
of positive-degree rational homology when both summands are rationally acyclic.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Function Set Topology
open scoped unitInterval

universe u

namespace TopologyByExample

namespace WedgeAt

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
variable {x : X} {y : Y}

private abbrev wedgeRegion (x : X) (y : Y) (A : Set X) (B : Set Y) : Set (WedgeAt X Y x y) :=
  (retractLeft ⁻¹' A) ∩ (retractRight ⁻¹' B)

private def regionInl {A : Set X} {B : Set Y} (hy : y ∈ B) :
    C(A, wedgeRegion x y A B) := by
  refine ⟨fun (a : A) ↦ ⟨inl (x₀ := x) (y₀ := y) a.val, ?_⟩, ?_⟩
  · change retractLeft (inl (x₀ := x) (y₀ := y) a.val) ∈ A ∧
      retractRight (inl (x₀ := x) (y₀ := y) a.val) ∈ B
    rw [retractLeft_inl, retractRight_inl]
    exact ⟨a.property, hy⟩
  · exact (continuous_inl.comp continuous_subtypeVal).subtype_mk _

private def regionInr {A : Set X} {B : Set Y} (hx : x ∈ A) :
    C(B, wedgeRegion x y A B) := by
  refine ⟨fun (b : B) ↦ ⟨inr (x₀ := x) (y₀ := y) b.val, ?_⟩, ?_⟩
  · change retractLeft (inr (x₀ := x) (y₀ := y) b.val) ∈ A ∧
      retractRight (inr (x₀ := x) (y₀ := y) b.val) ∈ B
    rw [retractLeft_inr, retractRight_inr]
    exact ⟨hx, b.property⟩
  · exact (continuous_inr.comp continuous_subtypeVal).subtype_mk _

private def regionLeft {A : Set X} {B : Set Y} : C(wedgeRegion x y A B, A) :=
  ⟨fun z ↦ ⟨retractLeft z.val, z.property.1⟩,
   continuous_retractLeft.comp continuous_subtypeVal |>.subtype_mk _⟩

private def regionRight {A : Set X} {B : Set Y} : C(wedgeRegion x y A B, B) :=
  ⟨fun z ↦ ⟨retractRight z.val, z.property.2⟩,
   continuous_retractRight.comp continuous_subtypeVal |>.subtype_mk _⟩

private theorem regionInl_or_inr {A : Set X} {B : Set Y} (hx : x ∈ A) (hy : y ∈ B)
    (z : wedgeRegion x y A B) :
    (∃ a : A, regionInl hy a = z) ∨ (∃ b : B, regionInr hx b = z) := by
  have hz : z.val ∈ range (inl (x₀ := x) (y₀ := y)) ∪ range inr := by
    rw [range_inl_union_range_inr]; trivial
  rcases hz with ⟨a, ha⟩ | ⟨b, hb⟩
  · have haA := z.property.1
    rw [mem_preimage, ← ha, retractLeft_inl] at haA
    exact Or.inl ⟨⟨a, haA⟩, Subtype.ext ha⟩
  · have hbB := z.property.2
    rw [mem_preimage, ← hb, retractRight_inr] at hbB
    exact Or.inr ⟨⟨b, hbB⟩, Subtype.ext hb⟩

private def regionGlue {A : Set X} {B : Set Y} (hx : x ∈ A) (hy : y ∈ B) :
    wedgeRegion x y A B := regionInl hy ⟨x, hx⟩

private theorem regionInr_base {A : Set X} {B : Set Y} (hx : x ∈ A) (hy : y ∈ B) :
    regionInr hx ⟨y, hy⟩ = regionGlue hx hy :=
  Subtype.ext (inr_base.trans inl_base.symm)

private def regionPaste [T1Space X] [T1Space Y]
    {A : Set X} {B : Set Y} {Z : Type*} [TopologicalSpace Z]
    (hx : x ∈ A) (hy : y ∈ B) (F : C(I × A, Z)) (G : C(I × B, Z))
    (H : ∀ t : I, F (t, ⟨x, hx⟩) = G (t, ⟨y, hy⟩)) :
    C(I × wedgeRegion x y A B, Z) := by
  classical
  let L : Set (I × wedgeRegion x y A B) :=
    (fun p ↦ p.2.val) ⁻¹' range (inl (x₀ := x) (y₀ := y))
  let R : Set (I × wedgeRegion x y A B) :=
    (fun p ↦ p.2.val) ⁻¹' range (inr (x₀ := x) (y₀ := y))
  let f := fun p : I × wedgeRegion x y A B ↦ F (p.1, regionLeft p.2)
  let g := fun p : I × wedgeRegion x y A B ↦ G (p.1, regionRight p.2)
  have hf : Continuous f := F.continuous.comp
    (continuous_fst.prodMk (regionLeft.continuous.comp continuous_snd))
  have hg : Continuous g := G.continuous.comp
    (continuous_fst.prodMk (regionRight.continuous.comp continuous_snd))
  have hL : IsClosed L := (isClosedEmbedding_inl isClosed_singleton).isClosed_range.preimage
    (continuous_subtypeVal.comp continuous_snd)
  have hR : IsClosed R := (isClosedEmbedding_inr isClosed_singleton).isClosed_range.preimage
    (continuous_subtypeVal.comp continuous_snd)
  have hLR : L ∪ R = univ := by
    rw [← preimage_union, range_inl_union_range_inr, preimage_univ]
  let p := L.piecewise f g
  have hfg : ∀ q ∈ L ∩ R, f q = g q := by
    rintro ⟨t, z⟩ ⟨⟨a, ha⟩, ⟨b, hb⟩⟩
    change inl a = z.val at ha
    change inr b = z.val at hb
    obtain ⟨ha0, hb0⟩ := inl_eq_inr_iff.mp (ha.trans hb.symm)
    have hzl : regionLeft z = (⟨x, hx⟩ : A) := Subtype.ext (by
      change retractLeft z.val = x
      rw [← ha, retractLeft_inl, ha0])
    have hzr : regionRight z = (⟨y, hy⟩ : B) := Subtype.ext (by
      change retractRight z.val = y
      rw [← hb, retractRight_inr, hb0])
    simpa only [f, g, hzl, hzr] using H t
  refine ⟨p, ?_⟩
  rw [← continuousOn_univ, ← hLR]
  apply ContinuousOn.union_of_isClosed _ _ hL hR
  · exact hf.continuousOn.congr fun _ h ↦ piecewise_eq_of_mem L f g h
  · refine hg.continuousOn.congr fun q h ↦ ?_
    by_cases h' : q ∈ L
    · exact (piecewise_eq_of_mem L f g h').trans (hfg q ⟨h', h⟩)
    · exact piecewise_eq_of_notMem L f g h'

private theorem regionPaste_inl [T1Space X] [T1Space Y]
    {A : Set X} {B : Set Y} {Z : Type*} [TopologicalSpace Z]
    (hx : x ∈ A) (hy : y ∈ B) (F : C(I × A, Z)) (G : C(I × B, Z))
    (H : ∀ t : I, F (t, ⟨x, hx⟩) = G (t, ⟨y, hy⟩)) (t : I) (a : A) :
    regionPaste hx hy F G H (t, regionInl hy a) = F (t, a) := by
  classical
  unfold regionPaste
  change (if _ then _ else _) = _
  split
  · have ha : regionLeft (regionInl (x := x) hy a) = a := by
      apply Subtype.ext
      exact retractLeft_inl a.val
    change F (t, regionLeft (regionInl hy a)) = F (t, a)
    rw [ha]
  · rename_i h
    exact (h (mem_range_self a.val)).elim

private theorem regionPaste_inr [T1Space X] [T1Space Y]
    {A : Set X} {B : Set Y} {Z : Type*} [TopologicalSpace Z]
    (hx : x ∈ A) (hy : y ∈ B) (F : C(I × A, Z)) (G : C(I × B, Z))
    (H : ∀ t : I, F (t, ⟨x, hx⟩) = G (t, ⟨y, hy⟩)) (t : I) (b : B) :
    regionPaste hx hy F G H (t, regionInr hx b) = G (t, b) := by
  classical
  by_cases h : b.val = y
  · have hb : b = (⟨y, hy⟩ : B) := Subtype.ext h
    rw [hb, regionInr_base]
    exact (regionPaste_inl hx hy F G H t ⟨x, hx⟩).trans (H t)
  · have h' : inr (x₀ := x) (y₀ := y) b.val ∉ range inl :=
      fun ⟨_, he⟩ ↦ h (inl_eq_inr_iff.mp he).2
    unfold regionPaste
    change (if _ then _ else _) = _
    split
    · rename_i hr
      exact (h' hr).elim
    · have hb : regionRight (regionInr (y := y) hx b) = b := by
        apply Subtype.ext
        exact retractRight_inr b.val
      change G (t, regionRight (regionInr hx b)) = G (t, b)
      rw [hb]

private structure PointedContraction {T : Type*} [TopologicalSpace T] (p : T) where
  map : C(I × T, T)
  start : ∀ z, map (0, z) = p
  finish : ∀ z, map (1, z) = z
  fixed : ∀ t, map (t, p) = p

private def chartContraction {T E : Type*} [TopologicalSpace T] [NormedAddCommGroup E]
    [NormedSpace ℝ E] (p : T) (e : T ≃ₜ E) : PointedContraction p where
  map := ⟨fun z ↦ e.symm ((z.1 : ℝ) • e z.2 + (1 - (z.1 : ℝ)) • e p),
    e.symm.continuous.comp
      (((continuous_subtypeVal.comp continuous_fst).smul (e.continuous.comp continuous_snd)).add
        ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).smul
          continuous_const))⟩
  start z := by simp
  finish z := by simp
  fixed t := by
    change e.symm ((t : ℝ) • e p + (1 - (t : ℝ)) • e p) = p
    rw [← add_smul, add_sub_cancel, one_smul, e.symm_apply_apply]

private def regionHomotopyEquivLeft [T1Space X] [T1Space Y]
    {B : Set Y} (hy : y ∈ B) (H : PointedContraction (⟨y, hy⟩ : B)) :
    ContinuousMap.HomotopyEquiv (wedgeRegion x y univ B : Set (WedgeAt X Y x y)) X := by
  let S : Set (WedgeAt X Y x y) := wedgeRegion x y univ B
  let hx : x ∈ (univ : Set X) := mem_univ x
  let i : C(X, S) := (regionInl hy).comp ⟨fun a ↦ ⟨a, mem_univ a⟩, continuous_id.subtype_mk _⟩
  let r : C(S, X) := ⟨fun z ↦ retractLeft z.val, continuous_retractLeft.comp continuous_subtypeVal⟩
  let F : C(I × (univ : Set X), S) := (regionInl hy).comp ⟨Prod.snd, continuous_snd⟩
  let G : C(I × B, S) := (regionInr hx).comp H.map
  have hFG : ∀ t : I, F (t, ⟨x, hx⟩) = G (t, ⟨y, hy⟩) := by
    intro t
    change regionGlue hx hy = regionInr hx (H.map (t, ⟨y, hy⟩))
    rw [H.fixed, regionInr_base]
  refine
    { toFun := r
      invFun := i
      left_inv := ⟨{
        toFun := regionPaste hx hy F G hFG
        continuous_toFun := (regionPaste hx hy F G hFG).continuous
        map_zero_left := ?_
        map_one_left := ?_ }⟩
      right_inv := ?_ }
  · intro z
    rcases regionInl_or_inr hx hy z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · rw [regionPaste_inl]
      exact Subtype.ext (congrArg inl (retractLeft_inl a.val).symm)
    · rw [regionPaste_inr]
      change regionInr hx (H.map (0, b)) = _
      rw [H.start, regionInr_base]
      exact Subtype.ext (congrArg inl (retractLeft_inr b.val).symm)
  · intro z
    rcases regionInl_or_inr hx hy z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · rw [regionPaste_inl]; rfl
    · rw [regionPaste_inr]
      exact congrArg (regionInr hx) (H.finish b)
  · have hr : r.comp i = ContinuousMap.id X := ContinuousMap.ext retractLeft_inl
    rw [hr]

private def regionSwap {A : Set X} {B : Set Y} :
    (wedgeRegion x y A B : Set (WedgeAt X Y x y)) ≃ₜ
      (wedgeRegion y x B A : Set (WedgeAt Y X y x)) :=
  swapHomeomorph.subtype fun z ↦ by
    cases z <;> exact and_comm

private theorem regionContractible [T1Space X] [T1Space Y]
    {A : Set X} {B : Set Y} (hx : x ∈ A) (hy : y ∈ B)
    (HA : PointedContraction (⟨x, hx⟩ : A)) (HB : PointedContraction (⟨y, hy⟩ : B)) :
    ContractibleSpace (wedgeRegion x y A B : Set (WedgeAt X Y x y)) := by
  let S : Set (WedgeAt X Y x y) := wedgeRegion x y A B
  let F : C(I × A, S) := (regionInl hy).comp HA.map
  let G : C(I × B, S) := (regionInr hx).comp HB.map
  have hFG : ∀ t : I, F (t, ⟨x, hx⟩) = G (t, ⟨y, hy⟩) := by
    intro t
    change regionInl hy (HA.map (t, ⟨x, hx⟩)) = regionInr hx (HB.map (t, ⟨y, hy⟩))
    rw [HA.fixed, HB.fixed, regionInr_base]; rfl
  apply (contractible_iff_id_nullhomotopic S).2
  refine ⟨regionGlue hx hy, Nonempty.intro <| ContinuousMap.Homotopy.symm {
    toFun := regionPaste hx hy F G hFG
    continuous_toFun := (regionPaste hx hy F G hFG).continuous
    map_zero_left := ?_
    map_one_left := ?_ }⟩
  · intro z
    rcases regionInl_or_inr hx hy z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · rw [regionPaste_inl]
      exact congrArg (regionInl hy) (HA.start a)
    · rw [regionPaste_inr]
      exact (congrArg (regionInr hx) (HB.start b)).trans (regionInr_base hx hy)
  · intro z
    rcases regionInl_or_inr hx hy z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · rw [regionPaste_inl]
      exact congrArg (regionInl hy) (HA.finish a)
    · rw [regionPaste_inr]
      exact congrArg (regionInr hx) (HB.finish b)

private theorem rationallyAcyclicSpace_of_open_cover {T : Type u} [TopologicalSpace T]
    [PathConnectedSpace T] {U V : Set T} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) [ContractibleSpace (U ∩ V : Set T)]
    (hUA : RationallyAcyclicSpace U) (hVA : RationallyAcyclicSpace V) :
    RationallyAcyclicSpace T := by
  open CWManifolds in
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  have hsurj : Surjective (mayerVietorisOut ℚ U V n) := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    cases m with
    | zero => exact mayerVietorisOut_one_surjective_of_pathConnected_inter ℚ hU hV hUV
    | succ m =>
      intro z
      have : Subsingleton (SingularHomology ℚ (U ∩ V : Set T) (m + 1)) :=
        contractible_singularHomology_subsingleton ℚ (by omega)
      exact (mayerVietoris_exact_right ℚ hU hV hUV (m + 1) z).mp (Subsingleton.elim _ _)
  have := hUA.vanish n hn
  have := hVA.vanish n hn
  exact hsurj.subsingleton

/-- A wedge of rationally acyclic spaces is rationally acyclic if both basepoints
have open neighborhoods homeomorphic to real normed vector spaces. -/
theorem rationallyAcyclicSpace_of_charts [T1Space X] [T1Space Y]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (hX : RationallyAcyclicSpace X) (hY : RationallyAcyclicSpace Y)
    {A : Set X} {B : Set Y} (hA : IsOpen A) (hB : IsOpen B) (hx : x ∈ A) (hy : y ∈ B)
    (eA : A ≃ₜ E) (eB : B ≃ₜ F) : RationallyAcyclicSpace (WedgeAt X Y x y) := by
  let U := wedgeRegion x y univ B
  let V := wedgeRegion x y A univ
  have hU : IsOpen U := isOpen_univ.inter (hB.preimage continuous_retractRight)
  have hV : IsOpen V := (hA.preimage continuous_retractLeft).inter isOpen_univ
  have hUV : U ∪ V = univ := by
    apply eq_univ_of_forall
    intro z
    have hz : z ∈ range (inl (x₀ := x) (y₀ := y)) ∪ range inr := by
      rw [range_inl_union_range_inr]; trivial
    rcases hz with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact Or.inl (by simp [U, wedgeRegion, hy])
    · exact Or.inr (by simp [V, wedgeRegion, hx])
  let cA := chartContraction (⟨x, hx⟩ : A) eA
  let cB := chartContraction (⟨y, hy⟩ : B) eB
  have hI : U ∩ V = wedgeRegion x y A B := by
    simp [U, V, wedgeRegion, inter_comm]
  have : ContractibleSpace (U ∩ V : Set (WedgeAt X Y x y)) :=
    hI ▸ regionContractible hx hy cA cB
  have : PathConnectedSpace X := hX.pathConnected
  have : PathConnectedSpace Y := hY.pathConnected
  have : PathConnectedSpace (WedgeAt X Y x y) :=
    ⟨inferInstance, (pathPreconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩).joined⟩
  exact rationallyAcyclicSpace_of_open_cover hU hV hUV
    ((CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv
      (regionHomotopyEquivLeft (x := x) hy cB)).2 hX)
    ((CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv
      (regionSwap.toHomotopyEquiv.trans (regionHomotopyEquivLeft (x := y) hx cA))).2 hY)

end WedgeAt

namespace CWManifolds

private theorem rp2_has_open_chart (x : RealProjectivePlane) :
    ∃ A : Set RealProjectivePlane, IsOpen A ∧ x ∈ A ∧
      Nonempty (A ≃ₜ EuclideanSpace ℝ (Fin 2)) := by
  let p := rp2OpenUHomeomorph.symm 0
  obtain ⟨f, hf⟩ := realProjectivePlane_homogeneous.out x p.val
  refine ⟨f ⁻¹' rp2OpenU, isOpen_rp2OpenU.preimage f.continuous, ?_, ?_⟩
  · rw [mem_preimage, hf]
    exact p.property
  · exact ⟨(f.subtype fun _ ↦ Iff.rfl).trans rp2OpenUHomeomorph⟩

/-- Two projective planes joined at a point have zero reduced rational homology. -/
theorem realProjectivePlaneWedge_rationallyAcyclic (x y : RealProjectivePlane) :
    RationallyAcyclicSpace (WedgeAt RealProjectivePlane RealProjectivePlane x y) := by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  obtain ⟨A, hA, hx, ⟨eA⟩⟩ := rp2_has_open_chart x
  obtain ⟨B, hB, hy, ⟨eB⟩⟩ := rp2_has_open_chart y
  exact WedgeAt.rationallyAcyclicSpace_of_charts
    realProjectivePlane_rationallyAcyclic realProjectivePlane_rationallyAcyclic hA hB hx hy eA eB

end CWManifolds

end TopologyByExample
