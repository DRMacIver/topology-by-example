/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finsupp.Defs
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Compactness.Compact
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.LocalProperties

/-!
# The infinite simplex with the absorbing weak topology `A_∞`

`TopologyByExample.InfiniteSimplexWeak` is the infinite simplex `Δ^∞ = ⋃_n Δ^n` (finitely supported
nonnegative real sequences summing to `1`) endowed with the coarsening of the weak topology in which
every open neighbourhood of the `(n + 1)`-st vertex `z_{n+1}` contains all but finitely many points
of the previous face `Δ^n`.

The space is connected by embedded arcs (hence `T₁`, arc connected, path connected, and connected),
strategically Rothberger (hence Rothberger, Menger, and Lindelöf), separable, and hemicompact
(hence `σ`-compact), while failing to be compact, locally Hausdorff, or extremally disconnected.

## Main results

* `InfiniteSimplexWeak.embeddedArcConnected`
* `InfiniteSimplexWeak.wins_history`
* `InfiniteSimplexWeak.hemicompact`, `.not_compactSpace`
* `InfiniteSimplexWeak.separableSpace`
* `InfiniteSimplexWeak.not_locallyHausdorffSpace`, `.not_extremallyDisconnected`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

namespace InfiniteSimplexWeakAux

/-- Points of the infinite simplex `Δ^∞`: finitely supported nonnegative real sequences summing
to `1`. -/
abbrev SimplexPt : Type :=
  {f : ℕ →₀ ℝ // (∀ i, 0 ≤ f i) ∧ f.sum (fun _ r ↦ r) = 1}

/-- The standard Euclidean `n`-simplex `Δ^n`. -/
abbrev StdSimplex (n : ℕ) : Type :=
  {v : Fin (n + 1) → ℝ // (∀ i, 0 ≤ v i) ∧ ∑ i, v i = 1}

/-- Embedding of the standard `n`-simplex `Δ^n` into `Δ^∞`. -/
def embed (n : ℕ) (v : StdSimplex n) : SimplexPt :=
  ⟨Finsupp.onFinset (Finset.range (n + 1))
    (fun k ↦ if h : k < n + 1 then v.val ⟨k, h⟩ else 0)
    (fun k hk ↦ by
      rw [Finset.mem_range]
      by_contra h
      exact hk (dite_eq_right_iff.2 fun h' ↦ (h h').elim)),
    by
      intro i
      simp only [Finsupp.onFinset_apply]
      split_ifs with h
      · exact v.property.1 ⟨i, h⟩
      · exact le_rfl,
    by
      rw [Finsupp.sum_of_support_subset _ (Finsupp.support_onFinset_subset) _ (fun _ _ ↦ rfl)]
      rw [Finset.sum_range]
      simp only [Finsupp.onFinset_apply, Fin.isLt, ↓reduceDIte]
      exact v.property.2⟩

theorem embed_apply (n : ℕ) (v : StdSimplex n) (k : ℕ) :
    (embed n v).val k = if h : k < n + 1 then v.val ⟨k, h⟩ else 0 :=
  rfl

theorem embed_injective (n : ℕ) : Function.Injective (embed n) := by
  intro v₁ v₂ h
  apply Subtype.ext
  funext i
  have h1 := congrArg (fun x : SimplexPt ↦ x.val i.val) h
  simp only [embed_apply, i.isLt, ↓reduceDIte] at h1
  exact h1

/-- The `n`-th vertex `z_n` of `Δ^∞`. -/
def vertex (n : ℕ) : SimplexPt :=
  ⟨Finsupp.single n 1,
    fun i ↦ by
      by_cases h : i = n
      · subst h; simp
      · rw [Finsupp.single_eq_of_ne h],
    by exact Finsupp.sum_single_index rfl⟩

theorem vertex_apply (n k : ℕ) : (vertex n).val k = if n = k then 1 else 0 := by
  simp [vertex, Finsupp.single_apply]

theorem vertex_injective : Function.Injective vertex := by
  intro m n h
  have h1 := congrArg (fun x : SimplexPt ↦ x.val m) h
  simp only [vertex_apply, ↓reduceIte] at h1
  by_contra hne
  rw [ite_eq_right_iff.2 fun h' ↦ (hne h'.symm).elim] at h1
  norm_num at h1

/-- The `n`-th finite face `Δ^n ⊆ Δ^∞`. -/
def face (n : ℕ) : Set SimplexPt := {x | ∀ i, n < i → x.val i = 0}

theorem mem_face_iff {n : ℕ} {x : SimplexPt} : x ∈ face n ↔ ∀ i, n < i → x.val i = 0 := Iff.rfl

theorem range_embed_eq_face (n : ℕ) : range (embed n) = face n := by
  ext x
  constructor
  · rintro ⟨v, rfl⟩ i hi
    simp [embed_apply, not_lt.2 (Nat.succ_le_of_lt hi)]
  · intro hx
    let v : StdSimplex n := ⟨fun i ↦ x.val i.val, fun i ↦ x.property.1 i.val, by
      have hsub : x.val.support ⊆ Finset.range (n + 1) := by
        intro k hk
        rw [Finset.mem_range]
        by_contra h
        exact Finsupp.mem_support_iff.1 hk (hx k (Nat.lt_of_succ_le (not_lt.1 h)))
      have hsum := Finsupp.sum_of_support_subset x.val hsub (fun _ r ↦ r) (fun _ _ ↦ rfl)
      rw [← Finset.sum_range, ← hsum, x.property.2]⟩
    refine ⟨v, Subtype.ext ?_⟩
    ext k
    rw [embed_apply]
    split_ifs with hk
    · rfl
    · exact (hx k (Nat.lt_of_succ_le (not_lt.1 hk))).symm

theorem exists_mem_face (x : SimplexPt) : ∃ n : ℕ, x ∈ face n := by
  refine ⟨x.val.support.sup id, fun i hi ↦ ?_⟩
  by_contra hne
  have hle : i ≤ x.val.support.sup id := Finset.le_sup (f := id) (Finsupp.mem_support_iff.2 hne)
  exact not_le.2 hi hle

theorem vertex_mem_face_iff {m n : ℕ} : vertex m ∈ face n ↔ m ≤ n := by
  constructor
  · intro hm
    by_contra hgt
    have := hm m (not_le.1 hgt)
    simp [vertex_apply] at this
  · intro hle i hi
    rw [vertex_apply, ite_eq_right_iff.2 (by omega)]

theorem face_mono {m n : ℕ} (h : m ≤ n) : face m ⊆ face n :=
  fun _ hx i hi ↦ hx i (lt_of_le_of_lt h hi)

/-- Standard inclusion `Δ^m → Δ^n` for `m ≤ n`. -/
def stdInc {m n : ℕ} (h : m ≤ n) (v : StdSimplex m) : StdSimplex n :=
  ⟨fun i ↦ if hi : i.val < m + 1 then v.val ⟨i.val, hi⟩ else 0,
    fun i ↦ by
      dsimp only
      split_ifs with hi
      · exact v.property.1 ⟨i.val, hi⟩
      · exact le_rfl,
    by
      have hfilt : (∑ i : Fin (n + 1), if hi : i.val < m + 1 then v.val ⟨i.val, hi⟩ else 0) =
          ∑ i ∈ Finset.univ.filter (fun i : Fin (n + 1) ↦ i.val < m + 1),
            if hi : i.val < m + 1 then v.val ⟨i.val, hi⟩ else 0 := by
        symm
        refine Finset.sum_subset (Finset.filter_subset _ _) fun i _ hi ↦ ?_
        have hnot : ¬ (i.val < m + 1) := by simpa using hi
        exact dite_eq_right_iff.2 fun h' ↦ (hnot h').elim
      rw [hfilt]
      have hsum : (∑ i ∈ Finset.univ.filter (fun i : Fin (n + 1) ↦ i.val < m + 1),
            if hi : i.val < m + 1 then v.val ⟨i.val, hi⟩ else 0) =
          ∑ j : Fin (m + 1), v.val j := by
        refine Finset.sum_bij (fun i hi ↦ ⟨i.val, (Finset.mem_filter.1 hi).2⟩)
          (fun _ _ ↦ Finset.mem_univ _)
          (fun _ _ _ _ h ↦ Fin.ext (congrArg (fun x : Fin (m + 1) ↦ x.val) h))
          (fun j _ ↦ ⟨⟨j.val, lt_of_lt_of_le j.isLt (Nat.succ_le_succ h)⟩,
            Finset.mem_filter.2 ⟨Finset.mem_univ _, j.isLt⟩, rfl⟩)
          (fun i hi ↦ by
            have hlt : i.val < m + 1 := (Finset.mem_filter.1 hi).2
            simp only [hlt, ↓reduceDIte])
      rw [hsum, v.property.2]⟩

theorem continuous_stdInc {m n : ℕ} (h : m ≤ n) : Continuous (stdInc h) := by
  refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
  by_cases hi : i.val < m + 1
  · simp only [hi, ↓reduceDIte]
    exact (continuous_apply (⟨i.val, hi⟩ : Fin (m + 1))).comp continuous_subtypeVal
  · simp only [hi, ↓reduceDIte]
    exact continuous_const

