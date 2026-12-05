import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Helper: the identity `X_M → X` is continuous, since `X_M` is finer than `X`. -/
private theorem continuous_id_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X) :
    @Continuous (ModifiedSpace X M) X (modifiedSpaceTopology M) _ id :=
  continuous_def.2 fun _ hs => @isOpen_modified_of_isOpen X _ M _ hs

/-- Engelking 5.1.22. The sets `U ∪ K`, with `U` open in `X` and `K` a subset of the complement of `M`,
form a topology on `X`. -/
theorem isTopologyFamily_modifiedTopology {X : Type u} [TopologicalSpace X] (M : Set X) :
    IsTopologyFamily {W : Set X | ∃ U : Set X, IsOpen U ∧ ∃ K : Set X, K ⊆ Mᶜ ∧ W = U ∪ K} := by
  let _ := modifiedTopology M
  exact isTopologyFamily_isOpen

/-- Engelking 5.1.22. The topology of `X_M` is finer than the topology of `X`. -/
theorem finer_modifiedTopology {X : Type u} [TopologicalSpace X] (M : Set X) :
    Finer (modifiedTopology M) (inferInstance : TopologicalSpace X) := by
  intro U hU
  exact isOpen_modified_of_isOpen hU

/-- Engelking 5.1.22. The complement of `M` is open in `X_M`. -/
theorem isOpen_compl_modifiedTopology {X : Type u} [TopologicalSpace X] (M : Set X) :
    IsOpen[modifiedTopology M] Mᶜ := by
  exact ⟨∅, isOpen_empty, Mᶜ, subset_rfl, (empty_union _).symm⟩

/-- Engelking 5.1.22. Every subset of the complement of `M` is open in `X_M`. -/
theorem isOpen_subset_compl_modifiedTopology {X : Type u} [TopologicalSpace X] (M : Set X) :
    ∀ K : Set X, K ⊆ Mᶜ → IsOpen[modifiedTopology M] K := by
  intro K hK
  exact ⟨∅, isOpen_empty, K, hK, (empty_union _).symm⟩

/-- Engelking 5.1.22. The complement of `M`, as a subspace of `X_M`, is discrete. -/
theorem discreteTopology_compl_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X) :
    DiscreteTopology ↥(toModifiedSpace M '' Mᶜ) := by
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨y, x, hx, rfl⟩
  rw [isOpen_induced_iff]
  refine ⟨{toModifiedSpace M x}, ?_, ?_⟩
  · exact isOpen_subset_compl_modifiedTopology M {x} (singleton_subset_iff.2 hx)
  · ext ⟨z, hz⟩
    simp [Subtype.ext_iff]

/-- Engelking 5.1.22. The set `M` is closed in `X_M`. -/
theorem isClosed_self_modifiedTopology {X : Type u} [TopologicalSpace X] (M : Set X) :
    IsClosed[modifiedTopology M] M :=
  (@isOpen_compl_iff X M (modifiedTopology M)).mp (isOpen_compl_modifiedTopology M)

/-- Engelking 5.1.22. The subspace topology on `M` induced from `X_M` agrees with the one induced from `X`. -/
theorem induced_val_modifiedTopology_eq {X : Type u} [TopologicalSpace X] (M : Set X) :
    TopologicalSpace.induced (Subtype.val : M → X) (modifiedTopology M) =
      TopologicalSpace.induced (Subtype.val : M → X) (inferInstance : TopologicalSpace X) := by
  refine TopologicalSpace.ext_iff.2 fun V => ?_
  simp only [isOpen_induced_iff]
  constructor
  · rintro ⟨W, ⟨U, hU, K, hK, rfl⟩, rfl⟩
    refine ⟨U, hU, ?_⟩
    ext ⟨m, hm⟩
    show m ∈ U ↔ m ∈ U ∪ K
    constructor
    · exact fun h => Or.inl h
    · rintro (h | h)
      · exact h
      · exact absurd hm (hK h)
  · rintro ⟨U, hU, rfl⟩
    exact ⟨U, isOpen_modified_of_isOpen hU, rfl⟩

/-- Engelking 5.1.22. If `X` is a `T₀`-space, so is `X_M`. -/
theorem t0Space_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X) [T0Space X] :
    T0Space (ModifiedSpace X M) := by
  rw [t0Space_iff_inseparable]
  intro x y h
  have h' : Inseparable (id x : X) (id y : X) :=
    h.map (continuous_id_modifiedSpace (X := X) M)
  exact h'.eq

