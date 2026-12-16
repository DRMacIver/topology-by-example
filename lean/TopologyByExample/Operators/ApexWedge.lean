/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionPoint
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Gluing along a family of apexes

After deleting a large set of apexes, retract one summand onto the surviving
apexes. The resulting map to the other summand has totally disconnected fibres.
This makes every nondegenerate connected subset meet a large set of apexes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Function

namespace TopologyByExample

variable {I X Y : Type*}

/-- The final-topology union identifying corresponding points of two indexed families. -/
inductive ApexWedge (a : I → X) (b : I → Y)
  | left (x : X)
  | extra (y : Y) (hy : y ∉ range b)

namespace ApexWedge

variable {a : I → X} {b : I → Y}

open Classical in
/-- The second inclusion, sending a marked point to the corresponding first point. -/
def right (y : Y) : ApexWedge a b :=
  if h : y ∈ range b then left (a h.choose) else extra y h

theorem glue (hb : Injective b) (i : I) : (right (b i) : ApexWedge a b) = left (a i) := by
  rw [right, dite_eq_left (show b i ∈ range b from ⟨i, rfl⟩)]
  exact congrArg (left ∘ a) (hb (Exists.choose_spec (show b i ∈ range b from ⟨i, rfl⟩)))

theorem cover : (range left ∪ range right : Set (ApexWedge a b)) = univ := by
  apply eq_univ_of_forall
  rintro (x | ⟨y, hy⟩)
  · exact Or.inl ⟨x, rfl⟩
  · exact Or.inr ⟨y, by rw [right, dite_eq_right hy]⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (ApexWedge a b) where
  IsOpen s := IsOpen (left ⁻¹' s) ∧ IsOpen (right ⁻¹' s)
  isOpen_univ := ⟨isOpen_univ, isOpen_univ⟩
  isOpen_inter _ _ hs ht := ⟨hs.1.inter ht.1, hs.2.inter ht.2⟩
  isOpen_sUnion S hS := by
    rw [preimage_sUnion, preimage_sUnion]
    exact ⟨isOpen_biUnion fun s hs ↦ (hS s hs).1, isOpen_biUnion fun s hs ↦ (hS s hs).2⟩

theorem open_iff {s : Set (ApexWedge a b)} :
    IsOpen s ↔ IsOpen (left ⁻¹' s) ∧ IsOpen (right ⁻¹' s) := Iff.rfl

theorem continuous_left : Continuous (left : X → ApexWedge a b) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

theorem continuous_right : Continuous (right : Y → ApexWedge a b) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).2

theorem preconnected [PreconnectedSpace X] [PreconnectedSpace Y] [Nonempty I]
    (hb : Injective b) : PreconnectedSpace (ApexWedge a b) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  rw [preconnectedSpace_iff_univ, ← cover]
  exact IsPreconnected.union (left (a i)) ⟨_, rfl⟩ ⟨_, glue hb i⟩
    (isPreconnected_range continuous_left) (isPreconnected_range continuous_right)

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem cross (hb : Injective b) (x : X) (y : Y) :
    (left x : ApexWedge a b) = right y ↔ ∃ i, a i = x ∧ b i = y := by
  constructor
  · by_cases h : y ∈ range b
    · obtain ⟨i, rfl⟩ := h
      rw [glue hb]
      exact fun e ↦ ⟨i, (left.inj e).symm, rfl⟩
    · rw [right, dite_eq_right h]
      exact fun e ↦ nomatch e
  · rintro ⟨i, rfl, rfl⟩
    exact (glue hb i).symm

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem right_injective (ha : Injective a) (hb : Injective b) :
    Injective (right : Y → ApexWedge a b) := by
  intro y z e
  by_cases h : y ∈ range b
  · obtain ⟨i, rfl⟩ := h
    rw [glue hb] at e
    obtain ⟨j, hj, rfl⟩ := (cross hb _ _).mp e
    rw [ha hj]
  · by_cases k : z ∈ range b
    · obtain ⟨i, rfl⟩ := k
      rw [glue hb] at e
      obtain ⟨j, _, hj⟩ := (cross hb _ _).mp e.symm
      exact (h ⟨j, hj⟩).elim
    · rw [right, dite_eq_right h, right, dite_eq_right k] at e
      exact (extra.inj e)

