/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Basic
import TopologyByExample.Theorems.CantorColouring.Small

/-!
# Prescribing one colour on finitely many Cantor images

At each stage of the Bernstein recursion choose an input whose
images under all the current embeddings are fresh. The images
are allowed to coincide within that stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.FiniteCutoffs

open Paths

open Cardinal hiding univ
open BernsteinRecursion

/-- Every finite family of Cantor embeddings has a common input
at which all its outputs have the prescribed colour. -/
def Rich {C : Type} (χ : Path → C) : Prop :=
  ∀ G : Set (Path → Path), G.Finite → (∀ g ∈ G, IsEmbedding g) →
    ∀ c : C, ∃ z, ∀ g ∈ G, χ (g z) = c

private abbrev Emb := {g : Path → Path // IsEmbedding g ∧ range g ⊆ univ}

private theorem mk_maps : #(Finset Emb) ≤ 𝔠 := by
  classical
  have he : #Emb ≤ 𝔠 :=
    CantorColouring.mk_maps (by rw [mk_univ, CantorColouring.mk_cantor])
  exact (mk_le_of_surjective List.toFinset_surjective).trans
    ((mk_list_le_max _).trans (max_le aleph0_lt_continuum.le he))

private def outputs (G : Finset Emb) (t : Path) : Set Path :=
  (fun g : Emb ↦ g.val t) '' (G : Set Emb)

private theorem fresh (G : Index → Finset Emb) (a : Index)
    (old : ∀ b, b < a → Path) :
    ∃ t, ∀ b (h : b < a), Disjoint (outputs (G a) t) (outputs (G b) (old b h)) := by
  let S := ⋃ b : Iio a, outputs (G b) (old b b.property)
  have hs : #S < 𝔠 := by
    refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_lt_continuum.le
      (cardinal_initial a) (lt_of_le_of_lt (ciSup_le' fun b ↦ ?_) aleph0_lt_continuum))
    exact le_aleph0_iff_set_countable.mpr (((G b).finite_toSet.image _).countable)
  let U := ⋃ g : G a, g.val.val ⁻¹' S
  have hu : #U < 𝔠 := by
    refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_lt_continuum.le
      ((lt_aleph0_of_finite _).trans aleph0_lt_continuum) ?_)
    exact lt_of_le_of_lt (ciSup_le' fun g ↦ mk_preimage_of_injective _ _
      g.val.property.1.injective) hs
  obtain ⟨t, -, ht⟩ := exists_outside (C := (univ : Set Path))
    (by rw [mk_univ, CantorColouring.mk_cantor]) hu
  refine ⟨t, fun b hb ↦ disjoint_left.mpr ?_⟩
  rintro _ ⟨g, hg, rfl⟩ hm
  exact ht (mem_iUnion.mpr ⟨⟨g, hg⟩, mem_iUnion.mpr ⟨⟨b, hb⟩, hm⟩⟩)

private noncomputable def pick (G : Index → Finset Emb) : Index → Path :=
  wellFounded_lt.fix fun a old ↦ (fresh G a old).choose

private theorem separate (G : Index → Finset Emb) (a b : Index) (h : b < a) :
    Disjoint (outputs (G a) (pick G a)) (outputs (G b) (pick G b)) := by
  rw [pick, WellFounded.fix_eq]
  exact (fresh G a (fun b _ ↦ pick G b)).choose_spec b h

/-- Simultaneous Bernstein colouring with as many as continuum many colours. -/
theorem exists_rich (C : Type) [Nonempty C] (hc : #C ≤ 𝔠) : ∃ χ : Path → C, Rich χ := by
  classical
  have he : #(Finset Emb × C) ≤ #Index := by
    rw [mk_prod, lift_id, lift_id, cardinal_index]
    exact (mul_le_mul' mk_maps hc).trans_eq continuum_mul_self
  let task : Index → Finset Emb × C := invFun he.some
  have htask : Surjective task := invFun_surjective he.some.injective
  let G (a) := (task a).1
  let U (a) := outputs (G a) (pick G a)
  let χ (x : Path) := if h : ∃ a, x ∈ U a then (task h.choose).2 else Classical.arbitrary C
  have assigned (a : Index) (x : Path) (hx : x ∈ U a) : χ x = (task a).2 := by
    have h : ∃ b, x ∈ U b := ⟨a, hx⟩
    have eq : h.choose = a := by
      rcases lt_trichotomy h.choose a with h' | h' | h'
      · exact (disjoint_left.mp (separate G _ _ h') hx h.choose_spec).elim
      · exact h'
      exact (disjoint_left.mp (separate G _ _ h') h.choose_spec hx).elim
    exact (dite_eq_left h).trans (congrArg (fun b ↦ (task b).2) eq)
  refine ⟨χ, fun H hH hm c ↦ ?_⟩
  let u (g : H) : Emb := ⟨g.val, hm _ g.property, subset_univ _⟩
  have := hH.fintype
  obtain ⟨a, ha⟩ := htask (Finset.univ.image u, c)
  refine ⟨pick G a, fun g hg ↦ (assigned a _ ?_).trans (congrArg Prod.snd ha)⟩
  refine ⟨u ⟨g, hg⟩, ?_, rfl⟩
  dsimp only [G]
  rw [ha]
  exact Finset.mem_image.mpr ⟨⟨g, hg⟩, Finset.mem_univ _, rfl⟩

variable {C : Type} {χ : Path → C}

/-- The indexed form, allowing repetitions. -/
theorem Rich.simultaneous (h : Rich χ) {I : Type} [Finite I] (g : I → Path → Path)
    (hg : ∀ i, IsEmbedding (g i)) (c : C) : ∃ z, ∀ i, χ (g i z) = c := by
  obtain ⟨z, hz⟩ := h (range g) (finite_range g) (by rintro _ ⟨i, rfl⟩; exact hg i) c
  exact ⟨z, fun i ↦ hz _ (mem_range_self i)⟩

/-- Each colour occurs in every cylinder, by prepending its defining word. -/
theorem Rich.extension (h : Rich χ) (c : C) (p : Word) :
    ∃ z, χ z = c ∧ ∀ n < p.1, z n = extend p n := by
  let g (z : Path) (n : ℕ) := if n < p.1 then extend p n else z (n - p.1)
  have hg : Continuous g := by
    refine continuous_pi fun n ↦ ?_
    by_cases h : n < p.1
    · simpa only [g, ite_eq_left h] using (continuous_const (X := Path) (y := extend p n))
    simpa only [g, ite_eq_right h] using (continuous_apply (A := fun _ : ℕ ↦ Bool) (n - p.1))
  have hi : Injective g := by
    intro z w he
    funext n
    simpa [g] using congrFun he (n + p.1)
  obtain ⟨z, hz⟩ := h.simultaneous (fun _ : Unit ↦ g)
    (fun _ ↦ (hg.isClosedEmbedding hi).isEmbedding) c
  exact ⟨g z, hz (), fun _ hn ↦ ite_eq_left hn⟩

end TopologyByExample.Alpha.Transversal.FiniteCutoffs
