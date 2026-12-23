/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.BladeFanTransfers
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.GDeltaTransfers
import TopologyByExample.Theorems.LeafBundle020
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.ProductFactors
import TopologyByExample.Theorems.SparseTwin044
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.UniformConeCovering

/-!
# The finite blade fan

In the refinement of a uniform cone by the ideal of finitely many blades, the neighbourhoods of a
point are the old ones with the rest of its own blade removed. So countable neighbourhood bases,
countable tightness and separability are inherited from the base. Over a second countable space
whose closed sets are `Gδ` sets, the fan has the same property and is countably metacompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

open UniformCone IdealRefinement

namespace BladeFan

/-! ### Neighbourhoods -/

section

variable {Y : Type*} [TopologicalSpace Y]

/-- The complement of the blade of a point, together with the point. -/
def offBlade (z : UniformCone Y) : Set (UniformCone Y) := {w | blade w = blade z → w = z}

omit [TopologicalSpace Y] in
/-- The relation of being equal or in different blades is symmetric. -/
theorem mem_offBlade_comm {w z : UniformCone Y} : w ∈ offBlade z ↔ z ∈ offBlade w :=
  ⟨fun h e ↦ (h e.symm).symm, fun h e ↦ (h e.symm).symm⟩

variable [T1Space Y]

/-- Neighbourhoods in the fan, in terms of the cone and the other blades. -/
theorem mem_nhds_finite {z : IdealRefinement (finiteBlades Y)}
    {W : Set (IdealRefinement (finiteBlades Y))} :
    W ∈ 𝓝 z ↔ ∃ U ∈ 𝓝 (toBase z), toBase ⁻¹' (U ∩ offBlade (toBase z)) ⊆ W := by
  constructor
  · intro h
    obtain ⟨U, hU, hzU, E, hE, hzE, h⟩ := IdealRefinement.mem_nhds_iff.1 h
    obtain ⟨ε, hε, F, hF, hEF⟩ := mem_finiteBlades.1 hE
    rcases hz : toBase z with _ | ⟨y, t⟩
    · refine ⟨U ∩ {w | height w < ε}, inter_mem (hU.mem_nhds (hz ▸ hzU)) (strip_mem_nhds hε),
        fun w hw ↦ h ⟨hw.1.1, fun hwE ↦ ?_⟩⟩
      exact (hEF hwE).1.not_gt hw.1.2
    · refine ⟨U ∩ of '' ((F \ {y})ᶜ ×ˢ univ), inter_mem (hU.mem_nhds (hz ▸ hzU))
        ((isOpen_image_of ((hF.sdiff.isClosed.isOpen_compl).prod isOpen_univ)).mem_nhds
          ⟨(y, t), ⟨fun h ↦ h.2 rfl, trivial⟩, rfl⟩), fun w hw ↦ h ⟨hw.1.1, fun hwE ↦ ?_⟩⟩
      obtain ⟨⟨⟨y', t'⟩, hy', he⟩, hw2⟩ := And.intro hw.1.2 hw.2
      obtain ⟨y'', hy'', he'⟩ := (hEF hwE).2
      rw [← he] at he'
      obtain rfl : y'' = y' := Option.some_injective _ he'
      have h1 : y'' = y := by_contra fun e ↦ hy'.1 ⟨hy'', e⟩
      have h2 : toBase w = some (y, t) := hw2 (he ▸ congrArg some h1)
      exact hzE (hz ▸ h2 ▸ hwE)
  · rintro ⟨U, hU, h⟩
    obtain ⟨O, hOU, hO, hzO⟩ := _root_.mem_nhds_iff.1 hU
    rcases hz : toBase z with _ | ⟨y, t⟩
    · refine mem_of_superset ((hO.preimage continuous_toBase).mem_nhds hzO) fun w hw ↦
        h ⟨hOU hw, fun e ↦ ?_⟩
      rw [hz] at e ⊢
      exact Option.map_eq_none_iff.1 e
    · have ht := t.property.1
      refine IdealRefinement.mem_nhds_iff.2 ⟨O ∩ {w | (t : ℝ) / 2 < height w},
        hO.inter (isOpen_lt continuous_const continuous_height), ⟨hzO, ?_⟩,
        bladeAbove y (t / 2) \ {toBase z}, mem_mono (bladeAbove_mem y (half_pos ht)) sdiff_subset,
        fun h ↦ h.2 rfl, fun w hw ↦ h ⟨hOU hw.1.1, fun e ↦ ?_⟩⟩
      · rw [mem_ofPred_eq, hz]
        exact half_lt_self ht
      · by_contra hne
        exact hw.2 ⟨⟨e.trans (hz ▸ rfl), hw.1.2.le⟩, hne⟩

