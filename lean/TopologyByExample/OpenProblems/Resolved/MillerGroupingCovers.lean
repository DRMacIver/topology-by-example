/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Theorems.MillerProductPrinciples
import all TopologyByExample.OpenProblems.Resolved.GroupableCovers
import TopologyByExample.OpenProblems.Resolved.MillerUltrafilters
import TopologyByExample.Theorems.GammaSelection
import TopologyByExample.Theorems.MillerCardinals
import TopologyByExample.Theorems.MillerConsequences
import TopologyByExample.Theorems.MillerConsequencesGamma
import TopologyByExample.Theorems.LeafBundle006
import TopologyByExample.Theorems.TargetSpaceClosures
import TopologyByExample.Theorems.TinyBundle021
import TopologyByExample.Theorems.WeakGrouping
import all TopologyByExample.Theorems.PolishSpacesCore

/-!
# Grouping countable large covers under Miller's principles

A continuous dominating family yields a large cover with very sparse traces. A grouping
of such a cover into an ω-cover produces a sparse ultrafilter on the blocks. This is
impossible under Miller's principles. We apply the argument to closed zero-dimensional
pieces of a set of reals, and then use productivity of the Menger property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Filter Topology
open TopologyByExample.SelectionPrinciples TopologyByExample.CoverGames
open TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Resolved.MillerGroupingCovers

variable {X : Type} [TopologicalSpace X]

private def Grouped (U : Set (Set X)) : Prop :=
  IsOpenCover U ∧ ∃ F : ℕ → Finset (Set X),
    (∀ n, ∀ V ∈ F n, V ∈ U) ∧ Pairwise (fun m n ↦ Disjoint (F m) (F n)) ∧
    (⋃ n, (F n : Set (Set X))) = U ∧
    ((∀ n, (⋃ V ∈ F n, V) = univ) ∨ range (fun n ↦ ⋃ V ∈ F n, V) ∈ omegaCovers X)

private def Groups (X : Type) [TopologicalSpace X] : Prop :=
  ∀ U ∈ largeCovers X, U.Countable → Grouped U

private theorem on_blocks (V : ℕ → Set X)
    (hV : (∀ n, V n = univ) ∨ range V ∈ omegaCovers X) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ cofinite ∧ ∀ x, {n | x ∈ V n} ∈ p := by
  classical
  have h (a : Finset X × ℕ) : ∃ n ≥ a.2, (a.1 : Set X) ⊆ V n := by
    rcases hV with h | h
    · exact ⟨a.2, le_rfl, by rw [h]; exact subset_univ _⟩
    obtain ⟨_, ⟨⟨n, rfl⟩, hn⟩, hs⟩ := h.2.finite_subset_avoid a.1 ((finite_Iio a.2).image V)
    exact ⟨n, le_of_not_gt fun he ↦ hn ⟨n, he, rfl⟩, hs⟩
  choose f hf hs using h
  let q : Ultrafilter (Finset X × ℕ) := Ultrafilter.of atTop
  have hq : (q : Filter (Finset X × ℕ)) ≤ atTop := Ultrafilter.of_le _
  refine ⟨q.map f, ?_, ?_⟩
  · rw [Nat.cofinite_eq_atTop]
    exact tendsto_atTop.mpr fun k ↦ hq ((eventually_ge_atTop ((∅ : Finset X), k)).mono
      fun a ha ↦ ha.2.trans (hf a))
  intro x
  exact hq ((eventually_ge_atTop (({x} : Finset X), 0)).mono fun a ha ↦
    hs a (ha.1 (Finset.mem_singleton_self x)))

