/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardLargeFans
public import TopologyByExample.Cardinals.StandardSequentialFan
public import TopologyByExample.Cardinals.StandardPlank
public import TopologyByExample.Cardinals.StandardMixedProducts
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Products and countable powers of fans

A countable power retains countable π-character, as finite intersections of
inverse images of local π-bases supply a local π-base in the product. The
constant sequences form a closed copy of each Hausdorff factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- Countable π-character passes to countable products. -/
theorem piCharacter_countable_product {I : Type} [Countable I] {X : I → Type}
    [∀ i, TopologicalSpace (X i)] (h : ∀ i, piCharacter (X i) ≤ ℵ₀) :
    piCharacter (∀ i, X i) ≤ ℵ₀ := by
  classical
  rw [piCharacter_le_iff le_rfl]
  intro x
  choose B hb hk using fun i ↦ (piCharacter_le_iff le_rfl).mp (h i) (x i)
  let _ : ∀ i, Countable (B i) := fun i ↦ (le_aleph0_iff_set_countable.mp (hk i)).to_subtype
  let J := Σ i, B i
  let C (p : J) := {z : ∀ i, X i | z p.1 ∈ p.2.val}
  let F (S : Finset J) := ⋂ p ∈ S, C p
  refine ⟨{U ∈ range F | U.Nonempty}, ⟨?_, ?_⟩,
    (mk_le_mk_of_subset (sep_subset _ _)).trans (mk_range_le.trans mk_le_aleph0)⟩
  · rintro _ ⟨⟨S, rfl⟩, hn⟩
    exact ⟨isOpen_biInter_finset fun p _ ↦
      ((hb p.1).1 _ p.2.property).1.preimage (continuous_apply p.1), hn⟩
  intro W hw hx
  obtain ⟨S, V, hv, hs⟩ := isOpen_pi_iff.mp hw x hx
  choose b hB hsub using fun i : S ↦
    (hb i).2 _ (hv i i.property).1 (hv i i.property).2
  let g (i : S) : J := ⟨i.val, b i, hB i⟩
  refine ⟨_, ⟨mem_range_self (f := F) (Finset.univ.image g), ?_⟩, ?_⟩
  · choose y hy using fun i : S ↦ ((hb i).1 _ (hB i)).2
    refine ⟨fun i ↦ if hi : i ∈ S then y ⟨i, hi⟩ else x i, mem_iInter₂.mpr ?_⟩
    intro p hp
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hp
    simpa [C, g, i.property] using hy i
  intro z hz
  apply hs
  intro i hi
  exact hsub ⟨i, hi⟩ (mem_iInter₂.mp hz _ (Finset.mem_image_of_mem g
    (Finset.mem_univ (⟨i, hi⟩ : S))))

namespace FanProduct

open CardinalCharacteristics CorePowerTransfers LargeFans

private abbrev Y := CoreProductTransfers.ContinuumSequentialFan

theorem character_eq : character (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) =
    dominatingReal := by
  rw [character_prod, Fan.character_eq, seq_character, max_eq_right
    (dominatingNumber_le_continuum.trans continuum_lt_dominatingReal.le)]

theorem cellularity_lower :
    𝔠 ≤ cellularity (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) :=
  seq_cellularity.trans (cellularity_le_of_continuous_surjective continuous_snd Prod.snd_surjective)

theorem extent_lower :
    𝔠 ≤ extent (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) := by
  have hc : IsClosedEmbedding (Prod.mk (β := Y) SequentialFan.vertex) := by
    refine ⟨isEmbedding_prodMkRight _, ?_⟩
    have he : range (Prod.mk (β := Y) SequentialFan.vertex) = Prod.fst ⁻¹' {SequentialFan.vertex} :=
      Set.ext fun p ↦ ⟨by rintro ⟨_, rfl⟩; rfl, fun h ↦
        ⟨p.2, Prod.ext (mem_singleton_iff.mp h).symm rfl⟩⟩
    rw [he]
    exact isClosed_singleton.preimage continuous_fst
  exact seq_extent.trans (extent_le_of_isClosedEmbedding hc)

