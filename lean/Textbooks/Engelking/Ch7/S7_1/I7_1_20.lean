import Engelking.Glossary.Ch7
import Engelking.Ch3.S3_8.I3_8_1
import Engelking.Ch6.S6_2.I6_2_20
import Engelking.Ch7.S7_1.I7_1_1
import Engelking.Ch7.S7_1.I7_1_2
import Engelking.Ch7.S7_1.I7_1_7
import Engelking.Ch7.S7_1.I7_1_9
import Engelking.Ch7.S7_1.I7_1_11
import Engelking.Ch7.S7_1.I7_1_16
import Engelking.Ch7.S7_1.I7_1_18
import Engelking.Ch7.S7_1.I7_1_D_ind_base
import Engelking.Ch7.S7_1.I7_1_D_Ind0_strongly_zero_dim
import Engelking.Ch7.S7_1.I7_1_D_dim_zero
import Engelking.Ch7.S7_1.I7_1_D_ind_homeo
import Engelking.Ch7.S7_1.I7_1_D_large_Ind_homeo
import Engelking.Ch7.S7_1.I7_1_D_dim_homeo
open Set Topology
namespace Engelking

/-! ## Local constructions for Dowker's spaces `Y ⊂ Y*` (Example 6.2.20)

Everything in this block is specific to 6.2.20, so it is defined here and not in the glossary.
These definitions repeat, word for word, the definitions in `Engelking/Ch6/S6_2/I6_2_20.lean`
(`dowkerRel`, `dowkerClass`, `dowkerRat`, `IsDowkerSequence`, `dowkerS`, `dowkerY`, `dowkerYstar`).
That file is not imported: it imports `I6_2_18`, which declares `BaireSpaceOfWeight` a second time,
so importing it together with `Engelking.Glossary.Ch7` fails. -/

universe u

