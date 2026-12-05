import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_23
import Engelking.Ch2.S2_3.I2_3_36
import Engelking.Ch3.S3_1.I3_1_9
import Engelking.Ch3.S3_2.I3_2_4
import Engelking.Ch1.S1_5.I1_5_D_Tychonoff_examples
import Engelking.Ch1.S1_3.I1_3_9

open Set Topology

namespace Engelking

/-! ## The spaces `A(𝔪)` are compact Hausdorff

The point `none` is the accumulation point. An open set not containing it is arbitrary, and an
open set containing it has finite complement. Hence every open cover has a finite subcover:
finitely many members cover the complement of the member containing `none`. -/

/-- Auxiliary: a singleton not containing the accumulation point of `A(𝔪)` is open. -/
private theorem isOpen_singleton_aSpace_of_ne {m : Cardinal.{0}} {x : ASpace m} (hx : x ≠ none) :
    IsOpen ({x} : Set (ASpace m)) :=
  (isOpen_aSpace_iff m _).2 (Or.inl fun h => hx (mem_singleton_iff.1 h).symm)

/-- Auxiliary: `A(𝔪)` is Hausdorff. -/
private theorem aSpace_t2 (m : Cardinal.{0}) : T2Space (ASpace m) := by
  constructor
  intro x y hxy
  by_cases hx : x = none
  · subst hx
    have hy : y ≠ none := fun h => hxy h.symm
    refine ⟨{y}ᶜ, {y}, (isOpen_aSpace_iff m _).2 (Or.inr ?_), isOpen_singleton_aSpace_of_ne hy,
      fun h => hxy (mem_singleton_iff.1 h), mem_singleton y, disjoint_compl_left⟩
    rw [compl_compl]
    exact finite_singleton y
  · by_cases hy : y = none
    · subst hy
      refine ⟨{x}, {x}ᶜ, isOpen_singleton_aSpace_of_ne hx,
        (isOpen_aSpace_iff m _).2 (Or.inr ?_), mem_singleton x,
        fun h => hx (mem_singleton_iff.1 h).symm, disjoint_compl_right⟩
      rw [compl_compl]
      exact finite_singleton x
    · exact ⟨{x}, {y}, isOpen_singleton_aSpace_of_ne hx, isOpen_singleton_aSpace_of_ne hy,
        mem_singleton x, mem_singleton y, disjoint_singleton.2 hxy⟩

/-- Auxiliary: `A(𝔪)` is compact (every open cover has a finite subcover). -/
private theorem aSpace_compact (m : Cardinal.{0}) : CompactSpace (ASpace m) := by
  classical
  refine ⟨isCompact_iff_finite_subcover.2 ?_⟩
  intro ι U hU hcov
  obtain ⟨i0, hi0⟩ : ∃ i, (none : ASpace m) ∈ U i := mem_iUnion.1 (hcov (mem_univ _))
  have hF : (U i0)ᶜ.Finite := by
    rcases (isOpen_aSpace_iff m (U i0)).1 (hU i0) with h | h
    · exact absurd hi0 h
    · exact h
  obtain ⟨t, ht⟩ := hF.isCompact.elim_finite_subcover U hU (fun _ _ => hcov (mem_univ _))
  refine ⟨insert i0 t, fun x _ => ?_⟩
  by_cases hx : x ∈ U i0
  · exact mem_iUnion₂.2 ⟨i0, Finset.mem_insert_self i0 t, hx⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht hx)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- Engelking 3.2.7. The product `A(ℵ₀) × A(𝔠)` of the two spaces of Example 2.3.36 is a normal space. -/
theorem isNormalSpace_aSpace_aleph0_prod_aSpace_continuum :
    IsNormalSpace (ASpace Cardinal.aleph0.{0} × ASpace Cardinal.continuum.{0}) := by
  have := aSpace_t2 Cardinal.aleph0.{0}
  have := aSpace_compact Cardinal.aleph0.{0}
  have := aSpace_t2 Cardinal.continuum.{0}
  have := aSpace_compact Cardinal.continuum.{0}
  exact isNormalSpace_of_isCompactSpace (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩)

