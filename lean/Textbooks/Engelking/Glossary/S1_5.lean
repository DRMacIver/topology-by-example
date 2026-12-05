module

public import Mathlib
public import Engelking.Glossary.S1_1
public import Engelking.Glossary.S1_2
public import Engelking.Glossary.S1_3
public import Engelking.Glossary.S1_4

@[expose] public section

/-!
# Glossary for Engelking, Section 1.5 (Axioms of separation)

Conventions as in `S1_1`.  Item ids refer to `items/1.5.json`.

Summary of choices:
* `T₀`, `T₁`, `T₂` are Mathlib's `T0Space`, `T1Space`, `T2Space` (bridges restate them in the
  book's wording);
* regular, Tychonoff, normal and perfectly normal spaces *include `T₁`* in the book; they are
  `IsRegularSpace`, `IsTychonoff`, `IsNormalSpace`, `IsPerfectlyNormal`, bridged to Mathlib's
  `T3Space`, `T35Space`, `T4Space`, `T6Space` (and `T1Space ∧ …`);
  (the prefix `Is` avoids clashing with Mathlib's `RegularSpace`, `NormalSpace`);
* the interval `I` is `unitInterval`;
* completely separated sets, functionally closed / open sets, covers, point-finite families,
  perfect spaces, retractions are new;
* the spaces of Examples 1.5.6, 1.5.9, 1.5.21 are given as types with topologies.
-/

open Set Filter Topology TopologicalSpace unitInterval

namespace Engelking

universe u

/-! ### `T₀`, `T₁`, `T₂` -/

section Tn

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.5.D.T0-space (bridge): `T0Space X` says exactly that for distinct `x₁ x₂` some open
set contains exactly one of them. -/
theorem t0Space_iff_exists_open_exactly_one :
    T0Space X ↔ ∀ x₁ x₂ : X, x₁ ≠ x₂ →
      ∃ U : Set X, IsOpen U ∧ ((x₁ ∈ U ∧ x₂ ∉ U) ∨ (x₂ ∈ U ∧ x₁ ∉ U)) := by
  rw [t0Space_iff_exists_isOpen_xor_mem]
  refine forall₂_congr fun x y => imp_congr_right fun _ => exists_congr fun U => and_congr_right fun _ => ?_
  by_cases hx : x ∈ U <;> by_cases hy : y ∈ U <;> simp [hx, hy]

/-- Engelking 1.5.D.T1-space (bridge): `T1Space X` says exactly that for distinct `x₁ x₂` there is
an open `U` with `x₁ ∈ U` and `x₂ ∉ U`. -/
theorem t1Space_iff_exists_open_mem_not_mem :
    T1Space X ↔ ∀ x₁ x₂ : X, x₁ ≠ x₂ → ∃ U : Set X, IsOpen U ∧ x₁ ∈ U ∧ x₂ ∉ U :=
  t1Space_iff_exists_open

/-- Engelking 1.5.D.T2-space (bridge): `T2Space X` says exactly that distinct points have disjoint
open neighbourhoods (`U₁ ∩ U₂ = ∅`). -/
theorem t2Space_iff_exists_disjoint_open :
    T2Space X ↔ ∀ x₁ x₂ : X, x₁ ≠ x₂ →
      ∃ U₁ U₂ : Set X, IsOpen U₁ ∧ IsOpen U₂ ∧ x₁ ∈ U₁ ∧ x₂ ∈ U₂ ∧ U₁ ∩ U₂ = ∅ := by
  constructor
  · intro h x y hxy
    obtain ⟨u, v, hu, hv, hx, hy, hd⟩ := t2_separation hxy
    exact ⟨u, v, hu, hv, hx, hy, disjoint_iff_inter_eq_empty.1 hd⟩
  · intro h
    refine ⟨fun x y hxy => ?_⟩
    obtain ⟨u, v, hu, hv, hx, hy, hd⟩ := h x y hxy
    exact ⟨u, v, hu, hv, hx, hy, disjoint_iff_inter_eq_empty.2 hd⟩

end Tn

/-! ### Regular, Tychonoff, normal, perfectly normal spaces -/

section Separation

variable (X : Type u) [TopologicalSpace X]

/-- Engelking 1.5.D.T3-regular: `X` is a *regular space* (`T₃`) if it is `T₁` and for every point
`x` and closed `F` with `x ∉ F` there are disjoint open `U₁ ∋ x`, `U₂ ⊇ F`. -/
def IsRegularSpace : Prop :=
  T1Space X ∧ ∀ (x : X) (F : Set X), IsClosed F → x ∉ F →
    ∃ U₁ U₂ : Set X, IsOpen U₁ ∧ IsOpen U₂ ∧ x ∈ U₁ ∧ F ⊆ U₂ ∧ U₁ ∩ U₂ = ∅

/-- Engelking 1.5.D.Tychonoff: `X` is a *Tychonoff* (`T_{3½}`, completely regular) space if it is
`T₁` and for every `x` and closed `F` with `x ∉ F` there is a continuous `f : X → I` with
`f x = 0` and `f y = 1` for `y ∈ F`. -/
def IsTychonoff : Prop :=
  T1Space X ∧ ∀ (x : X) (F : Set X), IsClosed F → x ∉ F →
    ∃ f : X → unitInterval, Continuous f ∧ f x = 0 ∧ ∀ y ∈ F, f y = 1

/-- Engelking 1.5.D.T4-normal: `X` is a *normal space* (`T₄`) if it is `T₁` and any two disjoint
closed sets have disjoint open neighbourhoods. -/
def IsNormalSpace : Prop :=
  T1Space X ∧ ∀ A B : Set X, IsClosed A → IsClosed B → A ∩ B = ∅ →
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅

/-- Engelking 1.5.D.perfectly-normal: `X` is *perfectly normal* if it is normal (in the book's
sense, so includes `T₁`) and every closed subset is a `G_δ`-set. -/
def IsPerfectlyNormal : Prop :=
  IsNormalSpace X ∧ ∀ F : Set X, IsClosed F → IsGδ F

/-- Engelking 1.5.D.perfect-space: `X` is a *perfect space* if every closed subset is a
`G_δ`-set (no separation axiom is assumed). -/
def IsPerfectSpace : Prop := ∀ F : Set X, IsClosed F → IsGδ F

variable {X}

/-- Auxiliary: the book's "disjoint open sets `U ⊇ A`, `V ⊇ B`" is Mathlib's `SeparatedNhds`. -/
theorem separatedNhds_iff_exists {A B : Set X} :
    SeparatedNhds A B ↔
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  constructor
  · rintro ⟨U, V, hU, hV, hA, hB, hd⟩
    exact ⟨U, V, hU, hV, hA, hB, disjoint_iff_inter_eq_empty.1 hd⟩
  · rintro ⟨U, V, hU, hV, hA, hB, hd⟩
    exact ⟨U, V, hU, hV, hA, hB, disjoint_iff_inter_eq_empty.2 hd⟩

/-- Engelking 1.5.D.T3-regular (bridge): book-regular is `T1Space` plus Mathlib's `RegularSpace`. -/
theorem isRegularSpace_iff : IsRegularSpace X ↔ T1Space X ∧ RegularSpace X := by
  refine and_congr_right fun _ => ?_
  rw [regularSpace_iff]
  constructor
  · intro h s a hs ha
    obtain ⟨U₁, U₂, h1, h2, hx, hF, hd⟩ := h a s hs ha
    rw [← nhdsSet_singleton, disjoint_comm, ← separatedNhds_iff_disjoint]
    exact ⟨U₁, U₂, h1, h2, by simpa using hx, hF, disjoint_iff_inter_eq_empty.2 hd⟩
  · intro h x F hF hx
    have := h hF hx
    rw [← nhdsSet_singleton, disjoint_comm, ← separatedNhds_iff_disjoint,
      separatedNhds_iff_exists] at this
    obtain ⟨U₁, U₂, h1, h2, hx, hF, hd⟩ := this
    exact ⟨U₁, U₂, h1, h2, by simpa using hx, hF, hd⟩

/-- Engelking 1.5.D.T3-regular (bridge): book-regular is Mathlib's `T3Space`. -/
theorem isRegularSpace_iff_t3Space : IsRegularSpace X ↔ T3Space X := by
  rw [isRegularSpace_iff]
  constructor
  · rintro ⟨h1, h2⟩
    exact {}
  · intro h
    exact ⟨inferInstance, inferInstance⟩

/-- Engelking 1.5.D.Tychonoff (bridge): book-Tychonoff is `T1Space` plus Mathlib's
`CompletelyRegularSpace`. -/
theorem isTychonoff_iff : IsTychonoff X ↔ T1Space X ∧ CompletelyRegularSpace X := by
  refine and_congr_right fun _ => ?_
  rw [completelyRegularSpace_iff]
  refine forall₂_congr fun x F => forall_congr' fun hF => imp_congr_right fun hx => ?_
  refine exists_congr fun f => and_congr_right fun _ => and_congr_right fun _ => ?_
  constructor
  · intro h y hy
    simpa using h y hy
  · intro h y hy
    simpa using h hy

/-- Engelking 1.5.D.Tychonoff (bridge): book-Tychonoff is Mathlib's `T35Space`. -/
theorem isTychonoff_iff_t35Space : IsTychonoff X ↔ T35Space X := by
  rw [isTychonoff_iff]
  constructor
  · rintro ⟨h1, h2⟩
    exact {}
  · intro h
    exact ⟨inferInstance, inferInstance⟩

/-- Engelking 1.5.D.T4-normal (bridge): book-normal is `T1Space` plus Mathlib's `NormalSpace`. -/
theorem isNormalSpace_iff : IsNormalSpace X ↔ T1Space X ∧ NormalSpace X := by
  refine and_congr_right fun _ => ?_
  constructor
  · intro h
    refine ⟨fun A B hA hB hd => ?_⟩
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := h A B hA hB (disjoint_iff_inter_eq_empty.1 hd)
    exact ⟨U, V, hU, hV, hAU, hBV, disjoint_iff_inter_eq_empty.2 hUV⟩
  · intro h A B hA hB hd
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
      h.normal A B hA hB (disjoint_iff_inter_eq_empty.2 hd)
    exact ⟨U, V, hU, hV, hAU, hBV, disjoint_iff_inter_eq_empty.1 hUV⟩

/-- Engelking 1.5.D.T4-normal (bridge): book-normal is Mathlib's `T4Space`. -/
theorem isNormalSpace_iff_t4Space : IsNormalSpace X ↔ T4Space X := by
  rw [isNormalSpace_iff]
  constructor
  · rintro ⟨h1, h2⟩
    exact {}
  · intro h
    exact ⟨inferInstance, inferInstance⟩

/-- Engelking 1.5.D.perfectly-normal (bridge): book-perfectly-normal is `T1Space` plus Mathlib's
`PerfectlyNormalSpace`. -/
theorem isPerfectlyNormal_iff : IsPerfectlyNormal X ↔ T1Space X ∧ PerfectlyNormalSpace X := by
  rw [IsPerfectlyNormal, isNormalSpace_iff]
  constructor
  · rintro ⟨⟨h1, h2⟩, h3⟩
    exact ⟨h1, { closed_gdelta := fun _ hF => h3 _ hF }⟩
  · rintro ⟨h1, h2⟩
    exact ⟨⟨h1, inferInstance⟩, fun F hF => hF.isGδ⟩

/-- Engelking 1.5.D.perfectly-normal (bridge): book-perfectly-normal is Mathlib's `T6Space`. -/
theorem isPerfectlyNormal_iff_t6Space : IsPerfectlyNormal X ↔ T6Space X := by
  rw [isPerfectlyNormal_iff]
  constructor
  · rintro ⟨h1, h2⟩
    exact {}
  · intro h
    exact ⟨inferInstance, inferInstance⟩

/-- Engelking 1.5.D.perfectly-normal (bridge): perfectly normal = normal and perfect. -/
theorem isPerfectlyNormal_iff_normal_perfect :
    IsPerfectlyNormal X ↔ IsNormalSpace X ∧ IsPerfectSpace X := Iff.rfl

end Separation

/-! ### Completely separated sets, functionally closed and open sets -/

section Functional

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.5.D.completely-separated: a continuous `f : X → I` *separates* `A` and `B` if
`f = 0` on `A` and `f = 1` on `B`. -/
def Separates (f : X → unitInterval) (A B : Set X) : Prop :=
  Continuous f ∧ (∀ x ∈ A, f x = 0) ∧ ∀ x ∈ B, f x = 1

/-- Engelking 1.5.D.completely-separated: `A` and `B` are *completely separated* if some
continuous `f : X → I` separates them. -/
def CompletelySeparated (A B : Set X) : Prop := ∃ f : X → unitInterval, Separates f A B

/-- Engelking 1.5.D.functionally-closed: `A` is *functionally closed* if `A = f⁻¹(0)` for some
continuous `f : X → I`. -/
def IsFunctionallyClosed (A : Set X) : Prop :=
  ∃ f : X → unitInterval, Continuous f ∧ A = f ⁻¹' {0}

/-- Engelking 1.5.D.functionally-open: `A` is *functionally open* if its complement is
functionally closed. -/
def IsFunctionallyOpen (A : Set X) : Prop := IsFunctionallyClosed Aᶜ

/-- Engelking 1.5.D.functionally-closed (bridge): the same with `f : X → ℝ` (the book remarks this,
1.5.D.functionally-closed-via-R; here the easy direction is proved directly: a real-valued
continuous `g` gives `min |g| 1`). -/
theorem isFunctionallyClosed_iff_exists_real {A : Set X} :
    IsFunctionallyClosed A ↔ ∃ g : X → ℝ, Continuous g ∧ A = g ⁻¹' {0} := by
  constructor
  · rintro ⟨f, hf, rfl⟩
    refine ⟨fun x => (f x : ℝ), continuous_subtype_val.comp hf, ?_⟩
    ext x
    simp only [mem_preimage, mem_singleton_iff]
    exact ⟨fun h => by rw [h]; rfl, fun h => Subtype.ext h⟩
  · rintro ⟨g, hg, rfl⟩
    refine ⟨fun x => ⟨min |g x| 1, by simp [abs_nonneg], min_le_right _ _⟩, ?_, ?_⟩
    · exact Continuous.subtype_mk (by fun_prop) _
    · ext x
      simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff]
      show g x = 0 ↔ min |g x| 1 = 0
      rcases le_total |g x| 1 with h | h
      · simp [min_eq_left h]
      · rw [min_eq_right h]; simp only [one_ne_zero, iff_false]
        intro h0; rw [h0] at h; simp at h; linarith

