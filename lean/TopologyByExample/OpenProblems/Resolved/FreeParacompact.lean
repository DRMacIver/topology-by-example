/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Theorems.MarkovFree
import TopologyByExample.OpenProblems.Resolved.KillingGroups
import Mathlib.Topology.PartitionOfUnity

/-!
# Free topological groups on paracompact `p`-spaces are paracompact

Let `f` be a perfect map from a Tychonoff space `X` onto a metrizable space `M`. The elements of the
free topological group `F(X)` are words with letters over the points of `M`, and the criterion of
`KillingLetters.Letters.paracompactSpace` can be applied: the words of length at most `n` with
letters over a finite set `S` form a compact set, so finitely many members of an open cover of
`F(X)` contain all words of length at most `n` with letters over a neighbourhood of `S`.

This proves TBE-OP-1524. A locally compact paracompact Hausdorff space has a perfect map onto a
metrizable space, given by a partition of unity with compact supports, which gives TBE-OP-1946. For
a metrizable space `X` and a compact space `Y` the projection of `X × Y` is perfect, which gives
TBE-OP-1947. These are questions from Section 7.6 of *Topological Groups and Related Structures* by
Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter
open scoped Pointwise NNReal ENNReal UniformConvergence
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.FreeParacompact

open KillingLetters

/-! ### Products of `n` elements -/

private theorem isCompact_pow {G : Type} [Monoid G] [TopologicalSpace G] [ContinuousMul G]
    {K : Set G} (hK : IsCompact K) (n : ℕ) : IsCompact (K ^ n) := by
  induction n with
  | zero => simp
  | succ n ih => exact pow_succ K n ▸ ih.mul hK

/-- A neighbourhood of a compact set for which the products of `n` elements are in an open set. -/
private theorem exists_isOpen_pow {G : Type} [Monoid G] [TopologicalSpace G] [ContinuousMul G]
    {K : Set G} (hK : IsCompact K) (n : ℕ) : ∀ {O : Set G}, IsOpen O → K ^ n ⊆ O →
      ∃ U, IsOpen U ∧ K ⊆ U ∧ U ^ n ⊆ O := by
  induction n with
  | zero => exact fun {O} _ h ↦ ⟨univ, isOpen_univ, subset_univ _, by simpa using h⟩
  | succ n ih =>
    intro O hO h
    have h1 : (K ^ n) ×ˢ K ⊆ (fun p : G × G ↦ p.1 * p.2) ⁻¹' O := by
      rintro ⟨a, b⟩ ⟨ha, hb⟩
      exact h (pow_succ K n ▸ mul_mem_mul ha hb)
    obtain ⟨U, V, hU, hV, hKU, hKV, hUV⟩ :=
      generalized_tube_lemma (isCompact_pow hK n) hK (hO.preimage continuous_mul) h1
    obtain ⟨W, hW, hKW, hWU⟩ := ih hU hKU
    refine ⟨W ∩ V, hW.inter hV, subset_inter hKW hKV, ?_⟩
    rw [pow_succ]
    rintro _ ⟨a, ha, b, hb, rfl⟩
    exact hUV (mk_mem_prod (hWU (pow_subset_pow_left inter_subset_left ha)) hb.2)

section Free

variable {X M : Type} [TopologicalSpace X] [MetricSpace M] {f : X → M}

/-- The homomorphism that deletes the letters that are not over `B`. -/
private noncomputable def r (f : X → M) (B : Set M) : FreeTopGroup X →* FreeTopGroup X := by
  classical
  exact FreeTopGroup.lift fun x ↦ if f x ∈ B then FreeTopGroup.ι x else 1

omit [TopologicalSpace X] [MetricSpace M] in
private theorem r_of_mem {B : Set M} {x : X} (h : f x ∈ B) :
    r f B (FreeTopGroup.ι x) = FreeTopGroup.ι x := by
  rw [r, FreeTopGroup.lift_ι, ite_eq_left h]

omit [TopologicalSpace X] [MetricSpace M] in
private theorem r_of_notMem {B : Set M} {x : X} (h : f x ∉ B) :
    r f B (FreeTopGroup.ι x) = 1 := by
  rw [r, FreeTopGroup.lift_ι, ite_eq_right h]

