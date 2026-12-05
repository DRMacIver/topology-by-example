import Engelking.Glossary.Ch4
import Engelking.Ch2.S2_1.I2_1_11
import Engelking.Ch2.S2_1.I2_1_15
import Engelking.Ch3.S3_1.I3_1_27
import Engelking.Ch3.S3_10.I3_10_16
import Engelking.Ch4.S4_1.I4_1_17
import Engelking.Ch4.S4_2.I4_2_1
import Engelking.Ch4.S4_2.I4_2_9
open Set Topology
namespace Engelking

/-! Engelking 4.4.11: an open map from a metrizable space onto a non-metrizable space whose fibres
are discrete of size `ℵ₁`. The example is built from `W₀`, the ordinals below `ω₁` (Example 3.1.27). -/

-- LOCAL DEF
/-- Engelking 4.4.11. The space `Y = W₀`, the subspace `ordinalW0` of the ordinal space `W`. -/
abbrev W0Space : Type 1 := ↥ordinalW0

-- LOCAL DEF
/-- Engelking 4.4.11. The summand `X_α = {x ∈ W₀ : x ≤ α}` of `X`, a subspace of `W₀`. -/
abbrev W0Summand (α : W0Space) : Type 1 := {x : W0Space // x ≤ α}

-- LOCAL DEF
/-- Engelking 4.4.11. The topological sum `X = ⊕_{α<ω₁} X_α`, indexed by the points
`α` of `W₀` (every ordinal below `ω₁` is such a point). Lean's `Sigma` type carries the sum topology. -/
abbrev W0SumSpace : Type 1 := Σ α : W0Space, W0Summand α

-- LOCAL DEF
/-- Engelking 4.4.11. The map `f = ∇ i_α : X → Y`, given by the inclusion of each summand. -/
def W0SumProj : W0SumSpace → W0Space := fun p => p.2.1

/-! ### Auxiliary facts about the ordinal space `W` (private to this file) -/

/-- The top point `ω₁` of `W`. -/
private noncomputable def w0Top : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

private theorem le_w0Top (z : OrdinalW) : z ≤ w0Top :=
  show z.1 ≤ Ordinal.omega 1 from Set.mem_Iic.1 z.2

private theorem zero_le_W (x : OrdinalW) : ordinalWZero ≤ x :=
  show (0 : Ordinal) ≤ x.1 from zero_le

private theorem ne_top_of_mem {z : OrdinalW} (hz : z ∈ ordinalW0) : z ≠ w0Top :=
  fun h => (show z.1 ≠ Ordinal.omega 1 from hz) (congrArg Subtype.val h)

private theorem mem_W0_of_lt {z : OrdinalW} (h : z < w0Top) : z ∈ ordinalW0 :=
  show z.1 ≠ Ordinal.omega 1 from fun e => ne_of_lt h (Subtype.ext e)

/-- Every segment `{y, x]` (possibly empty) is open in `W`. -/
private theorem isOpen_seg (y x : OrdinalW) : IsOpen {z : OrdinalW | y < z ∧ z ≤ x} := by
  by_cases h : y < x
  · exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨_, _, h, rfl⟩)
  · have hE : {z : OrdinalW | y < z ∧ z ≤ x} = ∅ := by
      ext z
      simp only [Set.mem_ofPred_eq, mem_empty_iff_false, iff_false]
      rintro ⟨h1, h2⟩
      exact h (lt_of_lt_of_le h1 h2)
    rw [hE]
    exact isOpen_empty

/-- The initial segment `{z : z ≤ x}` is open in `W`. -/
private theorem isOpen_le_W (x : OrdinalW) : IsOpen {z : OrdinalW | z ≤ x} := by
  have hE : {z : OrdinalW | z ≤ x} = {ordinalWZero} ∪ {z : OrdinalW | ordinalWZero < z ∧ z ≤ x} := by
    ext z
    constructor
    · intro hz
      by_cases h0 : z = ordinalWZero
      · exact Or.inl (Set.mem_singleton_iff.2 h0)
      · exact Or.inr ⟨lt_of_le_of_ne (zero_le_W z) (Ne.symm h0), hz⟩
    · rintro (h | h)
      · rw [Set.mem_singleton_iff.1 h]
        exact zero_le_W x
      · exact h.2
  rw [hE]
  exact isOpen_ordinalWZero.union (isOpen_seg _ _)