theorem embed_stdInc {m n : ℕ} (h : m ≤ n) (v : StdSimplex m) :
    embed n (stdInc h v) = embed m v := by
  apply Subtype.ext
  ext k
  simp only [embed_apply, stdInc]
  by_cases h1 : k < n + 1 <;> by_cases h2 : k < m + 1
  · simp only [h1, h2, ↓reduceDIte]
  · simp only [h1, h2, ↓reduceDIte]
  · exact absurd (lt_of_lt_of_le h2 (Nat.succ_le_succ h)) h1
  · simp only [h1, h2, ↓reduceDIte]

/-- `StdSimplex n` is compact. -/
instance compactSpace_stdSimplex (n : ℕ) : CompactSpace (StdSimplex n) := by
  rw [← isCompact_univ_iff]
  have hsub : IsCompact {v : Fin (n + 1) → ℝ | (∀ i, 0 ≤ v i) ∧ ∑ i, v i = 1} := by
    have hbox : IsCompact (Set.pi Set.univ fun _ : Fin (n + 1) ↦ Set.Icc (0 : ℝ) 1) :=
      isCompact_univ_pi fun _ ↦ isCompact_Icc
    refine hbox.of_isClosed_subset ?_ ?_
    · have hsum_cont : Continuous (fun v : Fin (n + 1) → ℝ ↦ ∑ i, v i) := by fun_prop
      have hcl : IsClosed ((⋂ i : Fin (n + 1), {v : Fin (n + 1) → ℝ | 0 ≤ v i}) ∩
          {v : Fin (n + 1) → ℝ | ∑ i, v i = 1}) :=
        (isClosed_iInter fun i ↦ isClosed_le continuous_const (continuous_apply i)).inter
          (isClosed_eq hsum_cont continuous_const)
      have heq : {v : Fin (n + 1) → ℝ | (∀ i, 0 ≤ v i) ∧ ∑ i, v i = 1} =
          (⋂ i : Fin (n + 1), {v : Fin (n + 1) → ℝ | 0 ≤ v i}) ∩
          {v : Fin (n + 1) → ℝ | ∑ i, v i = 1} := by
        ext v; simp
      rw [heq]
      exact hcl
    · intro v ⟨hv0, hv1⟩ i _
      refine ⟨hv0 i, ?_⟩
      have hle : v i ≤ ∑ j : Fin (n + 1), v j :=
        Finset.single_le_sum (fun j _ ↦ hv0 j) (Finset.mem_univ i)
      linarith
  exact isCompact_iff_isCompact_univ.1 hsub

/-- Weakly open sets of `Δ^∞`: open on every finite face `Δ^n`. -/
def IsWeakOpen (U : Set SimplexPt) : Prop :=
  ∀ n : ℕ, IsOpen (embed n ⁻¹' U)

theorem isWeakOpen_univ : IsWeakOpen univ := fun _ ↦ isOpen_univ

theorem isWeakOpen_inter {U V : Set SimplexPt} (hU : IsWeakOpen U) (hV : IsWeakOpen V) :
    IsWeakOpen (U ∩ V) := fun n ↦ (hU n).inter (hV n)

theorem isWeakOpen_sUnion {S : Set (Set SimplexPt)} (hS : ∀ U ∈ S, IsWeakOpen U) :
    IsWeakOpen (⋃₀ S) := fun n ↦ by
  rw [preimage_sUnion]
  exact isOpen_biUnion fun U hU ↦ hS U hU n

/-- A set whose intersection with every `face n` is finite has weakly open complement. -/
theorem isWeakOpen_compl_of_finite_inter {S : Set SimplexPt}
    (hS : ∀ n : ℕ, (S ∩ face n).Finite) : IsWeakOpen Sᶜ := by
  intro n
  rw [preimage_compl]
  refine Set.Finite.isClosed ?_ |>.isOpen_compl
  have hsub : embed n ⁻¹' S ⊆ embed n ⁻¹' (S ∩ face n) := fun v hv ↦
    ⟨hv, range_embed_eq_face n ▸ mem_range_self v⟩
  exact ((hS n).preimage (embed_injective n).injOn).subset hsub

/-- The set of vertices meets each `face n` finitely. -/
theorem range_vertex_inter_face_finite (n : ℕ) : (range vertex ∩ face n).Finite := by
  refine ((Finset.range (n + 1)).finite_toSet.image vertex).subset ?_
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, Finset.mem_range.2 (Nat.lt_succ_of_le (vertex_mem_face_iff.1 hm)), rfl⟩

/-- The `k`-th coordinate function is weakly continuous (its preimage of any open set is weakly
open). -/
theorem isWeakOpen_coord {k : ℕ} {O : Set ℝ} (hO : IsOpen O) :
    IsWeakOpen {x : SimplexPt | x.val k ∈ O} := by
  intro n
  change IsOpen {v : StdSimplex n | (embed n v).val k ∈ O}
  by_cases hk : k < n + 1
  · have hcont : Continuous (fun v : StdSimplex n ↦ (embed n v).val k) := by
      simp only [embed_apply, hk, ↓reduceDIte]
      exact (continuous_apply (⟨k, hk⟩ : Fin (n + 1))).comp continuous_subtypeVal
    exact hO.preimage hcont
  · have hcont : Continuous (fun v : StdSimplex n ↦ (embed n v).val k) := by
      simp only [embed_apply, hk, ↓reduceDIte]
      exact continuous_const
    exact hO.preimage hcont

/-- The absorbing weak topology on `Δ^∞`. -/
@[instance_reducible]
def absorbingWeakTopology : TopologicalSpace SimplexPt where
  IsOpen U := IsWeakOpen U ∧ ∀ n : ℕ, vertex (n + 1) ∈ U → (face n \ U).Finite
  isOpen_univ := ⟨isWeakOpen_univ, fun _ _ ↦ by simp⟩
  isOpen_inter U V hU hV :=
    ⟨isWeakOpen_inter hU.1 hV.1, fun n ⟨hnU, hnV⟩ ↦ by
      rw [sdiff_inter]
      exact (hU.2 n hnU).union (hV.2 n hnV)⟩
  isOpen_sUnion S hS :=
    ⟨isWeakOpen_sUnion fun U hU ↦ (hS U hU).1, fun n ⟨U, hUS, hnU⟩ ↦
      ((hS U hUS).2 n hnU).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hUS))⟩

end InfiniteSimplexWeakAux

open InfiniteSimplexWeakAux

/-- The infinite simplex `Δ^∞` with the weak topology coarsened so that every open neighbourhood of
the `(n + 1)`-st vertex contains all but finitely many points of the previous face `Δ^n`. -/
abbrev InfiniteSimplexWeak : Type :=
  WithTopology SimplexPt absorbingWeakTopology

namespace InfiniteSimplexWeak

/-- The identity map from `SimplexPt` to `InfiniteSimplexWeak`. -/
abbrev toX : SimplexPt → InfiniteSimplexWeak := WithTopology.toTopology _

/-- The identity map from `InfiniteSimplexWeak` to `SimplexPt`. -/
abbrev ofX : InfiniteSimplexWeak → SimplexPt := WithTopology.ofTopology

theorem toX_injective : Function.Injective toX := WithTopology.toTopology_injective _

theorem ofX_injective : Function.Injective ofX := WithTopology.ofTopology_injective _

theorem isOpen_iff {U : Set InfiniteSimplexWeak} :
    IsOpen U ↔ IsWeakOpen (toX ⁻¹' U) ∧
      ∀ n : ℕ, vertex (n + 1) ∈ toX ⁻¹' U → (face n \ toX ⁻¹' U).Finite :=
  Iff.rfl

theorem continuous_embed (n : ℕ) : Continuous (fun v : StdSimplex n ↦ toX (embed n v)) :=
  continuous_def.2 fun _ hU ↦ (isOpen_iff.1 hU).1 n

instance : Nonempty InfiniteSimplexWeak := ⟨toX (vertex 0)⟩

instance : Nontrivial InfiniteSimplexWeak :=
  ⟨⟨toX (vertex 0), toX (vertex 1), toX_injective.ne (vertex_injective.ne (by norm_num))⟩⟩

/-- Every finite face `Δ^n` is compact in `InfiniteSimplexWeak`. -/
theorem isCompact_face (n : ℕ) : IsCompact (toX '' face n) := by
  rw [← range_embed_eq_face n, ← range_comp]
  exact isCompact_range (continuous_embed n)

