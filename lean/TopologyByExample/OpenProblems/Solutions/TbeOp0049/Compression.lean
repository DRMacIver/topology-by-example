/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Trace

/-!
# From local to global finite chain maps

Label a singular simplex by the members of a finite cover which it meets. Each
face has a subset of the labels of its parent. At one stage of the construction,
apply a homotopy to the current image of each generator according to its labels.
The error in replacing the global correction by a single local correction is
carried by the faces with strictly fewer labels. This permits induction on the
number of labels. A final subdivision will only have to operate on a finite image.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder

open Set Function Convexity

variable {R X : Type} [CommRing R] [TopologicalSpace X]

/-- Singular simplices in the basis of the concrete complex. -/
abbrev Sim (X : Type) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

/-- A family of linear maps of degree one. -/
abbrev Hom (R X : Type) [CommRing R] [TopologicalSpace X] :=
  ∀ n, ConcreteChain R X n →ₗ[R] ConcreteChain R X (n + 1)

/-- Every simplex occurring in the chain satisfies the predicate. -/
def OnBasis {I : Type} (P : I → Prop) (c : I →₀ R) : Prop :=
  ∀ i ∈ c.support, P i

/-- All simplices of a chain are supported in the given set. -/
def Within (U : Set X) {n : ℕ} (c : ConcreteChain R X n) : Prop :=
  OnBasis (fun t : Sim X n ↦ range t ⊆ U) c

/-- The homotopy correction of the identity, with the boundary term vanishing at zero. -/
def corrected (H : Hom R X) : ∀ n, ConcreteChain R X n →ₗ[R] ConcreteChain R X n
  | 0 => LinearMap.id + (concreteBoundary R X 0).comp (H 0)
  | n + 1 => LinearMap.id + (concreteBoundary R X (n + 1)).comp (H (n + 1)) +
      (H n).comp (concreteBoundary R X n)

/-- A local finite-rank approximation of the inclusion of `U` into `V`, by an explicit
homotopy on chains supported in `U`. The finite set of simplices bounds all degrees at once. -/
def Compresses (U V : Set X) (H : Hom R X) (S : Set (Σ n, Sim X n)) : Prop :=
  S.Finite ∧ ∀ n (c : ConcreteChain R X n), Within U c →
    Within V (H n c) ∧ OnBasis (fun s ↦ Sigma.mk n s ∈ S) (corrected H n c)

/-- Local chain compressions for nested open sets. -/
def LocalCompression (R X : Type) [CommRing R] [TopologicalSpace X] : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → closure U ⊆ V →
    ∃ (H : Hom R X) (S : Set (Σ n, Sim X n)), Compresses U V H S

namespace OnBasis

variable {I J : Type} {P : I → Prop} {a b : I →₀ R}

/-- Sums preserve a support condition. -/
theorem add (ha : OnBasis P a) (hb : OnBasis P b) : OnBasis P (a + b) := by
  classical
  intro i hi
  exact (Finset.mem_union.mp (Finsupp.support_add hi)).elim (ha i) (hb i)

/-- Differences preserve a support condition. -/
theorem sub (ha : OnBasis P a) (hb : OnBasis P b) : OnBasis P (a - b) := by
  classical
  intro i hi
  exact (Finset.mem_union.mp (Finsupp.support_sub hi)).elim (ha i) (hb i)

/-- Scaling preserves a support condition. -/
theorem smul (r : R) (ha : OnBasis P a) : OnBasis P (r • a) :=
  fun i hi ↦ ha i (Finsupp.support_smul hi)

/-- Finite sums preserve a support condition. -/
theorem sum {s : Finset J} {f : J → I →₀ R} (hf : ∀ j ∈ s, OnBasis P (f j)) :
    OnBasis P (∑ j ∈ s, f j) := by
  intro i hi
  have hne := Finsupp.mem_support_iff.mp hi
  rw [Finsupp.coe_finsetSum, Finset.sum_apply] at hne
  obtain ⟨j, hj, ht⟩ := Finset.exists_ne_zero_of_sum_ne_zero hne
  exact hf j hj i (Finsupp.mem_support_iff.mpr ht)

/-- Test a linear map on single basis vectors. -/
theorem apply_linear (T : (J →₀ R) →ₗ[R] (I →₀ R)) (c : J →₀ R)
    (h : ∀ j ∈ c.support, OnBasis P (T (Finsupp.single j 1))) : OnBasis P (T c) := by
  have he : c = ∑ j ∈ c.support, c j • Finsupp.single j (1 : R) := by
    simpa [Finsupp.smul_single, Finsupp.sum] using c.sum_single.symm
  rw [he, map_sum]
  exact sum fun j hj ↦ by rw [map_smul]; exact (h j hj).smul _

