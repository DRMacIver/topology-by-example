/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlmostPPaths
public import TopologyByExample.Theorems.LocalVolterra
public import TopologyByExample.Theorems.OpenFamilyCriteria

/-!
# Generalizations in hyperconnected Volterra spaces with countable topology

A set stable under generalization is a Gδ in a countable topology.
If all points of a dense subset of a hyperconnected space have nowhere
dense sets of generalizations, repeated choices give two disjoint dense
sets of this kind.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.VolterraSpace

variable {X : Type*} [TopologicalSpace X] [CountablyManyOpenSets X]

private theorem upper_gdelta {A : Set X} (h : ∀ x ∈ A, ∀ y, y ⤳ x → y ∈ A) :
    IsGδ A := by
  let I := {U : Opens X // A ⊆ (U : Set X)}
  have he : A = ⋂ U : I, (U.val : Set X) := by
    refine subset_antisymm (subset_iInter fun U ↦ U.property) fun x hx ↦ ?_
    by_contra hn
    have hs : A ⊆ (closure {x})ᶜ := fun y hy he ↦ hn
      (h y hy x (specializes_iff_mem_closure.mpr he))
    exact mem_iInter.mp hx (⟨⟨_, isClosed_closure.isOpen_compl⟩, hs⟩ : I)
      (subset_closure (mem_singleton _))
  rw [he]
  exact IsGδ.iInter_of_isOpen fun U ↦ U.val.isOpen

private def above (x : X) : Set X := {y | y ⤳ x}

private theorem exists_dense_above [IrreducibleSpace X]
    (h : WeaklyVolterraSpace X) {D : Set X} (hd : Dense D) :
    ∃ x ∈ D, Dense (above x) := by
  classical
  by_contra! hn
  let I := {U : Opens X // (U : Set X).Nonempty}
  have : Nonempty I := ⟨⟨⟨univ, isOpen_univ⟩, univ_nonempty⟩⟩
  obtain ⟨V, hv⟩ := exists_surjective_nat (I × Bool)
  have avoid (x : D) : Dense (closure (above x.val))ᶜ := by
    apply IsOpen.dense isClosed_closure.isOpen_compl
    by_contra h
    exact hn x.val x.property fun z ↦ of_not_not fun hz ↦ h ⟨z, hz⟩
  have choose_one (n : ℕ) (S : Finset D) :
      ∃ z : D, z.val ∈ ((V n).1.val : Set X) ∧
        ∀ x ∈ S, Disjoint (above x.val) (above z.val) := by
    let A := (⋃ x ∈ S, closure (above x.val))ᶜ
    have ha : IsOpen A :=
      (S.finite_toSet.isClosed_biUnion fun _ _ ↦ isClosed_closure).isOpen_compl
    have had : Dense A := by
      have aux (F : Finset D) : Dense (⋃ x ∈ F, closure (above x.val))ᶜ := by
        induction F using Finset.induction_on with
        | empty => simp
        | insert x F _ ih =>
          rw [Finset.set_biUnion_insert, compl_union]
          exact (avoid x).inter_of_isOpen_left ih isClosed_closure.isOpen_compl
      exact aux S
    obtain ⟨z, ⟨hz, hz'⟩, hd'⟩ := hd.inter_open_nonempty
      (((V n).1.val : Set X) ∩ A) ((V n).1.val.isOpen.inter ha)
      (had.inter_open_nonempty _ (V n).1.val.isOpen (V n).1.property)
    refine ⟨⟨z, hd'⟩, hz, fun x hx ↦ disjoint_left.mpr fun y hy he ↦ ?_⟩
    exact specializes_iff_forall_open.mp he A ha hz'
      (mem_iUnion₂.mpr ⟨x, hx, subset_closure hy⟩)
  choose f hf he using choose_one
  let S : ℕ → Finset D := Nat.rec ∅ fun n F ↦ insert (f n F) F
  let a (n : ℕ) := f n (S n)
  have hm : Monotone S := monotone_nat_of_le_succ fun _ ↦ Finset.subset_insert _ _
  have disj {i j : ℕ} (hij : i < j) : Disjoint (above (a i).val) (above (a j).val) :=
    he j (S j) (a i) (hm (show i + 1 ≤ j from hij) (Finset.mem_insert_self _ _))
  let A (b : Bool) := {z : X | ∃ n, (V n).2 = b ∧ z ⤳ (a n).val}
  have dense (b : Bool) : Dense (A b) := by
    refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
    obtain ⟨n, hn⟩ := hv (⟨⟨U, ho⟩, hu⟩, b)
    have hh : (a n).val ∈ ((V n).1.val : Set X) := hf n (S n)
    rw [hn] at hh
    exact ⟨_, hh, n, congrArg Prod.snd hn, specializes_rfl⟩
  have hg (b : Bool) : IsGδ (A b) := by
    refine upper_gdelta ?_
    rintro x ⟨n, hn, hx⟩ y hy
    exact ⟨n, hn, hy.trans hx⟩
  obtain ⟨x, ⟨i, hi, hxi⟩, j, hj, hxj⟩ := h _ _ (dense false) (hg false) (dense true) (hg true)
  have hne : i ≠ j := fun e ↦ Bool.false_ne_true (hi.symm.trans (e.symm ▸ hj))
  exact (lt_or_gt_of_ne hne).elim (fun h ↦ disjoint_left.mp (disj h) hxi hxj)
    fun h ↦ disjoint_left.mp (disj h) hxj hxi

/-- A countable topology and the Volterra property give local path connectedness. -/
theorem locallyPathConnected (h : VolterraSpace X) : LocallyPathConnectedSpace X := by
  have := CountablyManyOpenSets.secondCountable (X := X)
  have hc := countablyManyRegularOpenSets_iff_components.mp
    (CountablyManyOpenSets.regularOpens (X := X))
  apply SpecializationPaths.locallyPathConnected hc
  intro W hw hi
  have : IrreducibleSpace W := Subtype.irreducibleSpace hi
  have : CountablyManyOpenSets W := CountablyManyOpenSets.of_inducing IsInducing.subtypeVal
  have hv := iff_weakly_open.mp h W hw hi.nonempty
  let G := {x : W | Dense (above x)}
  have gd : Dense G := by
    refine dense_iff_inter_open.mpr fun V ho hn ↦ ?_
    exact exists_dense_above hv (ho.dense hn)
  let P := Subtype.val '' G
  have he : closure P = closure W := by
    refine subset_antisymm (closure_mono ?_) (closure_minimal ?_ isClosed_closure)
    · rintro _ ⟨w, -, rfl⟩
      exact w.property
    · have hs : range (Subtype.val : W → X) ⊆ closure P :=
        continuous_subtypeVal.range_subset_closure_image_dense gd
      rwa [Subtype.range_coe] at hs
  refine ⟨P, he, ?_⟩
  rintro ⟨_, y, hy, rfl⟩ V ho ⟨_, ⟨z, -, rfl⟩, hz⟩
  have hop : IsOpen ((Subtype.val : W → X) ⁻¹' V) := ho.preimage continuous_subtypeVal
  have hd : Dense ((Subtype.val : W → X) ⁻¹' V) := hop.dense ⟨z, hz⟩
  obtain ⟨w, ⟨hwv, hwy⟩, hw⟩ := exists_dense_above hv (hd.inter_of_isOpen_left hy hop)
  exact ⟨⟨w.val, w, hw, rfl⟩, hwv, (subtype_specializes_iff w y).mp hwy⟩

end TopologyByExample.VolterraSpace
