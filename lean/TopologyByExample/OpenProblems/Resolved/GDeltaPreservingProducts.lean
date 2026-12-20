/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Finite projections of unions of Gδ sets

The projection of a Gδ set onto a subproduct is a union of Gδ sets, by fixing
the remaining coordinates. Taking countably many inverse images lets us pass
from preservation in the finite subproducts to preservation in the countable product.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set
namespace TopologyByExample.OpenProblems.Resolved.GDeltaPreservingProducts

open ArhangelskiiTkachenkoGroups1

private theorem retract {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : IsGDeltaPreserving X) {p : X → Y} {s : Y → X} (hp : Continuous p)
    (hs : Continuous s) (hr : ∀ y, p (s y) = y) : IsGDeltaPreserving Y := by
  intro F y hF hy
  let G := (fun U ↦ p ⁻¹' U) '' F
  have hG : ∀ U ∈ G, IsGδ U := by
    rintro _ ⟨V, hv, rfl⟩
    exact (hF V hv).preimage hp
  have eq : ⋃₀ G = p ⁻¹' ⋃₀ F := by
    ext x
    simp [G]
  have hx : s y ∈ closure (⋃₀ G) := by
    rw [eq]
    refine closure_mono ?_ (mem_closure_image hs.continuousAt hy)
    rintro _ ⟨z, hz, rfl⟩
    simpa only [mem_preimage, hr] using hz
  obtain ⟨P, hP, hyP, hsub⟩ := h G _ hG hx
  rw [eq] at hsub
  refine ⟨_, hP.preimage hs, hyP, fun z hz ↦ ?_⟩
  have hz' : p (s z) ∈ closure (⋃₀ F) := hp.closure_preimage_subset _ (hsub hz)
  rwa [hr] at hz'

private theorem finite (h : At163BinaryProductGDeltaPreservingGroups) (n : ℕ)
    (ι : Type) [Fintype ι] (hn : Fintype.card ι ≤ n)
    (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)]
    (hg : ∀ i, IsTopologicalGroup (G i) ∧ T2Space (G i) ∧ IsGDeltaPreserving (G i)) :
    IsGDeltaPreserving (∀ i, G i) := by
  classical
  induction n generalizing ι with
  | zero =>
    have : IsEmpty ι := Fintype.card_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hn)
    intro F x _ hx
    exact ⟨univ, isOpen_univ.isGδ, trivial, fun y _ ↦ Subsingleton.elim x y ▸ hx⟩
  | succ n ih =>
    rcases isEmpty_or_nonempty ι with he | hne
    · exact ih ι (by simp) G hg
    obtain ⟨i⟩ := hne
    have hlt : Fintype.card {j // j ≠ i} < Fintype.card ι :=
      Fintype.card_subtype_lt (x := i) (by simp)
    have : ∀ i, IsTopologicalGroup (G i) := fun j ↦ (hg j).1
    have : ∀ i, T2Space (G i) := fun j ↦ (hg j).2.1
    have hrest := ih {j // j ≠ i} (by omega) (fun j ↦ G j) (fun j ↦ hg j)
    let e := Homeomorph.piSplitAt i G
    exact retract (h _ _ (hg i).1 (hg i).2.1 (hg i).2.2 inferInstance inferInstance hrest)
      e.symm.continuous e.continuous e.symm_apply_apply

private theorem countable (h : At163BinaryProductGDeltaPreservingGroups) :
    At163CountableProductGDeltaPreservingGroups := by
  classical
  intro G _ _ hg F x hF hx
  let π (I : Finset ℕ) (y : ∀ i, G i) : ∀ i : I, G i := fun i ↦ y i
  have hp (I : Finset ℕ) : Continuous (π I) := continuous_pi fun i ↦ continuous_apply _
  have aux (I : Finset ℕ) : ∃ P, IsGδ P ∧ x ∈ P ∧
      P ⊆ π I ⁻¹' closure (π I '' ⋃₀ F) := by
    let 𝒰 := {U : Set (∀ i : I, G i) | IsGδ U ∧ U ⊆ π I '' ⋃₀ F}
    have heq : ⋃₀ 𝒰 = π I '' ⋃₀ F := by
      refine Subset.antisymm (sUnion_subset fun U hU ↦ hU.2) ?_
      rintro _ ⟨y, ⟨V, hV, hy⟩, rfl⟩
      let s (z : ∀ i : I, G i) (i : ℕ) : G i := if hi : i ∈ I then z ⟨i, hi⟩ else y i
      have hs : Continuous s := by
        refine continuous_pi fun i ↦ ?_
        by_cases hi : i ∈ I
        · simpa [s, hi] using (continuous_apply (A := fun j : I ↦ G j) ⟨i, hi⟩)
        · simp [s, hi, continuous_const]
      have hsy : s (π I y) = y := by ext i; simp [s, π]
      refine ⟨s ⁻¹' V, ⟨(hF V hV).preimage hs, fun z hz ↦ ?_⟩, ?_⟩
      · exact ⟨s z, ⟨V, hV, hz⟩, by ext i; simp [π, s, i.property]⟩
      · rwa [mem_preimage, hsy]
    have hfin := finite h _ I le_rfl (fun i ↦ G i) (fun i ↦ hg i)
    obtain ⟨Q, hQ, hxQ, hsub⟩ := hfin 𝒰 (π I x) (fun _ hU ↦ hU.1)
      (by rw [heq]; exact mem_closure_image (hp I).continuousAt hx)
    rw [heq] at hsub
    exact ⟨_, hQ.preimage (hp I), hxQ, preimage_mono hsub⟩
  choose P hd hm hsub using aux
  refine ⟨_, IsGδ.iInter hd, mem_iInter.mpr hm, fun y hy ↦ ?_⟩
  refine mem_closure_iff.mpr fun U hU hyU ↦ ?_
  obtain ⟨I, V, hV, hv⟩ := isOpen_pi_iff.mp hU y hyU
  have hz : π I y ∈ closure (π I '' ⋃₀ F) := hsub I (mem_iInter.mp hy I)
  let W : Set (∀ i : I, G i) := ⋂ i : I, (fun z : ∀ j : I, G j ↦ z i) ⁻¹' V i
  have hw : IsOpen W :=
    isOpen_iInter_of_finite fun i ↦ (hV i i.property).1.preimage (continuous_apply i)
  obtain ⟨_, hwz, z, hz, rfl⟩ := mem_closure_iff.mp hz W hw
    (mem_iInter.mpr fun i ↦ (hV i i.property).2)
  exact ⟨z, hv fun i hi ↦ mem_iInter.mp hwz ⟨i, hi⟩, hz⟩

/-- The countable-product question 4159 is equivalent to the binary question 3918. -/
public theorem countable_iff_binary :
    At163CountableProductGDeltaPreservingGroups ↔ At163BinaryProductGDeltaPreservingGroups := by
  refine ⟨?_, countable⟩
  intro h G H _ _ _ _ hg tg pg hh th ph
  let X : ℕ → Type := fun n ↦ Nat.casesOn n G (fun _ ↦ H)
  let gX : ∀ n, Group (X n) := by rintro (_ | n) <;> infer_instance
  let tX : ∀ n, TopologicalSpace (X n) := by
    rintro (_ | n) <;> infer_instance
  have hx := @h X gX tX (by
    rintro (_ | n)
    · exact ⟨hg, tg, pg⟩
    · exact ⟨hh, th, ph⟩)
  let p (x : ∀ n, X n) : G × H := (x 0, x 1)
  let s (x : G × H) : ∀ n, X n := fun n ↦
    Nat.casesOn (motive := X) n x.1 (fun _ ↦ x.2)
  let : TopologicalSpace (∀ n, X n) := @Pi.topologicalSpace ℕ X tX
  have hs : Continuous s := by
    refine continuous_pi (T := tX) ?_
    rintro (_ | n)
    · exact (show Continuous (Prod.fst : G × H → G) from continuous_fst)
    · exact (show Continuous (Prod.snd : G × H → H) from continuous_snd)
  have h₀ : @Continuous (∀ n, X n) G _ _ (fun x : ∀ n, X n ↦ (x 0 : G)) :=
    continuous_apply (T := tX) 0
  have h₁ : @Continuous (∀ n, X n) H _ _ (fun x : ∀ n, X n ↦ (x 1 : H)) :=
    continuous_apply (T := tX) 1
  exact retract hx (s := s) (p := p) (h₀.prodMk h₁) hs (fun _ ↦ rfl)

end TopologyByExample.OpenProblems.Resolved.GDeltaPreservingProducts