private theorem obstruction (hp : MillerPrinciples) {U : ℕ → Set X}
    (hu : Injective U) (hg : Grouped (range U))
    (hsp : ∀ g : ℕ → ℕ, ∃ x : X, ∃ N, ∀ i ≥ N, x ∈ U i → ∀ j > i, x ∈ U j → g i ≤ j) :
    False := by
  classical
  obtain ⟨-, F, hf, hd, he, hv⟩ := hg
  let V (n : ℕ) := ⋃ W ∈ F n, W
  obtain ⟨p, hfree, hmem⟩ := on_blocks V hv
  apply MillerUltrafilters.not_sparse hp.1 hp.2.1 hp.2.1.lt_dominatingNumber.ne' hfree
  choose π hπ using fun k ↦ mem_iUnion.mp (he.symm.subset (mem_range_self k))
  have hlabel (i k) (hk : U k ∈ F i) : π k = i :=
    by_contra fun h ↦ Finset.disjoint_left.mp (hd h) (hπ k) hk
  have hb (i) : ∃ b : ℕ, ∀ k, U k ∈ F i → k ≤ b := by
    obtain ⟨b, hb⟩ := ((F i).finite_toSet.preimage hu.injOn).bddAbove
    exact ⟨b, fun k hk ↦ hb (show k ∈ U ⁻¹' (F i : Set (Set X)) from hk)⟩
  choose b hb using hb
  intro g
  let G (i : ℕ) := max (g i) (i + 1)
  let d (k : ℕ) := (Finset.range (G (π k))).sup b + 1
  obtain ⟨x, N, hx⟩ := hsp d
  let L := (Finset.range N).sup π + 1
  have hL : Ici L ∈ p := hfree (mem_cofinite.mpr (by rw [compl_Ici]; exact finite_Iio _))
  let S := {n | x ∈ V n} ∩ Ici L
  have hw (i) (hi : i ∈ S) : ∃ k ≥ N, x ∈ U k ∧ π k = i := by
    obtain ⟨W, hW, hxW⟩ := mem_iUnion₂.mp hi.1
    obtain ⟨k, rfl⟩ := hf i W hW
    have heq := hlabel i k hW
    refine ⟨k, le_of_not_gt fun hk ↦ ?_, hxW, heq⟩
    have hh : L ≤ π k := heq.symm ▸ hi.2
    exact Nat.not_succ_le_self _ (hh.trans (Finset.le_sup (f := π) (Finset.mem_range.mpr hk)))
  have hgap {k l} (hk : N ≤ k) (hxk : x ∈ U k) (hkl : k < l) (hxl : x ∈ U l) :
      G (π k) ≤ π l := by
    by_contra! h
    have hl : l ≤ (Finset.range (G (π k))).sup b :=
      (hb _ _ (hπ l)).trans (Finset.le_sup (f := b) (Finset.mem_range.mpr h))
    exact Nat.not_succ_le_self _ ((hx k hk hxk l hkl hxl).trans hl)
  refine ⟨S, inter_mem (hmem x) hL, ?_⟩
  intro i hi j hj hij
  obtain ⟨k, hk, hxk, rfl⟩ := hw i hi
  obtain ⟨l, hl, hxl, rfl⟩ := hw j hj
  rcases lt_trichotomy k l with h | rfl | h
  · exact (le_max_left _ _).trans (hgap hk hxk h hxl)
  · exact (lt_irrefl _ hij).elim
  exact (hij.not_ge ((Nat.le_succ _).trans ((le_max_right _ _).trans (hgap hl hxl h hxk)))).elim

/-- Padding with one marker omitted at each step keeps all members distinct. -/
private theorem menger_piece [T1Space X] (hp : MillerPrinciples) (hx : Groups X)
    {Y : Type} [TopologicalSpace Y] [ZeroDimensionalSpace Y] [LindelofSpace Y]
    (e : Y → X) (he : IsClosedEmbedding e) (w : ℕ ↪ X) (hw : ∀ n, w n ∉ range e) :
    Menger Y := by
  classical
  apply menger_of_continuous_images_not_dominating
  intro f hf hd
  let a (y : Y) : ℕ → ℕ := Nat.rec 0 fun _ k ↦ k + f y k + 1
  have ha (y : Y) (n : ℕ) : a y (n + 1) = a y n + f y (a y n) + 1 := rfl
  have hm (y : Y) : StrictMono (a y) :=
    strictMono_nat_of_lt_succ fun n ↦ by rw [ha]; omega
  have hl (y : Y) (n : ℕ) : ∀ᶠ z in 𝓝 y, a z n = a y n := by
    induction n with
    | zero => exact Eventually.of_forall fun _ ↦ rfl
    | succ n ih =>
      have h : ∀ᶠ z in 𝓝 y, f z (a y n) = f y (a y n) :=
        (((continuous_apply (a y n)).comp hf).continuousAt (isOpen_discrete
          {f y (a y n)} |>.mem_nhds (mem_singleton _)))
      filter_upwards [ih, h] with z hz h'
      rw [ha, ha, hz, h']
  have ho (k : ℕ) : IsOpen {y | k ∈ range (a y)} := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro y ⟨n, rfl⟩
    exact (hl y n).mono fun z hz ↦ ⟨n, hz⟩
  choose V hV hv using fun k ↦ he.isEmbedding.isInducing.isOpen_iff.mp (ho k)
  let U (k : ℕ) := (V k ∪ (range e)ᶜ) \ {w k}
  have hu (n k : ℕ) : w n ∈ U k ↔ n ≠ k := by
    simp [U, hw n, w.injective.eq_iff]
  have hinj : Injective U := by
    intro i j hij
    by_contra h
    have hz := (hu i j).mpr h
    rw [← hij, hu] at hz
    exact hz rfl
  have hem (y k) : e y ∈ U k ↔ k ∈ range (a y) := by
    have hne : e y ≠ w k := fun h ↦ hw k ⟨y, h⟩
    have he' : e y ∈ V k ↔ k ∈ range (a y) := Set.ext_iff.mp (hv k) y
    simp [U, hne, he']
  have hn (x : X) : {k | x ∈ U k}.Infinite := by
    by_cases h : x ∈ range e
    · obtain ⟨y, rfl⟩ := h
      exact (infinite_range_of_injective (hm y).injective).mono fun k hk ↦ (hem y k).mpr hk
    have hfin : (w ⁻¹' {x}).Finite := (finite_singleton x).preimage w.injective.injOn
    apply hfin.infinite_compl.mono
    intro k hk
    change w k ≠ x at hk
    exact ⟨Or.inr h, fun heq ↦ hk (Eq.symm heq)⟩
  have hlarge : range U ∈ largeCovers X := by
    refine ⟨⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩, ?_⟩
    · intro x
      obtain ⟨k, hk⟩ := (hn x).nonempty
      exact ⟨_, mem_range_self k, hk⟩
    · rintro ⟨k, hk⟩
      exact (hu k k).mp (hk.symm ▸ mem_univ _) rfl
    · rintro _ ⟨k, rfl⟩
      exact ((hV k).union he.isClosed_range.isOpen_compl).sdiff isClosed_singleton
    intro x
    refine ((hn x).image hinj.injOn).mono ?_
    rintro _ ⟨k, hk, rfl⟩
    exact ⟨mem_range_self k, hk⟩
  apply obstruction hp hinj (hx _ hlarge (countable_range _))
  intro g
  obtain ⟨_, ⟨y, rfl⟩, h⟩ := hd g
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  refine ⟨e y, N, fun i hi hxi j hij hxj ↦ ?_⟩
  obtain ⟨r, rfl⟩ := (hem y i).mp hxi
  obtain ⟨s, rfl⟩ := (hem y j).mp hxj
  have hle : a y (r + 1) ≤ a y s := (hm y).monotone ((hm y).lt_iff_lt.mp hij)
  rw [ha] at hle
  exact (hN _ hi).trans (by omega)

/-- Grouping a large cover into intervals is available in ZFC. -/
private theorem groups_of_selection (h : SelectionUfin (openCovers X) (omegaCovers X)) :
    Groups X := by
  classical
  have h' : UFinite (openCovers X) (omegaCovers X) := by
    intro U hu hn
    obtain ⟨F, hf, hc⟩ := h U fun n ↦ ⟨hu n, hn n⟩
    refine ⟨fun n ↦ (hf n).1.toFinset, fun n ↦ ?_, ?_⟩
    · simpa only [Finite.coe_toFinset] using (hf n).2
    simpa only [Finite.coe_toFinset] using hc
  rintro C ⟨hc, hl⟩ hct
  have : Countable C := hct.to_subtype
  have : Infinite C := ((hl hc.toIsCover.nonempty_type.some).mono (sep_subset _ _)).to_subtype
  obtain ⟨e⟩ := nonempty_equiv_of_countable (α := ℕ) (β := C)
  let u : ℕ → Set X := Subtype.val ∘ e
  have hi : Injective u := Subtype.val_injective.comp e.injective
  have he : range u = C := (e.surjective.range_comp _).trans Subtype.range_val
  have ho (n) : IsOpen (u n) := hc.isOpen _ (e n).property
  have hn (n) : u n ≠ univ := fun h ↦ hc.not_univ (h ▸ (show u n ∈ C from (e n).property))
  have ht (x : X) (m : ℕ) : ∃ i ≥ m, x ∈ u i := by
    obtain ⟨w, ⟨hw, hmem⟩, hn'⟩ := (hl x).exists_notMem_finite ((finite_Iio m).image u)
    obtain ⟨i, rfl⟩ := he.symm.subset hw
    exact ⟨i, le_of_not_gt fun hi ↦ hn' ⟨i, hi, rfl⟩, hmem⟩
  obtain ⟨a, ha, hits⟩ := h'.exists_large_intervals u ho hn ht
  obtain ⟨b, hb, hb0, hcases⟩ := GroupableCovers.exists_regrouping ha hn
  obtain ⟨F, hF, hd, heq, hun⟩ := GroupableCovers.grouping hi hb hb0
  refine ⟨hc, F, fun n w hw ↦ he.subset (hF n w hw), hd, heq.trans he, ?_⟩
  simp only [hun]
  refine hcases.imp_right fun ⟨hne, N, hN⟩ ↦
    mem_omegaCovers_of_forall_finset_subset (forall_mem_range.mpr fun _ ↦
      isOpen_biUnion fun i _ ↦ ho i) (fun ⟨i, hi⟩ ↦ hne i hi) fun s ↦ ?_
  obtain ⟨i, hi, hs⟩ := hits s N
  obtain ⟨j, hj, hj'⟩ := hN i hi
  exact ⟨_, ⟨j, rfl⟩, by simpa only [hj, hj'] using hs⟩

private theorem cluster (X : Type) [TopologicalSpace X] [SecondCountableTopology X]
    (h : ¬ Countable X) : ∃ z : X, ∀ U : Set X, IsOpen U → z ∈ U → U.Infinite := by
  by_contra! hn
  choose U ho hu hf using hn
  have : Nonempty X := not_isEmpty_iff.mp (fun he ↦ h (by infer_instance))
  obtain ⟨e, he⟩ := isLindelof_univ.indexed_countable_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hu x⟩)
  exact h (countable_univ_iff.mp ((countable_iUnion fun n ↦ (hf (e n)).countable).mono he))

private theorem omega_menger (hp : MillerPrinciples) {X : Set ℝ} (hx : Groups X) :
    Wins .omega .fin .sequence X := by
  classical
  have hm := mengerProductive_of_miller hp
  by_cases h : Countable X
  · exact hm.omega_iff.mpr SatX3.wins_of_countable
  obtain ⟨z, hz⟩ := cluster X h
  let B (n : ℕ) := Metric.ball z.val (1 / (n + 1 : ℝ))
  let Y (n : ℕ) := X \ (interior X ∪ B n)
  have hb (n : ℕ) : IsOpen (B n) := Metric.isOpen_ball
  have hy (n : ℕ) : Wins .point .fin .sequence (Y n) := by
    have hd : Dense (Y n)ᶜ := by
      refine dense_iff_inter_open.mpr fun U ho ⟨x, hx⟩ ↦ ?_
      by_cases hu : U ⊆ X
      · exact ⟨x, hx, fun hy ↦ hy.2 (Or.inl (interior_maximal hu ho hx))⟩
      obtain ⟨y, hU, hX⟩ := not_subset.mp hu
      exact ⟨y, hU, fun hy ↦ hX hy.1⟩
    have : ZeroDimensionalSpace (Y n) :=
      PolishSpaces.zeroDimensional_of_embedding_real_dense_compl IsEmbedding.subtypeVal
        (by simpa using hd)
    let U := (Subtype.val : X → ℝ) ⁻¹' B n
    have hU : U.Infinite := hz U ((hb n).preimage continuous_subtypeVal)
      (Metric.mem_ball_self (by positivity))
    let w : ℕ ↪ X := (hU.natEmbedding U).trans (Embedding.subtype _)
    have hw (k) : w k ∉ range (inclusion (show Y n ⊆ X from sdiff_subset)) := by
      rintro ⟨y, hy⟩
      have hB : (w k).val ∈ B n := (hU.natEmbedding U k).property
      rw [← hy] at hB
      exact y.property.2 (Or.inr hB)
    have hc : IsClosed ((Subtype.val : X → ℝ) ⁻¹' Y n) := by
      have heq : ((Subtype.val : X → ℝ) ⁻¹' Y n) =
          (Subtype.val : X → ℝ) ⁻¹' (interior X ∪ B n)ᶜ := by
        ext x
        simp [Y]
      rw [heq]
      exact (isOpen_interior.union (hb n)).isClosed_compl.preimage continuous_subtypeVal
    exact of_menger_selection (menger_piece hp hx _
      (IsClosedEmbedding.inclusion sdiff_subset hc) w hw)
  have he : X = (interior X ∪ {z.val}) ∪ ⋃ n, Y n := by
    apply Subset.antisymm _ (union_subset (union_subset interior_subset
      (singleton_subset_iff.mpr z.property)) (iUnion_subset fun _ ↦ sdiff_subset))
    intro x hx
    by_cases hi : x ∈ interior X
    · exact Or.inl (Or.inl hi)
    by_cases he : x = z.val
    · exact Or.inl (Or.inr he)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr he)
    exact Or.inr (mem_iUnion.mpr ⟨n, hx, fun h ↦ h.elim hi (fun hB ↦
      hn.not_ge (Metric.mem_ball.mp hB).le)⟩)
  have : LocallyCompactSpace (interior X) := isOpen_interior.locallyCompactSpace
  have h0 : Wins .omega .fin .sequence (interior X) :=
    TargetSpaceClosures.omegaMenger_of_sigmaCompact
  have h1 : Wins .omega .fin .sequence ({z.val} : Set ℝ) :=
    hm.omega_iff.mpr SatX3.wins_of_countable
  exact he.symm ▸ hm.omega_union (hm.omega_union h0 h1) (hm.omega_iUnion Y hy)

/-- TBE-OP-2609 in the Miller model. -/
public theorem equivalence (hp : MillerPrinciples) :
    TsabanUfinOpenOmegaEqualsLargeOmegaGroupable := by
  intro X
  change SelectionUfin (openCovers X) (omegaCovers X) ↔ Groups X
  refine ⟨groups_of_selection, fun h U hu ↦ ?_⟩
  obtain ⟨F, hf, hc⟩ := uFinite_open_omega_of_sFinite_gamma_omega
    (omega_menger hp h).sFinite_gammaOmega U (fun n ↦ (hu n).1) (fun n ↦ (hu n).2)
  exact ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hf n⟩, hc⟩

end TopologyByExample.OpenProblems.Resolved.MillerGroupingCovers