/-- Engelking 3.2.7. The Tychonoff cube `I^𝔠` is a normal space. -/
theorem isNormalSpace_tychonoffCube_continuum :
    IsNormalSpace (TychonoffCube Cardinal.continuum.{0}) :=
  isNormalSpace_of_isCompactSpace (isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩)

/-! ## The Niemytzki plane

Auxiliary facts about the Niemytzki topology: the basic neighbourhoods of a point of the upper
open half-plane are Euclidean discs, and those of a point of the line `b = 0` are tangent discs
together with the point itself. -/

/-- Auxiliary: a set is open once each of its points has a basic neighbourhood inside it. -/
private theorem priv_isOpen_of_nbhd {U : Set NiemytzkiPlane}
    (h : ∀ z ∈ U, ∃ V ∈ niemytzkiNbhd z, V ⊆ U) : IsOpen U := by
  refine niemytzkiNbhd_nbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff.2
    ⟨{V | V ∈ ⋃ x, niemytzkiNbhd x ∧ V ⊆ U}, fun V hV => hV.1, ?_⟩
  apply Set.Subset.antisymm
  · intro z hz
    obtain ⟨V, hVB, hVU⟩ := h z hz
    exact mem_sUnion.2 ⟨V, ⟨mem_iUnion.2 ⟨z, hVB⟩, hVU⟩,
      niemytzkiNbhd_nbhdSystemAxioms.mem z V hVB⟩
  · intro z hz
    obtain ⟨V, hV, hzV⟩ := hz
    exact hV.2 hzV

/-- Auxiliary: every point of an open set has a basic neighbourhood inside the set. -/
private theorem priv_nbhd_of_isOpen {U : Set NiemytzkiPlane} (hU : IsOpen U) {z : NiemytzkiPlane}
    (hz : z ∈ U) : ∃ V ∈ niemytzkiNbhd z, V ⊆ U := by
  obtain ⟨A, hA, hUA⟩ := niemytzkiNbhd_nbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff.1 hU
  have hz' : z ∈ ⋃₀ A := by rw [← hUA]; exact hz
  obtain ⟨V, hVA, hzV⟩ := mem_sUnion.1 hz'
  obtain ⟨x, hxV⟩ := mem_iUnion.1 (hA hVA)
  have hVU : V ⊆ U := by
    rw [hUA]
    exact subset_sUnion_of_mem hVA
  obtain ⟨W, hWx, hWV⟩ := niemytzkiNbhd_nbhdSystemAxioms.trans z x V hzV hxV
  exact ⟨W, hWx, hWV.trans hVU⟩

/-- Auxiliary: elementary estimate, a point of a disc of radius `s` has both coordinates
of absolute value `< s`. -/
private theorem priv_abs_lt {a b s : ℝ} (hs : 0 ≤ s) (h : a ^ 2 + b ^ 2 < s ^ 2) :
    |a| < s ∧ |b| < s :=
  ⟨abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg b]) hs,
    abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg a]) hs⟩

/-- Auxiliary: if an open subset `O` of `ℝ²` contains the first coordinate of a point `w` of the
upper half-plane, then a small Euclidean disc around `w` in the Niemytzki plane has all its
first coordinates in `O`. -/
private theorem priv_exists_centred_sub {O : Set (ℝ × ℝ)} (hO : IsOpen O) {w : NiemytzkiPlane}
    (hw : 0 < w.1.2) (hwO : w.1 ∈ O) :
    ∃ V ∈ niemytzkiNbhd w, ∀ v ∈ V, v.1 ∈ O := by
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hO w.1 hwO
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  have hn' : 1 / ((n + 1 : ℕ) : ℝ) < δ := by push_cast; exact hn
  refine ⟨centredDisc w (1 / ((n + 1 : ℕ) : ℝ)), Or.inr ⟨hw, n + 1, Nat.succ_pos n, rfl⟩,
    fun v hv => hball ?_⟩
  have hv' : (v.1.1 - w.1.1) ^ 2 + (v.1.2 - w.1.2) ^ 2 < (1 / ((n + 1 : ℕ) : ℝ)) ^ 2 := hv
  obtain ⟨h1, h2⟩ := priv_abs_lt (by positivity) hv'
  rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  exact max_lt (lt_trans h1 hn') (lt_trans h2 hn')

