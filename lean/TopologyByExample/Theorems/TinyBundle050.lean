/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.CWComplex.Classical.Finite
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Sequences
public import TopologyByExample.Axioms.ClubGuessingStar
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.MillerPlaneContinuum
public import TopologyByExample.Theorems.TinyBundle003
public import TopologyByExample.Theorems.TinyBundle047

/-!
# `TopologyByExample.Theorems.TinyBundle050`

Antichain bundle of 7 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClubGuessingStarLevels
section _Consolidated_001

/-!
# Countably many stationary levels

An Ulam matrix splits any stationary subset of the first uncountable ordinal
into countably many pairwise disjoint stationary subsets. Filling the unused
points into the first piece supplies the finite levels of Good's construction.
This is a theorem of ZFC and uses no guessing hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.OrdinalCombinatorics

/-- An injection of each proper initial segment into the natural numbers. -/
def codeBelow (b : OmegaOne) : Iio b ↪ ℕ := by
  letI := Encodable.ofCountable (Iio b)
  exact ⟨Encodable.encode, Encodable.encode_injective⟩

/-- One entry of the Ulam matrix, restricted to a prescribed stationary set. -/
def ulamCell (S : Set OmegaOne) (a : OmegaOne) (n : ℕ) : Set OmegaOne :=
  {b | b ∈ S ∧ ∃ h : a < b, codeBelow b ⟨a, h⟩ = n}

/-- Along one column, the matrix partitions a tail of the stationary set. -/
theorem iUnion_ulamCell (S : Set OmegaOne) (a : OmegaOne) :
    ⋃ n, ulamCell S a n = S ∩ Ioi a := by
  ext b
  simp only [mem_iUnion, ulamCell, mem_ofPred_eq, mem_inter_iff, mem_Ioi]
  constructor
  · rintro ⟨_, hb, hab, _⟩
    exact ⟨hb, hab⟩
  · rintro ⟨hb, hab⟩
    exact ⟨codeBelow b ⟨a, hab⟩, hb, hab, rfl⟩

/-- A fixed matrix row consists of disjoint cells. -/
theorem ulamCell_disjoint (S : Set OmegaOne) (n : ℕ) {a b : OmegaOne} (hab : a ≠ b) :
    Disjoint (ulamCell S a n) (ulamCell S b n) := by
  apply disjoint_left.2
  rintro c ⟨_, ha, hca⟩ ⟨_, hb, hcb⟩
  exact hab (congrArg Subtype.val ((codeBelow c).injective (hca.trans hcb.symm)))

/-- Any stationary set contains countably many disjoint stationary subsets. -/
theorem exists_stationary_sequence {S : Set OmegaOne} (hS : IsStationary S) :
    ∃ T : ℕ → Set OmegaOne, (∀ n, IsStationary (T n) ∧ T n ⊆ S) ∧
      Pairwise (fun i j ↦ Disjoint (T i) (T j)) := by
  classical
  have hex (a : OmegaOne) : ∃ n, IsStationary (ulamCell S a n) := by
    apply (isStationary_iUnion_iff_of_countable omegaOne_cof_ne_aleph0).1
    rw [iUnion_ulamCell]
    exact isStationary_inter_club hS (isClub_Ioi a)
  choose row hrow using hex
  have hun : ∃ n, ¬({a : OmegaOne | row a = n}).Countable := by
    by_contra! hc
    have hh : (univ : Set OmegaOne).Countable := by
      convert countable_iUnion hc using 1
      ext a
      simp
    exact uncountable_of_isStationary IsStationary.univ hh
  obtain ⟨n, hn⟩ := hun
  let A := {a : OmegaOne | row a = n}
  have hAi : A.Infinite := fun h ↦ hn h.countable
  let : Infinite A := hAi.to_subtype
  let e : ℕ ↪ A := Infinite.natEmbedding A
  refine ⟨fun i ↦ ulamCell S (e i).val n, ?_, ?_⟩
  · intro i
    refine ⟨?_, fun _ h ↦ h.1⟩
    have he : row (e i).val = n := (e i).property
    simpa only [he] using hrow (e i).val
  · intro i j hij
    apply ulamCell_disjoint
    intro h
    exact hij (e.injective (Subtype.ext h))

/-- A level assignment all of whose fibres are stationary. -/
structure StationaryLevels where
  /-- The finite level assigned to an ordinal. -/
  level : OmegaOne → ℕ
  /-- Each level is stationary. -/
  stationary : ∀ n, IsStationary {a | level a = n}

/-- The first uncountable ordinal admits a partition into stationary finite levels. -/
theorem nonempty_stationaryLevels : Nonempty StationaryLevels := by
  classical
  obtain ⟨T, hT, hdis⟩ := exists_stationary_sequence (S := univ) IsStationary.univ
  let lev (a : OmegaOne) : ℕ := if h : ∃ n, a ∈ T n then h.choose else 0
  have hlev {a : OmegaOne} {n : ℕ} (ha : a ∈ T n) : lev a = n := by
    dsimp [lev]
    split_ifs with h
    · by_contra hn
      exact disjoint_left.1 (hdis hn) h.choose_spec ha
    · exact (h ⟨n, ha⟩).elim
  exact ⟨⟨lev, fun n ↦ (hT n).1.mono fun _ ha ↦ hlev ha⟩⟩

/-- A fixed stationary partition, chosen from the proved existence theorem. -/
def stationaryLevels : StationaryLevels := Classical.choice nonempty_stationaryLevels

end TopologyByExample.OrdinalCombinatorics
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SequentialBridgeCylinder
section _Consolidated_002

/-!
# Extending sequentially continuous binary functions

In a binary cube indexed by subsets of an uncountable set, each ultrafilter
takes opposite values on complementary pairs of coordinates. A sequentially
continuous binary function defined at least on all points violating this
condition extends to the full cube. The key is that shifts into the domain
converge pointwise to the identity, and one further shift avoids every
coordinate used by the resulting countable family of continuous functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample.SequentialBridge

/-- Index set of the principal points. -/
abbrev I := UniformUltrafilterOmegaOne

/-- The binary cube with a coordinate for each set of indices. -/
abbrev Cube := Set I → Bool

/-- A point with equal values on some pair of complementary coordinates. -/
def Bad (x : Cube) : Prop := ∃ A, x A = x Aᶜ

/-- Continuous binary maps on the compact cube use finitely many coordinates. -/
theorem finite_support {g : Cube → Bool} (hg : Continuous g) :
    ∃ s : Set (Set I), s.Finite ∧ ∀ x y : Cube, (∀ A ∈ s, x A = y A) → g x = g y := by
  let D := {z : Cube × Cube | g z.1 ≠ g z.2}
  have hc : IsClosed D := (isClosed_discrete {t : Bool × Bool | t.1 ≠ t.2}).preimage
    ((hg.comp continuous_fst).prodMk (hg.comp continuous_snd))
  let U (A : Set I) := {z : Cube × Cube | z.1 A ≠ z.2 A}
  have ho (A) : IsOpen (U A) := isOpen_ne_fun ((continuous_apply A).comp continuous_fst)
    ((continuous_apply A).comp continuous_snd)
  have hcov : D ⊆ ⋃ A, U A := by
    intro z hz
    by_contra hn
    exact hz (congrArg g (funext fun A ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨A, h⟩)))
  obtain ⟨s, hs⟩ := hc.isCompact.elim_finite_subcover U ho hcov
  refine ⟨s, s.finite_toSet, fun x y he ↦ ?_⟩
  by_contra hn
  obtain ⟨A, hA, ne⟩ := mem_iUnion₂.mp (hs (show (x, y) ∈ D from hn))
  exact ne (he A hA)

