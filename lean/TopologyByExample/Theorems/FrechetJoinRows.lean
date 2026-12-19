/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.TbeOp0473
public import TopologyByExample.Theorems.JoinTightness
import Mathlib.Algebra.Field.ZMod

/-!
# Countable traces and the square of the row group

Tests have countably many restrictions below each countable ordinal.
The two independent values at one row give open rectangles witnessing
failure of countable o-tightness in the square.

The proofs were written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster, consolidated by Antigravity (Google's AI model) under the
direction of David R. MacIver and adapted for the main library by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326 Filter

variable {d : Ω → ℕ} {c : Ω → Ω → Color}

private theorem countable_weights (hc : CountableColumns c) (δ : Ω) :
    (range (fun β ↦ fun α : Iio δ ↦ weight c α β)).Countable := by
  refine (((OmegaOne.countable_Iio δ).image (fun β ↦ fun α : Iio δ ↦ weight c α β)).union
    ((hc δ).image (fun u (α : Iio δ) ↦ (u α).val))).mono ?_
  rintro _ ⟨β, rfl⟩
  rcases lt_or_ge β δ with hb | hb
  · exact Or.inl ⟨β, hb, rfl⟩
  refine Or.inr ⟨_, ⟨β, rfl⟩, ?_⟩
  exact funext fun α ↦ (ite_eq_left (α.property.trans_le hb)).symm

/-- Every countable set admits a countable relative neighborhood basis, even when
the point is outside the set. -/
theorem countable_neighborhoods (d : Ω → ℕ) (hc : CountableColumns c) :
    letI := (kernelBasis d c).topology
    ∀ x : Rows, ∀ C : Set Rows, C.Countable → (𝓝[C] x).IsCountablyGenerated := by
  let := (kernelBasis d c).topology
  intro x C hC
  let A : Set Ω := ⋃ y ∈ C, ((y - x).support : Set Ω)
  have hA : A.Countable := hC.biUnion fun y _ ↦ (y - x).support.finite_toSet.countable
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hA
  obtain ⟨δ, hδ⟩ := exists_gt γ
  let col := fun β ↦ fun α : Iio δ ↦ weight c α β
  classical
  let : Countable (range col) := (countable_weights hc δ).to_subtype
  let q : Ω → range col := fun β ↦ ⟨_, mem_range_self (f := col) β⟩
  let r : range col → Ω := fun u ↦ u.property.choose
  have hr (β : Ω) : col (r (q β)) = col β := (q β).property.choose_spec
  let V : ℕ × Finset (range col) → Set Rows := fun p ↦
    ((fun z ↦ x + z) '' (rowKernel d c p.1 (p.2.image r) : Set Rows)) ∩ C
  have basis : (𝓝[C] x).HasBasis (fun _ ↦ True) V := by
    refine (((kernelBasis d c).nhds_hasBasis x).inf_principal C).to_hasBasis ?_ ?_
    · rintro _ ⟨n, F, rfl⟩
      refine ⟨(n, F.image q), trivial, ?_⟩
      rintro _ ⟨⟨z, hz, rfl⟩, hy⟩
      refine ⟨⟨z, ⟨hz.1, ?_⟩, rfl⟩, hy⟩
      intro β hβ α
      by_cases hα : α ∈ z.support
      · have ha : α < δ := by
          apply lt_of_le_of_lt _ hδ
          apply hγ
          exact mem_biUnion hy (by simpa only [add_sub_cancel_left, Finset.mem_coe] using hα)
        have e : weight c α (r (q β)) = weight c α β := congrFun (hr β) ⟨α, ha⟩
        rw [← e]
        exact hz.2 _ (Finset.mem_image_of_mem r (Finset.mem_image_of_mem q hβ)) α
      rw [Finsupp.notMem_support_iff.mp hα, map_zero]
    · exact fun p _ ↦ ⟨_, ⟨p.1, p.2.image r, rfl⟩, Subset.rfl⟩
  exact basis.isCountablyGenerated

/-- Countable tightness suffices here because every countable witness has countably
generated trace of the neighborhood filter. -/
theorem frechet_kernel (hp : RowConstant d c) (hc : CountableColumns c) :
    @FrechetUrysohnSpace Rows (kernelBasis d c).topology := by
  let := (kernelBasis d c).topology
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨C, hC, hcnt, hcl⟩ := (countablyTight_kernel hp).out A x hx
  have := countable_neighborhoods d hc x C hcnt
  have := mem_closure_iff_nhdsWithin_neBot.mp hcl
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝[C] x)
  obtain ⟨N, hN⟩ := tendsto_atTop'.mp hu C self_mem_nhdsWithin
  exact ⟨fun n ↦ u (n + N), fun n ↦ hC (hN _ (Nat.le_add_left N n)),
    (hu.mono_right nhdsWithin_le_nhds).comp (tendsto_add_atTop_nat N)⟩

/-- The rectangle prescribing the two generators at a fixed row. -/
def rectangle (α : Ω) : Set (Rows × Rows) :=
  {x | x α = (1, 0)} ×ˢ {x | x α = (0, 1)}

