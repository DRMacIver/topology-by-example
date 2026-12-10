/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp4406.Boxes

/-!
# Open compact pieces that generate the Σ-product

The Lean proof in this file was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean; it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4406

open ArhangelskiiTkachenkoGroups1

private abbrev C := Fin 3
private abbrev Labels := C × (C × Index)

private theorem size_labels : #Labels = ℵ₁ := by
  have h : (3 : Cardinal.{0}) ≤ ℵ₁ :=
    (by norm_num : (3 : Cardinal.{0}) ≤ ℵ₀).trans aleph0_lt_aleph_one.le
  simp only [Labels, C, Index, mk_prod, lift_id, mk_fin, mk_out, Nat.cast_ofNat]
  rw [mul_eq_right aleph0_lt_aleph_one.le h (by norm_num)]
  exact mul_eq_right aleph0_lt_aleph_one.le h (by norm_num)

variable {I : Type}

private noncomputable def marker (e : I ≃ Labels) (k : C) (j : Index) (i : I) : ℝ := by
  classical
  exact if (e i).2 = (k, j) then 1 else 0

private def cell (e : I ≃ Labels) (b : Index → I → ℕ) (k : C) (j : Index) : Set (I → ℝ) :=
  univ.pi fun i ↦ if (e i).1 = k then Icc (-(b j i : ℝ)) (b j i) else {marker e k j i}

private theorem cell_compact (e : I ≃ Labels) (b : Index → I → ℕ)
    (k : C) (j : Index) : IsCompact (cell e b k j) :=
  isCompact_univ_pi fun i ↦ by split <;> first | exact isCompact_Icc | exact isCompact_singleton

private theorem cell_support (e : I ≃ Labels) (b : Index → I → ℕ)
    (support : ∀ j, {i | b j i ≠ 0}.Countable)
    {k j x} (h : x ∈ cell e b k j) : {i | x i ≠ 0}.Countable := by
  classical
  apply ((support j).union (countable_range fun l : C ↦ e.symm (l, k, j))).mono
  intro i hi
  by_contra hn
  have zero : b j i = 0 := by_contra fun hb ↦ hn (Or.inl hb)
  have off : (e i).2 ≠ (k, j) := fun he ↦ hn (Or.inr ⟨(e i).1, by simp [← he]⟩)
  have hc := h i (mem_univ _)
  change x i ∈ (if (e i).1 = k then Icc (-(b j i : ℝ)) (b j i) else {marker e k j i}) at hc
  split at hc
  · exact hi (by simpa [zero] using hc)
  · exact hi (by simpa [marker, off] using hc)

private def family (e : I ≃ Labels) (b : Index → I → ℕ) : Set (SigmaProduct I ℝ 0) :=
  {x | ∃ k j, x.val ∈ cell e b k j}

private def zone (e : I ≃ Labels) (k : C) (j : Index) : Set (I → ℝ) :=
  ⋂ l : C, ⋂ (_ : l ≠ k), {x | 0 < x (e.symm (l, k, j))}

private theorem zone_open (e : I ≃ Labels) (k : C) (j : Index) : IsOpen (zone e k j) :=
  isOpen_iInter_of_finite fun _ ↦ isOpen_iInter_of_finite fun _ ↦
    isOpen_lt continuous_const (continuous_apply _)

