/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import all TopologyByExample.OpenProblems.Resolved.FortPower
import all TopologyByExample.OpenProblems.Resolved.IteratedMetacompact
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
import TopologyByExample.Theorems.ClosedPointCovering
import TopologyByExample.Theorems.SparseTwin002
import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Hereditary submetacompactness of the second iterated function space

For compact Hausdorff `X`, hereditary submetacompactness of `C_p(C_p(X))` implies metrizability
of `X`. An uncountable closed discrete set off the diagonal of `X²` would yield a point-finite
family of nonempty open sets in `C_p(X)`. The obstruction in the countable Fort power rules
this out, so the deleted square is Lindelöf by submetacompactness and countable extent.

The Fort power argument adapts Deklan Webster's proof using a Δ-system, written by Claude
Opus 5.6 (Anthropic's AI model) working under his direction. We intersect the first `n + 1`
chosen neighbourhoods at coordinate `n` to handle a sequence of refinements simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.IteratedSubmeta

open FortPower IteratedMetacompact

/-- The punctured countable Fort power fails even submetacompactness. -/
private theorem fort : ¬ SubmetacompactSpace S := by
  classical
  intro hm
  obtain ⟨V, hV, hVf⟩ := hm.refineCover
    (range fun p : ℕ × T ↦ {x : S | x.val p.1 = p.2}) (by
      rintro _ ⟨p, rfl⟩
      have h1 : IsOpen {(p.2 : OnePoint T)} := by
        have := OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete {p.2})
        rwa [image_singleton] at this
      exact h1.preimage (f := fun x : S ↦ x.val p.1)
        ((continuous_apply p.1).comp continuous_subtypeVal)) (by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨n, a, h⟩ := x.property
      exact mem_sUnion.mpr ⟨_, ⟨(n, a), rfl⟩, h⟩)
  choose B hBV hB using fun (k n : ℕ) (a : T) ↦
    Refinements.member (hV k).cover (e n a)
  have hsub (k n : ℕ) (a : T) : B k n a ⊆ {x : S | x.val n = a} := by
    obtain ⟨_, ⟨⟨m, b⟩, rfl⟩, h⟩ := (hV k).refines _ (hBV k n a)
    have h1 := h (hB k n a)
    simp only [mem_ofPred_eq] at h1
    by_cases hmn : m = n
    · subst hmn
      rw [e_same] at h1
      rw [← OnePoint.coe_injective h1] at h
      exact h
    · rw [e_other a hmn] at h1
      exact (OnePoint.infty_ne_coe b h1).elim
  let W (n : ℕ) (a : T) := ⋂ k ∈ Finset.range (n + 1), B k n a
  have hWo (n : ℕ) (a : T) : IsOpen (W n a) :=
    isOpen_biInter_finset fun k _ ↦ (hV k).isOpen _ (hBV k n a)
  have hW (n : ℕ) (a : T) : e n a ∈ W n a := mem_iInter₂.mpr fun k _ ↦ hB k n a
  choose F hF using fun (n : ℕ) (a : T) ↦ exists_support (hWo n a) (hW n a)
  choose Δ a ha hΔ using fun n ↦ delta (F n)
  let R : Set T := ⋃ n, (Δ n : Set T)
  have hR : R.Countable := countable_iUnion fun n ↦ (Δ n).countable_toSet
  let v : ℕ × OmegaOne → T := fun q ↦ a q.1 q.2
  obtain ⟨f, -, hfr⟩ := exists_seq_of_forall_finset_exists (α := ℕ × OmegaOne)
    (fun q ↦ v q ∉ R)
    (fun q r ↦ q.1 < r.1 ∧ v r ∉ F q.1 (v q) ∧ v q ∉ F r.1 (v r)) (by
      intro s hs
      let n := s.sup Prod.fst + 1
      have hc : ({ξ | a n ξ ∈ R} ∪ (⋃ q ∈ s, {ξ | a n ξ ∈ F q.1 (v q)}) ∪
          ⋃ q ∈ s, {ξ | v q ∈ F n (a n ξ)}).Countable := by
        refine ((hR.preimage (ha n)).union (s.countable_toSet.biUnion fun q _ ↦
          (F q.1 (v q)).countable_toSet.preimage (ha n))).union
          (s.countable_toSet.biUnion fun q hq ↦ (hΔ n (v q) fun h ↦ ?_).finite.countable)
        exact hs q hq (mem_iUnion.mpr ⟨n, h⟩)
      obtain ⟨ξ, hξ⟩ := SetTheory.exists_notMem_omegaOne_of_countable hc
      simp only [mem_union, mem_iUnion, not_or, not_exists] at hξ
      refine ⟨(n, ξ), hξ.1.1, fun q hq ↦ ⟨?_, hξ.1.2 q hq, hξ.2 q hq⟩⟩
      exact Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hq))
  have hmono : StrictMono fun k ↦ (f k).1 := fun j k h ↦ (hfr j k h).1
  let y : ℕ → OnePoint T := fun i ↦
    if h : ∃ k, (f k).1 = i then (v (f h.choose) : OnePoint T) else OnePoint.infty
  have hy (k : ℕ) : y (f k).1 = (v (f k) : OnePoint T) := by
    have h : ∃ j, (f j).1 = (f k).1 := ⟨k, rfl⟩
    have h1 : h.choose = k := hmono.injective h.choose_spec
    simp only [y]
    rw [dite_eq_left h, h1]
  let x : S := ⟨y, (f 0).1, v (f 0), hy 0⟩
  have hx (k : ℕ) : x ∈ W (f k).1 (v (f k)) := by
    refine hF _ _ x (hy k) fun i hi c hc h ↦ ?_
    by_cases hj : ∃ j, (f j).1 = i
    · obtain ⟨j, rfl⟩ := hj
      have h1 : v (f j) = c := OnePoint.coe_injective ((hy j).symm.trans h)
      subst h1
      rcases lt_trichotomy j k with h | h | h
      · exact (hfr j k h).2.2 hc
      · exact hi (by rw [h])
      · exact (hfr k j h).2.1 hc
    · have h1 : y i = OnePoint.infty := by
        simp only [y]
        rw [dite_eq_right hj]
      exact OnePoint.infty_ne_coe c (h1.symm.trans h)
  obtain ⟨m, hm⟩ := hVf x
  let b (k : ℕ) := B m (f k).1 (v (f k))
  have hinj : Function.Injective b := by
    intro j k h
    by_contra hne
    have h1 : e (f j).1 (v (f j)) ∈ b k := h ▸ (show _ ∈ b j from hB _ _ _)
    have h2 := hsub _ _ _ h1
    simp only [mem_ofPred_eq] at h2
    rw [e_other _ (hmono.injective.ne fun h ↦ hne h.symm)] at h2
    exact OnePoint.infty_ne_coe _ h2
  refine Ici_infinite m ((hm.preimage hinj.injOn).subset fun k hk ↦ ⟨hBV _ _ _, ?_⟩)
  exact mem_iInter₂.mp (hx k) m (Finset.mem_range.mpr (Nat.lt_succ_of_le
    (le_trans (show m ≤ k from hk) (hmono.id_le k))))