/-- The final segment `{z : x < z}` is open in `W`. -/
private theorem isOpen_gt_W (x : OrdinalW) : IsOpen {z : OrdinalW | x < z} := by
  have hE : {z : OrdinalW | x < z} = {z : OrdinalW | x < z ∧ z ≤ w0Top} := by
    ext z
    exact ⟨fun h => ⟨h, le_w0Top z⟩, fun h => h.1⟩
  rw [hE]
  exact isOpen_seg x w0Top

/-- A basic neighbourhood of `W` inside an open set (from the base 3.1.27). -/
private theorem exists_seg_base {a : OrdinalW} {V : Set OrdinalW} (hV : IsOpen V) (ha : a ∈ V) :
    ∃ B ∈ ordinalWBase, a ∈ B ∧ B ⊆ V :=
  (isBase_iff_isTopologicalBasis.1 ordinalWBase_isBase).mem_nhds_iff.1 (hV.mem_nhds ha)

/-- The projection of a summand `X_α` to `W`. -/
private theorem continuous_toW (α : W0Space) : Continuous (fun z : W0Summand α => z.1.1) :=
  continuous_subtype_val.comp continuous_subtype_val

private theorem isOpen_segS (α : W0Space) (y x : W0Summand α) :
    IsOpen {z : W0Summand α | y < z ∧ z ≤ x} :=
  (continuous_toW α).isOpen_preimage _ (isOpen_seg y.1.1 x.1.1)

private theorem isOpen_leS (α : W0Space) (x : W0Summand α) :
    IsOpen {z : W0Summand α | z ≤ x} :=
  (continuous_toW α).isOpen_preimage _ (isOpen_le_W x.1.1)

private theorem isOpen_gtS (α : W0Space) (x : W0Summand α) :
    IsOpen {z : W0Summand α | x < z} :=
  (continuous_toW α).isOpen_preimage _ (isOpen_gt_W x.1.1)

private theorem isClosed_segS (α : W0Space) (y x : W0Summand α) :
    IsClosed {z : W0Summand α | y < z ∧ z ≤ x} := by
  rw [← isOpen_compl_iff]
  have hE : {z : W0Summand α | y < z ∧ z ≤ x}ᶜ =
      {z : W0Summand α | z ≤ y} ∪ {z : W0Summand α | x < z} := by
    ext z
    constructor
    · intro h
      rcases le_or_gt z y with h1 | h1
      · exact Or.inl h1
      · exact Or.inr (not_le.1 fun h2 => h ⟨h1, h2⟩)
    · rintro (h | h) ⟨h1, h2⟩
      · exact absurd h1 (not_lt.2 h)
      · exact absurd h2 (not_le.2 h)
  rw [hE]
  exact (isOpen_leS α y).union (isOpen_gtS α x)

private theorem isClosed_leS (α : W0Space) (x : W0Summand α) :
    IsClosed {z : W0Summand α | z ≤ x} := by
  rw [← isOpen_compl_iff]
  have hE : {z : W0Summand α | z ≤ x}ᶜ = {z : W0Summand α | x < z} := by
    ext z
    simp
  rw [hE]
  exact isOpen_gtS α x

/-- The clopen base of the summand `X_α`: segments `(y, x]` and initial segments `[·, x]`,
with endpoints in `X_α`. -/
private def summandBase (α : W0Space) : Set (Set (W0Summand α)) :=
  (Set.range fun p : W0Summand α × W0Summand α => {z : W0Summand α | p.1 < z ∧ z ≤ p.2}) ∪
    Set.range fun x : W0Summand α => {z : W0Summand α | z ≤ x}

