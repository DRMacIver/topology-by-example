/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PFAConsequences
public import TopologyByExample.Theorems.Crossing.CompactLift
public import TopologyByExample.Theorems.Crossing.Criterion
public import TopologyByExample.Theorems.Crossing.HeightSelection
public import TopologyByExample.Theorems.Crossing.ResidualHeight
public import TopologyByExample.Theorems.Crossing.SuslinianFibres

/-!
# Local path connectedness from Suslinian fibres

A countable monotone refinement detects both the original projection and a height
separating two disjoint closed sets. Over each centre, only countably many heights
can still contain a nontrivial fibre. A compact choice of the other heights gives
a metrizable lift of the overlap. Countably many such lifts suffice for a crossing
if each subcontinuum of a fibre has a countable base. Martin's axiom supplies
just this last condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Crossing

variable {X : Type} [TopologicalSpace X]

/-- In each fibre separately, any family of pairwise disjoint nondegenerate
subcontinua is countable. This imposes no connectedness on the original fibres. -/
@[expose] def HasSuslinianFibres {Y : Type*} (p : X → Y) : Prop :=
  ∀ y, ∀ 𝒞 : Set (Set X), (∀ K ∈ 𝒞, K ⊆ p ⁻¹' {y} ∧ IsCompact K ∧
    IsConnected K ∧ K.Nontrivial) → 𝒞.PairwiseDisjoint id → 𝒞.Countable

/-- Refining a map preserves the fibre hypothesis. -/
theorem HasSuslinianFibres.refine {Y Z : Type*} {p : X → Y} {q : X → Z}
    (h : HasSuslinianFibres p) (href : ∀ a b, q a = q b → p a = p b) :
    HasSuslinianFibres q := by
  intro z 𝒞 h𝒞 hd
  rcases 𝒞.eq_empty_or_nonempty with he | ⟨K, hK⟩
  · rw [he]
    exact countable_empty
  obtain ⟨x, hx⟩ := (h𝒞 K hK).2.2.1.nonempty
  refine h (p x) 𝒞 (fun L hL ↦ ⟨?_, (h𝒞 _ hL).2⟩) hd
  intro a ha
  exact href a x (Eq.trans ((h𝒞 _ hL).1 ha) (Eq.symm ((h𝒞 _ hK).1 hx)))

variable [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X] [LocallyConnectedSpace X]