/-- The space is hemicompact, witnessed by the finite faces `Δ^n`. -/
instance hemicompact : CompactTests.Hemicompact InfiniteSimplexWeak := by
  classical
  refine ⟨⟨fun n ↦ toX '' face n, isCompact_face, fun A hA ↦ ?_⟩⟩
  by_contra hnot
  push Not at hnot
  -- Build a sequence `s : ℕ → SimplexPt` in `toX ⁻¹' A` with `s (k + 1) ∉ face (maxSupp (s k))`.
  have hstep : ∀ n : ℕ, ∃ x ∈ toX ⁻¹' A, x ∉ face n := by
    intro n
    have h := hnot n
    rw [not_subset] at h
    obtain ⟨z, hzA, hznot⟩ := h
    exact ⟨ofX z, hzA, fun hf ↦ hznot ⟨ofX z, hf, rfl⟩⟩
  let maxSupp : SimplexPt → ℕ := fun x ↦ x.val.support.sup id
  let s : ℕ → SimplexPt := Nat.rec (hstep 0).choose fun _ prev ↦ (hstep (maxSupp prev)).choose
  have hsA : ∀ k, s k ∈ toX ⁻¹' A := by
    intro k
    cases k with
    | zero => exact (hstep 0).choose_spec.1
    | succ k => exact (hstep (maxSupp (s k))).choose_spec.1
  have hs_gt : ∀ k, maxSupp (s k) < maxSupp (s (k + 1)) := by
    intro k
    have hnotf : s (k + 1) ∉ face (maxSupp (s k)) := (hstep (maxSupp (s k))).choose_spec.2
    rw [mem_face_iff] at hnotf
    push Not at hnotf
    obtain ⟨i, hi, hne⟩ := hnotf
    exact lt_of_lt_of_le hi (Finset.le_sup (f := id) (Finsupp.mem_support_iff.2 hne))
  have hmax_strictMono : StrictMono (fun k ↦ maxSupp (s k)) :=
    strictMono_nat_of_lt_succ hs_gt
  have hs_inj : Function.Injective s := fun a b hab ↦
    hmax_strictMono.injective (congrArg maxSupp hab)
  set S : Set SimplexPt := range s
  set Z : Set SimplexPt := range vertex
  have hS_fin : ∀ n : ℕ, (S ∩ face n).Finite := by
    intro n
    refine ((Finset.range (n + 1)).finite_toSet.image s).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hkf⟩
    have hle : maxSupp (s k) ≤ n := Finset.sup_le fun i hi ↦ by
      by_contra hgt
      exact Finsupp.mem_support_iff.1 hi (hkf i (not_le.1 hgt))
    have hk_le : k ≤ maxSupp (s k) := hmax_strictMono.id_le k
    exact ⟨k, Finset.mem_range.2 (Nat.lt_succ_of_le (hk_le.trans hle)), rfl⟩
  have hSZ_fin : ∀ n : ℕ, ((S ∪ Z) ∩ face n).Finite := by
    intro n
    rw [union_inter_distrib_right]
    exact (hS_fin n).union (range_vertex_inter_face_finite n)
  -- Open cover of `InfiniteSimplexWeak` indexed by `Unit ⊕ ℕ ⊕ ℕ`:
  -- `U₀ = (S ∪ Z)ᶜ`, `V k = ((S \ {s k}) ∪ (Z \ {s k}))ᶜ`, `W m = (S ∪ (Z \ {vertex m}))ᶜ`.
  let U : Unit ⊕ ℕ ⊕ ℕ → Set InfiniteSimplexWeak
    | Sum.inl () => ofX ⁻¹' (S ∪ Z)ᶜ
    | Sum.inr (Sum.inl k) => ofX ⁻¹' ((S \ {s k}) ∪ (Z \ {s k}))ᶜ
    | Sum.inr (Sum.inr m) => ofX ⁻¹' (S ∪ (Z \ {vertex m}))ᶜ
  have hU_open : ∀ idx, IsOpen (U idx) := by
    rintro (⟨⟩ | k | m)
    · rw [isOpen_iff]
      refine ⟨isWeakOpen_compl_of_finite_inter hSZ_fin, fun n hn ↦ ?_⟩
      exact (hn (Or.inr (mem_range_self _))).elim
    · rw [isOpen_iff]
      have hsub : (S \ {s k}) ∪ (Z \ {s k}) ⊆ S ∪ Z := union_subset_union sdiff_subset sdiff_subset
      refine ⟨isWeakOpen_compl_of_finite_inter fun n ↦
        (hSZ_fin n).subset (inter_subset_inter_left _ hsub), fun n _ ↦ ?_⟩
      change (face n \ ((S \ {s k}) ∪ (Z \ {s k}))ᶜ).Finite
      rw [sdiff_compl, inter_comm]
      exact (hSZ_fin n).subset (inter_subset_inter_left _ hsub)
    · rw [isOpen_iff]
      have hsub : S ∪ (Z \ {vertex m}) ⊆ S ∪ Z := union_subset_union Subset.rfl sdiff_subset
      refine ⟨isWeakOpen_compl_of_finite_inter fun n ↦
        (hSZ_fin n).subset (inter_subset_inter_left _ hsub), fun n _ ↦ ?_⟩
      change (face n \ (S ∪ (Z \ {vertex m}))ᶜ).Finite
      rw [sdiff_compl, inter_comm]
      exact (hSZ_fin n).subset (inter_subset_inter_left _ hsub)
  have hU_cov : A ⊆ ⋃ idx, U idx := by
    intro z _
    rcases Classical.em (ofX z ∈ S) with hzS | hzS
    · obtain ⟨k, hk⟩ := hzS
      refine mem_iUnion.2 ⟨Sum.inr (Sum.inl k), ?_⟩
      change ofX z ∉ (S \ {s k}) ∪ (Z \ {s k})
      rintro (⟨_, hne⟩ | ⟨_, hne⟩) <;> exact hne hk.symm
    · rcases Classical.em (ofX z ∈ Z) with hzZ | hzZ
      · obtain ⟨m, hm⟩ := hzZ
        refine mem_iUnion.2 ⟨Sum.inr (Sum.inr m), ?_⟩
        change ofX z ∉ S ∪ (Z \ {vertex m})
        rintro (h1 | ⟨_, hne⟩)
        · exact hzS h1
        · exact hne hm.symm
      · refine mem_iUnion.2 ⟨Sum.inl (), ?_⟩
        change ofX z ∉ S ∪ Z
        rintro (h1 | h2)
        · exact hzS h1
        · exact hzZ h2
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover U hU_open hU_cov
  let ks : Finset ℕ := t.biUnion fun idx ↦ match idx with
    | Sum.inr (Sum.inl k) => {k}
    | _ => ∅
  let k : ℕ := ks.sup id + 1
  have hk_not : (Sum.inr (Sum.inl k) : Unit ⊕ ℕ ⊕ ℕ) ∉ t := by
    intro hmem
    have h1 : k ∈ ks :=
      Finset.mem_biUnion.2 ⟨Sum.inr (Sum.inl k), hmem, Finset.mem_singleton_self k⟩
    have h2 : k ≤ ks.sup id := Finset.le_sup (f := id) h1
    omega
  obtain ⟨idx, hidxt, hmem⟩ := mem_iUnion₂.1 (ht (hsA k))
  rcases idx with ⟨⟩ | j | m
  · change s k ∉ S ∪ Z at hmem
    exact hmem (Or.inl (mem_range_self k))
  · change s k ∉ (S \ {s j}) ∪ (Z \ {s j}) at hmem
    have hjk : k ≠ j := fun h ↦ hk_not (h ▸ hidxt)
    exact hmem (Or.inl ⟨mem_range_self k, hs_inj.ne hjk⟩)
  · change s k ∉ S ∪ (Z \ {vertex m}) at hmem
    exact hmem (Or.inl (mem_range_self k))