/-- Engelking 5.1.22. If `X` is a `T₁`-space, so is `X_M`. -/
theorem t1Space_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X) [T1Space X] :
    T1Space (ModifiedSpace X M) := by
  constructor
  intro x
  have hopen : @IsOpen (ModifiedSpace X M) (modifiedSpaceTopology M) ({x}ᶜ : Set X) :=
    @isOpen_modified_of_isOpen X _ M _ isOpen_compl_singleton
  exact (@isOpen_compl_iff (ModifiedSpace X M) {x} (modifiedSpaceTopology M)).mp hopen

/-- Engelking 5.1.22. If `X` is a `T₂`-space, so is `X_M`. -/
theorem t2Space_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X) [T2Space X] :
    T2Space (ModifiedSpace X M) := by
  constructor
  intro x y hxy
  obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := T2Space.t2 (X := X) hxy
  exact ⟨U, V, @isOpen_modified_of_isOpen X _ M U hU, @isOpen_modified_of_isOpen X _ M V hV,
    hxU, hyV, hd⟩

/-- Engelking 5.1.22. If `X` is a regular (`T₃`) space, so is `X_M`. -/
theorem isRegularSpace_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X)
    (h : IsRegularSpace X) : IsRegularSpace (ModifiedSpace X M) := by
  obtain ⟨hT1, hreg⟩ := h
  have := hT1
  refine ⟨t1Space_modifiedSpace M, fun x F hF hx => ?_⟩
  obtain ⟨U, hU, K, hK, hFc⟩ := hF.isOpen_compl
  have hmem : ∀ y : X, y ∉ F ↔ (y ∈ U ∨ y ∈ K) := fun y => Set.ext_iff.1 hFc y
  have hUF : ∀ y : X, y ∈ U → y ∉ F := fun y hyU => (hmem y).2 (Or.inl hyU)
  by_cases hxU : x ∈ U
  · obtain ⟨V1, V2, h1, h2, hx1, hUV2, hd⟩ :=
      hreg x Uᶜ hU.isClosed_compl (fun h' => h' hxU)
    exact ⟨V1, V2, @isOpen_modified_of_isOpen X _ M _ h1, @isOpen_modified_of_isOpen X _ M _ h2,
      hx1, fun y hy => hUV2 (fun hyU => hUF y hyU hy), hd⟩
  · have hxK : x ∈ K := ((hmem x).1 hx).resolve_left hxU
    exact ⟨{x}, {x}ᶜ, isOpen_subset_compl_modifiedTopology M {x} (singleton_subset_iff.2 (hK hxK)),
      @isOpen_modified_of_isOpen X _ M _ isOpen_compl_singleton, mem_singleton x,
      fun y hy hyx => hx (mem_singleton_iff.1 hyx ▸ hy), inter_compl_self _⟩

/-- Engelking 5.1.22. If `X` is a Tychonoff (`T₃½`) space, so is `X_M`. -/
theorem isTychonoff_modifiedSpace {X : Type u} [TopologicalSpace X] (M : Set X)
    (h : IsTychonoff X) : IsTychonoff (ModifiedSpace X M) := by
  classical
  obtain ⟨hT1, hfun⟩ := h
  have := hT1
  have : T1Space (ModifiedSpace X M) := t1Space_modifiedSpace M
  refine ⟨t1Space_modifiedSpace M, fun x F hF hx => ?_⟩
  obtain ⟨U, hU, K, hK, hFc⟩ := hF.isOpen_compl
  have hmem : ∀ y : X, y ∉ F ↔ (y ∈ U ∨ y ∈ K) := fun y => Set.ext_iff.1 hFc y
  have hUF : ∀ y : X, y ∈ U → y ∉ F := fun y hyU => (hmem y).2 (Or.inl hyU)
  by_cases hxU : x ∈ U
  · obtain ⟨g, hg, hg0, hg1⟩ := hfun x Uᶜ hU.isClosed_compl (fun h' => h' hxU)
    exact ⟨g, hg.comp (continuous_id_modifiedSpace M), hg0,
      fun y hy => hg1 y (fun hyU => hUF y hyU hy)⟩
  · have hxK : x ∈ K := ((hmem x).1 hx).resolve_left hxU
    have hclopen : IsClopen ({x} : Set (ModifiedSpace X M)) :=
      ⟨isClosed_singleton, isOpen_subset_compl_modifiedTopology M {x} (singleton_subset_iff.2 (hK hxK))⟩
    have hfr : ∀ a ∈ frontier ({x} : Set (ModifiedSpace X M)), (0 : unitInterval) = 1 := by
      intro a ha
      simp [hclopen.frontier_eq] at ha
    have hcont : Continuous (Set.piecewise ({x} : Set (ModifiedSpace X M))
        (fun _ => (0 : unitInterval)) (fun _ => (1 : unitInterval))) :=
      Continuous.piecewise hfr continuous_const continuous_const
    refine ⟨Set.piecewise ({x} : Set (ModifiedSpace X M)) (fun _ => (0 : unitInterval))
      (fun _ => (1 : unitInterval)), hcont, by simp [Set.piecewise], fun y hy => ?_⟩
    have hyx : y ∉ ({x} : Set (ModifiedSpace X M)) := fun hyx => hx (mem_singleton_iff.1 hyx ▸ hy)
    simp [Set.piecewise, hyx]

