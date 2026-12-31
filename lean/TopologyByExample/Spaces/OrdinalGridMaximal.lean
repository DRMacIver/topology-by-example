/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalGridTopology
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.ClosedBlockTests

/-!
# Maximality away from the endpoint and failure of the fourth α-property

First test infinite sets against the rows and columns. If all those
traces are finite, the grid part is covered by the additional grid
blocks in the sense of maximal almost disjoint families. The same
argument precludes an α₄ amalgamation across the extra columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Topology Filter Cardinal

namespace TopologyByExample.OrdinalGrid

noncomputable section

theorem grid_hit {S : Set Grid} (hi : S.Infinite)
    (hr : ∀ n, (S ∩ row n).Finite) (hc : ∀ y, (S ∩ col y).Finite) :
    ∃ y, (S ∩ gridAt y).Infinite ∧ ordAt y = ∅ := by
  have hct : S.Countable := by
    refine (countable_iUnion fun n ↦ (hr n).countable).mono fun z hz ↦ ?_
    exact mem_iUnion.mpr ⟨z.1, hz, rfl⟩
  obtain ⟨A, ha, h⟩ := (family GridBlock).hit S ⟨hct, hr, hc⟩ hi
  refine ⟨code (.inr (.inl ⟨A, ha⟩)), ?_⟩
  rw [gridAt_code, ordAt_code]
  exact ⟨h, rfl⟩