/-- Closures in the fan, in terms of closures in the cone. -/
theorem mem_closure_finite {z : IdealRefinement (finiteBlades Y)}
    {A : Set (IdealRefinement (finiteBlades Y))} :
    z ∈ closure A ↔ toBase z ∈ closure (toBase '' A ∩ offBlade (toBase z)) := by
  rw [mem_closure_iff_nhds, mem_closure_iff_nhds]
  constructor
  · intro h U hU
    obtain ⟨w, hw, hwA⟩ := h _ (mem_nhds_finite.2 ⟨U, hU, subset_rfl⟩)
    exact ⟨toBase w, hw.1, ⟨w, hwA, rfl⟩, hw.2⟩
  · intro h W hW
    obtain ⟨U, hU, hUW⟩ := mem_nhds_finite.1 hW
    obtain ⟨_, hw, ⟨w, hwA, rfl⟩, hw'⟩ := h U hU
    exact ⟨w, hUW ⟨hw, hw'⟩, hwA⟩

/-- The refinement of a first countable cone is first countable. -/
theorem firstCountableTopology_finite [FirstCountableTopology (UniformCone Y)] :
    FirstCountableTopology (IdealRefinement (finiteBlades Y)) := by
  refine ⟨fun z ↦ ?_⟩
  obtain ⟨V, hV⟩ := (𝓝 (toBase z)).exists_antitone_basis
  refine HasCountableBasis.isCountablyGenerated (p := fun _ : ℕ ↦ True)
    (s := fun n ↦ toBase ⁻¹' (V n ∩ offBlade (toBase z))) ⟨⟨fun W ↦ ?_⟩, to_countable _⟩
  rw [mem_nhds_finite]
  constructor
  · rintro ⟨U, hU, h⟩
    obtain ⟨n, -, hn⟩ := hV.toHasBasis.mem_iff.1 hU
    exact ⟨n, trivial, (preimage_mono (inter_subset_inter_left _ hn)).trans h⟩
  · rintro ⟨n, -, h⟩
    exact ⟨V n, hV.toHasBasis.mem_of_mem trivial, h⟩

/-- The refinement of a countably tight cone is countably tight. -/
theorem countablyTightSpace_finite [CountablyTightSpace (UniformCone Y)] :
    CountablyTightSpace (IdealRefinement (finiteBlades Y)) := by
  refine ⟨fun A z hz ↦ ?_⟩
  obtain ⟨C, hC, hCc, hzC⟩ := CountablyTightSpace.out _ _ (mem_closure_finite.1 hz)
  refine ⟨toBase.symm '' C, ?_, hCc.image _, mem_closure_finite.2 (closure_mono ?_ hzC)⟩
  · rintro _ ⟨c, hc, rfl⟩
    obtain ⟨a, ha, rfl⟩ := (hC hc).1
    exact ha
  · exact fun c hc ↦ ⟨⟨_, ⟨c, hc, rfl⟩, rfl⟩, (hC hc).2⟩

/-- If the cone has a countable network of closed sets, then every closed set in the refinement
is a `Gδ` set. -/
theorem gDeltaSpace_of_network {N : ℕ → Set (UniformCone Y)} (hN : ∀ n, IsClosed (N n))
    (h : ∀ U, IsOpen U → ∀ z ∈ U, ∃ n, z ∈ N n ∧ N n ⊆ U) :
    GDeltaSpace (IdealRefinement (finiteBlades Y)) := by
  refine ⟨fun F hF ↦ ?_⟩
  let g : ℕ → UniformCone Y → Set (UniformCone Y) := fun n z ↦ {w | ∀ k ≤ n, z ∉ N k → w ∉ N k}
  have hg : ∀ n z, IsOpen (g n z) := fun n z ↦ by
    have : g n z = ⋂ k ∈ {k | k ≤ n ∧ z ∉ N k}, (N k)ᶜ := by
      ext w
      simp [g]
    rw [this]
    have hf : {k | k ≤ n ∧ z ∉ N k}.Finite := (finite_Iic n).subset fun k hk ↦ hk.1
    exact hf.isOpen_biInter fun k _ ↦ (hN k).isOpen_compl
  let G : ℕ → Set (IdealRefinement (finiteBlades Y)) := fun n ↦
    ⋃ z ∈ F, interior (toBase ⁻¹' (g n (toBase z) ∩ offBlade (toBase z)))
  have hFG : F = ⋂ n, G n := by
    refine subset_antisymm (fun z hz ↦ mem_iInter.2 fun n ↦ mem_biUnion hz ?_) fun w hw ↦ ?_
    · exact mem_interior_iff_mem_nhds.2 (mem_nhds_finite.2
        ⟨_, (hg n _).mem_nhds fun _ _ h ↦ h, subset_rfl⟩)
    · have h1 : ∀ n, ∃ z ∈ F, toBase w ∈ g n (toBase z) ∩ offBlade (toBase z) := fun n ↦ by
        obtain ⟨z, hz, hwz⟩ := mem_iUnion₂.1 (mem_iInter.1 hw n)
        exact ⟨z, hz, interior_subset (s := toBase ⁻¹' _) hwz⟩
      rw [← hF.closure_eq, mem_closure_finite, mem_closure_iff]
      intro U hU hwU
      obtain ⟨k, hwk, hk⟩ := h U hU _ hwU
      obtain ⟨z, hz, hz1, hz2⟩ := h1 k
      exact ⟨toBase z, hk (by_contra fun e ↦ hz1 k le_rfl e hwk), ⟨z, hz, rfl⟩,
        mem_offBlade_comm.1 hz2⟩
  rw [hFG]
  exact .iInter fun n ↦ (isOpen_biUnion fun _ _ ↦ isOpen_interior).isGδ

omit [T1Space Y] in
/-- The cone over a second countable `Gδ` space has a countable network of closed sets. -/
theorem exists_network [SecondCountableTopology Y] [GDeltaSpace Y] :
    ∃ N : ℕ → Set (UniformCone Y), (∀ n, IsClosed (N n)) ∧
      ∀ U, IsOpen U → ∀ z ∈ U, ∃ n, z ∈ N n ∧ N n ⊆ U := by
  have hF : ∀ B : Set Y, IsOpen B → ∃ S : ℕ → Set Y, (∀ n, IsClosed (S n)) ∧ ⋃ n, S n = B := by
    intro B hB
    obtain ⟨T, hT, he⟩ := isGδ_iff_eq_iInter_nat.1 (GDeltaSpace.out hB.isClosed_compl)
    exact ⟨fun n ↦ (T n)ᶜ, fun n ↦ (hT n).isClosed_compl, by rw [← compl_iInter, ← he, compl_compl]⟩
  choose! S hS hSB using hF
  have hc : Countable (countableBasis Y) := countable_countableBasis Y
  let M : Option ((countableBasis Y × ℕ) × ℚ × ℚ) → Set (UniformCone Y) := fun i ↦
    i.elim {apex} fun j ↦ of '' (S j.1.1 j.1.2 ×ˢ
      {t : ConeHeight | (j.2.1 : ℝ) ≤ t ∧ (t : ℝ) ≤ j.2.2 ∧ 0 < j.2.1})
  have hM : ∀ i, IsClosed (M i) := by
    rintro (_ | ⟨⟨B, n⟩, q, r⟩)
    · exact isClosed_singleton_apex
    · let K : Set (Y × ConeHeight) := {p | p.1 ∈ S B n ∧ (q : ℝ) ≤ p.2 ∧ (p.2 : ℝ) ≤ r}
      have hh : Continuous fun p : Y × ConeHeight ↦ (p.2 : ℝ) :=
        continuous_subtypeVal.comp continuous_snd
      have hK : IsClosed K := ((hS B (isOpen_of_mem_countableBasis B.property) n).preimage
        continuous_fst).inter ((isClosed_le continuous_const hh).inter
          (isClosed_le hh continuous_const))
      by_cases hq : 0 < q
      · convert isClosed_image_of hK (δ := q) (by exact_mod_cast hq) fun p hp ↦ hp.2.1 using 1
        change of '' (S B n ×ˢ {t : ConeHeight | (q : ℝ) ≤ t ∧ (t : ℝ) ≤ r ∧ 0 < q}) = of '' K
        congr 1
        ext p
        exact ⟨fun hp ↦ ⟨hp.1, hp.2.1, hp.2.2.1⟩, fun hp ↦ ⟨hp.1, hp.2.1, hp.2.2, hq⟩⟩
      · convert isClosed_empty
        exact image_eq_empty.2 (eq_empty_of_forall_notMem fun p hp ↦ hq hp.2.2.2)
  obtain ⟨e, he⟩ := exists_surjective_nat (Option ((countableBasis Y × ℕ) × ℚ × ℚ))
  refine ⟨M ∘ e, fun n ↦ hM _, fun U hU z hz ↦ ?_⟩
  suffices ∃ i, z ∈ M i ∧ M i ⊆ U by
    obtain ⟨i, hi⟩ := this
    obtain ⟨n, rfl⟩ := he i
    exact ⟨n, hi⟩
  rcases z with _ | ⟨y, t⟩
  · exact ⟨none, rfl, singleton_subset_iff.2 hz⟩
  obtain ⟨V, T, hV, hT, hyV, htT, hVT⟩ := isOpen_prod_iff.1 (hU.preimage continuous_of) y t hz
  obtain ⟨B, hB, hyB, hBV⟩ := (isBasis_countableBasis Y).mem_nhds_iff.1 (hV.mem_nhds hyV)
  have hB' := isOpen_of_mem_countableBasis hB
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hSB B hB' ▸ hyB)
  obtain ⟨T', hT', rfl⟩ := isOpen_induced_iff.1 hT
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.1 hT' _ htT
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (max_lt (show (t : ℝ) - ε < t by linarith) t.property.1)
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show (t : ℝ) < t + ε by linarith)
  refine ⟨some ((⟨B, hB⟩, n), q, r), ⟨(y, t), ⟨hn, hq2.le, hr1.le, ?_⟩, rfl⟩, ?_⟩
  · exact_mod_cast (le_max_right _ _).trans_lt hq1
  · rintro _ ⟨⟨x, s⟩, ⟨hx, hs1, hs2, -⟩, rfl⟩
    refine hVT ⟨hBV (hSB B hB' ▸ mem_iUnion.2 ⟨n, hx⟩), hb ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [(le_max_left _ _).trans_lt hq1]

omit [T1Space Y] in
/-- A closed subspace of the base gives a closed subspace of the refined cone. -/
theorem isClosedEmbedding_map {Z : Type*} [TopologicalSpace Z] {f : Z → Y}
    (hf : IsClosedEmbedding f) : IsClosedEmbedding fun z : IdealRefinement (finiteBlades Z) ↦
      (toBase.symm (Option.map (Prod.map f id) (toBase z)) : IdealRefinement (finiteBlades Y)) := by
  let g : UniformCone Z → UniformCone Y := Option.map (Prod.map f id)
  have hh : ∀ z, height (g z) = height z := by rintro (_ | _) <;> rfl
  have hb : ∀ z, blade (g z) = (blade z).map f := by rintro (_ | _) <;> rfl
  have hgi : Function.Injective g :=
    Option.map_injective (hf.injective.prodMap Function.injective_id)
  have hgc : Continuous g := by
    refine continuous_def.2 fun U hU ↦ (isOpen_iff _).2 ⟨?_, fun ha ↦ ?_⟩
    · exact ((isOpen_iff U).1 hU).1.preimage (hf.continuous.prodMap continuous_id)
    · obtain ⟨ε, hε, h⟩ := ((isOpen_iff U).1 hU).2 ha
      exact ⟨ε, hε, fun p hp ↦ h (f p.1, p.2) hp⟩
  have hgcl : IsClosedMap g := by
    intro S hS
    rw [← isOpen_compl_iff, UniformCone.isOpen_iff]
    constructor
    · have h1 := (hf.prodMap (IsClosedEmbedding.id (X := ConeHeight))).isClosedMap _
        (hS.preimage continuous_of)
      convert h1.isOpen_compl using 1
      ext p
      refine not_congr ⟨fun ⟨z, hz, hzp⟩ ↦ ?_, fun ⟨q, hq, hqp⟩ ↦ ⟨of q, hq, congrArg of hqp⟩⟩
      rcases z with _ | q
      · exact (of_ne_apex p hzp.symm).elim
      · exact ⟨q, hz, of_injective hzp⟩
    · intro ha
      obtain ⟨ε, hε, h⟩ := ((isOpen_iff _).1 hS.isOpen_compl).2 fun h ↦ ha ⟨_, h, rfl⟩
      refine ⟨ε, hε, fun p hp ⟨z, hz, hzp⟩ ↦ ?_⟩
      rcases z with _ | q
      · exact of_ne_apex p hzp.symm
      · refine h q ?_ hz
        have h1 : height (of q) = height (of p) := (hh (of q)).symm.trans (congrArg height hzp)
        exact (show height (of q) < ε from h1 ▸ hp)
  refine IdealRefinement.isClosedEmbedding_map
    (.of_continuous_injective_isClosedMap hgc hgi hgcl) (fun E hE ↦ ?_) fun E hE ↦ ?_
  · obtain ⟨ε, hε, F, hF, h⟩ := mem_finiteBlades.1 hE
    refine mem_finiteBlades.2 ⟨ε, hε, f ⁻¹' F, hF.preimage hf.injective.injOn, fun z hz ↦ ?_⟩
    obtain ⟨h1, y, hy, hyz⟩ := h hz
    rcases z with _ | ⟨x, t⟩
    · cases hyz
    · obtain rfl : y = f x := Option.some_injective _ hyz
      exact ⟨h1, x, hy, rfl⟩
  · obtain ⟨ε, hε, F, hF, h⟩ := mem_finiteBlades.1 hE
    refine mem_finiteBlades.2 ⟨ε, hε, f '' F, hF.image f, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨h1, x, hx, hxz⟩ := h hz
    exact ⟨(hh z).symm ▸ h1, f x, ⟨x, hx, rfl⟩, by rw [hb, ← hxz]; rfl⟩

end

/-! ### Blade fans over a space -/

section

variable {X : Type*} [TopologicalSpace X]

/-- The points of height one over a fixed point of the Cantor set form a closed copy of `X`. -/
theorem isClosedEmbedding_copy [T1Space X] : IsClosedEmbedding fun x : X ↦
    (toBase.symm (base (x, fun _ ↦ false)) : BladeFan X none) := by
  have h : IsClosedEmbedding fun x : X ↦
      (base (x, fun _ ↦ false) : UniformCone (X × (ℕ → Bool))) :=
    isClosedEmbedding_base.comp ⟨isEmbedding_prodMkLeft _, by
      convert (isClosed_singleton (x := fun _ : ℕ ↦ false)).preimage
        (continuous_snd (X := X)) using 1
      ext ⟨x, c⟩
      simp [eq_comm]⟩
  refine .of_continuous_injective_isClosedMap ?_ (toBase.symm.injective.comp h.injective)
    fun S hS ↦ ?_
  · refine continuous_iff_continuousAt.2 fun x W hW ↦ ?_
    obtain ⟨U, hU, hUW⟩ := mem_nhds_finite.1 hW
    refine mem_map.2 (mem_of_superset (h.continuous.continuousAt.preimage_mem_nhds hU)
      fun y hy ↦ ?_)
    have h1 : base (y, fun _ ↦ false) ∈ U ∩ offBlade (base (x, fun _ : ℕ ↦ false)) :=
      ⟨hy, fun e ↦ congrArg (base (X := X × (ℕ → Bool))) (Option.some_injective _ e)⟩
    exact hUW h1
  · convert (h.isClosedMap S hS).preimage (continuous_toBase (J := ideal X none)) using 1
    ext z
    exact ⟨fun ⟨x, hx, he⟩ ↦ ⟨x, hx, congrArg toBase he⟩, fun ⟨x, hx, he⟩ ↦
      ⟨x, hx, congrArg toBase.symm he⟩⟩

/-- The finite blade fan over `X` is first countable if and only if `X` is. -/
theorem firstCountableTopology_iff [T1Space X] :
    FirstCountableTopology (BladeFan X none) ↔ FirstCountableTopology X := by
  refine ⟨fun _ ↦ isClosedEmbedding_copy.isEmbedding.firstCountableTopology, fun _ ↦ ?_⟩
  have := UniformCone.firstCountableTopology_iff (X := X × (ℕ → Bool)) |>.2 inferInstance
  exact firstCountableTopology_finite

/-- The finite blade fan over `X` is countably tight if and only if `X` is. -/
theorem countablyTightSpace_iff [T1Space X] :
    CountablyTightSpace (BladeFan X none) ↔ CountablyTightSpace X := by
  refine ⟨fun _ ↦ SatV3.countablyTightSpace_of_isEmbedding isClosedEmbedding_copy.isEmbedding,
    fun _ ↦ ?_⟩
  have := ProductFactors.countablyTightSpace_prod (X := X) (Y := ℕ → Bool)
  have := ProductFactors.countablyTightSpace_uniformCone (X := X × (ℕ → Bool))
  exact countablyTightSpace_finite

/-- If the finite blade fan is countably metacompact, then so is `X`. -/
theorem countablyMetacompactSpace_of [T1Space X] [CountablyMetacompactSpace (BladeFan X none)] :
    CountablyMetacompactSpace X := isClosedEmbedding_copy.countablyMetacompactSpace

/-- Closed sets of the fan over a second countable `Gδ` space are `Gδ` sets. -/
theorem gDeltaSpace [T1Space X] [SecondCountableTopology X] [GDeltaSpace X] :
    GDeltaSpace (BladeFan X none) := by
  have : GDeltaSpace (ℕ → Bool) := ⟨fun _ h ↦ h.isGδ⟩
  have : GDeltaSpace (X × (ℕ → Bool)) :=
    GDeltaSpace.product_second.1 inferInstance inferInstance inferInstance
  obtain ⟨N, hN, h⟩ := exists_network (Y := X × (ℕ → Bool))
  exact gDeltaSpace_of_network hN h

/-- The fan over a second countable `Gδ` space is countably metacompact. -/
theorem countablyMetacompactSpace [T1Space X] [SecondCountableTopology X] [GDeltaSpace X] :
    CountablyMetacompactSpace (BladeFan X none) :=
  countablyMetacompactSpace_of_closed_gdelta gDeltaSpace.out

/-- A countable dense set that meets each blade in at most one point is still dense. -/
theorem separableSpace_finite {Y : Type*} [TopologicalSpace Y] [Nonempty Y]
    {ℓ : Y → ℕ} {D : Set Y} (hDc : D.Countable)
    (hD : ∀ V : Set Y, IsOpen V → V.Nonempty → ∀ n, {y ∈ V ∩ D | ℓ y = n}.Infinite) :
    SeparableSpace (IdealRefinement (finiteBlades Y)) := by
  have : Nonempty ConeHeight := ⟨⟨1, by norm_num, le_rfl⟩⟩
  obtain ⟨T, hTc, hT⟩ := exists_countable_dense ConeHeight
  obtain ⟨t, rfl⟩ := hTc.exists_eq_range hT.nonempty
  refine ⟨toBase.symm '' ((fun y ↦ of (y, t (ℓ y))) '' D), (hDc.image _).image _, ?_⟩
  refine dense_iff_inter_open.2 fun W hW ⟨z, hz⟩ ↦ ?_
  obtain ⟨U, hU, hzU, E, hE, h⟩ := isOpen_iff.1 hW z hz
  obtain ⟨_, _, F, hF, hEF⟩ := mem_finiteBlades.1 hE
  obtain ⟨y, s, hys⟩ : ∃ y s, of (y, s) ∈ U := by
    generalize toBase z = z' at hzU
    rcases z' with _ | ⟨y, s⟩
    · obtain ⟨ε, hε, h⟩ := ((UniformCone.isOpen_iff U).1 hU).2 hzU
      refine ⟨Classical.arbitrary Y, ⟨min (ε / 2) 1, lt_min (by linarith) one_pos,
        min_le_right _ _⟩, h _ ?_⟩
      exact (min_le_left _ _).trans_lt (by linarith)
    · exact ⟨y, s, hzU⟩
  obtain ⟨V, T, hV, hTo, hyV, hsT, hVT⟩ := isOpen_prod_iff.1 (hU.preimage continuous_of) y s hys
  obtain ⟨_, hn, n, rfl⟩ := hT.inter_open_nonempty T hTo ⟨s, hsT⟩
  obtain ⟨x, ⟨⟨hxV, hxD⟩, hxn⟩, hxF⟩ := ((hD V hV ⟨y, hyV⟩ n).sdiff hF).nonempty
  refine ⟨_, h ⟨hVT (show (x, t (ℓ x)) ∈ V ×ˢ T from ⟨hxV, hxn ▸ hn⟩), fun hE ↦ ?_⟩, _,
    ⟨x, hxD, rfl⟩, rfl⟩
  obtain ⟨x', hx', he⟩ := (hEF hE).2
  obtain rfl : x' = x := Option.some_injective _ he
  exact hxF hx'

/-- The finite blade fan over a separable space is separable. -/
theorem separableSpace_cantor {X : Type*} [TopologicalSpace X] [Nonempty X]
    [SeparableSpace X] : SeparableSpace (BladeFan X none) := by
  obtain ⟨A, hAc, hA⟩ := exists_countable_dense X
  have hl : ∀ n, ∃ D ⊆ LayeredFactor.level ⁻¹' {n}, D.Countable ∧ Dense (D : Set (ℕ → Bool)) := by
    intro n
    have hd : Dense (LayeredFactor.level ⁻¹' {n} : Set (ℕ → Bool)) :=
      dense_iff_inter_open.2 fun U hU hne ↦ ne_empty_iff_nonempty.1 fun h ↦
        LayeredFactor.uncountable_level U hU hne n (h ▸ countable_empty)
    exact hd.exists_countable_dense_subset
  choose D hD hDc hDd using hl
  refine separableSpace_finite (ℓ := lvl X) (D := A ×ˢ ⋃ n, D n) (hAc.prod (countable_iUnion hDc))
    fun V hV ⟨⟨x, c⟩, hxc⟩ n ↦ ?_
  obtain ⟨V1, V2, h1, h2, hx1, hc2, hV12⟩ := isOpen_prod_iff.1 hV x c hxc
  obtain ⟨a, ha, haA⟩ := hA.inter_open_nonempty V1 h1 ⟨x, hx1⟩
  have hinf : (V2 ∩ D n).Infinite := fun hf ↦ by
    obtain ⟨d, hd, hd'⟩ := (hDd n).inter_open_nonempty (V2 \ (V2 ∩ D n))
      (h2.sdiff hf.isClosed) (by
        refine sdiff_nonempty.2 fun hs ↦ ?_
        exact LayeredFactor.uncountable_level V2 h2 ⟨c, hc2⟩ 0
          ((hf.subset hs).countable.mono inter_subset_left))
    exact hd.2 ⟨hd.1, hd'⟩
  refine Infinite.mono ?_ (hinf.image
    (f := fun d ↦ (a, d)) fun _ _ _ _ h ↦ congrArg Prod.snd h)
  rintro _ ⟨d, ⟨hd2, hdD⟩, rfl⟩
  exact ⟨⟨hV12 ⟨ha, hd2⟩, haA, mem_iUnion.2 ⟨n, hdD⟩⟩, hD n hdD⟩

/-- The finite blade fan over `X` is separable if and only if `X` is. -/
theorem separableSpace_iff [Nonempty X] :
    SeparableSpace (BladeFan X none) ↔ SeparableSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ separableSpace_cantor⟩
  have : SeparableSpace (UniformCone (X × (ℕ → Bool))) :=
    (toBase.surjective.denseRange.separableSpace (continuous_toBase (J := ideal X none)))
  have := UniformCone.separableSpace_iff.1 this
  exact Prod.fst_surjective.denseRange.separableSpace (continuous_fst (X := X) (Y := ℕ → Bool))

/-- The closed copy of the fan over one point. -/
theorem isClosedEmbedding_point [T1Space X] (x : X) :
    ∃ e : BladeFan Unit none → BladeFan X none, IsClosedEmbedding e := by
  refine ⟨_, isClosedEmbedding_map (f := fun p : Unit × (ℕ → Bool) ↦ (x, p.2)) ?_⟩
  refine .of_continuous_injective_isClosedMap (by fun_prop)
    (fun p q h ↦ Prod.ext rfl (Prod.mk.inj h).2) fun S hS ↦ ?_
  convert (isClosed_singleton (x := x)).prod ((hS.preimage (Continuous.prodMk_right ()))) using 1
  ext ⟨y, c⟩
  constructor
  · rintro ⟨⟨⟨⟩, d⟩, hd, he⟩
    cases he
    exact ⟨rfl, hd⟩
  · rintro ⟨rfl, hc⟩
    exact ⟨((), c), hc, rfl⟩

/-- The finite blade fan is not metacompact. -/
theorem not_metacompactSpace [T1Space X] [Nonempty X] : ¬MetacompactSpace (BladeFan X none) := by
  intro _
  obtain ⟨e, he⟩ := isClosedEmbedding_point (Classical.arbitrary X)
  have := he.metacompactSpace
  have := separableSpace_cantor (X := Unit)
  exact not_lindelof (X := Unit) (k := none) lindelofSpace_of_separableSpace_of_metacompactSpace

/-- The finite blade fan has no σ-locally finite base. -/
theorem not_sigmaLocallyFiniteBase [T1Space X] [Nonempty X] :
    ¬SigmaLocallyFiniteBase (BladeFan X none) := by
  intro _
  obtain ⟨e, he⟩ := isClosedEmbedding_point (Classical.arbitrary X)
  have := sigmaLocallyFiniteBase_of_isInducing he.isInducing
  have := separableSpace_cantor (X := Unit)
  have := secondCountableTopology_of_sigmaLocallyFiniteBase_of_separableSpace
    (X := BladeFan Unit none)
  exact not_lindelof (X := Unit) (k := none) inferInstance

/-- The finite blade fan has a nontrivial convergent sequence. -/
theorem not_sequentiallyDiscreteSpace [T1Space X] [Nonempty X] :
    ¬SequentiallyDiscreteSpace (BladeFan X none) := by
  intro h
  let x := Classical.arbitrary X
  let c : ℕ → ℕ → Bool := fun n k ↦ decide (k = n)
  have hc : Tendsto c atTop (𝓝 fun _ ↦ false) := tendsto_pi_nhds.2 fun k ↦
    tendsto_const_nhds.congr' ((eventually_gt_atTop k).mono fun n hn ↦ by simp [c, hn.ne])
  have hne : ∀ n, c n ≠ fun _ ↦ false := fun n e ↦ by simpa [c] using congrFun e n
  have ht : Tendsto (fun n ↦ (toBase.symm (base (x, c n)) : BladeFan X none)) atTop
      (𝓝 (toBase.symm (base (x, fun _ ↦ false)))) := by
    intro W hW
    obtain ⟨U, hU, hUW⟩ := mem_nhds_finite.1 hW
    have hb : Continuous fun d : ℕ → Bool ↦ base (x, d) :=
      continuous_base.comp (Continuous.prodMk_right x)
    have h1 := (hb.continuousAt.tendsto.comp hc).eventually_mem hU
    refine h1.mono fun n hn ↦ ?_
    have h2 : base (x, c n) ∈ U ∩ offBlade (base (x, fun _ : ℕ ↦ false)) :=
      ⟨hn, fun e ↦ (hne n (congrArg Prod.snd (Option.some_injective _ e))).elim⟩
    exact hUW h2
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _ ht).exists
  exact hne n (congrArg Prod.snd (isEmbedding_base.injective (toBase.symm.injective hn)))

end

end BladeFan

end TopologyByExample
