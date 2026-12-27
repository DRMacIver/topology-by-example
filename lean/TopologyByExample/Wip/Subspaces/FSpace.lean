/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Wip.Subspaces.Grid

/-!
# A subspace of βℕ that is not an F-space

In each of countably many disjoint clopen blocks retain two relatively closed sets
which cannot be separated in a larger subspace of the block. Also retain every point
outside the blocks. The two unions are cozero sets and their closures meet there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SubspaceExperiment

variable {X D : Type*} [TopologicalSpace X] [TopologicalSpace D]

private theorem cozero_union {U : ℕ → Set X} (h : ∀ n, IsClopen (U n)) :
    ∃ f : C(X, ℝ), {x | f x ≠ 0} = ⋃ n, U n := by
  have hz : IsCozero (⋃ n, U n) := by
    rw [← sUnion_range]
    apply isCozero_sUnion (countable_range _)
    rintro _ ⟨n, rfl⟩
    refine ⟨(U n).indicator (fun _ ↦ 1), (h n).continuous_indicator continuous_const, ?_⟩
    ext x
    by_cases hx : x ∈ U n <;> simp [hx]
  obtain ⟨f, hf, he⟩ := hz
  refine ⟨⟨f, hf⟩, ?_⟩
  change (f ⁻¹' {0})ᶜ = _
  rw [he, compl_compl]

/-- Countably many separated copies of a nonnormal subspace in a compact Hausdorff space
give a subspace in which disjoint cozero sets can have intersecting closures. -/
theorem exists_not_fSpace [CompactSpace X] [T2Space X] {A B : Set D}
    (ha : IsClosed A) (hb : IsClosed B) (hab : Disjoint A B) (hne : ¬SeparatedNhds A B)
    (e : ℕ → D → X) (he : ∀ n, IsEmbedding (e n)) (G : ℕ → Set X)
    (hg : ∀ n, IsClopen (G n)) (hge : ∀ n x, e n x ∈ G n)
    (hd : ∀ n m x, x ∈ G n → x ∈ G m → n = m) :
    ∃ Y : Set X, ¬FSpace Y := by
  let Y := {x : X | ∀ n, x ∈ G n → x ∈ e n '' (A ∪ B)}
  let trace (S : Set D) (n : ℕ) : Set Y := Subtype.val ⁻¹' (e n '' S)
  have clopen_trace (S T : Set D) (hs : IsClosed S) (ht : IsClosed T)
      (h : Disjoint S T) (hu : S ∪ T = A ∪ B) (n : ℕ) : IsClopen (trace S n) := by
    have eq (U : Set X) (heq : e n ⁻¹' U = S) : trace S n = Subtype.val ⁻¹' (G n ∩ U) := by
      ext x
      constructor
      · rintro ⟨z, hz, hx⟩
        rw [← heq] at hz
        exact ⟨hx ▸ hge n z, hx ▸ (show e n z ∈ U from hz)⟩
      · rintro ⟨hx, hxU⟩
        obtain ⟨z, -, hz⟩ := x.property n hx
        exact ⟨z, heq ▸ (show e n z ∈ U from hz.symm ▸ hxU), hz⟩
    obtain ⟨C, hc, ec⟩ := (he n).isClosed_iff.mp hs
    obtain ⟨V, hv, ev⟩ := (he n).isOpen_iff.mp ht.isOpen_compl
    have eo : trace S n = Subtype.val ⁻¹' (G n ∩ V) := by
      ext x
      constructor
      · rintro ⟨z, hz, hx⟩
        have hzv : e n z ∈ V := show z ∈ e n ⁻¹' V by
          rw [ev]
          exact fun hzt ↦ disjoint_left.mp h hz hzt
        exact ⟨hx ▸ hge n z, hx ▸ hzv⟩
      · rintro ⟨hx, hxV⟩
        obtain ⟨z, hz, hez⟩ := x.property n hx
        rw [← hu] at hz
        have : z ∈ e n ⁻¹' V := show e n z ∈ V from hez.symm ▸ hxV
        rw [ev] at this
        exact ⟨z, hz.resolve_right this, hez⟩
    exact ⟨(eq _ ec).symm ▸ ((hg n).isClosed.inter hc).preimage continuous_subtypeVal,
      eo.symm ▸ ((hg n).isOpen.inter hv).preimage continuous_subtypeVal⟩
  obtain ⟨f, hf⟩ := cozero_union (clopen_trace A B ha hb hab rfl)
  obtain ⟨g, hg'⟩ := cozero_union (clopen_trace B A hb ha hab.symm (union_comm _ _))
  refine ⟨Y, fun hF ↦ ?_⟩
  have disj : Disjoint (⋃ n, trace A n) (⋃ n, trace B n) := by
    apply disjoint_left.mpr
    intro x hxa hxb
    obtain ⟨n, a, ha', ea⟩ := mem_iUnion.mp hxa
    obtain ⟨m, b, hb', eb⟩ := mem_iUnion.mp hxb
    have hnm := hd n m x.val (ea ▸ hge n a) (eb ▸ hge m b)
    subst m
    exact disjoint_left.mp hab ((he n).injective (ea.trans eb.symm) ▸ ha') hb'
  have hF' := FSpace.out f g (by rw [hf, hg']; exact disj)
  rw [hf, hg'] at hF'
  let U (S : Set D) := ⋃ n, e n '' S
  let K := closure (U A) ∩ closure (U B)
  have lift (S : Set D) (hs : S ⊆ A ∪ B) :
      Subtype.val '' (⋃ n, trace S n) = U S := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp hy
      exact mem_iUnion.mpr ⟨n, hn⟩
    intro hx
    obtain ⟨n, z, hz, rfl⟩ := mem_iUnion.mp hx
    have hy : e n z ∈ Y := by
      intro m hm
      obtain rfl := hd n m _ (hge n z) hm
      exact mem_image_of_mem _ (hs hz)
    exact ⟨⟨_, hy⟩, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hz⟩, rfl⟩
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, lift A subset_union_left,
    IsEmbedding.subtypeVal.closure_eq_preimage_closure_image (s := ⋃ n, trace B n),
    lift B subset_union_right] at hF'
  have cover : K ⊆ ⋃ n, G n := by
    intro x hx
    by_contra h
    have hy : x ∈ Y := fun n hn ↦ (h (mem_iUnion.mpr ⟨n, hn⟩)).elim
    exact disjoint_left.mp hF'
      (show (⟨x, hy⟩ : Y) ∈ Subtype.val ⁻¹' closure (U A) from hx.1) hx.2
  obtain ⟨F, hf'⟩ := (isClosed_closure.inter isClosed_closure : IsClosed K).isCompact
    |>.elim_finite_subcover G (fun n ↦ (hg n).isOpen) cover
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset F
  apply hne
  have hsep : Disjoint (closure (e n '' A)) (closure (e n '' B)) := by
    apply disjoint_left.mpr
    intro x hx hy
    have hk : x ∈ K := ⟨closure_mono (subset_iUnion (fun i ↦ e i '' A) n) hx,
      closure_mono (subset_iUnion (fun i ↦ e i '' B) n) hy⟩
    have hxn := closure_minimal (image_subset_iff.mpr fun z _ ↦ hge n z) (hg n).isClosed hx
    obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.mp (hf' hk)
    exact hn (hd m n _ hxm hxn ▸ hm)
  obtain ⟨V, W, hv, hw, hav, hbw, hvw⟩ := normal_separation isClosed_closure isClosed_closure hsep
  exact ⟨_, _, hv.preimage (he n).continuous, hw.preimage (he n).continuous,
    fun _ hz ↦ hav (subset_closure (mem_image_of_mem _ hz)),
    fun _ hz ↦ hbw (subset_closure (mem_image_of_mem _ hz)), hvw.preimage _⟩

/-- Some subspace of the Stone–Čech compactification of ℕ fails the F-space property. -/
theorem betaNat_not_hereditarily_fSpace : ∃ Y : Set (Ultrafilter ℕ), ¬FSpace Y := by
  obtain ⟨A, B, _, ha, hb, hab, hne⟩ := BetaGrid.obstruction
  let e (n : ℕ) (x : BetaGrid.grid) := x.val.map (Nat.pair n)
  let G (n : ℕ) := {u : Ultrafilter ℕ | range (Nat.pair n) ∈ u}
  have hG (n : ℕ) (u : Ultrafilter ℕ) : u.map (Nat.pair n) ∈ G n :=
    Ultrafilter.mem_map.mpr (by rw [preimage_range]; exact univ_mem)
  refine exists_not_fSpace ha hb hab hne e ?_ G ?_ (fun n x ↦ hG n x.val) ?_
  · intro n
    have hc : Continuous (Ultrafilter.map (Nat.pair n) : Ultrafilter ℕ → Ultrafilter ℕ) := by
      apply ultrafilterBasis_is_basis.continuous_iff.mpr
      rintro _ ⟨s, rfl⟩
      exact ultrafilter_isOpen_basic _
    refine (hc.isClosedEmbedding ?_).isEmbedding.comp IsEmbedding.subtypeVal
    intro u v h
    have hi : Function.Injective (Nat.pair n) := fun _ _ eq ↦ (Nat.pair_eq_pair.mp eq).2
    ext s
    have h' : Nat.pair n '' s ∈ u.map (Nat.pair n) ↔ Nat.pair n '' s ∈ v.map (Nat.pair n) := by
      rw [h]
    simpa only [Ultrafilter.mem_map, hi.preimage_image] using h'
  · exact fun n ↦ ⟨ultrafilter_isClosed_basic _, ultrafilter_isOpen_basic _⟩
  · intro n m x hn hm
    obtain ⟨_, ⟨a, rfl⟩, b, he⟩ := Ultrafilter.nonempty_of_mem (inter_mem hn hm)
    exact (Nat.pair_eq_pair.mp he).1.symm

end TopologyByExample.SubspaceExperiment