/-- The space is not compact. -/
theorem not_compactSpace : ¬ CompactSpace InfiniteSimplexWeak := by
  intro hcomp
  let Z : Set SimplexPt := range vertex
  let U : ℕ → Set InfiniteSimplexWeak := fun n ↦
    ofX ⁻¹' ({x : SimplexPt | (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), x.val i} \
      (Z \ {vertex n}))
  have hU_open : ∀ n, IsOpen (U n) := by
    intro n
    rw [isOpen_iff]
    constructor
    · intro m
      have hsum_open : IsOpen (embed m ⁻¹'
          {x : SimplexPt | (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), x.val i}) := by
        have hcoord : ∀ i : ℕ, Continuous (fun v : StdSimplex m ↦ (embed m v).val i) := fun i ↦ by
          by_cases hi : i < m + 1
          · simp only [embed_apply, hi, ↓reduceDIte]
            exact (continuous_apply (⟨i, hi⟩ : Fin (m + 1))).comp continuous_subtypeVal
          · simp only [embed_apply, hi, ↓reduceDIte]
            exact continuous_const
        have hcont : Continuous (fun v : StdSimplex m ↦
            ∑ i ∈ Finset.range (n + 1), (embed m v).val i) := by
          have := hcoord; fun_prop
        exact isOpen_lt continuous_const hcont
      have hZ_open : IsOpen (embed m ⁻¹' (Z \ {vertex n})ᶜ) :=
        isWeakOpen_compl_of_finite_inter
          (fun r ↦ (range_vertex_inter_face_finite r).subset
            (inter_subset_inter_left _ sdiff_subset)) m
      change IsOpen (embed m ⁻¹'
        ({x : SimplexPt | (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), x.val i} ∩
          (Z \ {vertex n})ᶜ))
      rw [preimage_inter]
      exact hsum_open.inter hZ_open
    · intro m hm
      have hmn : m + 1 = n := by
        by_contra hne
        exact hm.2 ⟨mem_range_self (m + 1), vertex_injective.ne hne⟩
      subst hmn
      refine (range_vertex_inter_face_finite m).subset ?_
      rintro x ⟨hxf, hxnot⟩
      have hsum1 : ∑ i ∈ Finset.range (m + 1 + 1), x.val i = 1 := by
        have hsub : x.val.support ⊆ Finset.range (m + 1 + 1) := by
          intro k hk
          rw [Finset.mem_range]
          by_contra h
          exact Finsupp.mem_support_iff.1 hk (hxf k (by omega))
        rw [← Finsupp.sum_of_support_subset x.val hsub (fun _ r ↦ r) (fun _ _ ↦ rfl), x.property.2]
      have hxZ : x ∈ Z \ {vertex (m + 1)} := by
        by_contra hnotZ
        exact hxnot ⟨show (1 / 2 : ℝ) < ∑ i ∈ Finset.range (m + 1 + 1), x.val i by linarith, hnotZ⟩
      exact ⟨hxZ.1, hxf⟩
  have hU_cov : (univ : Set InfiniteSimplexWeak) ⊆ ⋃ n, U n := by
    intro z _
    let n : ℕ := (ofX z).val.support.sup id
    refine mem_iUnion.2 ⟨n, ?_⟩
    have hsum1 : ∑ i ∈ Finset.range (n + 1), (ofX z).val i = 1 := by
      have hsub : (ofX z).val.support ⊆ Finset.range (n + 1) := fun k hk ↦
        Finset.mem_range.2 (Nat.lt_succ_of_le (Finset.le_sup (f := id) hk))
      rw [← Finsupp.sum_of_support_subset (ofX z).val hsub (fun _ r ↦ r) (fun _ _ ↦ rfl),
        (ofX z).property.2]
    refine ⟨show (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), (ofX z).val i by linarith, ?_⟩
    rintro ⟨⟨m, hm⟩, hne⟩
    have hmn : m = n := by
      dsimp [n]
      rw [← hm]
      have hsupp : (vertex m).val.support = {m} := by
        ext k
        simp [Finsupp.mem_support_iff, vertex_apply, eq_comm]
      simp [hsupp]
    exact hne (hmn ▸ hm.symm)
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hU_open hU_cov
  let M : ℕ := t.sup id + 1
  obtain ⟨n, hnt, hnM⟩ := mem_iUnion₂.1 (ht (mem_univ (toX (vertex M))))
  have hn_lt : n < M := Nat.lt_succ_of_le (Finset.le_sup (f := id) hnt)
  have hsum0 : ∑ i ∈ Finset.range (n + 1), (vertex M).val i = 0 :=
    Finset.sum_eq_zero fun i hi ↦ by
      rw [vertex_apply, ite_eq_right_iff.2 (by rw [Finset.mem_range] at hi; omega)]
  have hgt : (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), (vertex M).val i := hnM.1
  linarith

/-- The space is not locally Hausdorff: every neighbourhood of `vertex 2` contains all but finitely
many points of `face 1`, and no point of `face 1` can be separated from `vertex 2`. -/
theorem not_locallyHausdorffSpace : ¬ LocallyHausdorffSpace InfiniteSimplexWeak := by
  intro h
  obtain ⟨N, hNnhds, hNt2⟩ := h.out (toX (vertex 2))
  obtain ⟨U, hUN, hUopen, h2U⟩ := mem_nhds_iff.1 hNnhds
  have hfin : (face 1 \ toX ⁻¹' U).Finite := (isOpen_iff.1 hUopen).2 1 h2U
  -- Construct an infinite family in `face 1`: `t • e_0 + (1 - t) • e_1` for `t ∈ (0, 1)`.
  let seg : Ioo (0 : ℝ) 1 → StdSimplex 1 := fun t ↦
    ⟨fun i ↦ if i.val = 0 then t.val else 1 - t.val,
      fun i ↦ by
        dsimp only
        split_ifs
        · exact le_of_lt t.property.1
        · exact le_of_lt (sub_pos.2 t.property.2),
      by simp [Fin.sum_univ_two]⟩
  have hseg_inj : Function.Injective seg := fun a b hab ↦ by
    have := congrArg (fun v : StdSimplex 1 ↦ v.val 0) hab
    simpa [seg] using Subtype.ext this
  have hIoo_inf : (univ : Set (Ioo (0 : ℝ) 1)).Infinite :=
    Set.infinite_univ_iff.2 (Set.Ioo_infinite zero_lt_one).to_subtype
  have hne : ∃ t : Ioo (0 : ℝ) 1, embed 1 (seg t) ∈ toX ⁻¹' U := by
    by_contra hall
    push Not at hall
    have hsub : range (fun t ↦ embed 1 (seg t)) ⊆ face 1 \ toX ⁻¹' U := by
      rintro _ ⟨t, rfl⟩
      exact ⟨show embed 1 (seg t) ∈ face 1 from range_embed_eq_face 1 ▸ ⟨seg t, rfl⟩, hall t⟩
    exact hIoo_inf ((hfin.subset hsub).preimage
      ((embed_injective 1).comp hseg_inj).injOn |>.subset fun t _ ↦
        show embed 1 (seg t) ∈ range (fun s ↦ embed 1 (seg s)) from ⟨t, rfl⟩)
  obtain ⟨t, htU⟩ := hne
  let y : InfiniteSimplexWeak := toX (embed 1 (seg t))
  have hy_ne : (⟨toX (vertex 2), hUN h2U⟩ : N) ≠ ⟨y, hUN htU⟩ := by
    intro heq
    have hval := congrArg (fun z : N ↦ (ofX z.val).val 2) heq
    have h2 : (vertex 2).val 2 = 1 := by simp [vertex_apply]
    have h0 : (embed 1 (seg t)).val 2 = 0 := by simp [embed_apply]
    change (vertex 2).val 2 = (embed 1 (seg t)).val 2 at hval
    linarith
  obtain ⟨u, v, hu, hv, h2u, hyv, huv⟩ := t2_separation hy_ne
  rw [isOpen_induced_iff] at hu hv
  obtain ⟨V₁, hV₁, rfl⟩ := hu
  obtain ⟨V₂, hV₂, rfl⟩ := hv
  have h2VU : toX (vertex 2) ∈ V₁ ∩ U := ⟨h2u, h2U⟩
  have hyVU : y ∈ V₂ ∩ U := ⟨hyv, htU⟩
  have hfin1 : (face 1 \ toX ⁻¹' (V₁ ∩ U)).Finite := (isOpen_iff.1 (hV₁.inter hUopen)).2 1 h2VU
  -- `seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U)))` is a nonempty open subset of `Ioo 0 1`,
  -- hence infinite.
  have hseg_cont : Continuous seg := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    dsimp [seg]
    split_ifs
    · exact continuous_subtypeVal
    · exact continuous_const.sub continuous_subtypeVal
  have hopen_t : IsOpen (seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U)))) :=
    ((isOpen_iff.1 (hV₂.inter hUopen)).1 1).preimage hseg_cont
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hopen_t t hyVU
  let r' : ℝ := min (r / 2) (min (t.val / 2) ((1 - t.val) / 2))
  have hr' : 0 < r' :=
    lt_min (half_pos hr) (lt_min (half_pos t.property.1) (half_pos (sub_pos.2 t.property.2)))
  have hinf2 : (seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U)))).Infinite := by
    let g : Ioo (0 : ℝ) r' → Ioo (0 : ℝ) 1 := fun s ↦
      ⟨t.val + s.val, by linarith [t.property.1, s.property.1],
        by
          have h1 : r' ≤ (1 - t.val) / 2 := (min_le_right _ _).trans (min_le_right _ _)
          linarith [s.property.2]⟩
    have hg_inj : Function.Injective g := fun a b hab ↦
      Subtype.ext (by have := congrArg Subtype.val hab; dsimp [g] at this; linarith)
    have hgsub : range g ⊆ seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U))) := by
      rintro _ ⟨s, rfl⟩
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      dsimp [g]; rw [add_sub_cancel_left, abs_of_pos s.property.1]
      exact lt_of_lt_of_le s.property.2 ((min_le_left _ _).trans (le_of_lt (half_lt_self hr)))
    have hinf_r' : (univ : Set (Ioo (0 : ℝ) r')).Infinite :=
      Set.infinite_univ_iff.2 (Set.Ioo_infinite hr').to_subtype
    exact (hinf_r'.image hg_inj.injOn).mono (by simpa [image_univ] using hgsub)
  have hmeet : ∃ s ∈ seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U))),
      embed 1 (seg s) ∈ toX ⁻¹' (V₁ ∩ U) := by
    by_contra hmiss
    push Not at hmiss
    have hsub : (fun s ↦ embed 1 (seg s)) '' (seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U)))) ⊆
        face 1 \ toX ⁻¹' (V₁ ∩ U) := by
      rintro _ ⟨s, hs, rfl⟩
      exact ⟨range_embed_eq_face 1 ▸ mem_range_self _, hmiss s hs⟩
    exact hinf2 ((hfin1.subset hsub).preimage
      ((embed_injective 1).comp hseg_inj).injOn |>.subset fun s hs ↦ mem_image_of_mem _ hs)
  obtain ⟨s, hs2, hs1⟩ := hmeet
  exact Set.disjoint_left.1 huv (show (⟨toX (embed 1 (seg s)), hUN hs1.2⟩ : N) ∈ _ from hs1.1) hs2.1

