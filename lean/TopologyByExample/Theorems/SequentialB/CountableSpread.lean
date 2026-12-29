/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.SequentialB.ClusterSets
public import TopologyByExample.Theorems.SequentialB.Colouring
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Axioms.PseudoIntersectionAlephOne
import TopologyByExample.Theorems.CompactTestTightness
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.SequentialB.Szentmiklossy

/-!
# Sequences in completely normal compact spaces under the open colouring axiom

Let `X` be a completely normal compact Hausdorff space and let `d` be a sequence in `X` without
convergent subsequence. Under the open colouring axiom for sets of size `ℵ₁`, there are no `ω₁`
infinite sets of integers whose cluster sets have open neighbourhoods each of which misses all the
other cluster sets. If also `ℵ₁ < 𝔭`, then the closure of the range of `d` has countable spread.

Hence `X` is sequentially compact if in addition countably tight compact Hausdorff spaces of
countable spread are hereditarily Lindelöf. By a theorem of Z. Szentmiklóssy this follows from
Martin's axiom for `ℵ₁` dense sets.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

open Cardinal Filter Set TopologicalSpace Topology

universe u

namespace TopologyByExample

variable {X : Type u} [TopologicalSpace X] {d : ℕ → X}

/-- Countably many pairs of open sets of real numbers with disjoint closures separate the
points. -/
private theorem exists_real_pairs : ∃ U U' : ℕ → Set ℝ,
    (∀ n, IsOpen (U n)) ∧ (∀ n, IsOpen (U' n)) ∧ (∀ n, Disjoint (closure (U n)) (closure (U' n))) ∧
      ∀ x y : ℝ, x ≠ y → ∃ n, x ∈ U n ∧ y ∈ U' n := by
  let B := countableBasis ℝ
  have hB : IsTopologicalBasis B := isBasis_countableBasis ℝ
  let S : Set (Set ℝ × Set ℝ) := {q ∈ B ×ˢ B | Disjoint (closure q.1) (closure q.2)}
  have hS : S.Countable :=
    ((countable_countableBasis ℝ).prod (countable_countableBasis ℝ)).mono (sep_subset _ _)
  have hsep (x y : ℝ) (hxy : x ≠ y) : ∃ q ∈ S, x ∈ q.1 ∧ y ∈ q.2 := by
    obtain ⟨u, hxu, hu, v, hyv, hv, huv⟩ := exists_open_nhds_disjoint_closure hxy
    obtain ⟨u', hu', hxu', hs⟩ := hB.exists_subset_of_mem_open hxu hu
    obtain ⟨v', hv', hyv', ht⟩ := hB.exists_subset_of_mem_open hyv hv
    exact ⟨(u', v'), ⟨⟨hu', hv'⟩, huv.mono (closure_mono hs) (closure_mono ht)⟩, hxu', hyv'⟩
  obtain ⟨q, hq, -⟩ := hsep 0 1 zero_ne_one
  obtain ⟨g, hg⟩ := hS.exists_eq_range ⟨q, hq⟩
  have hgS (n) : g n ∈ S := hg ▸ mem_range_self n
  refine ⟨fun n ↦ (g n).1, fun n ↦ (g n).2, fun n ↦ hB.isOpen (hgS n).1.1,
    fun n ↦ hB.isOpen (hgS n).1.2, fun n ↦ (hgS n).2, fun x y hxy ↦ ?_⟩
  obtain ⟨r, hr, hx, hy⟩ := hsep x y hxy
  rw [hg] at hr
  obtain ⟨n, rfl⟩ := hr
  exact ⟨n, hx, hy⟩