/-! ### A non-normal modified space

The witness is `X = (ℕ ∪ {∞}) × (D ∪ {∞})`, where `D` is an uncountable discrete set, and
`M = X ∖ {(∞, ∞)}`. The space `X` is compact Hausdorff. In `X_M` the points of `{(∞, ∞)}` are
isolated, and the sets `A = {∞} × D` and `B = ℕ × {∞}` are disjoint closed subsets of `X_M` that
cannot be separated. -/

-- LOCAL DEF: the countable discrete space `ℕ`, lifted to `Type u`.
private abbrev CNat : Type u := ULift.{u} ℕ

-- LOCAL DEF: an uncountable set, carrying the discrete topology.
private def CReal : Type u := ULift.{u} ℝ

private instance : TopologicalSpace CReal.{u} := ⊥

private instance : DiscreteTopology CReal.{u} := ⟨rfl⟩

private theorem not_countable_CReal : ¬ (Set.univ : Set CReal.{u}).Countable := by
  intro hc
  apply Cardinal.not_countable_real
  have hinj : Function.Injective (fun x : ℝ => (ULift.up.{u} x : CReal.{u})) :=
    fun x y hxy => congrArg ULift.down hxy
  have := hc.preimage hinj
  exact Set.Countable.mono (fun x _ => Set.mem_preimage.2 (Set.mem_univ _)) this

-- LOCAL DEF: the compact Hausdorff space `X = (ℕ ∪ {∞}) × (D ∪ {∞})`.
private abbrev CProd : Type u := OnePoint.{u} CNat.{u} × OnePoint.{u} CReal.{u}

-- LOCAL DEF: the point `(∞, ∞)`.
private def corner : CProd.{u} := (OnePoint.infty, OnePoint.infty)

-- LOCAL DEF: the subspace `M = X ∖ {(∞, ∞)}`.
private def CSub : Set CProd.{u} := {p | p ≠ corner.{u}}

-- LOCAL DEF: the set `A = {∞} × D`.
private def CA : Set CProd.{u} := {p | p.1 = (OnePoint.infty : OnePoint CNat.{u}) ∧ p.2 ≠ (OnePoint.infty : OnePoint CReal.{u})}

-- LOCAL DEF: the set `B = ℕ × {∞}`.
private def CB : Set CProd.{u} := {p | p.2 = (OnePoint.infty : OnePoint CReal.{u}) ∧ p.1 ≠ (OnePoint.infty : OnePoint CNat.{u})}