omit [T2Space X] in
/-- A countable monotone projection can determine a map to a second-countable
Hausdorff space, while saturating a prescribed open set. -/
theorem refine_map {Y : Type*} [TopologicalSpace Y] [T2Space Y] [SecondCountableTopology Y]
    {p : X → Y} (hp : Continuous p) {W : Set X} (hw : IsOpen W) :
    ∃ q : X → ℕ → ℝ, Continuous q ∧ (∀ z, IsPreconnected (q ⁻¹' {z})) ∧
      (∀ a b, q a = q b → p a = p b) ∧ (∀ a b, q a = q b → a ∈ W → b ∈ W) := by
  obtain ⟨B, cb, -, hb⟩ := exists_countable_basis Y
  obtain ⟨q, hq, hc, hsat⟩ := monotone_projection (insert W ((fun U ↦ p ⁻¹' U) '' B))
    ((cb.image _).insert _) (by
      rintro _ (rfl | ⟨U, hu, rfl⟩)
      · exact hw
      · exact (hb.isOpen hu).preimage hp)
  refine ⟨q, hq, hc, ?_, hsat _ (mem_insert _ _)⟩
  intro a b he
  by_contra hn
  obtain ⟨U, hu, ha, hsub⟩ := hb.exists_subset_of_mem_open
    (show p a ∈ ({p b}ᶜ : Set Y) from hn) isClosed_singleton.isOpen_compl
  exact hsub (hsat _ (mem_insert_of_mem _ (mem_image_of_mem _ hu)) a b he ha) rfl

/-- Open colouring and Suslinianity in the individual fibres supply compact
second-countable lifts of every nontrivial fibre, using countably many sets. -/
theorem compact_lifts_of_suslinian {Y : Type} [MetricSpace Y] [CompactSpace Y]
    (oca : SetTheory.OCA) {p : X → Y} (hp : Continuous p)
    (hc : ∀ y, IsPreconnected (p ⁻¹' {y})) (hs : HasSuslinianFibres p) :
    ∃ 𝒦 : Set (Set X), 𝒦.Countable ∧ (∀ K ∈ 𝒦, IsCompact K ∧ SecondCountableTopology K) ∧
      ∀ y, (p ⁻¹' {y}).Nontrivial → ∃ K ∈ 𝒦, (K ∩ p ⁻¹' {y}).Nonempty := by
  let : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  let : CountableSpread X := countableSpread_of_hereditarilyLindelof
  apply OpenColouring.countable_family_meeting_fibres oca hp.isClosedMap hc
  intro A B ha hb hd
  obtain ⟨g, ga, gb, hg⟩ := exists_continuous_zero_one_of_isClosed ha hb hd
  let h (x : X) : unitInterval := ⟨g x, hg x⟩
  have hh : Continuous h := g.continuous.subtype_mk _
  have hf := hp.prodMk hh
  obtain ⟨q, hq, cq, ref, -⟩ := refine_map hf isOpen_univ
  have hsub (x z : X) (he : q x = q z) : p x = p z ∧ h x = h z :=
    ⟨congrArg Prod.fst (ref _ _ he), congrArg Prod.snd (ref _ _ he)⟩
  let : MetricSpace (ℕ → ℝ) := metrizableSpaceMetric _
  have hgq := OpenColouring.isGδ_trivial_fibres oca hq.isClosedMap cq
  obtain ⟨D, hd', cd, avoid⟩ := exists_residual_height hp hh hq cq hsub hgq hs
  obtain ⟨K, hk, hit, dis⟩ := exists_avoiding_graph hd' cd
  let L := (fun x ↦ (p x, h x)) ⁻¹' K
  have hsc : SecondCountableTopology L := by
    refine (inducing_singletons hq hq.isClosedMap (S := L) ?_).secondCountableTopology
    intro x hx z he
    exact avoid x (disjoint_left.mp dis hx) he rfl
  refine ⟨L, ⟨(hk.isClosed.preimage hf).isCompact, hsc⟩, ?_⟩
  rintro y ⟨⟨a, has, hay⟩, b, hbs, hby⟩
  obtain ⟨r, hr⟩ := hit y
  have hval : (r : ℝ) ∈ Icc (g a) (g b) := by
    rw [ga has, gb hbs]
    exact r.property
  obtain ⟨x, hx, he⟩ := (hc y).intermediate_value (a := a) (b := b) hay hby
    g.continuous.continuousOn hval
  have h1 : p x = y := hx
  have h2 : h x = r := Subtype.ext he
  exact ⟨x, show (p x, h x) ∈ K by rwa [h1, h2], h1⟩

/-- Over a connected saturated open set, open colouring suffices for crossings
if the connected Suslinian fibres have countable bases. -/
theorem crossing_of_projection_of_secondCountable {Y : Type} [MetricSpace Y] [CompactSpace Y]
    (oca : SetTheory.OCA)
    {p : X → Y} (hp : Continuous p) (sp : Function.Surjective p)
    (hc : ∀ y, IsPreconnected (p ⁻¹' {y})) (hs : HasSuslinianFibres p)
    (hb : ∀ y, SecondCountableTopology ↥(p ⁻¹' {y}))
    {W : Set X} (hw : IsOpen W) (cw : IsConnected W)
    (sw : ∀ a b, p a = p b → a ∈ W → b ∈ W) {x z : X} (hx : x ∈ W) (hz : z ∈ W) :
    ∃ T : Set X, T ⊆ W ∧ x ∈ T ∧ z ∈ T ∧ IsConnected T ∧ SecondCountableTopology T := by
  have hq := (IsQuotientMap.of_surjective_continuous sp hp).isCoinducing
  have eq : p ⁻¹' (p '' W) = W := by
    refine subset_antisymm ?_ (subset_preimage_image _ _)
    rintro b ⟨a, ha, he⟩
    exact sw a b he ha
  have op : IsOpen (p '' W) := by rw [← hq.isOpen_preimage, eq]; exact hw
  let : LocallyConnectedSpace Y := hq.locallyConnectedSpace
  let : LocallyPathConnectedSpace Y :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  obtain ⟨γ, hγ⟩ := (op.isConnected_iff_isPathConnected.mp (cw.image p hp.continuousOn)).joinedIn
    _ (mem_image_of_mem _ hx) _ (mem_image_of_mem _ hz)
  have hL : p ⁻¹' range γ ⊆ W :=
    (preimage_mono (range_subset_iff.mpr hγ)).trans eq.subset
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let : LocallyConnectedSpace (range γ) :=
    (IsQuotientMap.of_surjective_continuous rangeFactorization_surjective
      γ.continuous.rangeFactorization).isCoinducing.locallyConnectedSpace
  have inside (y) (hy : y ∈ range γ) : p ⁻¹' {y} ⊆ W :=
    (preimage_mono (singleton_subset_iff.mpr hy)).trans hL
  obtain ⟨𝒦, ck, hk, hit⟩ := compact_lifts_of_suslinian oca hp hc hs
  have xs : x ∈ p ⁻¹' range γ := ⟨0, γ.source⟩
  have zs : z ∈ p ⁻¹' range γ := ⟨1, γ.target⟩
  have pair : ({x, z} : Set X) ⊆ p ⁻¹' range γ := insert_subset xs (singleton_subset_iff.mpr zs)
  obtain ⟨T, st, dt, ct, sc⟩ := compact_lift hp sp (isCompact_range γ.continuous)
    (isConnected_range γ.continuous) hL
    (fun y hy a ha b h ↦ ⟨p ⁻¹' {y}, inside y hy, ha, h, ⟨⟨a, ha⟩, hc y⟩, hb y⟩)
    ck hk (fun y _ ↦ hit y) (by simp) pair
  exact ⟨T, st, dt (by simp), dt (by simp), ct, sc⟩

/-- Over a connected open set saturated for a monotone metric projection with
Suslinian fibres, every pair lies in a connected second-countable subspace. -/
theorem crossing_of_projection {Y : Type} [MetricSpace Y] [CompactSpace Y]
    (oca : SetTheory.OCA) (ma : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1))
    {p : X → Y} (hp : Continuous p) (sp : Function.Surjective p)
    (hc : ∀ y, IsPreconnected (p ⁻¹' {y})) (hs : HasSuslinianFibres p)
    {W : Set X} (hw : IsOpen W) (cw : IsConnected W)
    (sw : ∀ a b, p a = p b → a ∈ W → b ∈ W) {x z : X} (hx : x ∈ W) (hz : z ∈ W) :
    ∃ T : Set X, T ⊆ W ∧ x ∈ T ∧ z ∈ T ∧ IsConnected T ∧ SecondCountableTopology T :=
  crossing_of_projection_of_secondCountable oca hp sp hc hs
    (fun y ↦ secondCountable_of_suslinian ma monotone_projection
      (isClosed_singleton.preimage hp) (hs y)) hw cw sw hx hz

/-- For an arbitrary metrizable target, only the subcontinua of individual
fibres need have countable bases. -/
theorem crossings_of_suslinian_subcontinua {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]
    (oca : SetTheory.OCA) {p : X → Y} (hp : Continuous p) (hs : HasSuslinianFibres p)
    (hb : ∀ y, ∀ K : Set X, K ⊆ p ⁻¹' {y} → IsCompact K → IsConnected K →
      SecondCountableTopology K) : HasCrossings X := by
  rintro W - hw cw A B - - ⟨x, hx⟩ ⟨z, hz⟩ sa sb
  let : CompactSpace (range p) := isCompact_iff_compactSpace.mp (isCompact_range hp)
  let : MetricSpace (range p) := metrizableSpaceMetric _
  obtain ⟨f, hf, cf, href, sat⟩ := refine_map hp.rangeFactorization hw
  let q := rangeFactorization f
  let : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range hf)
  let : MetricSpace (range f) := metrizableSpaceMetric _
  have hq : Continuous q := hf.rangeFactorization
  have cq : ∀ y, IsPreconnected (q ⁻¹' {y}) := by
    intro y
    have he : q ⁻¹' {y} = f ⁻¹' {y.val} := by ext; exact Subtype.ext_iff
    rw [he]
    exact cf _
  have ref (a b) (he : q a = q b) : p a = p b :=
    congrArg Subtype.val (href a b (congrArg Subtype.val he))
  have cb (y) : SecondCountableTopology ↥(q ⁻¹' {y}) := by
    obtain ⟨a, ha⟩ : ∃ a, q a = y := rangeFactorization_surjective y
    exact hb (p a) _ (fun b h ↦ ref b a (Eq.trans h ha.symm))
      (isClosed_singleton.preimage hq).isCompact ⟨⟨a, ha⟩, cq y⟩
  obtain ⟨T, st, xt, zt, ct, sc⟩ := crossing_of_projection_of_secondCountable oca hq
    rangeFactorization_surjective cq (hs.refine ref) cb hw cw
    (fun a b he ↦ sat a b (congrArg Subtype.val he)) (sa hx) (sb hz)
  exact ⟨T, st, ct, sc, ⟨x, xt, hx⟩, ⟨z, zt, hz⟩⟩

/-- Under open colouring, Suslinian fibres with second-countable subcontinua
give local path connectedness. -/
theorem locallyPathConnectedSpace_of_suslinian_subcontinua
    {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]
    (oca : SetTheory.OCA) {p : X → Y} (hp : Continuous p) (hs : HasSuslinianFibres p)
    (hb : ∀ y, ∀ K : Set X, K ⊆ p ⁻¹' {y} → IsCompact K → IsConnected K →
      SecondCountableTopology K) : LocallyPathConnectedSpace X :=
  (locallyPathConnectedSpace_iff_crossings oca).mpr
    (crossings_of_suslinian_subcontinua oca hp hs hb)

/-- A map into an arbitrary metrizable space whose individual fibres contain no
uncountable family of disjoint nondegenerate subcontinua gives crossings. -/
theorem crossings_of_suslinian_fibres {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]
    (oca : SetTheory.OCA) (ma : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1))
    {p : X → Y} (hp : Continuous p) (hs : HasSuslinianFibres p) : HasCrossings X := by
  apply crossings_of_suslinian_subcontinua oca hp hs
  intro y K hK hk _
  apply secondCountable_of_suslinian ma monotone_projection hk.isClosed
  intro 𝒞 h𝒞
  exact hs y 𝒞 fun L hL ↦ ⟨(h𝒞 L hL).1.trans hK, (h𝒞 L hL).2⟩

/-- Under open colouring and Martin's axiom at ℵ₁, a locally connected perfectly
normal compact Hausdorff space admitting a map to a metrizable space with Suslinian
fibres is locally path connected. -/
theorem locallyPathConnectedSpace_of_suslinian_fibres
    {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]
    (oca : SetTheory.OCA) (ma : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1))
    {p : X → Y} (hp : Continuous p) (hs : HasSuslinianFibres p) :
    LocallyPathConnectedSpace X :=
  (locallyPathConnectedSpace_iff_crossings oca).mpr (crossings_of_suslinian_fibres oca ma hp hs)

/-- The Suslinian-fibre theorem under the proper forcing axiom. -/
theorem locallyPathConnectedSpace_of_suslinian_fibres_of_pfa
    {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]
    (pfa : SetTheory.PFA) {p : X → Y} (hp : Continuous p) (hs : HasSuslinianFibres p) :
    LocallyPathConnectedSpace X :=
  locallyPathConnectedSpace_of_suslinian_fibres (SetTheory.oca_of_pfa pfa)
    (SetTheory.martinsAxiomKappa_alephOne_of_pfa pfa) hp hs

end TopologyByExample.Crossing
