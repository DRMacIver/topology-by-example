/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidCubeQuotient.Labels
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Collapsing the labelled clusters of a cube

Each coordinate varies on at most one cluster, so the identification relation is closed.
An automorphism preserving the sizes of the fibres must fix the images of all centres.
These form a dense subset of the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology Cardinal Filter
open scoped Cardinal

namespace TopologyByExample.RigidCubeQuotient.Data

open RigidCellLabels

variable {B : Type} (d : Data B)

/-- Identify points belonging to the same labelled cluster. -/
def classes : Setoid (Coord → B) where
  r x y := x = y ∨ ∃ a, x ∈ d.cluster a ∧ y ∈ d.cluster a
  iseqv := by
    refine ⟨fun x ↦ .inl rfl, ?_, ?_⟩
    · rintro x y (rfl | ⟨a, hx, hy⟩)
      · exact .inl rfl
      · exact .inr ⟨a, hy, hx⟩
    · rintro x y z (rfl | ⟨a, hx, hy⟩) h
      · exact h
      rcases h with rfl | ⟨b, hy', hz⟩
      · exact .inr ⟨a, hx, hy⟩
      obtain rfl := d.cluster_unique hy hy'
      exact .inr ⟨a, hx, hz⟩

/-- The quotient of the cube. -/
def Space := Quotient d.classes

/-- The canonical map to the quotient. -/
def proj : (Coord → B) → d.Space := Quotient.mk d.classes

/-- Every quotient point is represented by a point in the cube. -/
theorem surjective_proj : Surjective d.proj := Quotient.mk_surjective

private theorem eq_proj {x y : Coord → B} : d.proj x = d.proj y ↔
    x = y ∨ ∃ a, x ∈ d.cluster a ∧ y ∈ d.cluster a := Quotient.eq

private theorem block_of_ne {x y : Coord → B} {i : Coord} (he : d.proj x = d.proj y)
    (hne : x i ≠ y i) :
    ∃ a, i ∈ block a ∧ x ∈ d.cluster a ∧ y ∈ d.cluster a := by
  obtain ⟨a, hx, hy⟩ := (d.eq_proj.mp he).resolve_left (fun h ↦ hne (congrFun h i))
  exact ⟨a, by_contra fun hn ↦ hne ((hx.1 i hn).trans (hy.1 i hn).symm), hx, hy⟩

private theorem unique_block {a b : CellIndex} {i : Coord} (ha : i ∈ block a)
    (hb : i ∈ block b) : a = b := by
  obtain ⟨j, rfl⟩ := ha
  obtain ⟨k, hk⟩ := hb
  exact (congrArg Sigma.fst (Sum.inr.inj hk)).symm

/-- At most one fibre straddles any given coordinate. -/
theorem cut : ∀ x y z w, d.proj x = d.proj y → d.proj z = d.proj w →
    ∀ i : Coord, x i ≠ y i → z i ≠ w i → d.proj x = d.proj z := by
  intro x y z w hxy hzw i hn hm
  obtain ⟨a, hi, hx, _⟩ := d.block_of_ne hxy hn
  obtain ⟨b, hj, hz, _⟩ := d.block_of_ne hzw hm
  obtain rfl := unique_block hi hj
  exact d.eq_proj.mpr (.inr ⟨a,hx,hz⟩)

/-- The coordinates on all the marker rows are preserved. -/
theorem row {x y : Coord → B} (h : d.proj x = d.proj y) (a : CellIndex) (n : ℕ) :
    x (.inl (a,n)) = y (.inl (a,n)) := by
  by_contra hn
  obtain ⟨b, ⟨j,hj⟩, _⟩ := d.block_of_ne h hn
  contradiction