/-- Helper: no two open sets of `X` with `A ⊆ U`, `B ⊆ V` are disjoint. -/
private lemma no_separation_CProd (U V : Set CProd.{u}) (hU : IsOpen U) (hV : IsOpen V)
    (hAU : ∀ p : CProd.{u}, p.1 = (OnePoint.infty : OnePoint CNat.{u}) → p.2 ≠ (OnePoint.infty : OnePoint CReal.{u}) → p ∈ U)
    (hBV : ∀ p : CProd.{u}, p.2 = (OnePoint.infty : OnePoint CReal.{u}) → p.1 ≠ (OnePoint.infty : OnePoint CNat.{u}) → p ∈ V)
    (hd : U ∩ V = ∅) : False := by
  -- For each natural `k`, a neighbourhood `v k` of `∞` such that `(k, α) ∈ V` for `α ∈ v k`.
  have hVk : ∀ k : CNat.{u}, ∃ v : Set (OnePoint CReal.{u}), IsOpen v ∧ OnePoint.infty ∈ v ∧
      ∀ α : CReal.{u}, OnePoint.some α ∈ v → ((OnePoint.some k, OnePoint.some α) : CProd.{u}) ∈ V := by
    intro k
    obtain ⟨u', v', -, hv', hku, hvinf, hsub⟩ := isOpen_prod_iff.1 hV (OnePoint.some k) (OnePoint.infty : OnePoint CReal.{u})
      (hBV (OnePoint.some k, (OnePoint.infty : OnePoint CReal.{u})) rfl (OnePoint.coe_ne_infty k))
    exact ⟨v', hv', hvinf, fun α hα => hsub (Set.mk_mem_prod hku hα)⟩
  choose v hvo hvinf hvV using hVk
  -- The complements of the `v k` in `D` are finite.
  have hfin : ∀ k : CNat.{u}, ((OnePoint.some ⁻¹' v k : Set CReal.{u}))ᶜ.Finite := fun k =>
    ((OnePoint.isOpen_iff_of_mem' (hvinf k)).1 (hvo k)).1.finite_of_discrete
  have hcount : (⋃ k : CNat.{u}, ((OnePoint.some ⁻¹' v k : Set CReal.{u}))ᶜ).Countable :=
    Set.countable_iUnion fun k => (hfin k).countable
  -- Hence some `α ∈ D` lies in every `v k`.
  obtain ⟨α, hα⟩ : ∃ α : CReal.{u}, α ∉ ⋃ k : CNat.{u}, ((OnePoint.some ⁻¹' v k : Set CReal.{u}))ᶜ := by
    by_contra hcon
    push Not at hcon
    exact not_countable_CReal (Set.Countable.mono (fun α _ => hcon α) hcount)
  have hαv : ∀ k : CNat.{u}, OnePoint.some α ∈ v k := fun k => by
    by_contra h
    exact hα (Set.mem_iUnion.2 ⟨k, h⟩)
  -- A neighbourhood of `(∞, α)` in `U` contains `u × w`, with `u` a neighbourhood of `∞`.
  obtain ⟨u, w, hu, hw, huinf, hαw, hsubU⟩ := isOpen_prod_iff.1 hU (OnePoint.infty : OnePoint CNat.{u}) (OnePoint.some α)
    (hAU ((OnePoint.infty : OnePoint CNat.{u}), OnePoint.some α) rfl (OnePoint.coe_ne_infty α))
  -- Such a `u` contains some `↑k`, since `ℕ` is infinite.
  obtain ⟨k, hk⟩ : ∃ k : CNat.{u}, OnePoint.some k ∈ u := by
    by_contra hcon
    push Not at hcon
    have hcomp := ((OnePoint.isOpen_iff_of_mem' huinf).1 hu).1
    have huniv : (OnePoint.some ⁻¹' u : Set CNat.{u})ᶜ = Set.univ := by
      ext k
      exact ⟨fun _ => Set.mem_univ _, fun _ => hcon k⟩
    rw [huniv] at hcomp
    exact (Set.infinite_univ (α := CNat.{u})) hcomp.finite_of_discrete
  have h1 : ((OnePoint.some k, OnePoint.some α) : CProd.{u}) ∈ U := hsubU (Set.mk_mem_prod hk hαw)
  have h2 : ((OnePoint.some k, OnePoint.some α) : CProd.{u}) ∈ V := hvV k α (hαv k)
  have h3 : ((OnePoint.some k, OnePoint.some α) : CProd.{u}) ∈ U ∩ V := ⟨h1, h2⟩
  rw [hd] at h3
  exact h3

/-- Helper: the space `X_M` for `X = (ℕ ∪ {∞}) × (D ∪ {∞})` and `M = X ∖ {(∞, ∞)}` is not normal. -/
private lemma not_isNormal_CSub : ¬ IsNormalSpace (ModifiedSpace CProd.{u} CSub.{u}) := by
  intro h
  obtain ⟨-, hsep⟩ := h
  have hAc : IsClosed[modifiedTopology CSub.{u}] CA.{u} := by
    refine (@isOpen_compl_iff CProd.{u} CA.{u} (modifiedTopology CSub.{u})).1 ?_
    refine ⟨{p | p.1 ≠ (OnePoint.infty : OnePoint CNat.{u})}, isOpen_ne.preimage continuous_fst,
      {corner.{u}}, ?_, ?_⟩
    · exact Set.singleton_subset_iff.2 fun h => h rfl
    · ext ⟨a, b⟩
      by_cases ha : a = OnePoint.infty <;> by_cases hb : b = OnePoint.infty <;>
        simp [CA, corner, ha, hb]
  have hBc : IsClosed[modifiedTopology CSub.{u}] CB.{u} := by
    refine (@isOpen_compl_iff CProd.{u} CB.{u} (modifiedTopology CSub.{u})).1 ?_
    refine ⟨{p | p.2 ≠ (OnePoint.infty : OnePoint CReal.{u})}, isOpen_ne.preimage continuous_snd,
      {corner.{u}}, ?_, ?_⟩
    · exact Set.singleton_subset_iff.2 fun h => h rfl
    · ext ⟨a, b⟩
      by_cases ha : a = OnePoint.infty <;> by_cases hb : b = OnePoint.infty <;>
        simp [CB, corner, ha, hb]
  have hdisj : CA.{u} ∩ CB.{u} = ∅ := by
    ext ⟨a, b⟩
    simp only [CA, CB, Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false]
    rintro ⟨⟨_, h2⟩, ⟨h3, _⟩⟩
    exact h2 h3
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hsep CA.{u} CB.{u} hAc hBc hdisj
  obtain ⟨U1, hU1, K1, hK1, rfl⟩ := hU
  obtain ⟨V1, hV1, K2, hK2, rfl⟩ := hV
  have hAU' : ∀ p : CProd.{u}, p.1 = (OnePoint.infty : OnePoint CNat.{u}) → p.2 ≠ (OnePoint.infty : OnePoint CReal.{u}) → p ∈ U1 := by
    intro p h1 h2
    rcases hAU (show p ∈ CA.{u} from ⟨h1, h2⟩) with h | h
    · exact h
    · exact (hK1 h (fun e => h2 (congrArg Prod.snd e))).elim
  have hBV' : ∀ p : CProd.{u}, p.2 = (OnePoint.infty : OnePoint CReal.{u}) → p.1 ≠ (OnePoint.infty : OnePoint CNat.{u}) → p ∈ V1 := by
    intro p h1 h2
    rcases hBV (show p ∈ CB.{u} from ⟨h1, h2⟩) with h | h
    · exact h
    · exact (hK2 h (fun e => h2 (congrArg Prod.fst e))).elim
  have hd : U1 ∩ V1 = ∅ := by
    rw [Set.eq_empty_iff_forall_notMem] at hUV ⊢
    intro p hp
    exact hUV p ⟨Or.inl hp.1, Or.inl hp.2⟩
  exact no_separation_CProd U1 V1 hU1 hV1 hAU' hBV' hd

/-- Helper: the compact Hausdorff space `X` above is normal. -/
private lemma isNormal_CProd : IsNormalSpace CProd.{u} :=
  isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 5.1.22. Normality is not preserved by `X ↦ X_M`: there is a normal space `X` and a subset `M`
such that `X_M` is not normal. -/
theorem not_forall_isNormalSpace_modifiedSpace :
    ¬ ∀ (X : Type u) [TopologicalSpace X] (M : Set X),
      IsNormalSpace X → IsNormalSpace (ModifiedSpace X M) := by
  intro h
  exact not_isNormal_CSub (h CProd.{u} CSub.{u} isNormal_CProd)

/-- Engelking 5.1.22. Normality is not preserved by `X ↦ X_M` even for compact `X`: there is a compact
(Hausdorff, in Engelking's sense) space `X` and a subset `M` such that `X_M` is not normal. -/
theorem not_forall_isCompactSpace_modifiedSpace_isNormalSpace :
    ¬ ∀ (X : Type u) [TopologicalSpace X] (M : Set X),
      Engelking.IsCompactSpace X → IsNormalSpace (ModifiedSpace X M) := by
  intro h
  exact not_isNormal_CSub (h CProd.{u} CSub.{u} ⟨inferInstance, inferInstance⟩)

/-- Engelking 5.1.22. The modified topology is in general different from the original one: for the real
line with the universe lifted to `u`, some `M` gives a topology `X_M` different from that of `X`. -/
theorem exists_modifiedTopology_ne_inferInstance :
    ∃ M : Set (ULift.{u} ℝ),
      modifiedTopology M ≠ (inferInstance : TopologicalSpace (ULift.{u} ℝ)) := by
  refine ⟨∅, fun h => ?_⟩
  have hopen : IsOpen[modifiedTopology (∅ : Set (ULift.{u} ℝ))] ({0} : Set (ULift.{u} ℝ)) :=
    isOpen_subset_compl_modifiedTopology _ {0} (by simp)
  rw [h] at hopen
  exact not_isOpen_singleton (0 : ULift.{u} ℝ) hopen

end Engelking