/-- A level of `levelValue` is never below `-1`. -/
private theorem i7120_neg_one_le_levelValue (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    have := Int.natCast_nonneg (Nat.find h)
    omega
  · exact le_top

/-- A nonempty normal space whose Brouwer-Čech dimension is not `≤ 0` has `Ind > 0`. -/
private theorem i7120_Ind_pos {X : Type u} [TopologicalSpace X] (hN : IsNormalSpace X)
    (hne : Nonempty X) (hns : ¬ IsStronglyZeroDimensional X) : 0 < Ind X := by
  by_contra hle
  rw [not_lt] at hle
  have hlow : ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := i7120_neg_one_le_levelValue _
  have hne0 : Ind X ≠ ((0 : ℤ) : WithTop ℤ) := fun h0 =>
    hns ((Ind_eq_zero_iff_isStronglyZeroDimensional hN).1 h0)
  have htop : Ind X ≠ ⊤ := fun h => by
    rw [h] at hle
    exact absurd hle (by simp)
  obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.1 htop
  rw [← hn] at hle hlow hne0
  have h1 : n ≤ 0 := by exact_mod_cast hle
  have h2 : -1 ≤ n := by exact_mod_cast hlow
  have h3 : n ≠ 0 := by
    rintro rfl
    exact hne0 rfl
  have h4 : n = -1 := by omega
  have hm : Ind X = ((-1 : ℤ) : WithTop ℤ) := by rw [← hn, h4]
  obtain ⟨x⟩ := hne
  exact ((Ind_eq_neg_one_iff X).1 hm).false x

/-- A nonempty Tychonoff space which is not strongly zero-dimensional has `dim > 0`. -/
private theorem i7120_dim_pos {X : Type u} [TopologicalSpace X] (hT : IsTychonoff X)
    (hne : Nonempty X) (hns : ¬ IsStronglyZeroDimensional X) : 0 < dim X := by
  by_contra hle
  rw [not_lt] at hle
  have hlow : ((-1 : ℤ) : WithTop ℤ) ≤ dim X := i7120_neg_one_le_levelValue _
  have hne0 : dim X ≠ ((0 : ℤ) : WithTop ℤ) := fun h0 =>
    hns ((dim_eq_zero_iff_isStronglyZeroDimensional hT).1 h0)
  have htop : dim X ≠ ⊤ := fun h => by
    rw [h] at hle
    exact absurd hle (by simp)
  obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.1 htop
  rw [← hn] at hle hlow hne0
  have h1 : n ≤ 0 := by exact_mod_cast hle
  have h2 : -1 ≤ n := by exact_mod_cast hlow
  have h3 : n ≠ 0 := by
    rintro rfl
    exact hne0 rfl
  have h4 : n = -1 := by omega
  have hm : dim X = ((-1 : ℤ) : WithTop ℤ) := by rw [← hn, h4]
  obtain ⟨x⟩ := hne
  exact ((dim_eq_neg_one_iff_isEmpty hT).1 hm).false x

/-- A normal space is Tychonoff. -/
private theorem i7120_isTychonoff_of_normal {X : Type u} [TopologicalSpace X]
    (hN : IsNormalSpace X) : IsTychonoff X := by
  have : T4Space X := isNormalSpace_iff_t4Space.1 hN
  exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- The Stone-Čech compactification of any space is Tychonoff. -/
private theorem i7120_isTychonoff_stoneCech (X : Type u) [TopologicalSpace X] :
    IsTychonoff (StoneCech X) :=
  isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 7.1.20 (construction). The set `T ⊂ βY` obtained by pulling back `Y*` along the
homeomorphism `βY ≃ βY*` of 6.2.20: it contains `Y` and is homeomorphic to `Y*`. -/
private theorem i7120_T_exists (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    ∃ T : Set (StoneCech ↥(dowkerY Q)),
      Set.range (stoneCechUnit : ↥(dowkerY Q) → StoneCech ↥(dowkerY Q)) ⊆ T ∧
      IsNormalSpace ↥T ∧ IsTychonoff ↥T ∧ Homeomorphic ↥T ↥(dowkerYstar Q) := by
  obtain ⟨h, hh⟩ := dowker_stoneCech_Ystar_eq_Y Q hQ
  have hYst : IsTychonoff ↥(dowkerYstar Q) :=
    i7120_isTychonoff_of_normal (dowker_Ystar_normal Q hQ)
  have : T35Space ↥(dowkerYstar Q) := (isTychonoff_iff_t35Space).1 hYst
  set S := Set.range (stoneCechUnit : ↥(dowkerYstar Q) → StoneCech ↥(dowkerYstar Q)) with hSdef
  have hHom : Homeomorphic ↥(h.symm '' S) ↥(dowkerYstar Q) :=
    homeomorphic_iff_nonempty.2 ⟨(h.symm.image S).symm.trans (isEmbedding_stoneCechUnit.toHomeomorph).symm⟩
  have hTN : IsNormalSpace ↥(h.symm '' S) := by
    obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hHom
    have : NormalSpace ↥(dowkerYstar Q) := (isNormalSpace_iff.1 (dowker_Ystar_normal Q hQ)).2
    exact isNormalSpace_iff.2 ⟨inferInstance, e.symm.normalSpace⟩
  have hT : Set.range (stoneCechUnit : ↥(dowkerY Q) → StoneCech ↥(dowkerY Q)) ⊆ h.symm '' S := by
    rintro _ ⟨y, rfl⟩
    refine ⟨stoneCechUnit (dowkerInclYstar Q y), ⟨dowkerInclYstar Q y, rfl⟩, ?_⟩
    rw [← hh y, Homeomorph.symm_apply_apply]
  exact ⟨h.symm '' S, hT, hTN, isTychonoff_subspace (i7120_isTychonoff_stoneCech _) _, hHom⟩

/-- Engelking 7.1.20. The space `Y` of Example 6.2.20 has small inductive dimension `0`
(it is regular and zero-dimensional; this is the known fact quoted at the start of the example). -/
theorem dowker_Y_ind_eq_zero (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    ind ↥(dowkerY Q) = 0 := by
  have hT4 : T4Space ↥(dowkerY Q) := isNormalSpace_iff_t4Space.1 (dowker_Y_normal Q hQ)
  have hreg : IsRegularSpace ↥(dowkerY Q) := isRegularSpace_iff_t3Space.2 inferInstance
  exact (ind_eq_zero_iff_isZeroDimensional hreg).2 (dowker_Y_zeroDimensional Q hQ)

/-- Engelking 7.1.20. The space `Y` of Example 6.2.20 has positive Brouwer-Čech dimension. -/
theorem dowker_Y_zero_lt_Ind (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    0 < Ind ↥(dowkerY Q) := by
  exact i7120_Ind_pos (dowker_Y_normal Q hQ) (dowker_Y_zeroDimensional Q hQ).1
    (dowker_Y_not_stronglyZeroDimensional Q hQ)

/-- Engelking 7.1.20. The space `Y` of Example 6.2.20 has positive Čech-Lebesgue dimension. -/
theorem dowker_Y_zero_lt_dim (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    0 < dim ↥(dowkerY Q) := by
  exact i7120_dim_pos (i7120_isTychonoff_of_normal (dowker_Y_normal Q hQ))
    (dowker_Y_zeroDimensional Q hQ).1 (dowker_Y_not_stronglyZeroDimensional Q hQ)

/-- Engelking 7.1.20. The Brouwer-Čech dimensions of `Y` and `Y*` coincide
(consequence of Corollary 7.1.16 in the book). -/
theorem dowker_Ind_Y_eq_Ind_Ystar (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    Ind ↥(dowkerY Q) = Ind ↥(dowkerYstar Q) := by
  obtain ⟨T, hT, hTN, _, hHom⟩ := i7120_T_exists Q hQ
  exact (Ind_eq_Ind_of_normal_stoneCech_subspace (dowker_Y_normal Q hQ) T hTN hT).trans
    (Ind_eq_of_homeomorphic hHom)

/-- Engelking 7.1.20. The Čech-Lebesgue dimensions of `Y` and `Y*` coincide
(consequence of Corollary 7.1.18 in the book). -/
theorem dowker_dim_Y_eq_dim_Ystar (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    dim ↥(dowkerY Q) = dim ↥(dowkerYstar Q) := by
  obtain ⟨T, hT, _, hTT, hHom⟩ := i7120_T_exists Q hQ
  exact (dim_eq_dim_subspace_stoneCech (i7120_isTychonoff_of_normal (dowker_Y_normal Q hQ)) T hT).trans
    (dim_eq_of_homeomorphic hTT (i7120_isTychonoff_of_normal (dowker_Ystar_normal Q hQ)) hHom)

/-! ## Helpers for `Ind Y* ≤ 1` and `dim Y* ≤ 1` -/

/-- The point `ω₁` of `W`. -/
private noncomputable def i7120_top : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

/-- Every point of an open set of `W` is `0` or has a segment `{y, γ]` inside the set
(same argument as in 6.2.20, where this helper is private). -/
private theorem i7120_W_base_aux (O : Set OrdinalW) (hO : IsOpen O) :
    ∀ γ ∈ O, γ = ordinalWZero ∨ ∃ y : OrdinalW, y < γ ∧ {z : OrdinalW | y < z ∧ z ≤ γ} ⊆ O := by
  have hG : TopologicalSpace.GenerateOpen ordinalWBase O := hO
  clear hO
  induction hG with
  | basic s hs =>
    intro γ hγ
    simp only [ordinalWBase, Set.mem_union, Set.mem_singleton_iff] at hs
    rcases hs with ⟨y, x, _, rfl⟩ | rfl
    · obtain ⟨hyγ, hγx⟩ := hγ
      refine Or.inr ⟨y, hyγ, ?_⟩
      rintro z ⟨hz1, hz2⟩
      exact ⟨hz1, le_trans hz2 hγx⟩
    · rw [Set.mem_singleton_iff] at hγ
      exact Or.inl hγ
  | univ =>
    intro γ _
    by_cases h : γ = ordinalWZero
    · exact Or.inl h
    · have hpos0 : ordinalWZero ≤ γ := (zero_le : (0 : Ordinal.{0}) ≤ γ.1)
      exact Or.inr ⟨ordinalWZero,
        lt_of_le_of_ne hpos0 (fun h' => h (Subtype.ext (congrArg Subtype.val h').symm)),
        Set.subset_univ _⟩
  | inter s t _ _ ih1 ih2 =>
    intro γ hγ
    rcases ih1 γ hγ.1 with h1 | ⟨y1, hy1, hs1⟩
    · exact Or.inl h1
    rcases ih2 γ hγ.2 with h2 | ⟨y2, hy2, hs2⟩
    · exact Or.inl h2
    refine Or.inr ⟨max y1 y2, max_lt hy1 hy2, ?_⟩
    rintro z ⟨hz1, hz2⟩
    exact ⟨hs1 ⟨lt_of_le_of_lt (le_max_left _ _) hz1, hz2⟩,
      hs2 ⟨lt_of_le_of_lt (le_max_right _ _) hz1, hz2⟩⟩
  | sUnion S _ ih =>
    intro γ hγ
    obtain ⟨s, hsS, hγs⟩ := hγ
    rcases ih s hsS γ hγs with h | ⟨y, hy, hsub⟩
    · exact Or.inl h
    · exact Or.inr ⟨y, hy, hsub.trans (Set.subset_sUnion_of_mem hsS)⟩

/-- A neighbourhood of `ω₁` in `W` contains a tail `{w : β < w}` with `β < ω₁`. -/
private theorem i7120_top_nbhd (O : Set OrdinalW) (hO : IsOpen O) (h : i7120_top ∈ O) :
    ∃ β < Ordinal.omega 1, ∀ w : OrdinalW, β < w.1 → w ∈ O := by
  rcases i7120_W_base_aux O hO _ h with h0 | ⟨y, hy, hsub⟩
  · exact absurd (congrArg Subtype.val h0) (Ordinal.omega_pos 1).ne'
  · exact ⟨y.1, hy, fun w hw => hsub ⟨hw, Set.mem_Iic.1 w.2⟩⟩

/-- For `β < ω₁`, the tail `{w : β < w}` is clopen in `W`. -/
private theorem i7120_gt_clopen (β : Ordinal.{0}) (hβ : β < Ordinal.omega 1) :
    IsClopen {w : OrdinalW | β < w.1} := by
  have h := (dowker_Xalpha_clopen β hβ).compl
  convert h using 1
  ext w
  simp only [Set.mem_ofPred_eq, Set.mem_compl_iff, not_le]

/-- Tube around a single point `(ω₁, t)` of an open set of `W × I`. -/
private theorem i7120_tube_pt (O : Set (OrdinalW × unitInterval)) (hO : IsOpen O)
    (t : unitInterval) (ht : (i7120_top, t) ∈ O) :
    ∃ β < Ordinal.omega 1, ∃ ε > 0, ∀ p : OrdinalW × unitInterval,
      β < p.1.1 → dist p.2 t < ε → p ∈ O := by
  obtain ⟨u, v, hu, hv, hau, hbv, huv⟩ := isOpen_prod_iff.1 hO _ _ ht
  obtain ⟨β, hβ, hβu⟩ := i7120_top_nbhd u hu hau
  obtain ⟨ε, hε, hεv⟩ := Metric.isOpen_iff.1 hv t hbv
  exact ⟨β, hβ, ε, hε, fun p h1 h2 => huv ⟨hβu _ h1, hεv (Metric.mem_ball.2 h2)⟩⟩

/-- Tube lemma over a compact set `K ⊆ I`: if `{ω₁} × K ⊆ O`, then a whole tail `{w > β} × K` lies in `O`. -/
private theorem i7120_tube (O : Set (OrdinalW × unitInterval)) (hO : IsOpen O)
    (K : Set unitInterval) (hK : IsCompact K) (hKO : ∀ t ∈ K, (i7120_top, t) ∈ O) :
    ∃ β < Ordinal.omega 1, ∀ p : OrdinalW × unitInterval, β < p.1.1 → p.2 ∈ K → p ∈ O := by
  refine hK.induction_on (p := fun s => ∃ β < Ordinal.omega 1,
    ∀ p : OrdinalW × unitInterval, β < p.1.1 → p.2 ∈ s → p ∈ O) ?_ ?_ ?_ ?_
  · exact ⟨0, Ordinal.omega_pos 1, fun p _ h => by simp at h⟩
  · rintro s t hst ⟨β, hβ, h⟩
    exact ⟨β, hβ, fun p h1 h2 => h p h1 (hst h2)⟩
  · rintro s t ⟨β, hβ, h⟩ ⟨γ, hγ, h'⟩
    refine ⟨max β γ, max_lt hβ hγ, fun p h1 h2 => ?_⟩
    rcases h2 with h2 | h2
    · exact h p (lt_of_le_of_lt (le_max_left _ _) h1) h2
    · exact h' p (lt_of_le_of_lt (le_max_right _ _) h1) h2
  · intro t ht
    obtain ⟨β, hβ, ε, hε, h⟩ := i7120_tube_pt O hO t (hKO t ht)
    exact ⟨Metric.ball t ε, mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds t hε),
      β, hβ, fun p h1 h2 => h p h1 (Metric.mem_ball.1 h2)⟩

/-- Between a compact `K` and an open `L ⊇ K` in `I` there is an open `G` (a finite union of
intervals) with `K ⊆ G`, `cl G ⊆ L` and finite boundary. -/
private theorem i7120_finite_frontier (K L : Set unitInterval) (hK : IsCompact K) (hL : IsOpen L)
    (hKL : K ⊆ L) :
    ∃ G : Set unitInterval, IsOpen G ∧ K ⊆ G ∧ closure G ⊆ L ∧ (frontier G).Finite := by
  refine hK.induction_on (p := fun s => ∃ G : Set unitInterval,
    IsOpen G ∧ s ⊆ G ∧ closure G ⊆ L ∧ (frontier G).Finite) ?_ ?_ ?_ ?_
  · exact ⟨∅, isOpen_empty, subset_rfl, by simp, by simp⟩
  · rintro s t hst ⟨G, h1, h2, h3, h4⟩
    exact ⟨G, h1, hst.trans h2, h3, h4⟩
  · rintro s t ⟨G, h1, h2, h3, h4⟩ ⟨G', h1', h2', h3', h4'⟩
    refine ⟨G ∪ G', h1.union h1', Set.union_subset_union h2 h2', ?_, ?_⟩
    · rw [closure_union]
      exact Set.union_subset h3 h3'
    · refine (h4.union h4').subset ((frontier_union_subset G G').trans ?_)
      exact Set.union_subset_union Set.inter_subset_left Set.inter_subset_right
  · intro t ht
    obtain ⟨r, hr, hrL⟩ := Metric.nhds_basis_closedBall.mem_iff.1 (hL.mem_nhds (hKL ht))
    refine ⟨Metric.ball t r, mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds t hr),
      Metric.ball t r, Metric.isOpen_ball, subset_rfl,
      Metric.closure_ball_subset_closedBall.trans hrL, ?_⟩
    have hsub : frontier (Metric.ball t r) ⊆
        Subtype.val ⁻¹' ({(t : ℝ) - r, (t : ℝ) + r} : Set ℝ) := by
      intro x hx
      rw [Metric.isOpen_ball.frontier_eq] at hx
      have h1 : dist x t ≤ r := Metric.closure_ball_subset_closedBall hx.1
      have h2 : ¬ dist x t < r := hx.2
      have h3 : dist x t = r := le_antisymm h1 (not_lt.1 h2)
      rw [Subtype.dist_eq, Real.dist_eq] at h3
      simp only [Set.mem_preimage, Set.mem_insert_iff, Set.mem_singleton_iff]
      rcases abs_choice ((x : ℝ) - t) with h | h
      · right
        linarith
      · left
        linarith
    exact ((Set.toFinite _).preimage Subtype.val_injective.injOn).subset hsub

/-- A closed subset of `Y*` lying over finitely many points of `I` has `Ind ≤ 0`
(it is compact and totally disconnected, so clopen sets separate closed sets from open ones). -/
private theorem i7120_finite_slices (Q : Ordinal.{0} → Set unitInterval)
    (F : Set ↥(dowkerYstar Q)) (hF : IsClosed F)
    (E : Set unitInterval) (hE : E.Finite) (hFE : ∀ x ∈ F, x.1.2 ∈ E) :
    IndLargeLEShift 1 ↥F := by
  have : CompactSpace OrdinalW := isCompactSpace_ordinalW.2
  have : T2Space OrdinalW := isCompactSpace_ordinalW.1
  set Z : Set (OrdinalW × unitInterval) := {p | p.2 ∈ E ∧ p ∈ dowkerYstar Q} with hZdef
  have hZc : IsClosed Z := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro p hp
    by_cases hpE : p.2 ∈ E
    · have hpY : p ∉ dowkerYstar Q := fun h => hp ⟨hpE, h⟩
      have hne : p.1.1 ≠ Ordinal.omega 1 := fun h => hpY (Or.inl h)
      have hlt : p.1.1 < Ordinal.omega 1 := lt_of_le_of_ne (Set.mem_Iic.1 p.1.2) hne
      have hex : ∃ δ, p.1.1 ≤ δ ∧ δ < Ordinal.omega 1 ∧ p.2 ∈ Q δ := by
        by_contra hno
        push Not at hno
        exact hpY (Or.inr ⟨hlt, hno⟩)
      obtain ⟨δ, hδ1, hδ2, hδ3⟩ := hex
      refine ⟨Prod.fst ⁻¹' {w : OrdinalW | w.1 ≤ δ} ∩ Prod.snd ⁻¹' (E \ {p.2})ᶜ, ?_,
        ((dowker_Xalpha_clopen δ hδ2).isOpen.preimage continuous_fst).inter
          ((hE.sdiff).isClosed.isOpen_compl.preimage continuous_snd), hδ1, ?_⟩
      · rintro q ⟨hq1, hq2⟩ ⟨hqE, hqY⟩
        have hq2' : q.2 = p.2 := by
          by_contra hneq
          exact hq2 ⟨hqE, hneq⟩
        have hq1' : q.1.1 ≤ δ := hq1
        rcases hqY with h | ⟨_, hS⟩
        · rw [h] at hq1'
          exact absurd hq1' (not_le.2 hδ2)
        · exact hS δ hq1' hδ2 (hq2' ▸ hδ3)
      · intro h
        exact h.2 rfl
    · refine ⟨Prod.snd ⁻¹' Eᶜ, fun q hq hqZ => hq hqZ.1,
        hE.isClosed.isOpen_compl.preimage continuous_snd, hpE⟩
  have hpre : IsCompact (Subtype.val ⁻¹' Z : Set ↥(dowkerYstar Q)) := by
    rw [Subtype.isCompact_iff, Subtype.image_preimage_coe]
    convert hZc.isCompact using 1
    ext p
    exact ⟨fun h => h.2, fun h => ⟨h.2, h⟩⟩
  have hFk : IsCompact F := hpre.of_isClosed_subset hF (fun x hx => ⟨hFE x hx, x.2⟩)
  have : CompactSpace ↥F := isCompact_iff_compactSpace.1 hFk
  have hπW : Continuous (fun z : ↥F => z.1.1.1) :=
    continuous_fst.comp (continuous_subtype_val.comp continuous_subtype_val)
  have hπ2 : Continuous (fun z : ↥F => z.1.1.2) :=
    continuous_snd.comp (continuous_subtype_val.comp continuous_subtype_val)
  have : TotallySeparatedSpace ↥F := by
    rw [totallySeparatedSpace_iff_exists_isClopen]
    intro x y hxy
    have hab : x.1.1 ≠ y.1.1 := fun h => hxy (Subtype.ext (Subtype.ext h))
    by_cases h1 : x.1.1.1 = y.1.1.1
    · have h2 : x.1.1.2 ≠ y.1.1.2 := fun h => hab (Prod.ext h1 h)
      refine ⟨(fun z : ↥F => z.1.1.2) ⁻¹' {x.1.1.2}, ⟨isClosed_singleton.preimage hπ2, ?_⟩,
        rfl, fun h => h2 h.symm⟩
      have heq : (fun z : ↥F => z.1.1.2) ⁻¹' {x.1.1.2} =
          ((fun z : ↥F => z.1.1.2) ⁻¹' (E \ {x.1.1.2}))ᶜ := by
        ext z
        simp only [Set.mem_preimage, Set.mem_singleton_iff, Set.mem_compl_iff, Set.mem_sdiff]
        constructor
        · rintro h ⟨_, h'⟩
          exact h' h
        · intro h
          by_contra h'
          exact h ⟨hFE z.1 z.2, h'⟩
      rw [heq]
      exact ((hE.sdiff).isClosed.preimage hπ2).isOpen_compl
    · rcases lt_or_gt_of_ne h1 with hlt | hlt
      · have hlt' : x.1.1.1.1 < y.1.1.1.1 := hlt
        have hω : x.1.1.1.1 < Ordinal.omega 1 := lt_of_lt_of_le hlt' (Set.mem_Iic.1 y.1.1.1.2)
        refine ⟨(fun z : ↥F => z.1.1.1) ⁻¹' {w : OrdinalW | w.1 ≤ x.1.1.1.1},
          (dowker_Xalpha_clopen _ hω).preimage hπW, ?_, ?_⟩
        · show x.1.1.1.1 ≤ x.1.1.1.1
          exact le_rfl
        · show ¬ (y.1.1.1.1 ≤ x.1.1.1.1)
          exact not_le.2 hlt'
      · have hlt' : y.1.1.1.1 < x.1.1.1.1 := hlt
        have hω : y.1.1.1.1 < Ordinal.omega 1 := lt_of_lt_of_le hlt' (Set.mem_Iic.1 x.1.1.1.2)
        refine ⟨((fun z : ↥F => z.1.1.1) ⁻¹' {w : OrdinalW | w.1 ≤ y.1.1.1.1})ᶜ,
          ((dowker_Xalpha_clopen _ hω).preimage hπW).compl, ?_, ?_⟩
        · show ¬ (x.1.1.1.1 ≤ y.1.1.1.1)
          exact not_le.2 hlt'
        · show ¬ ¬ (y.1.1.1.1 ≤ y.1.1.1.1)
          exact not_not.2 le_rfl
  intro A V hA hV hAV
  obtain ⟨U, hU, hAU, hUV⟩ : ∃ U : Set ↥F, IsClopen U ∧ A ⊆ U ∧ U ⊆ V := by
    refine hA.isCompact.induction_on
      (p := fun s => ∃ U : Set ↥F, IsClopen U ∧ s ⊆ U ∧ U ⊆ V) ?_ ?_ ?_ ?_
    · exact ⟨∅, isClopen_empty, subset_rfl, Set.empty_subset _⟩
    · rintro s t hst ⟨U, h1, h2, h3⟩
      exact ⟨U, h1, hst.trans h2, h3⟩
    · rintro s t ⟨U, h1, h2, h3⟩ ⟨U', h1', h2', h3'⟩
      exact ⟨U ∪ U', h1.union h1', Set.union_subset_union h2 h2', Set.union_subset h3 h3'⟩
    · intro x hx
      obtain ⟨C, hC, hxC, hCV⟩ := exists_isClopen_mem_of_isOpen hV (hAV hx)
      exact ⟨C, mem_nhdsWithin_of_mem_nhds (hC.isOpen.mem_nhds hxC), C, hC, subset_rfl, hCV⟩
  refine ⟨U, hU.isOpen, hAU, hUV, ?_⟩
  show IsEmpty ↥(frontier U)
  rw [isClopen_iff_frontier_eq_empty.1 hU]
  exact ⟨fun z => z.2⟩

/-- The inclusion `Y_α → Y*`. -/
private def i7120_e (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (y : ↥(dowkerYalpha Q α)) : ↥(dowkerYstar Q) :=
  ⟨y.1, Or.inr y.2.1⟩

private theorem i7120_e_continuous (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0}) :
    Continuous (i7120_e Q α) :=
  continuous_subtype_val.subtype_mk _

/-- The image of `Y_α ∩ S` in `Y*` is `{x ∈ Y* : x ∈ S, x ≤ α}`. -/
private theorem i7120_e_image (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (hα : α < Ordinal.omega 1) (S : Set (OrdinalW × unitInterval)) :
    i7120_e Q α '' (Subtype.val ⁻¹' S) = {x : ↥(dowkerYstar Q) | x.1 ∈ S ∧ x.1.1.1 ≤ α} := by
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact ⟨hy, y.2.2⟩
  · rintro ⟨hxS, hxα⟩
    have hxY : x.1 ∈ dowkerY Q := by
      rcases x.2 with h | h
      · have h' : x.1.1.1 = Ordinal.omega 1 := h
        rw [h'] at hxα
        exact absurd hxα (not_le.2 hα)
      · exact h
    exact ⟨⟨x.1, hxY, hxα⟩, hxS, rfl⟩

/-- Images of open sets of `Y_α` are open in `Y*`. -/
private theorem i7120_e_open (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (hα : α < Ordinal.omega 1) (U : Set ↥(dowkerYalpha Q α)) (hU : IsOpen U) :
    IsOpen (i7120_e Q α '' U) := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
  rw [i7120_e_image Q α hα]
  exact (hO.preimage continuous_subtype_val).inter
    ((dowker_Xalpha_clopen α hα).isOpen.preimage (continuous_fst.comp continuous_subtype_val))

/-- Images of closed sets of `Y_α` are closed in `Y*`. -/
private theorem i7120_e_closed (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (hα : α < Ordinal.omega 1) (U : Set ↥(dowkerYalpha Q α)) (hU : IsClosed U) :
    IsClosed (i7120_e Q α '' U) := by
  obtain ⟨C, hC, rfl⟩ := isClosed_induced_iff.1 hU
  rw [i7120_e_image Q α hα]
  exact (hC.preimage continuous_subtype_val).inter
    ((dowker_Xalpha_clopen α hα).isClosed.preimage (continuous_fst.comp continuous_subtype_val))

/-- Every point of `Y*` lying at a level `≤ α` comes from `Y_α`. -/
private theorem i7120_e_surj (Q : Ordinal.{0} → Set unitInterval) (α : Ordinal.{0})
    (hα : α < Ordinal.omega 1) (x : ↥(dowkerYstar Q)) (hx : x.1.1.1 ≤ α) :
    ∃ y, i7120_e Q α y = x := by
  have hmem : x ∈ i7120_e Q α '' (Subtype.val ⁻¹' (Set.univ : Set (OrdinalW × unitInterval))) := by
    rw [i7120_e_image Q α hα]
    exact ⟨trivial, hx⟩
  obtain ⟨y, _, hy⟩ := hmem
  exact ⟨y, hy⟩

/-- `Y_α` is a Lindelöf space: a countable union of copies of subsets of `I`. -/
private theorem i7120_Yalpha_lindelof (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) : IsLindelofSpace ↥(dowkerYalpha Q α) := by
  have := dowker_Yalpha_metrizable Q hQ α hα
  rw [isLindelofSpace_iff_mathlib]
  refine ⟨inferInstance, ?_⟩
  rw [← isLindelof_iff_lindelofSpace]
  have hlim : Order.IsSuccLimit (Ordinal.omega 1) := by
    rw [← Cardinal.ord_aleph]
    exact Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)
  have hIic : (Set.Iic α).Countable :=
    Set.Countable.mono (fun o ho => show o < Order.succ α from Order.lt_succ_of_le ho)
      (Cardinal.countable_Iio_of_lt_omega_one (hlim.succ_lt hα))
  have hW : {w : OrdinalW | w.1 ≤ α}.Countable :=
    hIic.preimage (f := fun w : OrdinalW => w.1) Subtype.val_injective
  have heq : dowkerYalpha Q α =
      ⋃ γ ∈ {w : OrdinalW | w.1 ≤ α}, (fun t : unitInterval => (γ, t)) '' dowkerS Q γ.1 := by
    ext p
    simp only [Set.mem_iUnion, Set.mem_image, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨⟨_, hS⟩, hle⟩
      exact ⟨p.1, hle, p.2, hS, rfl⟩
    · rintro ⟨γ, hγ, t, ht, rfl⟩
      exact ⟨⟨lt_of_le_of_lt hγ hα, ht⟩, hγ⟩
  rw [heq]
  exact hW.isLindelof_biUnion fun γ _ =>
    (HereditarilyLindelofSpace.isLindelof _).image (continuous_const.prodMk continuous_id)

/-- `Ind Y_α = 0`: `Y_α` is Lindelöf and zero-dimensional (Theorems 3.8.1 and 7.1.11). -/
private theorem i7120_Yalpha_Ind (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) :
    Ind ↥(dowkerYalpha Q α) = ((0 : ℤ) : WithTop ℤ) := by
  have hL := i7120_Yalpha_lindelof Q hQ α hα
  have hind : ind ↥(dowkerYalpha Q α) = ((0 : ℤ) : WithTop ℤ) :=
    (ind_eq_zero_iff_isZeroDimensional hL.1).2 (dowker_Yalpha_zeroDimensional Q hQ α hα)
  exact (isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero hL).1 hind

/-- The set `H` of the book: a clopen subset of `Y*` inside `V` and containing `A ∩ Y_α`. -/
private theorem i7120_H (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q)
    (α : Ordinal.{0}) (hα : α < Ordinal.omega 1) (A V : Set ↥(dowkerYstar Q))
    (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ H : Set ↥(dowkerYstar Q), IsClopen H ∧ (∀ x ∈ A, x.1.1.1 ≤ α → x ∈ H) ∧ H ⊆ V := by
  have hlev : IndLargeLEShift (0 + 1) ↥(dowkerYalpha Q α) :=
    (Ind_le_iff _ 0).1 (by rw [i7120_Yalpha_Ind Q hQ α hα]; simp)
  have he := i7120_e_continuous Q α
  obtain ⟨U', hU', hAU', hU'V, hfr⟩ :=
    hlev _ _ (hA.preimage he) (hV.preimage he) (Set.preimage_mono hAV)
  have hfr' : IsEmpty ↥(frontier U') := hfr
  have hU'c : IsClopen U' := isClopen_iff_frontier_eq_empty.2 (isEmpty_coe_sort.1 hfr')
  refine ⟨i7120_e Q α '' U', ⟨i7120_e_closed Q α hα _ hU'c.1, i7120_e_open Q α hα _ hU'c.2⟩,
    ?_, ?_⟩
  · intro x hx hxα
    obtain ⟨y, rfl⟩ := i7120_e_surj Q α hα x hxα
    exact ⟨y, hAU' hx, rfl⟩
  · rintro _ ⟨y, hy, rfl⟩
    exact hU'V hy

/-- Three distinct integers cannot all lie within `1/r` of `t` after scaling by `1/r`. -/
private theorem i7120_three (r : ℝ) (hr : 0 < r) (t : ℝ) (a b c : ℕ)
    (ha : |t - a / r| < 1 / r) (hb : |t - b / r| < 1 / r) (hc : |t - c / r| < 1 / r)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : False := by
  have hr0 : r ≠ 0 := hr.ne'
  have key : ∀ m : ℕ, |t - m / r| < 1 / r → t * r - 1 < m ∧ (m : ℝ) < t * r + 1 := by
    intro m hm
    rw [abs_lt] at hm
    obtain ⟨h1, h2⟩ := hm
    have e1 : (t - m / r) * r = t * r - m := by field_simp
    have e2 : (1 / r) * r = 1 := by field_simp
    have e3 : (-(1 / r)) * r = -1 := by field_simp
    have k1 := mul_lt_mul_of_pos_right h1 hr
    have k2 := mul_lt_mul_of_pos_right h2 hr
    rw [e1, e3] at k1
    rw [e1, e2] at k2
    constructor <;> linarith
  obtain ⟨a1, a2⟩ := key a ha
  obtain ⟨b1, b2⟩ := key b hb
  obtain ⟨c1, c2⟩ := key c hc
  have p1 : a < b + 2 := by exact_mod_cast (show (a : ℝ) < ((b + 2 : ℕ) : ℝ) by push_cast; linarith)
  have p2 : b < a + 2 := by exact_mod_cast (show (b : ℝ) < ((a + 2 : ℕ) : ℝ) by push_cast; linarith)
  have p3 : a < c + 2 := by exact_mod_cast (show (a : ℝ) < ((c + 2 : ℕ) : ℝ) by push_cast; linarith)
  have p4 : c < a + 2 := by exact_mod_cast (show (c : ℝ) < ((a + 2 : ℕ) : ℝ) by push_cast; linarith)
  have p5 : b < c + 2 := by exact_mod_cast (show (b : ℝ) < ((c + 2 : ℕ) : ℝ) by push_cast; linarith)
  have p6 : c < b + 2 := by exact_mod_cast (show (c : ℝ) < ((b + 2 : ℕ) : ℝ) by push_cast; linarith)
  omega

/-- A value in `(0, 1]` of `WithTop ℤ` is `1`. -/
private theorem i7120_eq_one {x : WithTop ℤ} (h0 : 0 < x) (h1 : x ≤ ((1 : ℤ) : WithTop ℤ)) :
    x = ((1 : ℤ) : WithTop ℤ) := by
  induction x using WithTop.recTopCoe with
  | top => exact absurd h1 (not_le.2 (WithTop.coe_lt_top _))
  | coe n =>
    have a : 0 < n := by exact_mod_cast h0
    have b : n ≤ 1 := by exact_mod_cast h1
    have : n = 1 := by omega
    rw [this]

/-- A connected `T₁` space with two distinct points has `ind ≥ 1` (as in 7.1.19). -/
private theorem i7120_one_le_ind_of_connected {X : Type u} [TopologicalSpace X] [ConnectedSpace X]
    [T1Space X] (x y : X) (hxy : x ≠ y) : ((1 : ℤ) : WithTop ℤ) ≤ ind X := by
  by_contra hlt
  rw [not_le] at hlt
  have hle0 : ind X ≤ (((0 : ℕ) : ℤ) : WithTop ℤ) := by
    have hfin : ind X ≠ ⊤ := ne_top_of_lt hlt
    obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.1 hfin
    rw [← hn] at hlt ⊢
    have : n < 1 := WithTop.coe_lt_coe.1 hlt
    rw [Nat.cast_zero]
    exact WithTop.coe_le_coe.2 (by omega)
  have h1 : IndLEShift (0 + 1) X := (ind_le_iff X 0).1 hle0
  obtain ⟨U, hU, hUV, hfr⟩ := h1 x {z | z ≠ y} ⟨isOpen_ne, hxy⟩
  have hE : IsEmpty ↥(frontier U) := hfr
  have hfr0 : frontier U = ∅ := isEmpty_coe_sort.1 hE
  have hUu : U = univ := (isClopen_iff_frontier_eq_empty.2 hfr0).eq_univ ⟨x, hU.2⟩
  have hyU : y ∈ U := by rw [hUu]; exact mem_univ y
  exact hUV hyU rfl

/-- Engelking 7.1.20. The Brouwer-Čech dimension of the space `Y*` of Example 6.2.20 is at most `1`. -/
theorem dowker_Ystar_Ind_le_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    Ind ↥(dowkerYstar Q) ≤ ((1 : ℤ) : WithTop ℤ) := by
  show Ind ↥(dowkerYstar Q) ≤ (((1 : ℕ) : ℤ) : WithTop ℤ)
  rw [Ind_le_iff]
  intro A V hA hV hAV
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hV
  obtain ⟨C, hC, rfl⟩ := isClosed_induced_iff.1 hA
  have hmk : Continuous (fun t : unitInterval => (i7120_top, t)) :=
    continuous_const.prodMk continuous_id
  -- the traces of `A` and `V` on `{ω₁} × I`
  set K : Set unitInterval := {t | (i7120_top, t) ∈ C} with hKdef
  set L : Set unitInterval := {t | (i7120_top, t) ∈ O} with hLdef
  have hKc : IsClosed K := hC.preimage hmk
  have hLo : IsOpen L := hO.preimage hmk
  have hKL : K ⊆ L := by
    intro t ht
    have hx : (⟨(i7120_top, t), Or.inl rfl⟩ : ↥(dowkerYstar Q)) ∈ Subtype.val ⁻¹' C := ht
    exact hAV hx
  obtain ⟨G, hGo, hKG, hGL, hGfin⟩ := i7120_finite_frontier K L hKc.isCompact hLo hKL
  -- the tails over `cl G` lie in `V`, the tails over `I ∖ G` miss `A`
  obtain ⟨β1, hβ1, h1⟩ := i7120_tube O hO (closure G) isClosed_closure.isCompact
    (fun t ht => hGL ht)
  obtain ⟨β2, hβ2, h2⟩ := i7120_tube Cᶜ hC.isOpen_compl Gᶜ hGo.isClosed_compl.isCompact
    (fun t ht htC => ht (hKG htC))
  set α := max β1 β2 with hαdef
  have hα : α < Ordinal.omega 1 := max_lt hβ1 hβ2
  obtain ⟨H, hH, hAH, hHV⟩ := i7120_H Q hQ α hα _ _ hA hV hAV
  set T : Set ↥(dowkerYstar Q) := (fun x : ↥(dowkerYstar Q) => x.1.1) ⁻¹' {w | α < w.1} ∩
    (fun x : ↥(dowkerYstar Q) => x.1.2) ⁻¹' G with hTdef
  have hπ1 : Continuous (fun x : ↥(dowkerYstar Q) => x.1.1) :=
    continuous_fst.comp continuous_subtype_val
  have hπ2 : Continuous (fun x : ↥(dowkerYstar Q) => x.1.2) :=
    continuous_snd.comp continuous_subtype_val
  have hTo : IsOpen T := ((i7120_gt_clopen α hα).isOpen.preimage hπ1).inter (hGo.preimage hπ2)
  refine ⟨H ∪ T, hH.isOpen.union hTo, ?_, ?_, ?_⟩
  · intro x hx
    by_cases hxα : x.1.1.1 ≤ α
    · exact Or.inl (hAH x hx hxα)
    · refine Or.inr ⟨not_le.1 hxα, ?_⟩
      by_contra hxG
      have : x.1 ∈ Cᶜ := h2 x.1 (lt_of_le_of_lt (le_max_right _ _) (not_le.1 hxα)) hxG
      exact this hx
  · rintro x (hx | ⟨hx1, hx2⟩)
    · exact hHV hx
    · exact h1 x.1 (lt_of_le_of_lt (le_max_left _ _) hx1) (subset_closure hx2)
  · refine i7120_finite_slices Q _ isClosed_frontier _ hGfin ?_
    intro x hx
    have hx' : x ∈ frontier T := by
      have h := (frontier_union_subset H T) hx
      rw [isClopen_iff_frontier_eq_empty.1 hH] at h
      rcases h with ⟨h, _⟩ | ⟨_, h⟩
      · exact absurd h (Set.notMem_empty _)
      · exact h
    rw [hTo.frontier_eq] at hx'
    obtain ⟨hxc, hxT⟩ := hx'
    have hcl : closure T ⊆ (fun x : ↥(dowkerYstar Q) => x.1.1) ⁻¹' {w | α < w.1} ∩
        (fun x : ↥(dowkerYstar Q) => x.1.2) ⁻¹' closure G :=
      closure_minimal (Set.inter_subset_inter subset_rfl (Set.preimage_mono subset_closure))
        (((i7120_gt_clopen α hα).isClosed.preimage hπ1).inter (isClosed_closure.preimage hπ2))
    obtain ⟨hxa, hxg⟩ := hcl hxc
    rw [hGo.frontier_eq]
    exact ⟨hxg, fun hxG => hxT ⟨hxa, hxG⟩⟩

/-- Engelking 7.1.20. The Brouwer-Čech dimension of the space `Y*` of Example 6.2.20 equals `1`
(the closing display of the example, which combines `Ind Y* ≤ 1` with `Ind Y = Ind Y*` and `Ind Y > 0`). -/
theorem dowker_Ystar_Ind_eq_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    Ind ↥(dowkerYstar Q) = ((1 : ℤ) : WithTop ℤ) := by
  have hpos : 0 < Ind ↥(dowkerYstar Q) := by
    rw [← dowker_Ind_Y_eq_Ind_Ystar Q hQ]
    exact dowker_Y_zero_lt_Ind Q hQ
  exact i7120_eq_one hpos (dowker_Ystar_Ind_le_one Q hQ)

/-- Engelking 7.1.20. The small inductive dimension of `Y*` equals `1`, using `Ind Y* ≤ 1`
together with the basic comparison results 7.1.1 and 7.1.2. -/
theorem dowker_Ystar_ind_eq_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    ind ↥(dowkerYstar Q) = ((1 : ℤ) : WithTop ℤ) := by
  have hN := dowker_Ystar_normal Q hQ
  have hT4 : T4Space ↥(dowkerYstar Q) := isNormalSpace_iff_t4Space.1 hN
  have hreg : IsRegularSpace ↥(dowkerYstar Q) := isRegularSpace_iff_t3Space.2 inferInstance
  apply le_antisymm ((ind_le_Ind_of_isNormalSpace hN).trans (dowker_Ystar_Ind_le_one Q hQ))
  -- the copy `{ω₁} × I` of the interval sits inside `Y*`
  let f : unitInterval → ↥(dowkerYstar Q) := fun t => ⟨(i7120_top, t), Or.inl rfl⟩
  have hf : Continuous f := (continuous_const.prodMk continuous_id).subtype_mk _
  have : ConnectedSpace ↥(Set.range f) := isConnected_iff_connectedSpace.1 (isConnected_range hf)
  have hne : (⟨f 0, 0, rfl⟩ : ↥(Set.range f)) ≠ ⟨f 1, 1, rfl⟩ := by
    intro h
    have := congrArg (fun z : ↥(Set.range f) => ((z.1.1.2 : unitInterval) : ℝ)) h
    simp [f] at this
  exact (i7120_one_le_ind_of_connected _ _ hne).trans (ind_subspace_le_ind hreg _)

/-- Engelking 7.1.20. The Čech-Lebesgue dimension of `Y*` is at most `1` (the book notes this
also follows from Theorem 7.2.8). -/
theorem dowker_Ystar_dim_le_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    dim ↥(dowkerYstar Q) ≤ ((1 : ℤ) : WithTop ℤ) := by
  refine ((tfae_dim_le_of_isNormalSpace (dowker_Ystar_normal Q hQ) 1 (by norm_num)).out 1 3).2 ?_
  intro k U hU
  choose O hO hOU using fun i => isOpen_induced_iff.1 (hU.2 i)
  have hmk : Continuous (fun t : unitInterval => (i7120_top, t)) :=
    continuous_const.prodMk continuous_id
  -- the traces of the cover on `{ω₁} × I`, and a Lebesgue number for them
  have hLc : (Set.univ : Set unitInterval) ⊆ ⋃ i, {t | (i7120_top, t) ∈ O i} := by
    intro t _
    have hx : (⟨(i7120_top, t), Or.inl rfl⟩ : ↥(dowkerYstar Q)) ∈ ⋃ i, U i := by
      rw [hU.1]; trivial
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hx
    rw [← hOU i] at hi
    exact Set.mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun i => (hO i).preimage hmk) hLc
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  set r : ℝ := (n : ℝ) + 1 with hrdef
  have hr : 0 < r := by positivity
  -- the centres `j / r` of the intervals, `j ≤ n + 1`
  let c : Fin (n + 2) → unitInterval := fun j =>
    ⟨((j : ℕ) : ℝ) / r, div_nonneg (Nat.cast_nonneg _) hr.le,
      (div_le_one hr).2 (by
        have := j.2
        have h' : ((j : ℕ) : ℝ) ≤ ((n + 1 : ℕ) : ℝ) := by exact_mod_cast (by omega)
        rw [hrdef]; push_cast at h'; exact h')⟩
  have hcval : ∀ j, ((c j : unitInterval) : ℝ) = ((j : ℕ) : ℝ) / r := fun j => rfl
  choose ii hii using fun j => hleb (c j) (Set.mem_univ _)
  have hK : ∀ j, ∀ t ∈ Metric.closedBall (c j) (1 / r), (i7120_top, t) ∈ O (ii j) := by
    intro j t ht
    exact hii j (Metric.mem_ball.2 (lt_of_le_of_lt (Metric.mem_closedBall.1 ht) hn))
  choose β hβ hβO using fun j =>
    i7120_tube (O (ii j)) (hO (ii j)) _ Metric.isClosed_closedBall.isCompact (hK j)
  set α := Finset.univ.sup β with hαdef
  have hα : α < Ordinal.omega 1 :=
    (Finset.sup_lt_iff (by rw [Ordinal.bot_eq_zero]; exact Ordinal.omega_pos 1)).2
      (fun j _ => hβ j)
  have hβα : ∀ j, β j ≤ α := fun j => Finset.le_sup (Finset.mem_univ j)
  -- the part `Y_α`: a disjoint open shrinking of the restricted cover
  have hL := i7120_Yalpha_lindelof Q hQ α hα
  have hind : ind ↥(dowkerYalpha Q α) = ((0 : ℤ) : WithTop ℤ) :=
    (ind_eq_zero_iff_isZeroDimensional hL.1).2 (dowker_Yalpha_zeroDimensional Q hQ α hα)
  have hdim0 : dim ↥(dowkerYalpha Q α) ≤ ((0 : ℤ) : WithTop ℤ) :=
    le_of_eq ((isLindelofSpace_ind_eq_zero_iff_dim_eq_zero hL).1 hind)
  have he := i7120_e_continuous Q α
  have htf := (tfae_dim_le_of_isNormalSpace (dowker_Yalpha_normal Q hQ α hα) (0 : ℤ)
    (by norm_num)).out 1 3
  obtain ⟨V', hV's, hV'o, hV'ord⟩ := htf.1 hdim0 k (fun i => i7120_e Q α ⁻¹' U i)
      ⟨by
        show ⋃ i, i7120_e Q α ⁻¹' U i = Set.univ
        rw [← Set.preimage_iUnion, hU.1, Set.preimage_univ],
       fun i => (hU.2 i).preimage he⟩
  -- the tubes over the intervals
  have hπ1 : Continuous (fun x : ↥(dowkerYstar Q) => x.1.1) :=
    continuous_fst.comp continuous_subtype_val
  have hπ2 : Continuous (fun x : ↥(dowkerYstar Q) => x.1.2) :=
    continuous_snd.comp continuous_subtype_val
  let T : Fin k → Set ↥(dowkerYstar Q) := fun i =>
    (fun x : ↥(dowkerYstar Q) => x.1.1) ⁻¹' {w | α < w.1} ∩
      ⋃ j, ⋃ (_ : ii j = i), (fun x : ↥(dowkerYstar Q) => x.1.2) ⁻¹' Metric.ball (c j) (1 / r)
  have hTo : ∀ i, IsOpen (T i) := fun i =>
    ((i7120_gt_clopen α hα).isOpen.preimage hπ1).inter
      (isOpen_iUnion fun j => isOpen_iUnion fun _ => Metric.isOpen_ball.preimage hπ2)
  have hT : ∀ i x, x ∈ T i → α < x.1.1.1 ∧ ∃ j, ii j = i ∧ x.1.2 ∈ Metric.ball (c j) (1 / r) := by
    intro i x hx
    obtain ⟨h1, h2⟩ := hx
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 h2
    obtain ⟨hji, hxj⟩ := Set.mem_iUnion.1 hj
    exact ⟨h1, j, hji, hxj⟩
  have heα : ∀ y, (i7120_e Q α y).1.1.1 ≤ α := fun y => y.2.2
  refine ⟨fun i => i7120_e Q α '' V' i ∪ T i, ⟨?_, ?_⟩, ?_, ?_⟩
  · -- cover
    apply Set.eq_univ_of_forall
    intro x
    by_cases hxα : x.1.1.1 ≤ α
    · obtain ⟨y, rfl⟩ := i7120_e_surj Q α hα x hxα
      have hy : y ∈ ⋃ i, V' i := by rw [hV's.1]; trivial
      obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hy
      exact Set.mem_iUnion.2 ⟨i, Or.inl ⟨y, hi, rfl⟩⟩
    · set t : ℝ := ((x.1.2 : unitInterval) : ℝ) with htdef
      have ht0 : 0 ≤ t := x.1.2.2.1
      have ht1 : t ≤ 1 := x.1.2.2.2
      have hs0 : 0 ≤ t * r := mul_nonneg ht0 hr.le
      have hjle : ⌊t * r⌋₊ < n + 2 := by
        rw [Nat.floor_lt hs0]
        push_cast
        nlinarith
      set j0 : Fin (n + 2) := ⟨⌊t * r⌋₊, hjle⟩
      have hfl1 : ((⌊t * r⌋₊ : ℕ) : ℝ) ≤ t * r := Nat.floor_le hs0
      have hfl2 : t * r < ((⌊t * r⌋₊ : ℕ) : ℝ) + 1 := Nat.lt_floor_add_one _
      have hmem : x.1.2 ∈ Metric.ball (c j0) (1 / r) := by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hcval]
        rw [lt_div_iff₀ hr]
        have e1 : |t - ((j0 : ℕ) : ℝ) / r| * r = |t * r - ((j0 : ℕ) : ℝ)| := by
          rw [← abs_of_pos hr, ← abs_mul, abs_of_pos hr]
          congr 1
          field_simp
        rw [e1, abs_lt]
        show -1 < t * r - ((⌊t * r⌋₊ : ℕ) : ℝ) ∧ t * r - ((⌊t * r⌋₊ : ℕ) : ℝ) < 1
        constructor <;> linarith
      exact Set.mem_iUnion.2 ⟨ii j0, Or.inr ⟨not_le.1 hxα,
        Set.mem_iUnion.2 ⟨j0, Set.mem_iUnion.2 ⟨rfl, hmem⟩⟩⟩⟩
  · -- shrinking
    intro i
    rintro x (⟨y, hy, rfl⟩ | hx)
    · exact hV's.2 i hy
    · obtain ⟨hx1, j, hji, hxj⟩ := hT i x hx
      subst hji
      rw [← hOU (ii j)]
      exact hβO j x.1 (lt_of_le_of_lt (hβα j) hx1) (Metric.ball_subset_closedBall hxj)
  · intro i
    exact (i7120_e_open Q α hα _ (hV'o i)).union (hTo i)
  · -- order `≤ 1`
    intro F hF
    by_contra hne
    obtain ⟨x, hx⟩ := Set.nonempty_iff_ne_empty.2 hne
    obtain ⟨a, b, d, ha, hb, hd, hab, had, hbd⟩ :=
      Finset.two_lt_card_iff.1 (by omega : 2 < F.card)
    have hxa := Set.mem_iInter₂.1 hx a ha
    have hxb := Set.mem_iInter₂.1 hx b hb
    have hxd := Set.mem_iInter₂.1 hx d hd
    by_cases hxα : x.1.1.1 ≤ α
    · have get : ∀ s, x ∈ i7120_e Q α '' V' s ∪ T s → ∃ y, y ∈ V' s ∧ i7120_e Q α y = x := by
        intro s hs
        rcases hs with ⟨y, hy, hyx⟩ | hs
        · exact ⟨y, hy, hyx⟩
        · exact absurd (hT s x hs).1 (not_lt.2 hxα)
      obtain ⟨ya, hya, hyax⟩ := get a hxa
      obtain ⟨yb, hyb, hybx⟩ := get b hxb
      have hyab : ya = yb := by
        apply Subtype.ext
        have := congrArg Subtype.val (hyax.trans hybx.symm)
        exact this
      subst hyab
      have h0 := hV'ord {a, b} (by rw [Finset.card_pair hab]; norm_num)
      have hmem : ya ∈ ⋂ s ∈ ({a, b} : Finset (Fin k)), V' s := by
        refine Set.mem_iInter₂.2 fun s hs => ?_
        rcases Finset.mem_insert.1 hs with rfl | hs
        · exact hya
        · rw [Finset.mem_singleton.1 hs]; exact hyb
      rw [h0] at hmem
      exact hmem
    · have get : ∀ s, x ∈ i7120_e Q α '' V' s ∪ T s →
          ∃ j, ii j = s ∧ x.1.2 ∈ Metric.ball (c j) (1 / r) := by
        intro s hs
        rcases hs with ⟨y, _, hyx⟩ | hs
        · exact absurd (hyx ▸ heα y) hxα
        · exact (hT s x hs).2
      obtain ⟨ja, hja, hxja⟩ := get a hxa
      obtain ⟨jb, hjb, hxjb⟩ := get b hxb
      obtain ⟨jd, hjd, hxjd⟩ := get d hxd
      have hball : ∀ j, x.1.2 ∈ Metric.ball (c j) (1 / r) →
          |((x.1.2 : unitInterval) : ℝ) - ((j : ℕ) : ℝ) / r| < 1 / r := by
        intro j hj
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hcval] at hj
        exact hj
      refine i7120_three r hr _ ja jb jd (hball ja hxja) (hball jb hxjb) (hball jd hxjd) ?_ ?_ ?_
      · intro h
        exact hab (hja ▸ hjb ▸ congrArg ii (Fin.ext h))
      · intro h
        exact had (hja ▸ hjd ▸ congrArg ii (Fin.ext h))
      · intro h
        exact hbd (hjb ▸ hjd ▸ congrArg ii (Fin.ext h))

/-- Engelking 7.1.20. The Brouwer-Čech dimension of `Y` equals `1`. -/
theorem dowker_Y_Ind_eq_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    Ind ↥(dowkerY Q) = ((1 : ℤ) : WithTop ℤ) := by
  rw [dowker_Ind_Y_eq_Ind_Ystar Q hQ]
  exact dowker_Ystar_Ind_eq_one Q hQ

/-- Engelking 7.1.20. The Čech-Lebesgue dimension of `Y` equals `1`. -/
theorem dowker_Y_dim_eq_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    dim ↥(dowkerY Q) = ((1 : ℤ) : WithTop ℤ) := by
  rw [dowker_dim_Y_eq_dim_Ystar Q hQ]
  have hpos : 0 < dim ↥(dowkerYstar Q) := by
    rw [← dowker_dim_Y_eq_dim_Ystar Q hQ]
    exact dowker_Y_zero_lt_dim Q hQ
  exact i7120_eq_one hpos (dowker_Ystar_dim_le_one Q hQ)

/-- Engelking 7.1.20. The Čech-Lebesgue dimension of `Y*` equals `1`. -/
theorem dowker_Ystar_dim_eq_one (Q : Ordinal.{0} → Set unitInterval) (hQ : IsDowkerSequence Q) :
    dim ↥(dowkerYstar Q) = ((1 : ℤ) : WithTop ℤ) := by
  rw [← dowker_dim_Y_eq_dim_Ystar Q hQ]
  exact dowker_Y_dim_eq_one Q hQ

end Engelking