/-- Auxiliary: the first coordinate is continuous on the Niemytzki plane. -/
private theorem priv_continuous_coord1 : Continuous fun z : NiemytzkiPlane => z.1.1 :=
  tych_continuous_val_comp continuous_fst

/-- Auxiliary: the second coordinate is continuous on the Niemytzki plane. -/
private theorem priv_continuous_coord2 : Continuous fun z : NiemytzkiPlane => z.1.2 :=
  tych_continuous_val_comp continuous_snd

/-- Auxiliary: a Euclidean disc centred at a point of the Niemytzki plane is open. -/
private theorem priv_isOpen_centredDisc (x : NiemytzkiPlane) (r : ℝ) :
    IsOpen (centredDisc x r) := by
  unfold centredDisc
  exact isOpen_lt (((priv_continuous_coord1.sub continuous_const).pow 2).add
    ((priv_continuous_coord2.sub continuous_const).pow 2)) continuous_const

/-- Auxiliary: for a point `a` of the line `b = 0`, the set `tangentDisc a r ∪ {a}` is open. -/
private theorem priv_isOpen_tangent_union {a : NiemytzkiPlane} (ha : a.1.2 = 0) {i : ℕ}
    (hi : 0 < i) : IsOpen (tangentDisc a.1.1 (1 / (i : ℝ)) ∪ {a}) := by
  refine priv_isOpen_of_nbhd fun z hz => ?_
  rcases hz with hz | hz
  · have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
    have h' : (z.1.1 - a.1.1) ^ 2 + (z.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 := hz
    have hzpos : 0 < z.1.2 := by
      nlinarith [sq_nonneg (z.1.1 - a.1.1), sq_nonneg z.1.2]
    have hO : IsOpen {p : ℝ × ℝ |
        (p.1 - a.1.1) ^ 2 + (p.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2} :=
      isOpen_lt (by fun_prop) (by fun_prop)
    obtain ⟨V, hV, hVO⟩ := priv_exists_centred_sub hO hzpos h'
    exact ⟨V, hV, fun w hw => Or.inl (hVO w hw)⟩
  · rw [mem_singleton_iff] at hz
    subst hz
    exact ⟨_, Or.inl ⟨ha, i, hi, rfl⟩, subset_rfl⟩

/-- Auxiliary: the union of all basic neighbourhoods is a base of the Niemytzki plane. -/
private theorem priv_isBase_nbhds : IsBase (⋃ z : NiemytzkiPlane, niemytzkiNbhd z) := by
  refine ⟨fun U hU => ?_, fun V hV _ => ?_⟩
  · obtain ⟨z, hz⟩ := mem_iUnion.1 hU
    rcases hz with ⟨hz0, i, hi, rfl⟩ | ⟨_, i, hi, rfl⟩
    · exact priv_isOpen_tangent_union hz0 hi
    · exact priv_isOpen_centredDisc _ _
  · refine ⟨{W | W ∈ ⋃ z : NiemytzkiPlane, niemytzkiNbhd z ∧ W ⊆ V}, ?_, ?_⟩
    · intro W hW
      exact hW.1
    · apply Subset.antisymm
      · intro v hv
        obtain ⟨W, hWv, hWV⟩ := priv_nbhd_of_isOpen hV hv
        exact mem_sUnion.2 ⟨W, ⟨mem_iUnion.2 ⟨v, hWv⟩, hWV⟩,
          niemytzkiNbhd_nbhdSystemAxioms.mem v W hWv⟩
      · exact sUnion_subset fun W hW => hW.2

/-- Auxiliary: the cardinality of the Niemytzki plane is at most the continuum. -/
private theorem priv_card_niemytzki_le :
    Cardinal.mk NiemytzkiPlane ≤ Cardinal.continuum := by
  refine (Cardinal.mk_subtype_le _).trans ?_
  rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_id, Cardinal.continuum_mul_self]