theorem piCharacter_bound :
    piCharacter (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) ≤ ℵ₀ := by
  apply piCharacter_prod_le _ seq_piCharacter
  apply piCharacter_le_of_closure le_rfl
  intro x _
  refine ⟨{SequentialFan.vertex}ᶜ, mk_le_aleph0,
    fun _ h ↦ SequentialFan.isOpen_singleton_of_ne h, ?_⟩
  by_cases he : x = SequentialFan.vertex
  · rw [he, mem_closure_iff]
    intro U hu hv
    obtain ⟨n, hn⟩ := (SequentialFan.isOpen_iff.mp hu hv 0).exists_notMem
    exact ⟨_, of_not_not hn, SequentialFan.pt_ne_vertex 0 n⟩
  exact subset_closure he

theorem pseudocharacter_eq :
    pseudocharacter (SequentialFan × CoreProductTransfers.ContinuumSequentialFan) = ℵ₀ := by
  let _ := seq.t2
  rw [pseudocharacter_eq_aleph0_iff]
  rintro ⟨x, y⟩
  have hx : IsGδ ({x} : Set SequentialFan) := by
    simpa using (Set.to_countable ({x}ᶜ : Set SequentialFan)).isGδ_compl
  have hy := pseudocharacter_eq_aleph0_iff.mp (seq.pseudocharacter_eq.trans mk_nat) y
  rw [← singleton_prod_singleton]
  exact (hx.preimage continuous_fst).inter (hy.preimage continuous_snd)

theorem character_power : dominatingReal ≤ character (ℕ → RealCofiniteFan) :=
  cofinite_character.ge.trans (character_le_inducing isEmbedding_const_nat.isInducing)

theorem weight_power : weight (ℕ → RealCofiniteFan) ≤ dominatingReal := by
  have hk := aleph0_le_continuum.trans continuum_lt_dominatingReal.le
  apply weight_power_le (mk_nat.trans_le hk)
  apply (weight_le_max_card_character _).trans
  refine max_le ((card_le_iff hk).mpr ?_) cofinite_character.le
  let e : RealCofiniteFan → Option (ℝ × ℝ)
    | .vertex => none
    | .pt x y => some (x, y)
  have hi : Function.Injective e := by rintro (_ | ⟨_, _⟩) (_ | ⟨_, _⟩) <;> simp [e]
  apply (mk_le_of_injective hi).trans
  rw [mk_option, mk_prod, lift_id, mk_real, mul_eq_self aleph0_le_continuum,
    add_one_eq aleph0_le_continuum]
  exact continuum_lt_dominatingReal.le

theorem cellularity_power : 𝔠 ≤ cellularity (ℕ → RealCofiniteFan) :=
  cofinite_cellularity.trans (cellularity_le_of_continuous_surjective
    (continuous_apply 0) (fun x ↦ ⟨fun _ ↦ x, rfl⟩))

theorem extent_power : 𝔠 ≤ extent (ℕ → RealCofiniteFan) := by
  let _ := LargeFans.cofinite.t2
  have hc : IsClosedEmbedding (Function.const ℕ (α := RealCofiniteFan)) := by
    refine ⟨isEmbedding_const_nat, ?_⟩
    have he : range (Function.const ℕ (α := RealCofiniteFan)) =
        ⋂ i : ℕ, {z : ℕ → RealCofiniteFan | z i = z 0} := by
      ext z
      rw [mem_iInter]
      exact ⟨by rintro ⟨_, rfl⟩ _; rfl, fun h ↦ ⟨z 0, funext fun i ↦ (h i).symm⟩⟩
    rw [he]
    exact isClosed_iInter fun i ↦ isClosed_eq (continuous_apply i) (continuous_apply 0)
  exact cofinite_extent.trans (extent_le_of_isClosedEmbedding hc)

theorem pseudocharacter_power : 𝔠 ≤ pseudocharacter (ℕ → RealCofiniteFan) := by
  let _ := LargeFans.cofinite.t2
  exact cofinite_pseudocharacter.ge.trans (pseudocharacter_le_injection
    isEmbedding_const_nat.continuous isEmbedding_const_nat.injective)

theorem piCharacter_power : piCharacter (ℕ → RealCofiniteFan) ≤ ℵ₀ :=
  piCharacter_countable_product (fun _ ↦ cofinite_piCharacter)

assert_standard_axioms piCharacter_power
assert_standard_axioms character_eq

end FanProduct

end TopologyByExample.Cardinals.Standard