theorem closed_left (hb : Injective b) (h : ∀ s, IsClosed (b '' s)) :
    IsClosedEmbedding (left : X → ApexWedge a b) := by
  refine .of_continuous_injective_isClosedMap continuous_left (fun _ _ ↦ left.inj) ?_
  intro s hs
  have e : (right ⁻¹' (left '' s : Set (ApexWedge a b))) = b '' (a ⁻¹' s) := by
    ext y
    simp only [mem_preimage, mem_image, cross hb]
    grind
  rw [← isOpen_compl_iff, open_iff, preimage_compl, preimage_compl, e,
    preimage_image_eq _ (show Injective (left : X → ApexWedge a b) from fun _ _ ↦ left.inj)]
  exact ⟨hs.isOpen_compl, (h _).isOpen_compl⟩

theorem closed_right (ha : Injective a) (hb : Injective b) (h : ∀ s, IsClosed (a '' s)) :
    IsClosedEmbedding (right : Y → ApexWedge a b) := by
  refine .of_continuous_injective_isClosedMap continuous_right (right_injective ha hb) ?_
  intro s hs
  have e : (left ⁻¹' (right '' s : Set (ApexWedge a b))) = a '' (b ⁻¹' s) := by
    ext x
    simp only [mem_preimage, mem_image, eq_comm (a := right _), cross hb]
    grind
  rw [← isOpen_compl_iff, open_iff, preimage_compl, preimage_compl, e,
    preimage_image_eq _ (right_injective ha hb)]
  exact ⟨(h _).isOpen_compl, hs.isOpen_compl⟩

private def project (f : Y → X) : ApexWedge a b → X
  | left x => x
  | extra y _ => f y

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem project_right {f : Y → X} (hf : ∀ i, f (b i) = a i) :
    (project f : ApexWedge a b → X) ∘ right = f := by
  funext y
  rw [comp_apply, right]
  split
  · rename_i h
    exact (hf h.choose).symm.trans (congrArg f h.choose_spec)
  · rfl