/-- Engelking 1.5.D.functionally-open (bridge): `A` is functionally open iff `A = g⁻¹(ℝ \ {0})` for
some continuous `g : X → ℝ`. -/
theorem isFunctionallyOpen_iff_exists_real {A : Set X} :
    IsFunctionallyOpen A ↔ ∃ g : X → ℝ, Continuous g ∧ A = g ⁻¹' {0}ᶜ := by
  rw [IsFunctionallyOpen, isFunctionallyClosed_iff_exists_real]
  refine exists_congr fun g => and_congr_right fun _ => ?_
  rw [compl_eq_comm, ← Set.preimage_compl, eq_comm]

end Functional

/-! ### Covers and point-finite families -/

section Covers

variable {X : Type u} {S : Type*}

/-- Engelking 1.5.D.cover: the indexed family `{A_s}_{s ∈ S}` of subsets of `X` is a *cover* of
`X` if `⋃ s, A s = X`. -/
def IsCover (A : S → Set X) : Prop := ⋃ s, A s = univ

/-- Engelking 1.5.D.cover: an *open cover*: a cover by open sets. -/
def IsOpenCover [TopologicalSpace X] (A : S → Set X) : Prop := IsCover A ∧ ∀ s, IsOpen (A s)

/-- Engelking 1.5.D.cover: a *closed cover*: a cover by closed sets. -/
def IsClosedCover [TopologicalSpace X] (A : S → Set X) : Prop := IsCover A ∧ ∀ s, IsClosed (A s)