end OnBasis

/-- A chain supported on a set has boundary supported there too. -/
theorem Within.boundary {U : Set X} {n : ℕ} {c : ConcreteChain R X (n + 1)}
    (hc : Within U c) : Within U (concreteBoundary R X n c) := by
  refine OnBasis.apply_linear _ _ fun s hs ↦ ?_
  rw [concreteBoundary_single]
  refine OnBasis.sum fun i _ ↦ OnBasis.smul _ ?_
  intro t ht
  have he : t = s.comp (stdFaceMap i) := Finset.mem_singleton.mp (Finsupp.support_single_subset ht)
  subst t
  rintro _ ⟨x, rfl⟩
  exact hc s hs ⟨stdFaceMap i x, rfl⟩

/-- The chain map identities before a finite image has been obtained. -/
private structure Endo (R X : Type) [CommRing R] [TopologicalSpace X] where
  T : ∀ n, ConcreteChain R X n →ₗ[R] ConcreteChain R X n
  comm : ∀ n, (concreteBoundary R X n).comp (T (n + 1)) =
    (T n).comp (concreteBoundary R X n)
  aug : ∀ x : X, (concreteMapChain R (ContinuousMap.const X x) 0).comp (T 0) =
    concreteMapChain R (ContinuousMap.const X x) 0

private theorem aug_boundary (R : Type) [CommRing R] (x : X) :
    (concreteMapChain R (ContinuousMap.const X x) 0).comp (concreteBoundary R X 0) = 0 := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp [concreteBoundary_single, Fin.sum_univ_two]

private def Endo.update (A : Endo R X) (K : Hom R X) : Endo R X where
  T n := A.T n + (corrected K n - LinearMap.id)
  comm n := by
    cases n <;>
      simp only [corrected, LinearMap.comp_add, LinearMap.comp_sub, LinearMap.add_comp,
        LinearMap.sub_comp, LinearMap.id_comp, LinearMap.comp_id, A.comm,
        ← LinearMap.comp_assoc, concreteBoundary_comp_concreteBoundary, LinearMap.zero_comp]
    · abel
    · simp only [LinearMap.comp_assoc, concreteBoundary_comp_concreteBoundary, LinearMap.comp_zero]
      abel
  aug x := by
    simp only [corrected, A.aug, LinearMap.comp_add, LinearMap.comp_sub, ← LinearMap.comp_assoc,
      aug_boundary, LinearMap.zero_comp]
    abel

section Labels

variable {ι : Type} [Fintype ι]

private def zone (U : ι → Set X) (I : Finset ι) : Set X := ⋃ i ∈ (I : Set ι), U i

omit [Fintype ι] [TopologicalSpace X] in
private theorem zone_mono {U : ι → Set X} {I J : Finset ι} (h : I ⊆ J) :
    zone U I ⊆ zone U J := by
  intro x hx
  obtain ⟨i, hi, hix⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨i, h hi, hix⟩

private def labels (U : ι → Set X) {n : ℕ} (s : Sim X n) : Finset ι := by
  classical
  exact Finset.univ.filter fun i ↦ ∃ u, s u ∈ U i

private theorem mem_labels {U : ι → Set X} {n : ℕ} {s : Sim X n} {i : ι} :
    i ∈ labels U s ↔ ∃ u, s u ∈ U i := by
  classical
  simp [labels]

private theorem labels_face (U : ι → Set X) {n : ℕ} (s : Sim X (n + 1))
    (i : Fin (n + 2)) : labels U (s.comp (stdFaceMap i)) ⊆ labels U s := by
  intro j hj
  obtain ⟨u, hu⟩ := mem_labels.mp hj
  exact mem_labels.mpr ⟨stdFaceMap i u, hu⟩

/-- Apply the homotopy for the labels of each generator to its current image. -/
private def patch (U : ι → Set X) (A : Endo R X) (H : Finset ι → Hom R X) :
    Hom R X := fun n ↦ Finsupp.linearCombination R fun s : Sim X n ↦
      H (labels U s) n (A.T n (Finsupp.single s 1))

