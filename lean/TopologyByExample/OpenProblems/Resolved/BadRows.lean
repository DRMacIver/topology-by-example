/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.SigmaBad
import TopologyByExample.OpenProblems.Resolved.TestedRows
import Mathlib.Algebra.Field.ZMod

/-!
# A clopen obstruction in the square of a countably tight group

Adapt the two independent row values in Deklan Webster's solution of TBE-OP-0473.
Mark row α by these values and require a nonidentity bit at each exceptional
column for that row. The union of these open conditions is closed. Indeed,
at a prospective limit choose a column β outside the countable bit support.
Near the limit the two tests at β rule out every new marker outside its finite
row support. Only finitely many marker conditions remain to check.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Amplifier

open Set Topology Filter Solutions.MooreLSpace Solutions.TbeOp0326 Solutions.TbeOp0473

private abbrev H := Rows × S Ω

private def patch (T : Ω → Finset Ω) (b : Bit) (α : Ω) : Set (H × H) :=
  ({x : Rows | x α = (1, 0)} ×ˢ {y : S Ω | ∀ i ∈ T α, y.val i = b}) ×ˢ
  ({x : Rows | x α = (0, 1)} ×ˢ univ)

variable (T : Ω → Finset Ω) (d : Ω → ℕ) (c : Ω → Ω → Color)

private theorem closed_patches (b : Bit) (hb : b ≠ 1) :
    letI := (basis T d c).topology
    IsClosed (⋃ α, patch T b α) := by
  let := (basis T d c).topology
  refine isClosed_of_closure_subset ?_
  rintro ⟨⟨x, s⟩, y, t⟩ hz
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (SigmaProduct.countable_support s)
  obtain ⟨β, hβ⟩ := exists_gt γ
  have hs : s.val β = 1 := by
    by_contra h
    exact hβ.not_ge (hγ h)
  let D := x.support ∪ y.support
  let F := insert β (D.biUnion T)
  let n := D.sup d + 1
  let B := kernel T d c n {β}
  let N (a : Rows) := (fun u ↦ a + u) '' (B : Set Rows)
  have hn (a : Rows) : N a ∈ 𝓝 a :=
    ((basis T d c).nhds_hasBasis a).mem_iff.mpr ⟨_, ⟨n, {β}, rfl⟩, Subset.rfl⟩
  have he (a : Rows) (u : Rows) (hu : u ∈ B) (i : Ω) (hi : i ∈ D) : (a + u) i = a i := by
    have h : u i = 0 := Finsupp.notMem_support_iff.mp fun hm ↦
      Nat.not_succ_le_self _ ((hu.1 i hm).trans (Finset.le_sup (f := d) hi))
    rw [Finsupp.add_apply, h, add_zero]
  have hw := (open_test s F).mem_nhds (x := s) (fun _ _ ↦ rfl)
  have hN := prod_mem_nhds (prod_mem_nhds (hn x) hw)
    (prod_mem_nhds (hn y) (univ_mem : (univ : Set (S Ω)) ∈ 𝓝 t))
  obtain ⟨⟨⟨a, r⟩, a', r'⟩, ⟨⟨⟨u, hu, rfl⟩, hr⟩, ⟨v, hv, rfl⟩, -⟩, hmem⟩ :=
    mem_closure_iff_nhds.mp hz _ hN
  obtain ⟨α, ⟨hα, hbit⟩, hk, -⟩ := mem_iUnion.mp hmem
  change (x + u) α = (1, 0) at hα
  change (y + v) α = (0, 1) at hk
  by_cases h : α ∈ D
  · rw [he x u hu α h] at hα
    rw [he y v hv α h] at hk
    refine mem_iUnion.mpr ⟨α, ⟨hα, ?_⟩, hk, mem_univ _⟩
    intro i hi
    exact (hr i (Finset.mem_insert_of_mem
      (Finset.mem_biUnion.mpr ⟨α, h, hi⟩))).symm.trans (hbit i hi)
  have hx : x α = 0 := Finsupp.notMem_support_iff.mp
    fun hi ↦ h (Finset.mem_union_left _ hi)
  have hy : y α = 0 := Finsupp.notMem_support_iff.mp
    fun hi ↦ h (Finset.mem_union_right _ hi)
  rw [Finsupp.add_apply, hx, zero_add] at hα
  rw [Finsupp.add_apply, hy, zero_add] at hk
  have ht := trap_mem (T := T) (d := d) (c := c) (β := β) hα hk
    ⟨fun _ _ ↦ Nat.zero_le _, hu.2⟩ ⟨fun _ _ ↦ Nat.zero_le _, hv.2⟩
  exact (hb (((hbit β ht).symm.trans (hr β (Finset.mem_insert_self _ _))).trans hs)).elim

