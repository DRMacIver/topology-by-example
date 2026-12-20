/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Bridge
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# An open cover of the bridge

On an arm, retract the interval to the attached endpoint. In a neighbourhood of the
midpoint, move the two interval coordinates towards their free tips.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotBridge

open WedgeAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {a : X} {b : Y}

open ContinuousMap

/-- Contract each arm onto its original factor. -/
theorem arm_paths (a : X) :
    ∃ F : Arm a → C(I, Arm a), Continuous F ∧ (∀ z, F z 0 = z) ∧
      ∀ z, F z 1 = inl (retractLeft z) := by
  let f : C(X × I, Arm a) := ⟨fun p ↦ inl p.1, WedgeAt.continuous_inl.comp continuous_fst⟩
  let g : C(I × I, Arm a) :=
    ⟨fun p ↦ inr (min (σ p.2) p.1),
      WedgeAt.continuous_inr.comp ((unitInterval.continuous_symm.comp continuous_snd).min
        continuous_fst)⟩
  have he : f.curry a = g.curry 0 := by
    ext t
    change inl a = inr (min (σ t) (0 : I))
    rw [min_eq_right unitInterval.nonneg', inl_base, inr_base]
  refine ⟨paste f.curry g.curry, continuous_paste f.curry.continuous g.curry.continuous he,
    fun y ↦ ?_, fun y ↦ ?_⟩
  · have hy : y ∈ range inl ∪ range inr := range_inl_union_range_inr.symm.subset (mem_univ y)
    rcases hy with ⟨x, rfl⟩ | ⟨u, rfl⟩
    · rw [paste_inl]
      rfl
    · rw [paste_inr _ _ he]
      change inr (min (σ 0) u) = inr u
      rw [unitInterval.symm_zero, min_eq_right unitInterval.le_one']
  · have hy : y ∈ range inl ∪ range inr := range_inl_union_range_inr.symm.subset (mem_univ y)
    rcases hy with ⟨x, rfl⟩ | ⟨u, rfl⟩
    · rw [paste_inl]
      change inl x = inl (retractLeft (inl x))
      rw [retractLeft_inl]
    · rw [paste_inr _ _ he]
      change inr (min (σ 1) u) = inl (retractLeft (inr u))
      rw [unitInterval.symm_one, min_eq_left unitInterval.nonneg', retractLeft_inr,
        inl_base, inr_base]

private def slide (a : X) : C(Arm a × I, Arm a) :=
  ⟨fun p ↦ inr (max p.2 (retractRight p.1)),
    WedgeAt.continuous_inr.comp (continuous_snd.max
      (continuous_retractRight.comp continuous_fst))⟩

private theorem slide_tip (a : X) (t : I) : slide a (tip a, t) = tip a := by
  change inr (max t (retractRight (inr (1 : I)))) = tip a
  rw [retractRight_inr, max_eq_right unitInterval.le_one']
  rfl

private theorem slide_one (a : X) (x : Arm a) : slide a (x, 1) = tip a := by
  change inr (max 1 (retractRight x)) = tip a
  rw [max_eq_left unitInterval.le_one']
  rfl

private theorem slide_zero {x : Arm a} (hx : x ∉ range inl) : slide a (x, 0) = x := by
  obtain ⟨u, rfl⟩ := (WedgeAt.range_inl_union_range_inr.symm.subset (mem_univ x)).resolve_left hx
  change inr (max 0 (retractRight (inr u))) = inr u
  rw [retractRight_inr, max_eq_right unitInterval.nonneg']

private theorem tip_nhds (a : X) : (range inl)ᶜ ∈ 𝓝 (tip a) := by
  refine (isClosedEmbedding_inl (x₀ := a) (y₀ := (0 : I)) isClosed_singleton).isClosed_range
    |>.isOpen_compl.mem_nhds ?_
  rintro ⟨x, hx⟩
  exact one_ne_zero (inl_eq_inr_iff.mp hx).2

/-- Each arm is homotopy equivalent to its original factor. -/
def armEquiv (a : X) : Arm a ≃ₕ X where
  toFun := ⟨retractLeft, continuous_retractLeft⟩
  invFun := ⟨inl, WedgeAt.continuous_inl⟩
  left_inv := by
    obtain ⟨F, hF, h₀, h₁⟩ := arm_paths a
    exact Homotopic.symm ⟨{ toFun := fun p ↦ F p.2 p.1
                            continuous_toFun := (hF.comp continuous_snd).eval continuous_fst
                            map_zero_left := h₀
                            map_one_left := h₁ }⟩
  right_inv := by
    have he : ((⟨retractLeft, continuous_retractLeft⟩ : C(Arm a, X)).comp
        ⟨inl, WedgeAt.continuous_inl⟩) = ContinuousMap.id X := ContinuousMap.ext retractLeft_inl
    exact he ▸ Homotopic.refl _

private structure Motion (a : X) (U : Set (Arm a)) where
  run : C(Arm a × I, Arm a)
  fixed : ∀ t, run (tip a, t) = tip a
  start : ∀ x ∈ U, run (x, 0) = x
  stays : ∀ x ∈ U, ∀ t, run (x, t) ∈ U

private def hold (a : X) : Motion a univ where
  run := ⟨Prod.fst, continuous_fst⟩
  fixed := fun _ ↦ rfl
  start := fun _ _ ↦ rfl
  stays := fun _ _ _ ↦ trivial

/-- The open interval collar at the free end of an arm. -/
def collar (a : X) : Set (Arm a) := (range inl)ᶜ

private def move (a : X) : Motion a (collar a) where
  run := slide a
  fixed := slide_tip a
  start := fun _ hx ↦ slide_zero hx
  stays := by
    intro x hx t
    obtain ⟨u, rfl⟩ := (WedgeAt.range_inl_union_range_inr.symm.subset
      (mem_univ x)).resolve_left hx
    rintro ⟨y, hy⟩
    have h := (inl_eq_inr_iff.mp hy).2
    rw [retractRight_inr] at h
    have hu : u = 0 := le_antisymm ((le_max_right t u).trans h.le) unitInterval.nonneg'
    exact hx ⟨a, inl_eq_inr_iff.mpr ⟨rfl, hu⟩⟩

private def region (U : Set (Arm a)) (V : Set (Arm b)) : Set (Space a b) :=
  (retractLeft ⁻¹' U) ∩ (retractRight ⁻¹' V)

private theorem deform {U : Set (Arm a)} {V : Set (Arm b)}
    (m : Motion a U) (n : Motion b V) (G : C(↥(region U V), ↥(region U V)))
    (hl : ∀ z, m.run (retractLeft z.val, 1) = retractLeft (G z).val)
    (hr : ∀ z, n.run (retractRight z.val, 1) = retractRight (G z).val) :
    G.Homotopic (ContinuousMap.id _) := by
  let f : C(Arm a × I, Space a b) :=
    ⟨fun p ↦ inl (m.run p), WedgeAt.continuous_inl.comp m.run.continuous⟩
  let g : C(Arm b × I, Space a b) :=
    ⟨fun p ↦ inr (n.run p), WedgeAt.continuous_inr.comp n.run.continuous⟩
  have he : f.curry (tip a) = g.curry (tip b) := by
    ext t
    change inl (m.run (tip a, t)) = inr (n.run (tip b, t))
    rw [m.fixed, n.fixed, inl_base, inr_base]
  let F : Space a b → C(I, Space a b) := paste f.curry g.curry
  have hF : Continuous F := continuous_paste f.curry.continuous g.curry.continuous he
  have hc (z : Space a b) : z ∈ range inl ∪ range inr :=
    range_inl_union_range_inr.symm.subset (mem_univ z)
  have coords (z : Space a b) (t : I) :
      retractLeft (F z t) = m.run (retractLeft z, t) ∧
      retractRight (F z t) = n.run (retractRight z, t) := by
    rcases hc z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · rw [show F (inl x) t = inl (m.run (x, t)) from congrFun
        (congrArg DFunLike.coe (paste_inl f.curry g.curry x)) t]
      simp only [retractLeft_inl, retractRight_inl, n.fixed, and_self]
    · rw [show F (inr y) t = inr (n.run (y, t)) from congrFun
        (congrArg DFunLike.coe (paste_inr f.curry g.curry he y)) t]
      simp only [retractLeft_inr, retractRight_inr, m.fixed, and_self]
  have stays (p : I × region U V) : F p.2.val p.1 ∈ region U V := by
    simp only [region, mem_inter_iff, mem_preimage, (coords _ _).1, (coords _ _).2]
    exact ⟨m.stays _ p.2.property.1 _, n.stays _ p.2.property.2 _⟩
  refine Homotopic.symm ⟨{ toFun := fun p ↦ ⟨_, stays p⟩
                           continuous_toFun := ((hF.comp
                             (continuous_subtypeVal.comp continuous_snd)).eval
                               continuous_fst).subtype_mk _
                           map_zero_left := ?_
                           map_one_left := ?_ }⟩
  · exact fun z ↦ Subtype.ext (eq_of_coordinates
      ((coords z.val 0).1.trans (m.start _ z.property.1))
      ((coords z.val 0).2.trans (n.start _ z.property.2)))
  · exact fun z ↦ Subtype.ext (eq_of_coordinates
      ((coords z.val 1).1.trans (hl z)) ((coords z.val 1).2.trans (hr z)))

/-- The left arm enlarged by the opposite open collar. -/
def leftOpen (a : X) (b : Y) : Set (Space a b) := region univ (collar b)

/-- The right arm enlarged by the opposite open collar. -/
def rightOpen (a : X) (b : Y) : Set (Space a b) := region (collar a) univ

private theorem open_collar (a : X) : IsOpen (collar a) :=
  (isClosedEmbedding_inl (x₀ := a) (y₀ := (0 : I)) isClosed_singleton).isClosed_range.isOpen_compl

/-- The left enlarged arm is open. -/
theorem open_left (a : X) (b : Y) : IsOpen (leftOpen a b) :=
  isOpen_univ.inter ((open_collar b).preimage continuous_retractRight)

/-- The right enlarged arm is open. -/
theorem open_right (a : X) (b : Y) : IsOpen (rightOpen a b) :=
  ((open_collar a).preimage continuous_retractLeft).inter isOpen_univ

omit [TopologicalSpace X] in
private theorem left_mem (b : Y) (x : Arm a) : inl x ∈ leftOpen a b :=
  ⟨trivial, show retractRight (inl x) ∈ collar b by
    rw [retractRight_inl]; exact mem_of_mem_nhds (tip_nhds b)⟩

omit [TopologicalSpace Y] in
private theorem right_mem (a : X) (y : Arm b) : inr y ∈ rightOpen a b :=
  ⟨show retractLeft (inr y) ∈ collar a by
    rw [retractLeft_inr]; exact mem_of_mem_nhds (tip_nhds a), trivial⟩

/-- Enlarged arms cover the bridge. -/
theorem open_cover (a : X) (b : Y) : leftOpen a b ∪ rightOpen a b = univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  have hz : z ∈ range inl ∪ range inr := range_inl_union_range_inr.symm.subset (mem_univ z)
  rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · exact Or.inl (left_mem b x)
  · exact Or.inr (right_mem a y)

/-- The overlap contains the midpoint. -/
theorem midpoint_mem (a : X) (b : Y) : glue ∈ leftOpen a b ∩ rightOpen a b :=
  ⟨by simpa only [inl_base] using left_mem b (tip a),
    by simpa only [inr_base] using right_mem a (tip b)⟩

/-- The enlarged left arm retracts by deformation onto the original left factor. -/
def leftEquiv (a : X) (b : Y) : ↥(leftOpen a b) ≃ₕ X := by
  let r : C(↥(leftOpen a b), Arm a) :=
    ⟨fun z ↦ retractLeft z.val, continuous_retractLeft.comp continuous_subtypeVal⟩
  let i : C(Arm a, ↥(leftOpen a b)) :=
    ⟨fun x ↦ ⟨inl x, left_mem b x⟩, WedgeAt.continuous_inl.subtype_mk _⟩
  have he : r.comp i = ContinuousMap.id _ := ContinuousMap.ext retractLeft_inl
  refine ContinuousMap.HomotopyEquiv.trans (Y := Arm a) ⟨r, i, ?_, by rw [he]⟩ (armEquiv a)
  refine deform (hold a) (move b) (i.comp r) (fun z ↦ ?_) (fun z ↦ ?_)
  · exact (retractLeft_inl _).symm
  · exact (slide_one b _).trans (retractRight_inl _).symm

/-- The enlarged right arm retracts by deformation onto the original right factor. -/
def rightEquiv (a : X) (b : Y) : ↥(rightOpen a b) ≃ₕ Y := by
  let r : C(↥(rightOpen a b), Arm b) :=
    ⟨fun z ↦ retractRight z.val, continuous_retractRight.comp continuous_subtypeVal⟩
  let i : C(Arm b, ↥(rightOpen a b)) :=
    ⟨fun y ↦ ⟨inr y, right_mem a y⟩, WedgeAt.continuous_inr.subtype_mk _⟩
  have he : r.comp i = ContinuousMap.id _ := ContinuousMap.ext retractRight_inr
  refine ContinuousMap.HomotopyEquiv.trans (Y := Arm b) ⟨r, i, ?_, by rw [he]⟩ (armEquiv b)
  refine deform (move a) (hold b) (i.comp r) (fun z ↦ ?_) (fun z ↦ ?_)
  · exact (slide_one a _).trans (retractLeft_inr _).symm
  · exact (retractRight_inr _).symm

/-- Both interval collars together contract to the midpoint. -/
theorem overlap_contractible (a : X) (b : Y) :
    ContractibleSpace (leftOpen a b ∩ rightOpen a b : Set (Space a b)) := by
  have he : leftOpen a b ∩ rightOpen a b = region (collar a) (collar b) := by
    ext z
    exact ⟨fun h ↦ ⟨h.2.1, h.1.2⟩, fun h ↦ ⟨⟨trivial, h.2⟩, ⟨h.1, trivial⟩⟩⟩
  rw [he, contractible_iff_id_nullhomotopic]
  refine ⟨⟨glue, he.subset (midpoint_mem a b)⟩, Homotopic.symm ?_⟩
  exact deform (move a) (move b) _ (fun _ ↦ slide_one a _) (fun _ ↦ slide_one b _)

end TopologyByExample.PilotBridge
