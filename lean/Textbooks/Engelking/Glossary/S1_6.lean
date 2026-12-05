module

public import Mathlib
public import Engelking.Glossary.S1_1
public import Engelking.Glossary.S1_2
public import Engelking.Glossary.S1_3
public import Engelking.Glossary.S1_4
public import Engelking.Glossary.S1_5

@[expose] public section

/-!
# Glossary for Engelking, Section 1.6 (Convergence: nets and filters; sequential spaces)

Item ids refer to `items/1.6.json`.  Conventions:
* a net is the bundled structure `Engelking.Net X` (index type, preorder, directedness,
  non-emptiness, and the map `pt : Idx → X`);
* an unindexed family of sets is a `Set (Set X)`; Engelking's filters and filter-bases are
  `Set (Set X)` satisfying `IsEFilter` / `IsEFilterBase` (the prefix `E` avoids clashes with
  Mathlib's `Filter`);
* "neighbourhood" is `IsNbhd` (open set containing the point), from the 1.1 glossary.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u v w

/-! ### Nets -/

/-- Engelking 1.6.D.net: a *net* in `X` is a function `pt` from a non-empty directed set `Idx`
to `X`.  A directed set is a set with a reflexive transitive relation `≤` in which any two
elements have a common upper bound (Mathlib: `Preorder` + `IsDirected Idx (· ≤ ·)`). -/
structure Net (X : Type u) where
  /-- The index set Σ. -/
  Idx : Type v
  [preorder : Preorder Idx]
  [directed : IsDirected Idx (· ≤ ·)]
  [nonempty : Nonempty Idx]
  /-- The point `x_σ` assigned to `σ`. -/
  pt : Idx → X

attribute [instance] Net.preorder Net.directed Net.nonempty

namespace Net

section
variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.6.D.limit-of-net: `x` is a limit of `S` if for every neighbourhood `U` of `x`
there is `σ₀` with `x_σ ∈ U` for all `σ ≥ σ₀`. -/
def IsLimit (S : Net.{u, v} X) (x : X) : Prop :=
  ∀ U : Set X, IsNbhd x U → ∃ σ₀ : S.Idx, ∀ σ : S.Idx, σ₀ ≤ σ → S.pt σ ∈ U

/-- Engelking 1.6.D.limit-of-net: `lim S`, the set of all limits of `S`.  "`S` has exactly one
limit `x`" is `S.lim = {x}`; "at most one limit" is `S.lim.Subsingleton`. -/
def lim (S : Net.{u, v} X) : Set X := {x | S.IsLimit x}

/-- Engelking 1.6.D.cluster-point-of-net: `x` is a cluster point of `S` if for every
neighbourhood `U` of `x` and every `σ₀` there is `σ ≥ σ₀` with `x_σ ∈ U`. -/
def IsCluster (S : Net.{u, v} X) (x : X) : Prop :=
  ∀ U : Set X, IsNbhd x U → ∀ σ₀ : S.Idx, ∃ σ : S.Idx, σ₀ ≤ σ ∧ S.pt σ ∈ U

/-- Engelking 1.6.D.limit-of-net (bridge): limits of nets are limits along `atTop`. -/
theorem isLimit_iff_tendsto {S : Net.{u, v} X} {x : X} :
    S.IsLimit x ↔ Tendsto S.pt atTop (𝓝 x) := by
  rw [tendsto_atTop']
  constructor
  · intro h s hs
    obtain ⟨U, hU, hUs⟩ := mem_nhds_iff_exists_isNbhd.1 hs
    obtain ⟨σ₀, h₀⟩ := h U hU
    exact ⟨σ₀, fun σ hσ => hUs (h₀ σ hσ)⟩
  · intro h U hU
    exact h U hU.mem_nhds

/-- Engelking 1.6.D.limit-of-net (bridge): `x ∈ lim S ↔ Tendsto S.pt atTop (𝓝 x)`. -/
theorem mem_lim_iff {S : Net.{u, v} X} {x : X} : x ∈ S.lim ↔ Tendsto S.pt atTop (𝓝 x) :=
  isLimit_iff_tendsto

/-- Engelking 1.6.D.cluster-point-of-net (bridge): cluster points of nets are Mathlib's
`MapClusterPt` along `atTop`. -/
theorem isCluster_iff_mapClusterPt {S : Net.{u, v} X} {x : X} :
    S.IsCluster x ↔ MapClusterPt x atTop S.pt := by
  rw [mapClusterPt_iff_frequently]
  simp only [frequently_atTop]
  constructor
  · intro h s hs a
    obtain ⟨U, hU, hUs⟩ := mem_nhds_iff_exists_isNbhd.1 hs
    obtain ⟨b, hb, hbU⟩ := h U hU a
    exact ⟨b, hb, hUs hbU⟩
  · intro h U hU a
    exact h U hU.mem_nhds a

end

/-- Engelking 1.6.D.finer-net, (FN1)-(FN2): the net `S'` is *finer than* `S` if there is
`φ : Σ' → Σ` with (FN1) for every `σ₀ ∈ Σ` there is `σ₀' ∈ Σ'` with `φ σ' ≥ σ₀` whenever
`σ' ≥ σ₀'`, and (FN2) `x_{φ σ'} = x_{σ'}` for all `σ'`. -/
def IsFiner {X : Type u} (S' : Net.{u, v} X) (S : Net.{u, w} X) : Prop :=
  ∃ φ : S'.Idx → S.Idx,
    (∀ σ₀ : S.Idx, ∃ σ₀' : S'.Idx, ∀ σ' : S'.Idx, σ₀' ≤ σ' → σ₀ ≤ φ σ') ∧
    ∀ σ' : S'.Idx, S.pt (φ σ') = S'.pt σ'

/-- Engelking 1.6.6 (notation `{f(x_σ), σ ∈ Σ}`): the image net `f ∘ S`. -/
def map {X : Type u} {Y : Type w} (f : X → Y) (S : Net.{u, v} X) : Net.{w, v} Y where
  Idx := S.Idx
  pt := fun σ => f (S.pt σ)

/-- Engelking 1.6.12 (notation): `𝓕(S)` = all `A ⊆ X` such that `x_σ ∈ A` for all `σ ≥ σ₀`,
for some `σ₀`.  (Theorem 1.6.12 asserts it is a filter; no topology is involved.) -/
def filterOf {X : Type u} (S : Net.{u, v} X) : Set (Set X) :=
  {A | ∃ σ₀ : S.Idx, ∀ σ : S.Idx, σ₀ ≤ σ → S.pt σ ∈ A}

/-- Engelking 1.6.12 (bridge): `𝓕(S)` is the Mathlib filter `Filter.map S.pt atTop`. -/
theorem mem_filterOf_iff {X : Type u} {S : Net.{u, v} X} {A : Set X} :
    A ∈ S.filterOf ↔ A ∈ Filter.map S.pt atTop := by
  simp [filterOf, Filter.mem_map, mem_atTop_sets]

end Net

/-- Engelking 1.6.D.sequence-is-net: a sequence `x : ℕ → X` as a net on `ℕ` directed by `≤`.
(Lean's `ℕ` contains `0`; Engelking's index set is the positive integers, which is order
isomorphic, so nothing changes.) -/
def Net.ofSeq {X : Type u} (x : ℕ → X) : Net.{u, 0} X where
  Idx := ℕ
  pt := x

/-- Engelking 1.6.D.sequence-is-net: `x ∈ lim x_i` — `x` is a limit of the sequence (as a net). -/
def IsSeqLimit {X : Type u} [TopologicalSpace X] (s : ℕ → X) (x : X) : Prop :=
  (Net.ofSeq s).IsLimit x

/-- Engelking 1.6.D.sequence-is-net: `lim x_i`, the set of all limits of the sequence. -/
def seqLim {X : Type u} [TopologicalSpace X] (s : ℕ → X) : Set X := (Net.ofSeq s).lim

/-- Engelking 1.6.D.sequence-is-net: `x` is a cluster point of the sequence `s`. -/
def IsSeqCluster {X : Type u} [TopologicalSpace X] (s : ℕ → X) (x : X) : Prop :=
  (Net.ofSeq s).IsCluster x

/-- Engelking 1.6.D.sequence-is-net (bridge): `x ∈ lim s ↔ Tendsto s atTop (𝓝 x)`. -/
theorem mem_seqLim_iff {X : Type u} [TopologicalSpace X] {s : ℕ → X} {x : X} :
    x ∈ seqLim s ↔ Tendsto s atTop (𝓝 x) :=
  Net.isLimit_iff_tendsto

/-- Engelking 1.6.D.sequence-is-net (bridge): cluster point of a sequence. -/
theorem isSeqCluster_iff {X : Type u} [TopologicalSpace X] {s : ℕ → X} {x : X} :
    IsSeqCluster s x ↔ MapClusterPt x atTop s :=
  Net.isCluster_iff_mapClusterPt

/-! ### Filters and filter-bases -/

section Filters

variable {X : Type u}

/-- Engelking 1.6.D.filter-in-R (hypothesis on `R`): the family `R` is closed under `∩`. -/
def IsInterClosed (R : Set (Set X)) : Prop := ∀ A ∈ R, ∀ B ∈ R, A ∩ B ∈ R

/-- Engelking 1.6.D.filter-in-R, 1.6.D.F1-F3: `F` is a *filter in `R`* (`R` closed under `∩`):
non-empty `F ⊆ R` with (F1) `∅ ∉ F`, (F2) closed under `∩`, (F3) if `A ∈ F`, `A ⊆ A₁ ∈ R`
then `A₁ ∈ F`. -/
structure IsFilterIn (R F : Set (Set X)) : Prop where
  subset : F ⊆ R
  nonempty : F.Nonempty
  /-- (F1) -/
  empty_notMem : ∅ ∉ F
  /-- (F2) -/
  inter_mem : ∀ A₁ ∈ F, ∀ A₂ ∈ F, A₁ ∩ A₂ ∈ F
  /-- (F3) -/
  superset_mem : ∀ A ∈ F, ∀ A₁ ∈ R, A ⊆ A₁ → A₁ ∈ F

/-- Engelking 1.6.D.ultrafilter: `F` is a *maximal filter* / *ultrafilter in `R`*: a filter in `R`
such that every filter in `R` containing `F` equals `F`. -/
def IsUltrafilterIn (R F : Set (Set X)) : Prop :=
  IsFilterIn R F ∧ ∀ F' : Set (Set X), IsFilterIn R F' → F ⊆ F' → F' = F

/-- Engelking 1.6.D.filter-base-in-R, (FB): `G` is a *filter-base in `R`*: non-empty `G ⊆ R`,
`∅ ∉ G`, and (FB) for `A₁, A₂ ∈ G` some `A₃ ∈ G` has `A₃ ⊆ A₁ ∩ A₂`. -/
structure IsFilterBaseIn (R G : Set (Set X)) : Prop where
  subset : G ⊆ R
  nonempty : G.Nonempty
  empty_notMem : ∅ ∉ G
  /-- (FB) -/
  fb : ∀ A₁ ∈ G, ∀ A₂ ∈ G, ∃ A₃ ∈ G, A₃ ⊆ A₁ ∩ A₂

/-- Engelking 1.6.D.F_G-is-filter: `𝓕_𝓖 = {A ∈ R : ∃ B ∈ 𝓖, B ⊆ A}`. -/
def filterOfBase (R G : Set (Set X)) : Set (Set X) := {A | A ∈ R ∧ ∃ B ∈ G, B ⊆ A}

/-- Engelking 1.6.D.F_G-is-filter: if `R` is closed under `∩` and `G` is a filter-base in `R`,
then `𝓕_𝓖` is a filter in `R`. -/
theorem IsFilterBaseIn.isFilterIn {R G : Set (Set X)} (hR : IsInterClosed R)
    (hG : IsFilterBaseIn R G) : IsFilterIn R (filterOfBase R G) where
  subset := fun _ hA => hA.1
  nonempty := by
    obtain ⟨B, hB⟩ := hG.nonempty
    exact ⟨B, hG.subset hB, B, hB, subset_rfl⟩
  empty_notMem := by
    rintro ⟨-, B, hB, hBe⟩
    exact hG.empty_notMem (by rwa [subset_empty_iff.1 hBe] at hB)
  inter_mem := by
    rintro A₁ ⟨h₁, B₁, hB₁, hB₁A⟩ A₂ ⟨h₂, B₂, hB₂, hB₂A⟩
    obtain ⟨B₃, hB₃, hB₃s⟩ := hG.fb B₁ hB₁ B₂ hB₂
    exact ⟨hR _ h₁ _ h₂, B₃, hB₃, hB₃s.trans (inter_subset_inter hB₁A hB₂A)⟩
  superset_mem := by
    rintro A ⟨hA, B, hB, hBA⟩ A₁ hA₁ hAA₁
    exact ⟨hA₁, B, hB, hBA.trans hAA₁⟩

/-- Engelking 1.6.D.filter-and-filter-base-in-X: a *filter in the space `X`*: a filter in the
family of all subsets of `X`. -/
def IsEFilter (F : Set (Set X)) : Prop := IsFilterIn univ F

/-- Engelking 1.6.D.filter-and-filter-base-in-X: an *ultrafilter in the space `X`*. -/
def IsEUltrafilter (F : Set (Set X)) : Prop := IsUltrafilterIn univ F

/-- Engelking 1.6.D.filter-and-filter-base-in-X: a *filter-base in the space `X`*. -/
def IsEFilterBase (G : Set (Set X)) : Prop := IsFilterBaseIn univ G

/-- Engelking 1.6.D.F_G-is-filter (for the space `X`): `𝓕_𝓖 = {A ⊆ X : ∃ B ∈ 𝓖, B ⊆ A}`. -/
def eFilterOfBase (G : Set (Set X)) : Set (Set X) := filterOfBase univ G

theorem mem_eFilterOfBase_iff {G : Set (Set X)} {A : Set X} :
    A ∈ eFilterOfBase G ↔ ∃ B ∈ G, B ⊆ A := by
  simp [eFilterOfBase, filterOfBase]

/-- Engelking 1.6.D.F_G-is-filter: `𝓕_𝓖` is a filter whenever `𝓖` is a filter-base. -/
theorem IsEFilterBase.isEFilter {G : Set (Set X)} (hG : IsEFilterBase G) :
    IsEFilter (eFilterOfBase G) :=
  IsFilterBaseIn.isFilterIn (fun _ _ _ _ => mem_univ _) hG

/-- Engelking 1.6.D.filter-and-filter-base-in-X (bridge): a filter in `X` is the same as the
set of members of a Mathlib filter that is `NeBot` (Engelking's filters exclude `∅`). -/
def IsEFilter.toFilter {F : Set (Set X)} (h : IsEFilter F) : Filter X where
  sets := F
  univ_sets := by
    obtain ⟨A, hA⟩ := IsFilterIn.nonempty h
    exact IsFilterIn.superset_mem h A hA univ (mem_univ _) (subset_univ _)
  sets_of_superset := fun hA hAB => IsFilterIn.superset_mem h _ hA _ (mem_univ _) hAB
  inter_sets := fun hA hB => IsFilterIn.inter_mem h _ hA _ hB

theorem IsEFilter.mem_toFilter {F : Set (Set X)} (h : IsEFilter F) {A : Set X} :
    A ∈ h.toFilter ↔ A ∈ F := Iff.rfl

theorem IsEFilter.neBot_toFilter {F : Set (Set X)} (h : IsEFilter F) : h.toFilter.NeBot :=
  ⟨fun h0 => IsFilterIn.empty_notMem h (by
    have : (∅ : Set X) ∈ h.toFilter := by rw [h0]; exact mem_bot
    exact this)⟩

/-- Engelking 1.6.D.filter-and-filter-base-in-X (bridge): the set of members of a `NeBot`
Mathlib filter is a filter in Engelking's sense. -/
theorem isEFilter_setOf_mem (f : Filter X) [hf : f.NeBot] : IsEFilter {A | A ∈ f} where
  subset := fun _ _ => mem_univ _
  nonempty := ⟨univ, univ_mem⟩
  empty_notMem := fun h => hf.ne (empty_mem_iff_bot.1 h)
  inter_mem := fun _ h₁ _ h₂ => inter_mem h₁ h₂
  superset_mem := fun _ h _ _ hs => mem_of_superset h hs

/-- Engelking 1.6.D.filter-and-filter-base-in-X (bridge): `F` is a filter in `X` iff it is the
set of members of some Mathlib filter `f` with `f.NeBot`. -/
theorem isEFilter_iff {F : Set (Set X)} :
    IsEFilter F ↔ ∃ f : Filter X, f.NeBot ∧ F = {A | A ∈ f} := by
  constructor
  · intro h
    exact ⟨h.toFilter, h.neBot_toFilter, rfl⟩
  · rintro ⟨f, hf, rfl⟩
    exact isEFilter_setOf_mem f

/-- Engelking 1.6.D.ultrafilter (bridge): ultrafilters in `X` are exactly the sets of members of
Mathlib `Ultrafilter`s. -/
theorem isEUltrafilter_iff {F : Set (Set X)} :
    IsEUltrafilter F ↔ ∃ u : Ultrafilter X, F = {A | A ∈ u} := by
  constructor
  · rintro ⟨hF0, hmax⟩
    have hF : IsEFilter F := hF0
    have := hF.neBot_toFilter
    refine ⟨Ultrafilter.of hF.toFilter, ?_⟩
    have hle : (Ultrafilter.of hF.toFilter : Filter X) ≤ hF.toFilter := Ultrafilter.of_le _
    have : (Ultrafilter.of hF.toFilter : Filter X).NeBot := Ultrafilter.neBot _
    exact (hmax {A | A ∈ (Ultrafilter.of hF.toFilter : Filter X)}
      (isEFilter_setOf_mem _) hle).symm
  · rintro ⟨u, rfl⟩
    refine ⟨isEFilter_setOf_mem (u : Filter X), ?_⟩
    intro F' hF'0 hsub
    have hF' : IsEFilter F' := hF'0
    have hu : hF'.toFilter ≤ (u : Filter X) := hsub
    have := hF'.neBot_toFilter
    have := u.unique hu
    ext A
    constructor
    · intro hA
      have : A ∈ hF'.toFilter := hA
      rw [‹hF'.toFilter = u›] at this
      exact this
    · intro hA
      have : A ∈ hF'.toFilter := by rw [‹hF'.toFilter = u›]; exact hA
      exact this

/-- Engelking 1.6.D.filter-base-in-R (bridge): `𝓖` is a filter-base in `X` iff it is a basis
(`HasBasis (· ∈ 𝓖) id`) of some `NeBot` Mathlib filter; that filter is `𝓕_𝓖`. -/
theorem isEFilterBase_iff {G : Set (Set X)} :
    IsEFilterBase G ↔ ∃ f : Filter X, f.NeBot ∧ f.HasBasis (· ∈ G) id := by
  constructor
  · intro hG
    have hF := hG.isEFilter
    refine ⟨hF.toFilter, hF.neBot_toFilter, ?_⟩
    refine ⟨fun t => ?_⟩
    simp [hF.mem_toFilter, mem_eFilterOfBase_iff]
  · rintro ⟨f, hf, hb⟩
    refine ⟨fun _ _ => mem_univ _, ?_, ?_, ?_⟩
    · obtain ⟨i, hi, -⟩ := hb.mem_iff.1 (univ_mem : (univ : Set X) ∈ f)
      exact ⟨i, hi⟩
    · intro h0
      have := (hb.neBot_iff.1 hf) h0
      simp at this
    · intro A₁ h₁ A₂ h₂
      have : A₁ ∩ A₂ ∈ f := inter_mem (hb.mem_of_mem h₁) (hb.mem_of_mem h₂)
      obtain ⟨i, hi, hs⟩ := hb.mem_iff.1 this
      exact ⟨i, hi, hs⟩

section Topological
variable [TopologicalSpace X]

/-- Engelking 1.6.D.limit-of-filter: `x ∈ lim 𝓕` iff every neighbourhood of `x` belongs to `𝓕`. -/
def IsFilterLimit (F : Set (Set X)) (x : X) : Prop := ∀ U : Set X, IsNbhd x U → U ∈ F

/-- Engelking 1.6.D.limit-of-filter: `lim 𝓕`, the set of limits of `𝓕`. "At most one limit"
is `(filterLim F).Subsingleton`. -/
def filterLim (F : Set (Set X)) : Set X := {x | IsFilterLimit F x}

/-- Engelking 1.6.D.limit-of-filter: `x ∈ lim 𝓖` for a filter-base `𝓖` means `x ∈ lim 𝓕_𝓖`. -/
def IsBaseLimit (G : Set (Set X)) (x : X) : Prop := IsFilterLimit (eFilterOfBase G) x

/-- Engelking 1.6.D.limit-of-filter: `lim 𝓖`, the set of limits of a filter-base. -/
def baseLim (G : Set (Set X)) : Set X := {x | IsBaseLimit G x}

/-- Engelking 1.6.D.limit-filter-base-characterization: `x ∈ lim 𝓖` iff every neighbourhood of
`x` contains a member of `𝓖`. -/
theorem isBaseLimit_iff {G : Set (Set X)} {x : X} :
    IsBaseLimit G x ↔ ∀ U : Set X, IsNbhd x U → ∃ B ∈ G, B ⊆ U := by
  unfold IsBaseLimit IsFilterLimit
  simp only [mem_eFilterOfBase_iff]

/-- Engelking 1.6.D.cluster-point-of-filter: `x` is a *cluster point of the filter `𝓕`* (or of a
filter-base `𝓖`; the definition is the same for any family of sets) if `x ∈ closure A` for every
member `A`. -/
def IsFilterCluster (F : Set (Set X)) (x : X) : Prop := ∀ A ∈ F, x ∈ closure A

/-- Engelking 1.6.D.cluster-point-of-filter: cluster point of a filter-base (same definition). -/
abbrev IsBaseCluster (G : Set (Set X)) (x : X) : Prop := IsFilterCluster G x

/-- Engelking 1.6.D.cluster-point-filter-characterization: `x` is a cluster point of a family iff
every neighbourhood of `x` meets every member. -/
theorem isFilterCluster_iff {F : Set (Set X)} {x : X} :
    IsFilterCluster F x ↔ ∀ U : Set X, IsNbhd x U → ∀ A ∈ F, (U ∩ A).Nonempty := by
  unfold IsFilterCluster
  refine ⟨fun h U hU A hA => ?_, fun h A hA => ?_⟩
  · exact mem_closure_iff.1 (h A hA) U hU.1 hU.2
  · rw [mem_closure_iff]
    intro U hU hx
    exact h U ⟨hU, hx⟩ A hA

/-- Engelking 1.6.D.limit-of-filter (bridge): for a `NeBot` Mathlib filter `f`, `x` is a limit of
its member-set iff `f ≤ 𝓝 x`. -/
theorem isFilterLimit_setOf_mem_iff (f : Filter X) {x : X} :
    IsFilterLimit {A | A ∈ f} x ↔ f ≤ 𝓝 x := by
  constructor
  · intro h s hs
    obtain ⟨U, hU, hUs⟩ := mem_nhds_iff_exists_isNbhd.1 hs
    exact mem_of_superset (h U hU) hUs
  · intro h U hU
    exact h hU.mem_nhds

/-- Engelking 1.6.D.cluster-point-of-filter (bridge): for a Mathlib filter `f`, cluster point of
its member-set iff `ClusterPt x f`. -/
theorem isFilterCluster_setOf_mem_iff (f : Filter X) {x : X} :
    IsFilterCluster {A | A ∈ f} x ↔ ClusterPt x f :=
  clusterPt_iff_forall_mem_closure.symm

/-- Engelking 1.6.D.finer-filter: `𝓕'` is *finer than* `𝓕` if `𝓕' ⊇ 𝓕`. -/
def IsFinerFilter (F' F : Set (Set X)) : Prop := F ⊆ F'

omit [TopologicalSpace X] in
/-- Engelking 1.6.D.finer-filter (bridge): this agrees with Mathlib's `≤` on filters
(`f' ≤ f` means `f'` is finer). -/
theorem isFinerFilter_setOf_mem_iff (f' f : Filter X) :
    IsFinerFilter {A | A ∈ f'} {A | A ∈ f} ↔ f' ≤ f := Iff.rfl

/-- Engelking 1.6.D.cluster-point-filter-characterization (final sentence): every cluster point
of an ultrafilter is a limit of it. -/
theorem IsEUltrafilter.isFilterLimit_of_cluster {F : Set (Set X)} (hF : IsEUltrafilter F) {x : X}
    (hx : IsFilterCluster F x) : IsFilterLimit F x := by
  obtain ⟨u, rfl⟩ := isEUltrafilter_iff.1 hF
  change IsFilterCluster {A | A ∈ (u : Filter X)} x at hx
  rw [isFilterCluster_setOf_mem_iff] at hx
  show IsFilterLimit {A | A ∈ (u : Filter X)} x
  rw [isFilterLimit_setOf_mem_iff]
  exact Ultrafilter.clusterPt_iff.1 hx

end Topological

end Filters

/-! ### The net `S(𝓕)` of a filter (Theorem 1.6.13) -/

section FilterNet

variable {X : Type u}

/-- Engelking 1.6.13: the index set `Σ` of the net `S(𝓕)`: all pairs `(x, A)` with `x ∈ A ∈ 𝓕`,
ordered by `(x₁, A₁) ≤ (x₂, A₂)` iff `A₂ ⊆ A₁`. -/
def FilterIndex (F : Set (Set X)) : Type u := {p : X × Set X // p.2 ∈ F ∧ p.1 ∈ p.2}

instance (F : Set (Set X)) : Preorder (FilterIndex F) where
  le a b := b.1.2 ⊆ a.1.2
  le_refl _ := subset_rfl
  le_trans _ _ _ h₁ h₂ := h₂.trans h₁

/-- Engelking 1.6.13: `Σ` is directed (and non-empty) when `𝓕` is a filter. -/
theorem IsEFilter.filterIndex_directed {F : Set (Set X)} (h : IsEFilter F) :
    IsDirected (FilterIndex F) (· ≤ ·) := by
  refine ⟨fun a b => ?_⟩
  have hA : a.1.2 ∩ b.1.2 ∈ F := IsFilterIn.inter_mem h _ a.2.1 _ b.2.1
  obtain ⟨y, hy⟩ : (a.1.2 ∩ b.1.2).Nonempty := by
    by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    exact IsFilterIn.empty_notMem h (hne ▸ hA)
  exact ⟨⟨(y, a.1.2 ∩ b.1.2), hA, hy⟩, inter_subset_left, inter_subset_right⟩

theorem IsEFilter.filterIndex_nonempty {F : Set (Set X)} (h : IsEFilter F) :
    Nonempty (FilterIndex F) := by
  obtain ⟨A, hA⟩ := IsFilterIn.nonempty h
  obtain ⟨y, hy⟩ : A.Nonempty := by
    by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    exact IsFilterIn.empty_notMem h (hne ▸ hA)
  exact ⟨⟨(y, A), hA, hy⟩⟩

/-- Engelking 1.6.13: the net `S(𝓕) = {x_σ, σ ∈ Σ}` with `x_σ = x` for `σ = (x, A)`. -/
def Net.ofFilter (F : Set (Set X)) (h : IsEFilter F) : Net.{u, u} X where
  Idx := FilterIndex F
  directed := h.filterIndex_directed
  nonempty := h.filterIndex_nonempty
  pt := fun σ => σ.1.1

end FilterNet

/-! ### Sequential and Fréchet spaces -/

section Seq

variable (X : Type u) [TopologicalSpace X]

/-- Engelking 1.6.D.sequential-space: `X` is *sequential* if a set `A` is closed iff together
with any sequence of its points it contains all limits of that sequence. -/
def IsSequentialSpace : Prop :=
  ∀ A : Set X, IsClosed A ↔ ∀ s : ℕ → X, (∀ n, s n ∈ A) → ∀ x ∈ seqLim s, x ∈ A

/-- Engelking 1.6.D.Frechet-space: `X` is a *Fréchet space* if for every `A ⊆ X` and
`x ∈ closure A` there is a sequence of points of `A` converging to `x`. -/
def IsFrechetSpace : Prop :=
  ∀ (A : Set X) (x : X), x ∈ closure A → ∃ s : ℕ → X, (∀ n, s n ∈ A) ∧ x ∈ seqLim s

variable {X}

/-- Engelking 1.6.D.sequential-space (bridge): agrees with Mathlib's `SequentialSpace`. -/
theorem isSequentialSpace_iff : IsSequentialSpace X ↔ SequentialSpace X := by
  constructor
  · intro h
    refine ⟨fun A hA => (h A).2 fun s hs x hx => hA hs (mem_seqLim_iff.1 hx)⟩
  · intro h A
    constructor
    · intro hA s hs x hx
      exact hA.isSeqClosed hs (mem_seqLim_iff.1 hx)
    · intro hA
      exact h.isClosed_of_seq A fun s x hs hx => hA s hs x (mem_seqLim_iff.2 hx)

/-- Engelking 1.6.D.Frechet-space (bridge): agrees with Mathlib's `FrechetUrysohnSpace`. -/
theorem isFrechetSpace_iff : IsFrechetSpace X ↔ FrechetUrysohnSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx => ?_⟩
    obtain ⟨s, hs, hx'⟩ := h A x hx
    exact ⟨s, hs, mem_seqLim_iff.1 hx'⟩
  · intro h A x hx
    obtain ⟨s, hs, hx'⟩ := FrechetUrysohnSpace.closure_subset_seqClosure A hx
    exact ⟨s, hs, mem_seqLim_iff.2 hx'⟩

end Seq

/-! ### Spaces of the examples -/

section Examples

/-- Engelking 1.6.18 / Example 1.4.17: the positive integers as a subset of `ℝ`. -/
def posIntegers : Set ℝ := {x | ∃ n : ℕ, 0 < n ∧ x = n}

/-- Engelking 1.6.18 / Example 1.4.17: the set `Y = (ℝ \ N) ∪ {y₀}`, realised as
`Option {x : ℝ // x ∉ N}` with `y₀ = none`. -/
def Example1417Space : Type := Option {x : ℝ // x ∉ posIntegers}

/-- Engelking 1.6.18 / Example 1.4.17: the map `f : ℝ → Y`, `f x = x` off `N`, `f x = y₀` on `N`. -/
noncomputable def example1417Map (x : ℝ) : Example1417Space :=
  open Classical in if h : x ∈ posIntegers then none else some ⟨x, h⟩

/-- Engelking 1.6.18 / Example 1.4.17: `Y` carries the topology whose closed sets are the `A`
with `f⁻¹(A)` closed in `ℝ`; this is the coinduced topology (`isClosed_example1417_iff`). -/
noncomputable instance : TopologicalSpace Example1417Space :=
  TopologicalSpace.coinduced example1417Map inferInstance

/-- Engelking 1.6.18 / Example 1.4.17: `A ⊆ Y` is closed iff `f⁻¹(A)` is closed in `ℝ`. -/
theorem isClosed_example1417_iff (A : Set Example1417Space) :
    IsClosed A ↔ IsClosed (example1417Map ⁻¹' A) := by
  rw [← isOpen_compl_iff, ← isOpen_compl_iff (s := example1417Map ⁻¹' A)]
  rw [← preimage_compl]
  exact isOpen_coinduced

/-- Engelking 1.6.19: the family `X_i = {1/i} ∪ {1/i + 1/j : j ≥ i²}` (`i ≥ 1`). -/
noncomputable def example1619Col (i : ℕ) : Set ℝ := {1 / (i : ℝ)} ∪ {y | ∃ j : ℕ, i ^ 2 ≤ j ∧ y = 1 / (i : ℝ) + 1 / (j : ℝ)}

/-- Engelking 1.6.19: the points "of the form `1/i + 1/j`" (`i ≥ 1`, `j ≥ i²`), the isolated points. -/
noncomputable def example1619Iso : Set ℝ := {y | ∃ i j : ℕ, 0 < i ∧ i ^ 2 ≤ j ∧ y = 1 / (i : ℝ) + 1 / (j : ℝ)}

/-- Engelking 1.6.19: the underlying set `X = {0} ∪ ⋃_{i ≥ 1} X_i` (a subset of `ℝ`). -/
noncomputable def example1619Set : Set ℝ := {0} ∪ ⋃ i : {i : ℕ // 0 < i}, example1619Col i

/-- Engelking 1.6.19: the type `X`. -/
noncomputable def Example1619Space : Type := {x : ℝ // x ∈ example1619Set}

/-- Engelking 1.6.19: the neighbourhood system `𝓑(x)`.
* `x = 0`: the sets obtained from `X` by removing finitely many `X_i` (`i ≥ 1`) and, for each
  `i`, finitely many points of the form `1/i + 1/j` from `X_i` (`P i`; per column);
* `x = 1/i`: the sets `{1/i} ∪ {1/i + 1/k, 1/i + 1/(k+1), …}`, `k ≥ i²`;
* `x` of the form `1/i + 1/j` (any other point): `{{x}}`. -/
noncomputable def example1619Nbhd (x : Example1619Space) : Set (Set Example1619Space) :=
  {U | (x.1 = 0 ∧ ∃ I : Set ℕ, I.Finite ∧ (∀ i ∈ I, 0 < i) ∧ ∃ P : ℕ → Set ℝ,
        (∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i) ∧
        U = {z | (∀ i ∈ I, z.1 ∉ example1619Col i) ∧ ∀ i, z.1 ∉ P i}) ∨
      (∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i : ℝ) ∧ ∃ k : ℕ, i ^ 2 ≤ k ∧
        U = {z | z.1 = 1 / (i : ℝ) ∨ ∃ j : ℕ, k ≤ j ∧ z.1 = 1 / (i : ℝ) + 1 / (j : ℝ)}) ∨
      (x.1 ≠ 0 ∧ (¬ ∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i : ℝ)) ∧ U = {x})}

/-- Engelking 1.6.19: topology generated by `example1619Nbhd`.  The resulting space is a
sequential, perfectly normal, non-Fréchet space (the book's claims; not proved here). -/
noncomputable instance : TopologicalSpace Example1619Space := topologyOfNbhdSystem example1619Nbhd

end Examples

end Engelking

end
