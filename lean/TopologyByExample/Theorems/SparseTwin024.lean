/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Nat.Nth
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Ordinal.Rank
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# `TopologyByExample.Theorems.SparseTwin024`

Sparse DAG bundle of 10 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BetaNatInPower
section _Consolidated_001

/-!
# `βℕ` embeds in powers of Hausdorff spaces

Let `Y` be a strongly connected Urysohn space with two distinct points `a` and `c` (the corkscrew
dispersion tree). Products of strongly connected spaces are strongly connected and products of
Urysohn spaces are Urysohn, so `Y ^ 𝒫(ℕ)` is both. The two-point subspace `{a, c}` is discrete,
so `Y ^ 𝒫(ℕ)` contains the Cantor cube `2 ^ 𝒫(ℕ)`, and `βℕ` embeds in that cube by sending an
ultrafilter to its indicator function on `𝒫(ℕ)`: this map is continuous and injective from a
compact space to a Hausdorff space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample

open Classical in
/-- The Stone–Čech compactification of `ℕ` embeds in the Cantor cube `2 ^ 𝒫(ℕ)`. -/
theorem isClosedEmbedding_ultrafilter_indicator :
    IsClosedEmbedding (fun (u : Ultrafilter ℕ) (A : Set ℕ) ↦ decide (A ∈ u)) := by
  refine Continuous.isClosedEmbedding (continuous_pi fun A ↦ ?_) fun u v h ↦ ?_
  · refine continuous_discrete_rng.2 fun b ↦ ?_
    cases b
    · have : (fun u : Ultrafilter ℕ ↦ decide (A ∈ u)) ⁻¹' {false} = {u | Aᶜ ∈ u} := by
        ext u
        simp [Ultrafilter.compl_mem_iff_notMem]
      rw [this]
      exact ultrafilter_isOpen_basic _
    · have : (fun u : Ultrafilter ℕ ↦ decide (A ∈ u)) ⁻¹' {true} = {u | A ∈ u} := by
        ext u
        simp
      rw [this]
      exact ultrafilter_isOpen_basic _
  · refine Ultrafilter.ext fun A ↦ ?_
    simpa using congrFun h A

/-- If a Hausdorff space `Y` has two distinct points, then `βℕ` embeds in `Y ^ 𝒫(ℕ)`. -/
theorem containsBetaNat_pi {Y : Type*} [TopologicalSpace Y] [T2Space Y] {a c : Y} (hac : a ≠ c) :
    ContainsBetaNat (Set ℕ → Y) := by
  let φ : Bool → Y := fun b ↦ if b then a else c
  have hφ : IsEmbedding φ := by
    refine (Continuous.isClosedEmbedding continuous_of_discreteTopology ?_).isEmbedding
    intro b d h
    cases b <;> cases d <;> simp_all [φ, eq_comm]
  exact ⟨_, (IsEmbedding.piMap fun _ ↦ hφ).comp
    isClosedEmbedding_ultrafilter_indicator.isEmbedding⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CardinalInvariantDefinitions
section _Consolidated_002

/-!
# Cardinal invariants of a topology

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems

universe u