/-- Auxiliary: the weight of the Niemytzki plane is at most the continuum. -/
private theorem priv_weight_le_continuum : weight NiemytzkiPlane ≤ Cardinal.continuum := by
  let g1 : NiemytzkiPlane × ℕ → Set NiemytzkiPlane :=
    fun p => tangentDisc p.1.1.1 (1 / (p.2 : ℝ)) ∪ {p.1}
  let g2 : NiemytzkiPlane × ℕ → Set NiemytzkiPlane :=
    fun p => centredDisc p.1 (1 / (p.2 : ℝ))
  have hsub : (⋃ z : NiemytzkiPlane, niemytzkiNbhd z) ⊆ range g1 ∪ range g2 := by
    intro W hW
    obtain ⟨z, hz⟩ := mem_iUnion.1 hW
    rcases hz with ⟨_, i, _, rfl⟩ | ⟨_, i, _, rfl⟩
    · exact Or.inl ⟨(z, i), rfl⟩
    · exact Or.inr ⟨(z, i), rfl⟩
  have hN : Cardinal.mk (NiemytzkiPlane × ℕ) ≤ Cardinal.continuum := by
    rw [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
    calc Cardinal.mk NiemytzkiPlane * Cardinal.aleph0
        ≤ Cardinal.continuum * Cardinal.continuum :=
          mul_le_mul' priv_card_niemytzki_le Cardinal.aleph0_le_continuum
      _ = Cardinal.continuum := Cardinal.continuum_mul_self
  calc weight NiemytzkiPlane ≤ Cardinal.mk ↥(⋃ z : NiemytzkiPlane, niemytzkiNbhd z) :=
        weight_le_mk priv_isBase_nbhds
    _ ≤ Cardinal.mk ↥(range g1 ∪ range g2) := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ Cardinal.mk ↥(range g1) + Cardinal.mk ↥(range g2) := Cardinal.mk_union_le _ _
    _ ≤ Cardinal.mk (NiemytzkiPlane × ℕ) + Cardinal.mk (NiemytzkiPlane × ℕ) :=
        add_le_add Cardinal.mk_range_le Cardinal.mk_range_le
    _ ≤ Cardinal.continuum + Cardinal.continuum := add_le_add hN hN
    _ = Cardinal.continuum := Cardinal.continuum_add_self

/-- Auxiliary: the weight of the Niemytzki plane is at least the continuum: the points of the
line `b = 0` are isolated in the line, so each one needs its own member of a base. -/
private theorem priv_continuum_le_weight_niemytzki :
    Cardinal.continuum ≤ weight NiemytzkiPlane := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := NiemytzkiPlane)
  let pt : ℝ → NiemytzkiPlane := fun r => ⟨(r, 0), le_refl 0⟩
  have hpt : ∀ r, IsOpen (tangentDisc (pt r).1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {pt r}) := fun r =>
    priv_isOpen_tangent_union (i := 1) rfl Nat.one_pos
  have hmem : ∀ r, pt r ∈ tangentDisc (pt r).1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {pt r} :=
    fun r => Or.inr (mem_singleton _)
  have hex : ∀ r, ∃ W ∈ B, pt r ∈ W ∧
      W ⊆ tangentDisc (pt r).1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {pt r} := by
    intro r
    obtain ⟨A, hAB, hA⟩ := hB.2 _ (hpt r) ⟨pt r, hmem r⟩
    have hp : pt r ∈ ⋃₀ A := by rw [← hA]; exact hmem r
    obtain ⟨W, hWA, hpW⟩ := mem_sUnion.1 hp
    exact ⟨W, hAB hWA, hpW, by rw [hA]; exact subset_sUnion_of_mem hWA⟩
  choose W hWB hpW hWU using hex
  have hinj : Function.Injective (fun r : ℝ => (⟨W r, hWB r⟩ : ↥B)) := by
    intro r s h
    have hWrs : W r = W s := congrArg Subtype.val h
    have hmemS : pt r ∈ tangentDisc (pt s).1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {pt s} := by
      have := hWU s
      rw [← hWrs] at this
      exact this (hpW r)
    rcases hmemS with h1 | h1
    · have h2 : ((pt r).1.1 - (pt s).1.1) ^ 2 + ((pt r).1.2 - 1 / ((1 : ℕ) : ℝ)) ^ 2
          < (1 / ((1 : ℕ) : ℝ)) ^ 2 := h1
      have hpr : (pt r).1.2 = 0 := rfl
      have hpr1 : (pt r).1.1 = r := rfl
      have hps : (pt s).1.1 = s := rfl
      rw [hpr, hpr1, hps] at h2
      norm_num at h2
      nlinarith [sq_nonneg (r - s)]
    · rw [mem_singleton_iff] at h1
      exact congrArg (fun p : NiemytzkiPlane => p.1.1) h1
  have hle : Cardinal.mk ℝ ≤ Cardinal.mk ↥B := Cardinal.mk_le_of_injective hinj
  rw [← hcard, ← Cardinal.mk_real]
  exact hle

