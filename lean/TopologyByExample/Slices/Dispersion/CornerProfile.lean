/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Corner
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Size, dimension and category of the corner cubes

After deleting both corners the usual second-countable topology remains.
The discarded set is nowhere dense. Thin omissions do not delete all
parallel intervals in the cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.PilotCorner

variable {r : Rule}

/-- A countable deletion misses a whole parallel interval. -/
theorem not_hasCountableDispersionSet (r : Rule) : ¬HasCountableDispersionSet (Space r) := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  obtain ⟨a, _, ha⟩ := not_subset.mp fun hsub ↦
    open_uncountable isOpen_univ univ_nonempty
      ((hd.image (fun x ↦ down x 0)).mono hsub)
  let x : Cube := fun _ ↦ a
  let f : I → Space r := up r ∘ Function.update x 1
  have hf : Continuous f :=
    continuous_up.comp ((continuous_const (y := x)).update 1 (continuous_id (X := I)))
  have hsub : range f ⊆ Dᶜ := by
    rintro _ ⟨t, rfl⟩ hm
    refine ha ⟨f t, hm, ?_⟩
    change Function.update x 1 t 0 = a
    exact Function.update_of_ne (by decide) _ _
  have he := ht (range f) hsub (isPreconnected_range hf) (mem_range_self 0) (mem_range_self 1)
  have eq := congrArg (fun z ↦ down z 1) he
  change Function.update x 1 0 1 = Function.update x 1 1 1 at eq
  simp at eq