/-- Force the two coordinates determined by one singleton to agree. -/
def shift (i : I) (x : Cube) (A : Set I) : Bool := by
  classical
  exact if A = {i} ∨ A = {i}ᶜ then true else x A

/-- Every shifted point violates the complementary pair condition. -/
theorem shift_bad (i : I) (x : Cube) : Bad (shift i x) :=
  ⟨{i}, by simp [shift]⟩

/-- Shifting is continuous in the product topology. -/
theorem continuous_shift (i : I) : Continuous (shift i) := by
  refine continuous_pi fun A ↦ ?_
  by_cases h : A = {i} ∨ A = {i}ᶜ
  · simpa only [shift, ite_eq_left h] using (continuous_const : Continuous fun _ : Cube ↦ true)
  simpa only [shift, ite_eq_right h] using (continuous_apply A : Continuous fun x : Cube ↦ x A)

/-- Shifting along an injective sequence converges pointwise to the identity. -/
theorem tendsto_shift {i : ℕ → I} (hi : Function.Injective i) (x : Cube) :
    Tendsto (fun n ↦ shift (i n) x) atTop (𝓝 x) := by
  apply tendsto_pi_nhds.mpr
  intro A
  have hne (B : Set I) : ∀ᶠ n in atTop, B ≠ {i n} := by
    by_cases h : ∃ n, B = {i n}
    · obtain ⟨m, rfl⟩ := h
      filter_upwards [eventually_ne_atTop m] with n hn
      exact fun e ↦ hn (hi (singleton_injective e.symm))
    exact Eventually.of_forall (not_exists.mp h)
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [hne A, hne Aᶜ] with n hn hn'
  have h : ¬(A = {i n} ∨ A = {i n}ᶜ) := not_or.mpr
    ⟨hn, fun e ↦ hn' (by rw [e, compl_compl])⟩
  simp only [shift, ite_eq_right h]

/-- A single shift avoids countably many specified coordinates. -/
private theorem exists_shift {T : Set (Set I)} (ht : T.Countable) :
    ∃ j, ∀ x : Cube, ∀ A ∈ T, shift j x A = x A := by
  let f (i : I) : Set I := {i}
  let g (i : I) : Set I := {i}ᶜ
  have hf : Function.Injective f := singleton_injective
  have hg : Function.Injective g := fun _ _ e ↦ hf (compl_injective e)
  have hsmall := (ht.preimage hf).union (ht.preimage hg)
  obtain ⟨j, hj⟩ := ultra.nonempty_of_mem
    (mem_ultra_of_countable_compl (s := (f ⁻¹' T ∪ g ⁻¹' T)ᶜ) (by rwa [compl_compl]))
  refine ⟨j, fun x A hA ↦ ?_⟩
  have h : ¬(A = {j} ∨ A = {j}ᶜ) := by
    rintro (rfl | rfl)
    · exact hj (Or.inl hA)
    · exact hj (Or.inr hA)
  simp only [shift, ite_eq_right h]

/-- Sequentially continuous binary functions on any subspace containing every point
with a defective pair of complementary coordinates extend to the whole product. -/
theorem exists_continuous_extension_of_bad
    (hfull : ∀ {f : Cube → Bool}, SeqContinuous f → Continuous f)
    {S : Set Cube} (hS : {x | Bad x} ⊆ S) {f : S → Bool}
    (hf : ∀ (u : ℕ → S) (x : S), (∀ n, Bad (u n).val) → Tendsto u atTop (𝓝 x) →
      Tendsto (f ∘ u) atTop (𝓝 (f x))) :
    ∃ g : Cube → Bool, Continuous g ∧ ∀ x : S, g x.val = f x := by
  let p (j : I) (x : Cube) : S := ⟨shift j x, hS (shift_bad _ _)⟩
  have hcont (j) : Continuous (f ∘ p j) := by
    apply hfull
    intro u x hu
    have hp : Continuous (p j) := (continuous_shift j).subtype_mk _
    exact hf (p j ∘ u) (p j x) (fun _ ↦ shift_bad _ _) (hp.seqContinuous hu)
  obtain ⟨k, -⟩ := ultra.nonempty_of_mem univ_mem
  let i (n : ℕ) : I := (k.1, n)
  have hi : Function.Injective i := fun _ _ e ↦ congrArg Prod.snd e
  choose T hT hdep using fun n ↦ finite_support (hcont (i n))
  obtain ⟨j, hj⟩ := exists_shift (countable_iUnion fun n ↦ (hT n).countable)
  refine ⟨f ∘ p j, hcont j, fun x ↦ ?_⟩
  have ht (y : S) : Tendsto (fun n ↦ f (p (i n) y.val)) atTop (𝓝 (f y)) :=
    hf (fun n ↦ p (i n) y.val) y (fun _ ↦ shift_bad _ _)
      (tendsto_subtype_rng.mpr (tendsto_shift hi y.val))
  exact tendsto_nhds_unique_of_eventuallyEq (ht (p j x.val)) (ht x)
    (Eventually.of_forall fun n ↦ hdep n _ _ fun A hA ↦ hj x.val A (mem_iUnion.mpr ⟨n, hA⟩))

/-- A sequentially continuous binary map on a subspace containing all the
defective points extends to a continuous binary map on the cube. -/
theorem exists_continuous_extension
    (hfull : ∀ {f : Cube → Bool}, SeqContinuous f → Continuous f)
    {S : Set Cube} (hS : {x | Bad x} ⊆ S) {f : S → Bool} (hf : SeqContinuous f) :
    ∃ g : Cube → Bool, Continuous g ∧ ∀ x : S, g x.val = f x :=
  exists_continuous_extension_of_bad hfull hS fun _ _ _ hu ↦ hf hu

open Classical in
/-- The point coding the fixed uniform ultrafilter. -/
def centre : Cube := fun A ↦ decide (A ∈ ultra)

open Classical in
/-- The point coding the principal ultrafilter at one index. -/
def mark (i : I) : Cube := fun A ↦ decide (i ∈ A)

/-- Evaluating the uniform ultrafilter. -/
@[simp] theorem centre_eq_true (A : Set I) : centre A = true ↔ A ∈ ultra := by simp [centre]

/-- Evaluating a principal ultrafilter. -/
@[simp] theorem mark_eq_true (i : I) (A : Set I) : mark i A = true ↔ i ∈ A := by simp [mark]

/-- The centre satisfies the complementary pair condition. -/
theorem not_bad_centre : ¬Bad centre := by
  rintro ⟨A, h⟩
  have hh : centre A = true ↔ centre Aᶜ = true := by rw [h]
  simp [Ultrafilter.compl_mem_iff_notMem] at hh

