/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceIncidence
public import TopologyByExample.Theorems.AlphaProperties
import Mathlib.Analysis.Real.Cardinality

/-!
# The incidence space of sequences with a fan vertex

Index the isolated points by real rows of length ω. Add a vertex
approached through all the rows. Independent tail cutoffs obstruct
α₄ while the dense original space supplies compact transversals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.SequenceIncidenceFan

open SequenceIncidence.Space

/-- The incidence space with a fan vertex. -/
inductive Space
  /-- A point in the incidence space. -/
  | old (x : SequenceIncidence.Space)
  /-- The vertex of the fan. -/
  | vertex

open Space

instance : Nontrivial Space := ⟨vertex, old (num 0), by simp⟩

/-- A numbering of the ground points by rows. -/
def code : ℝ × ℕ ≃ ℝ := Classical.choice (Cardinal.eq.mp (by
  rw [mk_prod, mk_real, mk_nat, lift_id, lift_id, continuum_mul_aleph0]))

/-- The nth point of the row indexed by r. -/
def point (r : ℝ) (n : ℕ) : Space := old (num (code (r, n)))

theorem point_inj {r s : ℝ} {m n : ℕ} (h : point r m = point s n) :
    r = s ∧ m = n := Prod.mk.inj (code.injective (num.inj (old.inj h)))

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ (vertex ∈ U → ∀ r, ∀ᶠ n in atTop, point r n ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun h r ↦ (hu.2 h.1 r).and (hv.2 h.2 r)⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs _ hu).1
    intro hx r
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp hx
    exact ((hs U hu).2 hm r).mono fun _ h ↦ subset_sUnion_of_mem hu h

theorem embedding : IsOpenEmbedding old := by
  have hi : Function.Injective old := fun _ _ h ↦ old.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) hi
    fun U hu ↦ ⟨?_, ?_⟩
  · rwa [hi.preimage_image]
  rintro ⟨_, _, he⟩
  cases he

theorem dense : DenseRange old := by
  rintro (x | _)
  · exact subset_closure (mem_range_self _)
  refine mem_closure_iff.mpr fun U ho hx ↦ ?_
  obtain ⟨n, hn⟩ := (ho.2 hx 0).exists
  exact ⟨_, hn, mem_range_self _⟩

/-- Dense sets are open at old points and contain every row. -/
theorem submaximal : SubmaximalSpace Space := by
  intro S hs
  refine ⟨SequenceIncidence.submaximal _ (hs.preimage embedding.isOpenMap),
    fun _ r ↦ Eventually.of_forall fun n ↦ ?_⟩
  have ho : IsOpen ({point r n} : Set Space) := by
    rw [point, ← image_singleton]
    exact embedding.isOpenMap _ (SequenceIncidence.open_num _)
  obtain ⟨x, hx, hm⟩ := hs.inter_open_nonempty _ ho (singleton_nonempty _)
  exact (mem_singleton_iff.mp hx) ▸ hm

instance : SuperconnectedSpace Space where
  meet S hf hn ho := by
    have := hf.to_subtype
    have := hn.to_subtype
    obtain ⟨x, hx⟩ := SuperconnectedSpace.elim (fun i : S ↦ old ⁻¹' i.val)
      (fun i ↦ (ho i.val i.property).1.1)
      (fun i ↦ dense.exists_mem_open (ho i.val i.property).1 (ho i.val i.property).2)
    exact ⟨old x, fun s h ↦ closure_minimal (preimage_mono subset_closure)
      (isClosed_closure.preimage embedding.continuous) (hx ⟨s, h⟩)⟩

theorem compactBounded : CompactBoundedSpace Space :=
  SequenceIncidence.compactBounded.dense_image embedding.continuous dense

theorem selectivelySequential : SelectivelySequentiallyPseudocompactSpace Space :=
  SequenceIncidence.selectivelySequential.dense_image embedding.continuous dense

/-- The vertex with the open tails chosen by g. -/
def tails (g : ℝ → ℕ) : Set Space := insert vertex {x | ∃ r n, g r < n ∧ x = point r n}

theorem open_tails (g : ℝ → ℕ) : IsOpen (tails g) := by
  constructor
  · rintro s (h | ⟨r, n, _, he⟩)
    · cases h
    cases old.inj he
  exact fun _ r ↦ (eventually_gt_atTop (g r)).mono fun n hn ↦ Or.inr ⟨r, n, hn, rfl⟩

theorem misses (g : ℝ → ℕ) (r : ℝ) : point r (g r) ∉ tails g := by
  rintro (he | ⟨s, n, h, he⟩)
  · cases he
  obtain ⟨rfl, rfl⟩ := point_inj he
  exact (lt_irrefl _ h)

/-- Any countable collection of distinct rows witnesses the fan obstruction. -/
theorem not_alphaFour : ¬Alpha.Space .four Space := by
  let f : ℕ → ℝ := Nat.cast
  have hi : Function.Injective f := Nat.cast_injective
  refine Alpha.not_four_of_fan vertex (fun i ↦ point (f i)) (fun _ _ _ _ h ↦
    ⟨hi (point_inj h).1, (point_inj h).2⟩)
    (fun i ↦ tendsto_nhds.mpr fun U ho hx ↦ ho.2 hx (f i)) ?_
  intro d
  let g := d ∘ Function.invFun f
  refine ⟨_, (open_tails g).mem_nhds (mem_insert _ _), fun n ↦ ?_⟩
  simpa only [g, Function.comp_apply, Function.leftInverse_invFun hi n] using misses g (f n)

end TopologyByExample.SequenceIncidenceFan
