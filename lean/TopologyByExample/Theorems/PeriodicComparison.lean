/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DimensionSheets
public import TopologyByExample.Theorems.SmallChainCovers
public import TopologyByExample.Theorems.CyclicFilling
import all TopologyByExample.Theorems.SparseTwin032

/-!
# Comparing small chains with a cyclic resolution

Map vertices to their sheet colours. Extend over higher simplices by the
normalised filling at their colour. A face either has more covering sets
or keeps the original colour. In the latter case the normalisation agrees,
so the comparison vanishes in degrees above the order bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.CWComplexes.CyclicChains.SheetCover

universe u

variable {E G : Type u} [TopologicalSpace E] [CommGroup G] [Fintype G] [MulAction G E]
  {N : ℕ} (C : SheetCover E G N) {j : ℕ}

/-- Extend the vertex labelling recursively by filling the mapped boundary.
The chain map identity is required only for small simplices. -/
def comparison (g : G) : ∀ j, ConcreteChain ℤ E j →ₗ[ℤ] (G →₀ ℤ)
  | 0 => Finsupp.lsum ℤ fun s ↦
    LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ)) (Finsupp.single (C.colour s) 1)
  | j + 1 => Finsupp.lsum ℤ fun s ↦
    LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ))
      (fill g j (C.colour s) (comparison g j (concreteBoundary ℤ E j (Finsupp.single s 1))))

/-- A vertex maps to a basis element. -/
theorem comparison_vertex (g : G) (s : Simplex E 0) :
    C.comparison g 0 (Finsupp.single s 1) = Finsupp.single (C.colour s) 1 := by
  rw [comparison, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply, one_smul]

private theorem comparison_succ (g : G) (s : Simplex E (j + 1)) :
    C.comparison g (j + 1) (Finsupp.single s 1) =
      fill g j (C.colour s) (C.comparison g j (concreteBoundary ℤ E j (Finsupp.single s 1))) := by
  rw [comparison, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply, one_smul]

private theorem expand (z : ConcreteChain ℤ E j) :
    z = ∑ s ∈ z.support, z s • Finsupp.single s 1 := by
  simp only [Finsupp.smul_single, smul_eq_mul, mul_one]
  rw [← Finsupp.sum, Finsupp.sum_single]

private theorem boundary_subset {s : Simplex E (j + 1)} {t : Simplex E j}
    (ht : t ∈ (concreteBoundary ℤ E j (Finsupp.single s 1)).support) : range t ⊆ range s := by
  by_contra hn
  apply Finsupp.mem_support_iff.mp ht
  rw [concreteBoundary_single, Finsupp.finsetSum_apply]
  refine Finset.sum_eq_zero fun i _ ↦ ?_
  have ne : s.comp (stdFaceMap i) ≠ t := by
    rintro rfl
    exact hn (range_comp_subset_range (⇑(stdFaceMap i)) (⇑s))
  rw [Finsupp.smul_apply, Finsupp.single_eq_of_ne ne.symm, smul_zero]

omit [Fintype G] in
private theorem small_boundary {s : Simplex E (j + 1)} (hs : C.Small s) :
    ∀ t ∈ (concreteBoundary ℤ E j (Finsupp.single s 1)).support, C.Small t :=
  fun _ ht ↦ hs.mono (C.indices_mono (boundary_subset ht))

variable {g : G} (hg : ∀ h : G, h ∈ Submonoid.powers g)

include hg in
private theorem comparison_translate [ContinuousConstSMul G E] (h : G) (j : ℕ)
    (z : ConcreteChain ℤ E j) (hz : ∀ s ∈ z.support, C.Small s) :
    C.comparison g j (translate h z) = translate h (C.comparison g j z) := by
  induction j with
  | zero =>
    rw [expand z, map_sum, map_sum, map_sum, map_sum]
    refine Finset.sum_congr rfl fun s hs ↦ ?_
    simp only [map_smul, translate, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
      comparison_vertex, C.colour_smul h (hz s hs), smul_eq_mul]
  | succ j ih =>
    rw [expand z, map_sum, map_sum, map_sum, map_sum]
    refine Finset.sum_congr rfl fun s hs ↦ ?_
    have ht : translate h (Finsupp.single s (1 : ℤ)) = Finsupp.single (h • s) 1 := by
      simp only [translate, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]
    rw [map_smul, map_smul, map_smul, map_smul, ht, comparison_succ, comparison_succ,
      C.colour_smul h (hz s hs), translate_fill hg, ← ht]
    change _ • fill _ _ _ (C.comparison g j (d j (translate h (Finsupp.single s 1)))) = _
    rw [d_translate, ih _ (C.small_boundary (hz s hs))]

include hg in
/-- On small chains, comparison commutes with both cyclic differentials. -/
theorem comparison_alt [ContinuousConstSMul G E] (j : ℕ) (z : ConcreteChain ℤ E j)
    (hz : ∀ s ∈ z.support, C.Small s) :
    C.comparison g j (alt g j z) = alt g j (C.comparison g j z) := by
  have he (h : G) := C.comparison_translate hg h j z hz
  unfold alt
  split
  · simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, he]
  simp only [norm, LinearMap.sum_apply, map_sum, he]