/-- The constant background vector belongs to a singleton class. -/
theorem zero_fiber (x : Coord → B) (h : d.proj x = d.proj (fun _ ↦ d.zero)) :
    x = (fun _ ↦ d.zero) := by
  classical
  apply (d.eq_proj.mp h).resolve_right
  rintro ⟨a, _, ha⟩
  let k : ℕ → Coord := fun n ↦ .inl (a, n)
  have hi : Injective k := by intro i j he; simpa [k] using he
  let F := (d.patterns a).image Prod.fst
  obtain ⟨n, hn⟩ := ((F.finite_toSet).preimage hi.injOn).exists_notMem
  have fa : ¬∃ t, (k n, t) ∈ d.patterns a := by
    rintro ⟨t, ht⟩
    exact hn (Finset.mem_image.mpr ⟨(k n, t), ht, rfl⟩)
  have he : d.zero = d.centre a (k n) := ha.1 _ (by simp [block, k])
  rw [centre, dite_eq_right fa] at he
  exact d.ne (by simpa [marker, k] using he)

/-- An uncountable set of coordinates constant on every fibre. -/
theorem free : ∃ D : Set Coord, ¬ D.Countable ∧
    ∀ x y, d.proj x = d.proj y → ∀ i ∈ D, x i = y i := by
  let f : CellIndex → Coord := fun a ↦ .inl (a,0)
  refine ⟨range f, ?_, ?_⟩
  · intro hc
    have hi : Injective f := by intro a b h; simpa [f] using h
    have h := mk_le_aleph0_iff.mpr hc.to_subtype
    rw [mk_range_eq f hi] at h
    exact continuum_lt_index.not_ge (h.trans aleph0_le_continuum)
  · rintro x y h i ⟨a, rfl⟩
    exact d.row h a 0

variable [TopologicalSpace B]

instance : TopologicalSpace d.Space := inferInstanceAs (TopologicalSpace (Quotient d.classes))

private theorem quotient_proj : IsQuotientMap d.proj :=
  isQuotientMap_quotient_mk'

/-- Projection is continuous for the product topology. -/
theorem continuous_proj : Continuous d.proj := d.quotient_proj.continuous

instance [CompactSpace B] : CompactSpace d.Space :=
  d.surjective_proj.compactSpace d.continuous_proj

variable [T2Space B]

private theorem closed_relation :
    IsClosed {p : (Coord → B) × (Coord → B) | d.proj p.1 = d.proj p.2} := by
  apply isClosed_iff_frequently.mpr
  intro p hp
  apply d.eq_proj.mpr
  by_cases he : p.1 = p.2
  · exact .inl he
  obtain ⟨i, hi⟩ := Function.ne_iff.mp he
  have hn : ∀ᶠ z : (Coord → B) × (Coord → B) in 𝓝 p, z.1 i ≠ z.2 i :=
    (isOpen_ne_fun ((continuous_apply i).comp continuous_fst)
      ((continuous_apply i).comp continuous_snd)).mem_nhds hi
  obtain ⟨z,hz,hzi⟩ := (hp.and_eventually hn).exists
  obtain ⟨a, ha, _⟩ := d.block_of_ne hz hzi
  refine .inr ⟨a, isClosed_iff_frequently.mp
    ((d.closed_cluster a).prod (d.closed_cluster a)) p ?_⟩
  apply (hp.and_eventually hn).mono
  rintro q ⟨hq,hqi⟩
  obtain ⟨b,hb,hx,hy⟩ := d.block_of_ne hq hqi
  obtain rfl := unique_block ha hb
  exact ⟨hx,hy⟩

instance [CompactSpace B] : T2Space d.Space := by
  have proper : IsProperMap d.proj := by
    refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr
      ⟨d.continuous_proj, ?_, ?_⟩
    · intro S hs
      apply d.quotient_proj.isCoinducing.isClosed_preimage.mp
      have h := ((hs.preimage continuous_fst).inter d.closed_relation).isCompact
      convert (h.image continuous_snd).isClosed using 1
      ext x
      simp [mem_image]
    · intro z
      obtain ⟨y, rfl⟩ := d.surjective_proj z
      exact (d.closed_relation.preimage
        (continuous_id.prodMk (continuous_const (y := y)))).isCompact
  have prod := proper.prodMap proper
  have hq := prod.isClosedMap.isQuotientMap prod.continuous
    (d.surjective_proj.prodMap d.surjective_proj)
  exact t2_iff_isClosed_diagonal.mpr (hq.isCoinducing.isClosed_preimage.mp d.closed_relation)