theorem rectangle_open (d : Ω → ℕ) (c : Ω → Ω → Color) (α : Ω) :
    letI := (kernelBasis d c).topology
    IsOpen (rectangle α) := by
  let := (kernelBasis d c).topology
  have h (v : Row) : IsOpen {x : Rows | x α = v} := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦
      ((kernelBasis d c).nhds_hasBasis x).mem_iff.mpr
        ⟨_, ⟨d α + 1, ∅, rfl⟩, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    have he : z α = 0 := Finsupp.notMem_support_iff.mp
      fun ha ↦ Nat.not_succ_le_self _ (hz.1 α ha)
    change (x + z) α = v
    rw [Finsupp.add_apply, he, add_zero]
    exact hx
  exact (h _).prod (h _)

private theorem single_mem_kernel {n : ℕ} {α : Ω} {F : Finset Ω}
    (hn : n ≤ d α) (hF : ∀ β ∈ F, β ≤ α) (v : Row) :
    Finsupp.single α v ∈ rowKernel d c n F := by
  constructor
  · intro γ hγ
    have : γ = α := Finset.mem_singleton.mp (Finsupp.support_single_subset hγ)
    exact this.symm ▸ hn
  · intro β hβ γ
    by_cases he : α = γ
    · subst γ
      simp only [dot, weight, not_lt.mpr (hF β hβ), ↓reduceIte, Prod.fst_zero, mul_zero,
          Prod.snd_zero, add_zero, Finsupp.single_eq_same, AddMonoidHom.coe_mk, ZeroHom.coe_mk]
    rw [Finsupp.single_eq_of_ne (Ne.symm he), map_zero]

theorem not_countablyOTight_square (hc : RowConstant d c) :
    letI := (kernelBasis d c).topology
    ¬ FrechetJoin.CountablyOTight (Rows × Rows) := by
  let := (kernelBasis d c).topology
  have h := (kernelBasis d c).nhds_zero_hasBasis
  have hprod := h.prod_nhds h
  have hcl : ((0, 0) : Rows × Rows) ∈ closure (⋃₀ range rectangle) := by
    rw [mem_closure_iff_frequently, hprod.frequently_iff]
    rintro ⟨_, _⟩ ⟨⟨n, E, rfl⟩, ⟨m, F, rfl⟩⟩
    obtain ⟨α, hα, hd⟩ := hc.1 (max n m) ((E ∪ F).sup id)
    have hle (β) (hβ : β ∈ E ∪ F) : β ≤ α :=
      (Finset.le_sup (f := id) hβ).trans hα.le
    refine ⟨(Finsupp.single α (1, 0), Finsupp.single α (0, 1)),
      ⟨single_mem_kernel ((le_max_left _ _).trans hd)
        (fun β hβ ↦ hle β (Finset.mem_union_left _ hβ)) _,
       single_mem_kernel ((le_max_right _ _).trans hd)
        (fun β hβ ↦ hle β (Finset.mem_union_right _ hβ)) _⟩,
      mem_sUnion.mpr ⟨_, mem_range_self α, ?_⟩⟩
    simp only [rectangle, mem_prod, mem_ofPred_eq, Finsupp.single_eq_same, and_self]
  intro ht
  obtain ⟨C, hC, hcount, hzero⟩ :=
    ht (range rectangle) _ (by rintro _ ⟨α, rfl⟩; exact rectangle_open d c α) hcl
  choose i hi using fun U : C ↦ hC U.property
  have := hcount.to_subtype
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
  obtain ⟨β, hβ⟩ := exists_gt γ
  have hbase : (rowKernel d c 0 {β} : Set Rows) ∈ kernelBasis d c := ⟨0, {β}, rfl⟩
  rw [mem_closure_iff_frequently, hprod.frequently_iff] at hzero
  obtain ⟨p, ⟨hp, hq⟩, hpC⟩ :=
    hzero (rowKernel d c 0 {β}, rowKernel d c 0 {β}) ⟨hbase, hbase⟩
  obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hpC
  let α := i ⟨U, hU⟩
  have hlt : α < β := (hγ (mem_range_self _)).trans_lt hβ
  have he : rectangle α = U := hi ⟨U, hU⟩
  rw [← he] at hu
  have h₁ : dot (weight c α β) (p.1 α) = 0 := hp.2 _ (Finset.mem_singleton_self _) α
  have h₂ : dot (weight c α β) (p.2 α) = 0 := hq.2 _ (Finset.mem_singleton_self _) α
  rw [show p.1 α = (1, 0) from hu.1] at h₁
  rw [show p.2 α = (0, 1) from hu.2] at h₂
  refine (c α β).property (Prod.ext ?_ ?_)
  · simpa only [ne_eq, Prod.fst_zero, dot, weight, hlt, ↓reduceIte, AddMonoidHom.coe_mk,
      ZeroHom.coe_mk, one_mul, zero_mul, add_zero] using h₁
  · simpa only [ne_eq, Prod.snd_zero, dot, weight, hlt, ↓reduceIte, AddMonoidHom.coe_mk,
      ZeroHom.coe_mk, zero_mul, one_mul, zero_add] using h₂

end TopologyByExample.OpenProblems.Solutions.TbeOp0473