/-- If one punctured summand retracts onto the remaining marked points, the
punctured union is totally disconnected whenever both punctured summands are. -/
theorem disconnected (ha : Injective a) (hb : Injective b)
    (hA : ∀ s, IsClosed (a '' s)) (hB : ∀ s, IsClosed (b '' s))
    {D : Set I} (hx : IsTotallyDisconnected (a '' D)ᶜ)
    (hy : IsTotallyDisconnected (b '' D)ᶜ)
    (f : Y → X) (hf : ∀ i, f (b i) = a i) (hc : ContinuousOn f (b '' D)ᶜ)
    (hr : MapsTo f (b '' D)ᶜ (a '' Dᶜ)) :
    IsTotallyDisconnected (((left ∘ a) '' D : Set (ApexWedge a b)))ᶜ := by
  let S : Set (ApexWedge a b) := ((left ∘ a) '' D)ᶜ
  let p : ApexWedge a b → X := project f
  have pr : p ∘ right = f := project_right hf
  have pl : p ∘ left = id := rfl
  have l : left ⁻¹' S = (a '' D)ᶜ := by
    unfold S
    rw [preimage_compl, image_comp, preimage_image_eq _ (closed_left hb hB).injective]
  have r : right ⁻¹' S = (b '' D)ᶜ := by
    have e : (left ∘ a : I → ApexWedge a b) = right ∘ b := funext fun i ↦ (glue hb i).symm
    unfold S
    rw [e, preimage_compl, image_comp, preimage_image_eq _ (right_injective ha hb)]
  have cp : ContinuousOn p S := by
    have ho : IsOpen S := open_iff.mpr (by rw [l, r]; exact
      ⟨(hA D).isOpen_compl, (hB D).isOpen_compl⟩)
    apply (continuousOn_open_iff ho).mpr
    intro V hV
    rw [open_iff, preimage_inter, preimage_inter, l, r, ← preimage_comp, ← preimage_comp, pl, pr]
    exact ⟨(hA D).isOpen_compl.inter hV, hc.isOpen_inter_preimage (hB D).isOpen_compl hV⟩
  have maps : MapsTo p S (a '' D)ᶜ := by
    intro z hz
    rcases (show z ∈ (range left ∪ range right : Set (ApexWedge a b)) by rw [cover]; trivial)
      with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact (show x ∈ left ⁻¹' S from hz) |> fun h ↦ l ▸ h
    · rw [show p (right y) = f y from congrFun pr y]
      obtain ⟨i, hi, e⟩ := hr (show y ∈ (b '' D)ᶜ by rw [← r]; exact hz)
      rintro ⟨j, hj, ej⟩
      exact hi (ha (ej.trans e.symm) ▸ hj)
  intro C hC hconn
  have one := hx _ (maps.image_subset.trans' (image_mono hC)) (hconn.image p (cp.mono hC))
  by_cases h : C ⊆ range right
  · have hp := (closed_right ha hb hA).isInducing.isPreconnected_image
      (s := right ⁻¹' C)
    rw [image_preimage_eq_of_subset h] at hp
    have sub : right ⁻¹' C ⊆ (b '' D)ᶜ := by rw [← r]; exact preimage_mono hC
    rw [← image_preimage_eq_of_subset h]
    exact
      (hy _ sub (hp.mp hconn)).image right
  obtain ⟨z, hz, hn⟩ := not_subset.mp h
  have neq : p z ∉ range a := by
    rintro ⟨i, hi⟩
    cases z with
    | left x => exact hn ⟨b i, (glue hb i).trans (congrArg left hi)⟩
    | extra y h => exact hn ⟨y, by rw [right, dite_eq_right h]⟩
  have eq : ∀ u ∈ C, u = left (p z) := by
    intro u hu
    have e : p u = p z := one (mem_image_of_mem _ hu) (mem_image_of_mem _ hz)
    rcases (show u ∈ (range left ∪ range right : Set (ApexWedge a b)) by rw [cover]; trivial)
      with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact congrArg left e
    · rw [show p (right y) = f y from congrFun pr y] at e
      obtain ⟨i, _, hi⟩ := hr (show y ∈ (b '' D)ᶜ by rw [← r]; exact hC hu)
      exact (neq ⟨i, hi.trans e⟩).elim
  exact fun u hu v hv ↦ (eq u hu).trans (eq v hv).symm

/-- Large deletions disperse both summands. It suffices that one side can
continuously label its remainder by the surviving indices, fixing their labels.
The distinguished index lets us always leave at least one apex. -/
theorem biconnected [PreconnectedSpace X] [PreconnectedSpace Y]
    (ha : Injective a) (hb : Injective b)
    (hA : ∀ s, IsClosed (a '' s)) (hB : ∀ s, IsClosed (b '' s))
    (U : Ultrafilter I) (i₀ : I) (hu : {i₀}ᶜ ∈ U)
    (hx : ∀ D ∈ U, IsTotallyDisconnected (a '' D)ᶜ)
    (hy : ∀ D ∈ U, IsTotallyDisconnected (b '' D)ᶜ)
    (label : ∀ D ∈ U, i₀ ∉ D → ∃ f : Y → X, (∀ i, f (b i) = a i) ∧
      ContinuousOn f (b '' D)ᶜ ∧ MapsTo f (b '' D)ᶜ (a '' Dᶜ)) :
    BiconnectedSpace (ApexWedge a b) := by
  let : Nonempty I := ⟨i₀⟩
  let : PreconnectedSpace (ApexWedge a b) := preconnected hb
  have large {C : Set (ApexWedge a b)} (hc : IsPreconnected C) (hn : ¬C.Subsingleton) :
      {i | left (a i) ∈ C} ∈ U := by
    by_contra h
    let D := {i | left (a i) ∈ C}ᶜ ∩ {i₀}ᶜ
    have hd : D ∈ U := U.inter_mem ((U.mem_or_compl_mem _).resolve_left h) hu
    obtain ⟨f, hf, hcont, hmaps⟩ := label D hd (fun h ↦ h.2 rfl)
    apply hn
    apply disconnected ha hb hA hB (hx D hd) (hy D hd) f hf hcont hmaps C _ hc
    rintro z hz ⟨i, hi, rfl⟩
    exact hi.1 hz
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra h
  push Not at h
  obtain ⟨i, hi, hj⟩ := U.nonempty_of_mem (U.inter_mem
    (large hS h.1.not_subsingleton) (large hT h.2.not_subsingleton))
  exact disjoint_left.mp hdisj hi hj

end ApexWedge
end TopologyByExample
