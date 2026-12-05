module

public import Mathlib
public import Engelking.Glossary.S2_6
public import Engelking.Glossary.S3_3

@[expose] public section

/-!
# Glossary for Engelking, Section 3.4 (The compact-open topology on function spaces)

Conventions (book pp. 162-170):
* `Y^X` is the set of all *continuous* mappings `X → Y`, i.e. Mathlib's `C(X, Y)` (as in §2.6, D4).
  Its default topology is the **compact-open topology**, which is Mathlib's default
  `ContinuousMap.compactOpen` instance on `C(X, Y)`. The topologies of pointwise convergence and of
  uniform convergence from §2.6 are the non-instance defs `pointwiseTopology X Y` and
  `uniformTopology X`; statements must name them explicitly.
* `M(A, B) = {f ∈ Y^X : f(A) ⊂ B}` is `Engelking.Mset` (§2.6). `Φ_g`, `Ψ_h` are `Engelking.Phi`,
  `Engelking.Psi` (§2.6), and they are applied to the compact-open function spaces.
* The exponential mapping `Λ` is Mathlib's `ContinuousMap.curry`, which is defined with no hypotheses.
* `𝒵(X)`, the family of non-empty compact subspaces of a Hausdorff `X`, is `nonemptyCompactFamily X`
  (§3.3, D1 and the unindexed-family convention). Ordering it by `⊆` gives the book's `≤`.
* Families of mappings `F` (evenly continuous and uniformly regular families, restrictions `F|Z`) are
  `Set (X → Y)`. The book's `F ⊂ Y^X` is then a consequence, not an assumption (see
  `IsEvenlyContinuous.continuous`).
* Neighbourhoods are open sets containing the point (`Engelking.IsNbhd`, §1.1).