private theorem patch_single (U : ι → Set X) (A : Endo R X) (H : Finset ι → Hom R X)
    {n : ℕ} (s : Sim X n) :
    patch U A H n (Finsupp.single s 1) =
      H (labels U s) n (A.T n (Finsupp.single s 1)) := by
  simp [patch]

/-- The patched map differs from the local one by terms from proper faces. Terms whose
face has the full label set vanish. -/
private theorem patch_succ (U : ι → Set X) (A : Endo R X) (H : Finset ι → Hom R X)
    {n : ℕ} (s : Sim X (n + 1)) :
    (A.update (patch U A H)).T (n + 1) (Finsupp.single s 1) =
      corrected (H (labels U s)) (n + 1) (A.T (n + 1) (Finsupp.single s 1)) +
      ∑ i : Fin (n + 2), (-1 : R) ^ i.val •
        ((H (labels U (s.comp (stdFaceMap i))) n - H (labels U s) n)
          (A.T n (Finsupp.single (s.comp (stdFaceMap i)) 1))) := by
  have hc := LinearMap.congr_fun (A.comm n) (Finsupp.single s 1)
  simp only [LinearMap.comp_apply] at hc
  simp only [Endo.update, corrected, LinearMap.add_apply, LinearMap.sub_apply,
    LinearMap.id_apply, LinearMap.comp_apply, hc, concreteBoundary_single, map_sum,
    map_smul, patch_single, smul_sub, Finset.sum_sub_distrib]
  abel

private theorem patch_zero (U : ι → Set X) (A : Endo R X) (H : Finset ι → Hom R X)
    (s : Sim X 0) :
    (A.update (patch U A H)).T 0 (Finsupp.single s 1) =
      corrected (H (labels U s)) 0 (A.T 0 (Finsupp.single s 1)) := by
  simp only [Endo.update, corrected, LinearMap.add_apply, LinearMap.sub_apply,
    LinearMap.id_apply, LinearMap.comp_apply, patch_single]
  abel

private def expanded (H : Finset ι → Hom R X) (S : Set (Σ n, Sim X n)) :
    Set (Σ n, Sim X n) :=
  ⋃ I, ⋃ p ∈ S, Sigma.mk (p.1 + 1) ''
    (↑(H I p.1 (Finsupp.single p.2 1)).support : Set (Sim X (p.1 + 1)))

omit [Fintype ι] in
private theorem expanded_finite [Finite ι] (H : Finset ι → Hom R X) {S : Set (Σ n, Sim X n)}
    (hs : S.Finite) : (expanded H S).Finite :=
  finite_iUnion fun _ ↦ hs.biUnion fun _ _ ↦ Finite.image _ (Finset.finite_toSet _)

omit [Fintype ι] in
private theorem expanded_mem (H : Finset ι → Hom R X) (I : Finset ι) {n : ℕ}
    {S : Set (Σ n, Sim X n)} {c : ConcreteChain R X n}
    (hs : OnBasis (fun s ↦ Sigma.mk n s ∈ S) c) :
    OnBasis (fun t ↦ Sigma.mk (n + 1) t ∈ expanded H S) (H I n c) := by
  refine OnBasis.apply_linear _ _ fun s hsc t ht ↦ ?_
  exact mem_iUnion.mpr ⟨I, mem_iUnion₂.mpr ⟨⟨n, s⟩, hs s hsc, t, ht, rfl⟩⟩

private def Good (U V : ι → Set X) (A : Endo R X) (k : ℕ)
    (S : Set (Σ n, Sim X n)) : Prop :=
  ∀ n (s : Sim X n), OnBasis (fun t : Sim X n ↦
    range t ⊆ zone V (labels U s) ∧
      ((labels U s).card ≤ k → Sigma.mk n t ∈ S)) (A.T n (Finsupp.single s 1))