omit [TopologicalSpace B] [T2Space B] in
private theorem cluster_fiber (a : CellIndex) :
    d.proj ⁻¹' {d.proj (d.centre a)} = d.cluster a := by
  ext x
  change d.proj x = d.proj (d.centre a) ↔ _
  rw [d.eq_proj]
  constructor
  · rintro (rfl | ⟨b, hx, hc⟩)
    · exact d.centre_mem a
    · obtain rfl := d.cluster_unique hc (d.centre_mem a)
      exact hx
  · exact fun hx ↦ .inr ⟨a,hx,d.centre_mem a⟩

omit [TopologicalSpace B] [T2Space B] in
private theorem unique_size (a : CellIndex) (p : d.Space)
    (he : #(d.proj ⁻¹' {p}) = label (0, a)) : p = d.proj (d.centre a) := by
  obtain ⟨x, rfl⟩ := d.surjective_proj p
  by_cases h : ∃ b, x ∈ d.cluster b
  · obtain ⟨b,hb⟩ := h
    have hq : d.proj x = d.proj (d.centre b) :=
      d.eq_proj.mpr (.inr ⟨b,hb,d.centre_mem b⟩)
    rw [hq, d.cluster_fiber, d.cluster_size] at he
    obtain rfl : b = a := congrArg Prod.snd (label_injective he)
    exact hq
  have hs : d.proj ⁻¹' {d.proj x} ⊆ {x} := by
    intro y hy
    exact (d.eq_proj.mp hy).resolve_right fun ⟨b,_,hx⟩ ↦ h ⟨b,hx⟩
  have hk := mk_le_mk_of_subset hs
  rw [he, mk_singleton] at hk
  exact False.elim ((aleph0_lt_continuum.trans_le (continuum_le_label _)).not_ge
    (hk.trans one_le_aleph0))

/-- Preservation of fibre sizes suffices to prove rigidity. -/
theorem rigid_of_fiber_card [CompactSpace B] (hc : ∀ (h : d.Space ≃ₜ d.Space) (p : d.Space),
    #(d.proj ⁻¹' {p}) = #(d.proj ⁻¹' {h p})) : RigidSpace d.Space := by
  constructor
  intro h
  have dense := d.surjective_proj.denseRange.comp
    (show DenseRange d.centre from d.dense_centres) d.continuous_proj
  have eq : (h : d.Space → d.Space) = id := by
    apply dense.equalizer h.continuous continuous_id
    funext a
    apply d.unique_size a
    rw [Function.comp_apply, Function.comp_apply, ← hc, d.cluster_fiber, d.cluster_size]
  ext p
  exact congrFun eq p

omit [T2Space B] in
/-- The untouched rows give a continuous copy of a large Cantor cube. -/
theorem contains_cube : ∃ f : (CellIndex → Bool) → d.Space, Continuous f ∧ Injective f := by
  let g : (CellIndex → Bool) → Coord → B := fun x i ↦
    match i with
    | .inl (a,_) => if x a then d.one else d.zero
    | .inr _ => d.zero
  refine ⟨d.proj ∘ g, d.continuous_proj.comp (continuous_pi fun i ↦ ?_), ?_⟩
  · rcases i with ⟨a,n⟩ | p
    · exact (continuous_of_discreteTopology
        (f := fun b : Bool ↦ if b then d.one else d.zero)).comp (continuous_apply a)
    · exact continuous_const
  · intro x y h
    funext a
    have he := d.row h a 0
    simp only [g] at he
    cases hx : x a <;> cases hy : y a <;> simp [hx,hy,d.ne,Ne.symm d.ne] at he ⊢

end TopologyByExample.RigidCubeQuotient.Data