/-- The first alternative of the colouring axiom contradicts complete normality: if the unions of
the cluster sets along uncountably many sets `a i` and along the sets `b i` are separated, some two
of the pairs `(a i, b i)` do not meet crosswise. -/
private theorem not_homogeneous [CompactSpace X] [CompletelyNormalSpace X] {I : Type*}
    {H : Set I} (hH : ¬H.Countable) {a b : I → Set ℕ} (hab : ∀ i, Disjoint (a i) (b i))
    (h1 : Disjoint (closure (⋃ i ∈ H, clusterSet d (a i))) (⋃ i ∈ H, clusterSet d (b i)))
    (h2 : Disjoint (⋃ i ∈ H, clusterSet d (a i)) (closure (⋃ i ∈ H, clusterSet d (b i)))) :
    ∃ i ∈ H, ∃ j ∈ H, i ≠ j ∧ ¬((a i ∩ b j) ∪ (a j ∩ b i)).Nonempty := by
  classical
  obtain ⟨G, G', hG, hG', hAG, hBG', hGG'⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal h1 h2)
  have hn (i : I) (hi : i ∈ H) :
      ∃ n : ℕ, (∀ k ∈ a i, d k ∉ G → k < n) ∧ ∀ k ∈ b i, d k ∈ G → k < n := by
    have hfa : {k ∈ a i | d k ∉ G}.Finite := by
      by_contra hc
      obtain ⟨z, hz⟩ := clusterSet_nonempty (d := d) hc
      have hz' : z ∈ Gᶜ := clusterSet_subset_of_isClosed hG.isClosed_compl
        (finite_empty.subset (by rintro k ⟨⟨_, hk⟩, hk'⟩; exact hk' hk)) hz
      exact hz' (hAG (mem_iUnion₂.mpr ⟨i, hi, clusterSet_mono (sep_subset _ _) hz⟩))
    have hfb : {k ∈ b i | d k ∈ G}.Finite := by
      by_contra hc
      obtain ⟨z, hz⟩ := clusterSet_nonempty (d := d) hc
      have hz' : z ∈ G'ᶜ := clusterSet_subset_of_isClosed hG'.isClosed_compl
        (finite_empty.subset (by
          rintro k ⟨⟨_, hk⟩, hk'⟩
          exact hk' (disjoint_left.mp hGG' hk))) hz
      exact hz' (hBG' (mem_iUnion₂.mpr ⟨i, hi, clusterSet_mono (sep_subset _ _) hz⟩))
    obtain ⟨n, hn⟩ := (hfa.union hfb).bddAbove
    exact ⟨n + 1, fun k hk hkG ↦ Nat.lt_succ_of_le (hn (Or.inl ⟨hk, hkG⟩)),
      fun k hk hkG ↦ Nat.lt_succ_of_le (hn (Or.inr ⟨hk, hkG⟩))⟩
  choose! n hna hnb using hn
  let code (i : I) : ℕ × Finset ℕ × Finset ℕ :=
    (n i, (Finset.range (n i)).filter (· ∈ a i), (Finset.range (n i)).filter (· ∈ b i))
  have hinj : ¬InjOn code H := fun h ↦
    hH ((mapsTo_univ code H).countable_of_injOn h countable_univ)
  simp only [InjOn, not_forall] at hinj
  obtain ⟨i, hi, j, hj, hij, hne⟩ := hinj
  have key {i j : I} (hi : i ∈ H) (hj : j ∈ H) (hij : code i = code j) : a i ∩ b j = ∅ := by
    have hnn : n i = n j := congrArg Prod.fst hij
    refine eq_empty_of_forall_notMem fun k ⟨hka, hkb⟩ ↦ ?_
    by_cases hk : k < n i
    · have hm : k ∈ (code i).2.1 := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hk, hka⟩
      rw [hij] at hm
      exact disjoint_left.mp (hab j) (Finset.mem_filter.mp hm).2 hkb
    · have hkG : d k ∈ G := by_contra fun hc ↦ hk (hna i hi k hka hc)
      exact hk (hnn ▸ hnb j hj k hkb hkG)
  exact ⟨i, hi, j, hj, hne, by simp [key hi hj hij, key hj hi hij.symm]⟩

