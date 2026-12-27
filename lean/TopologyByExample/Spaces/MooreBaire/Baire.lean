/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreBaire.Tree
public import TopologyByExample.Theorems.Develop
public import Mathlib.Topology.Baire.Lemmas

/-!
# A cylinder forced by the Baire property

Inside any given open copy choose simultaneous traces of neighbourhoods
refining the development. Their prefixes are compatible by density of the
embedded space. Requiring arbitrarily late ones forces a missing sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.MooreBaire

open Space

variable {Y : Type*} [TopologicalSpace Y] {e : Space → Y} {t : Node}

private def good (e : Space → Y) (t : Node) (n : ℕ) (G : Y → Set Y) : Set (Set Y) :=
  {U | IsOpen U ∧ ∃ (b : Y) (q : Q) (k j : ℕ), U ⊆ G b ∧ e ⁻¹' U = cyl t q.val k ∧
    n ≤ j ∧ j < k ∧ q.val j = true}

private theorem refine_good (he : IsEmbedding e) (t : Node) (n : ℕ) (G : Y → Set Y)
    (hg : ∀ y, IsOpen (G y) ∧ y ∈ G y)
    {O : Set Y} (ho : IsOpen O) (p : Q) (hp : e (leaf t p) ∈ O) :
    (O ∩ ⋃₀ good e t n G).Nonempty := by
  let b := e (leaf t p)
  have h : IsOpen (e ⁻¹' (O ∩ G b)) := (ho.inter (hg b).1).preimage he.continuous
  obtain ⟨m, hm⟩ := open_iff.mp h (leaf t p) ⟨hp, (hg b).2⟩
  let j := max m n
  obtain ⟨q, hq, hq'⟩ := exists_extend p.val j true
  have hs : cyl t q.val (j + 1) ⊆ e ⁻¹' (O ∩ G b) :=
    (cyl_sub (hq.shorten (le_max_left _ _)) ((le_max_left _ _).trans (Nat.le_succ _))).trans hm
  obtain ⟨H, hH, hH'⟩ := he.isInducing.isOpen_iff.mp (cyl_open t q.val (j + 1))
  have hU : e ⁻¹' (H ∩ (O ∩ G b)) = cyl t q.val (j + 1) := by
    rw [preimage_inter, hH', inter_eq_left.mpr hs]
  have hx : leaf t q ∈ cyl t q.val (j + 1) := ⟨rfl, Same.refl _ _⟩
  refine ⟨e (leaf t q), (hs hx).1, H ∩ (O ∩ G b), ?_, ?_⟩
  · exact ⟨hH.inter (ho.inter (hg b).1), b, q, j + 1, j, fun _ hu ↦ hu.2.2, hU,
      le_max_right _ _, Nat.lt_succ_self _, hq'⟩
  exact (show leaf t q ∈ e ⁻¹' (H ∩ (O ∩ G b)) by rw [hU]; exact hx)

private theorem dense_good (he : IsEmbedding e) (hd : DenseRange e)
    {V : Set Y} (hv : IsOpen V) (ht : e ⁻¹' V = cyl t (fun _ ↦ false) 0)
    (n : ℕ) (G : Y → Set Y) (hg : ∀ y, IsOpen (G y) ∧ y ∈ G y) :
    Dense (⋃₀ good e t n G ∪ (closure V)ᶜ) := by
  refine dense_iff_inter_open.mpr ?_
  rintro O ho ⟨y, hy⟩
  by_cases h : y ∈ closure V
  · obtain ⟨a, ha, ha'⟩ := hd.exists_mem_open (ho.inter hv)
      (mem_closure_iff.mp h O ho hy)
    have hx : a ∈ cyl t (fun _ ↦ false) 0 := ht ▸ (show a ∈ e ⁻¹' V from ha')
    cases a with
    | leaf u p =>
      obtain ⟨rfl, _⟩ := mem_cyl.mp hx
      obtain ⟨z, hz, hz'⟩ := refine_good he t n G hg ho p ha
      exact ⟨z, hz, Or.inl hz'⟩
    | point _ => exact hx.elim
  exact ⟨y, hy, Or.inr h⟩

private theorem good_point [BaireSpace Y] (he : IsEmbedding e) (hd : DenseRange e)
    (t : Node) (G : ℕ → Y → Set Y) (hg : ∀ n y, IsOpen (G n y) ∧ y ∈ G n y) :
    ∃ y, ∀ n, ∃ U ∈ good e t n (G n), y ∈ U := by
  obtain ⟨V, hv, ht⟩ := he.isInducing.isOpen_iff.mp (cyl_open t (fun _ ↦ false) 0)
  have hne : V.Nonempty := by
    refine ⟨e (leaf t default), ?_⟩
    change leaf t default ∈ e ⁻¹' V
    rw [ht]
    exact ⟨rfl, Same.refl _ _⟩
  have hden := dense_iInter_of_isOpen_nat (fun n ↦
    (isOpen_sUnion (fun U (hu : U ∈ good e t n (G n)) ↦ hu.1)).union
      (isClosed_closure (s := V)).isOpen_compl)
    (fun n ↦ dense_good he hd hv ht n (G n) (hg n))
  obtain ⟨y, hy, hy'⟩ := hden.exists_mem_open hv hne
  exact ⟨y, fun n ↦ (mem_iInter.mp hy n).resolve_right (fun h ↦ h (subset_closure hy'))⟩

private theorem compatible (hd : DenseRange e) {y : Y} {U V : Set Y}
    (hu : IsOpen U) (hv : IsOpen V) (hy : y ∈ U) (hy' : y ∈ V)
    {x z : Bits} {m n : ℕ} (hu' : e ⁻¹' U = cyl t x m) (hv' : e ⁻¹' V = cyl t z n)
    {i : ℕ} (him : i < m) (hin : i < n) : x i = z i := by
  obtain ⟨a, ha, ha'⟩ := hd.exists_mem_open (hu.inter hv) ⟨y, hy, hy'⟩
  have h : a ∈ cyl t x m := hu' ▸ (show a ∈ e ⁻¹' U from ha)
  have h' : a ∈ cyl t z n := hv' ▸ (show a ∈ e ⁻¹' V from ha')
  cases a with
  | leaf _ _ => exact (h.2 _ him).trans (h'.2 _ hin).symm
  | point _ => exact h.elim

theorem rich_point [BaireSpace Y] [Develop.Developable Y]
    (he : IsEmbedding e) (hd : DenseRange e) (t : Node) :
    ∃ y : Y, ∃ r : R, ∀ U, IsOpen U → y ∈ U → ∃ k, cyl t r.val k ⊆ e ⁻¹' U := by
  obtain ⟨G, hg, hs⟩ := Develop.Developable.out (X := Y)
  obtain ⟨y, hy⟩ := good_point he hd t G hg
  choose H hH hy' using hy
  have hx (n) : ∃ (b : Y) (q : Q) (k j : ℕ), H n ⊆ G n b ∧
      e ⁻¹' H n = cyl t q.val k ∧ n ≤ j ∧ j < k ∧ q.val j = true := (hH n).2
  choose b q k j hG ht hn hj hq using hx
  let x : Bits := fun i ↦ (q i).val i
  have heq (n) : Same (k n) (q n).val x := fun i hi ↦
    compatible hd (hH n).1 (hH i).1 (hy' n) (hy' i) (ht n) (ht i) hi
      ((hn i).trans_lt (hj i))
  have hx' : ∀ n, ∃ i ≥ n, x i = true := fun n ↦
    ⟨j n, hn n, (heq n _ (hj n)).symm.trans (hq n)⟩
  refine ⟨y, ⟨x, hx'⟩, ?_⟩
  intro U hu hu'
  obtain ⟨n, h⟩ := hs y U (hu.mem_nhds hu')
  have hsub : H n ⊆ U := (hG n).trans (h (b n) (hG n (hy' n)))
  refine ⟨k n, (cyl_sub (heq n) le_rfl).trans ?_⟩
  rw [← ht]
  exact preimage_mono hsub

/-- In a regular Baire developable extension, any embedding of the tree of
countable copies fails to be dense. -/
theorem not_dense [RegularSpace Y] [BaireSpace Y] [Develop.Developable Y]
    (he : IsEmbedding e) : ¬ DenseRange e := by
  intro hd
  choose y r hy using fun t ↦ rich_point he hd t
  obtain ⟨f, hf⟩ := exists_branch r
  obtain ⟨V, hv, ht⟩ := he.isInducing.isOpen_iff.mp (fan_open f 0)
  have hp : e (point f) ∈ V := by
    change point f ∈ e ⁻¹' V
    rw [ht]
    exact rfl
  obtain ⟨K, hk, hcl, hkv⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hp)
  obtain ⟨n, hn⟩ := basic_basis (he.continuous.continuousAt.preimage_mem_nhds hk)
  let t := stem f n
  have hmem : y t ∈ K := by
    by_contra h
    obtain ⟨m, hm⟩ := hy t Kᶜ hcl.isOpen_compl h
    obtain ⟨q, hq, heq⟩ := (split_cylinder (r t) m).1
    have hq' : q ∈ W (f n) := by rw [hf]; exact hq
    exact hm (show leaf t q ∈ cyl t (r t).val m from ⟨rfl, heq⟩)
      (hn (mem_fan.mpr ⟨le_rfl, hq'⟩))
  obtain ⟨m, hm⟩ := hy t V hv (hkv hmem)
  obtain ⟨q, hq, heq⟩ := (split_cylinder (r t) m).2
  have h : leaf t q ∈ fan f 0 := ht ▸ hm (show leaf t q ∈ cyl t (r t).val m from ⟨rfl, heq⟩)
  have hq' := (mem_fan.mp h).2
  rw [hf] at hq'
  exact hq hq'

end TopologyByExample.MooreBaire