/-- The marked points satisfy the complementary pair condition. -/
theorem not_bad_mark (i : I) : ¬Bad (mark i) := by
  rintro ⟨A, h⟩
  have hh : mark i A = true ↔ mark i Aᶜ = true := by rw [h]
  simp at hh

/-- No principal point equals the centre. -/
theorem mark_ne_centre (i : I) : mark i ≠ centre := by
  intro h
  have hi := (mark_eq_true i {i}).mpr rfl
  rw [h, centre_eq_true] at hi
  exact notMem_ultra_of_countable (countable_singleton i) hi

/-- The marked points are distinct. -/
theorem mark_injective : Function.Injective mark := by
  intro i j h
  have hi := (mark_eq_true i {i}).mpr rfl
  rw [h, mark_eq_true] at hi
  exact hi.symm

/-- Along the uniform ultrafilter the principal points converge to the centre. -/
theorem tendsto_mark : Tendsto mark (ultra : Filter I) (𝓝 centre) := by
  apply tendsto_pi_nhds.mpr
  intro A
  apply tendsto_nhds_of_eventually_eq
  rcases ultra.mem_or_compl_mem A with h | h
  · filter_upwards [show A ∈ (ultra : Filter I) from h] with i hi
    rw [(mark_eq_true _ _).mpr hi, (centre_eq_true _).mpr h]
  · filter_upwards [show Aᶜ ∈ (ultra : Filter I) from h] with i hi
    have hi' : i ∉ A := hi
    simp [mark, centre, hi', ultra.compl_mem_iff_notMem.mp h]

end TopologyByExample.SequentialBridge
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SparseTwin035
section _Consolidated_003

/-!
# `TopologyByExample.Theorems.SparseTwin035`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWThetaDim
section _Consolidated_001

/-!
# Covering dimension of finite graphs

Choose one member of a finite open cover at each vertex and remove the vertex from
the other members. Shrink the resulting cover independently on each closed edge.
The shrunk covers automatically agree at the vertices, so they glue.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.CWComplexes.FinGraph

/-- A finite multigraph, allowing loops and isolated vertices, has dimension at most one. -/
theorem dimAtMostOneSpace (G : FinGraph) : DimAtMostOneSpace G.Space := by
  classical
  constructor
  intro m U hU hcov
  have hv : ∀ v : G.V, ∃ j, Space.vtx v ∈ U j :=
    fun v ↦ mem_iUnion.mp (hcov.symm ▸ mem_univ _)
  choose label hlabel using hv
  let A (j : Fin m) := U j \ Space.vtx '' {v : G.V | label v ≠ j}
  have hA : ∀ j, IsOpen (A j) := fun j ↦
    (hU j).sdiff ((Set.toFinite _).image _).isClosed
  have hAvert (v : G.V) (j : Fin m) : Space.vtx v ∈ A j ↔ label v = j := by
    simp only [A, mem_sdiff, mem_image, mem_ofPred_eq, Space.vtx.injEq, exists_eq_right,
      not_not, and_iff_right_iff_imp]
    rintro rfl
    exact hlabel v
  have hAcov : ⋃ j, A j = univ := by
    apply eq_univ_of_forall
    rintro (v | ⟨e, r⟩)
    · exact mem_iUnion.mpr ⟨label v, (hAvert v _).mpr rfl⟩
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (show Space.edgePt e r ∈ ⋃ j, U j from
        hcov.symm ▸ mem_univ _)
      exact mem_iUnion.mpr ⟨j, hj, by simp⟩
  have href (e : G.E) := PolishSpaces.unitInterval_dimAtMostOne.out m
    (fun j ↦ G.edge e ⁻¹' A j) (fun j ↦ (hA j).preimage (continuous_edge e))
    (by rw [← preimage_iUnion, hAcov, preimage_univ])
  choose W hWo hWs hWc hWd using href
  have hvertex (e : G.E) (t : I) (v : G.V) (ht : G.edge e t = Space.vtx v) (j : Fin m) :
      t ∈ W e j ↔ label v = j := by
    have h (k : Fin m) (hk : t ∈ W e k) : label v = k := by
      apply (hAvert v k).mp
      rw [← ht]
      exact hWs e k hk
    refine ⟨h j, fun hj ↦ ?_⟩
    obtain ⟨k, hk⟩ := mem_iUnion.mp (show t ∈ ⋃ k, W e k by rw [hWc]; trivial)
    rwa [← hj, h k hk]
  let V (j : Fin m) : Set G.Space := {x | match x with
    | .vtx v => label v = j
    | .edgePt e r => (⟨r.val, r.property.1.le, r.property.2.le⟩ : I) ∈ W e j}
  have hglue (e : G.E) (j : Fin m) : G.edge e ⁻¹' V j = W e j := by
    ext t
    rw [mem_preimage]
    rcases unitInterval_cases t with rfl | rfl | ⟨h0, h1⟩
    · rw [edge_zero]
      exact (hvertex e 0 _ (edge_zero e) j).symm
    · rw [edge_one]
      exact (hvertex e 1 _ (edge_one e) j).symm
    · rw [edge_of_mem_Ioo e h0 h1]
      rfl
  refine ⟨V, fun j ↦ (isOpen_iff _).mpr fun e ↦ by rw [hglue]; exact hWo e j, ?_, ?_, ?_⟩
  · intro j x hx
    cases x with
    | vtx v =>
      change label v = j at hx
      exact hx ▸ hlabel v
    | edgePt e r =>
      let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      have ht : G.edge e t ∈ A j := hWs e j (show t ∈ W e j from hx)
      rw [edge_of_mem_Ioo e r.property.1 r.property.2] at ht
      exact ht.1
  · apply eq_univ_of_forall
    intro x
    cases x with
    | vtx v => exact mem_iUnion.mpr ⟨label v, rfl⟩
    | edgePt e r =>
      let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp (show t ∈ ⋃ j, W e j by rw [hWc]; trivial)
      exact mem_iUnion.mpr ⟨j, hj⟩
  · intro x
    cases x with
    | vtx v =>
      change {j | label v = j}.ncard ≤ _
      simp [eq_comm]
    | edgePt e r => exact hWd e ⟨r.val, r.property.1.le, r.property.2.le⟩

end TopologyByExample.CWComplexes.FinGraph

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWTwinCells
section _Consolidated_002

/-!
# The CW structure of a finite multigraph

The vertices are the zero-cells and the directed edges give characteristic maps of
the one-cells. Their endpoints may coincide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.CWComplexes.FinGraph

variable {G : FinGraph}

private def vertexCell (v : G.V) : PartialEquiv (Fin 0 → ℝ) G.Space where
  toFun _ := Space.vtx v
  invFun _ := 0
  source := ball 0 1
  target := {Space.vtx v}
  map_source' _ _ := rfl
  map_target' _ _ := by simp
  left_inv' _ _ := Subsingleton.elim _ _
  right_inv' _ hx := hx.symm

private def edgeParam (v : Fin 1 → ℝ) : I :=
  projIcc (0 : ℝ) 1 zero_le_one ((v 0 + 1) / 2)

private lemma edgeParam_mem {v : Fin 1 → ℝ} (h : v ∈ ball 0 1) :
    0 < (edgeParam v).val ∧ (edgeParam v).val < 1 ∧ (edgeParam v).val = (v 0 + 1) / 2 := by
  rw [mem_ball, dist_zero_right] at h
  obtain ⟨hl, hr⟩ := abs_lt.mp (show |v 0| < 1 from (norm_le_pi_norm v 0).trans_lt h)
  have hm : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  rw [edgeParam, projIcc_of_mem zero_le_one hm]
  exact ⟨by dsimp; linarith, by dsimp; linarith, rfl⟩

private def edgeCell (e : G.E) : PartialEquiv (Fin 1 → ℝ) G.Space where
  toFun v := G.edge e (edgeParam v)
  invFun
    | .vtx _ => 0
    | .edgePt _ r => fun _ ↦ 2 * r.val - 1
  source := ball 0 1
  target := G.openEdge e
  map_source' _ hv := by
    obtain ⟨h₀, h₁, _⟩ := edgeParam_mem hv
    exact ⟨_, edge_of_mem_Ioo e h₀ h₁⟩
  map_target' := by
    rintro _ ⟨r, rfl⟩
    rw [mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
    intro _
    exact abs_lt.mpr ⟨by linarith [r.property.1], by linarith [r.property.2]⟩
  left_inv' v hv := by
    obtain ⟨h₀, h₁, he⟩ := edgeParam_mem hv
    rw [edge_of_mem_Ioo e h₀ h₁]
    ext i
    rw [Fin.eq_zero i]
    change 2 * (edgeParam v).val - 1 = v 0
    linarith
  right_inv' := by
    rintro _ ⟨r, rfl⟩
    change G.edge e (projIcc _ _ _ ((2 * r.val - 1 + 1) / 2)) = _
    rw [show (2 * r.val - 1 + 1) / 2 = r.val by ring,
      projIcc_of_mem zero_le_one (Ioo_subset_Icc_self r.property)]
    exact edge_of_mem_Ioo e r.property.1 r.property.2

private lemma continuousOn_edgeCell_symm (e : G.E) :
    ContinuousOn (edgeCell e).symm (G.openEdge e) := by
  rw [continuousOn_open_iff (isOpen_openEdge e)]
  intro W hW
  rw [isOpen_iff]
  intro f
  have heq : G.edge f ⁻¹' (G.openEdge e ∩ (edgeCell e).symm ⁻¹' W) =
      (G.edge f ⁻¹' G.openEdge e) ∩ (fun t : I ↦ fun _ : Fin 1 ↦ 2 * t.val - 1) ⁻¹' W := by
    ext t
    simp only [mem_preimage, mem_inter_iff]
    apply and_congr_right
    rintro ⟨r, hr⟩
    rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
    · rw [edge_zero] at hr
      exact nomatch hr
    · rw [edge_one] at hr
      exact nomatch hr
    · rw [edge_of_mem_Ioo f h₀ h₁]
      rfl
  rw [heq]
  exact ((isOpen_openEdge e).preimage (continuous_edge f)).inter
    (hW.preimage (continuous_pi fun _ ↦
      (continuous_const.mul continuous_subtypeVal).sub continuous_const))

private def cells (G : FinGraph) : ℕ → Type
  | 0 => G.V
  | 1 => G.E
  | _ + 2 => PEmpty

private def characteristic (G : FinGraph) :
    (n : ℕ) → cells G n → PartialEquiv (Fin n → ℝ) G.Space
  | 0 => vertexCell
  | 1 => edgeCell
  | _ + 2 => fun i ↦ i.elim

private lemma boundary_edge (e : G.E) {v : Fin 1 → ℝ} (hv : v ∈ sphere 0 1) :
    ∃ w : G.V, Space.vtx w = edgeCell e v := by
  rw [mem_sphere, dist_zero_right] at hv
  have hv₀ : |v 0| = 1 := by
    rw [← hv]
    refine le_antisymm (norm_le_pi_norm v 0) ?_
    rw [pi_norm_le_iff_of_nonneg (abs_nonneg _)]
    intro j
    rw [Fin.eq_zero j]
    rfl
  change ∃ w : G.V, Space.vtx w = G.edge e (projIcc _ _ _ ((v 0 + 1) / 2))
  rcases (abs_eq zero_le_one).mp hv₀ with h | h
  · rw [show (v 0 + 1) / 2 = 1 by linarith, projIcc_right]
    exact ⟨_, (edge_one e).symm⟩
  · rw [show (v 0 + 1) / 2 = 0 by linarith, projIcc_left]
    exact ⟨_, (edge_zero e).symm⟩

private lemma source_characteristic (n : ℕ) (c : cells G n) :
    (characteristic G n c).source = ball 0 1 := by
  rcases n with _ | _ | n
  · rfl
  · rfl
  · exact c.elim

private lemma unique_cell (n m : ℕ) (c : cells G n) (d : cells G m) (x : G.Space)
    (hc : x ∈ (characteristic G n c).target) (hd : x ∈ (characteristic G m d).target) :
    (⟨n, c⟩ : Σ k, cells G k) = ⟨m, d⟩ := by
  rcases n with _ | _ | n <;> rcases m with _ | _ | m
  · change x = Space.vtx c at hc
    change x = Space.vtx d at hd
    exact congrArg (Sigma.mk 0) (Space.vtx.inj (hc.symm.trans hd))
  · obtain ⟨r, hr⟩ := hd
    change x = Space.vtx c at hc
    rw [hc] at hr
    exact nomatch hr
  · exact d.elim
  · obtain ⟨r, hr⟩ := hc
    change x = Space.vtx d at hd
    rw [hd] at hr
    exact nomatch hr
  · obtain ⟨r, hr⟩ := hc
    obtain ⟨s, hs⟩ := hd
    exact congrArg (Sigma.mk 1) (Space.edgePt.inj (hr.symm.trans hs)).1
  · exact d.elim
  all_goals exact c.elim

/-- Every finite multigraph, including graphs with loops and isolated vertices, has
a CW realization with one cell for each vertex and one for each edge. -/
theorem markedVertices (G : FinGraph) :
    ∃ c : Topology.CWComplex (univ : Set G.Space), ∀ u : G.V, ∃ i, c.map 0 i 0 = Space.vtx u := by
  refine ⟨Topology.CWComplex.mkFinite univ (cells G) (characteristic G)
    ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_, fun u ↦ ⟨u, rfl⟩⟩
  · filter_upwards [eventually_ge_atTop 2] with n hn
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
    rw [Nat.add_comm]
    exact inferInstanceAs (IsEmpty PEmpty)
  · rintro (_ | _ | n)
    · exact inferInstanceAs (Finite G.V)
    · exact inferInstanceAs (Finite G.E)
    · exact inferInstanceAs (Finite PEmpty)
  · exact source_characteristic
  · rintro (_ | _ | n) c
    · exact continuousOn_const
    · exact ((continuous_edge (G := G) c).comp (continuous_projIcc.comp
        (((continuous_apply 0).add continuous_const).div_const 2))).continuousOn
    · exact c.elim
  · rintro (_ | _ | n) c
    · exact continuousOn_const
    · exact continuousOn_edgeCell_symm (G := G) c
    · exact c.elim
  · rintro ⟨n, c⟩ _ ⟨m, d⟩ _ hne
    dsimp only [Function.onFun]
    rw [Set.disjoint_left]
    rintro x ⟨v, hv, hx⟩ ⟨w, hw, hy⟩
    apply hne
    apply unique_cell n m c d x
    · rw [← hx]
      exact (characteristic G n c).map_source ((source_characteristic n c).symm ▸ hv)
    · rw [← hy]
      exact (characteristic G m d).map_source ((source_characteristic m d).symm ▸ hw)
  · rintro (_ | _ | n) c v hv
    · rw [mem_sphere, dist_zero_right, show v = 0 from Subsingleton.elim _ _, norm_zero] at hv
      exact (zero_ne_one hv).elim
    · obtain ⟨w, hw⟩ := boundary_edge (G := G) c hv
      exact mem_iUnion.mpr ⟨0, mem_iUnion.mpr ⟨Nat.zero_lt_one,
        mem_iUnion.mpr ⟨w, 0, by simp, hw⟩⟩⟩
    · exact c.elim
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    cases x with
    | vtx v => exact ⟨0, v, 0, by simp, rfl⟩
    | edgePt e r =>
      have hx : Space.edgePt e r ∈ (edgeCell (G := G) e).target := ⟨r, rfl⟩
      exact ⟨1, e, _, ball_subset_closedBall ((edgeCell e).map_target hx),
        (edgeCell e).right_inv hx⟩

/-- The realization of every finite multigraph is a CW-complex. -/
theorem cwComplexSpace (G : FinGraph) : CWComplexSpace G.Space :=
  ⟨inferInstance, ⟨G.markedVertices.choose⟩⟩

end TopologyByExample.CWComplexes.FinGraph

end
end _Consolidated_002

end _Consolidated_003

-- Source: TopologyByExample.Theorems.SwingleComposants
section _Consolidated_004

/-!
# A Cantor family of distinct composants

In a second countable indecomposable continuum the composant equivalence relation
is a countable union of closed relations. A binary tree of open sets gives, at
level $n$, distinct nodes whose closures avoid the first $n$ relations.
Compactness then supplies a representative on each branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal Function

namespace TopologyByExample.Swingle

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [SecondCountableTopology X] [PreconnectedSpace X] [Nontrivial X]

omit [PreconnectedSpace X] [Nontrivial X] in
private theorem closed_piece_relation (U : countableBasis X) :
    IsClosed {p : X × X | p.2 ∈ composantPiece p.1 U} := by
  let F : Set X := U.valᶜ
  have hF : IsClosed F := (isOpen_of_mem_countableBasis U.property).isClosed_compl
  let : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
  let D : Set (F × F) := {p | ConnectedComponents.mk p.1 = ConnectedComponents.mk p.2}
  have hD : IsClosed D := isClosed_eq (ConnectedComponents.continuous_coe.comp continuous_fst)
    (ConnectedComponents.continuous_coe.comp continuous_snd)
  let f : F × F → X × X := Prod.map Subtype.val Subtype.val
  have he : f '' D = {p : X × X | p.2 ∈ composantPiece p.1 U} := by
    ext ⟨x, y⟩
    constructor
    · rintro ⟨⟨a, b⟩, hab, heq⟩
      change ((a : X), (b : X)) = (x, y) at heq
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj heq
      change (b : X) ∈ connectedComponentIn F a.val
      rw [connectedComponentIn_eq_image a.property]
      exact ⟨b, (ConnectedComponents.coe_eq_coe.mp hab) ▸ mem_connectedComponent, rfl⟩
    · intro hy
      change y ∈ connectedComponentIn F x at hy
      have hx : x ∈ F := by
        by_contra hn
        simp [connectedComponentIn_eq_empty hn] at hy
      rw [connectedComponentIn_eq_image hx] at hy
      obtain ⟨b, hb, rfl⟩ := hy
      exact ⟨(⟨x, hx⟩, b), ConnectedComponents.coe_eq_coe.mpr (connectedComponent_eq hb), rfl⟩
  rw [← he]
  exact (hD.isCompact.image (continuous_subtypeVal.prodMap continuous_subtypeVal)).isClosed

private structure Region (X : Type) [TopologicalSpace X] where
  val : Set X
  opened : IsOpen val
  inhabited : val.Nonempty

private def Region.shrink (u : Region X) : Region X :=
  let h := isCompact_singleton.exists_isOpen_closure_subset
    (u.opened.mem_nhdsSet.mpr (singleton_subset_iff.mpr u.inhabited.choose_spec))
  ⟨h.choose, h.choose_spec.1, ⟨_, h.choose_spec.2.1 (mem_singleton u.inhabited.choose)⟩⟩

omit [SecondCountableTopology X] [PreconnectedSpace X] [Nontrivial X] in
private theorem Region.closure_shrink (u : Region X) : closure u.shrink.val ⊆ u.val := by
  exact (isCompact_singleton.exists_isOpen_closure_subset
    (u.opened.mem_nhdsSet.mpr (singleton_subset_iff.mpr u.inhabited.choose_spec))).choose_spec.2.2

omit [Nontrivial X] in
private theorem refine_pairs (hX : IndecomposableSpace X) {ι : Type} [Finite ι]
    (R : Set (X × X)) (hRc : IsClosed R) (hR : ∀ p ∈ R, p.2 ∈ composant p.1)
    (u : ι → Region X) :
    ∃ v : ι → Region X, (∀ i, closure (v i).val ⊆ (u i).val) ∧
      ∀ i j, i ≠ j → ∀ x ∈ closure (v i).val, ∀ y ∈ closure (v j).val, (x, y) ∉ R := by
  classical
  let := Fintype.ofFinite ι
  let pairs := {p : ι × ι // p.1 ≠ p.2}
  have step (s : Finset pairs) : ∃ w : ι → Region X, (∀ i, (w i).val ⊆ (u i).val) ∧
      ∀ p ∈ s, ∀ x ∈ (w p.val.1).val, ∀ y ∈ (w p.val.2).val, (x, y) ∉ R := by
    induction s using Finset.induction_on with
    | empty => exact ⟨u, fun _ ↦ Subset.rfl, by simp⟩
    | @insert p s _ ih =>
      obtain ⟨w, hwu, hs⟩ := ih
      let i := p.val.1
      let j := p.val.2
      have hij : i ≠ j := p.property
      obtain ⟨x, hx⟩ := (w i).inhabited
      obtain ⟨y, hy, hyx⟩ := hX.exists_new_composant (countable_singleton x)
        (w j).opened (w j).inhabited
      have hp : (x, y) ∈ Rᶜ := fun hr ↦ hyx x (mem_singleton _) (hR _ hr)
      obtain ⟨A, B, hA, hB, hxA, hyB, hAB⟩ := isOpen_prod_iff.mp hRc.isOpen_compl x y hp
      let w' (k : ι) : Region X := if k = i then
        ⟨(w i).val ∩ A, (w i).opened.inter hA, x, hx, hxA⟩ else if k = j then
        ⟨(w j).val ∩ B, (w j).opened.inter hB, y, hy, hyB⟩ else w k
      have hw' (k) : (w' k).val ⊆ (w k).val := by
        by_cases h : k = i
        · subst k; simp [w']
        by_cases h' : k = j
        · subst k; simp [w', h]
        simp [w', h, h']
      refine ⟨w', fun k ↦ (hw' k).trans (hwu k), ?_⟩
      intro q hq a ha b hb
      rcases Finset.mem_insert.mp hq with rfl | hq
      · apply hAB
        exact ⟨(show a ∈ (w i).val ∩ A from by simpa [w', i] using ha).2,
          (show b ∈ (w j).val ∩ B from by simpa [w', j, Ne.symm hij] using hb).2⟩
      · exact hs q hq a (hw' _ ha) b (hw' _ hb)
  obtain ⟨w, hw, hs⟩ := step Finset.univ
  exact ⟨fun i ↦ (w i).shrink, fun i ↦ (w i).closure_shrink.trans (hw i),
    fun i j hij x hx y hy ↦ hs ⟨(i, j), hij⟩ (Finset.mem_univ _) x
      ((w i).closure_shrink hx) y ((w j).closure_shrink hy)⟩

private abbrev Node (n : ℕ) := Fin n → Bool

private def relations (e : ℕ → countableBasis X) (n : ℕ) : Set (X × X) :=
  ⋃ k ∈ Finset.range (n + 1), {p | p.2 ∈ composantPiece p.1 (e k)}

omit [Nontrivial X] in
private theorem level_step (hX : IndecomposableSpace X) (e : ℕ → countableBasis X) (n : ℕ)
    (u : Node n → Region X) :
    ∃ v : Node (n + 1) → Region X,
      (∀ i, closure (v i).val ⊆ (u (i ∘ Fin.castSucc)).val) ∧
      ∀ i j, i ≠ j → ∀ x ∈ closure (v i).val, ∀ y ∈ closure (v j).val,
        (x, y) ∉ relations e n := by
  apply refine_pairs hX (relations e n)
  · exact isClosed_biUnion_finset fun i _ ↦ closed_piece_relation (e i)
  · intro p hp
    obtain ⟨k, hk⟩ := mem_iUnion.mp hp
    obtain ⟨_, hk⟩ := mem_iUnion.mp hk
    rw [composant_eq_iUnion]
    exact mem_iUnion.mpr ⟨e k, hk⟩

private def level (hX : IndecomposableSpace X) (e : ℕ → countableBasis X) :
    (n : ℕ) → Node n → Region X
  | 0 => fun _ ↦ ⟨univ, isOpen_univ, univ_nonempty⟩
  | n + 1 => (level_step hX e n (level hX e n)).choose

private def res (b : ℕ → Bool) (n : ℕ) : Node n := fun i ↦ b i

private def branch (hX : IndecomposableSpace X) (e : ℕ → countableBasis X) (b : ℕ → Bool) :
    Set X := ⋂ n, closure (level hX e n (res b n)).val

private theorem branch_nonempty (hX : IndecomposableSpace X) (e : ℕ → countableBasis X)
    (b : ℕ → Bool) : (branch hX e b).Nonempty := by
  apply IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
  · intro n
    exact ((level_step hX e n (level hX e n)).choose_spec.1 (res b (n + 1))).trans subset_closure
  · exact fun n ↦ (level hX e n (res b n)).inhabited.mono subset_closure
  · exact isClosed_closure.isCompact
  · exact fun _ ↦ isClosed_closure

/-- A second countable nondegenerate indecomposable continuum has at least continuum many
distinct composants. -/
theorem continuum_le_composants (hX : IndecomposableSpace X) : 𝔠 ≤ #hX.Composants := by
  classical
  have basis_ne : Nonempty (countableBasis X) := by
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    obtain ⟨U, hU, _, _⟩ := (isBasis_countableBasis X).mem_nhds_iff.mp
      (Filter.univ_mem : Set.univ ∈ 𝓝 x)
    exact ⟨⟨U, hU⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (countableBasis X)
  let bpoint (b : ℕ → Bool) : X := (branch_nonempty hX e b).choose
  let f (b : ℕ → Bool) : hX.Composants := Quotient.mk _ (bpoint b)
  have hinj : Injective f := by
    intro b c hbc
    by_contra hne
    obtain ⟨k, hk⟩ := Function.ne_iff.mp hne
    have hm : bpoint c ∈ composant (bpoint b) := Quotient.exact hbc
    rw [composant_eq_iUnion] at hm
    obtain ⟨U, hU⟩ := mem_iUnion.mp hm
    obtain ⟨i, rfl⟩ := he U
    let n := max k i
    have hn : res b (n + 1) ≠ res c (n + 1) := by
      intro heq
      exact hk (congrFun heq ⟨k, Nat.lt_succ_of_le (le_max_left _ _)⟩)
    have hb (a : ℕ → Bool) : bpoint a ∈ closure (level hX e (n + 1) (res a (n + 1))).val :=
      mem_iInter.mp (branch_nonempty hX e a).choose_spec (n + 1)
    apply (level_step hX e n (level hX e n)).choose_spec.2 _ _ hn _ (hb b) _ (hb c)
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨Finset.mem_range.mpr
      (Nat.lt_succ_of_le (le_max_right _ _)), hU⟩⟩
  simpa using Cardinal.mk_le_of_injective hinj

end TopologyByExample.Swingle
end
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.MillerVerticalFibres
section _Consolidated_005

/-!
# Literal vertical fibres and open strips in the planar continuum

Every Cantor coordinate supports the full closed vertical interval in the
actual carrier. Points of a fibre are joined by an explicit vertical path
and therefore belong to the same composant. Open horizontal Cantor sets
times the open vertical interval give actual open subsets of the carrier.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.MillerPlane

/-- The retained vertical height interval in the literal plane strip. -/
abbrev VerticalHeight := Icc (-1 : ℝ) 1

/-- Every literal Cantor-strip point belongs to the actual plane carrier. -/
theorem mem_carrier_vertical (x : cantorSet) (y : VerticalHeight) :
    ((x : ℝ), (y : ℝ)) ∈ carrier := by
  have h : ((x : ℝ), (y : ℝ)) ∈ carrier ∩ (Icc (0 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1) := by
    rw [carrier_inter_rectangle]
    exact ⟨x.property, y.property⟩
  exact h.1

/-- A literal vertical point, regarded as an element of the actual continuum. -/
def verticalPoint (x : cantorSet) (y : VerticalHeight) : carrier :=
  ⟨((x : ℝ), (y : ℝ)), mem_carrier_vertical x y⟩

/-- Literal strip coordinates depend continuously on both coordinates. -/
theorem continuous_verticalPoint :
    Continuous (fun p : cantorSet × VerticalHeight ↦ verticalPoint p.1 p.2) := by
  apply Continuous.subtype_mk
  exact (continuous_subtypeVal.comp continuous_fst).prodMk
    (continuous_subtypeVal.comp continuous_snd)

/-- Any point of the carrier in the retained vertical band has a Cantor horizontal coordinate. -/
theorem fst_mem_cantorSet {p : ℝ × ℝ} (hp : p ∈ carrier)
    (hy : p.2 ∈ Icc (-1 : ℝ) 1) : p.1 ∈ cantorSet := by
  obtain ⟨q, rfl⟩ := hp
  have hq := middle_time_of_image_band q hy
  rw [parameterMap_of_middle hq]
  exact (MillerCantor.coordinateHomeomorph q.1).property

/-- The explicit vertical path between any two points of one literal fibre. -/
def verticalPath (x : cantorSet) (y z : VerticalHeight) :
    Path (verticalPoint x y) (verticalPoint x z) where
  toFun t := verticalPoint x ⟨(1 - (t : ℝ)) * (y : ℝ) + (t : ℝ) * (z : ℝ), by
    have ht := t.property
    have hy₁ := y.property.1
    have hy₂ := y.property.2
    have hz₁ := z.property.1
    have hz₂ := z.property.2
    constructor
    · nlinarith [mul_nonneg (sub_nonneg.mpr ht.2) (show 0 ≤ (y : ℝ) + 1 by linarith),
        mul_nonneg ht.1 (show 0 ≤ (z : ℝ) + 1 by linarith)]
    · nlinarith [mul_nonneg (sub_nonneg.mpr ht.2) (show 0 ≤ 1 - (y : ℝ) by linarith),
        mul_nonneg ht.1 (show 0 ≤ 1 - (z : ℝ) by linarith)]⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    fun_prop
  source' := by apply Subtype.ext; simp [verticalPoint]
  target' := by apply Subtype.ext; simp [verticalPoint]

/-- Entire vertical fibres lie in one actual composant. -/
theorem verticalPoint_mem_composant (x : cantorSet) (y z : VerticalHeight) :
    verticalPoint x z ∈ composant (verticalPoint x y) :=
  indecomposable_carrier.path_mem_composant (verticalPath x y z)

/-- A composant meeting one point of a vertical fibre contains every point of that fibre. -/
theorem vertical_fibre_saturated {p : carrier} {x : cantorSet} {y : VerticalHeight}
    (hy : verticalPoint x y ∈ composant p) (z : VerticalHeight) :
    verticalPoint x z ∈ composant p :=
  indecomposable_carrier.mem_composant_trans hy (verticalPoint_mem_composant x y z)

/-- An open Cantor set times the open height interval gives an open subset of the carrier. -/
theorem isOpen_verticalStrip {U : Set cantorSet} (hU : IsOpen U) :
    IsOpen ((fun p : cantorSet × VerticalHeight ↦ verticalPoint p.1 p.2) ''
      (U ×ˢ {y : VerticalHeight | (y : ℝ) ∈ Ioo (-1 : ℝ) 1})) := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  have he : (fun p : cantorSet × VerticalHeight ↦ verticalPoint p.1 p.2) ''
      ((Subtype.val ⁻¹' V) ×ˢ {y : VerticalHeight | (y : ℝ) ∈ Ioo (-1 : ℝ) 1}) =
      {p : carrier | p.val.1 ∈ V ∧ p.val.2 ∈ Ioo (-1 : ℝ) 1} := by
    ext p
    constructor
    · rintro ⟨⟨x, y⟩, ⟨hx, hy⟩, rfl⟩
      exact ⟨hx, hy⟩
    · rintro ⟨hx, hy⟩
      have hC := fst_mem_cantorSet p.property ⟨hy.1.le, hy.2.le⟩
      refine ⟨(⟨p.val.1, hC⟩, ⟨p.val.2, ⟨hy.1.le, hy.2.le⟩⟩), ⟨hx, hy⟩, ?_⟩
      exact Subtype.ext (Prod.eta p.val)
  rw [he]
  exact (hV.preimage (continuous_fst.comp continuous_subtypeVal)).inter
    (isOpen_Ioo.preimage (continuous_snd.comp continuous_subtypeVal))

end TopologyByExample.MillerPlane
end
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.MillerWideConnected
section _Consolidated_006

/-!
# Wide connectedness from countable composant intersections

A widely connected space is preconnected and every nondegenerate connected
subset is dense. A connected subset of a compact Hausdorff space whose
intersection with each composant is countable has this property. Nontrivial
widely connected T1 spaces remain connected after removal of one point and
therefore have no dispersion point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every nondegenerate connected subset of a widely connected space is dense. -/
class WidelyConnectedSpace (X : Type*) [TopologicalSpace X] : Prop
    extends PreconnectedSpace X where
  /-- The density requirement applies only to sets with at least two points. -/
  dense_of_preconnected : ∀ S : Set X, IsPreconnected S → ¬S.Subsingleton → Dense S

variable {X : Type*} [TopologicalSpace X]

/-- Countable intersections with composants force a nondegenerate connected subset to be dense. -/
theorem dense_of_countable_composant_intersections [CompactSpace X] [T2Space X]
    {M S : Set X} (hM : ∀ x : X, (M ∩ composant x).Countable)
    (hSM : S ⊆ M) (hS : IsPreconnected S) (hSn : ¬S.Subsingleton) : Dense S := by
  rw [dense_iff_closure_eq]
  by_contra hproper
  obtain ⟨x, hx, y, hy, hxy⟩ := Set.not_subsingleton_iff.mp hSn
  have hsub : S ⊆ M ∩ composant x := by
    intro z hz
    exact ⟨hSM hz, closure S, isClosed_closure.isCompact, hS.closure, hproper,
      subset_closure hx, subset_closure hz⟩
  exact hxy ((hM x).isTotallyDisconnected S hsub hS hx hy)

/-- A connected subspace meeting each composant countably is widely connected. -/
theorem widelyConnectedSpace_of_countable_composant_intersections
    [CompactSpace X] [T2Space X] {M : Set X} (hMc : IsPreconnected M)
    (hM : ∀ x : X, (M ∩ composant x).Countable) : WidelyConnectedSpace M where
  isPreconnected_univ := (isPreconnected_iff_preconnectedSpace.mp hMc).isPreconnected_univ
  dense_of_preconnected S hS hSn := by
    apply IsInducing.subtypeVal.dense_iff.mpr
    have hnon : ¬(Subtype.val '' S : Set X).Subsingleton := by
      intro hs
      apply hSn
      intro x hx y hy
      exact Subtype.ext (hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
    have hd := dense_of_countable_composant_intersections hM
      (show (Subtype.val '' S : Set X) ⊆ M from by rintro _ ⟨x, _, rfl⟩; exact x.property)
      (hS.image Subtype.val continuous_subtypeVal.continuousOn) hnon
    exact fun x ↦ hd x.val

/-- Removing one point from a widely connected T1 space leaves a connected set. -/
theorem WidelyConnectedSpace.isPreconnected_puncture [T1Space X] [WidelyConnectedSpace X]
    (p : X) : IsPreconnected ({p}ᶜ : Set X) := by
  rw [isPreconnected_closed_iff]
  intro U V hU hV hcover hUne hVne
  by_contra hdis
  obtain ⟨u, hup, hu⟩ := hUne
  obtain ⟨v, hvp, hv⟩ := hVne
  have huv : ∀ x ∈ U ∩ V, x = p := by
    intro x hx
    by_contra hxp
    exact hdis ⟨x, hxp, hx⟩
  have hcov : insert p U ∪ insert p V = (univ : Set X) := by
    apply eq_univ_of_forall
    intro x
    by_cases hxp : x = p
    · exact Or.inl (Or.inl hxp)
    · exact (hcover hxp).imp Or.inr Or.inr
  have hinter : (insert p U ∩ insert p V).Subsingleton := by
    intro x hx y hy
    have hpoint (z : X) (hz : z ∈ insert p U ∩ insert p V) : z = p := by
      rcases hz.1 with he | hu'
      · exact he
      rcases hz.2 with he | hv'
      · exact he
      exact huv z ⟨hu', hv'⟩
    exact (hpoint x hx).trans (hpoint y hy).symm
  have hconn : IsPreconnected (insert p U) :=
    isPreconnected_left_of_closed_cover (isClosed_singleton.union hU)
      (isClosed_singleton.union hV) hcov
      hinter.isPreconnected
  have hnon : ¬(insert p U).Subsingleton := fun hs ↦
    hup (hs (Or.inr hu) (Or.inl rfl))
  have hd := WidelyConnectedSpace.dense_of_preconnected (insert p U) hconn hnon
  have hUc : IsClosed (insert p U) := isClosed_singleton.union hU
  have hvU : v ∈ insert p U := hUc.closure_eq ▸ hd v
  rcases hvU with he | hvU
  · exact hvp he
  · exact hvp (huv v ⟨hvU, hv⟩)

/-- A nontrivial widely connected T1 space has no dispersion point. -/
theorem WidelyConnectedSpace.not_hasDispersionPoint [T1Space X] [Nontrivial X]
    [WidelyConnectedSpace X] : ¬HasDispersionPoint X := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  have hsub := hp _ subset_rfl (WidelyConnectedSpace.isPreconnected_puncture p)
  have hfin : (univ : Set X).Finite := (hsub.finite.insert p).subset (by
    intro x _
    by_cases hx : x = p
    · exact Or.inl hx
    · exact Or.inr hx)
  have hall := isPreconnected_univ.isDiscrete_iff_subsingleton.mp hfin.isDiscrete
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  exact hxy (hall (mem_univ x) (mem_univ y))

end TopologyByExample
end
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.LocalParovicenko
section _Consolidated_007

/-!
# Local forms of the Parovičenko interior condition

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.SpecialPoints

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A G-delta through a P-point is a neighborhood of that point. -/
theorem IsPPoint.mem_nhds_of_isGδ {p : X} (hp : IsPPoint p) {S : Set X}
    (hS : IsGδ S) (hpS : p ∈ S) : S ∈ 𝓝 p := by
  let : CountableInterFilter (𝓝 p) := hp
  obtain ⟨U, hU, he⟩ := isGδ_iff_eq_iInter_nat.mp hS
  rw [he] at hpS ⊢
  exact countable_iInter_mem.mpr fun n ↦ (hU n).mem_nhds (mem_iInter.mp hpS n)

/-- The P-point property passes to any subspace containing the point. -/
theorem IsPPoint.of_isInducing {f : X → Y} (hf : IsInducing f) {p : X}
    (hp : IsPPoint (f p)) : IsPPoint p := by
  let : CountableInterFilter (𝓝 (f p)) := hp
  change CountableInterFilter (𝓝 p)
  rw [hf.nhds_eq_comap]
  infer_instance

end TopologyByExample.SpecialPoints
namespace TopologyByExample.ClopenPatterns

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open embeddings carry G-delta sets to G-delta sets. -/
theorem isGδ_image_of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    {S : Set X} (hS : IsGδ S) : IsGδ (f '' S) := by
  obtain ⟨U, hU, he⟩ := isGδ_iff_eq_iInter_nat.mp hS
  have hei : f '' S = ⋂ n, f '' U n := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact mem_iInter.mpr fun n ↦ mem_image_of_mem f (mem_iInter.mp (he ▸ hx) n)
    · intro hy
      obtain ⟨x, _, hxy⟩ := mem_iInter.mp hy 0
      refine ⟨x, ?_, hxy⟩
      rw [he]
      apply mem_iInter.mpr
      intro n
      obtain ⟨z, hz, hzy⟩ := mem_iInter.mp hy n
      have hzx : z = x := hf.injective (hzy.trans hxy.symm)
      exact hzx ▸ hz
  rw [hei]
  exact IsGδ.iInter_of_isOpen fun n ↦ hf.isOpenMap _ (hU n)

/-- The infinite-interior G-delta condition passes to open subspaces. -/
theorem InfiniteGdeltaInterior.of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    (hY : InfiniteGdeltaInterior Y) : InfiniteGdeltaInterior X := by
  intro S hS hn
  have hi := hY (f '' S) (isGδ_image_of_isOpenEmbedding hf hS) (hn.image f)
  have hs : interior (f '' S) ⊆ f '' interior S := by
    intro y hy
    obtain ⟨x, _, rfl⟩ := interior_subset hy
    refine ⟨x, ?_, rfl⟩
    have hm := preimage_interior_subset_interior_preimage hf.continuous hy
    simpa only [preimage_image_eq _ hf.injective] using hm
  exact (hi.mono hs).of_image

/-- An open embedding transfers an infinite interior into the ambient interior. -/
theorem InfiniteGdeltaInterior.interior_of_openEmbedding {f : X → Y}
    (hf : IsOpenEmbedding f) (hX : InfiniteGdeltaInterior X) {S : Set Y}
    (hS : IsGδ S) (hn : (f ⁻¹' S).Nonempty) : (interior S).Infinite := by
  have hi := hX (f ⁻¹' S) (hS.preimage hf.continuous) hn
  apply (hi.image hf.injective.injOn).mono
  exact (hf.isOpenMap.image_interior_subset _).trans (interior_mono (image_preimage_subset f S))

/-- A space with local Parovičenko neighborhoods away from a P-point has the
infinite-interior property when that point has infinite neighborhoods. -/
theorem infiniteGdeltaInterior_of_local {p : X} (hp : SpecialPoints.IsPPoint p)
    (hinf : ∀ O : Set X, O ∈ 𝓝 p → O.Infinite)
    (hloc : ∀ x : X, x ≠ p → ∃ (Y : Type u) (_ : TopologicalSpace Y) (f : Y → X),
      IsOpenEmbedding f ∧ InfiniteGdeltaInterior Y ∧ x ∈ range f) : InfiniteGdeltaInterior X := by
  intro S hS hn
  obtain ⟨x, hx⟩ := hn
  by_cases hxp : x = p
  · subst x
    exact hinf (interior S) (interior_mem_nhds.mpr (hp.mem_nhds_of_isGδ hS hx))
  · obtain ⟨Y, _, f, hf, hY, y, hy⟩ := hloc x hxp
    apply hY.interior_of_openEmbedding hf hS
    exact ⟨y, by change f y ∈ S; rw [hy]; exact hx⟩

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The weight upper bound passes to any induced subspace. -/
theorem WeightAtMost.of_isInducing {κ : Cardinal} {f : X → Y}
    (hf : IsInducing f) (hY : WeightAtMost Y κ) : WeightAtMost X κ := by
  obtain ⟨B, hB, hc⟩ := hY
  exact ⟨(preimage f) '' B, hf.isTopologicalBasis hB, mk_image_le.trans hc⟩

end TopologyByExample.ClopenPatterns
end

end _Consolidated_007