private theorem zone_iff (e : I ≃ Labels) (b : Index → I → ℕ)
    {k l : C} {j u : Index} {x : I → ℝ} (hx : x ∈ cell e b l u) :
    x ∈ zone e k j ↔ (l, u) = (k, j) := by
  classical
  have tag (v : C) (hv : v ≠ l) :
      x (e.symm (v, k, j)) = if (k, j) = (l, u) then 1 else 0 := by
    have h := hx (e.symm (v, k, j)) (mem_univ _)
    simpa [cell, Equiv.apply_symm_apply, hv, marker] using h
  constructor
  · intro hz
    obtain ⟨v, hv, hv'⟩ := (by decide : ∀ a b : C, ∃ c : C, c ≠ a ∧ c ≠ b) k l
    have pos := mem_iInter.mp (mem_iInter.mp hz v) hv
    change 0 < x (e.symm (v, k, j)) at pos
    by_contra hn
    simp [tag v hv', Ne.symm hn] at pos
  · rintro he
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    apply mem_iInter.mpr
    intro v
    apply mem_iInter.mpr
    intro hv
    change 0 < x (e.symm (v, l, u))
    simp [tag v hv]

private theorem family_lc (e : I ≃ Labels) (b : Index → I → ℕ)
    (support : ∀ j, {i | b j i ≠ 0}.Countable) :
    LocallyCompactSpace (family e b) := by
  let f (a : family e b) := a.val.val
  have he : IsInducing (Subtype.val : SigmaProduct I ℝ 0 → I → ℝ) := ⟨rfl⟩
  have hf : IsInducing f := he.comp (show IsInducing (Subtype.val : family e b → _) from ⟨rfl⟩)
  have : WeaklyLocallyCompactSpace (family e b) := by
    constructor
    intro a
    obtain ⟨k, j, ha⟩ := a.property
    refine ⟨f ⁻¹' cell e b k j, hf.isCompact_iff.mpr ?_, ?_⟩
    · rw [image_preimage_eq_of_subset]
      · exact cell_compact e b k j
      · intro x hx
        exact ⟨⟨⟨x, cell_support e b support hx⟩, k, j, hx⟩, rfl⟩
    · apply mem_of_superset ((zone_open e k j).preimage hf.continuous |>.mem_nhds
        ((zone_iff e b ha).mpr rfl))
      intro x hx
      obtain ⟨l, u, hxu⟩ := x.property
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj ((zone_iff e b hxu).mp hx)
      exact hxu
  infer_instance

private def encode (e : I ≃ Labels) (k : C) (j : Index) (x : I → ℝ) (i : I) : ℝ :=
  if (e i).1 = k then x i else marker e k j i

private theorem encode_mem (e : I ≃ Labels) (b : Index → I → ℕ)
    {k j} {x : I → ℝ} (h : ∀ i, |x i| ≤ b j i) :
    encode e k j x ∈ cell e b k j := by
  intro i _
  change (if _ then _ else _) ∈ (if (e i).1 = k then _ else _)
  by_cases hi : (e i).1 = k
  · rw [ite_eq_left hi, ite_eq_left hi]
    exact abs_le.mp (h i)
  · simp [hi]

/-- A pointwise dominating family of size ℵ₁ yields locally compact generators. -/
theorem sufficient (hd : SmallDom) :
    At468SigmaProductRealsOmegaOneLocallyCompactGeneratingSubspace := by
  classical
  intro I size
  let e := (Cardinal.eq.mp (size.trans size_labels.symm)).some
  obtain ⟨b, support, hb⟩ := boxes size hd
  refine ⟨family e b, family_lc e b support, ?_⟩
  intro H incl x
  obtain ⟨j, hj⟩ := hb x
  have gen {k} {y : I → ℝ} (hy : ∀ i, |y i| ≤ b j i) : encode e k j y ∈ H := by
    have h := encode_mem e b (k := k) hy
    exact incl ⟨_, cell_support e b support h⟩ ⟨k, j, h⟩
  let g (k : C) := encode e k j x.val - encode e k j 0
  have hg (k : C) : g k ∈ H := H.sub_mem (gen hj) (gen (by simp))
  have eqn : (∑ k : C, g k) = x.val := by
    funext i
    simp only [Finset.sum_apply, g, Pi.sub_apply, encode]
    simp [ite_sub_ite]
  exact eqn ▸ H.sum_mem (fun k _ ↦ hg k)

/-- The printed generator assertion is equivalent to pointwise domination by ℵ₁ functions. -/
theorem characterization :
    At468SigmaProductRealsOmegaOneLocallyCompactGeneratingSubspace ↔ SmallDom :=
  ⟨necessary, sufficient⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4406