/-- Point-finite families in the domain produce a compact Fort power in the function space. -/
private theorem no_family {Z : Type} [TopologicalSpace Z] [T35Space Z]
    (hm : ∀ S : Set (CpSpace Z), SubmetacompactSpace S)
    (V : OmegaOne → Set Z) (hVo : ∀ a, IsOpen (V a)) (hVn : ∀ a, (V a).Nonempty)
    (hVf : ∀ z, {a | z ∈ V a}.Finite) : False := by
  obtain ⟨d⟩ := exists_data V hVo hVn hVf
  obtain ⟨h, hh⟩ := exists_pairing
  have : T2Space (CpSpace Z) := inferInstanceAs (T2Space {f : Z → ℝ // Continuous f})
  have he : IsEmbedding (Phi d h) :=
    ((continuous_Phi d hh).isClosedEmbedding (injective_Phi d hh)).isEmbedding
  exact fort ((TopologyByExample.Homeomorph.submeta_iff (he.homeomorphImage S)).mpr (hm _))

variable {X : Type} [TopologicalSpace X]

private theorem submeta (h : TkachukCpOpenProblems.IsSubmetacompact X) :
    SubmetacompactSpace X := by
  constructor
  intro U ho hu
  obtain ⟨V, hv, hf⟩ := h U ho hu
  exact ⟨V, fun n ↦ ⟨fun v h ↦ ((hv n).1 v h).1, (hv n).2, fun v h ↦ ((hv n).1 v h).2⟩, hf⟩

/-- Delete all the closed pieces of a layer except the one assigned to a given open set. -/
private theorem submeta_of_closed (h : IsSubparacompact X) : SubmetacompactSpace X := by
  classical
  refine submeta_of_subpara (h := ⟨?_⟩)
  intro U ho hu
  obtain ⟨ι, F, hF, hcov⟩ := h U ho hu
  choose B hB hsub using fun n i ↦ ((hF n).2 i).2
  let C (n : ℕ) (u : Set X) := ⋃ i ∈ {i | B n i ≠ u}, F n i
  let V (n : ℕ) (u : Set X) := u \ C n u
  have havoid (n : ℕ) (i : ι n) {x} (hx : x ∈ F n i) : x ∈ V n (B n i) := by
    refine ⟨hsub n i hx, ?_⟩
    intro hc
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hc
    exact (hF n).1.pairwiseDisjoint (show j ≠ i from fun e ↦ hj (by rw [e]))
      |>.le_bot ⟨hxj, hx⟩
  refine ⟨fun n ↦ V n '' U, fun n ↦ ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (ho _ hu).sdiff ((hF n).1.isClosed_biUnion (fun i ↦ ((hF n).2 i).1) _)
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : ∃ i, x ∈ F n i
    · obtain ⟨i, hi⟩ := hx
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ (hB n i), havoid n i hi⟩
    obtain ⟨u, hu, hxu⟩ := Refinements.member hu x
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hu, hxu, fun hc ↦ by
      obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hc
      exact hx ⟨i, hi⟩⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact ⟨u, hu, sdiff_subset⟩
  · obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃ n, ⋃ i, F n i)
    have key {u} (hxu : x ∈ V n u) : B n i = u := by
      by_contra hne
      exact hxu.2 (mem_iUnion₂.mpr ⟨i, hne, hi⟩)
    refine ⟨n, ?_⟩
    rintro _ ⟨⟨u, -, rfl⟩, hxu⟩ _ ⟨⟨v, -, rfl⟩, hxv⟩
    rw [← key hxu, ← key hxv]

variable [CompactSpace X] [T2Space X]

private theorem separate {x y : X} (h : x ≠ y) :
    ∃ f : CpSpace X, f.val x = 0 ∧ f.val y = 1 ∧ ∀ z, f.val z ∈ Icc 0 1 := by
  obtain ⟨f, h₀, h₁, hb⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
    isClosed_singleton (disjoint_singleton.mpr h)
  exact ⟨⟨f, f.continuous⟩, h₀ (mem_singleton x), h₁ (mem_singleton y), hb⟩

/-- The unequal coefficients retain the order of the pair. -/
private noncomputable def pair (p : X × X) : CpSpace (CpSpace X) :=
  ⟨fun f ↦ f.val p.1 + 2 * f.val p.2,
    ((continuous_apply _).comp continuous_subtypeVal).add
      (continuous_const.mul ((continuous_apply _).comp continuous_subtypeVal))⟩

private theorem pair_embedding : IsEmbedding (pair (X := X)) := by
  have : T2Space (CpSpace (CpSpace X)) :=
    inferInstanceAs (T2Space {f : CpSpace X → ℝ // Continuous f})
  have hc : Continuous (pair (X := X)) :=
    Continuous.subtype_mk (continuous_pi fun f ↦
      (f.property.comp continuous_fst).add
        (continuous_const.mul (f.property.comp continuous_snd))) _
  refine (hc.isClosedEmbedding ?_).isEmbedding
  intro p q hpq
  have h (f : CpSpace X) : f.val p.1 + 2 * f.val p.2 = f.val q.1 + 2 * f.val q.2 :=
    congrFun (congrArg Subtype.val hpq) f
  have hy : p.2 = q.2 := by
    by_contra hne
    obtain ⟨f, hp, hq, hb⟩ := separate hne
    linarith [h f, (hb p.1).2, (hb q.1).1]
  refine Prod.ext ?_ hy
  by_contra hne
  obtain ⟨f, hp, hq, -⟩ := separate hne
  have e := h f
  rw [hy, hp, hq] at e
  linarith

private theorem deleted_lindelof
    (hm : ∀ S : Set (CpSpace (CpSpace X)), SubmetacompactSpace S) :
    LindelofSpace ↥((diagonal X)ᶜ) := by
  have : T35Space (CpSpace X) := inferInstanceAs (T35Space {f : X → ℝ // Continuous f})
  let Y := (diagonal X)ᶜ
  have : SubmetacompactSpace Y :=
    (TopologyByExample.Homeomorph.submeta_iff (pair_embedding.homeomorphImage Y)).mpr (hm _)
  refine lindelof_of_submetacompact_countableExtent_t0 (countableExtent_iff.mpr ?_)
  intro A hAc hAd
  by_contra hA
  have h1 : #OmegaOne ≤ #A := by
    rw [mk_omegaOne, ← succ_aleph0, Order.succ_le_iff, ← not_le, le_aleph0_iff_set_countable]
    exact hA
  obtain ⟨j⟩ := (le_def _ _).mp h1
  let p (a : OmegaOne) : Y := (j a).val
  have hp : Function.Injective p := fun _ _ h ↦ j.injective (Subtype.ext h)
  let V (a : OmegaOne) := {f : CpSpace X | 1 / 2 < |f.val (p a).val.1 - f.val (p a).val.2|}
  refine no_family hm V (fun a ↦ ?_) (fun a ↦ ?_) (fun f ↦ ?_)
  · have h_ev (x : X) : Continuous fun f : CpSpace X ↦ f.val x :=
      (continuous_apply x).comp continuous_subtypeVal
    exact isOpen_lt continuous_const ((h_ev (p a).val.1).sub (h_ev (p a).val.2)).abs
  · obtain ⟨f, hx, hy, -⟩ := separate (show (p a).val.1 ≠ (p a).val.2 from (p a).property)
    exact ⟨f, by change 1 / 2 < |f.val _ - f.val _|; rw [hx, hy]; norm_num⟩
  · let K : Set (X × X) := {q | 1 / 2 ≤ |f.val q.1 - f.val q.2|}
    have hk : IsCompact K := (isClosed_le continuous_const
      ((f.property.comp continuous_fst).sub (f.property.comp continuous_snd)).abs).isCompact
    have hs : K ⊆ Y := by
      intro q hq h
      change 1 / 2 ≤ |f.val q.1 - f.val q.2| at hq
      rw [show q.1 = q.2 from h] at hq
      norm_num at hq
    have hk' : IsCompact ((Subtype.val : Y → X × X) ⁻¹' K) := by
      rw [IsEmbedding.subtypeVal.isCompact_iff, image_preimage_eq_inter_range,
        Subtype.range_coe, inter_eq_self_of_subset_left hs]
      exact hk
    have hfin := (hk'.inter_right hAc).finite (hAd.mono inter_subset_right)
    refine (hfin.preimage hp.injOn).subset fun a ha ↦ ⟨?_, (j a).property⟩
    change 1 / 2 ≤ |f.val (p a).val.1 - f.val (p a).val.2|
    exact le_of_lt ha

private theorem metrizable
    (hm : ∀ S : Set (CpSpace (CpSpace X)), SubmetacompactSpace S) :
    MetrizableSpace X := by
  let Y := (diagonal X)ᶜ
  have hl : IsLindelof Y := isLindelof_iff_lindelofSpace.mpr (deleted_lindelof hm)
  have hreg (q : Y) : ∃ U : Set (X × X), IsOpen U ∧ q.val ∈ U ∧ closure U ⊆ Y := by
    obtain ⟨F, hF, hFc, hs⟩ := exists_mem_nhds_isClosed_subset
      (isClosed_diagonal.isOpen_compl.mem_nhds q.property)
    exact ⟨_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hF,
      (closure_minimal interior_subset hFc).trans hs⟩
  choose U hu hp hs using hreg
  obtain ⟨A, ha, hcov⟩ := hl.elim_countable_subcover U hu
    fun p h ↦ mem_iUnion.mpr ⟨⟨p, h⟩, hp _⟩
  have : Countable A := ha.to_subtype
  have he : diagonal X = ⋂ i : A, (closure (U i.val))ᶜ := by
    ext p
    refine ⟨fun h ↦ mem_iInter.mpr fun i hh ↦ hs _ hh h, fun h ↦ ?_⟩
    by_contra hn
    obtain ⟨i, hi, hpi⟩ := mem_iUnion₂.mp (hcov hn)
    exact mem_iInter.mp h ⟨i, hi⟩ (subset_closure hpi)
  apply CompactHausdorff.compact_t2_gDelta_diagonal_metrizable
  rw [he]
  exact .iInter_of_isOpen fun _ ↦ isClosed_closure.isOpen_compl

private theorem main
    (hm : ∀ S : Set (CpSpace (CpSpace X)), SubmetacompactSpace S) :
    HereditarilyLindelofSpace (CpSpace X) := by
  have := metrizable hm
  let e : C(X, ℝ) → CpSpace X := fun f ↦ ⟨f, f.continuous⟩
  have he : Continuous e := Continuous.subtype_mk
    (continuous_pi fun x ↦ continuous_eval_const x) _
  have hs : Function.Surjective e := fun f ↦ ⟨⟨f.val, f.property⟩, rfl⟩
  refine ⟨fun A _ ↦ ?_⟩
  rw [← image_preimage_eq A hs]
  exact (HereditarilyLindelofSpace.isLindelof _).image he

open TkachukCpOpenProblems

/-- TBE-OP-4660. Hereditary subparacompactness of the iterates suffices for compact spaces. -/
public theorem op4660 :
    CompactIteratedCpHereditarilySubparacompactImpliesHereditarilyLindelof := by
  intro K _ _ _ _ h
  have h0 := @h (fun n ↦ (chain K n).1) (fun n ↦ (chain K n).2)
    ⟨⟨Homeomorph.refl K⟩, fun n ↦
      ⟨@Homeomorph.refl (chain K (n + 1)).1 (chain K (n + 1)).2⟩⟩
  exact main fun S ↦ submeta_of_closed (h0 1 S)

/-- TBE-OP-4798. The second iterate already forces hereditary metacompactness of the first. -/
public theorem op4798 :
    CompactIteratedCpHereditarilySubmetacompactImpliesHereditarilyMetacompact := by
  intro K _ _ _ _ h S
  have h0 := @h (fun n ↦ (chain K n).1) (fun n ↦ (chain K n).2)
    ⟨⟨Homeomorph.refl K⟩, fun n ↦
      ⟨@Homeomorph.refl (chain K (n + 1)).1 (chain K (n + 1)).2⟩⟩
  have : HereditarilyLindelofSpace (CpSpace K) := main fun T ↦ submeta (h0 1 T)
  have : T35Space (CpSpace K) := inferInstanceAs (T35Space {f : K → ℝ // Continuous f})
  infer_instance

end TopologyByExample.OpenProblems.Resolved.IteratedSubmeta