/-- The words with letters over `S`. -/
private def words (f : X → M) (S : Set M) : Subgroup (FreeTopGroup X) :=
  Subgroup.closure (FreeTopGroup.ι '' (f ⁻¹' S))

omit [TopologicalSpace X] [MetricSpace M] in
private theorem ι_mem {S : Set M} {x : X} (h : f x ∈ S) : FreeTopGroup.ι x ∈ words f S :=
  Subgroup.subset_closure (mem_image_of_mem _ h)

omit [TopologicalSpace X] [MetricSpace M] in
private theorem words_mono {S S' : Set M} (h : S ⊆ S') : words f S ≤ words f S' :=
  Subgroup.closure_mono (image_mono (preimage_mono h))

omit [TopologicalSpace X] [MetricSpace M] in
private theorem exists_words (g : FreeTopGroup X) : ∃ S : Finset M, g ∈ words f S := by
  classical
  have h : g ∈ (⊤ : Subgroup (FreeTopGroup X)) := Subgroup.mem_top g
  have h1 : Subgroup.closure (range (FreeTopGroup.ι : X → FreeTopGroup X)) = ⊤ :=
    FreeGroup.closure_range_of X
  rw [← h1] at h
  induction h using Subgroup.closure_induction with
  | mem g hg =>
    obtain ⟨x, rfl⟩ := hg
    exact ⟨{f x}, ι_mem (by simp)⟩
  | one => exact ⟨∅, one_mem _⟩
  | mul g h _ _ hg hh =>
    obtain ⟨S, hS⟩ := hg
    obtain ⟨S', hS'⟩ := hh
    exact ⟨S ∪ S', mul_mem (words_mono (by simp) hS) (words_mono (by simp) hS')⟩
  | inv g _ hg =>
    obtain ⟨S, hS⟩ := hg
    exact ⟨S, inv_mem hS⟩

variable [T35Space X]

private instance : T2Space (FreeTopGroup X) := FreeTopGroup.markov.{0, 0}.2.1

/-- The free topological group is a space of words. -/
private noncomputable def letters (hf : Continuous f) : Letters M (FreeTopGroup X) :=
  lettersOfMostly (r f) (fun S g ↦ g ∈ words f S) exists_words
    (fun {S g B B'} hg h ↦ by
      refine MonoidHom.eqOn_closure (f := r f B) (g := r f B') ?_ hg
      rintro _ ⟨x, hx, rfl⟩
      by_cases hB : f x ∈ B
      · rw [r_of_mem hB, r_of_mem ((h _ hx).1 hB)]
      · rw [r_of_notMem hB, r_of_notMem fun hB' ↦ hB ((h _ hx).2 hB')])
    (fun {S S' g B} hg h ↦ by
      have h1 : words f S ≤ (words f S').comap (r f B) := by
        refine (Subgroup.closure_le _).2 ?_
        rintro _ ⟨x, hx, rfl⟩
        rw [SetLike.mem_coe, Subgroup.mem_comap]
        by_cases hB : f x ∈ B
        · rw [r_of_mem hB]
          exact ι_mem (h _ hx hB)
        · rw [r_of_notMem hB]
          exact one_mem _
      exact h1 hg)
    (fun {S g B} hg h ↦ by
      refine MonoidHom.eqOn_closure (f := r f B) (g := MonoidHom.id _) ?_ hg
      rintro _ ⟨x, hx, rfl⟩
      exact r_of_mem (h _ hx))
    fun hr c V hV ε hε ↦ by
      obtain ⟨τ, h1, -, h3, h4⟩ := exists_topology hr c
      have h5 := FreeTopGroup.le_of_continuous_ι h1 (continuous_letters
        (tG := FreeTopGroup.instTopologicalSpace) FreeTopGroup.continuous_ι hf
        (fun B x ↦ ⟨r_of_mem, r_of_notMem⟩) h1 h4)
      exact (le_iff_nhds _ _).1 h5 1 (h3 V hV ε hε)

/-- The products of `n` letters over `B`, inverses of such letters, and copies of the identity. -/
private def short (f : X → M) (n : ℕ) (B : Set M) : Set (FreeTopGroup X) :=
  (insert 1 (FreeTopGroup.ι '' (f ⁻¹' B) ∪ (FreeTopGroup.ι '' (f ⁻¹' B))⁻¹)) ^ n

omit [T35Space X] in
omit [TopologicalSpace X] [MetricSpace M] in
private theorem exists_short {S : Set M} {g : FreeTopGroup X} (hg : g ∈ words f S) :
    ∃ n, g ∈ short f n S := by
  induction hg using Subgroup.closure_induction with
  | mem g hg => exact ⟨1, by rw [short, pow_one]; exact .inr (.inl hg)⟩
  | one => exact ⟨0, by rw [short, pow_zero]; rfl⟩
  | mul g h _ _ hg hh =>
    obtain ⟨n, hn⟩ := hg
    obtain ⟨m, hm⟩ := hh
    exact ⟨n + m, by rw [short, pow_add]; exact mul_mem_mul hn hm⟩
  | inv g _ hg =>
    obtain ⟨n, hn⟩ := hg
    refine ⟨n, ?_⟩
    have h : g⁻¹ ∈ (short f n S)⁻¹ := Set.inv_mem_inv.2 hn
    rwa [short, ← inv_pow, inv_insert, inv_one, union_inv, inv_inv, union_comm] at h

omit [T35Space X] in
/-- The free topological group on a space with a perfect map to a metric space is paracompact. -/
private theorem paracompactSpace (hf : Continuous f) (hfc : IsClosedMap f)
    (hfk : ∀ m, IsCompact (f ⁻¹' {m})) : ParacompactSpace (FreeTopGroup X) := by
  classical
  let := IsTopologicalGroup.rightUniformSpace (FreeTopGroup X)
  obtain ⟨b, hb, hb0, hbd, hbV⟩ := exists_base M
  refine (letters hf).paracompactSpace hb hb0 hbd hbV fun 𝒰 hU hcov ↦ ?_
  have h1 (z : FreeTopGroup X) : ∃ h : FreeTopGroup X → ℝ, Continuous h ∧ (∀ g, 0 ≤ h g) ∧
      0 < h z ∧ ∃ U ∈ 𝒰, ∀ g, 0 < h g → g ∈ U := by
    obtain ⟨U, hU𝒰, hzU⟩ := mem_sUnion.1 (hcov ▸ mem_univ z : z ∈ ⋃₀ 𝒰)
    obtain ⟨h, hh, hz, hU'⟩ := CompletelyRegularSpace.completely_regular z Uᶜ
      (hU U hU𝒰).isClosed_compl (fun h ↦ h hzU)
    refine ⟨fun g ↦ 1 - h g, continuous_const.sub (continuous_subtypeVal.comp hh),
      fun g ↦ sub_nonneg.2 (h g).property.2, by simp [hz], U, hU𝒰, fun g hg ↦ ?_⟩
    by_contra hgU
    have := hU' hgU
    simp [this] at hg
  choose h hh hh0 hhz hhU using h1
  -- the finitely many functions for the words over the members of `𝒮`
  let over (𝒮 : Finset (ℕ × M)) : Set M := {m | ∃ P ∈ 𝒮, 0 < b P m}
  have h2 (n : ℕ) (𝒮 : Finset (ℕ × M)) : ∃ Z : Finset (FreeTopGroup X),
      (∃ Z : Finset (FreeTopGroup X), ∀ g ∈ short f n (over 𝒮), ∃ z ∈ Z, 0 < h z g) →
        ∀ g ∈ short f n (over 𝒮), ∃ z ∈ Z, 0 < h z g := by
    by_cases hZ : ∃ Z : Finset (FreeTopGroup X), ∀ g ∈ short f n (over 𝒮), ∃ z ∈ Z, 0 < h z g
    · exact ⟨hZ.choose, fun _ ↦ hZ.choose_spec⟩
    · exact ⟨∅, fun h ↦ absurd h hZ⟩
  choose Z hZ using h2
  refine ⟨fun _ ↦ FreeTopGroup X, fun n _ 𝒮 z g ↦ if z ∈ Z n 𝒮 then h z g else 0,
    fun n c 𝒮 z ↦ ?_, fun n c 𝒮 g ↦ ⟨univ, univ_mem, (Z n 𝒮).finite_toSet.subset ?_⟩,
    fun S g hg ↦ ?_⟩
  · by_cases hz : z ∈ Z n 𝒮
    · simp only [ite_eq_left hz]
      exact ⟨hh z, hh0 z, hhU z⟩
    · simp only [ite_eq_right hz]
      obtain ⟨U, hU, -⟩ := hhU z
      exact ⟨continuous_const, fun _ ↦ le_rfl, U, hU, fun _ h ↦ absurd h (lt_irrefl _)⟩
  · rintro z ⟨g, hg, -⟩
    by_contra hz
    exact hg (ite_eq_right hz)
  · obtain ⟨n, hn⟩ := exists_short hg
    have hK : IsCompact (f ⁻¹' (S : Set M)) := by
      rw [← biUnion_of_singleton (S : Set M), preimage_iUnion₂]
      exact S.finite_toSet.isCompact_biUnion fun m _ ↦ hfk m
    have hK' := hK.image (FreeTopGroup.continuous_ι (X := X))
    have hK'' := (hK'.union hK'.inv).insert 1
    obtain ⟨Z', hZ'⟩ := (isCompact_pow hK'' n).elim_finite_subcover (fun z ↦ {g | 0 < h z g})
      (fun z ↦ isOpen_lt continuous_const (hh z)) fun g _ ↦ mem_iUnion.2 ⟨g, hhz g⟩
    obtain ⟨W, hW, hKW, hWZ⟩ := exists_isOpen_pow hK'' n
      (isOpen_biUnion fun z (_ : z ∈ Z') ↦ isOpen_lt continuous_const (hh z)) hZ'
    let W' : Set X := FreeTopGroup.ι ⁻¹' (W ∩ W⁻¹)
    have hW' : IsOpen W' := (hW.inter hW.inv).preimage FreeTopGroup.continuous_ι
    have hKW' : f ⁻¹' (S : Set M) ⊆ W' := fun x hx ↦
      ⟨hKW (.inr (.inl (mem_image_of_mem _ hx))),
        hKW (.inr (.inr (Set.inv_mem_inv.2 (mem_image_of_mem _ hx))))⟩
    refine ⟨n, fun m ↦ if m ∈ S then (f '' W'ᶜ)ᶜ else univ, fun m ↦ ?_,
      fun c 𝒮 p hp hp' hc _ ↦ ?_⟩
    · dsimp only
      split_ifs with hm
      · refine (hfc _ hW'.isClosed_compl).isOpen_compl.mem_nhds ?_
        rintro ⟨x, hx, rfl⟩
        exact hx (hKW' hm)
      · exact univ_mem
    · have h3 : short f n (over 𝒮) ⊆ W ^ n := by
        refine pow_subset_pow_left ?_
        have h4 : f ⁻¹' over 𝒮 ⊆ W' := by
          rintro x ⟨P, hP, hx⟩
          obtain ⟨m, hm, rfl⟩ := hp' P hP
          have h5 := (hc m hm).2 _ hx
          simp only [ite_eq_left hm] at h5
          by_contra h6
          exact h5 (mem_image_of_mem f h6)
        refine insert_subset (hKW (mem_insert _ _)) (union_subset ?_ ?_)
        · exact image_subset_iff.2 fun x hx ↦ (h4 hx).1
        · rintro w hw
          obtain ⟨x, hx, hxw⟩ := hw
          have := (h4 hx).2
          rwa [hxw, Set.mem_inv, inv_inv] at this
      have h7 := hZ n 𝒮 ⟨Z', fun g hg ↦ by simpa using hWZ (h3 hg)⟩ g ?_
      · obtain ⟨z, hz, hzg⟩ := h7
        exact ⟨z, by simpa only [ite_eq_left hz] using hzg⟩
      · have h8 : (S : Set M) ⊆ over 𝒮 := fun m hm ↦ by
          refine ⟨p m, hp m hm, pos_of_mul_pos_right ?_ (Nat.cast_nonneg c)⟩
          exact one_pos.trans_le (hc m hm).1
        refine pow_subset_pow_left (insert_subset_insert ?_) hn
        have h9 := image_mono (f := FreeTopGroup.ι) (preimage_mono (f := f) h8)
        exact union_subset_union h9 (Set.inv_subset_inv.2 h9)

end Free

/-- Every free topological group in the sense of Markov is paracompact for such a space. -/
private theorem paracompactSpace_of_markov {X M G : Type} [TopologicalSpace X] [T35Space X]
    [MetricSpace M] [Group G] [TopologicalSpace G] {ι : X → G} {f : X → M} (hf : Continuous f)
    (hfc : IsClosedMap f) (hfk : ∀ m, IsCompact (f ⁻¹' {m})) (hG : IsMarkovFreeTopGroup X G ι) :
    ParacompactSpace G := by
  obtain ⟨h1, h2, h3, h4⟩ := hG
  have := paracompactSpace hf hfc hfk
  obtain ⟨k1, k2, k3, k4⟩ := FreeTopGroup.markov.{0, 0} (X := X)
  obtain ⟨φ, ⟨hφ, hφι⟩, -⟩ := h4 _ k1 k2 _ k3.continuous
  obtain ⟨ψ, ⟨hψ, hψι⟩, -⟩ := k4 G ι h3.continuous
  have h5 : ψ.comp φ = MonoidHom.id G :=
    (h4 G h1 h2 ι h3.continuous).unique ⟨hψ.comp hφ, fun x ↦ by
      rw [MonoidHom.comp_apply, hφι, hψι]⟩ ⟨continuous_id, fun _ ↦ rfl⟩
  have h6 : φ.comp ψ = MonoidHom.id _ := FreeTopGroup.hom_ext fun x ↦ by
    simp [hφι, hψι]
  let e : G ≃ₜ FreeTopGroup X :=
    { toFun := φ
      invFun := ψ
      left_inv := DFunLike.congr_fun h5
      right_inv := DFunLike.congr_fun h6
      continuous_toFun := hφ
      continuous_invFun := hψ }
  exact e.isClosedEmbedding.paracompactSpace

/-- TBE-OP-1524: the free topological group on a paracompact `p`-space is paracompact. -/
public theorem op1524 : ParacompactPSpaceFreeGroupParacompact := by
  rintro X G _ _ _ ι ⟨hX, M, _, f, hM, hf, hfc, -, hfk⟩ hG
  let := TopologicalSpace.metrizableSpaceMetric M
  exact paracompactSpace_of_markov hf hfc hfk hG

/-- TBE-OP-1947: the free topological group on the product of a metrizable space and a compact
Hausdorff space is paracompact. -/
public theorem op1947 : MetricTimesCompactFreeGroupParacompact := by
  intro X Y G _ _ _ _ ι _ _ _ hG
  let := TopologicalSpace.metrizableSpaceMetric X
  refine paracompactSpace_of_markov continuous_fst isClosedMap_fst_of_compactSpace
    (fun m ↦ ?_) hG
  rw [← prod_univ]
  exact isCompact_singleton.prod isCompact_univ

/-- A locally compact paracompact Hausdorff space has a perfect map to a metric space. -/
private theorem exists_perfect (X : Type) [TopologicalSpace X] [LocallyCompactSpace X]
    [ParacompactSpace X] [T2Space X] : ∃ (M : Type) (_ : MetricSpace M) (f : X → M),
      Continuous f ∧ IsClosedMap f ∧ ∀ m, IsCompact (f ⁻¹' {m}) := by
  choose K hK hxK using fun x : X ↦ exists_compact_mem_nhds x
  obtain ⟨φ, hφ⟩ := PartitionOfUnity.exists_isSubordinate (s := (univ : Set X)) isClosed_univ
    (fun x ↦ interior (K x)) (fun _ ↦ isOpen_interior) fun x _ ↦
      mem_iUnion.2 ⟨x, mem_interior_iff_mem_nhds.2 (hxK x)⟩
  have hsupp (i x) (h : 0 < φ i x) : x ∈ K i :=
    interior_subset (hφ i (subset_tsupport _ h.ne'))
  let F (x : X) : X →ᵤ unitInterval := UniformFun.ofFun fun i ↦ ⟨φ i x, φ.nonneg i x, φ.le_one i x⟩
  have hF : Continuous F := by
    refine continuous_iff_continuousAt.2 fun x ↦ ?_
    rw [ContinuousAt, UniformFun.tendsto_iff_tendstoUniformly, Metric.tendstoUniformly_iff]
    intro ε hε
    obtain ⟨N, hN, hfin⟩ := φ.locallyFinite x
    have h1 : ∀ᶠ y in 𝓝 x, ∀ i ∈ {i | (support (φ i) ∩ N).Nonempty}, dist (φ i x) (φ i y) < ε :=
      (eventually_all_finite hfin).2 fun i _ ↦ by
        have : Continuous fun y ↦ dist (φ i x) (φ i y) := by fun_prop
        exact this.continuousAt.eventually_lt_const (by simpa using hε)
    filter_upwards [h1, hN] with y hy hyN i
    by_cases hi : (support (φ i) ∩ N).Nonempty
    · exact hy i hi
    · have h2 (z) (hz : z ∈ N) : φ i z = 0 := by
        by_contra h
        exact hi ⟨z, h, hz⟩
      change dist (φ i x) (φ i y) < ε
      rwa [h2 x (mem_of_mem_nhds hN), h2 y hyN, dist_self]
  have hev (i) : Continuous fun z : X →ᵤ unitInterval ↦ ((UniformFun.toFun z : X → unitInterval)
    i : ℝ) :=
    continuous_subtypeVal.comp (UniformFun.uniformContinuous_eval unitInterval i).continuous
  have hpos (x) : ∃ i, 0 < φ i x := φ.exists_pos (mem_univ x)
  refine ⟨range F, inferInstance, rangeFactorization F, hF.subtype_mk _, fun A hA ↦ ?_,
    fun ⟨_, x, hx⟩ ↦ ?_⟩
  · refine isClosed_of_closure_subset ?_
    rintro ⟨_, x, rfl⟩ hx
    obtain ⟨i, hi⟩ := hpos x
    have hC : IsCompact (A ∩ {y | φ i x / 2 ≤ φ i y}) :=
      (hK i).of_isClosed_subset (hA.inter (isClosed_le continuous_const (φ i).continuous))
        fun y hy ↦ hsupp i y ((half_pos hi).trans_le hy.2)
    have hC' := (hC.image (hF.subtype_mk fun x ↦ mem_range_self x)).isClosed
    refine image_mono inter_subset_left (hC'.closure_subset (mem_closure_iff_nhds.2 fun O hO ↦ ?_))
    have h3 : {z : range F | φ i x / 2 < ((UniformFun.toFun z.val : X → unitInterval)
      i : ℝ)} ∈ 𝓝 ⟨F x, x, rfl⟩ :=
      (isOpen_lt continuous_const ((hev i).comp continuous_subtypeVal)).mem_nhds (half_lt_self hi)
    obtain ⟨_, ⟨hz, hz'⟩, y, hy, rfl⟩ := mem_closure_iff_nhds.1 hx _ (inter_mem hO h3)
    have h6 : φ i x / 2 < φ i y := hz'
    exact ⟨_, hz, y, ⟨hy, h6.le⟩, rfl⟩
  · obtain ⟨i, hi⟩ := hpos x
    refine (hK i).of_isClosed_subset (isClosed_singleton.preimage (hF.subtype_mk _)) fun y hy ↦ ?_
    have h4 : F y = F x := (congrArg Subtype.val hy).trans hx.symm
    have h5 : φ i y = φ i x := congrArg (fun z ↦ ((UniformFun.toFun z : X → unitInterval) i : ℝ)) h4
    exact hsupp i y (h5 ▸ hi)

/-- TBE-OP-1946: the free topological group on a locally compact paracompact Hausdorff space is
paracompact. -/
public theorem op1946 : LocallyCompactParacompactFreeGroupParacompact := by
  intro X G _ _ _ ι _ _ _ hG
  obtain ⟨M, _, f, hf, hfc, hfk⟩ := exists_perfect X
  exact paracompactSpace_of_markov hf hfc hfk hG

end TopologyByExample.OpenProblems.Resolved.FreeParacompact