/-- Engelking 1.5.D.point-finite: `{A_s}` is *point-finite* if every `x` lies in `A_s` for only
finitely many indices `s`. (Counted by index, as for `LocallyFiniteFamily`.) -/
def PointFinite (A : S → Set X) : Prop := ∀ x : X, {s | x ∈ A s}.Finite

/-- Engelking 1.5.D.point-finite: `{A_s}` is *point-countable* if every `x` lies in `A_s` for only
countably many indices `s`. -/
def PointCountable (A : S → Set X) : Prop := ∀ x : X, {s | x ∈ A s}.Countable

/-- Engelking 1.5.D.cover: an unindexed family `𝓐 : Set (Set X)` is a cover of `X`
(`⋃₀ 𝓐 = X`). -/
def IsCoverSet (𝓐 : Set (Set X)) : Prop := ⋃₀ 𝓐 = univ

/-- Engelking 1.5.D.cover: an unindexed family is an open cover. -/
def IsOpenCoverSet [TopologicalSpace X] (𝓐 : Set (Set X)) : Prop :=
  IsCoverSet 𝓐 ∧ ∀ A ∈ 𝓐, IsOpen A

/-- Engelking 1.5.D.cover: an unindexed family is a closed cover. -/
def IsClosedCoverSet [TopologicalSpace X] (𝓐 : Set (Set X)) : Prop :=
  IsCoverSet 𝓐 ∧ ∀ A ∈ 𝓐, IsClosed A

