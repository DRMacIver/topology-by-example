/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Basic
public import TopologyByExample.Spaces.WideDiscreteBounds
import TopologyByExample.Theorems.AlphaProductsCountable
import TopologyByExample.Theorems.AlphaProductsClosed
import TopologyByExample.Theorems.TinyBundle047
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection

/-!
# The partial transversal dichotomy from small covers by α₃ subspaces

A single thinning tests all finite boxes from the covers. A converging set
hitting infinitely many thinned rows then determines a product of α₃ subspaces
containing infinite parts of infinitely many original rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology Cardinal

namespace TopologyByExample.Alpha.Transversal

open CardinalCharacteristics

/-- Thin the labelled rows so that each test retains only finitely many points
from its finite intersections with rows. Any test containing the resulting
witness meets infinitely many original rows in infinite sets. -/
private theorem boxes_from_hits {Z : Type} [TopologicalSpace Z] {x : Z} {s : ℕ → Set Z}
    {K : Type} (hs : Rows x s)
    (ht : ∀ t : ℕ → Set Z, (∀ n, t n ⊆ s n) → (∀ n, (t n).Infinite) →
      ∃ A, Converges x A ∧ Captures t A .four)
    (B : K → Set Z) (hk : #K < boundingNumber) :
    ∃ A : Set Z, A.Countable ∧ Converges x A ∧
      ∀ k, A ⊆ B k → {n | (s n ∩ B k).Infinite}.Infinite := by
  let r (n : ℕ) := Prod.mk n '' s n
  let good (k : K) : Set (ℕ × Z) := {p | p.2 ∈ B k → (s p.1 ∩ B k).Infinite}
  have hgood (k : K) (n : ℕ) : (r n \ good k).Finite := by
    by_cases h : (s n ∩ B k).Finite
    · refine (h.image (Prod.mk n)).subset ?_
      rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
      exact ⟨z, ⟨hz, by_contra fun hb ↦ hn (fun hm ↦ (hb hm).elim)⟩, rfl⟩
    refine finite_empty.subset ?_
    rintro _ ⟨⟨z, -, rfl⟩, hn⟩
    exact (hn (fun _ ↦ h)).elim
  obtain ⟨R, -, hrow, hcut⟩ := WideDiscrete.thin (s := r)
    (fun n ↦ (hs n).1.image _) good hgood hk
  let t (n : ℕ) := s n ∩ Prod.mk n ⁻¹' R
  have hi (n : ℕ) : (t n).Infinite := by
    refine ((hs n).2.1.sdiff ((hrow n).image Prod.snd)).mono ?_
    rintro z ⟨hz, hb⟩
    exact ⟨hz, by_contra fun hn ↦ hb ⟨(n, z), ⟨mem_image_of_mem _ hz, hn⟩, rfl⟩⟩
  have hr : Rows x t := fun n ↦
    ⟨(hs n).1.mono inter_subset_left, hi n, (hs n).2.2.subset inter_subset_left⟩
  obtain ⟨D, hd, hh⟩ := ht t (fun _ ↦ inter_subset_left) hi
  obtain ⟨A, -, hc, -, ha, hh⟩ := hr.solution hd hh
  change {n | (t n ∩ A).Nonempty}.Infinite at hh
  refine ⟨A, hc, ha, fun k hsub ↦ (hh.sdiff ((hcut k).image Prod.fst)).mono ?_⟩
  intro n hn
  obtain ⟨z, hzt, hza⟩ := hn.1
  have hg : (n, z) ∈ good k := by_contra fun h ↦ hn.2 ⟨(n, z), ⟨hzt.2, h⟩, rfl⟩
  exact hg (hsub hza)

/-- A matrix supported on a product of α₃ subspaces can be solved there. -/
private theorem three_box {I : Type} [Countable I] {X : I → Type}
    [∀ i, TopologicalSpace (X i)] {x : ∀ i, X i} {r : ℕ → Set (∀ i, X i)}
    (hr : Rows x r) (M : ∀ i, Set (X i)) (hm : ∀ i, x i ∈ M i ∧ Space .three (M i))
    (hsub : ∀ i m, ∀ z ∈ r m, z i ∈ M i) :
    ∃ A, Converges x A ∧ Captures r A .three := by
  let y : ∀ i, M i := fun i ↦ ⟨x i, (hm i).1⟩
  let f := Pi.map fun i ↦ (Subtype.val : M i → X i)
  have he : IsEmbedding f := IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
  have hp : Space .three (∀ i, M i) := three_pi fun i ↦ (hm i).2
  have hy : Selects .three y := hp.out y
  have hs : ∀ m, r m ⊆ range f := fun m z hz ↦ ⟨fun i ↦ ⟨z i, hsub i m z hz⟩, rfl⟩
  obtain ⟨A, -, -, -, ha, hc⟩ := hy.on_subset he (show f y = x from rfl) Subset.rfl
    r hr hs (fun e ↦ nomatch e)
  exact ⟨A, ha, hc⟩

/-- Suppose each coordinate has a directed family of fewer than 𝔟 α₃ subspaces
through the point, with every countable set converging there contained in some
member. Then the partial transversal dichotomy holds at the product point. -/
theorem partial_pi_of_three_cover {I : Type} [Countable I] {X : I → Type}
    [∀ i, TopologicalSpace (X i)] (x : ∀ i, X i)
    (h : ∀ i, ∃ F : Set (Set (X i)), #F < boundingNumber ∧
      (∀ K ∈ F, x i ∈ K ∧ Space .three K) ∧
      (∀ K ∈ F, ∀ L ∈ F, ∃ M ∈ F, K ∪ L ⊆ M) ∧
      ∀ A, A.Countable → Converges (x i) A → ∃ K ∈ F, A ⊆ K) :
    PartialAt x := by
  classical
  intro s hs _ ht
  choose F hsize hthree hdir hcov using h
  -- All finite intersections of cylinders can be tested at once.
  let C : Set (Set (∀ i, X i)) := ⋃ i, (fun U : Set (X i) ↦ eval i ⁻¹' U) '' F i
  have hc : #C < boundingNumber :=
    (card_iUnion_lt_iff_forall_of_isRegular isRegular_boundingNumber
      (mk_le_aleph0.trans_lt aleph0_lt_boundingNumber)).mpr
      fun i ↦ mk_image_le.trans_lt (hsize i)
  let B (u : Finset C) := {z : (∀ i, X i) | ∀ D ∈ u, z ∈ D.val}
  have hb : #(Finset C) < boundingNumber :=
    (mk_le_of_surjective List.toFinset_surjective).trans_lt
      ((mk_list_le_max C).trans_lt (max_lt aleph0_lt_boundingNumber hc))
  obtain ⟨A, hac, ha, hbox⟩ := boxes_from_hits hs ht B hb
  choose K hk hAK using fun i ↦
    hcov i (eval i '' A) (hac.image _) (ha.map (continuous_apply i))
  -- At stage m choose a fresh row using the cylinders with e(i) < m.
  let c (i : I) : C := ⟨eval i ⁻¹' K i, mem_iUnion.mpr ⟨i, K i, hk i, rfl⟩⟩
  obtain ⟨e, he⟩ := exists_injective_nat I
  have hf (m : ℕ) : (c '' (e ⁻¹' Iio m)).Finite := ((finite_Iio m).preimage he.injOn).image c
  let u (m : ℕ) := (hf m).toFinset
  have hu (m : ℕ) : A ⊆ B (u m) := by
    intro z hz D hD
    obtain ⟨i, -, rfl⟩ := (hf m).mem_toFinset.mp hD
    exact hAK i (mem_image_of_mem _ hz)
  obtain ⟨j, hj, hjm⟩ := choose_distinct (fun m ↦ {n | (s n ∩ B (u m)).Infinite})
    fun m ↦ hbox (u m) (hu m)
  let r m := s (j m) ∩ B (u m)
  have hr : Rows x r := fun m ↦
    ⟨(hs _).1.mono inter_subset_left, hjm m, (hs _).2.2.subset inter_subset_left⟩
  -- Enlarge K i to include the projections of the finitely many earlier rows.
  have ex (i : I) : ∃ M ∈ F i, ∀ m, ∀ z ∈ r m, z i ∈ M := by
    let T := ⋃ m ∈ Iic (e i), r m
    have htc : T.Countable := (finite_Iic _).countable.biUnion fun m _ ↦ (hr m).1
    obtain ⟨L, hl, hL⟩ := hcov i (eval i '' T) (htc.image _)
      ((hr.finite_union (finite_Iic _)).map (continuous_apply i))
    obtain ⟨M, hm, hM⟩ := hdir i _ (hk i) _ hl
    refine ⟨M, hm, fun m z hz ↦ hM ?_⟩
    rcases lt_or_ge (e i) m with h | h
    · exact .inl (hz.2 (c i) ((hf m).mem_toFinset.mpr ⟨i, h, rfl⟩))
    exact .inr (hL (mem_image_of_mem _ (mem_iUnion₂.mpr ⟨m, h, hz⟩)))
  choose M hm hM using ex
  obtain ⟨D, hd, hcap⟩ := three_box hr M (fun i ↦ hthree i _ (hm i)) hM
  refine ⟨D, hd, ?_⟩
  change {m | (r m ∩ D).Infinite}.Infinite at hcap
  change {n | (s n ∩ D).Infinite}.Infinite
  refine (hcap.image hj.injOn).mono ?_
  rintro _ ⟨m, hm, rfl⟩
  exact Set.Infinite.mono (inter_subset_inter inter_subset_left Subset.rfl) hm

end TopologyByExample.Alpha.Transversal