private theorem period (g : G) (j : ℕ) (x : G →₀ ℤ) :
    alt g (j + 2) x = alt g j x := by
  simp only [alt, Nat.even_add_one, not_not]

include hg in
/-- The comparison takes the singular boundary to the periodic differential. -/
theorem comparison_boundary (j : ℕ) (z : ConcreteChain ℤ E (j + 1))
    (hz : ∀ s ∈ z.support, C.Small s) :
    alt g j (C.comparison g (j + 1) z) = C.comparison g j (concreteBoundary ℤ E j z) := by
  induction j with
  | zero =>
    rw [expand z, map_sum, map_sum, map_sum, map_sum]
    refine Finset.sum_congr rfl fun s _ ↦ ?_
    rw [map_smul, map_smul, map_smul, map_smul, comparison_succ]
    congr 1
    apply alt_fill hg
    rw [concreteBoundary_zero_single, map_sub, comparison_vertex, comparison_vertex]
    simp only [alt, Nat.even_add_one, Even.zero, not_true_eq_false, ite_false, map_sub, sub_eq_zero]
    ext b
    rw [norm_single_apply, norm_single_apply]
  | succ j ih =>
    rw [expand z, map_sum, map_sum, map_sum, map_sum]
    refine Finset.sum_congr rfl fun s hs ↦ ?_
    rw [map_smul, map_smul, map_smul, map_smul, comparison_succ]
    congr 1
    apply alt_fill hg
    rw [period, ih _ (C.small_boundary (hz s hs)), ← LinearMap.comp_apply (concreteBoundary ℤ E j),
      concreteBoundary_comp_concreteBoundary, LinearMap.zero_apply, map_zero]

private theorem comparison_normalized (g : G) (j : ℕ) (s : Simplex E j) :
    Normalized (j + 1) (C.colour s) (C.comparison g j (Finsupp.single s 1)) := by
  cases j with
  | zero =>
    rw [comparison_vertex]
    simp only [Normalized, Nat.even_add_one, Even.zero, not_true_eq_false, ite_false]
    exact fun _ h ↦ Finsupp.single_eq_of_ne h
  | succ j =>
    rw [comparison_succ]
    simpa only [Normalized, Nat.even_add_one, not_not] using
      fill_normalized g j (C.colour s)
        (C.comparison g j (concreteBoundary ℤ E j (Finsupp.single s 1)))

include hg in
private theorem vanishes (j : ℕ) (s : Simplex E j) (hs : C.Small s)
    (hr : N + 1 < (C.indices s).ncard + j) :
    C.comparison g j (Finsupp.single s 1) = 0 := by
  induction j with
  | zero => exact False.elim ((C.rank_le s).not_gt hr)
  | succ j ih =>
    let z := concreteBoundary ℤ E j (Finsupp.single s 1)
    have hn : Normalized (j + 1) (C.colour s) (C.comparison g j z) := by
      rw [expand z, map_sum]
      refine Finset.sum_induction _ _ (fun _ _ ↦ normalized_add) (normalized_zero _ _) ?_
      intro t ht
      rw [map_smul]
      apply normalized_zsmul
      have sub := boundary_subset ht
      by_cases h : (C.indices t).ncard ≤ (C.indices s).ncard
      · rw [← C.colour_eq hs sub h]
        exact C.comparison_normalized g j t
      rw [ih t (hs.mono (C.indices_mono sub)) (by omega)]
      exact normalized_zero _ _
    have hk : alt g (j + 1) (C.comparison g j z) = 0 := by
      have h := C.comparison_boundary hg j (Finsupp.single s 1) (by simpa using hs)
      unfold z
      rw [← h, ← period g j, alt_alt]
    rw [comparison_succ, normalized_kernel hg _ _ _ hn hk, fill_zero]

include hg in
/-- The order bound forces the comparison to vanish above dimension `N`. -/
theorem comparison_zero (z : ConcreteChain ℤ E (N + 1)) (hz : ∀ s ∈ z.support, C.Small s) :
    C.comparison g (N + 1) z = 0 := by
  rw [expand z, map_sum]
  refine Finset.sum_eq_zero fun s hs ↦ ?_
  have hp := (ncard_pos (toFinite (C.indices s))).mpr (hz s hs)
  rw [map_smul, C.vanishes hg _ _ (hz s hs) (by omega), smul_zero]

end TopologyByExample.CWComplexes.CyclicChains.SheetCover

end

/-! ## Periodic chains in an acyclic space -/

public section

open Filter

namespace TopologyByExample.CWComplexes.CyclicChains

universe u

variable {E G : Type u} [TopologicalSpace E] [CommGroup G] [Fintype G]
  [MulAction G E] [ContinuousConstSMul G E]

private theorem map_alt {A B : Type u} [MulAction G A] [MulAction G B]
    (f : (A →₀ ℤ) →ₗ[ℤ] (B →₀ ℤ))
    (hf : ∀ (h : G) z, f (translate h z) = translate h (f z))
    (g : G) (n : ℕ) (z : A →₀ ℤ) : f (alt g n z) = alt g n (f z) := by
  unfold alt
  split
  · simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, hf]
  simp only [norm, LinearMap.sum_apply, map_sum, hf]