/-- The space is not extremally disconnected: the open set `{x | x 0 > 1/4 ∧ x 1 > 1/4 ∧ x 2 > 1/4}`
has closure containing `vertex 3` but missing infinitely many points of `face 2`. -/
theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected InfiniteSimplexWeak := by
  intro hED
  let U : Set InfiniteSimplexWeak :=
    ofX ⁻¹' {x : SimplexPt | 1 / 4 < x.val 0 ∧ 1 / 4 < x.val 1 ∧ 1 / 4 < x.val 2}
  have hU_open : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨isWeakOpen_inter (isWeakOpen_coord (isOpen_Ioi (a := (1 / 4 : ℝ))))
      (isWeakOpen_inter (isWeakOpen_coord (isOpen_Ioi (a := (1 / 4 : ℝ))))
        (isWeakOpen_coord (isOpen_Ioi (a := (1 / 4 : ℝ))))), fun n hn ↦ ?_⟩
    have h0 : (1 / 4 : ℝ) < (vertex (n + 1)).val 0 := hn.1
    simp [vertex_apply] at h0
    norm_num at h0
  have hcl_open : IsOpen (closure U) := hED.open_closure U hU_open
  -- `vertex 3 ∈ closure U`: every open neighbourhood of `vertex 3` contains all but finitely many
  -- points of `face 2`, while `U ∩ face 2` is infinite.
  have h3_cl : toX (vertex 3) ∈ closure U := by
    rw [mem_closure_iff]
    intro V hV h3V
    have hfin : (face 2 \ toX ⁻¹' V).Finite := (isOpen_iff.1 hV).2 2 h3V
    let tri : Ioo (0 : ℝ) (1 / 12) → StdSimplex 2 := fun t ↦
      ⟨fun i ↦ if i.val = 0 then 1 / 3 + t.val else if i.val = 1 then 1 / 3 - t.val else 1 / 3,
        fun i ↦ by dsimp only; split_ifs <;> linarith [t.property.1, t.property.2],
        by simp [Fin.sum_univ_three]; ring⟩
    have htri_inj : Function.Injective tri := fun a b hab ↦ by
      have := congrArg (fun v : StdSimplex 2 ↦ v.val 0) hab
      dsimp [tri] at this
      exact Subtype.ext (by linarith)
    have hinf : (univ : Set (Ioo (0 : ℝ) (1 / 12))).Infinite :=
      Set.infinite_univ_iff.2 (Set.Ioo_infinite (by norm_num)).to_subtype
    have hex : ∃ t : Ioo (0 : ℝ) (1 / 12), embed 2 (tri t) ∈ toX ⁻¹' V := by
      by_contra hmiss
      push Not at hmiss
      have hsub : range (fun t ↦ embed 2 (tri t)) ⊆ face 2 \ toX ⁻¹' V := by
        rintro _ ⟨t, rfl⟩
        exact ⟨range_embed_eq_face 2 ▸ mem_range_self _, hmiss t⟩
      exact hinf ((hfin.subset hsub).preimage
        ((embed_injective 2).comp htri_inj).injOn |>.subset fun t _ ↦
          show embed 2 (tri t) ∈ range (fun s ↦ embed 2 (tri s)) from ⟨t, rfl⟩)
    obtain ⟨t, htV⟩ := hex
    refine ⟨toX (embed 2 (tri t)), htV, ?_⟩
    change 1 / 4 < (embed 2 (tri t)).val 0 ∧ 1 / 4 < (embed 2 (tri t)).val 1 ∧
      1 / 4 < (embed 2 (tri t)).val 2
    refine ⟨by simp [embed_apply, tri]; linarith [t.property.1],
      by simp [embed_apply, tri]; linarith [t.property.2],
      by simp [embed_apply, tri]; norm_num⟩
  -- Since `closure U` is open and contains `vertex 3`, `face 2 \ closure U` is finite.
  have hfin_cl : (face 2 \ toX ⁻¹' closure U).Finite := (isOpen_iff.1 hcl_open).2 2 h3_cl
  -- Yet `W = {x | x 2 < 1 / 4} \ Z` is open, disjoint from `U`, hence disjoint from `closure U`.
  let W : Set InfiniteSimplexWeak :=
    ofX ⁻¹' ({x : SimplexPt | x.val 2 < 1 / 4} \ range vertex)
  have hW_open : IsOpen W := by
    rw [isOpen_iff]
    refine ⟨isWeakOpen_inter (isWeakOpen_coord (isOpen_Iio (a := (1 / 4 : ℝ))))
      (isWeakOpen_compl_of_finite_inter range_vertex_inter_face_finite), fun n hn ↦ ?_⟩
    exact (hn.2 (mem_range_self _)).elim
  have hWU_disj : Disjoint W U := by
    rw [Set.disjoint_left]
    intro z hzW hzU
    have h1 : (ofX z).val 2 < 1 / 4 := hzW.1
    have h2 : 1 / 4 < (ofX z).val 2 := hzU.2.2
    linarith
  have hWcl_disj : Disjoint W (closure U) := hWU_disj.closure_right hW_open
  -- The open edge `{t • e_0 + (1 - t) • e_1 : t ∈ (0, 1)}` lies in `face 2 ∩ W`, hence in
  -- `face 2 \ closure U`, contradicting finiteness.
  let edge : Ioo (0 : ℝ) 1 → StdSimplex 2 := fun t ↦
    ⟨fun i ↦ if i.val = 0 then t.val else if i.val = 1 then 1 - t.val else 0,
      fun i ↦ by
        dsimp only
        split_ifs
        · exact le_of_lt t.property.1
        · exact le_of_lt (sub_pos.2 t.property.2)
        · exact le_rfl,
      by simp [Fin.sum_univ_three]⟩
  have hedge_inj : Function.Injective edge := fun a b hab ↦ by
    have := congrArg (fun v : StdSimplex 2 ↦ v.val 0) hab
    dsimp [edge] at this
    exact Subtype.ext this
  have hinf : (univ : Set (Ioo (0 : ℝ) 1)).Infinite :=
    Set.infinite_univ_iff.2 (Set.Ioo_infinite zero_lt_one).to_subtype
  have hsub : range (fun t ↦ embed 2 (edge t)) ⊆ face 2 \ toX ⁻¹' closure U := by
    rintro _ ⟨t, rfl⟩
    refine ⟨show embed 2 (edge t) ∈ face 2 from range_embed_eq_face 2 ▸ ⟨edge t, rfl⟩,
      fun hmem ↦ ?_⟩
    refine Set.disjoint_left.1 hWcl_disj ?_ hmem
    refine ⟨by change (embed 2 (edge t)).val 2 < 1 / 4; simp [embed_apply, edge], ?_⟩
    rintro ⟨m, hm⟩
    have h0 := congrArg (fun x : SimplexPt ↦ x.val 0) hm
    have hv : (embed 2 (edge t)).val 0 = t.val := by simp [embed_apply, edge]
    rw [hv, vertex_apply] at h0
    split_ifs at h0
    · linarith [t.property.2]
    · linarith [t.property.1]
  exact hinf ((hfin_cl.subset hsub).preimage
    ((embed_injective 2).comp hedge_inj).injOn |>.subset fun t _ ↦
      show embed 2 (edge t) ∈ range (fun s ↦ embed 2 (edge s)) from ⟨t, rfl⟩)

/-- The space is separable: points with rational coordinates are countable and dense. -/
instance separableSpace : TopologicalSpace.SeparableSpace InfiniteSimplexWeak := by
  classical
  let D : Set InfiniteSimplexWeak :=
    {z | ∀ i : ℕ, ∃ q : ℚ, (ofX z).val i = q}
  have hD_count : D.Countable := by
    let φ : D → (ℕ →₀ ℚ) := fun z ↦
      Finsupp.onFinset (ofX z.val).val.support
        (fun i ↦ (z.property i).choose)
        (fun i hi ↦ by
          by_contra hnot
          have h0 : (ofX z.val).val i = 0 := Finsupp.notMem_support_iff.1 hnot
          have hq : ((z.property i).choose : ℝ) = 0 := (z.property i).choose_spec.symm.trans h0
          exact hi (by exact_mod_cast hq))
    have hφ_inj : Function.Injective φ := by
      intro a b hab
      apply Subtype.ext
      apply ofX_injective
      apply Subtype.ext
      ext i
      have h1 := congrArg (fun f : ℕ →₀ ℚ ↦ (f i : ℝ)) hab
      simp only [φ, Finsupp.onFinset_apply] at h1
      rw [(a.property i).choose_spec, (b.property i).choose_spec, h1]
    exact Set.countable_coe_iff.1 (Function.Injective.countable hφ_inj)
  have hD_dense : Dense D := by
    rw [dense_iff_inter_open]
    intro U hU ⟨z, hzU⟩
    obtain ⟨n, hn⟩ := exists_mem_face (ofX z)
    rw [← range_embed_eq_face n] at hn
    obtain ⟨v, hv⟩ := hn
    have hvU : v ∈ embed n ⁻¹' (toX ⁻¹' U) := by simpa [hv] using hzU
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 ((isOpen_iff.1 hU).1 n) v hvU
    -- Shrink `v` toward the barycentre by `α = min (1 / 2) (ε / 4)` so every coordinate is `> 0`,
    -- then approximate the first `n` coordinates by rationals.
    let α : ℝ := min (1 / 2) (ε / 4)
    have hα_pos : 0 < α := lt_min (by norm_num) (by positivity)
    have hα_le_half : α ≤ 1 / 2 := min_le_left _ _
    have hα_le_eps : α ≤ ε / 4 := min_le_right _ _
    let w : Fin (n + 1) → ℝ := fun i ↦ (1 - α) * v.val i + α / (n + 1 : ℝ)
    have hw_pos : ∀ i, 0 < w i := fun i ↦ by
      dsimp [w]
      have h1 : 0 ≤ (1 - α) * v.val i := mul_nonneg (by linarith) (v.property.1 i)
      have h2 : 0 < α / (n + 1 : ℝ) := by positivity
      linarith
    have hw_sum : ∑ i : Fin (n + 1), w i = 1 := by
      simp only [w, Finset.sum_add_distrib, ← Finset.mul_sum, v.property.2, mul_one,
        Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      push_cast
      field_simp
      ring
    have hw_dist : ∀ i, |w i - v.val i| ≤ ε / 4 := fun i ↦ by
      have hv_le1 : v.val i ≤ 1 := by
        have := Finset.single_le_sum (fun j _ ↦ v.property.1 j) (Finset.mem_univ i)
        linarith [v.property.2]
      have hdiff : w i - v.val i = α * (1 / (n + 1 : ℝ) - v.val i) := by dsimp [w]; ring
      rw [hdiff, abs_mul, abs_of_pos hα_pos]
      have hbound : |1 / (n + 1 : ℝ) - v.val i| ≤ 1 := by
        rw [abs_le]
        have h1 : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
        have h2 : 1 / (n + 1 : ℝ) ≤ 1 := div_le_one_of_le₀ (by norm_cast; omega) (by positivity)
        constructor <;> linarith [v.property.1 i]
      nlinarith
    let δ : ℝ := min (ε / (4 * (n + 1 : ℝ))) (w (Fin.last n) / (2 * (n + 1 : ℝ)))
    have hδ_pos : 0 < δ := lt_min (by positivity) (div_pos (hw_pos _) (by positivity))
    -- Approximate each `w i` (`i ≠ last n`) by a rational `q i ∈ (0, w i)` within `δ`?
    -- Better: `q i ∈ (max 0 (w i - δ), w i)`.
    have hq_ex : ∀ i : Fin (n + 1), ∃ q : ℚ,
        0 < (q : ℝ) ∧ |(q : ℝ) - w i| < δ := fun i ↦ by
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show max 0 (w i - δ) < w i from
        max_lt (hw_pos i) (by linarith))
      refine ⟨q, lt_of_le_of_lt (le_max_left _ _) hq1, ?_⟩
      rw [abs_lt]
      exact ⟨by linarith [le_max_right (0 : ℝ) (w i - δ)], by linarith⟩
    choose q hq_pos hq_dist using hq_ex
    let qLast : ℚ := 1 - ∑ i : Fin n, q i.castSucc
    let qVec : Fin (n + 1) → ℚ := fun i ↦
      if h : i.val < n then q ⟨i.val, Nat.lt_succ_of_lt h⟩ else qLast
    have hqVec_sum : ∑ i : Fin (n + 1), (qVec i : ℝ) = 1 := by
      rw [Fin.sum_univ_castSucc]
      have hcast : ∀ i : Fin n, qVec i.castSucc = q i.castSucc := fun i ↦ by
        simp [qVec, i.isLt]
      have hlast : qVec (Fin.last n) = qLast := by simp [qVec]
      simp only [hcast, hlast, qLast, Rat.cast_sub, Rat.cast_one, Rat.cast_sum]
      ring
    have hqLast_dist : |(qLast : ℝ) - w (Fin.last n)| ≤ (n : ℝ) * δ := by
      have hwLast : w (Fin.last n) = 1 - ∑ i : Fin n, w i.castSucc := by
        rw [Fin.sum_univ_castSucc] at hw_sum; linarith
      rw [hwLast]
      have hsub : (qLast : ℝ) - (1 - ∑ i : Fin n, w i.castSucc) =
          ∑ i : Fin n, (w i.castSucc - (q i.castSucc : ℝ)) := by
        simp [qLast, Finset.sum_sub_distrib]
      rw [hsub]
      calc |∑ i : Fin n, (w i.castSucc - (q i.castSucc : ℝ))|
          ≤ ∑ i : Fin n, |w i.castSucc - (q i.castSucc : ℝ)| := Finset.abs_sum_le_sum_abs _ _
        _ ≤ ∑ _i : Fin n, δ := Finset.sum_le_sum fun i _ ↦ by
            rw [abs_sub_comm]; exact le_of_lt (hq_dist i.castSucc)
        _ = (n : ℝ) * δ := by simp
    have hqLast_pos : 0 ≤ (qLast : ℝ) := by
      have h1 : δ ≤ w (Fin.last n) / (2 * (n + 1 : ℝ)) := min_le_right _ _
      have h2 : (n : ℝ) * δ ≤ w (Fin.last n) / 2 := by
        have h3 : (n : ℝ) ≤ n + 1 := by linarith
        have h4 : (n : ℝ) * (w (Fin.last n) / (2 * (n + 1 : ℝ))) ≤ w (Fin.last n) / 2 := by
          rw [mul_div_assoc', div_le_div_iff₀ (by positivity) two_pos]
          nlinarith [hw_pos (Fin.last n)]
        exact (mul_le_mul_of_nonneg_left h1 (Nat.cast_nonneg n)).trans h4
      have := (abs_le.1 hqLast_dist).1
      linarith [hw_pos (Fin.last n)]
    let u : StdSimplex n := ⟨fun i ↦ (qVec i : ℝ), fun i ↦ by
      dsimp [qVec]
      split_ifs
      · exact le_of_lt (hq_pos _)
      · exact hqLast_pos,
      hqVec_sum⟩
    have hu_ball : u ∈ Metric.ball v ε := by
      rw [Metric.mem_ball, Subtype.dist_eq, dist_pi_lt_iff hε]
      intro i
      rw [Real.dist_eq]
      have h1 : |u.val i - w i| ≤ (n + 1 : ℝ) * δ := by
        dsimp only [u, qVec]
        split_ifs with hi
        · have hle : δ ≤ (n + 1 : ℝ) * δ :=
            le_mul_of_one_le_left (le_of_lt hδ_pos) (by norm_cast; omega)
          have heq : (⟨i.val, Nat.lt_succ_of_lt hi⟩ : Fin (n + 1)) = i := Fin.ext rfl
          rw [heq]
          exact (le_of_lt (hq_dist i)).trans hle
        · have hlast : i = Fin.last n := Fin.ext (by have := i.isLt; simp [Fin.val_last]; omega)
          rw [hlast]
          exact hqLast_dist.trans (mul_le_mul_of_nonneg_right (by linarith) (le_of_lt hδ_pos))
      have h2 : (n + 1 : ℝ) * δ ≤ ε / 4 := by
        have h3 : δ ≤ ε / (4 * (n + 1 : ℝ)) := min_le_left _ _
        calc (n + 1 : ℝ) * δ ≤ (n + 1 : ℝ) * (ε / (4 * (n + 1 : ℝ))) :=
              mul_le_mul_of_nonneg_left h3 (by positivity)
          _ = ε / 4 := by field_simp
      have htri : |u.val i - v.val i| ≤ |u.val i - w i| + |w i - v.val i| :=
        abs_sub_le (u.val i) (w i) (v.val i)
      linarith [hw_dist i]
    refine ⟨toX (embed n u), hball hu_ball, fun i ↦ ?_⟩
    change ∃ r : ℚ, (embed n u).val i = r
    rw [embed_apply]
    split_ifs with hi
    · exact ⟨qVec ⟨i, hi⟩, rfl⟩
    · exact ⟨0, by simp⟩
  exact ⟨⟨D, hD_count, hD_dense⟩⟩

/-- The second player wins the Rothberger game with full history (dovetailing over the finite
exceptional sets `face k \ U_{2k}`). -/
theorem wins_history : CoverGames.Wins .point .one .history InfiniteSimplexWeak := by
  classical
  -- Helper: given a cover `C` and a point `x`, pick a member of `C` containing `x` if one exists.
  let pick (C : Set (Set InfiniteSimplexWeak)) (x : InfiniteSimplexWeak) :
      Set InfiniteSimplexWeak :=
    if h : ∃ u ∈ C, x ∈ u then h.choose else ∅
  have hpick_mem : ∀ {C : Set (Set InfiniteSimplexWeak)}, CoverGames.Legal .point C →
      ∀ x : InfiniteSimplexWeak, pick C x ∈ C ∧ x ∈ pick C x := by
    intro C hC x
    obtain ⟨_, _, _, hcov⟩ := hC
    obtain ⟨u, huC, hxu⟩ := hcov {x} ⟨x, rfl⟩
    have hex : ∃ u ∈ C, x ∈ u := ⟨u, huC, hxu (mem_singleton x)⟩
    simpa [pick, hex] using hex.choose_spec
  let enum (S : Set SimplexPt) (j : ℕ) : SimplexPt :=
    if h : S.Finite ∧ S.Nonempty then
      (h.1.toFinset.equivFin.symm ⟨j % h.1.toFinset.card,
        Nat.mod_lt _ (Finset.card_pos.2 (h.1.toFinset_nonempty.2 h.2))⟩).val
    else vertex 0
  have henum_surj : ∀ {S : Set SimplexPt}, S.Finite → ∀ x ∈ S, ∃ j : ℕ, enum S j = x := by
    intro S hS x hx
    have hne : S.Nonempty := ⟨x, hx⟩
    have hboth : S.Finite ∧ S.Nonempty := ⟨hS, hne⟩
    let i : Fin hS.toFinset.card := hS.toFinset.equivFin ⟨x, hS.mem_toFinset.2 hx⟩
    refine ⟨i.val, ?_⟩
    dsimp [enum]
    split_ifs
    have hmod : i.val % hS.toFinset.card = i.val := Nat.mod_eq_of_lt i.isLt
    have hfin : (⟨i.val % hS.toFinset.card,
        Nat.mod_lt _ (Finset.card_pos.2 (hS.toFinset_nonempty.2 hne))⟩ :
        Fin hS.toFinset.card) = i := Fin.ext hmod
    rw [hfin]
    simp [i]
  let F : (ℕ → Set (Set InfiniteSimplexWeak)) → ℕ → Set (Set InfiniteSimplexWeak) := fun U n ↦
    if n % 2 = 0 then
      {pick (U n) (toX (vertex (n / 2 + 1)))}
    else
      let m := n / 2
      let k := (Nat.unpair m).1
      let j := (Nat.unpair m).2
      let W := pick (U (2 * k)) (toX (vertex (k + 1)))
      {pick (U n) (toX (enum (face k \ toX ⁻¹' W) j))}
  refine ⟨⟨F, ?_, ?_⟩⟩
  · intro U V n hUV
    dsimp only [F]
    split_ifs with hpar
    · rw [hUV n (show CoverGames.Memory.sees .history n n from le_rfl)]
    · have hk_le : 2 * (Nat.unpair (n / 2)).1 ≤ n := by
        have h1 : (Nat.unpair (n / 2)).1 ≤ n / 2 := Nat.unpair_left_le (n / 2)
        omega
      rw [hUV (2 * (Nat.unpair (n / 2)).1)
        (show CoverGames.Memory.sees .history n (2 * (Nat.unpair (n / 2)).1) from hk_le),
        hUV n (show CoverGames.Memory.sees .history n n from le_rfl)]
  · intro U hU
    refine ⟨fun n ↦ ?_, ?_⟩
    · dsimp only [F]
      split_ifs with hpar
      · exact ⟨singleton_subset_iff.2 (hpick_mem (hU n) _).1,
          show CoverGames.Size.allows .one _ from ⟨_, rfl⟩⟩
      · exact ⟨singleton_subset_iff.2 (hpick_mem (hU n) _).1,
          show CoverGames.Size.allows .one _ from ⟨_, rfl⟩⟩
    · intro s hs
      obtain ⟨z, rfl⟩ := hs
      obtain ⟨k, hkf⟩ := exists_mem_face (ofX z)
      let W := pick (U (2 * k)) (toX (vertex (k + 1)))
      have hW_mem : W ∈ U (2 * k) ∧ toX (vertex (k + 1)) ∈ W :=
        hpick_mem (hU (2 * k)) _
      by_cases hzW : z ∈ W
      · refine ⟨W, mem_iUnion.2 ⟨2 * k, ?_⟩, singleton_subset_iff.2 hzW⟩
        dsimp only [F]
        have hpar : (2 * k) % 2 = 0 := by omega
        rw [ite_eq_left_iff.2 fun h ↦ (h hpar).elim, show (2 * k) / 2 = k by omega]
        exact mem_singleton W
      · have hW_open : IsOpen W := (hU (2 * k)).2.1 W hW_mem.1
        have hfin : (face k \ toX ⁻¹' W).Finite := (isOpen_iff.1 hW_open).2 k hW_mem.2
        obtain ⟨j, hj⟩ := henum_surj hfin (ofX z) ⟨hkf, hzW⟩
        let m : ℕ := Nat.pair k j
        let n : ℕ := 2 * m + 1
        have hodd : ¬ (n % 2 = 0) := by dsimp [n]; omega
        have hdiv : n / 2 = m := by dsimp [n]; omega
        have hunpair : Nat.unpair m = (k, j) := Nat.unpair_pair k j
        let W' := pick (U n) z
        refine ⟨W', mem_iUnion.2 ⟨n, ?_⟩, singleton_subset_iff.2 (hpick_mem (hU n) z).2⟩
        dsimp only [F]
        rw [ite_eq_right_iff.2 fun h ↦ (hodd h).elim]
        simp only [hdiv, hunpair]
        change W' ∈ {pick (U n) (toX (enum (face k \ toX ⁻¹' W) j))}
        rw [hj]
        exact mem_singleton W'

/-- The image in `Δ^∞` of a compact subset of a finite face `Δ^M` has weakly open complement. -/
private theorem isWeakOpen_compl_image_compact {M : ℕ} {C : Set (StdSimplex M)} (hC : IsCompact C) :
    IsWeakOpen (embed M '' C)ᶜ := by
  intro m
  rw [preimage_compl, ← isClosed_compl_iff, compl_compl]
  by_cases hm : m ≤ M
  · have heq : embed m ⁻¹' (embed M '' C) = stdInc hm ⁻¹' C := by
      ext v
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨w, hw, hwe⟩
        rw [← embed_stdInc hm v] at hwe
        exact (embed_injective M hwe) ▸ hw
      · intro hv
        exact ⟨stdInc hm v, hv, embed_stdInc hm v⟩
    rw [heq]
    exact hC.isClosed.preimage (continuous_stdInc hm)
  · have hle : M ≤ m := le_of_lt (not_le.1 hm)
    have hcomp : IsCompact (stdInc hle '' C) := hC.image (continuous_stdInc hle)
    have heq : embed m ⁻¹' (embed M '' C) = stdInc hle '' C := by
      ext v
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨w, hw, hwe⟩
        rw [← embed_stdInc hle w] at hwe
        exact ⟨w, hw, embed_injective m hwe⟩
      · rintro ⟨w, hw, rfl⟩
        exact ⟨w, hw, (embed_stdInc hle w).symm⟩
    rw [heq]
    exact hcomp.isClosed

/-- The space is connected by embedded arcs: any two distinct points `x, y ∈ face N` are joined by
the two-segment path through `vertex (N + 1)`. -/
instance embeddedArcConnected : EmbeddedArcs.Connected InfiniteSimplexWeak := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨nx, hnx⟩ := exists_mem_face (ofX x)
  obtain ⟨ny, hny⟩ := exists_mem_face (ofX y)
  let N : ℕ := max nx ny
  have hxN : ofX x ∈ face N := face_mono (le_max_left nx ny) hnx
  have hyN : ofX y ∈ face N := face_mono (le_max_right nx ny) hny
  rw [← range_embed_eq_face N] at hxN hyN
  obtain ⟨vx, hvx⟩ := hxN
  obtain ⟨vy, hvy⟩ := hyN
  -- Lift `vx, vy` to `StdSimplex (N + 1)` and define the apex `vz = stdVertex (N + 1)`.
  let vx' : StdSimplex (N + 1) := stdInc (Nat.le_succ N) vx
  let vy' : StdSimplex (N + 1) := stdInc (Nat.le_succ N) vy
  let vz' : StdSimplex (N + 1) :=
    ⟨fun i ↦ if i = Fin.last (N + 1) then 1 else 0,
      fun i ↦ by dsimp only; split_ifs <;> norm_num,
      by simp⟩
  have hvx'_embed : embed (N + 1) vx' = ofX x := by rw [embed_stdInc, hvx]
  have hvy'_embed : embed (N + 1) vy' = ofX y := by rw [embed_stdInc, hvy]
  have hvz'_embed : embed (N + 1) vz' = vertex (N + 1) := by
    apply Subtype.ext
    ext k
    rw [embed_apply, vertex_apply]
    by_cases h1 : k < N + 1 + 1
    · simp only [h1, ↓reduceDIte]
      by_cases h2 : N + 1 = k
      · simp [vz', Fin.ext_iff, h2]
      · simp [vz', Fin.ext_iff, h2, Ne.symm h2]
    · simp only [h1, ↓reduceDIte]
      rw [ite_eq_right_iff.2 (by omega)]
  -- Two-segment continuous map `γ₀ : unitInterval → StdSimplex (N + 1)`.
  let γ₀Fun : unitInterval → Fin (N + 1 + 1) → ℝ := fun t i ↦
    if (t : ℝ) ≤ 1 / 2 then
      (1 - 2 * (t : ℝ)) * vx'.val i + (2 * (t : ℝ)) * vz'.val i
    else
      (2 * (t : ℝ) - 1) * vy'.val i + (2 - 2 * (t : ℝ)) * vz'.val i
  have hγ₀_nonneg : ∀ t i, 0 ≤ γ₀Fun t i := fun t i ↦ by
    dsimp [γ₀Fun]
    split_ifs with h
    · exact add_nonneg (mul_nonneg (by linarith) (vx'.property.1 i))
        (mul_nonneg (by linarith [t.property.1]) (vz'.property.1 i))
    · exact add_nonneg (mul_nonneg (by linarith) (vy'.property.1 i))
        (mul_nonneg (by linarith [t.property.2]) (vz'.property.1 i))
  have hγ₀_sum : ∀ t, ∑ i, γ₀Fun t i = 1 := fun t ↦ by
    dsimp [γ₀Fun]
    split_ifs with h
    · simp only [Finset.sum_add_distrib, ← Finset.mul_sum, vx'.property.2, vz'.property.2]
      ring
    · simp only [Finset.sum_add_distrib, ← Finset.mul_sum, vy'.property.2, vz'.property.2]
      ring
  let γ₀ : unitInterval → StdSimplex (N + 1) := fun t ↦ ⟨γ₀Fun t, hγ₀_nonneg t, hγ₀_sum t⟩
  have hγ₀_cont : Continuous γ₀ := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    have hcont1 : Continuous (fun t : unitInterval ↦
        (1 - 2 * (t : ℝ)) * vx'.val i + (2 * (t : ℝ)) * vz'.val i) := by fun_prop
    have hcont2 : Continuous (fun t : unitInterval ↦
        (2 * (t : ℝ) - 1) * vy'.val i + (2 - 2 * (t : ℝ)) * vz'.val i) := by fun_prop
    refine Continuous.if_le hcont1 hcont2 continuous_subtypeVal continuous_const ?_
    intro t ht
    change (t : ℝ) = 1 / 2 at ht
    rw [ht]
    ring
  have hγ₀_last : ∀ t : unitInterval, (γ₀ t).val (Fin.last (N + 1)) =
      if (t : ℝ) ≤ 1 / 2 then 2 * (t : ℝ) else 2 - 2 * (t : ℝ) := fun t ↦ by
    by_cases h : (t : ℝ) ≤ 1 / 2 <;> simp [γ₀, γ₀Fun, vx', vy', vz', stdInc]
  have hγ₀_inj : Function.Injective γ₀ := by
    intro t₁ t₂ h
    have hlast := congrArg (fun v : StdSimplex (N + 1) ↦ v.val (Fin.last (N + 1))) h
    rw [hγ₀_last t₁, hγ₀_last t₂] at hlast
    by_cases h1 : (t₁ : ℝ) ≤ 1 / 2 <;> by_cases h2 : (t₂ : ℝ) ≤ 1 / 2
    · simp only [h1, h2, ↓reduceIte] at hlast
      exact Subtype.ext (by linarith)
    · simp only [h1, h2, ↓reduceIte] at hlast
      have hsym : 2 * (t₁ : ℝ) = 2 - 2 * (t₂ : ℝ) := hlast
      have hpos : 0 < 1 - 2 * (t₁ : ℝ) := by linarith
      have hxy_val : vx' = vy' := by
        apply Subtype.ext
        funext i
        have hi := congrArg (fun v : StdSimplex (N + 1) ↦ v.val i) h
        dsimp [γ₀, γ₀Fun] at hi
        simp only [h1, h2, ↓reduceIte] at hi
        have hcoeff : 1 - 2 * (t₁ : ℝ) = 2 * (t₂ : ℝ) - 1 := by linarith
        rw [← hsym, ← hcoeff] at hi
        nlinarith
      exact (hxy (ofX_injective (by rw [← hvx'_embed, ← hvy'_embed, hxy_val]))).elim
    · simp only [h1, h2, ↓reduceIte] at hlast
      have hsym : 2 - 2 * (t₁ : ℝ) = 2 * (t₂ : ℝ) := hlast
      have hpos : 0 < 1 - 2 * (t₂ : ℝ) := by linarith
      have hxy_val : vx' = vy' := by
        apply Subtype.ext
        funext i
        have hi := congrArg (fun v : StdSimplex (N + 1) ↦ v.val i) h
        dsimp [γ₀, γ₀Fun] at hi
        simp only [h1, h2, ↓reduceIte] at hi
        have hcoeff : 2 * (t₁ : ℝ) - 1 = 1 - 2 * (t₂ : ℝ) := by linarith
        rw [hsym, hcoeff] at hi
        nlinarith
      exact (hxy (ofX_injective (by rw [← hvx'_embed, ← hvy'_embed, hxy_val]))).elim
    · simp only [h1, h2, ↓reduceIte] at hlast
      exact Subtype.ext (by linarith)
  have hγ₀_0 : γ₀ 0 = vx' := by
    apply Subtype.ext; funext i
    dsimp [γ₀, γ₀Fun]
    rw [ite_eq_left_iff.2 (by norm_num)]
    simp
  have hγ₀_1 : γ₀ 1 = vy' := by
    apply Subtype.ext; funext i
    dsimp [γ₀, γ₀Fun]
    rw [ite_eq_right_iff.2 (by norm_num)]
    simp; ring
  have hγ0 : toX (embed (N + 1) (γ₀ 0)) = x := by
    rw [hγ₀_0, hvx'_embed]
  have hγ1 : toX (embed (N + 1) (γ₀ 1)) = y := by
    rw [hγ₀_1, hvy'_embed]
  let γ : Path x y := ⟨⟨fun t ↦ toX (embed (N + 1) (γ₀ t)),
    (continuous_embed (N + 1)).comp hγ₀_cont⟩, hγ0, hγ1⟩
  have hγ_inj : Function.Injective γ :=
    (toX_injective.comp (embed_injective (N + 1))).comp hγ₀_inj
  -- Prove `IsEmbedding γ` by showing every open `u ⊆ unitInterval` is `γ ⁻¹' U` for some open `U`.
  refine ⟨γ, Topology.IsEmbedding.mk ?_ hγ_inj⟩
  rw [Topology.isInducing_iff]
  refine le_antisymm (continuous_iff_le_induced.1 γ.continuous) ?_
  intro u hu
  rw [isOpen_induced_iff]
  -- For each `t ∈ u`, construct an open `U_t` in `InfiniteSimplexWeak` with `γ t ∈ U_t` and
  -- `γ ⁻¹' U_t ⊆ u`.
  have hloc : ∀ t ∈ u, ∃ U : Set InfiniteSimplexWeak, IsOpen U ∧ γ t ∈ U ∧ γ ⁻¹' U ⊆ u := by
    intro t ht
    let K : Set SimplexPt := embed (N + 1) '' (γ₀ '' uᶜ)
    let Z : Set SimplexPt := range vertex
    let U : Set InfiniteSimplexWeak := ofX ⁻¹' (K ∪ (Z \ {ofX (γ t)}))ᶜ
    have hK_weak : IsWeakOpen Kᶜ :=
      isWeakOpen_compl_image_compact ((hu.isClosed_compl.isCompact).image hγ₀_cont)
    have hU_open : IsOpen U := by
      rw [isOpen_iff]
      refine ⟨by
        change IsWeakOpen (K ∪ (Z \ {ofX (γ t)}))ᶜ
        rw [compl_union]
        exact isWeakOpen_inter hK_weak (isWeakOpen_compl_of_finite_inter fun r ↦
          (range_vertex_inter_face_finite r).subset (inter_subset_inter_left _ sdiff_subset)),
        fun m hm ↦ ?_⟩
      -- If `vertex (m + 1) ∈ U`, then `vertex (m + 1) = ofX (γ t)`.
      have hvm : vertex (m + 1) = ofX (γ t) := by
        by_contra hne
        exact hm (Or.inr ⟨mem_range_self (m + 1), hne⟩)
      -- Therefore `face m \ U ⊆ (face m ∩ range (embed (N+1) ∘ γ₀)) ∪ (face m ∩ Z)`.
      have hsub : face m \ toX ⁻¹' U ⊆
          (face m ∩ range (fun s ↦ embed (N + 1) (γ₀ s))) ∪ (Z ∩ face m) := by
        rintro p ⟨hpf, hpnot⟩
        have hpnot' : p ∈ K ∪ (Z \ {ofX (γ t)}) := not_not.1 hpnot
        rcases hpnot' with ⟨_, ⟨s, _, rfl⟩, rfl⟩ | ⟨hpZ, _⟩
        · exact Or.inl ⟨hpf, mem_range_self s⟩
        · exact Or.inr ⟨hpZ, hpf⟩
      refine Set.Finite.subset (Set.Finite.union ?_ (range_vertex_inter_face_finite m)) hsub
      -- Show `face m ∩ range (embed (N + 1) ∘ γ₀)` is finite (at most `{ofX x, ofX y}`).
      refine ((Set.finite_singleton (ofX x)).union (Set.finite_singleton (ofX y))).subset ?_
      rintro p ⟨hpf, s, rfl⟩
      by_cases hs0 : s = 0
      · left; subst hs0; exact congrArg ofX hγ0
      by_cases hs1 : s = 1
      · right; subst hs1; exact congrArg ofX hγ1
      exfalso
      have hs_pos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (fun h ↦ hs0 (Subtype.ext h.symm))
      have hs_lt1 : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h))
      have hlast_pos : 0 < (embed (N + 1) (γ₀ s)).val (Fin.last (N + 1)).val := by
        simp only [embed_apply, Fin.isLt, ↓reduceDIte, Fin.eta, hγ₀_last s]
        split_ifs <;> linarith
      have hNm : N + 1 ≤ m := by
        by_contra hgt
        have := hpf (N + 1) (not_le.1 hgt)
        simp only [Fin.val_last] at hlast_pos
        linarith
      have hmN : m + 1 ≤ N + 1 := vertex_mem_face_iff.1 (by
        rw [hvm]; exact range_embed_eq_face (N + 1) ▸ mem_range_self (γ₀ t))
      omega
    refine ⟨U, hU_open, ?_, ?_⟩
    · change ofX (γ t) ∉ K ∪ (Z \ {ofX (γ t)})
      rintro (⟨_, ⟨s, hsu, rfl⟩, hse⟩ | ⟨_, hne⟩)
      · exact hsu ((hγ_inj (ofX_injective hse)) ▸ ht)
      · exact hne rfl
    · intro s hsU
      by_contra hsu
      exact hsU (Or.inl ⟨γ₀ s, ⟨s, hsu, rfl⟩, rfl⟩)
  choose U hU_open hU_mem hU_sub using hloc
  refine ⟨⋃ t : u, U t.val t.property, isOpen_iUnion fun t ↦ hU_open t.val t.property, ?_⟩
  ext s
  simp only [mem_preimage, mem_iUnion]
  exact ⟨fun ⟨t, hst⟩ ↦ hU_sub t.val t.property hst,
    fun hs ↦ ⟨⟨s, hs⟩, hU_mem s hs⟩⟩

end InfiniteSimplexWeak

end TopologyByExample