/-- A union of sets, each with an open neighbourhood missing the set `A`, is disjoint from the
closure of `A`. -/
private theorem disjoint_closure_biUnion {I : Type*} {H : Set I} {A : Set X} {L : I → Set X}
    (h : ∀ i ∈ H, ∃ O, IsOpen O ∧ L i ⊆ O ∧ Disjoint A O) :
    Disjoint (closure A) (⋃ i ∈ H, L i) := by
  refine disjoint_iUnion₂_right.mpr fun i hi ↦ ?_
  obtain ⟨O, hO, hLO, hAO⟩ := h i hi
  exact (hAO.closure_left hO).mono_right hLO

/-- If the cluster sets of a family have separating open neighbourhoods, then splitting each
member into two sets with disjoint cluster sets cannot produce an uncountable family of
crossing pairs with distinct labels. -/
theorem clusterSet_no_crossings [CompactSpace X] [CompletelyNormalSpace X]
    {I J : Type*} {a : J → Set ℕ} {V : J → Set X} (hV : ∀ x, IsOpen (V x))
    (haV : ∀ x, clusterSet d (a x) ⊆ V x)
    (hdis : ∀ x y, x ≠ y → Disjoint (clusterSet d (a x)) (V y))
    (p : I → J) {A B : I → Set ℕ} (hAB : ∀ i, Disjoint (A i) (B i))
    (hLA : ∀ i, clusterSet d (A i) ⊆ clusterSet d (a (p i)))
    (hLB : ∀ i, clusterSet d (B i) ⊆ clusterSet d (a (p i)))
    (hLL : ∀ i, Disjoint (clusterSet d (A i)) (clusterSet d (B i)))
    {H : Set I} (hH : ¬ H.Countable) (hhom : ∀ i ∈ H, ∀ j ∈ H, i ≠ j →
      p i ≠ p j ∧ ((A i ∩ B j) ∪ (A j ∩ B i)).Nonempty) : False := by
  have sep (D E : I → Set ℕ) (hD : ∀ i, clusterSet d (D i) ⊆ clusterSet d (a (p i)))
      (hE : ∀ i, clusterSet d (E i) ⊆ clusterSet d (a (p i)))
      (hDE : ∀ i, Disjoint (clusterSet d (D i)) (clusterSet d (E i))) :
      Disjoint (closure (⋃ i ∈ H, clusterSet d (D i))) (⋃ i ∈ H, clusterSet d (E i)) := by
    refine disjoint_closure_biUnion fun i hi ↦ ⟨V (p i) ∩ (clusterSet d (D i))ᶜ,
      (hV _).inter (isClosed_clusterSet _ _).isOpen_compl,
      fun z hz ↦ ⟨haV _ (hE i hz), fun hz' ↦ disjoint_left.mp (hDE i) hz' hz⟩,
      disjoint_iUnion₂_left.mpr fun j hj ↦ disjoint_left.mpr fun z hz hz' ↦ ?_⟩
    by_cases hij : j = i
    · exact hz'.2 (hij ▸ hz)
    · exact disjoint_left.mp (hdis _ _ (hhom j hj i hi hij).1) (hD j hz) hz'.1
  obtain ⟨i, hi, j, hj, hij, hn⟩ := not_homogeneous hH hAB (sep A B hLA hLB hLL)
    (sep B A hLB hLA fun i ↦ (hLL i).symm).symm
  exact hn (hhom i hi j hj hij).2