private theorem summandBase_clopen (α : W0Space) :
    ∀ v ∈ summandBase α, IsOpen v ∧ IsClosed v := by
  rintro v (⟨⟨y, x⟩, rfl⟩ | ⟨x, rfl⟩)
  · exact ⟨isOpen_segS α y x, isClosed_segS α y x⟩
  · exact ⟨isOpen_leS α x, isClosed_leS α x⟩

private theorem summand_nhds_base (α : W0Space) (a : W0Summand α) (u : Set (W0Summand α))
    (hu : IsOpen u) (ha : a ∈ u) : ∃ v ∈ summandBase α, a ∈ v ∧ v ⊆ u := by
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.1 hu
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 ht
  have haV : a.1.1 ∈ V := ha
  obtain ⟨B, hB, haB, hBV⟩ := exists_seg_base hV haV
  have hαlt : α.1 < w0Top := lt_of_le_of_ne (le_w0Top _) (ne_top_of_mem α.2)
  have ha_le : a.1.1 ≤ α.1 := a.2
  have hay : a.1.1 < w0Top := lt_of_le_of_lt ha_le hαlt
  rcases hB with ⟨y', x', -, rfl⟩ | hB0
  · have hy'top : y' < w0Top := lt_trans haB.1 hay
    let y0 : W0Summand α :=
      ⟨⟨y', mem_W0_of_lt hy'top⟩, le_of_lt (lt_of_lt_of_le haB.1 ha_le)⟩
    have hmin : min x' α.1 ≤ α.1 := min_le_right _ _
    let x0 : W0Summand α :=
      ⟨⟨min x' α.1, mem_W0_of_lt (lt_of_le_of_lt hmin hαlt)⟩, hmin⟩
    refine ⟨{z : W0Summand α | y0 < z ∧ z ≤ x0}, Or.inl ⟨(y0, x0), rfl⟩, ?_, ?_⟩
    · exact ⟨haB.1, le_min haB.2 ha_le⟩
    · intro z hz
      have h1 : y' < z.1.1 := hz.1
      have h2 : z.1.1 ≤ min x' α.1 := hz.2
      exact hBV ⟨h1, le_trans h2 (min_le_left _ _)⟩
  · have h1 : B = {ordinalWZero} := Set.mem_singleton_iff.1 hB0
    subst h1
    have h0 : a.1.1 = ordinalWZero := Set.mem_singleton_iff.1 haB
    let z0 : W0Summand α :=
      ⟨⟨ordinalWZero, mem_W0_of_lt (Ordinal.omega_pos 1)⟩, zero_le_W α.1⟩
    refine ⟨{z : W0Summand α | z ≤ z0}, Or.inr ⟨z0, rfl⟩, ?_, ?_⟩
    · exact le_of_eq h0
    · intro z hz
      have h2 : z.1.1 ≤ ordinalWZero := hz
      have e : z.1.1 = ordinalWZero := le_antisymm h2 (zero_le_W _)
      exact hBV (Set.mem_singleton_iff.2 e)

private theorem summandBase_isBasis (α : W0Space) :
    TopologicalSpace.IsTopologicalBasis (summandBase α) :=
  TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun v hv => (summandBase_clopen α v hv).1)
    (fun a u ha hu => summand_nhds_base α a u hu ha)

private theorem summand_regular (α : W0Space) : RegularSpace (W0Summand α) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs => ?_
  obtain ⟨v, hv, hxv, hvs⟩ := (summandBase_isBasis α).mem_nhds_iff.1 hs
  exact ⟨v, (summandBase_clopen α v hv).1.mem_nhds hxv, (summandBase_clopen α v hv).2, hvs⟩

/-- Every point of `W₀` below `α` lies below `ω₁`, and the set of such points is countable. -/
private theorem countable_le (α : W0Space) : {x : W0Space | x ≤ α}.Countable := by
  have hinj : Function.Injective (fun x : W0Space => x.1.1) :=
    fun x y h => Subtype.ext (Subtype.ext h)
  have hα : α.1.1 < Ordinal.omega 1 := lt_of_le_of_ne (Set.mem_Iic.1 α.1.2) α.2
  have hsucc : α.1.1 + 1 < Ordinal.omega 1 := (Cardinal.isSuccLimit_omega 1).add_one_lt hα
  refine ((Cardinal.countable_Iio_of_lt_omega_one hsucc).preimage hinj).mono ?_
  intro x hx
  have h : x.1.1 ≤ α.1.1 := hx
  exact lt_of_le_of_lt h (lt_add_one _)

