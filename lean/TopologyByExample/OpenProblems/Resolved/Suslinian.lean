/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart02
import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import TopologyByExample.Theorems.HahnMazurkiewicz

/-!
# Suslinian continua under Martin's axiom at ℵ₁

A continuous map from a nonmetrizable Suslinian continuum into a second-countable
metric space has a nondegenerate subcontinuum in one fibre. Recursively applying this
to longer tuples of continuous functions produces a family of subcontinua, any two
of which are disjoint or nested. The countable chain condition and Knaster's property
would give an uncountable nested subfamily, contradicting the Suslinian hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function
open scoped Cardinal
open TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Resolved.Suslinian

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [ConnectedSpace X] [Nontrivial X]

omit [T2Space X] [ConnectedSpace X] [Nontrivial X] in
private theorem compact_component {F : Set X} (hc : IsClosed F) {x : X} (hx : x ∈ F) :
    IsCompact (connectedComponentIn F x) := by
  have : CompactSpace F := isCompact_iff_compactSpace.mp hc.isCompact
  rw [connectedComponentIn_eq_image hx]
  exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal

/-- Components of the closure of an open set, based at points of the open set. -/
private noncomputable def pieces (U : Set X) := connectedComponentIn (closure U) '' U

private theorem countable_pieces (h : IsSuslinianContinuum X) {U : Set X}
    (hu : IsOpen U) : (pieces U).Countable := by
  apply h.2
  · rintro _ ⟨x, hx, rfl⟩
    have hx' := subset_closure hx
    refine ⟨compact_component isClosed_closure hx',
      isConnected_connectedComponentIn_iff.mpr hx', ?_⟩
    by_cases hall : U = univ
    · rw [hall, closure_univ, connectedComponentIn_univ,
        PreconnectedSpace.connectedComponent_eq_univ]
      exact nontrivial_univ
    obtain ⟨y, hy, _, hy'⟩ := DoubleMidset.boundary_bumping hu hall hx'
    exact ⟨x, mem_connectedComponentIn hx', y, hy, fun e => hy' (e ▸ hx)⟩
  · rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
    exact disjoint_left.mpr fun _ ha hb =>
      hne ((connectedComponentIn_eq ha).trans (connectedComponentIn_eq hb).symm)