/-- Auxiliary: the weight of the Niemytzki plane is exactly the continuum. -/
private theorem priv_weight_niemytzki : weight NiemytzkiPlane = Cardinal.continuum :=
  le_antisymm priv_weight_le_continuum priv_continuum_le_weight_niemytzki

/-- Auxiliary (Engelking 2.1.10 specialised to the Niemytzki plane): the Niemytzki plane has no
closed discrete subspace of cardinality the continuum. Its separability and normality are
used: every real function on such a subspace extends continuously (Tietze), and a countable
dense set determines the extensions, which gives too few possibilities. -/
private theorem priv_no_closed_discrete_niemytzki (hN : IsNormalSpace NiemytzkiPlane) :
    ¬ ∃ A : Set NiemytzkiPlane, IsClosed A ∧ DiscreteTopology A ∧
      Cardinal.mk A = Cardinal.continuum := by
  classical
  rintro ⟨A, hAc, hAd, hcard⟩
  have : NormalSpace NiemytzkiPlane := (isNormalSpace_iff.1 hN).2
  have : TopologicalSpace.SeparableSpace NiemytzkiPlane :=
    separable_iff.1 separable_niemytzkiPlane
  obtain ⟨C, hCc, hCd⟩ := TopologicalSpace.exists_countable_dense NiemytzkiPlane
  have hCle : Cardinal.mk C ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hCc.to_subtype
  -- Every real function on the closed discrete set `A` extends to a continuous function.
  have hext : ∀ f : A → ℝ, ∃ F : NiemytzkiPlane → ℝ, Continuous F ∧ ∀ a : A, F a = f a := by
    intro f
    obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hAc
      (⟨f, continuous_of_discreteTopology⟩ : C(A, ℝ))
    refine ⟨g, g.continuous, fun a => ?_⟩
    have := congrArg (fun h : C(A, ℝ) => h a) hg
    simpa using this
  choose E hEc hEA using hext
  -- Two continuous extensions agreeing on the dense set `C` coincide.
  have hinj : Function.Injective (fun f : A → ℝ => Set.domRestrict C (E f)) := by
    intro f g hfg
    have hEq : E f = E g :=
      Continuous.ext_on hCd (hEc f) (hEc g) fun x hx => congrFun hfg ⟨x, hx⟩
    funext a
    have h1 : E f a = f a := hEA f a
    have h2 : E g a = g a := hEA g a
    rw [← h1, ← h2, hEq]
  have hle : Cardinal.mk (A → ℝ) ≤ Cardinal.mk (C → ℝ) := Cardinal.mk_le_of_injective hinj
  have hC : Cardinal.mk (C → ℝ) ≤ Cardinal.continuum := by
    rw [Cardinal.mk_arrow C ℝ, Cardinal.mk_real, Cardinal.lift_continuum, Cardinal.lift_uzero]
    calc Cardinal.continuum ^ Cardinal.mk C
        ≤ Cardinal.continuum ^ Cardinal.aleph0 :=
          Cardinal.power_le_power_left Cardinal.continuum_ne_zero hCle
      _ = Cardinal.continuum := Cardinal.continuum_power_aleph0
  have hlow : (2 : Cardinal) ^ Cardinal.continuum ≤ Cardinal.mk (A → ℝ) := by
    rw [Cardinal.mk_arrow A ℝ, Cardinal.mk_real, Cardinal.lift_continuum, Cardinal.lift_uzero,
      hcard]
    exact Cardinal.power_le_power_right (by exact_mod_cast (Cardinal.nat_lt_continuum 2).le)
  exact lt_irrefl _ (lt_of_lt_of_le (Cardinal.cantor Cardinal.continuum)
    (hlow.trans (hle.trans hC)))

