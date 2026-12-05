import Engelking.Glossary.Ch7
import Engelking.Ch1.S1_5.I1_5_18
import Engelking.Ch5.S5_1.I5_1_3
import Engelking.Ch7.S7_1.I7_1_3
import Engelking.Ch7.S7_1.I7_1_D_large_Ind_homeo
import Engelking.Ch7.S7_3.I7_3_5
import Engelking.Ch7.S7_3.I7_3_6
import Engelking.Ch7.S7_3.I7_3_7
open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind` is never below `-1`. -/
private theorem neg_one_le_Ind_aux (X : Type u) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: the bound `Ind X ≤ n - 1` is the level condition `IndLargeLEShift n X`. -/
private theorem Ind_le_pred_iff_aux (X : Type u) [TopologicalSpace X] (n : ℕ) :
    Ind X ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) ↔ IndLargeLEShift n X := by
  cases n with
  | zero =>
    have h : ((0 : ℕ) : ℤ) - 1 = -1 := by norm_num
    rw [h]
    constructor
    · intro hle
      exact (Ind_eq_neg_one_iff X).1 (le_antisymm hle (neg_one_le_Ind_aux X))
    · intro h0
      exact ((Ind_eq_neg_one_iff X).2 h0).le
  | succ k =>
    have h : ((k + 1 : ℕ) : ℤ) - 1 = (k : ℤ) := by push_cast; ring
    rw [h]
    exact Ind_le_iff X k

/-- Helper: a subset `F ⊆ Y` of a subspace `Y` is homeomorphic to its preimage in `Y`. -/
private theorem homeomorphic_preimage_subtype_aux {X : Type u} [TopologicalSpace X] (Y F : Set X)
    (hF : F ⊆ Y) : Homeomorphic ↥(Subtype.val ⁻¹' F : Set ↥Y) ↥F := by
  refine homeomorphic_iff_nonempty.2 ⟨{
    toFun := fun y => ⟨y.1.1, y.2⟩
    invFun := fun x => ⟨⟨x.1, hF x.2⟩, x.2⟩
    left_inv := fun y => rfl
    right_inv := fun x => rfl
    continuous_toFun := Continuous.subtype_mk (continuous_subtype_val.comp continuous_subtype_val) _
    continuous_invFun := Continuous.subtype_mk (Continuous.subtype_mk continuous_subtype_val _) _ }⟩

/-- Helper: the family of sets `range A` of a locally finite indexed family is locally finite. -/
private theorem locFinSet_range_aux {X : Type u} [TopologicalSpace X] {S : Type*} {A : S → Set X}
    (h : LocallyFiniteFamily A) : LocallyFiniteSet (Set.range A) := by
  unfold LocallyFiniteSet
  unfold LocallyFiniteFamily at h ⊢
  intro x
  obtain ⟨U, hU, hfin⟩ := h x
  refine ⟨U, hU, ?_⟩
  refine (hfin.image (fun s : S => (⟨A s, s, rfl⟩ : ↥(Set.range A)))).subset ?_
  rintro ⟨_, s, rfl⟩ hB
  exact ⟨s, hB, rfl⟩

/-- Helper: shrinking a locally finite family of sets gives a locally finite family. -/
private theorem locFinFamily_of_sub_aux {X : Type u} [TopologicalSpace X] {S : Type*}
    {A B : S → Set X} (h : LocallyFiniteFamily A) (hsub : ∀ s, B s ⊆ A s) :
    LocallyFiniteFamily B := by
  unfold LocallyFiniteFamily at h ⊢
  intro x
  obtain ⟨U, hU, hfin⟩ := h x
  refine ⟨U, hU, hfin.subset ?_⟩
  intro s hs
  obtain ⟨y, hy1, hy2⟩ := hs
  exact ⟨y, hy1, hsub s hy2⟩

/-- Helper: the traces on a subspace `Y` of a locally finite set of sets form a locally finite set. -/
private theorem locFinSet_preimage_aux {X : Type u} [TopologicalSpace X] (Y : Set X)
    {𝓕 : Set (Set X)} (h : LocallyFiniteSet 𝓕) :
    LocallyFiniteSet ((fun U : Set X => (Subtype.val ⁻¹' U : Set ↥Y)) '' 𝓕) := by
  unfold LocallyFiniteSet LocallyFiniteFamily at h ⊢
  intro y
  obtain ⟨N, hN, hfin⟩ := h y.1
  refine ⟨Subtype.val ⁻¹' N, ⟨hN.1.preimage continuous_subtype_val, hN.2⟩, ?_⟩
  refine (hfin.image (fun A : ↥𝓕 =>
    (⟨Subtype.val ⁻¹' A.1, A.1, A.2, rfl⟩ :
      ↥((fun U : Set X => (Subtype.val ⁻¹' U : Set ↥Y)) '' 𝓕)))).subset ?_
  intro s hs
  obtain ⟨z, hz1, hz2⟩ := hs
  obtain ⟨A, hA, hAeq⟩ := s.2
  have hzA : z.1 ∈ A := by
    have hz2' : z ∈ (s.1 : Set ↥Y) := hz2
    rw [← hAeq] at hz2'
    exact hz2'
  exact ⟨⟨A, hA⟩, ⟨z.1, hz1, hzA⟩, Subtype.ext hAeq⟩

/-- Helper: (i) implies (ii). Locally finite covers by small balls are shrunk to closed covers, and
each closed piece is separated from the complement of a slightly larger open set with small frontier. -/
private theorem part_i_to_ii {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ)
    (hI : Ind X ≤ ((n : ℤ) : WithTop ℤ)) :
    ∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B ∧
        ∀ U ∈ B, Ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  have hI' : IndLargeLEShift (n + 1) X := (Ind_le_iff X n).1 hI
  have hX' := hX
  obtain ⟨ρ, hρ, hτ⟩ := hX'
  have hopen : ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U := by
    intro U
    subst hτ
    exact Iff.rfl
  have hpm : IsPseudometric ρ := hρ.1
  obtain ⟨hself, hnonneg, hsymm, htri⟩ := hpm
  have hball : ∀ c r, IsOpen (openBall ρ c r) := by
    intro c r
    rw [hopen]
    intro x hx
    have hcx : ρ c x < r := hx
    refine ⟨r - ρ c x, by linarith, fun y hy => ?_⟩
    show ρ c y < r
    have := htri c x y
    linarith
  -- Locally finite open covers by small balls (5.1.3 gives a refinement of the ball cover).
  have hsmall : ∀ i : ℕ, ∃ 𝒱 : Set (Set X), IsOpenCoverSet 𝒱 ∧ LocallyFiniteSet 𝒱 ∧
      ∀ V ∈ 𝒱, ∃ c, V ⊆ openBall ρ c (1 / ((i : ℝ) + 1)) := by
    intro i
    have hA : IsOpenCover (fun c : X => openBall ρ c (1 / ((i : ℝ) + 1))) := by
      refine ⟨?_, fun c => hball c _⟩
      show (⋃ c : X, openBall ρ c (1 / ((i : ℝ) + 1))) = univ
      apply eq_univ_of_forall
      intro x
      refine mem_iUnion.2 ⟨x, ?_⟩
      show ρ x x < 1 / ((i : ℝ) + 1)
      rw [hself]
      positivity
    obtain ⟨_, hpc⟩ := isParacompact_of_isMetrizable hX
    obtain ⟨T, B, hBc, hBr, hBlf⟩ := hpc X _ hA
    refine ⟨range B, ⟨?_, ?_⟩, locFinSet_range_aux hBlf, ?_⟩
    · show ⋃₀ range B = univ
      rw [sUnion_range]
      exact hBc.1
    · rintro _ ⟨t, rfl⟩
      exact hBc.2 t
    · rintro _ ⟨t, rfl⟩
      obtain ⟨c, hc⟩ := hBr t
      exact ⟨c, hc⟩
  choose 𝒱 h𝒱 hlf hcen using hsmall
  have hN : IsNormalSpace X := by
    have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
    exact isNormalSpace_iff_t4Space.2 inferInstance
  -- Closed shrinkings of the covers.
  have hshr : ∀ i : ℕ, ∃ W : ↥(𝒱 i) → Set X, IsOpenCover W ∧ ∀ s, closure (W s) ⊆ s.1 := by
    intro i
    have hcov : IsOpenCover (fun s : ↥(𝒱 i) => s.1) := by
      refine ⟨?_, fun s => (h𝒱 i).2 s.1 s.2⟩
      show (⋃ s : ↥(𝒱 i), s.1) = univ
      have hc := (h𝒱 i).1
      unfold IsCoverSet at hc
      ext x
      simp only [mem_iUnion, mem_univ, iff_true]
      have hx : x ∈ ⋃₀ 𝒱 i := by
        rw [hc]
        exact mem_univ x
      obtain ⟨V, hV, hxV⟩ := hx
      exact ⟨⟨V, hV⟩, hxV⟩
    have hpf : PointFinite (fun s : ↥(𝒱 i) => s.1) := by
      unfold PointFinite
      intro x
      have hlf' := hlf i
      unfold LocallyFiniteSet LocallyFiniteFamily at hlf'
      obtain ⟨U, hU, hfin⟩ := hlf' x
      exact hfin.subset fun s hs => ⟨x, hU.2, hs⟩
    exact exists_isOpenCover_closure_subset_of_pointFinite hN (fun s : ↥(𝒱 i) => s.1) hcov hpf
  choose W hW using hshr
  -- Each closed shrinking piece sits in an open set with `Ind` of frontier at most `n - 1`.
  have hstep : ∀ (i : ℕ) (s : ↥(𝒱 i)), ∃ U : Set X, IsOpen U ∧ closure (W i s) ⊆ U ∧
      U ⊆ s.1 ∧ IndLargeLEShift n ↥(frontier U) := by
    intro i s
    obtain ⟨U, hUo, hFU, hUV, hk⟩ :=
      hI' (closure (W i s)) s.1 isClosed_closure ((h𝒱 i).2 s.1 s.2) ((hW i).2 s)
    exact ⟨U, hUo, hFU, hUV, hk⟩
  choose Uf hUo hFU hUV hfr using hstep
  refine ⟨⋃ i, Set.range (Uf i), ?_, ?_, ?_⟩
  · -- the union is a base
    refine ⟨?_, ?_⟩
    · intro U hU
      obtain ⟨i, hi⟩ := mem_iUnion.1 hU
      obtain ⟨s, rfl⟩ := hi
      exact hUo i s
    · intro V hV _
      have key : ∀ x ∈ V, ∃ U ∈ (⋃ i, Set.range (Uf i)), x ∈ U ∧ U ⊆ V := by
        intro x hx
        obtain ⟨r, hr, hball'⟩ := (hopen V).1 hV x hx
        obtain ⟨n', hn'⟩ := exists_nat_one_div_lt (half_pos hr)
        have heq : (⋃ s, W n' s) = univ := (hW n').1.1
        have hcovx : x ∈ ⋃ s, W n' s := by
          rw [heq]
          exact mem_univ x
        obtain ⟨s, hs⟩ := mem_iUnion.1 hcovx
        have hxU : x ∈ Uf n' s := hFU n' s (subset_closure hs)
        obtain ⟨c, hc⟩ := hcen n' s.1 s.2
        have hxc : ρ c x < 1 / ((n' : ℝ) + 1) := hc (hUV n' s hxU)
        refine ⟨Uf n' s, mem_iUnion.2 ⟨n', mem_range.2 ⟨s, rfl⟩⟩, hxU, ?_⟩
        intro y hy
        have hyc : ρ c y < 1 / ((n' : ℝ) + 1) := hc (hUV n' s hy)
        have h1 := htri x c y
        have h2 := hsymm x c
        apply hball' y
        linarith
      refine ⟨{U | U ∈ (⋃ i, Set.range (Uf i)) ∧ U ⊆ V}, fun U hU => hU.1, ?_⟩
      ext x
      constructor
      · intro hx
        obtain ⟨U, hU, hxU, hUV'⟩ := key x hx
        exact mem_sUnion.2 ⟨U, ⟨hU, hUV'⟩, hxU⟩
      · intro hx
        obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 hx
        exact hU.2 hxU
  · exact ⟨fun i => Set.range (Uf i), fun i => locFinSet_range_aux
      (locFinFamily_of_sub_aux (A := fun s : ↥(𝒱 i) => (s : Set X)) (hlf i) (fun s => hUV i s)), rfl⟩
  · intro U hU
    obtain ⟨i, hi⟩ := mem_iUnion.1 hU
    obtain ⟨s, rfl⟩ := hi
    exact (Ind_le_pred_iff_aux _ n).2 (hfr i s)

/-- Helper: (ii) implies (iii), with `Y` the union of the frontiers and `Z = X \ Y`. -/
private theorem part_ii_to_iii {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ)
    (B : Set (Set X)) (hB : IsBase B) (hσ : IsSigmaLocallyFiniteSet B)
    (hfr : ∀ U ∈ B, Ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) :
    ∃ Y Z : Set X, Y ∪ Z = univ ∧ Ind ↥Y ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) ∧
      Ind ↥Z ≤ ((0 : ℤ) : WithTop ℤ) := by
  obtain ⟨F, hF, hBF⟩ := hσ
  obtain ⟨Y, hYdef⟩ : ∃ Y : Set X, Y = ⋃ U ∈ B, frontier U := ⟨_, rfl⟩
  have hYmem : ∀ x, x ∈ Y ↔ ∃ U ∈ B, x ∈ frontier U := by
    intro x
    rw [hYdef]
    simp only [mem_iUnion, exists_prop]
  have hFrY : ∀ U ∈ B, frontier U ⊆ Y := by
    intro U hU x hx
    exact (hYmem x).2 ⟨U, hU, hx⟩
  refine ⟨Y, Yᶜ, Set.union_compl_self Y, ?_, ?_⟩
  · -- Ind Y ≤ n - 1
    rcases n with _ | k
    · have hE : IsEmpty ↥Y := ⟨fun y => by
        obtain ⟨U, hU, hyU⟩ := (hYmem y.1).1 y.2
        have hEU : IsEmpty ↥(frontier U) := (Ind_le_pred_iff_aux _ 0).1 (hfr U hU)
        exact hEU.false ⟨y.1, hyU⟩⟩
      exact (Ind_le_pred_iff_aux _ 0).2 hE
    · have e : (((k + 1 : ℕ) : ℤ) - 1 : ℤ) = (k : ℤ) := by push_cast; ring
      rw [e]
      have hcov : IsClosedCover (fun s : ↥B => (Subtype.val ⁻¹' frontier s.1 : Set ↥Y)) := by
        refine ⟨?_, fun s => isClosed_frontier.preimage continuous_subtype_val⟩
        show (⋃ s : ↥B, (Subtype.val ⁻¹' frontier s.1 : Set ↥Y)) = univ
        ext y
        simp only [mem_iUnion, mem_univ, iff_true, mem_preimage]
        obtain ⟨U, hU, hyU⟩ := (hYmem y.1).1 y.2
        exact ⟨⟨U, hU⟩, hyU⟩
      have hsig : IsSigmaLocallyFiniteFamily
          (fun s : ↥B => (Subtype.val ⁻¹' frontier s.1 : Set ↥Y)) := by
        refine ⟨fun m => {s : ↥B | s.1 ∈ F m}, fun m => ?_, ?_⟩
        · have hFm := hF m
          unfold LocallyFiniteSet LocallyFiniteFamily at hFm
          unfold LocallyFiniteFamily
          intro y
          obtain ⟨N, hN, hfin⟩ := hFm y.1
          refine ⟨Subtype.val ⁻¹' N, ⟨hN.1.preimage continuous_subtype_val, hN.2⟩, ?_⟩
          have hinj : Function.Injective
              (fun s : ↥({s : ↥B | s.1 ∈ F m}) => (⟨s.1.1, s.2⟩ : ↥(F m))) := by
            intro s t hst
            have h1 : s.1.1 = t.1.1 := congrArg (fun p : ↥(F m) => (p : Set X)) hst
            exact Subtype.ext (Subtype.ext h1)
          refine (Set.Finite.preimage hinj.injOn hfin).subset ?_
          intro s hs
          obtain ⟨z, hz1, hz2⟩ := hs
          have hzf : (z : X) ∈ frontier s.1.1 := hz2
          have hzc : (z : X) ∈ closure s.1.1 := frontier_subset_closure hzf
          exact mem_closure_iff.1 hzc N hN.1 hz1
        · intro s
          have hs : s.1 ∈ ⋃ n, F n := by
            rw [← hBF]
            exact s.2
          obtain ⟨m, hm⟩ := mem_iUnion.1 hs
          exact ⟨m, hm⟩
      have hFk : ∀ s : ↥B, Ind ↥(Subtype.val ⁻¹' frontier s.1 : Set ↥Y) ≤ ((k : ℤ) : WithTop ℤ) := by
        intro s
        have h1 := hfr s.1 s.2
        rw [e] at h1
        rw [Ind_eq_of_homeomorphic (homeomorphic_preimage_subtype_aux Y (frontier s.1)
          (hFrY s.1 s.2))]
        exact h1
      exact Ind_le_of_isMetrizable_of_isSigmaLocallyFiniteClosedCover (isMetrizable_subset hX Y)
        _ hcov hsig k hFk
  · -- Ind Yᶜ ≤ 0
    have hZM : IsMetrizable ↥Yᶜ := isMetrizable_subset hX Yᶜ
    obtain ⟨B', hB'def⟩ : ∃ B' : Set (Set ↥Yᶜ),
        B' = (fun U : Set X => (Subtype.val ⁻¹' U : Set ↥Yᶜ)) '' B := ⟨_, rfl⟩
    have hB'open : ∀ W ∈ B', IsOpen W := by
      intro W hW
      rw [hB'def] at hW
      obtain ⟨U, hU, rfl⟩ := hW
      exact (hB.1 U hU).preimage continuous_subtype_val
    have hB'base : IsBase B' := by
      refine ⟨hB'open, ?_⟩
      intro V hV _
      obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hV
      refine ⟨{W | W ∈ B' ∧ W ⊆ Subtype.val ⁻¹' O}, fun W hW => hW.1, ?_⟩
      ext z
      constructor
      · intro hz
        have hz' : (z : X) ∈ O := hz
        obtain ⟨A', hA'B, hOA'⟩ := hB.2 O hO ⟨z.1, hz'⟩
        have hzA : z.1 ∈ ⋃₀ A' := by
          rw [← hOA']
          exact hz'
        obtain ⟨U, hUA', hzU⟩ := mem_sUnion.1 hzA
        have hUB : U ∈ B := hA'B hUA'
        have hUO : U ⊆ O := by
          rw [hOA']
          exact subset_sUnion_of_mem hUA'
        refine mem_sUnion.2 ⟨Subtype.val ⁻¹' U, ⟨?_, fun y hy => hUO hy⟩, hzU⟩
        rw [hB'def]
        exact ⟨U, hUB, rfl⟩
      · intro hz
        obtain ⟨W, hW, hzW⟩ := mem_sUnion.1 hz
        exact hW.2 hzW
    have hB'σ : IsSigmaLocallyFiniteSet B' := by
      refine ⟨fun k => (fun U : Set X => (Subtype.val ⁻¹' U : Set ↥Yᶜ)) '' F k,
        fun k => locFinSet_preimage_aux Yᶜ (hF k), ?_⟩
      rw [hB'def, hBF, Set.image_iUnion]
    have hB'clopen : ∀ W ∈ B', IsClopen W := by
      intro W hW
      rw [hB'def] at hW
      obtain ⟨U, hU, rfl⟩ := hW
      have heq : (Subtype.val ⁻¹' U : Set ↥Yᶜ) = Subtype.val ⁻¹' closure U := by
        ext z
        constructor
        · intro hz
          exact subset_closure hz
        · intro hz
          by_contra hn
          have hfrU : (z : X) ∈ frontier U := ⟨hz, by rw [(hB.1 U hU).interior_eq]; exact hn⟩
          exact z.2 (hFrY U hU hfrU)
      refine ⟨?_, ?_⟩
      · show IsClosed (Subtype.val ⁻¹' U : Set ↥Yᶜ)
        rw [heq]
        exact isClosed_closure.preimage continuous_subtype_val
      · exact (hB.1 U hU).preimage continuous_subtype_val
    exact Ind_le_zero_of_isMetrizable_isSigmaLocallyFinite_clopen_base hZM hB'base hB'σ hB'clopen

/-- Helper: from (iii) to (i), using 7.3.7 and the closed subspace theorem 7.1.3. -/
private theorem part_iii_to_i {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ)
    (Y Z : Set X) (hcov : Y ∪ Z = univ) (hY : Ind ↥Y ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ))
    (hZ : Ind ↥Z ≤ ((0 : ℤ) : WithTop ℤ)) : Ind X ≤ ((n : ℤ) : WithTop ℤ) := by
  refine (Ind_le_iff X n).2 ?_
  have hNY : IsNormalSpace ↥Y := by
    have : TopologicalSpace.MetrizableSpace ↥Y :=
      isMetrizable_iff_metrizableSpace.1 (isMetrizable_subset hX Y)
    exact isNormalSpace_iff_t4Space.2 inferInstance
  show ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V →
      ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift n ↥(frontier U)
  intro A V hA hV hAV
  obtain ⟨U, hUo, hAU, hcl, hdisj⟩ :=
    exists_isOpen_subset_closure_subset_disjoint_frontier_of_Ind_subspace_le_zero hX Z hZ A V
      hA hV hAV
  have hFY : frontier U ⊆ Y := by
    intro x hx
    rcases (show x ∈ Y ∪ Z by rw [hcov]; exact mem_univ x) with h | h
    · exact h
    · have hmem : x ∈ Z ∩ frontier U := ⟨h, hx⟩
      exact absurd hmem (Set.eq_empty_iff_forall_notMem.1 hdisj x)
  have hM : Ind ↥(Subtype.val ⁻¹' frontier U : Set ↥Y) ≤ Ind ↥Y :=
    Ind_closed_subspace_le hNY (Subtype.val ⁻¹' frontier U)
      (isClosed_frontier.preimage continuous_subtype_val)
  have hfrU : Ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
    rw [← Ind_eq_of_homeomorphic (homeomorphic_preimage_subtype_aux Y (frontier U) hFY)]
    exact hM.trans hY
  exact ⟨U, hUo, hAU, subset_closure.trans hcl, (Ind_le_pred_iff_aux ↥(frontier U) n).1 hfrU⟩

/-- Engelking 7.3.8. For a metrizable space `X` and a natural number `n`, the Brouwer-Čech dimension
`Ind X` is at most `n` iff `X` has a σ-locally finite base whose members have boundaries of `Ind` at most `n - 1`
iff `X` is the union of a subspace of `Ind` at most `n - 1` and a subspace of `Ind` at most `0`.
The three conditions are stated here as the two equivalences `(i ↔ ii)` and `(ii ↔ iii)`. -/
theorem Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ) :
    (Ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B ∧
        ∀ U ∈ B, Ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) ∧
    ((∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B ∧
        ∀ U ∈ B, Ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) ↔
      ∃ Y Z : Set X, Y ∪ Z = univ ∧ Ind ↥Y ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) ∧
        Ind ↥Z ≤ ((0 : ℤ) : WithTop ℤ)) := by
  refine ⟨⟨fun h => part_i_to_ii hX n h, ?_⟩, ⟨?_, ?_⟩⟩
  · rintro ⟨B, hB, hσ, hfr⟩
    obtain ⟨Y, Z, hcov, hY, hZ⟩ := part_ii_to_iii hX n B hB hσ hfr
    exact part_iii_to_i hX n Y Z hcov hY hZ
  · rintro ⟨B, hB, hσ, hfr⟩
    exact part_ii_to_iii hX n B hB hσ hfr
  · rintro ⟨Y, Z, hcov, hY, hZ⟩
    exact part_i_to_ii hX n (part_iii_to_i hX n Y Z hcov hY hZ)

end Engelking