/-- The *pseudocharacter* `ψ(X)` (for `T₁` spaces): minimum `κ` such that every singleton is
an intersection of at most `κ` open sets. -/
noncomputable def topPseudocharacter (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ x : X, sInf {κ : Cardinal.{u} | ∃ 𝒰 : Set (Set X),
    (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {x} ∧ #𝒰 = κ}

/-- The *tightness* `t(X)`: minimum `κ` such that `x ∈ closure A` implies `x ∈ closure B` for
some `B ⊆ A` with `#B ≤ κ`. -/
noncomputable def topTightness (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∀ (A : Set X) (x : X), x ∈ closure A →
    ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B}

/-- The *Lindelöf degree* `L(X)`: minimum `κ` such that every open cover has a subcover of
cardinality at most `κ`. -/
noncomputable def topLindelofDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ κ ∧ ⋃₀ 𝒱 = univ}

/-- The *`π`-character* `πχ(x, X)` at `x : X`: minimum cardinality of a local `π`-base at `x`. -/
noncomputable def topPiCharacterAt (X : Type u) [TopologicalSpace X] (x : X) : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ P : Set (Set X),
    (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
    (∀ V, IsOpen V → x ∈ V → ∃ U ∈ P, U ⊆ V) ∧ #P = κ}

/-- The *`π`-character* `πχ(X) = sup_{x ∈ X} πχ(x, X)`. -/
noncomputable def topPiCharacter (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ x : X, topPiCharacterAt X x

/-- The *weight* `w(X)` of a topological space: the minimum cardinality of a topological basis
(the raw, unfloored cardinal given by `sInf`). -/
noncomputable def topWeight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}

/-- The *cellularity* `c(X)` (Souslin number): the supremum of cardinalities of pairwise
disjoint families of nonempty open sets. -/
noncomputable def topCellularity (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sSup {κ : Cardinal.{u} | ∃ 𝒰 : Set (Set X),
    (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ}

/-- The *extent* `e(X)`: supremum of cardinalities of closed discrete subspaces of `X`. -/
noncomputable def topExtent (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sSup {κ : Cardinal.{u} | ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ #D = κ}

end TopologyByExample.OpenProblems

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactRadialSeqCompact
section _Consolidated_003

/-!
# Compact radial spaces are sequentially compact

Let `X` be compact and radial, and let `u` be a sequence in `X`. By compactness `u` has a cluster
point `x`.

* If infinitely many terms `u n` specialise to `x` (every open set containing `x` contains them),
  these terms form a subsequence converging to `x`.
* Otherwise choose `N` beyond all such indices. The point `x` is in the closure of the countable set
  `A = {u n | n ≥ N}`, so by radiality some well-ordered `S ⊆ A` converges to `x`. The set `S` has
  no greatest element: if `s` were greatest, `s` would lie in every neighbourhood of `x`, that is,
  `s = u n` with `n ≥ N` would specialise to `x`. Since `S` is countable, its order has a cofinal
  sequence `e`, which converges to `x`. Writing `e k = u (n k)`, the indices `n k` tend to infinity
  (eventually `e k` exceeds each of the finitely many values `u m` with `m < M`), so a subsequence
  of `n` is strictly increasing, giving a subsequence of `u` converging to `x`.

No separation axiom is used.

The declarations are in the namespace `TopologyByExample.CompactRadialSeqCompact`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompactRadialSeqCompact

variable {X : Type*} [TopologicalSpace X]

/-- A compact radial space is sequentially compact. -/
theorem seqCompactSpace [CompactSpace X] [RadialSpace X] : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨x, -, hx⟩ := isCompact_univ (f := map u atTop) (le_principal_iff.2 univ_mem)
  refine ⟨x, mem_univ x, ?_⟩
  by_cases hinf : {n | u n ⤳ x}.Infinite
  · refine ⟨Nat.nth (fun n ↦ u n ⤳ x), Nat.nth_strictMono hinf, ?_⟩
    refine tendsto_nhds.2 fun U hU hxU ↦ Eventually.of_forall fun k ↦ ?_
    exact (Nat.nth_mem_of_infinite hinf k).mem_open hU hxU
  obtain ⟨M, hM⟩ := (not_infinite.1 hinf).bddAbove
  set N := M + 1
  have hN : ∀ n, N ≤ n → ¬u n ⤳ x := fun n hn h ↦ by
    have := hM h
    omega
  have hxA : x ∈ closure (u '' Ici N) := hx.mem_closure_of_mem _ (image_mem_map (Ici_mem_atTop N))
  obtain ⟨S, hne, lo, wf, hSA, hS⟩ := RadialSpace.out _ x hxA
  have hSc : Countable S := (((to_countable (Ici N)).image u).mono hSA).to_subtype
  have hnomax : NoMaxOrder S := by
    refine ⟨fun s ↦ ?_⟩
    by_contra! htop
    have htop' : IsTop s := fun t ↦ htop t
    obtain ⟨n, hn, hns⟩ := hSA s.property
    refine hN n hn (specializes_iff_forall_open.2 fun U hU hxU ↦ ?_)
    have h := hS (hU.mem_nhds hxU)
    rw [htop'.atTop_eq, mem_map, mem_principal] at h
    rw [hns]
    exact h (mem_Ici.2 le_rfl)
  obtain ⟨e, he⟩ := Filter.exists_seq_tendsto (atTop : Filter S)
  choose n hnN hnu using fun k ↦ hSA (e k).property
  have hn : Tendsto n atTop atTop := by
    refine tendsto_atTop.2 fun M ↦ ?_
    have hall : ∀ᶠ k in atTop, ∀ m ∈ Iio M, ∀ h : u m ∈ S, (⟨u m, h⟩ : S) < e k := by
      refine (eventually_all_finite (finite_Iio M)).2 fun m _ ↦ ?_
      by_cases h : u m ∈ S
      · obtain ⟨t, ht⟩ := exists_gt (⟨u m, h⟩ : S)
        filter_upwards [he.eventually_ge_atTop t] with k hk
        exact fun _ ↦ ht.trans_le hk
      · exact Eventually.of_forall fun _ h' ↦ absurd h' h
    filter_upwards [hall] with k hk
    by_contra hlt
    push Not at hlt
    have h := hk (n k) hlt (by rw [hnu k]; exact (e k).property)
    have heq : (⟨u (n k), by rw [hnu k]; exact (e k).property⟩ : S) = e k := Subtype.ext (hnu k)
    exact lt_irrefl _ (heq ▸ h)
  obtain ⟨φ, hφ, hnφ⟩ := strictMono_subseq_of_tendsto_atTop hn
  refine ⟨n ∘ φ, hnφ, ?_⟩
  have h : u ∘ (n ∘ φ) = Subtype.val ∘ e ∘ φ := funext fun k ↦ hnu (φ k)
  rw [h]
  exact hS.comp (he.comp hφ.tendsto_atTop)

end TopologyByExample.CompactRadialSeqCompact

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompletelyNormalNoetherianRadial
section _Consolidated_004

/-!
# Completely normal Noetherian spaces are radial

Let `x` lie in the closure of `A`. Closed sets satisfy the descending chain condition, so among
the closures of the sets `A ∩ U`, for open neighbourhoods `U` of `x`, there is a minimal one,
`closure (A ∩ U₀)`; then `B = A ∩ U₀` lies in the closure of `A ∩ U` for every open neighbourhood
`U` of `x`. If some `b ∈ B` has `x` in the closure of `{b}`, the one-point set `{b}` converges to
`x`. Otherwise complete normality, applied to the separated sets `{b}` and `{x}`, puts every
`b ∈ B` in the closure of `{x}`, and then, applied to two points of `B`, shows that the closures
of the points of `B` form a chain. That chain is well-ordered by inclusion, again by the
descending chain condition; one point of `B` for each closure, ordered by the closures, is a
well-ordered subset of `A` converging to `x`.

The declarations are in the namespace `TopologyByExample.CompletelyNormalNoetherianRadial`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompletelyNormalNoetherianRadial

variable {X : Type*} [TopologicalSpace X]

/-- In a Noetherian space, a nonempty set of points whose closures form a chain, meeting every
open neighbourhood of `x`, contains a well-ordered subset converging to `x`. -/
theorem exists_wellOrdered_tendsto_of_chain [NoetherianSpace X] {B : Set X} {x : X}
    (hne : B.Nonempty) (hchain : ∀ b ∈ B, ∀ b' ∈ B, b ∈ closure {b'} ∨ b' ∈ closure {b})
    (hmeet : ∀ U, IsOpen U → x ∈ U → (U ∩ B).Nonempty) :
    ∃ (S : Set X) (_ : Nonempty S) (_ : LinearOrder S) (_ : WellFoundedLT S),
      S ⊆ B ∧ Tendsto (Subtype.val : S → X) atTop (𝓝 x) := by
  classical
  have hwfc : WellFoundedLT (Closeds X) :=
    ((noetherianSpace_tfae X).out 1 2).mp ‹NoetherianSpace X›
  have hwf : WellFounded ((· < ·) : Closeds X → Closeds X → Prop) := wellFounded_lt
  let c : X → Closeds X := fun b ↦ ⟨closure {b}, isClosed_closure⟩
  let rep : Closeds X → X := fun C ↦ if h : ∃ b ∈ B, c b = C then h.choose else x
  have hrep : ∀ b ∈ B, rep (c b) ∈ B ∧ c (rep (c b)) = c b := by
    intro b hb
    have h : ∃ b' ∈ B, c b' = c b := ⟨b, hb, rfl⟩
    simp only [rep, h, ↓reduceDIte]
    exact h.choose_spec
  let S : Set X := rep '' (c '' B)
  have hSB : S ⊆ B := by
    rintro _ ⟨_, ⟨b, hb, rfl⟩, rfl⟩
    exact (hrep b hb).1
  have hSrep : ∀ s ∈ S, rep (c s) = s := by
    rintro _ ⟨_, ⟨b, hb, rfl⟩, rfl⟩
    rw [(hrep b hb).2]
  have hcinj : ∀ s ∈ S, ∀ s' ∈ S, c s = c s' → s = s' := fun s hs s' hs' h ↦ by
    rw [← hSrep s hs, ← hSrep s' hs', h]
  have hcle : ∀ b ∈ B, ∀ b' ∈ B, c b ≤ c b' ∨ c b' ≤ c b := by
    intro b hb b' hb'
    rcases hchain b hb b' hb' with h | h
    · left
      change closure {b} ⊆ closure {b'}
      exact closure_minimal (singleton_subset_iff.2 h) isClosed_closure
    · right
      change closure {b'} ⊆ closure {b}
      exact closure_minimal (singleton_subset_iff.2 h) isClosed_closure
  let g : S → Ordinal := fun s ↦ WellFounded.rank (· < ·) (c s)
  have hglt : ∀ s s' : S, c s < c s' → g s < g s' := fun s s' h ↦ WellFounded.rank_lt_of_rel h
  have hgle : ∀ s s' : S, g s ≤ g s' → c s ≤ c s' := by
    intro s s' h
    rcases hcle s (hSB s.property) s' (hSB s'.property) with h' | h'
    · exact h'
    · rcases h'.lt_or_eq with h'' | h''
      · exact absurd (hglt s' s h'') (not_lt.2 h)
      · exact h''.ge
  have hginj : Function.Injective g := by
    intro s s' h
    exact Subtype.ext (hcinj s s.property s' s'.property
      (le_antisymm (hgle s s' h.le) (hgle s' s h.ge)))
  let lo : LinearOrder S := LinearOrder.lift' g hginj
  obtain ⟨b₀, hb₀⟩ := hne
  have hS0 : Nonempty S := ⟨⟨rep (c b₀), c b₀, ⟨b₀, hb₀, rfl⟩, rfl⟩⟩
  refine ⟨S, hS0, lo, ?_, hSB, ?_⟩
  · exact (InvImage.wf g Ordinal.lt_wf).mono fun a b h ↦ by
      have h' := lt_iff_le_not_ge.1 h
      exact lt_of_le_not_ge h'.1 h'.2
  rw [(nhds_basis_opens x).tendsto_right_iff]
  rintro U ⟨hxU, hUo⟩
  obtain ⟨b, hbU, hbB⟩ := hmeet U hUo hxU
  let s : S := ⟨rep (c b), c b, ⟨b, hbB, rfl⟩, rfl⟩
  have hbs : b ∈ closure {(s : X)} := by
    have h : closure {(s : X)} = closure {b} :=
      congrArg (fun C : Closeds X ↦ (C : Set X)) (hrep b hbB).2
    rw [h]
    exact subset_closure rfl
  rw [eventually_atTop]
  refine ⟨s, fun s' hs' ↦ ?_⟩
  have hcs : c s ≤ c s' := hgle s s' hs'
  have hbs' : b ∈ closure {(s' : X)} := (hcs : closure {(s : X)} ⊆ closure {(s' : X)}) hbs
  obtain ⟨y, hyU, rfl⟩ := mem_closure_iff.1 hbs' U hUo hbU
  exact hyU

/-- Every completely normal Noetherian space is radial. -/
theorem radialSpace_of_completelyNormal_of_noetherian [CompletelyNormalSpace X]
    [NoetherianSpace X] : RadialSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  have hwfc : WellFoundedLT (Closeds X) :=
    ((noetherianSpace_tfae X).out 1 2).mp ‹NoetherianSpace X›
  let F : Set (Closeds X) :=
    {C | ∃ U, IsOpen U ∧ x ∈ U ∧ (C : Set X) = closure (A ∩ U)}
  have hFne : F.Nonempty := ⟨⟨closure (A ∩ univ), isClosed_closure⟩, univ, isOpen_univ,
    mem_univ x, rfl⟩
  obtain ⟨Z, ⟨U₀, hU₀o, hxU₀, hZ⟩, hZmin⟩ := (wellFounded_lt (α := Closeds X)).has_min F hFne
  set B := A ∩ U₀ with hBdef
  have hkey : ∀ U, IsOpen U → x ∈ U → B ⊆ closure (A ∩ U) := by
    intro U hUo hxU
    let C : Closeds X := ⟨closure (A ∩ (U ∩ U₀)), isClosed_closure⟩
    have hCF : C ∈ F := ⟨U ∩ U₀, hUo.inter hU₀o, ⟨hxU, hxU₀⟩, rfl⟩
    have hCZ : C ≤ Z := by
      change closure (A ∩ (U ∩ U₀)) ⊆ (Z : Set X)
      rw [hZ]
      exact closure_mono (inter_subset_inter_right _ inter_subset_right)
    have hCZ' : C = Z := by
      by_contra hne
      exact hZmin C hCF (lt_of_le_of_ne hCZ hne)
    intro b hb
    have hbZ : b ∈ (Z : Set X) := by rw [hZ]; exact subset_closure hb
    rw [← hCZ'] at hbZ
    exact closure_mono (inter_subset_inter_right _ inter_subset_left) hbZ
  have hmeetB : ∀ U, IsOpen U → x ∈ U → (U ∩ B).Nonempty := by
    intro U hUo hxU
    obtain ⟨y, hyU₀, hyA⟩ := mem_closure_iff.1 hx (U ∩ U₀) (hUo.inter hU₀o) ⟨hxU, hxU₀⟩
    exact ⟨y, hyU₀.1, hyA, hyU₀.2⟩
  -- Two points neither of which is in the closure of the other have disjoint neighbourhoods.
  have hsep : ∀ a b : X, a ∉ closure {b} → b ∉ closure {a} →
      ∃ s ∈ 𝓝 a, ∃ t ∈ 𝓝 b, Disjoint s t := by
    intro a b hab hba
    have h := CompletelyNormalSpace.completely_normal (s := {a}) (t := {b})
      (disjoint_singleton_right.2 hba) (disjoint_singleton_left.2 hab)
    rw [nhdsSet_singleton, nhdsSet_singleton, Filter.disjoint_iff] at h
    exact h
  by_cases hcase : ∃ b ∈ B, x ∈ closure {b}
  · obtain ⟨b, hbB, hxb⟩ := hcase
    obtain ⟨S, h1, h2, h3, hSb, hS⟩ := exists_wellOrdered_tendsto_of_chain (B := {b}) (x := x)
      (singleton_nonempty b) (fun b₁ h₁ b₂ h₂ ↦ by
        rw [mem_singleton_iff] at h₁ h₂
        subst h₁ h₂
        exact Or.inl (subset_closure rfl))
      (fun U hUo hxU ↦ by
        obtain ⟨y, hyU, rfl⟩ := mem_closure_iff.1 hxb U hUo hxU
        exact ⟨y, hyU, rfl⟩)
    exact ⟨S, h1, h2, h3, hSb.trans (singleton_subset_iff.2 hbB.1), hS⟩
  · push Not at hcase
    have hBx : ∀ b ∈ B, b ∈ closure {x} := by
      intro b hb
      by_contra hbx
      obtain ⟨s, hs, t, ht, hst⟩ := hsep b x hbx (hcase b hb)
      obtain ⟨U, hUt, hUo, hxU⟩ := mem_nhds_iff.1 ht
      obtain ⟨y, hys, hyA⟩ := mem_closure_iff_nhds.1 (hkey U hUo hxU hb) s hs
      exact hst.ne_of_mem hys (hUt hyA.2) rfl
    have hchain : ∀ b ∈ B, ∀ b' ∈ B, b ∈ closure {b'} ∨ b' ∈ closure {b} := by
      intro b hb b' hb'
      by_contra! h
      obtain ⟨s, hs, t, ht, hst⟩ := hsep b b' h.1 h.2
      obtain ⟨_, hxs, rfl⟩ := mem_closure_iff_nhds.1 (hBx b hb) s hs
      obtain ⟨_, hxt, rfl⟩ := mem_closure_iff_nhds.1 (hBx b' hb') t ht
      exact hst.ne_of_mem hxs hxt rfl
    obtain ⟨S, h1, h2, h3, hSb, hS⟩ :=
      exists_wellOrdered_tendsto_of_chain
        (by obtain ⟨y, -, hy⟩ := hmeetB univ isOpen_univ (mem_univ x); exact ⟨y, hy⟩)
        hchain hmeetB
    exact ⟨S, h1, h2, h3, hSb.trans inter_subset_left, hS⟩

end TopologyByExample.CompletelyNormalNoetherianRadial

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.Morita.Statements
section _Consolidated_005

/-!
# Normal product characterizations of metrizability

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.Morita

/-- Morita's conjecture M(b) [van-mill-reed-1990-open-problems, Ch. 10, M(b), p. 189]: is a normal
`T₁` space `X` metrizable whenever `X × Y` is normal for every normal `T₁` space `Y` whose product
with every metrizable space is normal? -/
def MoritaConjectureB : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    (∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      (∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M)) →
      NormalSpace (X × Y)) →
    MetrizableSpace X

/-- Morita's conjecture M(c) [van-mill-reed-1990-open-problems, Ch. 10, M(c), p. 189]: is a normal
`T₁` space `X` metrizable and `σ`-locally compact whenever `X × Y` is normal for every normal `T₁`
countably paracompact space `Y`? -/
def MoritaConjectureC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    (∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      CountablyParacompactSpace Y → NormalSpace (X × Y)) →
    MetrizableSpace X ∧
      ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ LocallyCompactSpace (F n)) ∧ ⋃ n, F n = univ

end TopologyByExample.Morita

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.PowerWeightContinuum
section _Consolidated_006

/-!
# Powers indexed by the sets of reals have weight above the continuum

A power of a nontrivial `T₁` space indexed by `Set ℝ` does not have weight at most `𝔠`: a basic
neighbourhood of a constant point lies inside only finitely many of the open cylinders
`{z | z i ≠ b}`, so a basis has at least `2 ^ 𝔠` members.

The declarations are in the namespace `TopologyByExample.PowerWeightContinuum`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.PowerWeightContinuum

variable {Y : Type} [TopologicalSpace Y]

/-- A power of a nontrivial `T₁` space indexed by `Set ℝ` does not have weight at most `𝔠`. -/
theorem notWeightAtMostContinuumPi [T1Space Y] [Nontrivial Y] :
    ¬ WeightAtMostContinuum (Set ℝ → Y) := by
  classical
  rintro ⟨B, hB, hcard⟩
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  let p : Set ℝ → Y := fun _ ↦ a
  have hU : ∀ i : Set ℝ, ∃ V ∈ B, p ∈ V ∧ V ⊆ (fun z : Set ℝ → Y ↦ z i) ⁻¹' {b}ᶜ := fun i ↦
    hB.isOpen_iff.1 (isOpen_compl_singleton.preimage (continuous_apply i)) p hab
  choose g hgB hpg hgsub using hU
  let G : Set ℝ → B := fun i ↦ ⟨g i, hgB i⟩
  have hfib : ∀ V : B, #(G ⁻¹' {V}) ≤ ℵ₀ := by
    rintro ⟨V, hV⟩
    by_cases h : ∃ i, g i = V
    · obtain ⟨i0, rfl⟩ := h
      have hnhds : g i0 ∈ 𝓝 p := (hB.isOpen hV).mem_nhds (hpg i0)
      rw [nhds_pi, Filter.mem_pi'] at hnhds
      obtain ⟨I, t, ht, hsub⟩ := hnhds
      refine Cardinal.mk_le_aleph0_iff.2 (Set.Countable.to_subtype ?_)
      refine (I.finite_toSet.subset ?_).countable
      intro j hj
      by_contra hjI
      have hmem : Function.update p j b ∈ g i0 := by
        refine hsub fun k hk ↦ ?_
        have hkj : k ≠ j := fun hkj ↦ hjI (hkj ▸ hk)
        rw [Function.update_of_ne hkj]
        exact mem_of_mem_nhds (ht k)
      have hj' : g j = g i0 := congrArg Subtype.val hj
      have := hgsub j (hj' ▸ hmem)
      simp at this
    · have : G ⁻¹' {⟨V, hV⟩} = ∅ := by
        ext i
        simp only [mem_preimage, mem_singleton_iff, mem_empty_iff_false, iff_false]
        intro hi
        exact h ⟨i, congrArg Subtype.val hi⟩
      rw [this]
      simp
  have h1 : #(Set ℝ) ≤ #B * ℵ₀ := Cardinal.mk_le_mk_mul_of_mk_preimage_le G hfib
  have h2 : #B * ℵ₀ ≤ 𝔠 := by
    calc #B * ℵ₀ ≤ 𝔠 * ℵ₀ := mul_le_mul_left hcard _
      _ = 𝔠 := Cardinal.mul_aleph0_eq aleph0_le_continuum
  have h3 : #(Set ℝ) = 2 ^ 𝔠 := by rw [Cardinal.mk_set, Cardinal.mk_real]
  exact (Cardinal.cantor 𝔠).not_ge (h3 ▸ h1.trans h2)

end TopologyByExample.PowerWeightContinuum

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.SeparationAndHomogeneity
section _Consolidated_007

/-!
# Dowker spaces and homogeneity

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems

universe u

/-- A topological space `X` is a *Dowker space* if it is normal and `T₁`, yet fails to be
countably paracompact (equivalently, `X × I` is not normal). -/
def IsDowkerSpace (X : Type u) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧ ¬ CountablyParacompactSpace X

/-- A topological space `X` is *homogeneous* if for all `x, y : X` there exists a
self-homeomorphism sending `x` to `y`. -/
def IsHomogeneousSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x y : X, ∃ h : X ≃ₜ X, h x = y

end TopologyByExample.OpenProblems

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.SmallCardinalityLargeWeight
section _Consolidated_008

/-!
# Spaces with fewer than continuum many points and weight above the continuum

A space with `κ` points has at most `2 ^ κ` open sets, so its weight is at most `2 ^ κ`. This
file shows that the bound is attained up to the continuum: a space with fewer than `𝔠` points and
weight greater than `𝔠` exists exactly when `𝔠 < 2 ^ κ` for some cardinal `κ < 𝔠`.

The example is built from an independent family. For an infinite set `α`, the points are the
pairs `(F, 𝒢)` of a finite set `F ⊆ α` and a finite family `𝒢` of finite subsets of `α`; there
are `#α` of them. Each `S ⊆ α` gives the set `basicSet S` of pairs for which `S` agrees on `F`
with a member of `𝒢`, and these sets generate the topology. The pair `(∅, {∅})` lies in every
`basicSet S`, while for finitely many sets `S₁, …, Sₙ` and a further set `T` some pair lies in
every `basicSet Sᵢ` and outside `basicSet T`. Hence a member of a base that contains `(∅, {∅})`
is contained in `basicSet T` for only finitely many `T`, and a base has at least `2 ^ #α`
members whenever that cardinal is uncountable.

## Main results

* `IndependentFamilySpace.mk_eq`: the space on an infinite set `α` has `#α` points.
* `IndependentFamilySpace.not_weightAtMostContinuum`: its weight exceeds `𝔠` when `𝔠 < 2 ^ #α`.
* `exists_mk_lt_continuum_not_weightAtMostContinuum_iff`: the cardinal criterion.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

universe u

namespace TopologyByExample

/-- The points of the independent-family space on `α`: a finite subset of `α` together with a
finite family of finite subsets of `α`. -/
structure IndependentFamilySpace (α : Type u) where
  /-- The finite set on which subsets of `α` are compared. -/
  support : Finset α
  /-- The finite family of traces. -/
  traces : Finset (Finset α)

namespace IndependentFamilySpace

variable {α : Type u}

/-- The points of the space correspond to pairs. -/
def equivProd (α : Type u) : IndependentFamilySpace α ≃ Finset α × Finset (Finset α) where
  toFun p := (p.support, p.traces)
  invFun q := ⟨q.1, q.2⟩

/-- The space on an infinite set `α` has `#α` points. -/
theorem mk_eq (α : Type u) [Infinite α] : #(IndependentFamilySpace α) = #α := by
  rw [(equivProd α).cardinal_eq, mk_prod, lift_id, lift_id, mk_finset_of_infinite,
    mk_finset_of_infinite, mk_finset_of_infinite, mul_eq_self (aleph0_le_mk α)]

/-- The points at which `S` agrees, on the support, with a member of the family of traces. -/
def basicSet (S : Set α) : Set (IndependentFamilySpace α) :=
  {p | ∃ G ∈ p.traces, ∀ x ∈ p.support, x ∈ S ↔ x ∈ G}

/-- The point with empty support whose only trace is the empty set. -/
def base : IndependentFamilySpace α := ⟨∅, {∅}⟩

theorem base_mem_basicSet (S : Set α) : base ∈ basicSet S :=
  ⟨∅, Finset.mem_singleton_self _, fun _ hx ↦ absurd hx (Finset.notMem_empty _)⟩

/-- The sets `basicSet S` form an independent family: finitely many of them never have their
intersection contained in a further one. -/
theorem exists_mem_basicSet_notMem (𝒮 : Finset (Set α)) {T : Set α} (hT : T ∉ 𝒮) :
    ∃ p : IndependentFamilySpace α, (∀ S ∈ 𝒮, p ∈ basicSet S) ∧ p ∉ basicSet T := by
  classical
  have h (S : Set α) (hS : S ∈ 𝒮) : ∃ x, ¬(x ∈ T ↔ x ∈ S) := by
    by_contra! hx
    exact hT ((Set.ext hx : T = S) ▸ hS)
  choose x hx using h
  let F : Finset α := 𝒮.attach.image fun S ↦ x S.val S.property
  have hF (S : Set α) (hS : S ∈ 𝒮) : x S hS ∈ F :=
    Finset.mem_image.2 ⟨⟨S, hS⟩, Finset.mem_attach _ _, rfl⟩
  refine ⟨⟨F, 𝒮.image fun S ↦ F.filter (· ∈ S)⟩, fun S hS ↦ ?_, ?_⟩
  · exact ⟨F.filter (· ∈ S), Finset.mem_image_of_mem _ hS, fun y hy ↦ by simp [hy]⟩
  · rintro ⟨G, hG, hTG⟩
    obtain ⟨S, hS, rfl⟩ := Finset.mem_image.1 hG
    refine hx S hS ((hTG _ (hF S hS)).trans ?_)
    simp [hF S hS]

/-- The topology generated by the sets `basicSet S`. -/
instance : TopologicalSpace (IndependentFamilySpace α) := generateFrom (range basicSet)

theorem isOpen_basicSet (S : Set α) : IsOpen (basicSet S) :=
  isOpen_generateFrom_of_mem (mem_range_self S)

/-- An open set containing `base` contains a finite intersection of the sets `basicSet S`. -/
theorem exists_finset_of_isOpen {U : Set (IndependentFamilySpace α)} (hU : IsOpen U)
    (h0 : base ∈ U) :
    ∃ 𝒮 : Finset (Set α), ∀ p, (∀ S ∈ 𝒮, p ∈ basicSet S) → p ∈ U := by
  classical
  change GenerateOpen (range basicSet) U at hU
  induction hU with
  | basic U hU =>
    obtain ⟨S, rfl⟩ := hU
    exact ⟨{S}, fun p hp ↦ hp S (Finset.mem_singleton_self S)⟩
  | univ => exact ⟨∅, fun p _ ↦ mem_univ p⟩
  | inter U V _ _ ihU ihV =>
    obtain ⟨𝒮, h𝒮⟩ := ihU h0.1
    obtain ⟨𝒯, h𝒯⟩ := ihV h0.2
    exact ⟨𝒮 ∪ 𝒯, fun p hp ↦ ⟨h𝒮 p fun S hS ↦ hp S (Finset.mem_union_left _ hS),
      h𝒯 p fun S hS ↦ hp S (Finset.mem_union_right _ hS)⟩⟩
  | sUnion K _ ih =>
    obtain ⟨V, hV, h0V⟩ := h0
    obtain ⟨𝒮, h𝒮⟩ := ih V hV h0V
    exact ⟨𝒮, fun p hp ↦ ⟨V, hV, h𝒮 p hp⟩⟩

/-- The weight of the space on `α` exceeds the continuum when `α` has more than continuum many
subsets. -/
theorem not_weightAtMostContinuum (h : 𝔠 < #(Set α)) :
    ¬WeightAtMostContinuum (IndependentFamilySpace α) := by
  rintro ⟨B, hB, hBc⟩
  have h1 (b : Set (IndependentFamilySpace α)) : ∃ 𝒮 : Finset (Set α),
      b ∈ B → base ∈ b → ∀ p, (∀ S ∈ 𝒮, p ∈ basicSet S) → p ∈ b := by
    by_cases hb : b ∈ B ∧ base ∈ b
    · obtain ⟨𝒮, h𝒮⟩ := exists_finset_of_isOpen (hB.isOpen hb.1) hb.2
      exact ⟨𝒮, fun _ _ ↦ h𝒮⟩
    · exact ⟨∅, fun hbB h0 ↦ (hb ⟨hbB, h0⟩).elim⟩
  choose 𝒮 h𝒮 using h1
  have hcover : (univ : Set (Set α)) ⊆ ⋃ b : B, (𝒮 b : Set (Set α)) := by
    intro T _
    obtain ⟨b, hbB, h0b, hbT⟩ :=
      hB.exists_subset_of_mem_open (base_mem_basicSet T) (isOpen_basicSet T)
    refine mem_iUnion.2 ⟨⟨b, hbB⟩, ?_⟩
    by_contra hT
    obtain ⟨p, hp, hpT⟩ := exists_mem_basicSet_notMem (𝒮 b) (T := T) (by simpa using hT)
    exact hpT (hbT (h𝒮 b hbB h0b p hp))
  have hle : #(Set α) ≤ 𝔠 :=
    calc #(Set α) = #(univ : Set (Set α)) := mk_univ.symm
      _ ≤ #(⋃ b : B, (𝒮 b : Set (Set α))) := mk_le_mk_of_subset hcover
      _ ≤ #B * ⨆ b : B, #(𝒮 b : Set (Set α)) := mk_iUnion_le _
      _ ≤ 𝔠 * ℵ₀ := mul_le_mul' hBc
        (ciSup_le' fun b ↦ (Finset.finite_toSet (𝒮 b)).lt_aleph0.le)
      _ = 𝔠 := continuum_mul_aleph0
  exact h.not_ge hle

end IndependentFamilySpace

/-- A space with fewer than continuum many points whose weight exceeds the continuum exists
exactly when some cardinal below the continuum has more than continuum many subsets. -/
theorem exists_mk_lt_continuum_not_weightAtMostContinuum_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), #X < 𝔠 ∧ ¬WeightAtMostContinuum X) ↔
      ∃ κ : Cardinal.{u}, κ < 𝔠 ∧ 𝔠 < 2 ^ κ := by
  constructor
  · rintro ⟨X, _, hX, hw⟩
    refine ⟨#X, hX, lt_of_not_ge fun h ↦ hw ⟨⟨{U | IsOpen U}, isTopologicalBasis_opens, ?_⟩⟩⟩
    exact (mk_set_le _).trans ((mk_set (α := X)).trans_le h)
  · rintro ⟨κ, hκ, hpow⟩
    induction κ using Cardinal.inductionOn with
    | _ α =>
      have : Infinite α := by
        by_contra hfin
        rw [not_infinite_iff_finite] at hfin
        exact (hpow.trans ((power_lt_aleph0 ofNat_lt_aleph0
          (lt_aleph0_of_finite α)).trans_le aleph0_le_continuum)).false
      exact ⟨IndependentFamilySpace α, inferInstance, by rwa [IndependentFamilySpace.mk_eq],
        IndependentFamilySpace.not_weightAtMostContinuum (by rwa [mk_set])⟩

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.SoberAndWellFiltered
section _Consolidated_009

/-!
# Sobriety, saturated sets and well-filtered spaces

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems

universe u

/-- A topological space `X` is *sober* if every nonempty irreducible closed subset is the closure
of a unique point. -/
def IsSoberSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → IsIrreducible F → ∃! x : X, closure ({x} : Set X) = F

/-- A subset `K` of `X` is *saturated* if it equals the intersection of all open sets containing
it. -/
def IsSaturatedSet {X : Type u} [TopologicalSpace X] (K : Set X) : Prop :=
  K = ⋂₀ {U : Set X | IsOpen U ∧ K ⊆ U}

/-- A topological space `X` is *well-filtered* if whenever a downward-directed family of compact
saturated sets has intersection inside an open set `U`, some member already lies inside `U`. -/
def IsWellFilteredSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (ℱ : Set (Set X)) (U : Set X), ℱ.Nonempty → IsOpen U →
    (∀ K ∈ ℱ, IsCompact K ∧ IsSaturatedSet K) →
    (∀ K₁ ∈ ℱ, ∀ K₂ ∈ ℱ, ∃ K₃ ∈ ℱ, K₃ ⊆ K₁ ∩ K₂) →
    ⋂₀ ℱ ⊆ U → ∃ K ∈ ℱ, K ⊆ U

end TopologyByExample.OpenProblems

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.WeightCardinality
section _Consolidated_010

/-!
# Weight at most the continuum bounds the cardinality of a `T₀` space

A point of a `T₀` space is determined by the members of a basis that contain it. Hence a `T₀`
space with a basis of cardinality at most `𝔠` has at most `2 ^ 𝔠` points
(`WeightAtMostContinuum.mk_le_two_power`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A `T₀` space of weight at most the continuum has at most `2 ^ 𝔠` points. -/
theorem WeightAtMostContinuum.mk_le_two_power [T0Space X] (hw : WeightAtMostContinuum X) :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨B, hB, hBcard⟩ := hw.out
  let φ : X → Set B := fun x => {U : B | x ∈ U.val}
  have hφ : Injective φ := fun x y hxy => by
    have key : ∀ W (hW : W ∈ B), x ∈ W ↔ y ∈ W := fun W hW => by
      have h : (⟨W, hW⟩ : B) ∈ φ x ↔ (⟨W, hW⟩ : B) ∈ φ y := by rw [hxy]
      exact h
    refine (inseparable_iff_forall_isOpen.2 fun s hs => ⟨fun hx => ?_, fun hy => ?_⟩).eq
    · obtain ⟨W, hWB, hxW, hWs⟩ := hB.exists_subset_of_mem_open hx hs
      exact hWs ((key W hWB).1 hxW)
    · obtain ⟨W, hWB, hyW, hWs⟩ := hB.exists_subset_of_mem_open hy hs
      exact hWs ((key W hWB).2 hyW)
  calc #X ≤ #(Set B) := Cardinal.mk_le_of_injective hφ
    _ = 2 ^ #B := Cardinal.mk_set
    _ ≤ 2 ^ 𝔠 := Cardinal.power_le_power_left two_ne_zero hBcard

end TopologyByExample

end
end _Consolidated_010