/-- One correction increases by one the number of labels for which the output is finite. -/
private theorem Good.update {U V W : ι → Set X} {A : Endo R X} {k : ℕ}
    {S : Set (Σ n, Sim X n)} (hA : Good U V A k S)
    (hsub : ∀ I : Finset ι, zone V I ⊆ zone W I)
    (H : Finset ι → Hom R X) (F : Finset ι → Set (Σ n, Sim X n))
    (hc : ∀ I, Compresses (zone V I) (zone W I) (H I) (F I)) :
    Good U W (A.update (patch U A H)) (k + 1) ((⋃ I, F I) ∪ expanded H S) := by
  have hinside (n : ℕ) (s : Sim X n) :
      Within (zone V (labels U s)) (A.T n (Finsupp.single s 1)) :=
    fun t ht ↦ (hA n s t ht).1
  have hmain (n : ℕ) (s : Sim X n) :
      OnBasis (fun t : Sim X n ↦ range t ⊆ zone W (labels U s) ∧
        ((labels U s).card ≤ k + 1 → Sigma.mk n t ∈ (⋃ I, F I) ∪ expanded H S))
          (corrected (H (labels U s)) n (A.T n (Finsupp.single s 1))) := by
    let I := labels U s
    let c := A.T n (Finsupp.single s 1)
    have hfin := ((hc I).2 n c (hinside n s)).2
    have h0 : Within (zone W I) c := fun t ht ↦ (hinside n s t ht).trans (hsub I)
    have h1 := (((hc I).2 n c (hinside n s)).1).boundary
    have hsup : Within (zone W I) (corrected (H I) n c) := by
      cases n with
      | zero => exact OnBasis.add h0 h1
      | succ n =>
        have h2 := ((hc I).2 n _ (Within.boundary (hinside (n + 1) s))).1
        exact OnBasis.add (OnBasis.add h0 h1) h2
    exact fun t ht ↦ ⟨hsup t ht, fun _ ↦ Or.inl (mem_iUnion.mpr ⟨I, hfin t ht⟩)⟩
  intro n s
  cases n with
  | zero => rw [patch_zero]; exact hmain _ _
  | succ n =>
    rw [patch_succ]
    refine OnBasis.add (hmain _ _) (OnBasis.sum fun i _ ↦ OnBasis.smul _ ?_)
    let t := s.comp (stdFaceMap i)
    let I := labels U s
    let J := labels U t
    let c := A.T n (Finsupp.single t 1)
    have hji : J ⊆ I := labels_face U s i
    by_cases he : J = I
    · change OnBasis _ ((H J n - H I n) c)
      rw [he, LinearMap.sub_apply, sub_self]
      exact fun _ h ↦ by simp at h
    have hstrict := Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hji, he⟩)
    have hb (L : Finset ι) (hjl : J ⊆ L) (hli : L ⊆ I) :
        OnBasis (fun u : Sim X (n + 1) ↦ range u ⊆ zone W I ∧
          (I.card ≤ k + 1 → Sigma.mk (n + 1) u ∈ (⋃ I, F I) ∪ expanded H S))
          (H L n c) := by
      have hw : Within (zone V L) c := fun a ha ↦ (hinside n t a ha).trans (zone_mono hjl)
      intro u hu
      refine ⟨(((hc L).2 n c hw).1 u hu).trans (zone_mono hli), fun hk ↦ Or.inr ?_⟩
      exact expanded_mem H L (c := c)
        (fun a ha ↦ (hA n t a ha).2 (show J.card ≤ k by omega)) _ hu
    rw [LinearMap.sub_apply]
    exact (hb J Finset.Subset.rfl hji).sub (hb I hji Finset.Subset.rfl)

private theorem exists_good [NormalSpace X] (h : LocalCompression R X)
    (U : ι → Set X) (hu : ∀ x, ∃ i, x ∈ U i) (k : ℕ)
    (W : ι → Set X) (hw : ∀ i, IsOpen (W i)) (huw : ∀ i, closure (U i) ⊆ W i) :
    ∃ (A : Endo R X) (S : Set (Σ n, Sim X n)), S.Finite ∧ Good U W A k S := by
  induction k generalizing W with
  | zero =>
    let A : Endo R X := ⟨fun _ ↦ LinearMap.id, fun _ ↦ by simp, fun _ ↦ by simp⟩
    refine ⟨A, ∅, finite_empty, ?_⟩
    intro n s t ht
    have he : t = s := Finset.mem_singleton.mp (Finsupp.support_single_subset ht)
    subst t
    constructor
    · rintro y ⟨u, rfl⟩
      obtain ⟨i, hi⟩ := hu (s u)
      exact mem_iUnion₂.mpr ⟨i, mem_labels.mpr ⟨u, hi⟩, huw i (subset_closure hi)⟩
    · let u := StdSimplex.single (R := ℝ) (0 : Fin (n + 1))
      obtain ⟨i, hi⟩ := hu (s u)
      have hpos : 1 ≤ (labels U s).card := Finset.one_le_card.mpr ⟨i, mem_labels.mpr ⟨u, hi⟩⟩
      omega
  | succ k ih =>
    choose V hv huv hvw using fun i ↦
      normal_exists_closure_subset isClosed_closure (hw i) (huw i)
    obtain ⟨A, S, hs, ha⟩ := ih V hv huv
    have hinc (I : Finset ι) : closure (zone V I) ⊆ zone W I := by
      unfold zone
      rw [I.finite_toSet.closure_biUnion V]
      exact biUnion_mono Subset.rfl fun i _ ↦ hvw i
    choose H F hc using fun I ↦ h (zone V I) (zone W I)
      (isOpen_biUnion fun i _ ↦ hv i) (isOpen_biUnion fun i _ ↦ hw i) (hinc I)
    exact ⟨_, _, (finite_iUnion fun I ↦ (hc I).1).union (expanded_finite H hs),
      ha.update (fun I ↦ subset_closure.trans (hinc I)) H F hc⟩