private theorem countable_summand (α : W0Space) : Countable (W0Summand α) :=
  (countable_le α).to_subtype

private theorem summandBase_countable (α : W0Space) [Countable (W0Summand α)] :
    (summandBase α).Countable :=
  (Set.countable_range _).union (Set.countable_range _)

private theorem secondCountable_summand (α : W0Space) :
    Engelking.SecondCountable (W0Summand α) := by
  have := countable_summand α
  exact Engelking.secondCountable_iff.2
    ((summandBase_isBasis α).secondCountableTopology (summandBase_countable α))

private theorem isMetrizable_summand (α : W0Space) : Engelking.IsMetrizable (W0Summand α) := by
  have : T2Space OrdinalW := ordinalW_t2Space
  have := countable_summand α
  have : SecondCountableTopology (W0Summand α) :=
    Engelking.secondCountable_iff.1 (secondCountable_summand α)
  have : RegularSpace (W0Summand α) := summand_regular α
  exact Engelking.isMetrizable_iff_metrizableSpace.2 inferInstance

/-- The fibres of `f` are separated by the summands: two points of `X` with the same image
and the same summand index coincide. -/
private theorem sumProj_eq {p q : W0SumSpace} (hpq : W0SumProj p = W0SumProj q)
    (h : p.1 = q.1) : p = q :=
  Sigma.subtype_ext h hpq

/-- The cardinal of the ordinals of `W₀` is `ℵ₁`. -/
private theorem mk_W0Space : Cardinal.mk W0Space = Cardinal.aleph 1 := by
  let e : W0Space ≃ Set.Iio (Ordinal.omega 1) :=
    { toFun := fun x => ⟨x.1.1, Set.mem_Iio.2 (lt_of_le_of_ne (Set.mem_Iic.1 x.1.2) x.2)⟩
      invFun := fun β => ⟨⟨β.1, Set.mem_Iic.2 (le_of_lt (Set.mem_Iio.1 β.2))⟩,
        ne_of_lt (Set.mem_Iio.1 β.2)⟩
      left_inv := fun x => Subtype.ext (Subtype.ext rfl)
      right_inv := fun β => Subtype.ext rfl }
  rw [Cardinal.mk_congr e, Ordinal.cardinalMk_Iio, Ordinal.card_omega, Cardinal.lift_aleph,
    Ordinal.lift_one]