/-- Engelking 1.5.D.point-finite, for an unindexed family: every point lies in only finitely many
members. -/
def PointFiniteSet (𝓐 : Set (Set X)) : Prop := ∀ x : X, {A ∈ 𝓐 | x ∈ A}.Finite

/-- Engelking 1.5.D.point-finite, for an unindexed family: every point lies in only countably many
members. -/
def PointCountableSet (𝓐 : Set (Set X)) : Prop := ∀ x : X, {A ∈ 𝓐 | x ∈ A}.Countable

/-- Engelking 1.5.D.cover (bridge): an indexed family is a cover iff every point lies in some
member. -/
theorem isCover_iff_forall_exists {A : S → Set X} : IsCover A ↔ ∀ x, ∃ s, x ∈ A s := by
  rw [IsCover, eq_univ_iff_forall]
  simp [mem_iUnion]

/-- Engelking 1.5.D.cover (bridge): an unindexed family is a cover iff every point lies in some
member. -/
theorem isCoverSet_iff_forall_exists {𝓐 : Set (Set X)} : IsCoverSet 𝓐 ↔ ∀ x, ∃ A ∈ 𝓐, x ∈ A := by
  rw [IsCoverSet, eq_univ_iff_forall]
  simp [mem_sUnion]

/-- Engelking 1.5.D.point-finite (bridge): the unindexed version is the indexed version for the
family `fun A : 𝓐 => (A : Set X)`. -/
theorem pointFiniteSet_iff {𝓐 : Set (Set X)} :
    PointFiniteSet 𝓐 ↔ PointFinite (fun A : 𝓐 => (A : Set X)) := by
  refine forall_congr' fun x => ?_
  have : {A ∈ 𝓐 | x ∈ A} = Subtype.val '' {s : 𝓐 | x ∈ (s : Set X)} := by
    ext A; simp [and_comm]
  rw [this]
  exact ⟨fun h => (Set.finite_image_iff Subtype.val_injective.injOn).1 h,
    fun h => h.image _⟩

