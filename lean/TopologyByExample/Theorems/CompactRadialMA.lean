/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import all TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import all TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
import TopologyByExample.Theorems.TinyBundle004
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Separation.GDelta

/-!
# Radial compacta under Martin's axiom

A countable family of continuous real functions splits every nonempty open
set in the nowhere separable part. Baire category lets us take the samples in
the Šapirovskiĭ argument with countable fibres under the evaluation map.
Radiality then suffices for the final countable approximation. The proof
works for Tychonoff Baire spaces with a complete family of `ℵ₁` covers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology Cardinal TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.CompactHausdorff

variable {X : Type*} [TopologicalSpace X]

/-- Otherwise the two sides of successive splittings give disjoint open rectangles. -/
private theorem splitting_family [T35Space X] (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    {O : Set X} (hn : ∀ V ⊆ O, IsOpen V → V.Nonempty → ¬SeparableSpace V) :
    ∃ F : Set C(X, ℝ), F.Countable ∧
      ∀ W ⊆ O, IsOpen W → W.Nonempty → ∃ f ∈ F, ¬ (f '' W).Subsingleton := by
  classical
  by_contra! h
  let prev (a : OmegaOne) (f : ∀ i, i < a → C(X, ℝ)) :=
    range fun i : Iio a ↦ f i.val i.property
  have step (a : OmegaOne) (f : ∀ i, i < a → C(X, ℝ)) :
      ∃ g : C(X, ℝ), ∃ W : Set X, IsOpen W ∧
        (W ∩ {x | g x < 1 / 2}).Nonempty ∧ (W ∩ {x | 1 / 2 < g x}).Nonempty ∧
        ∀ i (hi : i < a), (f i hi '' W).Subsingleton := by
    have := (OmegaOne.countable_Iio a).to_subtype
    obtain ⟨W, hwo, hw, hne, hall⟩ := h (prev a f) (countable_range _)
    have hnt : W.Nontrivial := by
      by_contra! hs
      have : Subsingleton W := ⟨fun x y ↦ Subtype.ext (hs x.property y.property)⟩
      exact hn W hwo hw hne inferInstance
    obtain ⟨x, hx, y, hy, hxy⟩ := hnt
    obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular x {y}
      isClosed_singleton hxy
    let g : C(X, ℝ) := ⟨fun t ↦ f t, continuous_subtypeVal.comp hf⟩
    have hx0 : g x = 0 := congrArg Subtype.val h0
    have hy1 : g y = 1 := congrArg Subtype.val (h1 (mem_singleton y))
    refine ⟨g, W, hw, ⟨x, hx, ?_⟩, ⟨y, hy, ?_⟩, fun i hi ↦ hall _ ⟨⟨i, hi⟩, rfl⟩⟩
    · change g x < 1 / 2
      rw [hx0]
      norm_num
    · change 1 / 2 < g y
      rw [hy1]
      norm_num
  let g : OmegaOne → C(X, ℝ) := wellFounded_lt.fix fun a f ↦ (step a f).choose
  have spec (a : OmegaOne) : ∃ W : Set X, IsOpen W ∧
      (W ∩ {x | g a x < 1 / 2}).Nonempty ∧ (W ∩ {x | 1 / 2 < g a x}).Nonempty ∧
      ∀ i < a, (g i '' W).Subsingleton := by
    have eq : g a = (step a (fun i _ ↦ g i)).choose := WellFounded.fix_eq _ _ _
    rw [eq]
    exact (step a _).choose_spec
  choose W hw hl hr hconst using spec
  let L (a : OmegaOne) := W a ∩ {x | g a x < 1 / 2}
  let R (a : OmegaOne) := W a ∩ {x | 1 / 2 < g a x}
  obtain ⟨I, hi, hm⟩ := maAlephOne_ccc_caliber_omegaOne_univ hMA hccc
    (W := L) (fun a ↦ (hw a).inter (isOpen_lt (g a).continuous continuous_const)) hl
  have disj (a b : OmegaOne) (ha : a ∈ I) (hb : b ∈ I) (hab : a < b) :
      Disjoint (R a) (R b) := by
    obtain ⟨x, hx⟩ := hm {a, b} (by simpa using insert_subset ha (singleton_subset_iff.mpr hb))
    have hxa : x ∈ L a := mem_iInter₂.mp hx a (by simp)
    have hxb : x ∈ L b := mem_iInter₂.mp hx b (by simp)
    refine disjoint_left.mpr fun y hya hyb ↦ ?_
    have he := hconst b a hab (mem_image_of_mem _ hxb.1) (mem_image_of_mem _ hyb.1)
    exact (lt_trans (show g a x < 1 / 2 from hxa.2) hya.2).ne he
  have hd : I.PairwiseDisjoint R := fun a ha b hb hne ↦
    (lt_or_gt_of_ne hne).elim (disj a b ha hb) fun hba ↦ (disj b a hb ha hba).symm
  apply hi
  refine countable_of_injective_of_countable_image (f := R) ?_ (hccc (R '' I) ?_ ?_)
  · intro a ha b hb he
    by_contra hne
    obtain ⟨x, hx⟩ := hr a
    exact disjoint_left.mp (hd ha hb hne) hx (he ▸ hx)
  · rintro _ ⟨a, _, rfl⟩
    exact ⟨(hw a).inter (isOpen_lt continuous_const (g a).continuous), hr a⟩
  · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hne
    exact hd ha hb (fun e ↦ hne (congrArg R e))

/-- For a radial space, countable fibres on the sample suffice for countable
approximation, provided the target has Gδ points. -/
private theorem countable_sample [RadialSpace X] {Y : Type*} [TopologicalSpace Y]
    [FirstCountableTopology Y] [T1Space Y] {f : X → Y} (hf : Continuous f)
    {D : Set X} (hc : ∀ y, (D ∩ f ⁻¹' {y}).Countable) {z : X} (hz : z ∈ closure D) :
    ∃ C ⊆ D, C.Countable ∧ z ∈ closure C := by
  let K := f ⁻¹' {f z}
  rw [← inter_union_sdiff D K, closure_union] at hz
  rcases hz with hz | hz
  · exact ⟨D ∩ K, inter_subset_left, hc _, hz⟩
  obtain ⟨U, ho, he⟩ := (IsGδ.preimage hf (IsGδ.singleton (f z))).eq_iInter_nat
  obtain ⟨S, hne, hlin, hwf, hs, ht⟩ := RadialSpace.out (D \ K) z hz
  let := hlin
  have outside (s : S) : ∃ n, s.val ∈ (U n)ᶜ := by
    by_contra! hn
    apply (hs s.property).2
    unfold K
    rw [he]
    exact mem_iInter.mpr fun n ↦ notMem_compl_iff.mp (hn n)
  have misses (n : ℕ) : z ∉ closure (U n)ᶜ := by
    rw [(ho n).isClosed_compl.closure_eq, notMem_compl_iff]
    exact mem_iInter.mp (he ▸ (show z ∈ f ⁻¹' {f z} from rfl)) n
  obtain ⟨u, hu⟩ := exists_seq_tendsto_of_wellOrdered_not_mem_closure ht outside misses
  refine ⟨range (Subtype.val ∘ u), ?_, countable_range _, mem_closure_of_tendsto hu ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (hs (u n).property).1
  · exact Eventually.of_forall (fun n ↦ mem_range_self n)

/-- With `ℵ₁` complete neighbourhood covers, radiality suffices for
separability in a Tychonoff ccc Baire space under MA at `ℵ₁`. -/
public theorem maAlephOne_covers_ccc_radial_separable [T35Space X] [BaireSpace X] [RadialSpace X]
    (A : OmegaOne → X → Set X) (ha : ∀ α x, A α x ∈ 𝓝 x)
    (hc : ∀ f : Ultrafilter X, (∀ α, ∃ x, A α x ∈ f) → ∃ z, (f : Filter X) ≤ 𝓝 z)
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : SeparableSpace X := by
  classical
  by_contra hns
  obtain ⟨O, ho, hne, hn⟩ := exists_open_nowhere_separable_of_ccc hccc hns
  obtain ⟨F, hF, hsplit⟩ := splitting_family hMA hccc hn
  have := hF.to_subtype
  let f : X → F → ℝ := fun x g ↦ g.val x
  have hf : Continuous f := continuous_pi fun g ↦ g.val.continuous
  let avoid (d : X) := (closure O)ᶜ ∪ (f ⁻¹' {f d})ᶜ
  have hopen (d : X) : IsOpen (avoid d) :=
    isClosed_closure.isOpen_compl.union (isClosed_singleton.preimage hf).isOpen_compl
  have hd (d : X) : Dense (avoid d) := by
    apply dense_iff_inter_open.mpr
    intro V hv hvne
    by_contra hem
    have hsub (x : X) (hx : x ∈ V) : x ∈ closure O ∧ f x = f d := by
      constructor
      · exact by_contra fun h ↦ hem ⟨x, hx, Or.inl h⟩
      · exact by_contra fun h ↦ hem ⟨x, hx, Or.inr h⟩
    obtain ⟨x, hx⟩ := hvne
    obtain ⟨g, hg, hvar⟩ := hsplit (V ∩ O) inter_subset_right (hv.inter ho)
      (mem_closure_iff.mp (hsub x hx).1 V hv hx)
    apply hvar
    rintro _ ⟨a, ha', rfl⟩ _ ⟨b, hb, rfl⟩
    exact congrFun ((hsub a ha'.1).2.trans (hsub b hb.1).2.symm) ⟨g, hg⟩
  obtain ⟨E, z, hE, hnew, hz, hbad⟩ :=
    ma_sample_of_covers A ha hc hccc hMA ho hne hn
      (fun C ↦ ⋂ d ∈ C, avoid d)
      (fun _ hC ↦ dense_biInter_of_isOpen (fun d _ ↦ hopen d) hC (fun d _ ↦ hd d))
  have fresh {a b : OmegaOne} (hab : a < b) {x y : X} (hx : x ∈ E a) (hy : y ∈ E b) :
      f y ≠ f x := by
    have h := hnew b hy
    have hp := mem_iInter₂.mp h.2 x (mem_iUnion.mpr ⟨⟨a, hab⟩, hx⟩)
    exact hp.resolve_left (fun hno ↦ hno (subset_closure h.1))
  have fibres (y : F → ℝ) : ((⋃ a, E a) ∩ f ⁻¹' {y}).Countable := by
    rcases ((⋃ a, E a) ∩ f ⁻¹' {y}).eq_empty_or_nonempty with he | ⟨x, hx, hx'⟩
    · rw [he]
      exact countable_empty
    obtain ⟨a, hxa⟩ := mem_iUnion.mp hx
    refine (hE a).mono ?_
    rintro w ⟨hw, hw'⟩
    obtain ⟨b, hwb⟩ := mem_iUnion.mp hw
    have he : f w = f x := (show f w = y from hw').trans (show f x = y from hx').symm
    rcases lt_trichotomy a b with h | rfl | h
    · exact (fresh h hxa hwb he).elim
    · exact hwb
    · exact (fresh h hwb hxa he.symm).elim
  obtain ⟨C, hC, hcC, hzC⟩ := countable_sample hf fibres hz
  exact hbad C hC hcC hzC

/-- Under MA(ℵ₁) every radial compact Hausdorff space satisfying the countable
chain condition is separable. -/
public theorem maAlephOne_compact_t2_ccc_radial_separable
    [CompactSpace X] [T2Space X] [RadialSpace X]
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : SeparableSpace X :=
  maAlephOne_covers_ccc_radial_separable (fun _ _ ↦ Set.univ) (fun _ _ ↦ univ_mem)
    (fun f ↦ by
      obtain ⟨z, _, hz⟩ := isCompact_univ.ultrafilter_le_nhds' f univ_mem
      exact fun _ ↦ ⟨z, hz⟩) hMA hccc

end TopologyByExample.CompactHausdorff