omit [ConnectedSpace X] [Nontrivial X] in
/-- Separate different components of a fibre already over some basic neighbourhood. -/
private theorem separate {Y : Type} [TopologicalSpace Y] [T3Space Y]
    {f : X → Y} (hf : Continuous f) {B : Set (Set Y)} (hb : IsTopologicalBasis B)
    {x y : X} (he : f x = f y) (hn : y ∉ connectedComponentIn (f ⁻¹' {f x}) x) :
    ∃ V ∈ B, f x ∈ V ∧
      Disjoint (connectedComponentIn (closure (f ⁻¹' V)) x)
        (connectedComponentIn (closure (f ⁻¹' V)) y) := by
  classical
  let F := f ⁻¹' {f x}
  have : CompactSpace F := isCompact_iff_compactSpace.mp (isClosed_singleton.preimage hf).isCompact
  let a : F := ⟨x, rfl⟩
  let b : F := ⟨y, he.symm⟩
  have hsep : b ∉ connectedComponent a := by
    intro h
    apply hn
    rw [connectedComponentIn_eq_image (show x ∈ F from rfl)]
    exact ⟨b, h, rfl⟩
  rw [connectedComponent_eq_iInter_isClopen] at hsep
  obtain ⟨⟨D, hd, ha⟩, hD⟩ := not_forall.mp (mt mem_iInter.mpr hsep)
  let j : F → X := Subtype.val
  obtain ⟨U, W, hu, hw, hU, hW, hdw⟩ := normal_separation
    (hd.isClosed.isCompact.image (show Continuous j from continuous_subtypeVal)).isClosed
    (hd.compl.isClosed.isCompact.image (show Continuous j from continuous_subtypeVal)).isClosed
    (disjoint_image_of_injective Subtype.val_injective disjoint_compl_right)
  have ox : f x ∈ (f '' (U ∪ W)ᶜ)ᶜ := by
    rintro ⟨z, hz, heq⟩
    let c : F := ⟨z, heq⟩
    by_cases hc : c ∈ D
    · exact hz (.inl (hU (mem_image_of_mem j hc)))
    · exact hz (.inr (hW ⟨c, hc, rfl⟩))
  obtain ⟨T, ht, htc, hsub⟩ := exists_mem_nhds_isClosed_subset
    (((hu.union hw).isClosed_compl.isCompact.image hf).isClosed.isOpen_compl.mem_nhds ox)
  obtain ⟨V, hv, hx, hvt⟩ := hb.mem_nhds_iff.mp ht
  have hs : closure (f ⁻¹' V) ⊆ U ∪ W := by
    refine (closure_minimal (preimage_mono hvt) (htc.preimage hf)).trans fun z hz => ?_
    exact not_not.mp fun h' => hsub hz (mem_image_of_mem f h')
  refine ⟨V, hv, hx, ?_⟩
  have hc := isPreconnected_connectedComponentIn (x := x) (F := closure (f ⁻¹' V))
  have hx' := mem_connectedComponentIn (subset_closure (show x ∈ f ⁻¹' V from hx))
  have hyv : y ∈ f ⁻¹' V := show f y ∈ V from he ▸ hx
  have hy' := mem_connectedComponentIn (subset_closure hyv)
  refine disjoint_left.mpr fun z hz hz' => ?_
  have eq := (connectedComponentIn_eq hz).trans (connectedComponentIn_eq hz').symm
  rcases hc.subset_or_subset hu hw hdw ((connectedComponentIn_subset _ _).trans hs) with h | h
  · rw [eq] at h
    exact disjoint_left.mp hdw (h hy') (hW (mem_image_of_mem j (show b ∈ Dᶜ from hD)))
  · exact disjoint_left.mp hdw (hU (mem_image_of_mem j ha)) (h hx')

/-- A light map to a second-countable metrizable space forces metrizability. -/
private theorem large_fibre (h : IsSuslinianContinuum X) (hm : ¬ MetrizableSpace X)
    {Y : Type} [TopologicalSpace Y] [MetrizableSpace Y] [SecondCountableTopology Y]
    {f : X → Y} (hf : Continuous f) :
    ∃ x y : X, y ∈ connectedComponentIn (f ⁻¹' {f x}) x ∧ x ≠ y := by
  classical
  obtain ⟨B, hB, _, hb⟩ := exists_countable_basis Y
  let A := ⋃ V ∈ B, pieces (f ⁻¹' V)
  have hc : A.Countable := hB.biUnion fun V hv =>
    countable_pieces h ((hb.isOpen hv).preimage hf)
  have hk (K : A) : IsClosed K.val := by
    obtain ⟨V, _, x, hx, he⟩ := mem_iUnion₂.mp K.property
    rw [← he]
    exact (compact_component isClosed_closure (subset_closure hx)).isClosed
  let P := {p : A × A // Disjoint p.1.val p.2.val}
  have : Countable A := hc.to_subtype
  choose g hg hg' _ using fun p : P => exists_continuous_zero_one_of_isClosed
    (hk p.val.1) (hk p.val.2) p.property
  let e (x : X) := (f x, fun p : P => g p x)
  have he : Continuous e := hf.prodMk (continuous_pi fun p => (g p).continuous)
  by_contra! hn
  apply hm
  refine (he.isClosedEmbedding ?_).isEmbedding.metrizableSpace
  intro x y heq
  by_contra hne
  have hxy : f x = f y := congrArg Prod.fst heq
  obtain ⟨V, hv, hx, hd⟩ := separate hf hb hxy fun hh => hne (hn _ _ hh)
  let K (z : X) := connectedComponentIn (closure (f ⁻¹' V)) z
  have hK {z : X} (hz : f z ∈ V) : K z ∈ A :=
    mem_iUnion₂.mpr ⟨V, hv, z, hz, rfl⟩
  have hy : f y ∈ V := hxy ▸ hx
  let p : P := ⟨(⟨K x, hK hx⟩, ⟨K y, hK hy⟩), hd⟩
  have hx' : g p x = 0 := hg p (mem_connectedComponentIn
    (subset_closure (show x ∈ f ⁻¹' V from hx)))
  have hy' : g p y = 1 := hg' p (mem_connectedComponentIn
    (subset_closure (show y ∈ f ⁻¹' V from hy)))
  exact zero_ne_one (hx'.symm.trans ((congrFun (congrArg Prod.snd heq) p).trans hy'))

private abbrev I := OrdinalCombinatorics.OmegaOne

private def flat (f : C(X, ℝ)) (K : Set X) : Prop :=
  ∀ x ∈ K, ∀ y ∈ K, f x = f y

/-- Choose a component of a fibre for the previous coordinates, then a new coordinate
nonconstant on it. -/
private theorem tree (h : IsSuslinianContinuum X) (hm : ¬ MetrizableSpace X) :
    ∃ K : I → Set X, (∀ i, IsCompact (K i) ∧ IsConnected (K i) ∧ (K i).Nontrivial) ∧
      ∀ i j, i < j → ¬ K i ⊆ K j ∧ ((K i ∩ K j).Nonempty → K j ⊆ K i) := by
  classical
  let A := Set X × C(X, ℝ)
  have step (i : I) (prev : ∀ j < i, A) :
      ∃ a : A, (IsCompact a.1 ∧ IsConnected a.1 ∧ a.1.Nontrivial) ∧ ¬ flat a.2 a.1 ∧
        (∀ j (hji : j < i), flat (prev j hji).2 a.1) ∧
        ∀ L : Set X, IsConnected L → (a.1 ∩ L).Nonempty →
          (∀ j (hji : j < i), flat (prev j hji).2 L) → L ⊆ a.1 := by
    let f (x : X) (j : Iio i) := (prev j.val j.property).2 x
    have hf : Continuous f := continuous_pi fun j => (prev j.val j.property).2.continuous
    obtain ⟨x, y, hy, hne⟩ := large_fibre h hm hf
    let F := f ⁻¹' {f x}
    let K := connectedComponentIn F x
    have hx := mem_connectedComponentIn (show x ∈ F from rfl)
    obtain ⟨g, hg, hg', _⟩ := exists_continuous_zero_one_of_isClosed
      isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hne)
    refine ⟨(K, g), ⟨compact_component (isClosed_singleton.preimage hf) rfl,
      isConnected_connectedComponentIn_iff.mpr rfl, x, hx, y, hy, hne⟩, ?_, ?_, ?_⟩
    · intro hflat
      have hx' : g x = 0 := hg (mem_singleton x)
      have hy' : g y = 1 := hg' (mem_singleton y)
      exact zero_ne_one (hx'.symm.trans ((hflat x hx y hy).trans hy'))
    · intro j hj z hz w hw
      have hz' : f z = f x := connectedComponentIn_subset _ _ hz
      have hw' : f w = f x := connectedComponentIn_subset _ _ hw
      exact congrFun (hz'.trans hw'.symm) ⟨j, hj⟩
    · rintro L hl ⟨z, hz, hzl⟩ hflat
      have he : f z = f x := connectedComponentIn_subset _ _ hz
      change L ⊆ connectedComponentIn F x
      rw [connectedComponentIn_eq (show z ∈ connectedComponentIn F x from hz)]
      refine hl.isPreconnected.subset_connectedComponentIn hzl fun w hw => ?_
      exact Eq.trans (funext fun j : Iio i => hflat _ j.property w hw z hzl) he
  choose next hn using step
  let a : I → A := wellFounded_lt.fix next
  let K (i : I) := (a i).1
  let f (i : I) := (a i).2
  have ha (i : I) : (IsCompact (K i) ∧ IsConnected (K i) ∧ (K i).Nontrivial) ∧
      ¬ flat (f i) (K i) ∧ (∀ j < i, flat (f j) (K i)) ∧
      ∀ L : Set X, IsConnected L → (K i ∩ L).Nonempty →
        (∀ j < i, flat (f j) L) → L ⊆ K i := by
    have e : a i = next i (fun j _ => a j) := wellFounded_lt.fix_eq _ i
    unfold K f
    rw [e]
    exact hn _ _
  refine ⟨K, fun i => (ha i).1, fun i j hij => ⟨?_, ?_⟩⟩
  · intro hs
    exact (ha i).2.1 fun x hx y hy => (ha j).2.2.1 i hij x (hs hx) y (hs hy)
  · exact fun hint => (ha i).2.2.2 _ (ha j).1.2.1 hint fun k hk =>
      (ha j).2.2.1 k (hk.trans hij)

omit [ConnectedSpace X] [Nontrivial X] [CompactSpace X] in
/-- The difference of nested distinct subcontinua contains a nondegenerate subcontinuum. -/
private theorem difference {K L : Set X} (hk : IsCompact K) (hc : IsConnected K)
    (hl : IsCompact L) (hl' : IsConnected L) (hs : L ⊆ K) (hne : ¬ K ⊆ L) :
    ∃ A : Set X, (IsCompact A ∧ IsConnected A ∧ A.Nontrivial) ∧ A ⊆ K \ L := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : ConnectedSpace K := isConnected_iff_connectedSpace.mp hc
  let j : K → X := Subtype.val
  have hj : Continuous j := continuous_subtypeVal
  obtain ⟨x, hx, hx'⟩ := not_subset.mp hne
  let p : K := ⟨x, hx⟩
  obtain ⟨V, ⟨hp, hv⟩, hsub⟩ := (hasBasis_opens_closure p).mem_iff.mp
    ((hl.isClosed.preimage hj).isOpen_compl.mem_nhds hx')
  obtain ⟨y, hy⟩ := hl'.nonempty
  have hv' : V ≠ univ := fun h =>
    hsub (subset_closure (show (⟨y, hs hy⟩ : K) ∈ V from h.symm ▸ mem_univ _)) hy
  obtain ⟨q, hq, _, hq'⟩ := DoubleMidset.boundary_bumping hv hv' (subset_closure hp)
  let C := connectedComponentIn (closure V) p
  have hc' : IsConnected C := isConnected_connectedComponentIn_iff.mpr (subset_closure hp)
  have hn : C.Nontrivial :=
    ⟨p, mem_connectedComponentIn (subset_closure hp), q, hq, fun e => hq' (e ▸ hp)⟩
  refine ⟨j '' C, ⟨(compact_component isClosed_closure (subset_closure hp)).image hj,
    hc'.image j hj.continuousOn, hn.image Subtype.val_injective⟩, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  exact ⟨z.property, hsub (connectedComponentIn_subset _ _ hz)⟩

omit [CompactSpace X] [T2Space X] [ConnectedSpace X] [Nontrivial X] in
private theorem countable_index {J : Type} (h : IsSuslinianContinuum X) (K : J → Set X)
    (hk : ∀ i, IsCompact (K i) ∧ IsConnected (K i) ∧ (K i).Nontrivial)
    (hd : Pairwise fun i j => Disjoint (K i) (K j)) : Countable J := by
  have hi : Injective K := by
    intro i j he
    by_contra hne
    obtain ⟨x, hx⟩ := (hk i).2.1.nonempty
    exact disjoint_left.mp (hd hne) hx (he ▸ hx)
  have hc : (range K).Countable := by
    apply h.2
    · rintro _ ⟨i, rfl⟩
      exact hk i
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
      exact hd (fun hh => hne (congrArg K hh))
  have : Countable (range K) := hc.to_subtype
  exact (rangeFactorization_injective.mpr hi).countable

/-- Under MA(ℵ₁) every Suslinian continuum is metrizable. -/
private theorem metrizable (ma : SetTheory.MartinsAxiomKappa ℵ₁) (h : IsSuslinianContinuum X) :
    MetrizableSpace X := by
  classical
  by_contra hm
  obtain ⟨K, hk, ht⟩ := tree h hm
  let P : Type := ULift.{0} I
  let _ : Preorder P := Preorder.lift (fun i : P => OrderDual.toDual (K i.down))
  have hccc : SetTheory.CCC P := by
    intro A ha
    refine countable_coe_iff.mp (countable_index h (fun i : A => K i.val.down)
      (fun i => hk i.val.down) ?_)
    intro i j hij
    apply disjoint_left.mpr
    intro x hx hy
    apply ha _ i.property _ j.property (fun he => hij (Subtype.ext he))
    rcases lt_trichotomy i.val.down j.val.down with hlt | he | hlt
    · exact ⟨j.val, (ht _ _ hlt).2 ⟨x, hx, hy⟩, le_rfl⟩
    · exact ⟨j.val, le_of_eq (ULift.ext he), le_rfl⟩
    · exact ⟨i.val, le_rfl, (ht _ _ hlt).2 ⟨x, hy, hx⟩⟩
  have hi : ¬ Countable I := by
    intro h'
    obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable
      (countable_univ_iff.mpr h')
    exact lt_irrefl b (hb (mem_univ b))
  have hu : ¬ (univ : Set P).Countable := by
    intro hc
    have : Countable P := countable_univ_iff.mp hc
    exact hi (show Injective (ULift.up : I → P) from ULift.up_injective).countable
  obtain ⟨B, _, hunc, hpair⟩ :=
    Solutions.AgySetTheoryWave4Katowice.hasPropertyK_of_maAlephOne ma P hccc univ hu
  have hu' : ¬ (ULift.down '' B : Set I).Countable :=
    fun hc => hunc (countable_of_injective_of_countable_image ULift.down_injective.injOn hc)
  obtain ⟨e, he, hmem⟩ := CompactHausdorff.exists_strictMono_of_uncountable_omegaOne hu'
  have hB (i : I) : (ULift.up (e i) : P) ∈ B := by
    obtain ⟨x, hx, heq⟩ := hmem i
    rw [← heq]
    exact hx
  have hanti : Antitone (K ∘ e) := by
    intro i j hij
    rcases hij.eq_or_lt with rfl | hlt
    · exact le_rfl
    obtain ⟨p, hp, hq⟩ := hpair _ (hB i) _ (hB j)
    obtain ⟨x, hx⟩ := (hk p.down).2.1.nonempty
    exact (ht _ _ (he hlt)).2 ⟨x, (show K p.down ⊆ K (e i) from hp) hx,
      (show K p.down ⊆ K (e j) from hq) hx⟩
  have step (i : I) := difference (hk (e i)).1 (hk (e i)).2.1
    (hk (e (Order.succ i))).1 (hk (e (Order.succ i))).2.1
    (hanti (Order.le_succ i)) (ht _ _ (he (Order.lt_succ i))).1
  choose A ha hs using step
  have hd (i j : I) (hlt : i < j) : Disjoint (A i) (A j) :=
    disjoint_left.mpr fun _ hx hy =>
      (hs i hx).2 (hanti (Order.succ_le_of_lt hlt) (hs j hy).1)
  exact hi (countable_index h A ha fun i j hij =>
    hij.lt_or_gt.elim (hd i j) (fun h' => (hd j i h').symm))

/-- TBE-OP-1648 under Martin's axiom at ℵ₁. -/
public theorem op1648 (ma : SetTheory.MartinsAxiomKappa ℵ₁) :
    NorthBaySeparableSuslinianContinuumHereditarilySeparable := by
  intro Y _ h _
  obtain ⟨hne, hc, hy, ht⟩ := h.1
  have := metrizable ma h
  have : SecondCountableTopology Y := by infer_instance
  exact ⟨fun _ => inferInstance⟩

/-- TBE-OP-2066 under Martin's axiom at ℵ₁, with the unit interval as the ordered arc. -/
public theorem op2066 (ma : SetTheory.MartinsAxiomKappa ℵ₁) :
    NorthBayLocallyConnectedSuslinianContinuumArcwiseConnected := by
  intro Y _ h _ x y hxy
  obtain ⟨hne, hc, hy, ht⟩ := h.1
  have := metrizable ma h
  have : InjectivelyPathConnectedSpace Y := Peano.injectivelyPathConnectedSpace
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  exact ⟨unitInterval, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, p, (p.continuous.isClosedEmbedding hp).isEmbedding,
    ⟨0, p.source⟩, ⟨1, p.target⟩⟩

end TopologyByExample.OpenProblems.Resolved.Suslinian
