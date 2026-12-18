/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.SparseTwin034
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Sequences eventually in the closure of every nonempty open set

In a Hausdorff space such a sequence has closed discrete range. Yet every open set
containing infinitely many terms is dense. Partitioning the terms into finitely many
infinite classes produces open covers whose every shrinking has a common point.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Cardinal

namespace TopologyByExample.ClosureSequences

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- A compact connected Hausdorff space of size less than the continuum is trivial. -/
public theorem small_punctiform (h : #X < 𝔠) : PunctiformSpace X := by
  refine ⟨fun K hK hconn ↦ ?_⟩
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let : TotallySeparatedSpace K :=
    totallySeparatedSpace_of_mk_lt_continuum ((mk_subtype_le (fun x : X ↦ x ∈ K)).trans_lt h)
  let : PreconnectedSpace K := isPreconnected_iff_preconnectedSpace.mp hconn
  exact fun x hx y hy ↦ congrArg Subtype.val
    (isPreconnected_univ.subsingleton (mem_univ (⟨x, hx⟩ : K)) (mem_univ (⟨y, hy⟩ : K)))

variable {f : ℕ → X} (hinj : Function.Injective f)
  (h : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ N, ∀ k ≥ N, f k ∈ closure U)

include hinj h in
private theorem closed_subset_range {D : Set X} (hD : D ⊆ range f) : IsClosed D := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have : Nontrivial X := ⟨f 0, f 1, hinj.ne (by decide)⟩
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨U, V, hU, hV, hyU, hxV, hUV⟩ := t2_separation hy
  obtain ⟨N, hN⟩ := h U hU ⟨y, hyU⟩
  have hfin : (V ∩ D).Finite := by
    apply ((finite_Iio N).image f).subset
    rintro z ⟨hz, hzD⟩
    obtain ⟨k, rfl⟩ := hD hzD
    refine ⟨k, mem_Iio.mpr (lt_of_not_ge (fun hk ↦ ?_)), rfl⟩
    obtain ⟨w, hwV, hwU⟩ := mem_closure_iff.mp (hN k hk) V hV hz
    exact disjoint_left.mp hUV hwU hwV
  exact ⟨V \ (V ∩ D), fun z hz hzD ↦ hz.2 ⟨hz.1, hzD⟩,
    hV.sdiff hfin.isClosed, hxV, fun hz ↦ hx hz.2⟩

include hinj h in
/-- The sequence cannot be expanded to pairwise disjoint neighbourhoods. -/
public theorem not_collectionwise : ¬CollectionwiseHausdorffSpace X := by
  intro hc
  have hd : IsDiscrete (range f) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun s hs ↦ ⟨s, closed_subset_range hinj h hs, inter_eq_self_of_subset_left hs⟩
  obtain ⟨U, hU, hmem, hdis⟩ := hc.expand (range f)
    (closed_subset_range hinj h (Subset.refl _)) hd
  let p (n : ℕ) : range f := ⟨f n, n, rfl⟩
  obtain ⟨N, hN⟩ := h (U (p 0)) (hU _) ⟨_, hmem _⟩
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (hN (N + 1) (by omega))
    (U (p (N + 1))) (hU _) (hmem _)
  have hne : p (N + 1) ≠ p 0 := fun he ↦
    Nat.succ_ne_zero N (hinj (congrArg Subtype.val he))
  exact disjoint_left.mp (hdis hne) hz hz'

include hinj h in
/-- Covering dimension is unbounded because each shrinking still consists of dense sets. -/
public theorem not_finite_dimensional : ¬FiniteDimensionalSpace X := by
  intro hd
  obtain ⟨n, hn⟩ := hd.out
  let c (k : ℕ) : Fin (n + 2) := ⟨k % (n + 2), Nat.mod_lt _ (by omega)⟩
  let U (i : Fin (n + 2)) := (f '' {k | c k ≠ i})ᶜ
  have ho : ∀ i, IsOpen (U i) := fun i ↦
    (closed_subset_range hinj h (image_subset_range f {k | c k ≠ i})).isOpen_compl
  have hcov : (⋃ i, U i) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : x ∈ range f
    · obtain ⟨k, rfl⟩ := hx
      refine ⟨c k, ?_⟩
      rintro ⟨l, hl, he⟩
      exact hl (congrArg c (hinj he))
    · exact ⟨0, fun hx' ↦ hx (image_subset_range _ _ hx')⟩
  obtain ⟨V, hV, hsub, hcover, horder⟩ := hn _ U ho hcov
  have hmem (k : ℕ) : f k ∈ V (c k) := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover.symm ▸ mem_univ (f k) : f k ∈ ⋃ i, V i)
    have he : c k = i := by
      by_contra hne
      exact hsub i hi ⟨k, hne, rfl⟩
    exact he.symm ▸ hi
  have hdense (i) : Dense (V i) := by
    refine dense_iff_inter_open.mpr fun W hW hne ↦ ?_
    obtain ⟨N, hN⟩ := h W hW hne
    let k := i.val + (n + 2) * N
    have hk : k ≥ N := le_trans (Nat.le_mul_of_pos_left N (by omega : 0 < n + 2))
      (Nat.le_add_left _ _)
    have he : c k = i := Fin.ext (by simp [c, k, Nat.mod_eq_of_lt i.isLt])
    exact inter_comm (V i) W ▸ mem_closure_iff.mp (hN k hk) (V i) (hV _) (he ▸ hmem k)
  have aux (s : Finset (Fin (n + 2))) : ∀ W : Set X, IsOpen W → W.Nonempty →
      ∃ x ∈ W, ∀ i ∈ s, x ∈ V i := by
    induction s using Finset.induction_on with
    | empty =>
      rintro W _ ⟨x, hx⟩
      exact ⟨x, hx, by simp⟩
    | @insert i s _ ih =>
      intro W hW hne
      obtain ⟨x, hx, hxs⟩ := ih _ (hW.inter (hV i)) ((hdense i).inter_open_nonempty W hW hne)
      exact ⟨x, hx.1, fun j hj ↦ (Finset.mem_insert.mp hj).elim (fun he ↦ he ▸ hx.2) (hxs j)⟩
  obtain ⟨x, -, hx⟩ := aux Finset.univ Set.univ isOpen_univ ⟨f 0, trivial⟩
  have he : {i | x ∈ V i} = Set.univ := eq_univ_of_forall fun i ↦ hx i (Finset.mem_univ i)
  simpa [he] using horder x