Item ids refer to `items/3.4.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

/-! ## The compact-open topology (3.4.D.compact-open-topology, 3.4.D.M-notation) -/

section CompactOpen

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Engelking 3.4.D.compact-open-topology (bridge): for a compact `C ⊂ X` and an open `U ⊂ Y`, the
set `M(C, U)` is open in the compact-open topology `ContinuousMap.compactOpen` on `Y^X = C(X, Y)`. -/
theorem isOpen_Mset_of_compact {C : Set X} {U : Set Y} (hC : IsCompact C) (hU : IsOpen U) :
    IsOpen (Mset C U) := by
  have h := ContinuousMap.isOpen_setOfPred_mapsTo hC hU
  convert h using 1
  ext f
  exact Set.mapsTo_iff_image_subset.symm

/-- Engelking 3.4.D.compact-open-topology (bridge): the compact-open topology is the topology generated
by the subbase `{M(C, U) : C compact in X, U open in Y}`. (Engelking's base `⋂_{i=1}^k M(C_i, U_i)`
is the usual base of this subbase, see 3.4.6.) -/
theorem compactOpen_eq_generateFrom_Mset :
    (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) =
      TopologicalSpace.generateFrom
        {S | ∃ (C : Set X) (U : Set Y), IsCompact C ∧ IsOpen U ∧ S = Mset C U} := by
  rw [ContinuousMap.compactOpen_eq]
  congr 1
  ext S
  constructor
  · rintro ⟨K, hK, U, hU, rfl⟩
    exact ⟨K, U, hK, hU, by ext f; exact Set.mapsTo_iff_image_subset⟩
  · rintro ⟨C, U, hC, hU, rfl⟩
    exact ⟨C, hC, U, hU, by ext f; exact Set.mapsTo_iff_image_subset⟩

end CompactOpen

/-! ## The family `𝒵(X)` ordered by inclusion (3.4.D.Z-X, 3.4.D.Z-X-directed) -/

/-- Engelking 3.4.D.Z-X-directed (bridge): the family `𝒵(X)` of non-empty compact subspaces of a
Hausdorff space `X`, ordered by `⊆` (Engelking's `C₂ ≤ C₁` iff `C₂ ⊂ C₁`), is directed: any two members
lie in their union, which is again a non-empty compact subspace. -/
theorem nonemptyCompactFamily_directed {X : Type*} [TopologicalSpace X] [T2Space X] :
    Directed (· ≤ ·) (fun Z : ↥(nonemptyCompactFamily X) => (Z : Set X)) := by
  have hcpt : ∀ Z : ↥(nonemptyCompactFamily X), IsCompact (Z : Set X) := fun Z =>
    isCompact_iff_compactSpace.2 Z.2.2.2
  intro Z W
  have hU : IsCompact ((Z : Set X) ∪ (W : Set X)) := (hcpt Z).union (hcpt W)
  have hne : ((Z : Set X) ∪ (W : Set X)).Nonempty := Z.2.1.mono subset_union_left
  refine ⟨⟨(Z : Set X) ∪ (W : Set X), hne, inferInstance, isCompact_iff_compactSpace.1 hU⟩,
    subset_union_left, subset_union_right⟩

/-! ## The maps `π^{C₁}_{C₂}` (3.4.D.pi-maps) -/

section PiMaps

/-- Engelking 3.4.D.pi-maps: for `C₂ ≤ C₁` (here `C₂ ⊆ C₁`), `π^{C₁}_{C₂} = Ψ_i : Y^{C₁} → Y^{C₂}`,
where `i : C₂ → C₁` is the inclusion. So `π^{C₁}_{C₂}(f) = f | C₂`. -/
def piMap {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {C₁ C₂ : Set X} (h : C₂ ⊆ C₁) :
    C(↥C₁, Y) → C(↥C₂, Y) :=
  Psi (⟨Set.inclusion h, continuous_inclusion h⟩ : C(↥C₂, ↥C₁))

/-- Engelking 3.4.D.pi-maps (bridge): `π^{C₁}_{C₂}(f)(t) = f(t)` for `t ∈ C₂`. -/
theorem piMap_apply {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {C₁ C₂ : Set X}
    (h : C₂ ⊆ C₁) (f : C(↥C₁, Y)) (t : ↥C₂) : piMap h f t = f ⟨t.1, h t.2⟩ :=
  rfl

end PiMaps

/-! ## Hemicompact spaces (3.4.D.hemicompact, 3.4.E) -/

/-- Engelking 3.4.D.hemicompact: a Hausdorff space `X` is *hemicompact* if in the family of all compact
subspaces of `X`, ordered by `⊂`, there is a countable cofinal subfamily `𝒦`: a countable family of
compact sets such that every compact set is contained in some member of `𝒦`. -/
def IsHemicompact (X : Type*) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∃ 𝒦 : Set (Set X), 𝒦.Countable ∧ (∀ K ∈ 𝒦, IsCompact K) ∧
    ∀ C : Set X, IsCompact C → ∃ K ∈ 𝒦, C ⊆ K

/-- Engelking 3.4.D.hemicompact (bridge): a hemicompact space has a sequence `K₀, K₁, …` of compact
sets such that every compact set lies in some `K_n`. The sequence form is the one translators will
usually need. -/
theorem isHemicompact_iff_exists_seq {X : Type*} [TopologicalSpace X] :
    IsHemicompact X ↔ T2Space X ∧ ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧
      ∀ C : Set X, IsCompact C → ∃ n, C ⊆ K n := by
  constructor
  · rintro ⟨hT, 𝒦, hc, hK, hcof⟩
    obtain ⟨K0, hK0, -⟩ := hcof ∅ isCompact_empty
    obtain ⟨g, hg⟩ := hc.exists_eq_range ⟨K0, hK0⟩
    refine ⟨hT, g, fun n => hK (g n) (by rw [hg]; exact mem_range_self n), fun C hC => ?_⟩
    obtain ⟨K, hK', hCK⟩ := hcof C hC
    rw [hg] at hK'
    obtain ⟨n, rfl⟩ := hK'
    exact ⟨n, hCK⟩
  · rintro ⟨hT, K, hK, hcof⟩
    refine ⟨hT, range K, Set.countable_range K, ?_, fun C hC => ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact hK n
    · obtain ⟨n, hn⟩ := hcof C hC
      exact ⟨K n, mem_range_self n, hn⟩

/-! ## Evenly continuous families (3.4.D.evenly-continuous, 3.4.D.evenly-continuous-continuity) -/

/-- Engelking 3.4.D.evenly-continuous: a family `F` of mappings `X → Y` is *evenly continuous* if for
every `x ∈ X`, `y ∈ Y` and neighbourhood `V` of `y` there are a neighbourhood `U` of `x` and a
neighbourhood `W` of `y` such that `f ∈ F` and `f(x) ∈ W` imply `f(U) ⊂ V`. -/
def IsEvenlyContinuous {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (F : Set (X → Y)) :
    Prop :=
  ∀ (x : X) (y : Y) (V : Set Y), IsNbhd y V →
    ∃ (U : Set X) (W : Set Y), IsNbhd x U ∧ IsNbhd y W ∧
      ∀ f ∈ F, f x ∈ W → ∀ u ∈ U, f u ∈ V

/-- Engelking 3.4.D.evenly-continuous-continuity (bridge): every member of an evenly continuous
family is continuous, so `F ⊂ Y^X`. -/
theorem IsEvenlyContinuous.continuous {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {F : Set (X → Y)} (h : IsEvenlyContinuous F) {f : X → Y} (hf : f ∈ F) : Continuous f := by
  refine continuous_def.2 fun V hV => isOpen_iff_forall_mem_open.2 fun x hx => ?_
  obtain ⟨U, W, hU, hW, hcond⟩ := h x (f x) V ⟨hV, hx⟩
  exact ⟨U, fun u hu => hcond f hf hW.2 u hu, hU.1, hU.2⟩

/-! ## Uniformly regular families (3.4.D.uniformly-regular) -/

/-- Engelking 3.4.D.uniformly-regular: a family `𝓕` of mappings `X → Y` is *uniformly regular* if for
every open cover `𝒱` of `Y` there is an open cover `𝒰` of `X` which refines every cover
`{f⁻¹(V) : V ∈ 𝒱}` with `f ∈ 𝓕`, i.e. each `U ∈ 𝒰` lies in some `f⁻¹(V)`, `V ∈ 𝒱`. -/
def IsUniformlyRegular {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (F : Set (X → Y)) :
    Prop :=
  ∀ 𝒱 : Set (Set Y), IsOpenCoverSet 𝒱 →
    ∃ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 ∧ ∀ f ∈ F, ∀ U ∈ 𝒰, ∃ V ∈ 𝒱, U ⊆ f ⁻¹' V

/-! ## Restrictions `F|Z` (3.4.D.F-restriction) -/

/-- Engelking 3.4.D.F-restriction: for a family `F` of mappings and `Z ⊂ X`, `F|Z = {f|Z : f ∈ F}`,
a family of mappings `Z → Y`. -/
def restrictFamily {X Y : Type*} (F : Set (X → Y)) (Z : Set X) : Set (Z → Y) :=
  (fun f : X → Y => fun z : Z => f z) '' F

/-- Engelking 3.4.D.F-restriction (bridge): `g ∈ F|Z` iff `g` is the restriction of some `f ∈ F`. -/
theorem mem_restrictFamily {X Y : Type*} {F : Set (X → Y)} {Z : Set X} {g : Z → Y} :
    g ∈ restrictFamily F Z ↔ ∃ f ∈ F, (fun z : Z => f z) = g :=
  Iff.rfl

end Engelking

end