/-- For a finite cover and an enlargement of each member, produce a finite chain map.
The image of an input simplex is supported on the union of the enlargements of the cover
sets it meets. -/
private theorem coarse [NormalSpace X] (h : LocalCompression R X)
    (U : ι → Set X) (hu : ∀ x, ∃ i, x ∈ U i)
    (W : ι → Set X) (hw : ∀ i, IsOpen (W i)) (huw : ∀ i, closure (U i) ⊆ W i) :
    ∃ B : FiniteChainMap R X, ∀ n (s : Sim X n),
      Within (zone W (labels U s)) (B.map n (Finsupp.single s 1)) := by
  obtain ⟨A, S, hs, ha⟩ := exists_good h U hu (Fintype.card ι) W hw huw
  have hall (n : ℕ) (c : ConcreteChain R X n) :
      OnBasis (fun t ↦ Sigma.mk n t ∈ S) (A.T n c) :=
    OnBasis.apply_linear _ _ fun s _ t ht ↦ (ha n s t ht).2 (Finset.card_le_univ _)
  have hf (n : ℕ) : FiniteOutput (A.T n) := by
    have hp : ((Sigma.mk n) ⁻¹' S).Finite := hs.preimage
      (fun _ _ _ _ he ↦ eq_of_heq (Sigma.mk.inj he).2)
    exact ⟨hp.toFinset, fun c t ht ↦ hp.mem_toFinset.mpr (hall n c t ht)⟩
  have hc : ∃ N, ∀ n ≥ N, A.T n = 0 := by
    obtain ⟨m, hm⟩ := (hs.image Sigma.fst).bddAbove
    refine ⟨m + 1, fun n hn ↦ LinearMap.ext fun c ↦ ?_⟩
    by_contra he
    obtain ⟨t, ht⟩ := Finset.ne_empty_iff_nonempty.mp
      (mt Finsupp.support_eq_empty.mp he)
    exact (not_le_of_gt hn) (hm (mem_image_of_mem _ (hall n c t ht)))
  exact ⟨⟨A.T, A.comm, hf, hc, A.aug⟩, fun n s t ht ↦ (ha n s t ht).1⟩

end Labels

section Subdivision

open Filter

/-- Postcompose the chain map with iterated barycentric subdivision. -/
private def subdivide (B : FiniteChainMap R X) (k : ℕ) : FiniteChainMap R X where
  map n := ((sdSingular R X n) ^ k).comp (B.map n)
  comm n := by
    rw [← LinearMap.comp_assoc, concreteBoundary_comp_sdSingular_pow,
      LinearMap.comp_assoc, B.comm, LinearMap.comp_assoc]
  finite n := (B.finite n).post _
  cutoff := by
    obtain ⟨N, hn⟩ := B.cutoff
    exact ⟨N, fun n h ↦ by rw [hn n h, LinearMap.comp_zero]⟩
  aug x := by simpa [sdSingular_zero] using B.aug x

/-- A single subdivision order works for the whole finite image. -/
private theorem eventually_small (B : FiniteChainMap R X) {U V : Set X} (hu : IsOpen U)
    (hv : IsOpen V) (hc : U ∪ V = univ) :
    ∀ᶠ k in atTop, ∀ n (c : ConcreteChain R X n),
      OnBasis (IsSmallSimplex U V) ((subdivide B k).map n c) := by
  have hdeg (n : ℕ) : ∀ᶠ k in atTop, ∀ c : ConcreteChain R X n,
      OnBasis (IsSmallSimplex U V) ((subdivide B k).map n c) := by
    obtain ⟨s, hs⟩ := B.finite n
    have hall : ∀ᶠ k in atTop, ∀ t ∈ s,
        OnBasis (IsSmallSimplex U V)
          (((sdSingular R X n) ^ k) (Finsupp.single t 1)) := by
      refine (eventually_all_finset s).mpr fun t _ ↦ ?_
      obtain ⟨m, hm⟩ := exists_sdSingular_pow_small_single R hu hv hc t
      filter_upwards [eventually_ge_atTop m] with k hk
      obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le hk
      rw [Nat.add_comm m r, pow_add, Module.End.mul_eq_comp, LinearMap.comp_apply]
      exact sdSingular_pow_preserves_small R _ hm
    filter_upwards [hall] with k hk
    exact fun c ↦ OnBasis.apply_linear _ (B.map n c) fun t ht ↦ hk t (hs c ht)
  obtain ⟨N, hn⟩ := B.cutoff
  have h := (eventually_all_finset (Finset.range N)).mpr fun n _ ↦ hdeg n
  filter_upwards [h] with k hk
  intro n c
  by_cases hlt : n < N
  · exact hk n (Finset.mem_range.mpr hlt) c
  · simp [subdivide, hn n (le_of_not_gt hlt), OnBasis]

/-- On a compact Hausdorff space, local chain compressions give global finite-output
chain maps controlled by any open neighborhood of the diagonal. -/
theorem chainApproximation_of_localCompression [CompactSpace X] [T2Space X]
    (h : LocalCompression R X) : ChainApproximation R X := by
  intro D ho hd
  have hs (x : X) : ∃ U V W : Set X, x ∈ U ∧ IsOpen U ∧ IsOpen V ∧ IsOpen W ∧
      closure U ⊆ V ∧ closure V ⊆ W ∧ W ×ˢ W ⊆ D := by
    obtain ⟨A, B, ha, hb, hx, hy, hab⟩ := isOpen_prod_iff.mp ho x x (hd rfl)
    have hi := ha.inter hb
    obtain ⟨V, hv, hvx, hv'⟩ :=
      normal_exists_closure_subset isClosed_singleton hi (singleton_subset_iff.mpr ⟨hx, hy⟩)
    obtain ⟨U, hu, hux, hu'⟩ :=
      normal_exists_closure_subset isClosed_singleton hv hvx
    exact ⟨U, V, A ∩ B, hux rfl, hu, hv, hi, hu', hv', fun _ h ↦ hab ⟨h.1.1, h.2.2⟩⟩
  choose U V W hx hu hv hw huv hvw hD using hs
  obtain ⟨I, hi⟩ := isCompact_univ.elim_finite_subcover U hu
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have hcover (x : X) : ∃ i : I, x ∈ U i := by
    obtain ⟨i, hii, hui⟩ := mem_iUnion₂.mp (hi (mem_univ x))
    exact ⟨⟨i, hii⟩, hui⟩
  obtain ⟨B, hb⟩ := coarse h (fun i : I ↦ U i) hcover
    (fun i : I ↦ V i) (fun i ↦ hv i) (fun i ↦ huv i)
  have hboth (i : I) : W i ∪ (closure (V i))ᶜ = univ := by
    rw [eq_univ_iff_forall]
    exact fun x ↦ or_iff_not_imp_right.mpr fun h' ↦ hvw i (not_not.mp h')
  obtain ⟨k, hk⟩ := (eventually_all.mpr fun i : I ↦ eventually_small B
    (hw i) isClosed_closure.isOpen_compl (hboth i)).exists
  refine ⟨subdivide B k, ?_⟩
  intro n s t ht
  let Z := zone (fun i : I ↦ V i) (labels (fun i : I ↦ U i) s)
  have ht' := Finsupp.mem_support_iff.mpr ht
  have hsub : range t ⊆ Z :=
    (sdSingular_pow_preserves_small R (U := Z) (V := Z) k
      (fun a ha ↦ Or.inl (hb n s a ha)) t ht').elim id id
  let u := StdSimplex.single (R := ℝ) (0 : Fin (n + 1))
  obtain ⟨i, hil, hiv⟩ := mem_iUnion₂.mp (hsub (mem_range_self u))
  obtain ⟨v, hsv⟩ := mem_labels.mp hil
  have htw : range t ⊆ W i := (hk i n (Finsupp.single s 1) t ht').resolve_right
    fun hc ↦ hc (mem_range_self u) (subset_closure hiv)
  exact ⟨v, hD i ⟨hvw i (subset_closure (huv i (subset_closure hsv))), htw (mem_range_self v)⟩⟩

end Subdivision

end TopologyByExample.OpenProblems.Schauder
