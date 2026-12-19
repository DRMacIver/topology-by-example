/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBottomBlockTopology
public import TopologyByExample.Theorems.ProjectionBottomBlockLimits
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.Connectedness
import Mathlib.Data.Rat.Encodable

/-!
# Marking the arms by finite fibres

Replace each point of the star by finitely many indistinguishable
points. The sizes at rational heights record both the height and one
bit of a Dedekind cut identifying the arm. Open sets are preimages, so
countable traces, separation and dimension can be tested on the star.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter
open Cardinal hiding univ

namespace TopologyByExample.IndependentProjection.Block

open Space

/-- A distinct cut for each arm. -/
def code : Index ≃ ℝ := Classical.choice (Cardinal.eq.mp (by
  simp [Index, mk_prod, mk_real, Cardinal.mul_eq_self aleph0_le_continuum]))

/-- Rational labels are disjoint from the hub and irrational labels. -/
def stamp (i : Index) (q : ℚ) : ℕ :=
  4 + Encodable.encode (q, decide ((q : ℝ) < code i))

open Classical in
/-- The number of copies over each point. -/
def width : Space → ℕ
  | hub => 2
  | arm i t => if h : ∃ q : ℚ, (q : ℝ) = t then stamp i h.choose else 3

theorem arm_width (i : Index) (t : ℝ) : 3 ≤ width (arm i t) := by
  rw [width]
  split
  · unfold stamp
    omega
  exact le_rfl

theorem two_le (x : Space) : 2 ≤ width x := by
  cases x with
  | hub => exact le_rfl
  | arm i t => exact le_trans (by decide : 2 ≤ 3) (arm_width i t)

theorem width_rat (i : Index) (q : ℚ) : width (arm i q) = stamp i q := by
  have h : ∃ r : ℚ, (r : ℝ) = q := ⟨q, rfl⟩
  rw [width, dite_eq_left h, Rat.cast_injective h.choose_spec]

theorem width_rat_eq {i j : Index} {q : ℚ} {t : ℝ}
    (h : width (arm i q) = width (arm j t)) :
    (q : ℝ) = t ∧ ((q : ℝ) < code i ↔ (q : ℝ) < code j) := by
  rw [width_rat, width] at h
  unfold stamp at h
  split at h
  · rename_i a
    have he := Encodable.encode_injective (Nat.add_left_cancel h)
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj he
    rw [← h₁] at h₂
    exact ⟨by rw [h₁]; exact a.choose_spec, by simpa using h₂⟩
  omega

/-- The marked star has the topology induced by forgetting the labels. -/
def Marked := Σ x : Space, Fin (width x)

/-- Forget the choice in each finite fibre. -/
def proj (z : Marked) : Space := z.1

instance : TopologicalSpace Marked := TopologicalSpace.induced proj inferInstance

theorem induces : IsInducing proj := ⟨rfl⟩

/-- Two disjoint sections will allow us to lift arcs. -/
def sheet (b : Bool) (x : Space) : Marked :=
  ⟨x, ⟨if b then 1 else 0, by have := two_le x; split <;> omega⟩⟩

@[simp] theorem proj_sheet (b : Bool) (x : Space) : proj (sheet b x) = x := rfl

instance : Nonempty Marked := ⟨sheet false hub⟩

theorem sheet_embed (b : Bool) : IsEmbedding (sheet b) :=
  ⟨induces.of_comp_iff.mp IsInducing.id, Function.LeftInverse.injective
    (show Function.LeftInverse proj (sheet b) from proj_sheet b)⟩

theorem marked_size : #Marked ≤ 𝔠 := by
  let f : Marked → Space × ℕ := fun z ↦ (proj z, z.2.val)
  have hf : Function.Injective f := by
    rintro ⟨x, a⟩ ⟨y, b⟩ he
    have hx : x = y := congrArg Prod.fst he
    subst y
    have ha : a = b := Fin.ext (congrArg Prod.snd he)
    rw [ha]
  apply (mk_le_of_injective hf).trans
  rw [mk_prod, mk_nat, lift_id, lift_id]
  exact (mul_le_mul' size aleph0_le_continuum).trans
    (Cardinal.mul_eq_self aleph0_le_continuum).le

theorem marked_not_weight : ¬ WeightAtMostContinuum Marked := fun _ ↦
  not_weight (PointExtension.weight (sheet_embed false))

theorem marked_baire : BaireSpace Marked := by
  have := baire
  apply baireSpace_of_isInducing_of_denseRange (sheet_embed false).isInducing
  intro z
  rw [induces.closure_eq_preimage_closure_image]
  exact subset_closure ⟨_, mem_range_self (proj z), rfl⟩

theorem marked_dim : CountableDimensionalSpace Marked := by
  obtain ⟨V, hV, hZ⟩ := dim.out
  refine ⟨fun n ↦ proj ⁻¹' V n, by rw [← preimage_iUnion, hV, preimage_univ], fun n ↦ ?_⟩
  have := hZ n
  exact zeroDimensionalSpace_of_isInducing
    (induces.restrict (show MapsTo proj (proj ⁻¹' V n) (V n) from fun _ h ↦ h))

theorem marked_pi : CountablePiCharacter Marked := by
  constructor
  intro z
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := pi.out (proj z)
  refine ⟨_, ⟨?_, ?_⟩, hc.image (Set.preimage proj)⟩
  · rintro _ ⟨U, hu, rfl⟩
    obtain ⟨ho, y, hy⟩ := hb _ hu
    exact ⟨ho.preimage induces.continuous, sheet false y, hy⟩
  intro U hU hz
  obtain ⟨V, hv, rfl⟩ := induces.isOpen_iff.mp hU
  obtain ⟨W, hw, hs⟩ := hr _ hv hz
  exact ⟨_, mem_image_of_mem _ hw, preimage_mono hs⟩

theorem marked_radial : RadialSpace Marked := by
  constructor
  intro A x hx
  rw [induces.closure_eq_preimage_closure_image] at hx
  obtain ⟨S, hne, ho, hw, hS, ht⟩ := radial.out _ _ hx
  have hm (z : S) : ∃ x ∈ A, proj x = z.val := hS z.property
  choose u hu he using hm
  refine exists_wellOrdered_subset_of_net hu ?_
  rw [induces.tendsto_nhds_iff]
  simpa only [Function.comp_def, he] using ht

theorem marked_alpha : Alpha.Space .three (OpenExtension Marked) := by
  apply Alpha.two_three
  apply Alpha.half_two
  apply Alpha.one_half
  apply Alpha.one_openExtension_iff.mpr
  apply Alpha.of_countably_generated
  intro z A ha
  have eq : 𝓝[A] z = comap proj (𝓝[proj '' A] (proj z)) ⊓ 𝓟 A := by
    rw [nhdsWithin, nhdsWithin, induces.nhds_eq_comap, comap_inf, comap_principal, inf_assoc,
      inf_principal, inter_eq_right.mpr (subset_preimage_image _ _)]
  have := countable_trace (proj z) _ (ha.image proj)
  rw [eq]
  infer_instance

end TopologyByExample.IndependentProjection.Block