private theorem row_bad (hT : ∀ α β, β ∈ T α → β < α)
    (ht : ∀ n : ℕ, ∀ F : Finset Ω, ∃ α, n ≤ d α ∧ F ⊆ T α) :
    letI := (basis T d c).topology
    Bad (Multiplicative Rows) Ω := by
  let := (basis T d c).topology
  obtain ⟨b, hb⟩ := exists_ne (1 : Bit)
  have bits (α) : IsOpen {y : S Ω | ∀ i ∈ T α, y.val i = b} := by
    let s : S Ω := SigmaProduct.pad (T α : Set Ω) (T α).countable_toSet (fun _ ↦ b)
    have e : {y : S Ω | ∀ i ∈ T α, y.val i = b} =
        {y : S Ω | ∀ i ∈ T α, y.val i = s.val i} := by
      ext y
      have h (i) (hi : i ∈ T α) : s.val i = b :=
        SigmaProduct.padFun_of_mem (fun _ : ↥(T α : Set Ω) ↦ b) hi
      exact ⟨fun h' i hi ↦ (h' i hi).trans (h i hi).symm,
        fun h' i hi ↦ (h' i hi).trans (h i hi)⟩
    rw [e]
    exact open_test s (T α)
  have hop (α) : IsOpen (patch T b α) :=
    ((row_open T d c α _).prod (bits α)).prod ((row_open T d c α _).prod isOpen_univ)
  refine ⟨⋃ α, patch T b α, ⟨closed_patches T d c b hb, isOpen_iUnion hop⟩, ?_, ?_⟩
  · intro s h
    obtain ⟨α, ⟨hα, -⟩, -⟩ := mem_iUnion.mp (show ((0, s), (0, 1)) ∈ ⋃ α, patch T b α from h)
    change (0 : Rows) α = (1, 0) at hα
    exact zero_ne_one (α := ZMod 2) (congrArg Prod.fst hα)
  have step {W : Set H} (hW : W ∈ 𝓝 ((0, 1) : H)) :
      ∃ n E, ∀ x ∈ kernel T d c n E, (x, (1 : S Ω)) ∈ W := by
    have hf : Continuous (fun x : Rows ↦ (x, (1 : S Ω))) :=
      continuous_id.prodMk continuous_const
    have hw : (fun x : Rows ↦ (x, (1 : S Ω))) ⁻¹' W ∈ 𝓝 (0 : Rows) :=
      hf.continuousAt.preimage_mem_nhds hW
    obtain ⟨_, ⟨n, E, rfl⟩, hs⟩ := (basis T d c).nhds_zero_hasBasis.mem_iff.mp hw
    exact ⟨n, E, fun _ hx ↦ hs hx⟩
  intro U hU
  change U ∈ 𝓝 (((0, 1), (0, 1)) : H × H) at hU
  obtain ⟨V, hV, W, hW, hsub⟩ := mem_nhds_prod_iff.mp hU
  obtain ⟨n, E, he⟩ := step hV
  obtain ⟨m, F, hf⟩ := step hW
  obtain ⟨α, hd, hα⟩ := ht (max n m) (E ∪ F)
  have hx := single_mem_kernel (c := c) ((le_max_left _ _).trans hd) hT
    (Finset.subset_union_left.trans hα) ((1, 0) : Row)
  have hy := single_mem_kernel (c := c) ((le_max_right _ _).trans hd) hT
    (Finset.subset_union_right.trans hα) ((0, 1) : Row)
  let s : S Ω := SigmaProduct.pad (T α : Set Ω) (T α).countable_toSet (fun _ ↦ b)
  let g : (Multiplicative Rows × S Ω) × (Multiplicative Rows × S Ω) :=
    ((Multiplicative.ofAdd (Finsupp.single α (1, 0)), 1),
      (Multiplicative.ofAdd (Finsupp.single α (0, 1)), 1))
  have hg : g ∈ V ×ˢ W := ⟨he _ hx, hf _ hy⟩
  refine ⟨g, hsub hg, s, ?_⟩
  simp only [g, Prod.mk_mul_mk, one_mul, mul_one]
  refine mem_iUnion.mpr ⟨α, ⟨Finsupp.single_eq_same, ?_⟩, Finsupp.single_eq_same, mem_univ _⟩
  intro i hi
  exact SigmaProduct.padFun_of_mem (fun _ : ↥(T α : Set Ω) ↦ b) hi

/-- A countably tight Hausdorff abelian group witnessing the clopen obstruction. -/
public theorem bad_example :
    ∃ (G I : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ CountablyTightSpace G ∧ Bad G I := by
  obtain ⟨d, c, hc, -⟩ := exists_coloring
  obtain ⟨T, hT, ht⟩ := traps d hc.1
  let := (basis T d c).topology
  have : IsTopologicalAddGroup Rows := (basis T d c).isTopologicalAddGroup
  exact ⟨Multiplicative Rows, Ω, inferInstance, inferInstance, inferInstance,
    t2_rows T d c, tight_rows T hc, row_bad T d c hT ht⟩

end TopologyByExample.OpenProblems.Resolved.Amplifier