/-- The points of `W₀` that are `≥ y` form a set of cardinality `ℵ₁`. -/
private theorem mk_tail (y : W0Space) :
    Cardinal.mk {x : W0Space | y ≤ x} = Cardinal.aleph 1 := by
  have hy : y.1.1 < Ordinal.omega 1 := lt_of_le_of_ne (Set.mem_Iic.1 y.1.2) y.2
  have hinj : Function.Injective (fun x : W0Space => x.1.1) :=
    fun x x' h => Subtype.ext (Subtype.ext h)
  have hL : ({x : W0Space | x < y}).Countable :=
    (Cardinal.countable_Iio_of_lt_omega_one hy).preimage hinj
  have hU : ({x : W0Space | x < y} ∪ {x : W0Space | y ≤ x}) = univ := by
    ext x
    simp only [mem_union, Set.mem_ofPred_eq, mem_univ, iff_true]
    exact lt_or_ge x y
  have hD : Disjoint {x : W0Space | x < y} {x : W0Space | y ≤ x} := by
    rw [Set.disjoint_left]
    intro x hx hx'
    exact not_lt.2 (show y ≤ x from hx') (show x < y from hx)
  have hsum : Cardinal.mk W0Space =
      Cardinal.mk {x : W0Space | x < y} + Cardinal.mk {x : W0Space | y ≤ x} := by
    rw [← Cardinal.mk_univ, ← hU, Cardinal.mk_union_of_disjoint hD]
  have hLc : Cardinal.mk {x : W0Space | x < y} ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 hL.to_subtype
  apply le_antisymm
  · rw [← mk_W0Space]
    exact Cardinal.mk_set_le _
  · by_contra hcon
    have hcon' : Cardinal.mk {x : W0Space | y ≤ x} < Cardinal.aleph 1 := not_le.1 hcon
    have h1 : Cardinal.mk {x : W0Space | y ≤ x} ≤ Cardinal.aleph0 :=
      Cardinal.lt_aleph_one_iff.1 hcon'
    have h2 : Cardinal.mk W0Space ≤ Cardinal.aleph0 := by
      rw [hsum]
      exact Cardinal.add_le_aleph0.2 ⟨hLc, h1⟩
    rw [mk_W0Space] at h2
    exact absurd h2 (not_le.2 Cardinal.aleph0_lt_aleph_one)

/-! ### The statements of Engelking 4.4.11 -/

/-- Engelking 4.4.11: each summand `X_α = {x ∈ W₀ : x ≤ α}` is an open subset of `Y = W₀`. -/
theorem isOpen_w0Summand_set (α : W0Space) : IsOpen {x : W0Space | x ≤ α} := by
  have hE : {x : W0Space | x ≤ α} = Subtype.val ⁻¹' {z : OrdinalW | z ≤ α.1} := rfl
  rw [hE]
  exact continuous_subtype_val.isOpen_preimage _ (isOpen_le_W α.1)

/-- Engelking 4.4.11: each summand `X_α` is second-countable (in fact it is countable). -/
theorem secondCountable_w0Summand (α : W0Space) : Engelking.SecondCountable (W0Summand α) := by
  exact secondCountable_summand α

/-- Engelking 4.4.11: the map `f : X → Y` is surjective. -/
theorem surjective_w0SumProj : Function.Surjective W0SumProj := by
  intro y
  exact ⟨⟨y, ⟨y, le_refl y⟩⟩, rfl⟩

/-- Engelking 4.4.11: the map `f : X → Y` is an open mapping (continuous, and open on open sets). -/
theorem isOpenMapping_w0SumProj : Engelking.IsOpenMapping W0SumProj := by
  refine ⟨?_, fun U hU => ?_⟩
  · show Continuous (fun p : W0SumSpace => p.2.1)
    exact continuous_sigma_iff.2 fun α => continuous_subtype_val
  · have hEq : W0SumProj '' U =
        ⋃ α : W0Space, (fun z : W0Summand α => z.1) '' (Sigma.mk α ⁻¹' U) := by
      ext y
      simp only [mem_image, mem_iUnion]
      constructor
      · rintro ⟨p, hp, rfl⟩
        exact ⟨p.1, p.2, hp, rfl⟩
      · rintro ⟨α, z, hz, rfl⟩
        exact ⟨⟨α, z⟩, hz, rfl⟩
    rw [hEq]
    refine isOpen_iUnion fun α => ?_
    have hopen : IsOpen (Sigma.mk α ⁻¹' U : Set (W0Summand α)) :=
      (continuous_sigmaMk (i := α)).isOpen_preimage U hU
    exact (isOpen_w0Summand_set α).isOpenMap_subtype_val _ hopen

/-- Engelking 4.4.11: the sum `X` is metrizable. -/
theorem isMetrizable_w0SumSpace : Engelking.IsMetrizable W0SumSpace :=
  (Engelking.isMetrizable_sigma_iff (fun α : W0Space => W0Summand α)).2 isMetrizable_summand

/-- Engelking 4.4.11: `Y = W₀` is not metrizable. -/
theorem not_isMetrizable_w0Space : ¬ Engelking.IsMetrizable W0Space := by
  intro h
  exact not_isCompactSpace_ordinalW0
    ((Engelking.isCompactSpace_iff_isCountablyCompactSpace_iff_isSequentiallyCompactSpace_of_isMetrizable
      h).1.2 isCountablyCompactSpace_ordinalW0)

/-- Engelking 4.4.11: `Y = W₀` is countably compact. -/
theorem isCountablyCompactSpace_w0Space : Engelking.IsCountablyCompactSpace W0Space :=
  isCountablyCompactSpace_ordinalW0

/-- Engelking 4.4.11: `Y = W₀` is not compact. -/
theorem not_isCompactSpace_w0Space : ¬ Engelking.IsCompactSpace W0Space :=
  not_isCompactSpace_ordinalW0

/-- Engelking 4.4.11: every fibre `f⁻¹(y)` of `f` is a discrete subspace of `X`. Together with the
cardinality statement below, this says that each fibre is homeomorphic to the discrete space `D(ℵ₁)`
(any two discrete spaces of cardinality `ℵ₁` are homeomorphic). -/
theorem discreteTopology_w0SumProj_fibre (y : W0Space) :
    DiscreteTopology ↥(W0SumProj ⁻¹' {y}) := by
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨p, hp⟩
  have hp' : W0SumProj p = y := hp
  have hS : IsOpen (Sigma.fst ⁻¹' {p.1} : Set W0SumSpace) := isOpen_sigma_fst_preimage _
  have hE : ({⟨p, hp⟩} : Set ↥(W0SumProj ⁻¹' {y})) =
      Subtype.val ⁻¹' (Sigma.fst ⁻¹' {p.1}) := by
    ext ⟨q, hq⟩
    constructor
    · intro h
      have h' : (⟨q, hq⟩ : ↥(W0SumProj ⁻¹' {y})) = ⟨p, hp⟩ := h
      exact congrArg (fun z : ↥(W0SumProj ⁻¹' {y}) => z.1.1) h'
    · intro h
      have hq' : W0SumProj q = y := hq
      have hpq : W0SumProj q = W0SumProj p := hq'.trans hp'.symm
      exact Subtype.ext (sumProj_eq hpq h)
  rw [hE]
  exact hS.preimage continuous_subtype_val

/-- A point of the fibre over `y` lies in a summand `X_α` with `y ≤ α`. -/
private theorem le_of_mem_fibre {y : W0Space} (q : ↥(W0SumProj ⁻¹' {y})) : y ≤ q.1.1 := by
  have hq : W0SumProj q.1 = y := q.2
  exact le_trans (le_of_eq hq.symm) q.1.2.2

/-- Engelking 4.4.11: every fibre `f⁻¹(y)` of `f` has cardinality `ℵ₁`. -/
theorem mk_w0SumProj_fibre (y : W0Space) :
    Cardinal.mk ↥(W0SumProj ⁻¹' {y}) = Cardinal.aleph 1 := by
  have h1 : Cardinal.mk ↥(W0SumProj ⁻¹' {y}) ≤ Cardinal.mk {x : W0Space | y ≤ x} := by
    refine Cardinal.mk_le_of_injective (f := fun q : ↥(W0SumProj ⁻¹' {y}) =>
      (⟨q.1.1, le_of_mem_fibre q⟩ : ↥{x : W0Space | y ≤ x})) ?_
    · intro q q' h
      have hf : q.1.1 = q'.1.1 := congrArg Subtype.val h
      have hp : W0SumProj q.1 = W0SumProj q'.1 :=
        (show W0SumProj q.1 = y from q.2).trans (show W0SumProj q'.1 = y from q'.2).symm
      exact Subtype.ext (sumProj_eq hp hf)
  have h2 : Cardinal.mk {x : W0Space | y ≤ x} ≤ Cardinal.mk ↥(W0SumProj ⁻¹' {y}) := by
    refine Cardinal.mk_le_of_injective (f := fun α : ↥{x : W0Space | y ≤ x} =>
      (⟨⟨α.1, ⟨y, α.2⟩⟩, rfl⟩ : ↥(W0SumProj ⁻¹' {y}))) ?_
    intro α α' h
    apply Subtype.ext
    exact congrArg (fun q : ↥(W0SumProj ⁻¹' {y}) => q.1.1) h
  exact le_antisymm (h1.trans_eq (mk_tail y)) (by rw [← mk_tail y]; exact h2)

end Engelking
