/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.BranchLogRoot
public import Mathlib.Topology.Instances.CantorSet
public import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.TinyBundle002`

Antichain bundle of 8 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.OrdConnectedCofinal
section _Consolidated_001

/-!
# Countable cofinal sets in order-connected subsets

`TopologyByExample.firstCountableTopology_of_countable_cofinal` shows that a linear order is first
countable in its order topology when every `Set.Iio a` has a countable cofinal subset and every
`Set.Ioi a` has a countable coinitial subset. This file shows that these hypotheses are inherited
by order-connected subsets, and that they hold trivially in a countable linear order.

## Main statements

* `TopologyByExample.exists_countable_cofinal_Iio_of_countable`,
  `TopologyByExample.exists_countable_coinitial_Ioi_of_countable`: the hypotheses hold in a
  countable linear order (for instance `Bool`).
* `TopologyByExample.OrdConnected.exists_countable_cofinal_Iio`,
  `TopologyByExample.OrdConnected.exists_countable_coinitial_Ioi`: they pass to order-connected
  subsets.
* `TopologyByExample.OrdConnected.firstCountableTopology`: an order-connected subset of such a
  linear order is first countable in its own order topology.

## Tags

order topology, first countable, cofinal, order-connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {α : Type*} [LinearOrder α]

/-- In a countable linear order, each `Set.Iio a` is a countable cofinal subset of itself. -/
theorem exists_countable_cofinal_Iio_of_countable [Countable α] (a : α) :
    ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c :=
  ⟨Iio a, subset_rfl, to_countable _, fun b hb ↦ ⟨b, hb, le_rfl⟩⟩

/-- In a countable linear order, each `Set.Ioi a` is a countable coinitial subset of itself. -/
theorem exists_countable_coinitial_Ioi_of_countable [Countable α] (a : α) :
    ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b :=
  ⟨Ioi a, subset_rfl, to_countable _, fun b hb ↦ ⟨b, hb, le_rfl⟩⟩

namespace OrdConnected

variable {s : Set α} [s.OrdConnected]

/-- If every `Set.Iio a` in `α` has a countable cofinal subset, then so does every `Set.Iio a` in
an order-connected subset of `α`. -/
theorem exists_countable_cofinal_Iio
    (h : ∀ a : α, ∃ t ⊆ Iio a, t.Countable ∧ ∀ b < a, ∃ c ∈ t, b ≤ c) (a : s) :
    ∃ t ⊆ Iio a, t.Countable ∧ ∀ b < a, ∃ c ∈ t, b ≤ c := by
  obtain ⟨t, hta, htc, ht⟩ := h a
  refine ⟨Subtype.val ⁻¹' t, fun c hc ↦ hta hc, htc.preimage Subtype.val_injective,
    fun b hb ↦ ?_⟩
  obtain ⟨c, hct, hbc⟩ := ht b hb
  exact ⟨⟨c, Set.OrdConnected.out ‹_› b.property a.property ⟨hbc, (hta hct).le⟩⟩, hct, hbc⟩

/-- If every `Set.Ioi a` in `α` has a countable coinitial subset, then so does every `Set.Ioi a`
in an order-connected subset of `α`. -/
theorem exists_countable_coinitial_Ioi
    (h : ∀ a : α, ∃ t ⊆ Ioi a, t.Countable ∧ ∀ b > a, ∃ c ∈ t, c ≤ b) (a : s) :
    ∃ t ⊆ Ioi a, t.Countable ∧ ∀ b > a, ∃ c ∈ t, c ≤ b := by
  obtain ⟨t, hta, htc, ht⟩ := h a
  refine ⟨Subtype.val ⁻¹' t, fun c hc ↦ hta hc, htc.preimage Subtype.val_injective,
    fun b hb ↦ ?_⟩
  obtain ⟨c, hct, hcb⟩ := ht b hb
  exact ⟨⟨c, Set.OrdConnected.out ‹_› a.property b.property ⟨(hta hct).le, hcb⟩⟩, hct, hcb⟩

/-- An order-connected subset `s` of a linear order in which every `Set.Iio a` has a countable
cofinal subset and every `Set.Ioi a` a countable coinitial subset is first countable in its own
order topology. -/
theorem firstCountableTopology [TopologicalSpace s] [OrderTopology s]
    (hl : ∀ a : α, ∃ t ⊆ Iio a, t.Countable ∧ ∀ b < a, ∃ c ∈ t, b ≤ c)
    (hr : ∀ a : α, ∃ t ⊆ Ioi a, t.Countable ∧ ∀ b > a, ∃ c ∈ t, c ≤ b) :
    FirstCountableTopology s :=
  firstCountableTopology_of_countable_cofinal (exists_countable_cofinal_Iio hl)
    (exists_countable_coinitial_Ioi hr)

end OrdConnected

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PolishSmallContinuum
section _Consolidated_002

/-!
# Small connected sets through points of continua

Boundary bumping gives a nondegenerate connected set through each point of a
nondegenerate continuum inside any prescribed neighbourhood of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.PolishSpaces

/-- Every neighbourhood of a point on a nondegenerate compact connected set
contains a nondegenerate connected set through that point. -/
theorem exists_small_preconnected {X : Type*} [TopologicalSpace X] [T2Space X]
    {K U : Set X} {x : X} (hK : IsCompact K) (hc : IsConnected K) (hn : ¬ K.Subsingleton)
    (hx : x ∈ K) (hU : U ∈ 𝓝 x) :
    ∃ S ⊆ U, x ∈ S ∧ IsPreconnected S ∧ ¬ S.Subsingleton := by
  by_cases h : K ⊆ interior U
  · exact ⟨K, h.trans interior_subset, hx, hc.isPreconnected, hn⟩
  obtain ⟨z, hzK, hzU⟩ := not_subset.mp h
  have hd : Disjoint (K \ interior U) {x} :=
    disjoint_singleton_right.mpr fun hx' ↦ hx'.2 (mem_interior_iff_mem_nhds.mpr hU)
  obtain ⟨V, W, hV, hW, hKV, hxW, hVW⟩ := SeparatedNhds.of_isCompact_isCompact
    (hK.diff isOpen_interior) isCompact_singleton hd
  have hx' : x ∈ K \ V := ⟨hx, hVW.notMem_of_mem_right (hxW rfl)⟩
  obtain ⟨y, hy, hyV⟩ := connectedComponentIn_diff_inter_closure_nonempty hc.isPreconnected
    hK hV ⟨z, hzK, hKV ⟨hzK, hzU⟩⟩ hx'
  refine ⟨connectedComponentIn (K \ V) x, (connectedComponentIn_subset _ _).trans ?_,
    mem_connectedComponentIn hx', isPreconnected_connectedComponentIn, fun hs ↦ ?_⟩
  · exact fun a ha ↦ interior_subset (by_contra fun haU ↦ ha.2 (hKV ⟨ha.1, haU⟩))
  · exact (hVW.closure_left hW).notMem_of_mem_left hyV
      (hs (mem_connectedComponentIn hx') hy ▸ hxW rfl)

end TopologyByExample.PolishSpaces
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PlaneChainCharts
section _Consolidated_003

/-!
# Plane charts for finite-chain refinements

A continuous real function can be drawn as the horizontal coordinate of a
plane homeomorphism. The second coordinate records the original parameter,
so repeated horizontal traversals do not cause self-intersections. The chart
fixes both endpoints when the function does.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set NNReal

namespace TopologyByExample.PseudoArcChains

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Transport an open chain by a homeomorphism. -/
def OpenChain.map (C : OpenChain X) (h : X ≃ₜ Y) : OpenChain Y where
  length := C.length
  length_pos := C.length_pos
  link i := h '' C.link i
  isOpen_link i := h.isOpenMap _ (C.isOpen_link i)
  inter_nonempty i j := by
    rw [← image_inter h.injective, image_nonempty]
    exact C.inter_nonempty i j

/-- Transport commutes with the union of a chain. -/
theorem OpenChain.support_map (C : OpenChain X) (h : X ≃ₜ Y) :
    (C.map h).support = h '' C.support := by
  simp only [support, map, image_iUnion]

/-- Successive transports agree with transport by the composite homeomorphism. -/
theorem OpenChain.map_map {Z : Type*} [TopologicalSpace Z]
    (C : OpenChain X) (h : X ≃ₜ Y) (g : Y ≃ₜ Z) :
    (C.map h).map g = C.map (h.trans g) := by
  cases C
  simp only [map]
  congr 1
  funext i
  exact image_image g h _

/-- Homeomorphisms preserve closure refinement. -/
theorem OpenChain.ClosureRefines.map {D C : OpenChain X}
    (hDC : D.ClosureRefines C) (h : X ≃ₜ Y) : (D.map h).ClosureRefines (C.map h) := by
  intro j
  obtain ⟨i, hi⟩ := hDC j
  refine ⟨i, ?_⟩
  change closure (h '' D.link j) ⊆ h '' C.link i
  rw [← h.image_closure]
  exact image_mono hi

/-- Lipschitz charts transfer strict mesh bounds with a positive constant. -/
theorem OpenChain.HasMesh.map {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    {C : OpenChain X} {ε : ℝ} (hmesh : C.HasMesh ε) (h : X ≃ₜ Y)
    {K : ℝ≥0} (hK : 0 < K) (hlip : LipschitzWith K h) :
    (C.map h).HasMesh (K * ε) := by
  rintro i _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  exact (hlip.dist_le_mul x y).trans_lt
    (mul_lt_mul_of_pos_left (hmesh i x hx y hy) (by exact_mod_cast hK))

/-- A plane chart that realizes a prescribed horizontal traversal. -/
def traversalChart (p : ℝ → ℝ) (hp : Continuous p) (ε : ℝ) (hε : ε ≠ 0) :
    (ℝ × ℝ) ≃ₜ (ℝ × ℝ) where
  toFun z := (p z.1 + z.2, ε * (z.1 - p z.1 - z.2))
  invFun z := (z.1 + z.2 / ε, z.1 - p (z.1 + z.2 / ε))
  left_inv := by
    rintro ⟨t, s⟩
    have ht : p t + s + ε * (t - p t - s) / ε = t := by
      field_simp
      ring
    simp only [ht, Prod.mk.injEq]
    exact ⟨trivial, by ring⟩
  right_inv := by
    rintro ⟨x, y⟩
    apply Prod.ext
    · dsimp only
      ring
    · dsimp only
      field_simp
      ring
  continuous_toFun := ((hp.comp continuous_fst).add continuous_snd).prodMk
    (continuous_const.mul ((continuous_fst.sub (hp.comp continuous_fst)).sub continuous_snd))
  continuous_invFun := (continuous_fst.add (continuous_snd.div_const ε)).prodMk
    (continuous_fst.sub (hp.comp (continuous_fst.add (continuous_snd.div_const ε))))

/-- A traversal fixing zero gives a chart fixing the left endpoint. -/
@[simp] theorem traversalChart_zero (p : ℝ → ℝ) (hp : Continuous p)
    {ε : ℝ} (hε : ε ≠ 0) (hp₀ : p 0 = 0) :
    traversalChart p hp ε hε (0, 0) = (0, 0) := by
  simp only [traversalChart, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, hp₀, add_zero,
      sub_self, mul_zero]

/-- A traversal fixing one gives a chart fixing the right endpoint. -/
@[simp] theorem traversalChart_one (p : ℝ → ℝ) (hp : Continuous p)
    {ε : ℝ} (hε : ε ≠ 0) (hp₁ : p 1 = 1) :
    traversalChart p hp ε hε (1, 0) = (1, 0) := by
  simp only [traversalChart, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, hp₁, add_zero,
      sub_self, mul_zero]

/-- The central arc of the chart follows the given traversal horizontally. -/
theorem traversalChart_axis (p : ℝ → ℝ) (hp : Continuous p)
    {ε : ℝ} (hε : ε ≠ 0) (t : ℝ) :
    traversalChart p hp ε hε (t, 0) = (p t, ε * (t - p t)) := by
  simp only [traversalChart, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, add_zero, sub_zero]

/-- A Lipschitz horizontal traversal yields a Lipschitz plane chart. -/
theorem lipschitz_traversalChart (p : ℝ → ℝ) (hp : Continuous p)
    {K : ℝ≥0} (hK : LipschitzWith K p) {ε : ℝ} (hε : ε ≠ 0) :
    LipschitzWith (max (K + 1) (‖ε‖₊ * (1 + K + 1))) (traversalChart p hp ε hε) := by
  have hfirst : LipschitzWith K (fun z : ℝ × ℝ ↦ p z.1) := by
    simpa only [mul_one, Function.comp_def] using hK.comp LipschitzWith.prod_fst
  have hx := hfirst.add LipschitzWith.prod_snd
  have hy := (lipschitzWith_smul ε).comp
    ((LipschitzWith.prod_fst.sub hfirst).sub LipschitzWith.prod_snd)
  exact hx.prodMk hy

/-- A bounded traversal gives a thin tube around the unit interval. -/
theorem traversalChart_mem_tube (p : ℝ → ℝ) (hp : Continuous p)
    {ε η t s : ℝ} (hε : 0 < ε) (ht : t ∈ Icc (0 : ℝ) 1)
    (hpt : p t ∈ Icc (0 : ℝ) 1) (hs : |s| < η) :
    let z := traversalChart p hp ε hε.ne' (t, s)
    z.1 ∈ Ioo (-η) (1 + η) ∧ |z.2| < ε * (1 + η) := by
  dsimp only [traversalChart, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk]
  have hs' := abs_lt.mp hs
  constructor
  · constructor <;> linarith [ht.1, ht.2, hpt.1, hpt.2, hs'.1, hs'.2]
  · rw [abs_mul, abs_of_pos hε]
    apply mul_lt_mul_of_pos_left _ hε
    apply abs_lt.mpr
    constructor <;> linarith [ht.1, ht.2, hpt.1, hpt.2, hs'.1, hs'.2]

end TopologyByExample.PseudoArcChains
end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.SparseTwin020
section _Consolidated_004

/-!
# `TopologyByExample.Theorems.SparseTwin020`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BaireRealEmbedding
section _Consolidated_001

/-!
# An explicit real embedding of Baire space

Each natural number is encoded by the binary sequence with exactly that
coordinate true. This embeds the discrete naturals in Cantor space. Applying
the encoding coordinatewise and using the canonical countable-power Cantor
homeomorphism embeds Baire space into the real Cantor set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

/-- A natural number encoded by its singleton characteristic sequence. -/
def singletonCode (n k : ℕ) : Bool := decide (n = k)

/-- The singleton characteristic sequences embed the discrete naturals. -/
theorem isEmbedding_singletonCode : IsEmbedding singletonCode := by
  have hi : Function.Injective singletonCode := by
    intro n m h
    have he := congrFun h n
    have hmn : m = n := by simpa only [singletonCode, decide_true, decide_eq_true_eq] using he.symm
    exact hmn.symm
  refine ⟨isInducing_iff_nhds.mpr (fun n ↦ ?_), hi⟩
  apply le_antisymm
  · have hc : Continuous singletonCode := continuous_of_discreteTopology
    exact (hc.tendsto n).le_comap
  · rw [nhds_discrete ℕ]
    apply le_pure_iff.mpr
    apply mem_comap.mpr
    refine ⟨{u : ℕ → Bool | u n = true}, ?_, ?_⟩
    · have ho : IsOpen {u : ℕ → Bool | u n = true} :=
        (isOpen_discrete ({true} : Set Bool)).preimage
          (show Continuous (fun u : ℕ → Bool ↦ u n) from continuous_apply n)
      exact ho.mem_nhds (by simp [singletonCode])
    · intro m hm
      simpa only [singletonCode, mem_preimage, mem_ofPred_eq, decide_eq_true_eq,
        mem_singleton_iff] using hm

/-- The concrete map of Baire space into the real Cantor set. -/
def baireReal (f : ℕ → ℕ) : ℝ :=
  (cantorSetHomeomorphNatToBool.symm
    (cantorSpaceHomeomorphNatToCantorSpace.symm (fun n ↦ singletonCode (f n)))).val

/-- The concrete Baire-space code is a topological embedding into the reals. -/
theorem isEmbedding_baireReal : IsEmbedding baireReal := by
  exact IsEmbedding.subtypeVal.comp (cantorSetHomeomorphNatToBool.symm.isEmbedding.comp
    (cantorSpaceHomeomorphNatToCantorSpace.symm.isEmbedding.comp
      (IsEmbedding.piMap (fun _ : ℕ ↦ isEmbedding_singletonCode))))

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CantorSupport
section _Consolidated_002

/-!
# Compact finite-support cores of Cantor space

The binary sequences with at most n true coordinates form a closed compact
set. All finite-support sequences form a countable set. Truncating a binary
sequence produces a point in one of these compact cores, with the original
finite prefix unchanged. These are the compact cores used in the actual
finite-power scale construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

/-- The natural coordinates at which a binary sequence is true. -/
def support (x : ℕ → Bool) : Set ℕ := {n | x n = true}

/-- All finite-support binary sequences. -/
def finiteSupport : Set (ℕ → Bool) := {x | (support x).Finite}

/-- The finite-support binary sequences form a countable set. -/
theorem countable_finiteSupport : finiteSupport.Countable := by
  classical
  let code (x : finiteSupport) := x.property.toFinset
  have hi : Function.Injective code := by
    intro x y h
    apply Subtype.ext
    funext n
    have he : (x.val n = true) ↔ (y.val n = true) := by
      change n ∈ support x.val ↔ n ∈ support y.val
      rw [← Finite.mem_toFinset, ← Finite.mem_toFinset]
      exact Finset.ext_iff.mp h n
    cases hx : x.val n <;> cases hy : y.val n <;> simp_all
  exact hi.countable

/-- A binary sequence has at most n true coordinates if all finite subsets of its support do. -/
def supportBound (n : ℕ) : Set (ℕ → Bool) :=
  {x | ∀ F : Finset ℕ, (↑F : Set ℕ) ⊆ support x → F.card ≤ n}

/-- A uniform finite bound on the support forces the support to be finite. -/
theorem supportBound_subset_finiteSupport (n : ℕ) : supportBound n ⊆ finiteSupport := by
  intro x hx
  by_contra h
  obtain ⟨F, hF, hc⟩ := (show (support x).Infinite from h).exists_subset_card_eq (n + 1)
  have hle := hx F hF
  rw [hc] at hle
  exact Nat.not_succ_le_self _ hle

/-- The compact cores increase with their support bound. -/
theorem supportBound_mono : Monotone supportBound := by
  intro n m h x hx F hF
  exact (hx F hF).trans h

/-- Every finite-support sequence belongs to some compact core. -/
theorem finiteSupport_eq_iUnion_supportBound : finiteSupport = ⋃ n, supportBound n := by
  classical
  apply Subset.antisymm
  · intro x hx
    refine mem_iUnion.mpr ⟨hx.toFinset.card, ?_⟩
    intro F hF
    exact Finset.card_le_card fun k hk ↦ hx.mem_toFinset.mpr (hF hk)
  · exact iUnion_subset supportBound_subset_finiteSupport

/-- A finite bound on the number of true coordinates is a closed condition. -/
theorem isClosed_supportBound (n : ℕ) : IsClosed (supportBound n) := by
  classical
  have he : supportBound n = ⋂ F : Finset ℕ, ⋂ (_ : n < F.card),
      (⋂ k ∈ F, {x : ℕ → Bool | x k = true})ᶜ := by
    ext x
    simp only [supportBound, mem_ofPred_eq, mem_iInter, mem_compl_iff]
    constructor
    · intro h F hlt htrue
      exact (not_lt_of_ge (h F htrue)) hlt
    · intro h F htrue
      exact le_of_not_gt fun hlt ↦ h F hlt htrue
  rw [he]
  apply isClosed_iInter
  intro F
  apply isClosed_iInter
  intro _
  apply IsOpen.isClosed_compl
  exact isOpen_biInter_finset fun k _ ↦
    (isOpen_discrete ({true} : Set Bool)).preimage
      (show Continuous (fun x : ℕ → Bool ↦ x k) from continuous_apply k)

/-- Each finite-support core is compact in Cantor space. -/
theorem isCompact_supportBound (n : ℕ) : IsCompact (supportBound n) :=
  (isClosed_supportBound n).isCompact

/-- A binary sequence truncated to a finite initial segment. -/
def truncate (x : ℕ → Bool) (m : ℕ) : ℕ → Bool := fun k ↦ if k < m then x k else false

/-- Truncation retains the prescribed finite prefix. -/
theorem truncate_apply_of_lt (x : ℕ → Bool) {k m : ℕ} (h : k < m) : truncate x m k = x k :=
  ite_eq_left h

/-- The support of a truncation is the finite set of true coordinates before the cutoff. -/
theorem support_truncate (x : ℕ → Bool) (m : ℕ) :
    support (truncate x m) = ↑((Finset.range m).filter fun k ↦ x k = true) := by
  ext k
  simp only [support, truncate, mem_ofPred_eq, Finset.mem_coe, Finset.mem_filter,
    Finset.mem_range]
  split_ifs <;> simp_all

/-- Every truncation has finite support. -/
theorem truncate_mem_finiteSupport (x : ℕ → Bool) (m : ℕ) : truncate x m ∈ finiteSupport := by
  change (support (truncate x m)).Finite
  rw [support_truncate]
  exact Finset.finite_toSet _

/-- Counting the true coordinates before a cutoff places the truncation in the compact core. -/
theorem truncate_mem_supportBound {x : ℕ → Bool} {m n : ℕ}
    (h : ((Finset.range m).filter fun k ↦ x k = true).card ≤ n) :
    truncate x m ∈ supportBound n := by
  intro F hF
  rw [support_truncate] at hF
  exact (Finset.card_le_card hF).trans h

end TopologyByExample.ScaleSets

end
end _Consolidated_002

end _Consolidated_004

-- Source: TopologyByExample.Theorems.SparseTwin040
section _Consolidated_005

/-!
# `TopologyByExample.Theorems.SparseTwin040`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClopenHomeomorphism
section _Consolidated_001

/-!
# Recovering a homeomorphism from clopen patterns

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A family containing every clopen set distinguishes points. -/
theorem signature_injective [ZeroDimensionalSpace X] [T1Space X]
    {A : ι → Clopens X} (hA : Function.Surjective A) : Function.Injective (signature A) := by
  classical
  intro x y he
  by_contra hxy
  obtain ⟨U, hU, hxU, hUy⟩ := exists_isClopen_mem_of_isOpen
    (isClosed_singleton (x := y)).isOpen_compl hxy
  obtain ⟨i, hi⟩ := hA ⟨U, hU⟩
  have h := congrFun he i
  have hx : x ∈ A i := by simpa only [hi, Clopens.mem_mk] using hxU
  have hy : y ∉ A i := by
    intro hy
    exact hUy (by simpa only [hi, Clopens.mem_mk] using hy) rfl
  simp only [signature, hx, decide_true, hy, decide_false, Bool.true_eq_false] at h

/-- A map respecting all target clopen coordinates is continuous. -/
theorem continuous_of_signature [ZeroDimensionalSpace Y]
    {A : ι → Clopens X} {B : ι → Clopens Y} (hB : Function.Surjective B)
    {f : X → Y} (hf : ∀ x, signature B (f x) = signature A x) : Continuous f := by
  classical
  apply isTopologicalBasis_isClopen.continuous_iff.mpr
  intro U hU
  obtain ⟨i, hi⟩ := hB ⟨U, hU⟩
  have he : f ⁻¹' U = (A i : Set X) := by
    ext x
    have h := congrFun (hf x) i
    simpa only [mem_preimage, SetLike.mem_coe, signature, hi, Clopens.mem_mk,
        decide_eq_decide] using h
  rw [he]
  exact (A i).isOpen

/-- Exhaustive matching clopen patterns determine a homeomorphism preserving every signature. -/
theorem SamePatterns.exists_homeomorph_signature [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    (hA : Function.Surjective A) (hB : Function.Surjective B) :
    ∃ e : X ≃ₜ Y, ∀ x, signature B (e x) = signature A x := by
  classical
  choose f hf using h.exists_signature
  have hi : Function.Injective f := by
    intro x z hxz
    apply signature_injective hA
    rw [← hf x, ← hf z, hxz]
  have hs : Function.Surjective f := by
    intro y
    obtain ⟨x, hx⟩ := h.symm.exists_signature y
    refine ⟨x, signature_injective hB ?_⟩
    exact (hf x).trans hx
  have hc : Continuous f := continuous_of_signature hB hf
  exact ⟨(Equiv.ofBijective f ⟨hi, hs⟩).toHomeomorphOfContinuousClosed hc hc.isClosedMap, hf⟩

/-- Equivalent finite clopen patterns, exhaustive on both sides, determine a homeomorphism. -/
theorem SamePatterns.nonempty_homeomorph [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T2Space X] [T2Space Y]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    (hA : Function.Surjective A) (hB : Function.Surjective B) : Nonempty (X ≃ₜ Y) := by
  obtain ⟨e, _⟩ := h.exists_homeomorph_signature hA hB
  exact ⟨e⟩

end TopologyByExample.ClopenPatterns

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableClopenExtension
section _Consolidated_002

/-!
# The countable clopen extension step

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Separation of disjoint countable unions of clopen sets by one clopen set. -/
def CountableSeparation (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B : ℕ → Clopens X,
    Disjoint (⋃ n, (A n : Set X)) (⋃ n, (B n : Set X)) →
    ∃ C : Clopens X, (⋃ n, (A n : Set X)) ⊆ C ∧ (⋃ n, (B n : Set X)) ⊆ (C : Set X)ᶜ

/-- Every nonempty G-delta has infinite interior. -/
def InfiniteGdeltaInterior (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ s : Set X, IsGδ s → s.Nonempty → (interior s).Infinite

/-- Countable separation applies to any inhabited countable index type. -/
theorem CountableSeparation.indexed (h : CountableSeparation X)
    [Countable ι] [Nonempty ι] (A B : ι → Clopens X)
    (hd : Disjoint (⋃ i, (A i : Set X)) (⋃ i, (B i : Set X))) :
    ∃ C : Clopens X, (⋃ i, (A i : Set X)) ⊆ C ∧ (⋃ i, (B i : Set X)) ⊆ (C : Set X)ᶜ := by
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  have ha : (⋃ n, (A (e n) : Set X)) = ⋃ i, (A i : Set X) := he.iUnion_comp (fun i ↦ (A i : Set X))
  have hb : (⋃ n, (B (e n) : Set X)) = ⋃ i, (B i : Set X) := he.iUnion_comp (fun i ↦ (B i : Set X))
  obtain ⟨C, hc, hd⟩ := h (A ∘ e) (B ∘ e) (by simpa only [Function.comp_apply, ha, hb] using hd)
  exact ⟨C, by simpa only [Function.comp_apply, ha] using hc,
    by simpa only [Function.comp_apply, hb] using hd⟩

/-- Infinite interior contains two disjoint nonempty clopen sets. -/
theorem exists_two_clopens [ZeroDimensionalSpace X] [T1Space X]
    {s : Set X} (hs : (interior s).Infinite) :
    ∃ D E : Clopens X, (D : Set X).Nonempty ∧ (E : Set X).Nonempty ∧
      Disjoint (D : Set X) E ∧ (D : Set X) ⊆ s ∧ (E : Set X) ⊆ s := by
  obtain ⟨x, hx, y, hy, hxy⟩ := hs.nontrivial
  obtain ⟨D, hD, hxD, hDs⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_interior.inter (isClosed_singleton (x := y)).isOpen_compl) ⟨hx, hxy⟩
  have hyD : y ∉ D := fun h ↦ (hDs h).2 rfl
  obtain ⟨E, hE, hyE, hEs⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_interior.inter hD.compl.isOpen) ⟨hy, hyD⟩
  refine ⟨⟨D, hD⟩, ⟨E, hE⟩, ⟨x, hxD⟩, ⟨y, hyE⟩,
    disjoint_left.mpr (fun z hz hze ↦ (hEs hze).2 hz), ?_, ?_⟩
  · exact fun _ hz ↦ interior_subset (hDs hz).1
  · exact fun _ hz ↦ interior_subset (hEs hz).1

/-- Simultaneously split the interiors of all nonempty countable signature fibres.
Different fibres are disjoint, so all left choices avoid all right choices. -/
theorem exists_fibre_splitting [ZeroDimensionalSpace X] [T1Space X] [Countable ι]
    (hG : InfiniteGdeltaInterior X) (A : ι → Clopens X) :
    ∃ D E : (ι → Bool) → Clopens X,
      (∀ t, (D t : Set X) ⊆ fibre A t ∧ (E t : Set X) ⊆ fibre A t) ∧
      (∀ t, (fibre A t).Nonempty → (D t : Set X).Nonempty ∧ (E t : Set X).Nonempty) ∧
      ∀ t u, Disjoint (D t : Set X) (E u) := by
  classical
  have hex (t : ι → Bool) : ∃ D E : Clopens X,
      (D : Set X) ⊆ fibre A t ∧ (E : Set X) ⊆ fibre A t ∧
      ((fibre A t).Nonempty → (D : Set X).Nonempty ∧ (E : Set X).Nonempty) ∧
      Disjoint (D : Set X) E := by
    by_cases ht : (fibre A t).Nonempty
    · obtain ⟨D, E, hD, hE, hd, hDt, hEt⟩ :=
        exists_two_clopens (hG _ (isGδ_fibre A t) ht)
      exact ⟨D, E, hDt, hEt, fun _ ↦ ⟨hD, hE⟩, hd⟩
    · exact ⟨⊥, ⊥, empty_subset _, empty_subset _, fun h ↦ (ht h).elim, disjoint_bot_left⟩
  choose D E hD hE hn hd using hex
  refine ⟨D, E, fun t ↦ ⟨hD t, hE t⟩, hn, ?_⟩
  intro t u
  by_cases htu : t = u
  · subst u; exact hd t
  · apply disjoint_left.mpr
    intro x hx hy
    exact htu ((hD t hx).symm.trans (hE u hy))

/-- A clopen set can be added to one side of a countable pattern equivalence,
preserving exactly which old finite patterns meet it and its complement. -/
theorem exists_matching_clopen [CompactSpace Y] [ZeroDimensionalSpace Y] [T1Space Y]
    [Countable ι] (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B) (U : Clopens X) :
    ∃ V : Clopens Y, ∀ s : Finset (ι × Bool),
      ((cell A s ∩ (U : Set X)).Nonempty ↔ (cell B s ∩ (V : Set Y)).Nonempty) ∧
      ((cell A s ∩ (U : Set X)ᶜ).Nonempty ↔ (cell B s ∩ (V : Set Y)ᶜ).Nonempty) := by
  classical
  obtain ⟨D, E, hDE, hne, hdis⟩ := exists_fibre_splitting hG B
  let pos (s : Finset (ι × Bool)) : Prop := (cell A s ∩ (U : Set X)).Nonempty
  let neg (s : Finset (ι × Bool)) : Prop := (cell A s ∩ (U : Set X)ᶜ).Nonempty
  let lw (s : Finset (ι × Bool)) : Clopens Y :=
    if hs : pos s then D (signature A hs.choose) else ⊥
  let rw (s : Finset (ι × Bool)) : Clopens Y :=
    if hs : neg s then E (signature A hs.choose) else ⊥
  let lf (s : Finset (ι × Bool)) : Clopens Y :=
    if neg s then ⊥ else ⟨cell B s, isClopen_cell B s⟩
  let rf (s : Finset (ι × Bool)) : Clopens Y :=
    if pos s then ⊥ else ⟨cell B s, isClopen_cell B s⟩
  have hlw (s) : (lw s : Set Y) ⊆ cell B s := by
    dsimp only [lw]
    split_ifs with hs
    · intro y hy
      exact (mem_cell_of_signature_eq (hDE _ |>.1 hy) s).mpr hs.choose_spec.1
    · exact empty_subset _
  have hrw (s) : (rw s : Set Y) ⊆ cell B s := by
    dsimp only [rw]
    split_ifs with hs
    · intro y hy
      exact (mem_cell_of_signature_eq (hDE _ |>.2 hy) s).mpr hs.choose_spec.1
    · exact empty_subset _
  have hlwn (s) (hs : pos s) : (lw s : Set Y).Nonempty := by
    dsimp [lw]; rw [dite_eq_left hs]
    exact (hne _ (h.exists_signature hs.choose)).1
  have hrwn (s) (hs : neg s) : (rw s : Set Y).Nonempty := by
    dsimp [rw]; rw [dite_eq_left hs]
    exact (hne _ (h.exists_signature hs.choose)).2
  have hff (s t) : Disjoint (lf s : Set Y) (rf t) := by
    by_cases hn : neg s
    · simp only [hn, ↓reduceIte, Clopens.coe_bot, empty_disjoint, lf]
    by_cases hp : pos t
    · simp only [hp, ↓reduceIte, Clopens.coe_bot, disjoint_empty, rf]
    simp only [lf, ite_eq_right hn, rf, ite_eq_right hp, Clopens.coe_mk]
    apply disjoint_left.mpr
    intro y hy ht
    have hy' : y ∈ cell B (s ∪ t) := (cell_union B s t).symm ▸ ⟨hy, ht⟩
    obtain ⟨x, hx⟩ := (h (s ∪ t)).mpr ⟨y, hy'⟩
    have hxs : x ∈ cell A s := ((cell_union A s t) ▸ hx).1
    have hxt : x ∈ cell A t := ((cell_union A s t) ▸ hx).2
    by_cases hxu : x ∈ U
    · exact hp ⟨x, hxt, hxu⟩
    · exact hn ⟨x, hxs, hxu⟩
  have hfw (s t) : Disjoint (lf s : Set Y) (rw t) := by
    by_cases hn : neg s
    · simp only [hn, ↓reduceIte, Clopens.coe_bot, empty_disjoint, lf]
    by_cases ht : neg t
    · simp only [lf, ite_eq_right hn, rw, dite_eq_left ht, Clopens.coe_mk]
      apply disjoint_left.mpr
      intro y hy hyt
      have hx := (mem_cell_of_signature_eq (hDE _ |>.2 hyt) s).mp hy
      exact hn ⟨ht.choose, hx, ht.choose_spec.2⟩
    · simp only [ht, ↓reduceDIte, Clopens.coe_bot, disjoint_empty, rw]
  have hwf (s t) : Disjoint (lw s : Set Y) (rf t) := by
    by_cases hs : pos s
    · by_cases hp : pos t
      · simp only [hp, ↓reduceIte, Clopens.coe_bot, disjoint_empty, rf]
      · simp only [lw, dite_eq_left hs, rf, ite_eq_right hp, Clopens.coe_mk]
        apply disjoint_left.mpr
        intro y hy hyt
        have hx := (mem_cell_of_signature_eq (hDE _ |>.1 hy) t).mp hyt
        exact hp ⟨hs.choose, hx, hs.choose_spec.2⟩
    · simp only [hs, ↓reduceDIte, Clopens.coe_bot, empty_disjoint, lw]
  have hww (s t) : Disjoint (lw s : Set Y) (rw t) := by
    dsimp only [lw, rw]
    split_ifs
    · exact hdis _ _
    · exact disjoint_bot_right
    · exact disjoint_bot_left
    · exact disjoint_bot_left
  let L (s) : Clopens Y := lf s ⊔ lw s
  let R (s) : Clopens Y := rf s ⊔ rw s
  have hd : Disjoint (⋃ s, (L s : Set Y)) (⋃ t, (R t : Set Y)) := by
    apply disjoint_iUnion_left.mpr
    intro s
    apply disjoint_iUnion_right.mpr
    intro t
    exact (disjoint_union_left.mpr ⟨disjoint_union_right.mpr ⟨hff s t, hfw s t⟩,
      disjoint_union_right.mpr ⟨hwf s t, hww s t⟩⟩)
  obtain ⟨V, hLV, hRV⟩ := hS.indexed L R hd
  have hLV' s : (L s : Set Y) ⊆ V := (subset_iUnion _ s).trans hLV
  have hRV' s : (R s : Set Y) ⊆ (V : Set Y)ᶜ := (subset_iUnion _ s).trans hRV
  refine ⟨V, fun s ↦ ⟨?_, ?_⟩⟩
  · constructor
    · intro hs
      obtain ⟨y, hy⟩ := hlwn s hs
      exact ⟨y, hlw s hy, hLV' s (Or.inr hy)⟩
    · rintro ⟨y, hy, hyv⟩
      by_contra hs
      have hyr : y ∈ (rf s : Set Y) := by
        simpa only [rf, pos, ite_eq_right hs, Clopens.coe_mk] using hy
      exact hRV' s (Or.inl hyr) hyv
  · constructor
    · intro hs
      obtain ⟨y, hy⟩ := hrwn s hs
      exact ⟨y, hrw s hy, hRV' s (Or.inr hy)⟩
    · rintro ⟨y, hy, hyv⟩
      by_contra hs
      have hyl : y ∈ (lf s : Set Y) := by
        simpa only [lf, neg, ite_eq_right hs, Clopens.coe_mk] using hy
      exact hyv (hLV' s (Or.inl hyl))

end TopologyByExample.ClopenPatterns

end
end _Consolidated_002

end _Consolidated_005

-- Source: TopologyByExample.Theorems.StoneCechUniversal
section _Consolidated_006

/-!
# Uniqueness of the Stone–Čech compactification

A compact Hausdorff space with a dense continuous map from `X` is its
Stone–Čech compactification as soon as the Stone–Čech unit extends back to it.
The usual universal extension property supplies this particular extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.StoneCechConstruction

variable {X K : Type*} [TopologicalSpace X] [TopologicalSpace K]
  [CompactSpace K] [T2Space K]

/-- The continuous extensions in both directions are inverse if they agree on the dense image. -/
theorem extension_inverse {i : X → K} (hi : Continuous i) (hd : DenseRange i)
    {r : K → StoneCech X} (hr : Continuous r) (hri : r ∘ i = stoneCechUnit) :
    Function.LeftInverse r (stoneCechExtend hi) ∧
      Function.RightInverse r (stoneCechExtend hi) := by
  have hleft : r ∘ stoneCechExtend hi = id := by
    apply stoneCech_hom_ext (hr.comp (continuous_stoneCechExtend hi)) continuous_id
    ext x
    simpa only [Function.comp_apply, stoneCechExtend_stoneCechUnit, id_eq] using congrFun hri x
  have hright : stoneCechExtend hi ∘ r = id := by
    apply hd.equalizer ((continuous_stoneCechExtend hi).comp hr) continuous_id
    ext x
    simp only [Function.comp_apply, id_eq]
    rw [show r (i x) = stoneCechUnit x from congrFun hri x,
      stoneCechExtend_stoneCechUnit]
  exact ⟨congrFun hleft, congrFun hright⟩

/-- A compact Hausdorff extension with the universal property is uniquely homeomorphic to βX. -/
def homeomorphOfExtension {i : X → K} (hi : Continuous i) (hd : DenseRange i)
    {r : K → StoneCech X} (hr : Continuous r) (hri : r ∘ i = stoneCechUnit) :
    StoneCech X ≃ₜ K where
  toFun := stoneCechExtend hi
  invFun := r
  left_inv := (extension_inverse hi hd hr hri).1
  right_inv := (extension_inverse hi hd hr hri).2
  continuous_toFun := continuous_stoneCechExtend hi
  continuous_invFun := hr

/-- The comparison homeomorphism preserves the specified inclusion of the original space. -/
@[simp] theorem homeomorphOfExtension_unit {i : X → K} (hi : Continuous i) (hd : DenseRange i)
    {r : K → StoneCech X} (hr : Continuous r) (hri : r ∘ i = stoneCechUnit) (x : X) :
    homeomorphOfExtension hi hd hr hri (stoneCechUnit x) = i x :=
  stoneCechExtend_stoneCechUnit hi x

/-- At most one continuous comparison from βX to a compact Hausdorff extension preserves X. -/
theorem comparison_unique {i : X → K} (hi : Continuous i) {g : StoneCech X → K}
    (hg : Continuous g) (he : g ∘ stoneCechUnit = i) : g = stoneCechExtend hi :=
  stoneCech_hom_ext hg (continuous_stoneCechExtend hi)
    (he.trans (stoneCechExtend_extends hi).symm)

/-- The homeomorphism between compactifications preserving the original space is unique. -/
theorem existsUnique_homeomorph {i : X → K} (hi : Continuous i) (hd : DenseRange i)
    (he : ∃ r : K → StoneCech X, Continuous r ∧ r ∘ i = stoneCechUnit) :
    ∃! h : StoneCech X ≃ₜ K, h ∘ stoneCechUnit = i := by
  obtain ⟨r, hr, hri⟩ := he
  refine ⟨homeomorphOfExtension hi hd hr hri, stoneCechExtend_extends hi, ?_⟩
  intro h hh
  apply Homeomorph.ext
  intro p
  exact congrFun (comparison_unique hi h.continuous hh) p

end TopologyByExample.StoneCechConstruction
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.SparseTwin050
section _Consolidated_007

/-!
# `TopologyByExample.Theorems.SparseTwin050`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CompactAvoidance
section _Consolidated_001

/-!
# Avoiding zero on compact totally disconnected sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
open scoped BoundedContinuousFunction
namespace TopologyByExample.CompactAvoidance

/-- A bounded continuous real function can be perturbed arbitrarily little to
avoid zero on a compact totally disconnected set. -/
theorem exists_near_nonzero {X : Type*} [TopologicalSpace X] [T2Space X] [NormalSpace X]
    {K : Set X} (hK : IsCompact K) (ht : IsTotallyDisconnected K)
    (f : X →ᵇ ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : X →ᵇ ℝ, dist g f < ε ∧ ∀ x ∈ K, g x ≠ 0 := by
  let d := ε / 2
  have hd : 0 < d := half_pos hε
  obtain ⟨u, huA, huB, huK, hu⟩ := PlaneSeparation.exists_continuous_binary_on_compact
    hK ht (isClosed_le f.continuous continuous_const)
    (isClosed_le continuous_const f.continuous)
    (show Disjoint {x | f x ≤ -d / 2} {x | d / 2 ≤ f x} from
      Set.disjoint_left.mpr (by intro x hx hy; dsimp at hx hy; linarith))
  let v : C(X, ℝ) := ⟨fun x ↦ d * (2 * u x - 1), by fun_prop⟩
  have hv : ∀ x, |v x| ≤ d := by
    intro x
    have := hu x
    change |d * (2 * u x - 1)| ≤ d
    rw [abs_le]
    constructor <;> nlinarith [this.1, this.2]
  let b : X →ᵇ ℝ := BoundedContinuousFunction.mkOfBound v (2 * d) (by
    intro x y
    rw [Real.dist_eq, abs_le]
    have hx := abs_le.mp (hv x)
    have hy := abs_le.mp (hv y)
    constructor <;> linarith)
  refine ⟨f + b, ?_, ?_⟩
  · apply lt_of_le_of_lt ((BoundedContinuousFunction.dist_le hd.le).mpr ?_) (half_lt_self hε)
    intro x
    change dist (f x + v x) (f x) ≤ d
    simpa only [dist_self_add_left, Real.norm_eq_abs] using hv x
  · intro x hx he
    change f x + d * (2 * u x - 1) = 0 at he
    rcases huK x hx with hz | ho
    · have hfx : f x < d / 2 := by
        by_contra hn
        have := huB (le_of_not_gt hn)
        simp only [hz, Pi.one_apply, zero_ne_one] at this
      rw [hz] at he
      linarith
    · have hfx : -d / 2 < f x := by
        by_contra hn
        have := huA (le_of_not_gt hn)
        simp only [ho, Pi.zero_apply, one_ne_zero] at this
      rw [ho] at he
      linarith

/-- Avoiding zero on a fixed compact set is an open condition in the uniform metric. -/
theorem isOpen_nonzero_on_compact {X : Type*} [TopologicalSpace X]
    {K : Set X} (hK : IsCompact K) :
    IsOpen {f : X →ᵇ ℝ | ∀ x ∈ K, f x ≠ 0} := by
  rw [isOpen_iff_mem_nhds]
  intro f hf
  apply hK.eventually_forall_of_forall_eventually
  intro x hx
  exact (isClosed_eq (by fun_prop : Continuous (fun p : (X →ᵇ ℝ) × X ↦ p.1 p.2))
    continuous_const).isOpen_compl.mem_nhds (hf x hx)

/-- Avoiding zero on a compact totally disconnected set is dense in the uniform metric. -/
theorem dense_nonzero_on_compact {X : Type*} [TopologicalSpace X] [T2Space X] [NormalSpace X]
    {K : Set X} (hK : IsCompact K) (ht : IsTotallyDisconnected K) :
    Dense {f : X →ᵇ ℝ | ∀ x ∈ K, f x ≠ 0} := by
  rw [Metric.dense_iff]
  intro f ε hε
  obtain ⟨g, hg, hn⟩ := exists_near_nonzero hK ht f hε
  exact ⟨g, hg, hn⟩

/-- Functions avoiding zero on a countable union of compact totally disconnected
sets are dense in the uniform metric. -/
theorem dense_nonzero_on_union {X : Type*} [TopologicalSpace X] [T2Space X] [NormalSpace X]
    (K : ℕ → Set X) (hK : ∀ n, IsCompact (K n))
    (ht : ∀ n, IsTotallyDisconnected (K n)) :
    Dense {f : X →ᵇ ℝ | ∀ n, ∀ x ∈ K n, f x ≠ 0} := by
  have h := dense_iInter_of_isOpen_nat
    (fun n ↦ isOpen_nonzero_on_compact (hK n))
    (fun n ↦ dense_nonzero_on_compact (hK n) (ht n))
  simpa only [Set.mem_iInter, Set.ofPred_forall] using h

/-- A preconnected normal Hausdorff space covered by countably many compact
 totally disconnected sets has at most one point. -/
theorem subsingleton_of_preconnected_compact_cover {X : Type*} [TopologicalSpace X]
    [T2Space X] [NormalSpace X] [PreconnectedSpace X]
    (K : ℕ → Set X) (hK : ∀ n, IsCompact (K n))
    (ht : ∀ n, IsTotallyDisconnected (K n)) (hcover : ⋃ n, K n = univ) :
    Subsingleton X := by
  refine ⟨fun a b ↦ ?_⟩
  by_contra hab
  obtain ⟨u, hua, hub, hu⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton : IsClosed {a}) (isClosed_singleton : IsClosed {b})
    (disjoint_singleton.mpr hab)
  let v : C(X, ℝ) := ⟨fun x ↦ u x - 1 / 2, by fun_prop⟩
  let f : X →ᵇ ℝ := BoundedContinuousFunction.mkOfBound v 1 (by
    intro x y
    rw [Real.dist_eq, abs_le]
    have hx := hu x
    have hy := hu y
    change -1 ≤ (u x - 1 / 2) - (u y - 1 / 2) ∧
      (u x - 1 / 2) - (u y - 1 / 2) ≤ 1
    constructor <;> linarith [hx.1, hx.2, hy.1, hy.2])
  obtain ⟨g, hg, hn⟩ := Metric.dense_iff.mp (dense_nonzero_on_union K hK ht)
    f (1 / 4) (by norm_num)
  have hclose (x : X) : |g x - (u x - 1 / 2)| < 1 / 4 := by
    have h := lt_of_le_of_lt (BoundedContinuousFunction.dist_coe_le_dist (f := g) (g := f) x) hg
    change dist (g x) (u x - 1 / 2) < 1 / 4 at h
    rwa [Real.dist_eq] at h
  have ha : g a ≤ 0 := by
    have h := (abs_lt.mp (hclose a)).2
    rw [hua (mem_singleton a)] at h
    dsimp only [Pi.zero_apply] at h
    linarith
  have hb : 0 ≤ g b := by
    have h := (abs_lt.mp (hclose b)).1
    rw [hub (mem_singleton b)] at h
    dsimp only [Pi.one_apply] at h
    linarith
  obtain ⟨x, hx⟩ := intermediate_value_univ₂ g.continuous continuous_const ha hb
  obtain ⟨n, hnK⟩ := mem_iUnion.mp (hcover.symm ▸ mem_univ x)
  exact hn n x hnK hx

end TopologyByExample.CompactAvoidance

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.RectangleIVT
section _Consolidated_002

/-!
# A two-dimensional intermediate value theorem

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.RectangleIVT

/-- The sign of a continuous nonzero real function agrees at the interval endpoints. -/
theorem sign_endpoints {f : unitInterval → ℝ} (hf : Continuous f)
    (hn : ∀ t, f t ≠ 0) : SignType.sign (f 0) = SignType.sign (f 1) :=
  isPreconnected_univ.sign_eq_of_continuousOn hf.continuousOn
    (fun t _ ↦ hn t) (mem_univ 0) (mem_univ 1)

/-- A nonvanishing complex function on the closed square has a continuous square root. -/
theorem exists_square_root (f : C(unitInterval × unitInterval, ℂ))
    (hn : ∀ z, f z ≠ 0) :
    ∃ r : C(unitInterval × unitInterval, ℂ), ∀ z, r z ^ 2 = f z := by
  let : ContractibleSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩
  let : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let : ContractibleSpace (univ : Set (unitInterval × unitInterval)) :=
    (Homeomorph.Set.univ _).contractibleSpace_iff.mpr inferInstance
  have hs : IsSimplyConnected (univ : Set (unitInterval × unitInterval)) := by
    unfold IsSimplyConnected
    infer_instance
  obtain ⟨r, hr, he⟩ := Complex.exists_continuousOn_pow_eq hs isOpen_univ
    f.continuous.continuousOn (by
      rintro ⟨z, _, hz⟩
      exact hn z hz) (n := 2) (by decide)
  exact ⟨⟨r, continuousOn_univ.mp hr⟩, he⟩

/-- Strict opposite signs of the real and imaginary parts on opposite square edges
force a zero in the closed square. -/
theorem exists_zero_of_strict_boundary_signs (f : C(unitInterval × unitInterval, ℂ))
    (hleft : ∀ t, (f (0, t)).re < 0) (hright : ∀ t, 0 < (f (1, t)).re)
    (hbottom : ∀ t, (f (t, 0)).im < 0) (htop : ∀ t, 0 < (f (t, 1)).im) :
    ∃ z, f z = 0 := by
  classical
  by_contra hn
  push Not at hn
  obtain ⟨r, hr⟩ := exists_square_root f hn
  have hre (z) : (r z).re ^ 2 - (r z).im ^ 2 = (f z).re := by
    simpa only [pow_two, Complex.mul_re] using congrArg Complex.re (hr z)
  have him (z) : 2 * (r z).re * (r z).im = (f z).im := by
    have h := congrArg Complex.im (hr z)
    simp only [pow_two, Complex.mul_im] at h
    nlinarith
  have hb : ∀ t, (r (t, 0)).im ≠ 0 := by
    intro t he
    have := him (t, 0)
    have := hbottom t
    rw [he] at *
    linarith
  have hl : ∀ t, (r (0, t)).im ≠ 0 := by
    intro t he
    have := hre (0, t)
    have := hleft t
    rw [he] at *
    nlinarith [sq_nonneg (r (0, t)).re]
  have ht : ∀ t, (r (t, 1)).re ≠ 0 := by
    intro t he
    have := him (t, 1)
    have := htop t
    rw [he] at *
    linarith
  have hh : ∀ t, (r (1, t)).re ≠ 0 := by
    intro t he
    have := hre (1, t)
    have := hright t
    rw [he] at *
    nlinarith [sq_nonneg (r (1, t)).im]
  have sb := sign_endpoints (f := fun t ↦ (r (t, 0)).im) (by fun_prop) hb
  have sl := sign_endpoints (f := fun t ↦ (r (0, t)).im) (by fun_prop) hl
  have st := sign_endpoints (f := fun t ↦ (r (t, 1)).re) (by fun_prop) ht
  have sh := sign_endpoints (f := fun t ↦ (r (1, t)).re) (by fun_prop) hh
  have sr := sh.trans st.symm
  have si := sb.symm.trans sl
  have he : SignType.sign (f (1, 0)).im = SignType.sign (f (0, 1)).im := by
    rw [← him (1, 0), ← him (0, 1)]
    simp only [sign_mul, sr, si]
  rw [sign_neg (hbottom 1), sign_pos (htop 0)] at he
  contradiction

/-- A real function with opposite strict signs on the two vertical edges cannot
have a totally disconnected zero set in the square. -/
theorem not_totally_disconnected_zero_set (f : C(unitInterval × unitInterval, ℝ))
    (hleft : ∀ t, f (0, t) < 0) (hright : ∀ t, 0 < f (1, t)) :
    ¬ IsTotallyDisconnected {z | f z = 0} := by
  intro ht
  have hK : IsClosed {z | f z = 0} := isClosed_eq f.continuous continuous_const
  have hA : IsClosed {z : unitInterval × unitInterval | z.2 = 0} :=
    isClosed_eq continuous_snd continuous_const
  have hB : IsClosed {z : unitInterval × unitInterval | z.2 = 1} :=
    isClosed_eq continuous_snd continuous_const
  have hd : Disjoint {z : unitInterval × unitInterval | z.2 = 0} {z | z.2 = 1} := by
    apply Set.disjoint_left.mpr
    intro z hz0 hz1
    exact zero_ne_one (hz0.symm.trans hz1)
  obtain ⟨g, hgA, hgB, hgn⟩ := PlaneSeparation.exists_continuous_nonzero_on_compact
    hK.isCompact ht hA hB hd
  let h : C(unitInterval × unitInterval, ℂ) := ⟨fun z ↦ ⟨f z, g z⟩, by
    have hc : Continuous (fun z ↦ (f z : ℂ) + (g z : ℂ) * Complex.I) := by fun_prop
    convert hc using 1
    funext z
    apply Complex.ext <;> simp⟩
  obtain ⟨z, hz⟩ := exists_zero_of_strict_boundary_signs h hleft hright
    (fun t ↦ by change g (t, 0) < 0; rw [hgA rfl]; norm_num)
    (fun t ↦ by change 0 < g (t, 1); rw [hgB rfl]; norm_num)
  have hfz : f z = 0 := congrArg Complex.re hz
  have hgz : g z = 0 := congrArg Complex.im hz
  exact hgn z hfz hgz

/-- Opposite strict signs on vertical edges force a nondegenerate compact connected
subset of the zero set. -/
theorem exists_compact_connected_zeros (f : C(unitInterval × unitInterval, ℝ))
    (hleft : ∀ t, f (0, t) < 0) (hright : ∀ t, 0 < f (1, t)) :
    ∃ K : Set (unitInterval × unitInterval), IsCompact K ∧ IsPreconnected K ∧
      K.Nontrivial ∧ ∀ z ∈ K, f z = 0 := by
  have hn := not_totally_disconnected_zero_set f hleft hright
  obtain ⟨K, hK⟩ := not_forall.mp hn
  obtain ⟨hs, hK⟩ := not_imp.mp hK
  obtain ⟨hc, hK⟩ := not_imp.mp hK
  have hnt := (Set.not_subsingleton_iff.mp hK).mono subset_closure
  refine ⟨closure K, isClosed_closure.isCompact, hc.closure, hnt, ?_⟩
  exact closure_minimal hs (isClosed_eq f.continuous continuous_const)

end TopologyByExample.RectangleIVT

end
end _Consolidated_002

end _Consolidated_007

-- Source: TopologyByExample.Theorems.SparseTwin082
section _Consolidated_008

/-!
# `TopologyByExample.Theorems.SparseTwin082`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.OmegaEnumeration
section _Consolidated_001

/-!
# Countable subfamilies of omega covers

In a second-countable space, finite unions of members of a fixed countable
basis give countably many finite-set neighbourhoods. Choosing one cover
member above each eligible finite union produces a countable omega subcover.
This bridges arbitrary cover families to enumerated open-cover constructions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u} [TopologicalSpace X] [SecondCountableTopology X]

/-- An open omega cover has a countable enumerated omega subcover. -/
theorem exists_omegaCover_enumeration {𝒰 : Set (Set X)} (ho : IsOpenCover 𝒰)
    (hω : IsOmegaCover 𝒰) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰) ∧ ∀ F : Finset X, ∃ n, (↑F : Set X) ⊆ U n := by
  classical
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis X
  let : Countable B := hBc.to_subtype
  let unionBasis : Finset B → Set X := fun F ↦ ⋃ b ∈ F, (b : Set X)
  let I := {F : Finset B // ∃ U ∈ 𝒰, unionBasis F ⊆ U}
  have he (i : I) : ∃ U ∈ 𝒰, unionBasis i.val ⊆ U := i.property
  choose U hU hiU using he
  have hfinite : ∀ F : Finset X, ∃ i : I, (↑F : Set X) ⊆ U i := by
    intro F
    obtain ⟨V, hV, hFV⟩ := hω.finite_subset F
    have hx : ∀ x : F, ∃ b ∈ B, x.val ∈ b ∧ b ⊆ V :=
      fun x ↦ hB.exists_subset_of_mem_open (hFV x.property) (ho.isOpen V hV)
    choose b hb hxb hbV using hx
    let G : Finset B := Finset.univ.image (fun x : F ↦ (⟨b x, hb x⟩ : B))
    have hG : unionBasis G ⊆ V := by
      intro y hy
      obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp hy
      obtain ⟨x, _, hxz⟩ := Finset.mem_image.mp hz
      subst z
      exact hbV x hyz
    let i : I := ⟨G, V, hV, hG⟩
    refine ⟨i, ?_⟩
    intro x hxF
    apply hiU i
    exact mem_iUnion₂.mpr ⟨⟨b ⟨x, hxF⟩, hb ⟨x, hxF⟩⟩,
      Finset.mem_image.mpr ⟨⟨x, hxF⟩, Finset.mem_univ _, rfl⟩, hxb ⟨x, hxF⟩⟩
  let : Nonempty I := ⟨(hfinite ∅).choose⟩
  obtain ⟨e, he⟩ := exists_surjective_nat I
  refine ⟨U ∘ e, fun n ↦ hU (e n), ?_⟩
  intro F
  obtain ⟨i, hi⟩ := hfinite F
  obtain ⟨n, hn⟩ := he i
  exact ⟨n, by simpa only [Function.comp_apply, hn] using hi⟩

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SelectionPrinciples
section _Consolidated_002

/-!
# The basic cover-selection principles

The single, finite and finite-union selection principles are stated for
classes of cover families. Their variance and singleton-selection implication
are independent of topology. Menger, Rothberger, Hurewicz and the Gerlits–Nagy
property are then defined using the actual open cover classes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u}

/-- Select one member of each input cover, with the selected family in the target class. -/
def SOne (𝒜 ℬ : Set (Set (Set X))) : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, 𝒰 n ∈ 𝒜) →
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰 n) ∧ range U ∈ ℬ

/-- Select finitely many members from each cover, with their combined family in the target. -/
def SFinite (𝒜 ℬ : Set (Set (Set X))) : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, 𝒰 n ∈ 𝒜) →
    ∃ F : ℕ → Finset (Set X), (∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n) ∧
      (⋃ n, (↑(F n) : Set (Set X))) ∈ ℬ

/-- Select finite families from covers without finite subcovers, with unions in the target. -/
def UFinite (𝒜 ℬ : Set (Set (Set X))) : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, 𝒰 n ∈ 𝒜) → (∀ n, NoFiniteSubcover (𝒰 n)) →
    ∃ F : ℕ → Finset (Set X), (∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n) ∧
      range (fun n ↦ ⋃₀ (↑(F n) : Set (Set X))) ∈ ℬ

/-- Single selection is contravariant in inputs and covariant in outputs. -/
theorem SOne.mono {𝒜 ℬ 𝒜' ℬ' : Set (Set (Set X))} (h : SOne 𝒜 ℬ)
    (hA : 𝒜' ⊆ 𝒜) (hB : ℬ ⊆ ℬ') : SOne 𝒜' ℬ' := by
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hr⟩ := h 𝒰 (fun n ↦ hA (h𝒰 n))
  exact ⟨U, hU, hB hr⟩

/-- Finite selection is contravariant in inputs and covariant in outputs. -/
theorem SFinite.mono {𝒜 ℬ 𝒜' ℬ' : Set (Set (Set X))} (h : SFinite 𝒜 ℬ)
    (hA : 𝒜' ⊆ 𝒜) (hB : ℬ ⊆ ℬ') : SFinite 𝒜' ℬ' := by
  intro 𝒰 h𝒰
  obtain ⟨F, hF, hr⟩ := h 𝒰 (fun n ↦ hA (h𝒰 n))
  exact ⟨F, hF, hB hr⟩

/-- Finite-union selection has the same variance in cover classes. -/
theorem UFinite.mono {𝒜 ℬ 𝒜' ℬ' : Set (Set (Set X))} (h : UFinite 𝒜 ℬ)
    (hA : 𝒜' ⊆ 𝒜) (hB : ℬ ⊆ ℬ') : UFinite 𝒜' ℬ' := by
  intro 𝒰 h𝒰 hn
  obtain ⟨F, hF, hr⟩ := h 𝒰 (fun n ↦ hA (h𝒰 n)) hn
  exact ⟨F, hF, hB hr⟩

/-- A single selection gives a finite selection of singleton families. -/
theorem SOne.sFinite {𝒜 ℬ : Set (Set (Set X))} (h : SOne 𝒜 ℬ) : SFinite 𝒜 ℬ := by
  classical
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hr⟩ := h 𝒰 h𝒰
  refine ⟨fun n ↦ {U n}, fun n ↦ ?_, ?_⟩
  · simpa only [Finset.coe_singleton, singleton_subset_iff] using hU n
  · simpa only [Finset.coe_singleton, iUnion_singleton_eq_range] using hr

/-- The Menger property is finite selection from open covers into open covers. -/
def Menger (X : Type u) [TopologicalSpace X] : Prop := SFinite (openCovers X) (openCovers X)

/-- The Rothberger property is single selection from open covers into open covers. -/
def Rothberger (X : Type u) [TopologicalSpace X] : Prop := SOne (openCovers X) (openCovers X)

/-- The Hurewicz property selects finite unions forming a gamma cover. -/
def Hurewicz (X : Type u) [TopologicalSpace X] : Prop := UFinite (openCovers X) (gammaCovers X)

/-- The Gerlits–Nagy gamma property selects a gamma cover from omega covers. -/
def GerlitsNagy (X : Type u) [TopologicalSpace X] : Prop := SOne (omegaCovers X) (gammaCovers X)

/-- Rothberger spaces are Menger. -/
theorem Rothberger.menger [TopologicalSpace X] (h : Rothberger X) : Menger X := h.sFinite

/-- The gamma property implies single omega-to-omega selection. -/
theorem GerlitsNagy.sOne_omega_omega [TopologicalSpace X] (h : GerlitsNagy X) :
    SOne (omegaCovers X) (omegaCovers X) :=
  h.mono subset_rfl gammaCovers_subset_omegaCovers

/-- The gamma property implies single gamma-to-gamma selection. -/
theorem GerlitsNagy.sOne_gamma_gamma [TopologicalSpace X] (h : GerlitsNagy X) :
    SOne (gammaCovers X) (gammaCovers X) :=
  h.mono gammaCovers_subset_omegaCovers subset_rfl

/-- Single omega-to-omega selection implies finite omega-to-omega selection. -/
theorem sFinite_omega_omega_of_sOne [TopologicalSpace X]
    (h : SOne (omegaCovers X) (omegaCovers X)) :
    SFinite (omegaCovers X) (omegaCovers X) := h.sFinite

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_002

end _Consolidated_008