open ArithProgSpace

private def fact (M : ModulusSet) (n : ℕ) : ArithProgSpace M :=
  mk (n + 1).factorial (Nat.factorial_pos _)

private theorem fact_inj (M : ModulusSet) : Function.Injective (fact M) := by
  have hm : StrictMono (fun n ↦ (fact M n).val) :=
    fun _ _ hlt ↦ Nat.factorial_lt_of_lt (Nat.succ_pos _) (Nat.succ_lt_succ hlt)
  exact fun _ _ he ↦ hm.injective (congrArg val he)

private theorem fact_closure (M : ModulusSet) (U : Set (ArithProgSpace M))
    (hU : IsOpen U) (hne : U.Nonempty) : ∃ N, ∀ k ≥ N, fact M k ∈ closure U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, ha, -, haU⟩ := hU x hx
  exact ⟨a, fun k hk ↦ closure_mono haU (mem_closure_prog_of_dvd (M.pos ha) x
    (Nat.dvd_factorial (M.pos ha) (hk.trans (Nat.le_succ k))))⟩

/-- This includes both the Golomb and the Kirch space. -/
public theorem arithmetic_not_collectionwise (M : ModulusSet) :
    ¬CollectionwiseHausdorffSpace (ArithProgSpace M) :=
  not_collectionwise (fact_inj M) (fact_closure M)

/-- Every admissible arithmetic progression topology has infinite covering dimension. -/
public theorem arithmetic_not_finite_dimensional (M : ModulusSet) :
    ¬FiniteDimensionalSpace (ArithProgSpace M) :=
  not_finite_dimensional (fact_inj M) (fact_closure M)

end TopologyByExample.ClosureSequences