/-- Engelking 1.5.D.point-finite (bridge): point-countable version. -/
theorem pointCountableSet_iff {𝓐 : Set (Set X)} :
    PointCountableSet 𝓐 ↔ PointCountable (fun A : 𝓐 => (A : Set X)) := by
  refine forall_congr' fun x => ?_
  have : {A ∈ 𝓐 | x ∈ A} = Subtype.val '' {s : 𝓐 | x ∈ (s : Set X)} := by
    ext A; simp [and_comm]
  rw [this]
  exact ⟨fun h => Set.MapsTo.countable_of_injOn (Set.mapsTo_image _ _) Subtype.val_injective.injOn h,
    fun h => h.image _⟩

end Covers

/-! ### Retractions -/

section Retraction

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.5.D.retraction: a *retraction* of `X` is a continuous `f : X → X` with `f ∘ f = f`. -/
def IsRetraction (f : X → X) : Prop := Continuous f ∧ ∀ x, f (f x) = f x

/-- Engelking 1.5.D.retraction: `A` is a *retract* of `X` if it is the set of values of a
retraction of `X`. -/
def IsRetract (A : Set X) : Prop := ∃ f : X → X, IsRetraction f ∧ range f = A

end Retraction

/-! ### Neighbourhood-system separation property (BP4) -/

section BP4

variable {X : Type*}

