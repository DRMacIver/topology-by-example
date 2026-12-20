/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.PetalsArcs
public import TopologyByExample.Slices.Dispersion.PetalsLocal
import TopologyByExample.Spaces.CWManifoldBase
import Mathlib.Tactic.TypeStar

/-!
# Simple connectedness of the countable bouquet

Enlarge each petal by the same open pointed-contractible neighbourhood
of the root. Each enlarged petal deformation retracts to its petal, and
different enlarged petals intersect exactly in that neighbourhood.
Every loop lies in a finite union of these sets, so the two-set gluing
theorem suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotPetals

open WedgeAt

variable {X : Type*} [TopologicalSpace X]

private theorem union_simple {U V : Set X} (hu : IsOpen U) (hv : IsOpen V)
    (ha : IsSimplyConnected U) (hb : IsSimplyConnected V)
    (hi : IsSimplyConnected (U ∩ V)) : IsSimplyConnected (U ∪ V) := by
  let W := U ∪ V
  let A : Set W := Subtype.val ⁻¹' U
  let B : Set W := Subtype.val ⁻¹' V
  have restrict {S : Set X} (hs : S ⊆ W) (h : IsSimplyConnected S) :
      SimplyConnectedSpace ↥((Subtype.val : W → X) ⁻¹' S) := by
    apply IsSimplyConnected.simplyConnectedSpace
    rw [← IsEmbedding.subtypeVal.isSimplyConnected_image, Subtype.image_preimage_val,
        inter_eq_right.mpr hs]
    exact h
  have : SimplyConnectedSpace A := restrict subset_union_left ha
  have : SimplyConnectedSpace B := restrict subset_union_right hb
  have : SimplyConnectedSpace (A ∩ B : Set W) :=
    restrict (inter_subset_left.trans subset_union_left) hi
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (hu.preimage continuous_subtypeVal) (hv.preimage continuous_subtypeVal)
    (eq_univ_of_forall fun x : W ↦ x.property)

/-- Open simply connected sets with a common simply connected pairwise
intersection cover a simply connected space. -/
theorem simple_of_common_intersection [PathConnectedSpace X] {A : Set X}
    (ha : IsOpen A) (hc : IsSimplyConnected A) (U : ℕ → Set X) (hu : ∀ i, IsOpen (U i))
    (hs : ∀ i, IsSimplyConnected (U i)) (haU : ∀ i, A ⊆ U i)
    (hi : ∀ i j, i ≠ j → U i ∩ U j ⊆ A) (hcov : ∀ x, ∃ i, x ∈ U i) :
    SimplyConnectedSpace X := by
  let V (s : Finset ℕ) := A ∪ ⋃ i ∈ s, U i
  have hv (s : Finset ℕ) : IsOpen (V s) :=
    ha.union (isOpen_biUnion fun i _ ↦ hu i)
  have hsc (s : Finset ℕ) : IsSimplyConnected (V s) := by
    induction s using Finset.induction_on with
    | empty => simpa [V] using hc
    | @insert i s hn ih =>
      have he : V (insert i s) = U i ∪ V s := by
        simp only [V, Finset.set_biUnion_insert, union_left_comm A (U i)]
      have he' : U i ∩ V s = A := by
        refine Subset.antisymm ?_ fun x hx ↦ ⟨haU i hx, Or.inl hx⟩
        rintro x ⟨hx, h | h⟩
        · exact h
        obtain ⟨j, hj, hx'⟩ := mem_iUnion₂.mp h
        exact hi i j (fun e ↦ hn (e.symm ▸ hj)) ⟨hx, hx'⟩
      rw [he]
      exact union_simple (hu i) (hv s) (hs i) ih (he'.symm ▸ hc)
  refine simply_connected_iff_loops_nullhomotopic.mpr ⟨inferInstance, fun x p ↦ ?_⟩
  obtain ⟨s, hs⟩ := (isCompact_range p.continuous).elim_finite_subcover U hu
    (fun z _ ↦ mem_iUnion.mpr (hcov z))
  obtain ⟨H, _⟩ := (isSimplyConnected_iff_exists_homotopy_refl_forall_mem.mp (hsc s)).2 x p
    (fun t ↦ Or.inr (hs (mem_range_self t)))
  exact ⟨H⟩

variable {o : X} {A : Set (Space o)}

/-- Adding one whole petal to the neighbourhood gives an open set. -/
theorem open_region [T1Space X] (ha : IsOpen A) (ho : root o ∈ A) (i : ℕ) :
    IsOpen (A ∪ range (petal o i)) := by
  have he : A ∪ range (petal o i) = A ∪ petal o i '' {o}ᶜ := by
    refine Subset.antisymm ?_ (union_subset_union_right _ (image_subset_range _ _))
    rintro z (h | ⟨x, rfl⟩)
    · exact Or.inl h
    rcases eq_or_ne x o with rfl | hn
    · exact Or.inl (by rwa [petal_root])
    · exact Or.inr ⟨x, hn, rfl⟩
  rw [he]
  exact ha.union (open_image i isOpen_compl_singleton (fun h ↦ h rfl))

/-- The enlarged petal retracts by a homotopy to the original petal.
Paste the contraction and the identity along their fixed root. -/
def regionEquiv [T2Space X] (ho : root o ∈ A)
    (H : PointedContraction (⟨root o, ho⟩ : A)) (i : ℕ) :
    ContinuousMap.HomotopyEquiv (A ∪ range (petal o i) : Set (Space o)) X := by
  classical
  let R := A ∪ range (petal o i)
  let r : C(R, X) := ⟨fun z ↦ proj i z.val, (continuous_proj i).comp continuous_subtypeVal⟩
  let j : C(X, R) := ⟨fun x ↦ ⟨petal o i x, Or.inr (mem_range_self x)⟩,
    (continuous_petal o i).subtype_mk _⟩
  let a : C(A, R) := ⟨inclusion subset_union_left, continuous_inclusion _⟩
  have hA (z : R) (hz : r z = o) : z.val ∈ A := by
    rcases z.property with h | ⟨x, hx⟩
    · exact h
    change proj i z.val = o at hz
    rw [← hx, proj_petal] at hz
    rwa [← hx, hz, petal_root]
  let F (p : I × R) : R := if h : r p.2 = o then
      a (H.map (p.1, ⟨p.2.val, hA p.2 h⟩)) else p.2
  have hF : Continuous F := by
    let S := {p : I × R | r p.2 = o}
    let T := {p : I × R | j (r p.2) = p.2}
    have hs : IsClosed S := isClosed_eq (r.continuous.comp continuous_snd) continuous_const
    have ht : IsClosed T :=
      isClosed_eq (j.continuous.comp (r.continuous.comp continuous_snd)) continuous_snd
    have hc : S ∪ T = univ := by
      refine eq_univ_of_forall fun p ↦ ?_
      by_cases h : r p.2 = o
      · exact Or.inl h
      · exact Or.inr (Subtype.ext (petal_proj h))
    rw [← continuousOn_univ, ← hc]
    refine ContinuousOn.union_of_isClosed ?_ ?_ hs ht
    · rw [continuousOn_iff_continuous_domRestrict]
      let g (p : S) : A := ⟨p.val.2.val, hA p.val.2 p.property⟩
      have hg : Continuous g := (continuous_subtypeVal.comp
        (continuous_snd.comp continuous_subtypeVal)).subtype_mk _
      have he : S.domRestrict F = fun p : S ↦ a (H.map (p.val.1, g p)) := by
        funext p
        exact dite_eq_left p.property
      rw [he]
      exact a.continuous.comp (H.map.continuous.comp
        ((continuous_fst.comp continuous_subtypeVal).prodMk hg))
    · refine continuous_snd.continuousOn.congr ?_
      intro p hp
      change j (r p.2) = p.2 at hp
      unfold F
      split
      · rename_i h
        rw [h] at hp
        have e : root o = p.2.val := (petal_root o i).symm.trans (congrArg Subtype.val hp)
        have eq : (⟨p.2.val, hA p.2 h⟩ : A) = ⟨root o, ho⟩ := Subtype.ext e.symm
        rw [eq, H.fixed]
        exact Subtype.ext e
      · rfl
  refine ⟨r, j, ⟨⟨⟨F, hF⟩, ?_, ?_⟩⟩, ?_⟩
  · intro z
    change F (0, z) = j (r z)
    by_cases h : r z = o
    · simp only [F, dite_eq_left h, H.start, h]
      exact Subtype.ext (petal_root o i).symm
    · rw [show F (0, z) = z from dite_eq_right h]
      exact Subtype.ext (petal_proj h).symm
  · intro z
    change F (1, z) = z
    unfold F
    split
    · rw [H.finish]; rfl
    · rfl
  · have he : r.comp j = ContinuousMap.id X := ContinuousMap.ext (proj_petal i)
    rw [he]

/-- The countable bouquet is simply connected if the petal is simply connected
and has a pointed-contractible neighbourhood of the basepoint. -/
theorem simplyConnected [T2Space X] [SimplyConnectedSpace X]
    (h : ∃ V : Set X, IsOpen V ∧ ∃ hv : o ∈ V, Nonempty (PointedContraction (⟨o, hv⟩ : V))) :
    SimplyConnectedSpace (Space o) := by
  obtain ⟨A, ha, ho, ⟨H⟩⟩ := pointed_root h
  have := pathConnectedSpace o
  have := contractible_pointed H
  let U (i : ℕ) := A ∪ range (petal o i)
  refine simple_of_common_intersection ha (SimplyConnectedSpace.ofContractible A) U
    (open_region ha ho) (fun i ↦ (regionEquiv ho H i).simplyConnectedSpace)
    (fun _ ↦ subset_union_left) ?_ ?_
  · intro i j hn z hz
    by_cases he : z ∈ A
    · exact he
    obtain ⟨x, hx⟩ := hz.1.resolve_left he
    obtain ⟨y, hy⟩ := hz.2.resolve_left he
    have eq : x = o := (proj_petal (o := o) i x).symm.trans
      ((congrArg (proj i) (hx.trans hy.symm)).trans (proj_petal_ne hn y))
    rwa [← hx, eq, petal_root]
  · intro z
    obtain ⟨i, hi⟩ := cover z
    exact ⟨i, Or.inr hi⟩

end TopologyByExample.PilotPetals
