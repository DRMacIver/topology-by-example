import Engelking.Glossary.Ch7
import Engelking.Ch6.S6_2.I6_2_13
import Engelking.Ch7.S7_1.I7_1_6
import Engelking.Ch7.S7_1.I7_1_8
import Engelking.Ch7.S7_1.I7_1_D_dim_subspace
import Engelking.Ch7.S7_1.I7_1_D_dim_homeo
open Set Topology
namespace Engelking

universe u

/-! ### Values at the level `-1` -/

/-- Helper: every level value is at least `-1`. -/
private theorem sum79_levelValue_ge (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: `ind X ≤ -1` exactly when `X` is empty. -/
private theorem sum79_ind_le_neg_one (X : Type u) [TopologicalSpace X] :
    ind X ≤ ((-1 : ℤ) : WithTop ℤ) ↔ IsEmpty X := by
  constructor
  · intro h
    have h1 : ind X = ((-1 : ℤ) : WithTop ℤ) :=
      le_antisymm h (by unfold ind; exact sum79_levelValue_ge _)
    exact (ind_eq_neg_one_iff X).1 h1
  · intro h
    exact ((ind_eq_neg_one_iff X).2 h).le

/-- Helper: `Ind X ≤ -1` exactly when `X` is empty. -/
private theorem sum79_Ind_le_neg_one (X : Type u) [TopologicalSpace X] :
    Ind X ≤ ((-1 : ℤ) : WithTop ℤ) ↔ IsEmpty X := by
  constructor
  · intro h
    have h1 : Ind X = ((-1 : ℤ) : WithTop ℤ) :=
      le_antisymm h (by unfold Ind; exact sum79_levelValue_ge _)
    exact (Ind_eq_neg_one_iff X).1 h1
  · intro h
    exact ((Ind_eq_neg_one_iff X).2 h).le

/-- Helper: `dim X ≤ -1` exactly when `X` is empty. -/
private theorem sum79_dim_le_neg_one (X : Type u) [TopologicalSpace X] :
    dim X ≤ ((-1 : ℤ) : WithTop ℤ) ↔ IsEmpty X := by
  constructor
  · intro h
    have h1 : dim X = ((-1 : ℤ) : WithTop ℤ) :=
      le_antisymm h (by unfold dim; exact sum79_levelValue_ge _)
    exact (dimLE_neg_one_iff X).1 ((dim_eq_neg_one_iff X).1 h1)
  · intro h
    exact ((dim_eq_neg_one_iff X).2 ((dimLE_neg_one_iff X).2 h)).le

/-- Helper: the empty sum. -/
private theorem sum79_isEmpty_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] :
    IsEmpty (Σ s, X s) ↔ ∀ s, IsEmpty (X s) := by
  constructor
  · intro h s
    exact ⟨fun a => h.false ⟨s, a⟩⟩
  · intro h
    exact ⟨fun p => (h p.1).false p.2⟩

/-! ### Closed embeddings and the level conditions (7.1.1 and 7.1.3 style transfer) -/

/-- Helper: the codomain restriction of a closed embedding into a set containing its range is again a
closed embedding. -/
private theorem sum79_codRestrict_isClosedEmbedding {Y X : Type u} [TopologicalSpace Y]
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