/-- Engelking 1.5.2, hypothesis (BP4): for distinct `x y` there are `U ∈ B x`, `V ∈ B y` with
`U ∩ V = ∅`. (Use together with `NbhdSystemAxioms B` for (BP1)-(BP3).) -/
def NbhdSystemSeparated (B : X → Set (Set X)) : Prop :=
  ∀ x y : X, x ≠ y → ∃ U ∈ B x, ∃ V ∈ B y, U ∩ V = ∅

end BP4

/-! ### Spaces of the examples -/

section Examples

/-- Engelking 1.5.6: the neighbourhood system on `ℝ`: `B x = {(x - 1/i, x + 1/i)}` for `x ≠ 0`
and `B 0 = {(-1/i, 1/i) \ Z}` where `Z = {1/n : n ∈ ℤ, n ≠ 0}`, `i = 1, 2, …`. -/
def example156Nbhd (x : ℝ) : Set (Set ℝ) :=
  {U | ∃ i : ℕ, 0 < i ∧
    U = if x = 0 then Ioo (x - 1 / i) (x + 1 / i) \ {z | ∃ n : ℤ, n ≠ 0 ∧ z = 1 / (n : ℝ)}
        else Ioo (x - 1 / i) (x + 1 / i)}

/-- Engelking 1.5.6: the set of reals with the topology generated by `example156Nbhd`
(a Hausdorff, non-regular space). -/
def Example156Space : Type := ℝ

instance : TopologicalSpace Example156Space := topologyOfNbhdSystem example156Nbhd

/-- Engelking 1.5.9: the set `M = M₀ ∪ {z₀}` where `M₀ = {y ≥ 0}` and `z₀ = (0, -1)`. -/
def Example159Space : Type := {p : ℝ × ℝ // 0 ≤ p.2 ∨ p = (0, -1)}

/-- Engelking 1.5.9: for `z = (x, 0) ∈ L`, `A₁(z) = {(x, y) : 0 ≤ y ≤ 2}` (a subset of the plane). -/
def example159A1 (x : ℝ) : Set (ℝ × ℝ) := {q | q.1 = x ∧ 0 ≤ q.2 ∧ q.2 ≤ 2}

/-- Engelking 1.5.9: for `z = (x, 0) ∈ L`, `A₂(z) = {(x + y, y) : 0 ≤ y ≤ 2}`. -/
def example159A2 (x : ℝ) : Set (ℝ × ℝ) := {q | ∃ y : ℝ, 0 ≤ y ∧ y ≤ 2 ∧ q = (x + y, y)}

/-- Engelking 1.5.9: the neighbourhood system `𝓑(z)` on `M`.
* `z = (x, 0) ∈ L`: all sets `(A₁(z) ∪ A₂(z)) \ B` with `B` finite and `z ∉ B`;
* `z ∈ M₀ \ L` (i.e. `y > 0`): `{{z}}`;
* `z = z₀`: `{U_i(z₀)}`, `U_i(z₀) = {z₀} ∪ {(x, y) ∈ M₀ : x ≥ i}`, `i = 1, 2, …`. -/
def example159Nbhd (z : Example159Space) : Set (Set Example159Space) :=
  {U | (z.1.2 = 0 ∧ ∃ B : Set Example159Space, B.Finite ∧ z ∉ B ∧
          U = (Subtype.val ⁻¹' (example159A1 z.1.1 ∪ example159A2 z.1.1)) \ B) ∨
       (0 < z.1.2 ∧ U = {z}) ∨
       (z.1 = (0, -1) ∧ ∃ i : ℕ, 0 < i ∧ U = {z} ∪ {p | 0 ≤ p.1.2 ∧ (i : ℝ) ≤ p.1.1})}

instance : TopologicalSpace Example159Space := topologyOfNbhdSystem example159Nbhd

/-- Engelking 1.5.21: the set of integers with the topology consisting of the sets
`{x : x ≥ n}` (together with `∅` and the whole set, which generation adds). A `T₀` space. -/
def IntUpperSpace : Type := ℤ

instance : TopologicalSpace IntUpperSpace := generateFrom {U | ∃ n : ℤ, U = Ici n}

/-- Engelking 1.5.21: the two-point set `{0, 1}` (here `Bool`, `false = 0`, `true = 1`) with the
anti-discrete topology. -/
def TwoPointAntiDiscrete : Type := Bool

instance : TopologicalSpace TwoPointAntiDiscrete := ⊤

end Examples

end Engelking

end
