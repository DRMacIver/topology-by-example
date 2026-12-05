import Engelking.Glossary.Ch7
import Engelking.Ch3.S3_6.I3_6_4
import Engelking.Ch3.S3_6.I3_6_8
import Engelking.Ch7.S7_1.I7_1_3
import Engelking.Ch7.S7_1.I7_1_14
open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind Y` is never below `-1`. -/
private theorem ind_ge_neg_one_of (Y : Type u) [TopologicalSpace Y] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind Y := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: the codomain restriction of a closed embedding into a set containing its range is again a
closed embedding. -/
private theorem closedEmb_codRestrict {Y X : Type u} [TopologicalSpace Y]
    [TopologicalSpace X] {f : Y → X} (hf : IsClosedEmbedding f) (T : Set X) (hT : ∀ y, f y ∈ T) :
    IsClosedEmbedding (Set.codRestrict f T hT) := by
  refine ⟨?_, ?_⟩
  · exact (IsEmbedding.subtypeVal).of_comp_iff.1 hf.isEmbedding
  · have hrange : Set.range (Set.codRestrict f T hT) = Subtype.val ⁻¹' Set.range f := by
      ext y
      constructor
      · rintro ⟨z, rfl⟩
        exact ⟨z, rfl⟩
      · rintro ⟨z, hz⟩
        exact ⟨z, Subtype.ext hz⟩
    rw [hrange]
    exact hf.isClosed_range.preimage continuous_subtype_val

/-- Helper: the level form of closed embedding monotonicity of `IndLargeLEShift`, proved by induction
on the level `k`. -/
private theorem levels_of_closedEmbedding (k : ℕ) :
    ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : Y → X),
      IsClosedEmbedding f → IndLargeLEShift k X → IndLargeLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f _ h
    have : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => this.false (f y)⟩
  | succ k ih =>
    intro X Y _ _ f hf h A V hA hV hAV
    obtain ⟨O, hO, hOV⟩ := hf.isEmbedding.isInducing.isOpen_iff.1 hV
    have hfA : f '' A ⊆ O := by
      rintro _ ⟨a, ha, rfl⟩
      have : a ∈ f ⁻¹' O := by
        rw [hOV]
        exact hAV ha
      exact this
    have hfAc : IsClosed (f '' A) := hf.isClosedMap A hA
    obtain ⟨U, hU, hAU, hUO, hk⟩ := h (f '' A) O hfAc hO hfA
    have hU' : IsOpen (f ⁻¹' U) := hU.preimage hf.continuous
    refine ⟨f ⁻¹' U, hU', ?_, ?_, ?_⟩
    · intro a ha
      exact hAU ⟨a, ha, rfl⟩
    · intro y hy
      have : y ∈ f ⁻¹' O := hUO hy
      rw [hOV] at this
      exact this
    · have hmaps : ∀ y ∈ frontier (f ⁻¹' U), f y ∈ frontier U := by
        intro y hy
        rw [hU'.frontier_eq] at hy
        rw [hU.frontier_eq]
        exact ⟨map_mem_closure hf.continuous hy.1 (fun z hz => hz), hy.2⟩
      have hcl : IsClosedEmbedding (f ∘ (Subtype.val : frontier (f ⁻¹' U) → Y)) :=
        hf.comp (IsClosed.isClosedEmbedding_subtypeVal (isClosed_frontier : IsClosed (frontier (f ⁻¹' U))))
      have hg := closedEmb_codRestrict hcl (frontier U)
        (fun y => hmaps y.1 y.2)
      exact ih _ _ _ hg hk

/-- Helper: a homeomorphism transports the level condition `IndLargeLEShift k`. -/
private theorem levels_of_homeo (k : ℕ) {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (h : X ≃ₜ Y) (hX : IndLargeLEShift k X) : IndLargeLEShift k Y :=
  levels_of_closedEmbedding k X Y h.symm h.symm.isClosedEmbedding hX

/-- Helper: for a closed set `S ⊆ T` of an ambient space, the level condition passes from `T` to `S`. -/
private theorem levels_of_closed_subset (k : ℕ) {Z : Type u} [TopologicalSpace Z] (S T : Set Z)
    (hS : IsClosed S) (hST : S ⊆ T) (h : IndLargeLEShift k ↥T) : IndLargeLEShift k ↥S :=
  levels_of_closedEmbedding k ↥T ↥S _
    (closedEmb_codRestrict hS.isClosedEmbedding_subtypeVal T (fun y => hST y.2)) h

/-- Helper: if every level `IndLargeLEShift k` of `B` gives that of `A`, then `Ind A ≤ Ind B`. -/
private theorem ind_le_of_levels {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    (h : ∀ k : ℕ, IndLargeLEShift k B → IndLargeLEShift k A) : Ind A ≤ Ind B := by
  rcases eq_or_ne (Ind B) ⊤ with htop | hne
  · rw [htop]
    exact le_top
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 hne
  have hm1 : ((-1 : ℤ) : WithTop ℤ) ≤ ((m : ℤ) : WithTop ℤ) := by
    rw [hm]
    exact ind_ge_neg_one_of B
  have hm1' : (-1 : ℤ) ≤ m := WithTop.coe_le_coe.1 hm1
  rcases eq_or_lt_of_le hm1' with hm' | hm'
  · have hBeq : Ind B = ((-1 : ℤ) : WithTop ℤ) := by
      rw [← hm, ← hm']
    have hA0 : IsEmpty A := h 0 ((Ind_eq_neg_one_iff B).1 hBeq)
    have hAeq : Ind A = ((-1 : ℤ) : WithTop ℤ) := (Ind_eq_neg_one_iff A).2 hA0
    rw [hAeq, hBeq]
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le (by omega : 0 ≤ m)
    have hBn : Ind B ≤ ((n : ℤ) : WithTop ℤ) := hm.symm.le
    have hB : IndLargeLEShift (n + 1) B := (Ind_le_iff B n).1 hBn
    have hA : IndLargeLEShift (n + 1) A := h (n + 1) hB
    exact ((Ind_le_iff A n).2 hA).trans hm.le

/-- Helper: disjoint closed sets of a normal space have disjoint closures in `βX`. The Urysohn
function is extended to `βX` through the universal property. -/
private theorem disjoint_closure_stoneCechUnit_of_disjoint {X : Type u} [TopologicalSpace X]
    [T4Space X] {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isClosed hA hB hAB
  let g : X → unitInterval := fun x => ⟨f x, hfI x⟩
  have hg : Continuous g := Continuous.subtype_mk f.continuous _
  let φ := stoneCechExtend hg
  have hφ : Continuous φ := continuous_stoneCechExtend hg
  have hφe : ∀ x, φ (stoneCechUnit x) = g x := fun x => stoneCechExtend_stoneCechUnit hg x
  have hA0 : ∀ x ∈ A, g x = 0 := fun x hx => Subtype.ext (show f x = 0 from hf0 hx)
  have hB1 : ∀ x ∈ B, g x = 1 := fun x hx => Subtype.ext (show f x = 1 from hf1 hx)
  have hA' : closure (stoneCechUnit '' A) ⊆ φ ⁻¹' {0} := by
    apply closure_minimal _ (isClosed_singleton.preimage hφ)
    rintro _ ⟨x, hx, rfl⟩
    show φ (stoneCechUnit x) = 0
    rw [hφe]
    exact hA0 x hx
  have hB' : closure (stoneCechUnit '' B) ⊆ φ ⁻¹' {1} := by
    apply closure_minimal _ (isClosed_singleton.preimage hφ)
    rintro _ ⟨x, hx, rfl⟩
    show φ (stoneCechUnit x) = 1
    rw [hφe]
    exact hB1 x hx
  refine Set.disjoint_left.2 fun p hpA hpB => ?_
  have h0 : φ p = 0 := hA' hpA
  have h1 : φ p = 1 := hB' hpB
  rw [h0] at h1
  exact zero_ne_one h1

/-- Helper: for a closed subset `M` of a normal space `X`, the closure of `M` in `βX` is
homeomorphic to `βM` (Engelking 3.6.8, through the bridge to `betaCompactification`). -/
private theorem stoneCech_closed_homeo {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (M : Set X) (hM : IsClosed M) :
    Nonempty (StoneCech ↥M ≃ₜ ↥(closure (stoneCechUnit '' M))) := by
  have : T4Space X := isNormalSpace_iff_t4Space.1 hX
  have hXT : IsTychonoff X := isTychonoff_iff_t35Space.2 inferInstance
  have : T4Space ↥M := (IsClosed.isClosedEmbedding_subtypeVal hM).t4Space
  have hMT : IsTychonoff ↥M := isTychonoff_iff_t35Space.2 inferInstance
  obtain ⟨K, h, hh⟩ := closure_betaCompactification_closed_subspace_isCompactification hX hXT M hM
  obtain ⟨g, -⟩ := compactificationEquiv_betaCompactification_of_closure_closed_subspace hX hXT M hM
    hMT K ⟨h, hh⟩
  exact ⟨g.symm.trans h⟩

/-- Helper: the level-`k` form of 7.1.15, the inequality `Ind βX ≤ Ind X` direction for normal
spaces, proved by induction on the level. -/
private theorem levels_dir1 (k : ℕ) : ∀ (X : Type u) [TopologicalSpace X], IsNormalSpace X →
    IndLargeLEShift k (StoneCech X) → IndLargeLEShift k X := by
  induction k with
  | zero =>
    intro X _ _ h
    have : IsEmpty (StoneCech X) := h
    show IsEmpty X
    exact ⟨fun x => this.false (stoneCechUnit x)⟩
  | succ k ih =>
    intro X _ hX h
    have : T4Space X := isNormalSpace_iff_t4Space.1 hX
    have hβ : ∀ A V : Set (StoneCech X), IsClosed A → IsOpen V → A ⊆ V →
        ∃ U : Set (StoneCech X), IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift k ↥(frontier U) := h
    intro A V hA hV hAV
    have hcA : IsClosed (closure (stoneCechUnit '' A)) := isClosed_closure
    have hdisj : Disjoint A Vᶜ := disjoint_compl_right_iff_subset.2 hAV
    have hsep := disjoint_closure_stoneCechUnit_of_disjoint hA hV.isClosed_compl hdisj
    have hsub : closure (stoneCechUnit '' A) ⊆ Ex V := by
      intro p hp
      show p ∉ closure (stoneCechUnit '' Vᶜ)
      intro hpc
      exact Set.disjoint_left.1 hsep hp hpc
    obtain ⟨W, hW, hcAW, hWV, hk⟩ := hβ _ (Ex V) hcA (isOpen_Ex V) hsub
    have hWpre : IsOpen (stoneCechUnit ⁻¹' W) := hW.preimage continuous_stoneCechUnit
    have hfrW : closure (stoneCechUnit '' frontier (stoneCechUnit ⁻¹' W)) ⊆ frontier W := by
      refine closure_minimal ?_ isClosed_frontier
      rintro _ ⟨x, hx, rfl⟩
      rw [frontier, hWpre.interior_eq] at hx
      have hxcl : stoneCechUnit x ∈ closure W := by
        have : x ∈ stoneCechUnit ⁻¹' closure W :=
          closure_minimal (s := stoneCechUnit ⁻¹' W) (t := stoneCechUnit ⁻¹' closure W)
            (fun y hy => subset_closure (show stoneCechUnit y ∈ W from hy))
            (isClosed_closure.preimage continuous_stoneCechUnit) hx.1
        exact this
      have hxW : stoneCechUnit x ∉ W := hx.2
      show stoneCechUnit x ∈ frontier W
      rw [frontier, hW.interior_eq]
      exact ⟨hxcl, hxW⟩
    have hkM : IndLargeLEShift k ↥(closure (stoneCechUnit '' frontier (stoneCechUnit ⁻¹' W))) :=
      levels_of_closed_subset k _ _ isClosed_closure hfrW hk
    obtain ⟨Φ⟩ := stoneCech_closed_homeo hX (frontier (stoneCechUnit ⁻¹' W)) isClosed_frontier
    have hNorm : IsNormalSpace ↥(frontier (stoneCechUnit ⁻¹' W)) :=
      isNormalSpace_iff_t4Space.2 (IsClosed.isClosedEmbedding_subtypeVal isClosed_frontier).t4Space
    have hβF : IndLargeLEShift k (StoneCech ↥(frontier (stoneCechUnit ⁻¹' W))) :=
      levels_of_homeo k Φ.symm hkM
    have hAW : A ⊆ stoneCechUnit ⁻¹' W := fun a ha => hcAW (subset_closure ⟨a, ha, rfl⟩)
    have hUV : stoneCechUnit ⁻¹' W ⊆ V := by
      intro x hx
      by_contra hxV
      exact hWV hx (subset_closure ⟨x, hxV, rfl⟩)
    exact ⟨stoneCechUnit ⁻¹' W, hWpre, hAW, hUV, ih _ hNorm hβF⟩

/-- Helper: the level-`k` form of 7.1.15, the inequality `Ind X ≤ Ind βX` direction for normal
spaces, proved by induction on the level. -/
private theorem levels_dir2 (k : ℕ) : ∀ (X : Type u) [TopologicalSpace X], IsNormalSpace X →
    IndLargeLEShift k X → IndLargeLEShift k (StoneCech X) := by
  induction k with
  | zero =>
    intro X _ _ h
    have : IsEmpty X := h
    show IsEmpty (StoneCech X)
    refine ⟨fun p => ?_⟩
    have hr : Set.range (stoneCechUnit : X → StoneCech X) = ∅ := by
      ext q
      constructor
      · rintro ⟨x, _⟩
        exact isEmptyElim x
      · intro hq
        simp at hq
    have hu := (denseRange_stoneCechUnit : DenseRange (stoneCechUnit : X → StoneCech X)).closure_range
    rw [hr, closure_empty] at hu
    have hp : p ∈ (Set.univ : Set (StoneCech X)) := Set.mem_univ p
    rw [← hu] at hp
    simp at hp
  | succ k ih =>
    intro X _ hX h
    have : T4Space X := isNormalSpace_iff_t4Space.1 hX
    have h' : ∀ A V : Set X, IsClosed A → IsOpen V → A ⊆ V →
        ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift k ↥(frontier U) := h
    intro A V hA hV hAV
    have : NormalSpace (StoneCech X) := inferInstance
    obtain ⟨H, hH, hAH, hcH⟩ := normal_exists_closure_subset hA hV hAV
    obtain ⟨G, hG, hAG, hcG⟩ := normal_exists_closure_subset hA hH hAH
    have hC : IsClosed (stoneCechUnit ⁻¹' closure G) :=
      isClosed_closure.preimage continuous_stoneCechUnit
    have hO : IsOpen (stoneCechUnit ⁻¹' H) := hH.preimage continuous_stoneCechUnit
    have hCO : stoneCechUnit ⁻¹' closure G ⊆ stoneCechUnit ⁻¹' H :=
      fun x hx => hcG (show stoneCechUnit x ∈ closure G from hx)
    obtain ⟨U, hU, hCU, hUO, hk⟩ := h' _ _ hC hO hCO
    have hAE : A ⊆ Ex U := fun a ha =>
      Ex_mono (U := stoneCechUnit ⁻¹' G)
        (fun x hx => hCU (show stoneCechUnit x ∈ closure G from
          subset_closure (show stoneCechUnit x ∈ G from hx)))
        ((Ex_largest (U := stoneCechUnit ⁻¹' G) hG rfl) (hAG ha))
    have hEH : Ex U ⊆ closure H := by
      intro p hp
      by_contra hpH
      have hpc : p ∈ closure (stoneCechUnit '' Uᶜ) := by
        rw [mem_closure_iff]
        intro N hN hpN
        obtain ⟨x, hx⟩ := DenseRange.exists_mem_open
          (denseRange_stoneCechUnit : DenseRange (stoneCechUnit : X → StoneCech X))
          (hN.inter isClosed_closure.isOpen_compl) ⟨p, hpN, hpH⟩
        refine ⟨stoneCechUnit x, hx.1, x, ?_, rfl⟩
        intro hxU
        exact hx.2 (subset_closure (show stoneCechUnit x ∈ H from hUO hxU))
      exact hp hpc
    have hEV : Ex U ⊆ V := hEH.trans hcH
    have hfr := frontier_Ex_eq_closure_stoneCechUnit_frontier hX hU
    have hNorm : IsNormalSpace ↥(frontier U) :=
      isNormalSpace_iff_t4Space.2 (IsClosed.isClosedEmbedding_subtypeVal isClosed_frontier).t4Space
    obtain ⟨Φ⟩ := stoneCech_closed_homeo hX (frontier U) isClosed_frontier
    have hβF : IndLargeLEShift k (StoneCech ↥(frontier U)) := ih _ hNorm hk
    have Ψ : StoneCech ↥(frontier U) ≃ₜ ↥(frontier (Ex U)) :=
      Φ.trans (Homeomorph.setCongr hfr.symm)
    exact ⟨Ex U, isOpen_Ex U, hAE, hEV, levels_of_homeo k Ψ hβF⟩

/-- Engelking 7.1.15. For a normal space `X`, the Brouwer-Čech (large inductive) dimension of its
Čech-Stone compactification `βX` equals that of `X`. -/
theorem Ind_stoneCech_eq_Ind {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    Ind (StoneCech X) = Ind X := by
  apply le_antisymm
  · exact ind_le_of_levels (fun k h => levels_dir2 k X hX h)
  · exact ind_le_of_levels (fun k h => levels_dir1 k X hX h)

end Engelking