/-- Level form of the closed-subspace transfer for `ind`: a closed embedding `f : Y → X` carries the
level condition `IndLEShift k` from `X` down to `Y`. -/
private theorem sum79_indLEShift_of_closedEmbedding (k : ℕ) :
    ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : Y → X),
      IsClosedEmbedding f → IndLEShift k X → IndLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f _ h
    have : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => this.false (f y)⟩
  | succ k ih =>
    intro X Y _ _ f hf h y V hV
    obtain ⟨O, hO, hOV⟩ := hf.isEmbedding.isInducing.isOpen_iff.1 hV.1
    have hyO : y ∈ f ⁻¹' O := by
      rw [hOV]
      exact hV.2
    obtain ⟨U, hU, hUO, hk⟩ := h (f y) O ⟨hO, hyO⟩
    have hU' : IsNbhd y (f ⁻¹' U) := ⟨hU.1.preimage hf.continuous, hU.2⟩
    refine ⟨f ⁻¹' U, hU', ?_, ?_⟩
    · intro z hz
      have hzO : z ∈ f ⁻¹' O := hUO hz
      rw [← hOV]
      exact hzO
    · have hmaps : ∀ z ∈ frontier (f ⁻¹' U), f z ∈ frontier U := by
        intro z hz
        rw [hU'.1.frontier_eq] at hz
        rw [hU.1.frontier_eq]
        exact ⟨map_mem_closure hf.continuous hz.1 (fun _ hx => hx), fun hfz => hz.2 hfz⟩
      have hcl : IsClosedEmbedding (f ∘ (Subtype.val : frontier (f ⁻¹' U) → Y)) :=
        hf.comp (IsClosed.isClosedEmbedding_subtypeVal isClosed_frontier)
      have hg := sum79_codRestrict_isClosedEmbedding hcl (frontier U) (fun z => hmaps z.1 z.2)
      exact ih _ _ _ hg hk

/-- Level form of the closed-subspace transfer for `Ind`. -/
private theorem sum79_indLargeLEShift_of_closedEmbedding (k : ℕ) :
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
      have hg := sum79_codRestrict_isClosedEmbedding hcl (frontier U)
        (fun y => hmaps y.1 y.2)
      exact ih _ _ _ hg hk

/-! ### Sums of `ind` and `Ind` -/

/-- The frontier of the image of an open set under the inclusion of a summand. -/
private theorem sum79_frontier_image_sigmaMk {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (s : S) {U : Set (X s)} (hU : IsOpen U) :
    frontier (Sigma.mk s '' U : Set (Σ t, X t)) = Sigma.mk s '' frontier U := by
  have hcl : closure (Sigma.mk s '' U : Set (Σ t, X t)) = Sigma.mk s '' closure U :=
    (IsClosedEmbedding.sigmaMk (i := s)).closure_image_eq U
  have hop : IsOpen (Sigma.mk s '' U : Set (Σ t, X t)) :=
    (IsOpenEmbedding.sigmaMk (i := s)).isOpenMap U hU
  rw [hop.frontier_eq, hU.frontier_eq, hcl]
  exact (Set.image_sdiff (IsEmbedding.sigmaMk (i := s)).injective _ _).symm

/-- Level `k + 1` of the small inductive dimension of a sum is built from the summands. -/
private theorem sum79_indLEShift_sigma_succ {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (k : ℕ) (h : ∀ s, IndLEShift (k + 1) (X s)) :
    IndLEShift (k + 1) (Σ s, X s) := by
  rintro ⟨s, a⟩ V hV
  have hVs : IsNbhd a (Sigma.mk s ⁻¹' V) := ⟨hV.1.preimage continuous_sigmaMk, hV.2⟩
  obtain ⟨U, hU, hUV, hfr⟩ := h s a (Sigma.mk s ⁻¹' V) hVs
  have hopen : IsOpen (Sigma.mk s '' U : Set (Σ t, X t)) :=
    (IsOpenEmbedding.sigmaMk (i := s)).isOpenMap U hU.1
  refine ⟨Sigma.mk s '' U, ⟨hopen, ⟨a, hU.2, rfl⟩⟩, ?_, ?_⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact hUV hb
  · have e : ↥(frontier U) ≃ₜ ↥(frontier (Sigma.mk s '' U : Set (Σ t, X t))) :=
      ((IsEmbedding.sigmaMk (i := s)).homeomorphImage (frontier U)).trans
        (Homeomorph.setCongr (sum79_frontier_image_sigmaMk s hU.1).symm)
    exact sum79_indLEShift_of_closedEmbedding k _ _ e.symm e.symm.isClosedEmbedding hfr

/-- Engelking 7.1.9. For the topological sum `⊕_{s∈S} X_s` of regular spaces, the small inductive
dimension `ind` of the sum is at most `n` exactly when `ind X_s ≤ n` for every summand. -/
theorem ind_sigma_le_iff_forall {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, IsRegularSpace (X s)) (n : ℤ) (hn : -1 ≤ n) :
    ind (Σ s, X s) ≤ ((n : ℤ) : WithTop ℤ) ↔ ∀ s, ind (X s) ≤ ((n : ℤ) : WithTop ℤ) := by
  have _ := hX
  rcases eq_or_ne n (-1) with rfl | hn1
  · simp only [sum79_ind_le_neg_one, sum79_isEmpty_sigma]
  · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ n by omega)
    simp only [ind_le_iff]
    constructor
    · intro h s
      exact sum79_indLEShift_of_closedEmbedding (m + 1) _ (X s) (Sigma.mk s)
        IsClosedEmbedding.sigmaMk h
    · intro h
      exact sum79_indLEShift_sigma_succ m h

/-! ### Sums of `Ind` -/

/-- The frontier of a sum-set: a point of the summand `s` lies in the frontier of `{p | p.2 ∈ U p.1}`
exactly when its coordinate lies in the frontier of `U s`. -/
private theorem sum79_mem_frontier_sigma_iff {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {U : ∀ s, Set (X s)} (hU : ∀ s, IsOpen (U s)) (s : S) (b : X s) :
    (⟨s, b⟩ : Σ t, X t) ∈ frontier {p : Σ t, X t | p.2 ∈ U p.1} ↔ b ∈ frontier (U s) := by
  have hW : IsOpen {p : Σ t, X t | p.2 ∈ U p.1} :=
    isOpen_sigma_iff.2 fun t => hU t
  rw [hW.frontier_eq, (hU s).frontier_eq]
  constructor
  · rintro ⟨hcl, hnot⟩
    refine ⟨?_, hnot⟩
    by_contra hb
    obtain ⟨N, hN, hbN, hNdisj⟩ : ∃ N : Set (X s), IsOpen N ∧ b ∈ N ∧ N ∩ U s = ∅ := by
      rw [mem_closure_iff] at hb
      push Not at hb
      obtain ⟨N, hN, hbN, hne⟩ := hb
      exact ⟨N, hN, hbN, hne⟩
    have hO : IsOpen (Sigma.mk s '' N : Set (Σ t, X t)) :=
      (IsOpenEmbedding.sigmaMk (i := s)).isOpenMap N hN
    obtain ⟨p, hpO, hpW⟩ := mem_closure_iff.1 hcl _ hO ⟨b, hbN, rfl⟩
    obtain ⟨c, hcN, rfl⟩ := hpO
    have hcU : c ∈ U s := hpW
    have hmem : c ∈ N ∩ U s := ⟨hcN, hcU⟩
    rw [hNdisj] at hmem
    exact hmem
  · rintro ⟨hb, hnot⟩
    refine ⟨?_, hnot⟩
    exact map_mem_closure (continuous_sigmaMk (i := s)) hb (fun c hc => hc)

/-- The map from the sum of the frontiers of the pieces to the frontier of the sum-set. -/
private def sum79_frontierMap {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {U : ∀ s, Set (X s)} (hU : ∀ s, IsOpen (U s)) :
    (Σ s, ↥(frontier (U s))) → ↥(frontier {p : Σ t, X t | p.2 ∈ U p.1}) :=
  fun p => ⟨⟨p.1, p.2.1⟩, (sum79_mem_frontier_sigma_iff hU p.1 p.2.1).2 p.2.2⟩

/-- Level form of 7.1.9 for `Ind`: the level `k` of a sum of spaces. -/
private theorem sum79_indLargeLEShift_sigma (k : ℕ) :
    ∀ (S : Type u) (X : S → Type u) [∀ s, TopologicalSpace (X s)],
      (∀ s, IndLargeLEShift k (X s)) → IndLargeLEShift k (Σ s, X s) := by
  induction k with
  | zero =>
    intro S X _ h
    have h0 : ∀ s, IsEmpty (X s) := h
    show IsEmpty (Σ s, X s)
    exact sum79_isEmpty_sigma.2 h0
  | succ k ih =>
    intro S X _ h A V hA hV hAV
    have hU : ∀ s, ∃ U : Set (X s), IsOpen U ∧ Sigma.mk s ⁻¹' A ⊆ U ∧ U ⊆ Sigma.mk s ⁻¹' V ∧
        IndLargeLEShift k ↥(frontier U) := fun s =>
      h s (Sigma.mk s ⁻¹' A) (Sigma.mk s ⁻¹' V) (hA.preimage continuous_sigmaMk)
        (hV.preimage continuous_sigmaMk) (fun b hb => hAV hb)
    choose U hUo hAU hUV hfr using hU
    refine ⟨{p : Σ s, X s | p.2 ∈ U p.1}, isOpen_sigma_iff.2 fun s => hUo s,
      fun p hp => hAU p.1 hp, fun p hp => hUV p.1 hp, ?_⟩
    -- The frontier of the new open set is the sum of the frontiers of the pieces.
    have hτc : Continuous (sum79_frontierMap hUo) := by
      refine Continuous.subtype_mk ?_ _
      exact continuous_sigma_iff.2 fun s => continuous_sigmaMk.comp continuous_subtype_val
    have hτi : Function.Injective (sum79_frontierMap hUo) := by
      rintro ⟨s, a⟩ ⟨t, b⟩ hab
      have h1 : (⟨s, a.1⟩ : Σ t, X t) = ⟨t, b.1⟩ := congrArg Subtype.val hab
      obtain ⟨rfl, hh⟩ := Sigma.mk.inj_iff.1 h1
      have hab' : a.1 = b.1 := eq_of_heq hh
      rw [Subtype.ext hab']
    have hτs : Function.Surjective (sum79_frontierMap hUo) := by
      rintro ⟨⟨t, c⟩, hq⟩
      have hc : c ∈ frontier (U t) := (sum79_mem_frontier_sigma_iff hUo t c).1 hq
      exact ⟨⟨t, ⟨c, hc⟩⟩, rfl⟩
    have hτo : IsOpenMap (sum79_frontierMap hUo) := by
      intro O hO
      have hNex : ∀ s, ∃ N : Set (X s), IsOpen N ∧
          Subtype.val ⁻¹' N = {a : ↥(frontier (U s)) | (⟨s, a⟩ : Σ t, ↥(frontier (U t))) ∈ O} :=
        fun s => isOpen_induced_iff.1 (hO.preimage continuous_sigmaMk)
      choose N hNo hNeq using hNex
      have hEq : sum79_frontierMap hUo '' O =
          Subtype.val ⁻¹' {p : Σ s, X s | p.2 ∈ N p.1} := by
        ext q
        constructor
        · rintro ⟨p, hpO, rfl⟩
          obtain ⟨s, a⟩ := p
          have ha : a ∈ Subtype.val ⁻¹' N s := by
            rw [hNeq s]
            exact hpO
          exact ha
        · intro hq
          obtain ⟨⟨t, c⟩, hqW⟩ := q
          have hc : c ∈ N t := hq
          have hcF : c ∈ frontier (U t) := (sum79_mem_frontier_sigma_iff hUo t c).1 hqW
          refine ⟨⟨t, ⟨c, hcF⟩⟩, ?_, rfl⟩
          have hm : (⟨c, hcF⟩ : ↥(frontier (U t))) ∈ Subtype.val ⁻¹' N t := hc
          rw [hNeq t] at hm
          exact hm
      have hVo : IsOpen {p : Σ s, X s | p.2 ∈ N p.1} := isOpen_sigma_iff.2 fun s => hNo s
      rw [hEq]
      exact hVo.preimage continuous_subtype_val
    have hopen := IsOpenEmbedding.of_continuous_injective_isOpenMap hτc hτi hτo
    let H := hopen.isEmbedding.toHomeomorphOfSurjective hτs
    have hsum : IndLargeLEShift k (Σ s, ↥(frontier (U s))) :=
      ih _ (fun s => ↥(frontier (U s))) (fun s => hfr s)
    exact sum79_indLargeLEShift_of_closedEmbedding k _ _ H.symm H.symm.isClosedEmbedding hsum

/-- Engelking 7.1.9. For the topological sum `⊕_{s∈S} X_s` of normal spaces, the large inductive
dimension `Ind` of the sum is at most `n` exactly when `Ind X_s ≤ n` for every summand. -/
theorem Ind_sigma_le_iff_forall {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, IsNormalSpace (X s)) (n : ℤ) (hn : -1 ≤ n) :
    Ind (Σ s, X s) ≤ ((n : ℤ) : WithTop ℤ) ↔ ∀ s, Ind (X s) ≤ ((n : ℤ) : WithTop ℤ) := by
  have _ := hX
  rcases eq_or_ne n (-1) with rfl | hn1
  · simp only [sum79_Ind_le_neg_one, sum79_isEmpty_sigma]
  · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ n by omega)
    simp only [Ind_le_iff]
    constructor
    · intro h s
      exact sum79_indLargeLEShift_of_closedEmbedding (m + 1) _ (X s) (Sigma.mk s)
        IsClosedEmbedding.sigmaMk h
    · intro h
      exact sum79_indLargeLEShift_sigma (m + 1) S X h


/-! ### Gluing functions on the summands -/

open scoped Classical in
/-- A function on the sum that is `F` on the summand `s` and constant `c` on the other summands. -/
private noncomputable def sum79_sigmaGlue {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (s : S) (F : X s → unitInterval) (c : unitInterval) : (Σ t, X t) → unitInterval :=
  fun p => if h : p.1 = s then F (cast (congrArg X h) p.2) else c

private theorem sum79_sigmaGlue_continuous {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)]
    (s : S) {F : X s → unitInterval} (hF : Continuous F) (c : unitInterval) :
    Continuous (sum79_sigmaGlue s F c) := by
  refine continuous_sigma fun t => ?_
  by_cases h : t = s
  · subst h
    convert hF using 1
    funext y
    simp [sum79_sigmaGlue]
  · have hfun : (fun y : X t => sum79_sigmaGlue s F c ⟨t, y⟩) = fun _ => c := by
      funext y
      simp [sum79_sigmaGlue, h]
    rw [hfun]
    exact continuous_const

private theorem sum79_sigmaGlue_mk {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (s : S) (F : X s → unitInterval) (c : unitInterval) (y : X s) :
    sum79_sigmaGlue s F c ⟨s, y⟩ = F y := by
  simp [sum79_sigmaGlue]

private theorem sum79_sigmaGlue_ne {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {s t : S} (h : t ≠ s) (F : X s → unitInterval) (c : unitInterval) (y : X t) :
    sum79_sigmaGlue s F c ⟨t, y⟩ = c := by
  simp [sum79_sigmaGlue, h]

/-! ### Sums of `dim` -/

/-- Helper: a sum of Tychonoff spaces is Tychonoff. -/
private theorem sum79_isTychonoff_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hXT : ∀ s, IsTychonoff (X s)) : IsTychonoff (Σ s, X s) := by
  have hT1 : ∀ t, T1Space (X t) := fun t => (isTychonoff_iff.1 (hXT t)).1
  have hCR : ∀ t, CompletelyRegularSpace (X t) := fun t => (isTychonoff_iff.1 (hXT t)).2
  have hT1' : T1Space (Σ t, X t) := by
    have : ∀ t, T1Space (X t) := hT1
    infer_instance
  refine isTychonoff_iff.2 ⟨hT1', ⟨fun p K hK hpK => ?_⟩⟩
  obtain ⟨s, y⟩ := p
  have hKs : IsClosed (Sigma.mk s ⁻¹' K : Set (X s)) := hK.preimage continuous_sigmaMk
  obtain ⟨g, hg, hgy, hgK⟩ := (hCR s).completely_regular y _ hKs hpK
  refine ⟨sum79_sigmaGlue s g 1, sum79_sigmaGlue_continuous s hg 1, ?_, ?_⟩
  · rw [sum79_sigmaGlue_mk]
    exact hgy
  · rintro ⟨t, z⟩ hq
    show sum79_sigmaGlue s g 1 ⟨t, z⟩ = 1
    by_cases h' : t = s
    · subst h'
      rw [sum79_sigmaGlue_mk]
      exact hgK hq
    · exact sum79_sigmaGlue_ne h' g 1 z

/-- Helper: `dim X_s ≤ dim ⊕ X_t` for every summand, by the extension property of the clopen
summand (7.1.8). -/
private theorem sum79_dim_component_le {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hXT : ∀ s, IsTychonoff (X s)) (s : S) : dim (X s) ≤ dim (Σ t, X t) := by
  have hT : IsTychonoff (Σ t, X t) := sum79_isTychonoff_sigma hXT
  have hsub : dim ↥(Set.range (Sigma.mk s : X s → Σ t, X t)) ≤ dim (Σ t, X t) := by
    apply dim_subspace_le_dim_of_forall_exists_extension hT (Set.range (Sigma.mk s : X s → Σ t, X t))
    intro f
    let F : X s → unitInterval := fun a =>
      f ⟨Sigma.mk s a, ⟨a, rfl⟩⟩
    have hF : Continuous F :=
      f.continuous.comp (Continuous.subtype_mk continuous_sigmaMk _)
    refine ⟨⟨sum79_sigmaGlue s F 0, sum79_sigmaGlue_continuous s hF 0⟩, ?_⟩
    rintro ⟨_, a, rfl⟩
    show sum79_sigmaGlue s F 0 (Sigma.mk s a) = f ⟨Sigma.mk s a, ⟨a, rfl⟩⟩
    exact sum79_sigmaGlue_mk s F 0 a
  have heq : dim (X s) = dim ↥(Set.range (Sigma.mk s : X s → Σ t, X t)) :=
    dim_eq_of_homeomorphic (hXT s)
      (isTychonoff_subspace_of_isTychonoff hT (Set.range (Sigma.mk s : X s → Σ t, X t)))
      (homeomorphic_iff_nonempty.2 ⟨(IsEmbedding.sigmaMk (i := s)).toHomeomorph⟩)
  rw [heq]
  exact hsub

/-- Helper: the shrinking form (7.1.6 (ii)) of `dim X ≤ m` for a Tychonoff space. -/
private theorem sum79_dim_le_iff_shrink {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (m : ℕ) : dim X ≤ ((m : ℤ) : WithTop ℤ) ↔
      ∀ (k : ℕ) (U : Fin k → Set X), IsFunctionallyOpenCover U →
        ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsFunctionallyOpen (V i)) ∧
          OrderLE V (m : ℤ) :=
  (dim_le_tfae_of_isTychonoff hX m).out 1 2

/-- Helper: if every summand has `dim ≤ m`, then the sum has `dim ≤ m`. The proof uses the
shrinking form of 7.1.6 on each summand and glues the shrinkings into one family on the sum. -/
private theorem sum79_dim_sigma_le {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hXT : ∀ s, IsTychonoff (X s)) (m : ℕ)
    (hdim : ∀ s, dim (X s) ≤ ((m : ℤ) : WithTop ℤ)) :
    dim (Σ t, X t) ≤ ((m : ℤ) : WithTop ℤ) := by
  have hT : IsTychonoff (Σ t, X t) := sum79_isTychonoff_sigma hXT
  refine (sum79_dim_le_iff_shrink hT m).2 ?_
  intro k U hU
  have hcomp : ∀ s, ∃ V : Fin k → Set (X s),
      IsShrinking (fun i => Sigma.mk s ⁻¹' U i) V ∧ (∀ i, IsFunctionallyOpen (V i)) ∧
        OrderLE V (m : ℤ) := by
    intro s
    apply (sum79_dim_le_iff_shrink (hXT s) m).1 (hdim s) k (fun i => Sigma.mk s ⁻¹' U i)
    refine ⟨?_, fun i => ?_⟩
    · refine Set.eq_univ_of_forall fun a => ?_
      obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (Set.eq_univ_iff_forall.1 hU.1 (Sigma.mk s a))
      exact Set.mem_iUnion.2 ⟨i, hi⟩
    · obtain ⟨f, hf, hfeq⟩ := hU.2 i
      refine ⟨fun a => f (Sigma.mk s a), hf.comp continuous_sigmaMk, ?_⟩
      rw [← Set.preimage_compl, hfeq]
      rfl
  choose V hVsh hVo hVord using hcomp
  have hwit : ∀ s i, ∃ g : X s → unitInterval, Continuous g ∧ (V s i)ᶜ = g ⁻¹' {0} :=
    fun s i => hVo s i
  choose g hg hgeq using hwit
  have key1 : ∀ s i a, a ∈ V s i → g s i a ≠ 0 := by
    intro s i a ha h0
    have : a ∈ (V s i)ᶜ := by
      rw [hgeq s i]
      exact h0
    exact this ha
  have key2 : ∀ s i a, g s i a ≠ 0 → a ∈ V s i := by
    intro s i a h
    by_contra hV
    have : a ∈ (V s i)ᶜ := hV
    rw [hgeq s i] at this
    exact h this
  refine ⟨fun i => (fun p : Σ s, X s => g p.1 i p.2) ⁻¹' {0}ᶜ, ⟨?_, ?_⟩, ?_, ?_⟩
  · refine Set.eq_univ_of_forall fun p => ?_
    obtain ⟨s, a⟩ := p
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (Set.eq_univ_iff_forall.1 (hVsh s).1 a)
    exact Set.mem_iUnion.2 ⟨i, key1 s i a hi⟩
  · intro i p hp
    obtain ⟨s, a⟩ := p
    have ha : a ∈ V s i := key2 s i a hp
    exact (hVsh s).2 i ha
  · intro i
    refine ⟨fun p : Σ s, X s => g p.1 i p.2, ?_, ?_⟩
    · exact continuous_sigma fun s => hg s i
    · ext p
      simp
  · intro F hF
    refine eq_empty_iff_forall_notMem.2 ?_
    rintro ⟨s, a⟩ hall
    have hmem : a ∈ ⋂ i ∈ F, V s i := Set.mem_iInter₂.2 fun i hi =>
      key2 s i a (Set.mem_iInter₂.1 hall i hi)
    rw [hVord s F hF] at hmem
    exact hmem

/-- Engelking 7.1.9. For the topological sum `⊕_{s∈S} X_s` of Tychonoff spaces, the covering
dimension `dim` of the sum is at most `n` exactly when `dim X_s ≤ n` for every summand. -/
theorem dim_sigma_le_iff_forall {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, IsTychonoff (X s)) (n : ℤ) (hn : -1 ≤ n) :
    dim (Σ s, X s) ≤ ((n : ℤ) : WithTop ℤ) ↔ ∀ s, dim (X s) ≤ ((n : ℤ) : WithTop ℤ) := by
  rcases eq_or_ne n (-1) with rfl | hn1
  · simp only [sum79_dim_le_neg_one, sum79_isEmpty_sigma]
  · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ n by omega)
    constructor
    · intro h s
      exact le_trans (sum79_dim_component_le hX s) h
    · intro h
      exact sum79_dim_sigma_le hX m h

end Engelking