/-- Engelking 3.2.7. The Niemytzki plane is not a normal space. -/
theorem not_isNormalSpace_niemytzkiPlane :
    ¬ IsNormalSpace NiemytzkiPlane := by
  intro hN
  -- The line `b = 0` is a closed discrete subspace of cardinality `𝔠`.
  have hc : IsClosed {p : NiemytzkiPlane | p.1.2 = 0} :=
    isClosed_singleton.preimage priv_continuous_coord2
  have hd : DiscreteTopology ↥{p : NiemytzkiPlane | p.1.2 = 0} := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨a, ha⟩
    have ha' : a.1.2 = 0 := ha
    refine isOpen_induced_iff.2 ⟨tangentDisc a.1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {a},
      priv_isOpen_tangent_union (i := 1) ha' Nat.one_pos, ?_⟩
    ext ⟨x, hx⟩
    have hx' : x.1.2 = 0 := hx
    simp only [mem_preimage, mem_union, mem_singleton_iff, Subtype.mk.injEq]
    constructor
    · rintro (h1 | h1)
      · have h2 : (x.1.1 - a.1.1) ^ 2 + (x.1.2 - 1 / ((1 : ℕ) : ℝ)) ^ 2
            < (1 / ((1 : ℕ) : ℝ)) ^ 2 := h1
        rw [hx'] at h2
        norm_num at h2
        nlinarith [sq_nonneg (x.1.1 - a.1.1)]
      · exact h1
    · intro h1
      exact Or.inr h1
  have hcard : Cardinal.mk ↥{p : NiemytzkiPlane | p.1.2 = 0} = Cardinal.continuum := by
    let e : ℝ ≃ ↥{p : NiemytzkiPlane | p.1.2 = 0} :=
      { toFun := fun r => ⟨⟨(r, 0), le_refl 0⟩, rfl⟩
        invFun := fun x => x.1.1.1
        left_inv := fun _ => rfl
        right_inv := fun x => by
          obtain ⟨⟨⟨a, b⟩, hb⟩, hx⟩ := x
          have hx' : b = 0 := hx
          subst hx'
          rfl }
    rw [← Cardinal.mk_real]
    exact (Cardinal.mk_congr e).symm
  exact priv_no_closed_discrete_niemytzki hN ⟨_, hc, hd, hcard⟩

/-! ## Embedding the Niemytzki plane into the Tychonoff cube -/

/-- Engelking 3.2.7. The Tychonoff cube `I^𝔠` contains a subspace homeomorphic to the Niemytzki plane. -/
theorem exists_subset_tychonoffCube_homeomorphic_niemytzkiPlane :
    ∃ S : Set (TychonoffCube Cardinal.continuum.{0}), Nonempty (↥S ≃ₜ NiemytzkiPlane) := by
  have hw : IsTychonoffOfWeight Cardinal.continuum NiemytzkiPlane :=
    ⟨niemytzkiPlane_isTychonoff, priv_weight_niemytzki⟩
  obtain ⟨f, hf⟩ := isEmbeddableIn_tychonoffCube Cardinal.continuum
    Cardinal.aleph0_le_continuum NiemytzkiPlane hw
  exact ⟨Set.range f, ⟨hf.toHomeomorph.symm⟩⟩

/-- Engelking 3.2.7. Consequently, the Tychonoff cube `I^𝔠` is a normal space with a subspace
that is not normal. -/
theorem exists_not_isNormalSpace_subset_of_tychonoffCube :
    IsNormalSpace (TychonoffCube Cardinal.continuum.{0}) ∧
      ∃ S : Set (TychonoffCube Cardinal.continuum.{0}), ¬ IsNormalSpace ↥S := by
  refine ⟨isNormalSpace_tychonoffCube_continuum, ?_⟩
  obtain ⟨S, ⟨e⟩⟩ := exists_subset_tychonoffCube_homeomorphic_niemytzkiPlane
  refine ⟨S, fun hS => not_isNormalSpace_niemytzkiPlane ?_⟩
  have := isNormalSpace_iff_t4Space.1 hS
  exact isNormalSpace_iff_t4Space.2 e.t4Space

end Engelking