private theorem punctured_open {V : Set Cube} (hV : IsOpen V) :
    IsOpen (down (r := r) ⁻¹' (V \ {0, 1})) := by
  refine ⟨hV.sdiff ((finite_singleton _ |>.insert _).isClosed), ?_⟩
  rintro x (h | ⟨_, h⟩) hx
  · exact (hx.2 (Or.inl h)).elim
  · exact (hx.2 (Or.inr h)).elim

private theorem punctured_nonempty {V : Set Cube} (hV : IsOpen V) (hne : V.Nonempty) :
    (down (r := r) ⁻¹' (V \ {0, 1})).Nonempty := by
  obtain ⟨x, hx⟩ := (small_of_countable (r := r)
    ((countable_singleton (1 : Cube)).insert 0)).1.nonempty_diff hV hne
  exact ⟨up r x, hx⟩

/-- An ordinary dense open part detects the Baire property. -/
theorem baireSpace (r : Rule) : BaireSpace (Space r) := by
  refine ⟨fun U ho hd ↦ ?_⟩
  have hp (n : ℕ) : Dense (up r ⁻¹' U n) := by
    refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
    obtain ⟨x, hx, hx'⟩ := (hd n).inter_open_nonempty _
      (punctured_open hv) (punctured_nonempty hv hn)
    exact ⟨down x, hx.1, hx'⟩
  have ht := dense_iInter_of_isOpen (fun n ↦ (ho n).preimage continuous_up) hp
  refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, hy, hy'⟩ := ht.inter_open_nonempty _ (hv.preimage continuous_up) ⟨down x, hx⟩
  exact ⟨up r y, hy, mem_iInter.mpr fun n ↦ mem_iInter.mp hy' n⟩

/-- Restrict the usual countable basis away from both corners to obtain a π-base. -/
theorem countable_pi_base (r : Rule) :
    ∃ B : Set (Set (Space r)), (∀ b ∈ B, IsOpen b ∧ b.Nonempty) ∧
      (∀ U : Set (Space r), IsOpen U → U.Nonempty → ∃ b ∈ B, b ⊆ U) ∧ B.Countable := by
  let f (s : Set Cube) := down (r := r) ⁻¹' (s \ {0, 1})
  refine ⟨f '' countableBasis Cube, ?_, ?_, (countable_countableBasis Cube).image _⟩
  · rintro _ ⟨s, hs, rfl⟩
    have ho := isOpen_of_mem_countableBasis hs
    exact ⟨punctured_open ho, punctured_nonempty ho (nonempty_of_mem_countableBasis hs)⟩
  · rintro U ho ⟨x, hx⟩
    have hm : down x ∈ up r ⁻¹' U := hx
    obtain ⟨s, hs, -, hsub⟩ := (isBasis_countableBasis Cube).exists_subset_of_mem_open hm
      (ho.preimage continuous_up)
    exact ⟨_, mem_image_of_mem _ hs, fun _ hy ↦ hsub hy.1⟩

/-- Every corner rule has countable π-weight. -/
theorem countablePiWeight (r : Rule) : CountablePiWeight (Space r) := by
  obtain ⟨B, hb, hr, hc⟩ := countable_pi_base r
  exact ⟨B, ⟨hb, hr⟩, hc⟩

/-- Each open is encoded by the family of ordinary basic boxes in its inverse image. -/
theorem weightAtMostContinuum (r : Rule) : WeightAtMostContinuum (Space r) := by
  let B := countableBasis Cube
  let O := {s : Set (Space r) | IsOpen s}
  let code (u : O) := {b : B | b.val ⊆ up r ⁻¹' u.val}
  have sub {u v : O} (h : code u ⊆ code v) : u.val ⊆ v.val := by
    intro x hx
    have hm : down x ∈ up r ⁻¹' u.val := hx
    obtain ⟨s, hs, hx', hsub⟩ := (isBasis_countableBasis Cube).exists_subset_of_mem_open hm
      (u.property.preimage continuous_up)
    exact h (show (⟨s, hs⟩ : B) ∈ code u from hsub) hx'
  have hi : Function.Injective code :=
    fun _ _ h ↦ Subtype.ext (Subset.antisymm (sub h.le) (sub h.ge))
  refine ⟨O, isTopologicalBasis_opens, (mk_le_of_injective hi).trans ?_⟩
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero
    (le_aleph0_iff_set_countable.mpr (countable_countableBasis Cube))

private theorem cube_dimension : ∀ n : ℕ, CountableDimensionalSpace (Fin n → I)
  | 0 => PolishSpaces.countableDimensional_of_subsingleton
  | k + 1 => by
    have _ : EmbeddableInRealLine I := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
    have _ : CountableDimensionalSpace I := PolishSpaces.embeddableInRealLine_countableDimensional
    have _ := cube_dimension k
    have _ : CountableDimensionalSpace (I × (Fin k → I)) := PolishSpaces.prod_countableDimensional
    let e : (Fin (k + 1) → I) ≃ₜ (I × (Fin k → I)) :=
      { toFun := fun f ↦ (f 0, fun i ↦ f i.succ)
        invFun := fun p ↦ Fin.cases p.1 p.2
        left_inv := fun f ↦ funext fun i ↦ Fin.cases rfl (fun _ ↦ rfl) i
        right_inv := fun ⟨_, _⟩ ↦ rfl
        continuous_toFun :=
          (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply i.succ)
        continuous_invFun := continuous_pi fun i ↦
          Fin.cases continuous_fst (fun j ↦ (continuous_apply j).comp continuous_snd) i }
    exact (Homeomorph.countableDimensionalSpace_iff e).mpr inferInstance

/-- Split off the two corners and use the ordinary countable-dimensional cover elsewhere. -/
theorem countableDimensionalSpace (r : Rule) : CountableDimensionalSpace (Space r) := by
  let D := down (r := r) ⁻¹' ({0, 1} : Set Cube)ᶜ
  let f : D → Cube := down ∘ Subtype.val
  have hf : Continuous f := by
    refine ⟨fun s hs ↦ ?_⟩
    have he : f ⁻¹' s = Subtype.val ⁻¹' (down (r := r) ⁻¹' (s \ {0, 1})) := by
      ext x
      exact ⟨fun hx ↦ ⟨hx, x.property⟩, fun hx ↦ hx.1⟩
    rw [he]
    exact (punctured_open hs).preimage continuous_subtypeVal
  have he : IsEmbedding f := IsEmbedding.of_comp hf (continuous_up (r := r)) IsEmbedding.subtypeVal
  have _ : CountableDimensionalSpace Cube := cube_dimension 3
  obtain ⟨A, ha, hz⟩ := (PolishSpaces.countableDimensionalSpace_of_isEmbedding he).out
  let B : ℕ → Set (Space r)
    | 0 => {up r 0}
    | 1 => {up r 1}
    | n + 2 => Subtype.val '' A n
  refine ⟨B, eq_univ_of_forall fun x ↦ ?_, ?_⟩
  · by_cases h : x ∈ D
    · have hm : (⟨x, h⟩ : D) ∈ ⋃ n, A n := ha.symm ▸ mem_univ _
      obtain ⟨n, hn⟩ := mem_iUnion.mp hm
      exact mem_iUnion.mpr ⟨n + 2, ⟨⟨x, h⟩, hn, rfl⟩⟩
    · have hm : down x ∈ ({0, 1} : Set Cube) := not_not.mp h
      rcases hm with h0 | h1
      · exact mem_iUnion.mpr ⟨0, congrArg (up r) h0⟩
      · exact mem_iUnion.mpr ⟨1, congrArg (up r) h1⟩
  · rintro (_ | _ | n)
    · change ZeroDimensionalSpace ({up r 0} : Set (Space r))
      infer_instance
    · change ZeroDimensionalSpace ({up r 1} : Set (Space r))
      infer_instance
    · exact (Homeomorph.zeroDimensionalSpace_iff (IsEmbedding.subtypeVal.homeomorphImage
        (A n))).mp (hz n)

end TopologyByExample.PilotCorner