private theorem boundary_alt (g : G) (n : ℕ) (y : ConcreteChain ℤ E (n + 1)) :
    concreteBoundary ℤ E n (alt g (n + 1) y) = alt g (n + 1) (concreteBoundary ℤ E n y) :=
  map_alt (concreteBoundary ℤ E n) (fun h z ↦ d_translate n z h) g (n + 1) y

/-- In an acyclic space one can start at any vertex and successively fill
the alternating differences and norms of the resulting chains. -/
theorem periodic_witness [h : AcyclicSpace E] (g : G) (x : E) :
    ∃ z : ∀ n, ConcreteChain ℤ E n, z 0 = Finsupp.single (constSimplex 0 x) 1 ∧
      ∀ n, concreteBoundary ℤ E n (z (n + 1)) = alt g n (z n) := by
  have := h.pathConnected
  let A (n : ℕ) := {z : ConcreteChain ℤ E n //
    alt g n z ∈ LinearMap.range (concreteBoundary ℤ E n)}
  have start : alt g 0 (Finsupp.single (constSimplex 0 x) 1) ∈
      LinearMap.range (concreteBoundary ℤ E 0) := by
    refine ⟨pathChain (PathConnectedSpace.somePath x (g • x)), ?_⟩
    rw [concreteBoundary_zero_pathChain]
    simp only [alt, Even.zero, ite_true, diff, LinearMap.sub_apply, LinearMap.id_apply,
      translate, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]
    rfl
  have step (n : ℕ) (z : A n) :
      ∃ y : A (n + 1), concreteBoundary ℤ E n y.val = alt g n z.val := by
    obtain ⟨y, hy⟩ := z.property
    refine ⟨⟨y, ?_⟩, hy⟩
    have := h.vanish (n + 1) (Nat.succ_pos _)
    apply concrete_boundary_exists
    rw [boundary_alt, hy, map_alt (alt g (n + 1)) (alt_translate g (n + 1)), alt_alt]
  choose next hnext using step
  let w : ∀ n, A n := Nat.rec ⟨_, start⟩ next
  exact ⟨fun n ↦ (w n).val, rfl, fun n ↦ hnext n (w n)⟩

private theorem subdivision_alt (g : G) (n k : ℕ) (z : ConcreteChain ℤ E n) :
    ((sdSingular ℤ E n) ^ k) (alt g n z) = alt g n (((sdSingular ℤ E n) ^ k) z) := by
  refine map_alt _ (fun h y ↦ ?_) g n z
  have hc : Commute (translate h) (sdSingular ℤ E n) :=
    concreteMapChain_comp_sdSingular ℤ (⟨(h • ·), continuous_const_smul h⟩ : C(E, E)) n
  exact LinearMap.congr_fun (hc.pow_right k).symm.eq y

/-- Subdivide the entire sequence a common number of times. This makes the
chains through degree `N` small and keeps all the boundary equations. -/
theorem small_witness {m : ℕ} (g : G) (x : E) (z : ∀ n, ConcreteChain ℤ E n)
    (hz : z 0 = Finsupp.single (constSimplex 0 x) 1)
    (hd : ∀ n, concreteBoundary ℤ E n (z (n + 1)) = alt g n (z n))
    (N : ℕ) (U : Fin m → Set E) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ j ≤ N, ∀ s ∈ (z j).support, ∀ y, ∃ i, s y ∈ U i) :
    ∃ w : ∀ j, ConcreteChain ℤ E j, w 0 = Finsupp.single (constSimplex 0 x) 1 ∧
      (∀ j, concreteBoundary ℤ E j (w (j + 1)) = alt g j (w j)) ∧
      ∀ j ≤ N, ∀ s ∈ (w j).support, ∃ i, Set.range s ⊆ U i := by
  have hsmall : ∀ᶠ k : ℕ in atTop, ∀ j ∈ Finset.range (N + 1),
      ∀ s ∈ (((sdSingular ℤ E j) ^ k) (z j)).support, ∃ i, Set.range s ⊆ U i := by
    refine (eventually_all_finset _).mpr fun j hj ↦ ?_
    exact eventually_small_subdivision U ho (z j) (hc j (Nat.le_of_lt_succ
      (Finset.mem_range.mp hj)))
  obtain ⟨k, hk⟩ := hsmall.exists
  refine ⟨fun j ↦ ((sdSingular ℤ E j) ^ k) (z j), ?_, ?_,
    fun j hj ↦ hk j (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))⟩
  · simp only [sdSingular_zero, ← Module.End.one_eq_id, one_pow, one_apply_eq_self, hz]
  intro j
  have he := LinearMap.congr_fun (concreteBoundary_comp_sdSingular_pow ℤ E j k) (z (j + 1))
  rw [LinearMap.comp_apply, LinearMap.comp_apply, hd, subdivision_alt] at he
  exact he

end TopologyByExample.CWComplexes.CyclicChains