/-- Under `OCA(ℵ₁)`, let `d` be a sequence without convergent subsequence in a completely normal
compact Hausdorff space. There are no infinite sets `a x` of integers, for `x < ω₁`, whose cluster
sets have open neighbourhoods `V x` such that `V y` misses the cluster set along `a x` for
`x ≠ y`. -/
theorem NoConvergentSubsequence.no_separated_family (h : SetTheory.OCAAleph1) [CompactSpace X]
    [T2Space X] [CompletelyNormalSpace X] (hd : NoConvergentSubsequence d)
    (a : OmegaOne → Set ℕ) (ha : ∀ x, (a x).Infinite) (V : OmegaOne → Set X)
    (hV : ∀ x, IsOpen (V x)) (haV : ∀ x, clusterSet d (a x) ⊆ V x)
    (hdis : ∀ x y, x ≠ y → Disjoint (clusterSet d (a x)) (V y)) : False := by
  choose f s t hs ht hst hne using fun x ↦ hd.exists_functions (ha x)
  obtain ⟨U, U', hU, hU', hUU', hsep⟩ := exists_real_pairs
  let I := OmegaOne × OmegaOne × ℕ
  have hI : #I ≤ ℵ₁ := by
    have hω : #OmegaOne = ℵ₁ := OrdinalCardinalities.omegaOne
    simp only [I, mk_prod, lift_id, hω, mk_nat]
    rw [aleph_mul_aleph0, aleph_mul_aleph, max_self]
  let A (i : I) : Set ℕ := {k ∈ a i.1 | f i.1 i.2.1 (d k) ∈ U i.2.2}
  let B (i : I) : Set ℕ := {k ∈ a i.1 | f i.1 i.2.1 (d k) ∈ U' i.2.2}
  have hAB (i : I) : Disjoint (A i) (B i) := disjoint_left.mpr fun k hk hk' ↦
    disjoint_left.mp (hUU' i.2.2) (subset_closure hk.2) (subset_closure hk'.2)
  have hcl (i : I) (O : Set ℝ) :
      clusterSet d {k ∈ a i.1 | f i.1 i.2.1 (d k) ∈ O} ⊆ f i.1 i.2.1 ⁻¹' closure O :=
    clusterSet_subset_of_isClosed (isClosed_closure.preimage (f i.1 i.2.1).continuous)
      (finite_empty.subset (by rintro k ⟨⟨_, hk⟩, hk'⟩; exact hk' (subset_closure hk)))
  have hLL (i : I) : Disjoint (clusterSet d (A i)) (clusterSet d (B i)) :=
    ((hUU' i.2.2).preimage (f i.1 i.2.1)).mono (hcl i _) (hcl i _)
  have hLA (i : I) : clusterSet d (A i) ⊆ clusterSet d (a i.1) := clusterSet_mono (sep_subset _ _)
  have hLB (i : I) : clusterSet d (B i) ⊆ clusterSet d (a i.1) := clusterSet_mono (sep_subset _ _)
  rcases colouring_of_ocaAleph1 h hI Prod.fst A B with ⟨H, hH, hhom⟩ | ⟨C, hC, hhom⟩
  · exact clusterSet_no_crossings hV haV hdis Prod.fst hAB hLA hLB hLL hH hhom
  · obtain ⟨y, P, hP⟩ := exists_index_separated Prod.fst A B C hhom
    refine not_countably_separated (isClosed_clusterSet d (a y)).isCompact (f y) (s y) (t y)
      (hs y) (ht y) (hst y) (hne y)
      (fun n ↦ ⋃₀ {O | IsOpen O ∧ ∀ k ∈ a y, d k ∈ O → k ∈ P n})
      (fun n ↦ isOpen_sUnion fun O hO ↦ hO.1) fun z _ w hw ⟨v, hv⟩ ↦ ?_
    obtain ⟨m, hzm, hwm⟩ := hsep _ _ hv
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hC.symm ▸ mem_univ (y, v, m))
    obtain ⟨hAP, hBP⟩ := hP n _ hn rfl
    refine ⟨n, ⟨f y v ⁻¹' U m, ⟨(hU m).preimage (f y v).continuous,
      fun k hk hkU ↦ hAP ⟨hk, hkU⟩⟩, hzm⟩, ?_⟩
    rintro ⟨O, ⟨hO, hOP⟩, hwO⟩
    obtain ⟨k, hk, hkO, hkU⟩ := (hw (O ∩ f y v ⁻¹' U' m)
      (hO.inter ((hU' m).preimage (f y v).continuous)) ⟨hwO, hwm⟩).nonempty
    exact disjoint_left.mp hBP (show k ∈ B (y, v, m) from ⟨hk, hkU⟩) (hOP k hk hkO)

/-- Each neighbourhood of a point of a regular space contains the closure of an open one. -/
private theorem exists_isOpen_closure_subset [RegularSpace X] {W : Set X} (hW : IsOpen W) {x : X}
    (hx : x ∈ W) : ∃ V, IsOpen V ∧ x ∈ V ∧ closure V ⊆ W := by
  obtain ⟨K, hK, hKc, hKW⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hx)
  obtain ⟨V, hVK, hV, hxV⟩ := mem_nhds_iff.mp hK
  exact ⟨V, hV, hxV, (closure_minimal hVK hKc).trans hKW⟩

omit [TopologicalSpace X] in
/-- An uncountable set contains the range of an injective `ω₁`-sequence. -/
private theorem exists_injective_omegaOne {S : Set X} (hS : ¬S.Countable) :
    ∃ z : OmegaOne → X, Function.Injective z ∧ ∀ x, z x ∈ S := by
  have h : #(ULift.{u} OmegaOne) ≤ #S := by
    have hω : #OmegaOne = ℵ₁ := OrdinalCardinalities.omegaOne
    rw [mk_uLift, hω, lift_aleph, Ordinal.lift_one]
    exact aleph_one_le_iff.mpr (not_le.mp fun hc ↦ hS (le_aleph0_iff_set_countable.mp hc))
  obtain ⟨g⟩ := (Cardinal.le_def _ _).mp h
  exact ⟨fun x ↦ (g ⟨x⟩).val,
    fun x y hxy ↦ ULift.up_injective (g.injective (Subtype.ext hxy)), fun x ↦ (g ⟨x⟩).property⟩

/-- Under `ℵ₁ < 𝔭`, countable spread of the closure of a sequence follows if there is
no family of `ℵ₁` infinite sets whose cluster sets have separating open neighbourhoods. -/
theorem countableSpread_of_no_separated_family
    (hp : ℵ₁ < CardinalCharacteristics.pseudoIntersectionNumber) [T3Space X]
    (h : ∀ a : OmegaOne → Set ℕ, (∀ x, (a x).Infinite) → ∀ V : OmegaOne → Set X,
      (∀ x, IsOpen (V x)) → (∀ x, clusterSet d (a x) ⊆ V x) →
      (∀ x y, x ≠ y → Disjoint (clusterSet d (a x)) (V y)) → False) :
    CountableSpread (closure (range d)) := by
  refine ⟨fun S hS ↦ ?_⟩
  by_contra hSc
  let T : Set X := Subtype.val '' S
  have hT : IsDiscrete T := hS.image IsInducing.subtypeVal
  have hTc : ¬(T \ range d).Countable := fun hc ↦ hSc (by
    refine (((hc.union (countable_range d)).mono ?_).preimage Subtype.val_injective).mono
      (subset_preimage_image _ S)
    exact fun x hx ↦ or_iff_not_imp_right.mpr fun hn ↦ ⟨hx, hn⟩)
  obtain ⟨z, hz, hzT⟩ := exists_injective_omegaOne hTc
  -- The points `z x` are cluster points of the sequence.
  have hzL (x : OmegaOne) : z x ∈ clusterSet d univ := by
    intro O hO hzO hf
    obtain ⟨w, -, hw⟩ := (hzT x).1
    have hcl : z x ∈ closure (range d) := hw ▸ w.property
    have hfin : (d '' {k ∈ Set.univ | d k ∈ O}).Finite := hf.image d
    obtain ⟨_, ⟨hyO, hyn⟩, k, rfl⟩ := mem_closure_iff.mp hcl
      (O \ d '' {k ∈ Set.univ | d k ∈ O}) (hO.sdiff hfin.isClosed)
      ⟨hzO, fun ⟨k, _, hk⟩ ↦ (hzT x).2 ⟨k, hk⟩⟩
    exact hyn ⟨k, ⟨mem_univ k, hyO⟩, rfl⟩
  have hV (x : OmegaOne) : ∃ V, IsOpen V ∧ z x ∈ V ∧ ∀ y, y ≠ x → z y ∉ closure V := by
    obtain ⟨W, hW, hWT⟩ := isOpen_inter_eq_singleton_of_mem_discrete hT (hzT x).1
    have hxW : z x ∈ W := (hWT.symm ▸ mem_singleton (z x) : z x ∈ W ∩ T).1
    obtain ⟨V, hV, hxV, hVW⟩ := exists_isOpen_closure_subset hW hxW
    refine ⟨V, hV, hxV, fun y hy hyV ↦ hy (hz ?_)⟩
    have hyW : z y ∈ W ∩ T := ⟨hVW hyV, (hzT y).1⟩
    rwa [hWT] at hyW
  choose V hVo hzV hVz using hV
  have hpick (y : OmegaOne) : ∃ a : Set ℕ, a.Infinite ∧ clusterSet d a ⊆ V y ∧
      ∀ x, x ≠ y → Disjoint (clusterSet d a) (V x) := by
    obtain ⟨U, hU, hzU, hUV⟩ := exists_isOpen_closure_subset (hVo y) (hzV y)
    let F : Set (Set ℕ) :=
      insert (d ⁻¹' U) (range fun x : {x // x ≠ y} ↦ d ⁻¹' (closure (V x.val))ᶜ)
    have hF : #F ≤ ℵ₁ := by
      have hω : #OmegaOne = ℵ₁ := OrdinalCardinalities.omegaOne
      refine mk_insert_le.trans ?_
      refine (add_le_add_left (mk_range_le.trans ((mk_subtype_le _).trans hω.le)) 1).trans ?_
      exact (add_one_eq (aleph0_le_aleph 1)).le
    have hFm : ∀ A ∈ F, A ∈ comap d (𝓝 (z y)) := by
      rintro A (rfl | ⟨x, rfl⟩)
      · exact preimage_mem_comap (hU.mem_nhds hzU)
      · exact preimage_mem_comap
          (isClosed_closure.isOpen_compl.mem_nhds (hVz x.val y x.property.symm))
    have hsfip : CardinalCharacteristics.HasSFIP F := by
      intro G hG
      obtain ⟨N, hN, hNG⟩ := mem_comap.mp
        ((biInter_finset_mem G).mpr fun A hA ↦ hFm A (hG hA))
      obtain ⟨O, hON, hO, hzO⟩ := mem_nhds_iff.mp hN
      exact (hzL y O hO hzO).mono
        (by rintro k ⟨-, hk⟩; exact hNG (hON hk))
    obtain ⟨a, ha, haF⟩ :=
      CardinalCharacteristics.hasPseudoIntersection_of_mk_lt hsfip (hF.trans_lt hp)
    refine ⟨a, ha, ?_, fun x hx ↦ ?_⟩
    · refine (clusterSet_subset_of_isClosed isClosed_closure ?_).trans hUV
      exact (haF _ (mem_insert _ _)).subset
        (by rintro k ⟨hk, hkU⟩; exact ⟨hk, fun hkW ↦ hkU (subset_closure hkW)⟩)
    · refine disjoint_compl_left.mono_left
        (clusterSet_subset_of_isClosed (hVo x).isClosed_compl ?_)
      exact (haF _ (mem_insert_of_mem _ ⟨⟨x, hx⟩, rfl⟩)).subset
        (by rintro k ⟨hk, hkV⟩; exact ⟨hk, fun hkW ↦ hkW (subset_closure (not_not.mp hkV))⟩)
  choose a ha haV hdis using hpick
  exact h a ha V hVo haV fun x y hxy ↦ hdis x y hxy.symm

/-- Under `OCA(ℵ₁)` and `ℵ₁ < 𝔭`, the closure of a sequence without convergent subsequence in a
completely normal compact Hausdorff space has countable spread. -/
theorem NoConvergentSubsequence.countableSpread_closure_range (h : SetTheory.OCAAleph1)
    (hp : ℵ₁ < CardinalCharacteristics.pseudoIntersectionNumber) [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] (hd : NoConvergentSubsequence d) :
    CountableSpread (closure (range d)) :=
  countableSpread_of_no_separated_family hp (hd.no_separated_family h)

/-- A compact Hausdorff space of countable spread is countably tight. -/
theorem countablyTightSpace_of_countableSpread [CompactSpace X] [T2Space X] [CountableSpread X] :
    CountablyTightSpace X := by
  refine CompactRadialLayers.tight_of_closed fun A hA ↦ ?_
  simpa using (hA.compact_inter isCompact_univ).isClosed

/-- Reduction of sequential compactness to countable spread for the closure of a sequence
without convergent subsequences, assuming the conclusion of Szentmiklóssy's theorem. -/
theorem seqCompactSpace_of_countableSpread_sequence [CompactSpace X] [T2Space X]
    (hs : ∀ d : ℕ → X, NoConvergentSubsequence d → CountableSpread (closure (range d)))
    (hL : ∀ K : Set X, IsClosed K → CountablyTightSpace K → CountableSpread K →
      HereditarilyLindelofSpace K) : SeqCompactSpace X := by
  refine ⟨fun d _ ↦ ?_⟩
  by_contra hn
  have hd : NoConvergentSubsequence d := fun z φ hφ hz ↦ hn ⟨z, mem_univ z, φ, hφ, hz⟩
  have : CompactSpace (closure (range d)) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have := hs d hd
  have := hL _ isClosed_closure countablyTightSpace_of_countableSpread this
  have := SequenceLimits.compactHL (X := closure (range d))
  obtain ⟨x, -, φ, hφ, hx⟩ := isSeqCompact_univ (X := closure (range d))
    (x := fun n ↦ ⟨d n, subset_closure (mem_range_self n)⟩) fun _ ↦ mem_univ _
  exact hd x φ hφ ((continuous_subtypeVal.tendsto x).comp hx)

/-- Assume `OCA(ℵ₁)` and `ℵ₁ < 𝔭`, and let `X` be a completely normal compact Hausdorff space. If
every closed subspace of `X` which is countably tight and of countable spread is hereditarily
Lindelöf, then `X` is sequentially compact. -/
theorem seqCompactSpace_of_ocaAleph1 (h : SetTheory.OCAAleph1)
    (hp : ℵ₁ < CardinalCharacteristics.pseudoIntersectionNumber) [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X]
    (hL : ∀ K : Set X, IsClosed K → CountablyTightSpace K → CountableSpread K →
      HereditarilyLindelofSpace K) : SeqCompactSpace X :=
  seqCompactSpace_of_countableSpread_sequence
    (fun _ hd ↦ hd.countableSpread_closure_range h hp) hL

/-- Under `MA(ℵ₁)` and `OCA(ℵ₁)`, every completely normal compact Hausdorff space is sequentially
compact. -/
theorem seqCompactSpace_of_maAlephOne_of_ocaAleph1 (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    (h : SetTheory.OCAAleph1) [CompactSpace X] [T2Space X] [CompletelyNormalSpace X] :
    SeqCompactSpace X := by
  refine seqCompactSpace_of_ocaAleph1 h
    (CardinalCharacteristics.aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne hMA)
    fun K hK _ _ ↦ ?_
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  exact CompactHausdorff.hereditarilyLindelofSpace_of_countableSpread_of_maAlephOne hMA

end TopologyByExample