private theorem hit_cell {S : Set Space} {y} (h : ((cell ⁻¹' S) ∩ (col y ∪ gridAt y)).Infinite) :
    (S ∩ vertical y).Infinite := by
  refine (h.image cell_inj.injOn).mono ?_
  rintro _ ⟨z, hz, rfl⟩
  exact ⟨hz.1, .inl (mem_image_of_mem cell hz.2)⟩

/-- Every infinite set missing the endpoint meets a block missing it infinitely often. -/
theorem maximal : ClosedBlocks.MaximalOff block top := by
  intro S hs hi
  by_cases ho : (base ⁻¹' S).Infinite
  · obtain ⟨A, ha, h⟩ := ordinal_hit _ ho
    let y := code (.inl ⟨A, ha⟩)
    refine ⟨.inr (.inl y), top_not_vertical y, (h.image base_inj.injOn).mono ?_⟩
    rintro _ ⟨a, hA, rfl⟩
    refine ⟨hA.1, base_mem_vertical.mpr ?_⟩
    unfold y
    rw [ordAt_code]
    exact hA.2
  let T := cell ⁻¹' S
  have ht : T.Infinite := by
    intro hf
    refine hi (((not_infinite.mp ho).image base |>.union (hf.image cell)).subset ?_)
    intro x hx
    rcases cases x with rfl | ⟨a, rfl⟩ | ⟨z, rfl⟩
    · exact (hs hx).elim
    · exact .inl ⟨a, hx, rfl⟩
    · exact .inr ⟨z, hx, rfl⟩
  by_cases hr : ∃ n, (T ∩ row n).Infinite
  · obtain ⟨n, h⟩ := hr
    refine ⟨.inl n, ?_, (h.image cell_inj.injOn).mono ?_⟩
    · rintro ⟨z, -, he⟩
      exact cell_ne_interval z _ he
    · rintro _ ⟨z, hz, rfl⟩
      exact ⟨hz.1, mem_image_of_mem _ hz.2⟩
  by_cases hc : ∃ y, (T ∩ col y).Infinite
  · obtain ⟨y, h⟩ := hc
    exact ⟨.inr (.inl y), top_not_vertical y, hit_cell
      (h.mono (inter_subset_inter Subset.rfl subset_union_left))⟩
  push Not at hr hc
  obtain ⟨y, h, -⟩ := grid_hit ht hr hc
  exact ⟨.inr (.inl y), top_not_vertical y, hit_cell
    (h.mono (inter_subset_inter Subset.rfl subset_union_right))⟩

/-- The endpoint is inaccessible by sequences. -/
theorem complement_seqClosed : IsSeqClosed ({top}ᶜ : Set Space) :=
  presentation.complement_seqClosed maximal

/-- The columns assigned to the distinguished ordinal. -/
def extra (n : ℕ) : Label := code (.inr (.inr (.inr n)))

theorem extra_inj : Function.Injective extra :=
  code.injective.comp (Sum.inr_injective.comp (Sum.inr_injective.comp Sum.inr_injective))

private theorem column_trace (y : Label) : cell '' col y ⊆ vertical y :=
  fun _ hx ↦ .inl (image_mono subset_union_left hx)

private theorem small_trace {x : Space} {A : Set Space} (hc : Alpha.Converges x A)
    {i : Index} (hi : x ∉ block i) : ((cell ⁻¹' A) ∩ (cell ⁻¹' block i)).Finite := by
  have hf := hc _ ((presentation.closed i).isOpen_compl.mem_nhds hi)
  exact (hf.preimage cell_inj.injOn).subset fun _ h ↦ ⟨h.1, fun h' ↦ h' h.2⟩

/-- Even the fourth α-property fails. Each of the extra columns converges
to the root but an infinite transverse selection cannot do so. -/
theorem not_four : ¬ Alpha.Space .four Space := by
  intro h
  let S := fun n ↦ cell '' col (extra n)
  have hs (n) : (S n).Countable ∧ (S n).Infinite ∧ Alpha.Converges (base root) (S n) := by
    let v := fun k : ℕ ↦ cell (k, extra n)
    have he : S n = range v := by
      apply Subset.antisymm
      · rintro _ ⟨⟨k, b⟩, hb, rfl⟩
        change b = extra n at hb
        subst b
        exact mem_range_self k
      · rintro _ ⟨k, rfl⟩
        exact mem_image_of_mem cell rfl
    have hv : Function.Injective v := fun _ _ he ↦ congrArg Prod.fst (cell_inj he)
    refine ⟨he.symm ▸ countable_range v, he.symm ▸ infinite_range_of_injective hv, ?_⟩
    refine presentation.converges (i := .inr (.inl (extra n))) ?_ (column_trace _)
    apply base_mem_vertical.mpr
    rw [extra, ordAt_code]
    exact rfl
  obtain ⟨A, -, -, -, hc, hcap⟩ := h.out (base root) S hs (by simp)
  let M := {n | (S n ∩ A).Nonempty}
  have hm : M.Infinite := hcap
  have : Infinite M := hm.to_subtype
  have pick (i : M) : ∃ z, z ∈ col (extra i) ∧ cell z ∈ A := by
    obtain ⟨x, ⟨z, hz, rfl⟩, hx⟩ := i.property
    exact ⟨z, hz, hx⟩
  choose g hg hga using pick
  have hinj : Function.Injective (Prod.snd ∘ g) := by
    intro i j he
    exact Subtype.ext (extra_inj ((hg i).symm.trans (he.trans (hg j))))
  have hsub : range g ⊆ cell ⁻¹' A := range_subset_iff.mpr hga
  have hr (n) : (range g ∩ row n).Finite := by
    have hmiss : base root ∉ horizontal n := by
      rintro ⟨z, -, he⟩
      exact cell_ne_base _ _ he
    exact (small_trace hc (i := .inl n) hmiss).subset fun z hz ↦
      ⟨hsub hz.1, mem_image_of_mem cell hz.2⟩
  have hcols (y) : (range g ∩ col y).Finite := by
    apply Set.Subsingleton.finite
    rintro _ ⟨⟨i, rfl⟩, hi⟩ _ ⟨⟨j, rfl⟩, hj⟩
    exact congrArg g (hinj (Eq.trans hi (Eq.symm hj)))
  obtain ⟨y, hi, hy⟩ := grid_hit (infinite_range_of_injective hinj.of_comp) hr hcols
  have hmiss : base root ∉ vertical y := by simp [hy]
  refine hi ((small_trace hc (i := .inr (.inl y)) hmiss).subset ?_)
  exact fun z hz ↦ ⟨hsub hz.1, mem_vertical.mpr (.inr hz.2)⟩

end

end TopologyByExample.OrdinalGrid
