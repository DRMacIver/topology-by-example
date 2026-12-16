/-
Copyright (c) 2026 Deklan Webster, David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Logic.Encodable.Pi
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Order.Bounds.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Order.Interval.Set.IsoIoo
public import Mathlib.Order.SuccPred.Basic
public import Mathlib.Order.WellFounded
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.UrysohnsLemma

/-!
# `TopologyByExample.Theorems.SparseTwin004`

Sparse DAG bundle of 10 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/


-- Source: TopologyByExample.Theorems.BaireBranchFamily
section _Consolidated_001

/-!
# The almost disjoint family of branches of `ℕ^{<ω}`

Code the finite sequences of natural numbers by natural numbers. Each `x : ℕ → ℕ` gives the set
`branch x` of codes of its finite prefixes. These sets are infinite, and two distinct branches
share only finitely many prefixes, so they form an almost disjoint family on `ℕ` indexed by the
Baire space `ℕ → ℕ`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BaireBranches

open Set

/-- Code of a finite prefix, including its length. -/
def prefixCode (x : ℕ → ℕ) (n : ℕ) : ℕ :=
  Encodable.encode (⟨n, fun i ↦ x i⟩ : Σ n : ℕ, Fin n → ℕ)

/-- A member of the almost disjoint family of all branches through the tree of
finite sequences of natural numbers. -/
def branch (x : ℕ → ℕ) : Set ℕ := range (prefixCode x)

/-- The prefix codes along one branch have distinct lengths. -/
theorem branch_infinite (x : ℕ → ℕ) : (branch x).Infinite := by
  refine infinite_range_of_injective (fun n m h ↦ ?_)
  exact congrArg Sigma.fst (Encodable.encode_injective h)

/-- The first differing digit bounds the lengths of common prefixes. -/
theorem branch_ad {x y : ℕ → ℕ} (hne : x ≠ y) : (branch x ∩ branch y).Finite := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  refine ((finite_Iic i).image (prefixCode x)).subset ?_
  rintro k ⟨⟨n, rfl⟩, m, hm⟩
  have he : (⟨m, fun j ↦ y j⟩ : Σ n : ℕ, Fin n → ℕ) = ⟨n, fun j ↦ x j⟩ :=
    Encodable.encode_injective hm
  obtain ⟨rfl, hv⟩ := Sigma.mk.inj he
  refine ⟨m, mem_Iic.mpr (le_of_not_gt fun h ↦ hi ?_), rfl⟩
  exact (congrFun (eq_of_heq hv) ⟨i, h⟩).symm

end TopologyByExample.BaireBranches

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableComplementDense
section _Consolidated_002

/-!
# Complements of countable sets in Baire spaces without isolated points

* `TopologyByExample.dense_compl_of_countable_of_baireSpace`: in a Baire `T₁` space without
  isolated points, the complement of a countable set is dense.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a Baire `T₁` space without isolated points, the complement of a countable set is
dense. -/
theorem dense_compl_of_countable_of_baireSpace [T1Space X] [BaireSpace X] [PerfectSpace X]
    {D : Set X} (hD : D.Countable) : Dense Dᶜ := by
  have h : Dᶜ = ⋂ d ∈ D, ({d}ᶜ : Set X) := by
    ext x
    simp only [mem_compl_iff, mem_iInter, mem_singleton_iff]
    exact ⟨fun hx d hd hxd ↦ hx (hxd ▸ hd), fun hx hxD ↦ hx x hxD rfl⟩
  rw [h]
  exact dense_biInter_of_isOpen (fun _ _ ↦ isOpen_compl_singleton) hD
    fun d _ ↦ dense_compl_singleton d

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.ExtremallyDisconnectedChainCondition
section _Consolidated_003

/-!
# Extremally disconnected sequentially compact spaces satisfy the countable chain condition

No separation axiom is needed. Given infinitely many pairwise disjoint nonempty open sets
`U 0, U 1, …`, choose `x n ∈ U n` and a subsequence `x ∘ φ` converging to `y`. The union `A` of
the sets `U (φ (2 * k))` and the union `B` of the sets `U (φ (2 * k + 1))` are disjoint open sets.
The point `y` lies in the closure of `A`, which is open by extremal disconnectedness, so the odd
terms eventually lie in the closure of `A`; but they lie in `B`, which misses that closure.

The results are in the namespace `TopologyByExample.ExtremallyDisconnectedChainCondition`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ExtremallyDisconnectedChainCondition

/-- In an extremally disconnected sequentially compact space, every family of pairwise disjoint
nonempty open sets is countable. -/
theorem countable_of_pairwiseDisjoint {X : Type} [TopologicalSpace X] [ExtremallyDisconnected X]
    [SeqCompactSpace X] (S : Set (Set X)) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  by_contra hc
  have hinf : S.Infinite := fun hfin ↦ hc hfin.countable
  let f : ℕ ↪ S := hinf.natEmbedding
  have hfS (n : ℕ) : (f n : Set X) ∈ S := (f n).property
  choose x hx using fun n ↦ (hS _ (hfS n)).2
  obtain ⟨y, -, φ, hφ, hlim⟩ :=
    (isSeqCompact_univ (X := X)) (x := x) (fun _ ↦ mem_univ _)
  have hdisj {m n : ℕ} (hmn : m ≠ n) : Disjoint (f m : Set X) (f n : Set X) := by
    have hne : (f m : Set X) ≠ f n := fun h ↦ hmn (f.injective (Subtype.ext h))
    exact hd (hfS m) (hfS n) hne
  let A : Set X := ⋃ k, (f (φ (2 * k)) : Set X)
  let B : Set X := ⋃ k, (f (φ (2 * k + 1)) : Set X)
  have hB : IsOpen B := isOpen_iUnion fun k ↦ (hS _ (hfS _)).1
  have hA : IsOpen A := isOpen_iUnion fun k ↦ (hS _ (hfS _)).1
  have hAB : Disjoint A B := by
    refine disjoint_iUnion_left.2 fun i ↦ disjoint_iUnion_right.2 fun j ↦ hdisj ?_
    intro h
    have := hφ.injective h
    omega
  have hyA : y ∈ closure A := by
    have hev : Tendsto (fun k ↦ x (φ (2 * k))) atTop (𝓝 y) :=
      hlim.comp (tendsto_atTop_mono (fun k : ℕ ↦ (by omega : k ≤ 2 * k)) tendsto_id)
    exact mem_closure_of_tendsto hev
      (Eventually.of_forall fun k ↦ mem_iUnion.2 ⟨k, hx _⟩)
  have hodd : Tendsto (fun k ↦ x (φ (2 * k + 1))) atTop (𝓝 y) :=
    hlim.comp (tendsto_atTop_mono (fun k : ℕ ↦ (by omega : k ≤ 2 * k + 1)) tendsto_id)
  obtain ⟨k, hk⟩ :=
    (hodd.eventually ((ExtremallyDisconnected.open_closure A hA).mem_nhds hyA)).exists
  exact (hAB.closure_left hB).le_bot ⟨hk, mem_iUnion.2 ⟨k, hx _⟩⟩

end TopologyByExample.ExtremallyDisconnectedChainCondition

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.NonvanishingExtension
section _Consolidated_004

/-!
# Transporting nonvanishing extensions along a connected parameter space

A map `f : X → E` into a real normed space *extends nonvanishingly away from* `S ⊆ X` if some
continuous nowhere-zero map `X → E` agrees with `f` on `S`. Uniformly close boundary data give
equivalent extension problems: rescale an extension away from zero, keeping its boundary values.
For a family of boundary data parametrized continuously by a compact connected space and
nonvanishing on a closed `S` of a compact `X`, the parameters whose data extend form a clopen set,
so extension at one parameter gives extension at every parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample

/-- A positive continuous function on a compact set has a uniform positive lower bound there,
including when the set is empty. -/
theorem exists_pos_forall_le_of_isCompact {X : Type*} [TopologicalSpace X] {s : Set X}
    (hs : IsCompact s) {f : X → ℝ} (hf : Continuous f) (h : ∀ x ∈ s, 0 < f x) :
    ∃ r : ℝ, 0 < r ∧ ∀ x ∈ s, r ≤ f x := by
  rcases s.eq_empty_or_nonempty with h0 | h0
  · exact ⟨1, one_pos, by simp [h0]⟩
  obtain ⟨x, hx, hmin⟩ := hs.exists_isMinOn h0 hf.continuousOn
  exact ⟨_, h x hx, fun _ hy => hmin hy⟩

variable {X C E : Type*} [TopologicalSpace X] [TopologicalSpace C]
    [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The map `f` agrees on `S` with a continuous map `X → E` that never vanishes. -/
def ExtendsNonvanishing (S : Set X) (f : X → E) : Prop :=
  ∃ w : X → E, Continuous w ∧ (∀ x, w x ≠ 0) ∧ EqOn w f S

/-- Nonvanishing extension passes to uniformly close boundary data: if `‖f‖ ≥ r` on `S` and
`g` is everywhere within `r` of `f`, then `g` extends nonvanishingly whenever `f` does. -/
theorem ExtendsNonvanishing.of_dist_lt {f g : X → E} {S : Set X}
    (hf : Continuous f) (hg : Continuous g) (hw : ExtendsNonvanishing S f)
    {r : ℝ} (hm : ∀ x ∈ S, r ≤ ‖f x‖)
    (hclose : ∀ x, dist (g x) (f x) < r) : ExtendsNonvanishing S g := by
  obtain ⟨w, hc, hn, he⟩ := hw
  let t := fun x => max 1 (r / ‖w x‖)
  have ht : Continuous t :=
    continuous_const.max (continuous_const.div hc.norm fun x => norm_ne_zero_iff.mpr (hn x))
  refine ⟨fun x => t x • w x - (f x - g x), (ht.smul hc).sub (hf.sub hg), ?_, ?_⟩
  · intro x hx
    have h1 : 1 ≤ t x := le_max_left _ _
    have h2 : r ≤ t x * ‖w x‖ :=
      (div_le_iff₀ (norm_pos_iff.mpr (hn x))).mp (le_max_right _ _)
    have heq := congrArg norm (sub_eq_zero.mp hx)
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (zero_le_one.trans h1)] at heq
    have hlt := hclose x
    rw [dist_comm, dist_eq_norm] at hlt
    exact hlt.not_ge (heq ▸ h2)
  · intro x hx
    have h : r ≤ ‖w x‖ := (he hx).symm ▸ hm x hx
    have ht1 : t x = 1 := max_eq_left ((div_le_one (norm_pos_iff.mpr (hn x))).mpr h)
    simp only [ht1, one_smul, he hx, sub_sub_cancel]

/-- Nonvanishing extension through a family parametrized by a compact connected space: if the
boundary data `F (·, c)` never vanish on the closed set `S` and those at `b` extend
nonvanishingly, so do those at every parameter `a`. -/
theorem ExtendsNonvanishing.of_connectedSpace [CompactSpace X] [CompactSpace C] [ConnectedSpace C]
    {S : Set X} (hS : IsClosed S) (F : X × C → E) (hF : Continuous F)
    (hn : ∀ x ∈ S, ∀ c, F (x, c) ≠ 0) (a b : C)
    (hb : ExtendsNonvanishing S (fun x => F (x, b))) :
    ExtendsNonvanishing S (fun x => F (x, a)) := by
  obtain ⟨r, hr, hmin⟩ := exists_pos_forall_le_of_isCompact
    (hS.prod (isClosed_univ (X := C))).isCompact
    hF.norm (fun y hy => norm_pos_iff.mpr (hn y.1 hy.1 y.2))
  let A := {c : C | ExtendsNonvanishing S (fun x => F (x, c))}
  have hc (c : C) : Continuous (fun x => F (x, c)) :=
    hF.comp (continuous_id.prodMk continuous_const)
  have localEq (c : C) : ∀ᶠ d in 𝓝 c, d ∈ A ↔ c ∈ A := by
    let T := {y : X × C | r ≤ dist (F y) (F (y.1, c))}
    have ht : IsClosed T :=
      isClosed_le continuous_const (hF.dist ((hc c).comp continuous_fst))
    have ho := (isClosedMap_snd_of_compactSpace _ ht).isOpen_compl
    have hmem : c ∈ (Prod.snd '' T)ᶜ := by
      rintro ⟨⟨x, d⟩, hx, rfl⟩
      exact hr.not_ge (by simpa [T] using hx)
    filter_upwards [ho.mem_nhds hmem] with d hd
    have hclose (x) : dist (F (x, d)) (F (x, c)) < r :=
      lt_of_not_ge fun h => hd ⟨(x, d), h, rfl⟩
    exact ⟨fun h => h.of_dist_lt (hc d) (hc c)
        (fun x hx => hmin (x, d) ⟨hx, mem_univ _⟩) (fun x => by rw [dist_comm]; exact hclose x),
      fun h => h.of_dist_lt (hc c) (hc d)
        (fun x hx => hmin (x, c) ⟨hx, mem_univ _⟩) hclose⟩
  have hopen : IsOpen A :=
    isOpen_iff_mem_nhds.mpr fun c hc => (localEq c).mono fun _ hd => hd.mpr hc
  have hclosed : IsClosed A :=
    isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun c hc =>
      (localEq c).mono fun _ hd => mt hd.mp hc)
  exact show a ∈ A by rw [IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨b, hb⟩]; exact mem_univ _

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.NormInfinityEmbedding
section _Consolidated_005

/-!
# A bounded embedding with a point at infinity

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.NormInfinity

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Height above the added point at infinity. -/
def height (x : E) : ℝ := (1 + ‖x‖)⁻¹

/-- The normalized graph embedding. -/
def embed (x : E) : E × ℝ := (height x ^ 2 • x, height x)

/-- Recover an original point from a graph point of nonzero height. -/
def recover (z : E × ℝ) : E := (z.2 ^ 2)⁻¹ • z.1

omit [NormedSpace ℝ E] in
/-- Heights are strictly positive. -/
theorem height_pos (x : E) : 0 < height x := by
  unfold height
  positivity

omit [NormedSpace ℝ E] in
/-- Heights do not exceed one. -/
theorem height_le_one (x : E) : height x ≤ 1 := by
  unfold height
  exact inv_le_one_of_one_le₀ (by linarith [norm_nonneg x])

omit [NormedSpace ℝ E] in
/-- The height varies continuously. -/
theorem continuous_height : Continuous (height : E → ℝ) := by
  apply Continuous.inv₀ (continuous_const.add continuous_norm)
  intro x
  change 1 + ‖x‖ ≠ 0
  positivity

/-- The graph embedding is continuous. -/
theorem continuous_embed : Continuous (embed : E → E × ℝ) :=
  ((continuous_height.pow 2).smul continuous_id).prodMk continuous_height

/-- The inverse formula recovers every embedded point. -/
theorem recover_embed (x : E) : recover (embed x) = x := by
  simp [recover, embed, smul_smul, ne_of_gt (height_pos x)]

/-- The graph embedding is injective. -/
theorem embed_injective : Function.Injective (embed : E → E × ℝ) :=
  Function.LeftInverse.injective recover_embed

/-- The added zero point is not in the image. -/
theorem embed_ne_zero (x : E) : embed x ≠ 0 := by
  intro h
  have hh := congrArg Prod.snd h
  exact (ne_of_gt (height_pos x)) hh

/-- The first-coordinate norm is determined by the height. -/
theorem norm_embed_fst (x : E) : ‖(embed x).1‖ = height x - height x ^ 2 := by
  rw [embed, norm_smul, Real.norm_of_nonneg (sq_nonneg _)]
  have hn : 1 + ‖x‖ ≠ 0 := by positivity
  unfold height
  field_simp
  ring

/-- Distance from the added point is exactly the height. -/
theorem norm_embed (x : E) : ‖embed x‖ = height x := by
  rw [Prod.norm_def, norm_embed_fst]
  change max (height x - height x ^ 2) ‖height x‖ = height x
  rw [Real.norm_of_nonneg (height_pos x).le]
  exact max_eq_right (by nlinarith [sq_nonneg (height x)])

/-- The inverse formula is continuous away from height zero. -/
theorem continuousAt_recover {z : E × ℝ} (hz : z.2 ≠ 0) : ContinuousAt recover z :=
  ((continuous_snd.pow 2).continuousAt.inv₀ (pow_ne_zero _ hz)).smul continuous_fst.continuousAt

/-- A nonzero-height point on the graph's norm surface is recovered by the inverse. -/
theorem embed_recover {z : E × ℝ} (hz : z.2 ≠ 0)
    (hs : ‖z.1‖ = z.2 - z.2 ^ 2) : embed (recover z) = z := by
  have ht : 0 < z.2 := by
    have hn := norm_nonneg z.1
    have hsq := sq_nonneg z.2
    rcases lt_trichotomy z.2 0 with h | h | h
    · nlinarith
    · exact (hz h).elim
    · exact h
  have hn : ‖recover z‖ = (z.2 ^ 2)⁻¹ * (z.2 - z.2 ^ 2) := by
    rw [recover, norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr (sq_nonneg _)), hs]
  have hh : height (recover z) = z.2 := by
    rw [height, hn]
    field_simp
    ring
  apply Prod.ext
  · change height (recover z) ^ 2 • ((z.2 ^ 2)⁻¹ • z.1) = z.1
    rw [hh, smul_smul, mul_inv_cancel₀ (pow_ne_zero _ hz), one_smul]
  · exact hh

/-- The embedded set together with its point at infinity. -/
def extension (s : Set E) : Set (E × ℝ) := insert 0 (embed '' s)

/-- Every point of the extension satisfies the same norm equation. -/
theorem norm_eq_of_mem_extension {s : Set E} {z : E × ℝ} (hz : z ∈ extension s) :
    ‖z.1‖ = z.2 - z.2 ^ 2 := by
  rcases hz with rfl | ⟨x, _, rfl⟩
  · simp
  · exact norm_embed_fst x

/-- Adjoining infinity to the normalized image of a closed set gives a closed set. -/
theorem isClosed_extension {s : Set E} (hs : IsClosed s) : IsClosed (extension s) := by
  apply IsSeqClosed.isClosed
  intro f z hf hz
  have hsurface : IsClosed {w : E × ℝ | ‖w.1‖ = w.2 - w.2 ^ 2} :=
    isClosed_eq (continuous_norm.comp continuous_fst) (continuous_snd.sub (continuous_snd.pow 2))
  have he : ‖z.1‖ = z.2 - z.2 ^ 2 :=
    hsurface.mem_of_tendsto hz (Eventually.of_forall fun n ↦ norm_eq_of_mem_extension (hf n))
  by_cases ht : z.2 = 0
  · have hu : z.1 = 0 := norm_eq_zero.mp (by simpa [ht] using he)
    have hz0 : z = 0 := Prod.ext hu ht
    exact Or.inl hz0
  · have hne : ∀ᶠ n in atTop, (f n).2 ≠ 0 :=
      ((continuous_snd.tendsto z).comp hz).eventually (isOpen_ne.mem_nhds ht)
    have hmem : ∀ᶠ n in atTop, recover (f n) ∈ s := by
      filter_upwards [hne] with n hn
      rcases hf n with hzero | ⟨x, hx, heq⟩
      · exact (hn (by simp [hzero])).elim
      · rw [← heq, recover_embed]
        exact hx
    have hr : recover z ∈ s := hs.mem_of_tendsto ((continuousAt_recover ht).tendsto.comp hz) hmem
    exact Or.inr ⟨recover z, hr, embed_recover ht he⟩

end TopologyByExample.NormInfinity

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.PlaneSeparation
section _Consolidated_006

/-!
# Preparatory separation lemmas for the plane

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.PlaneSeparation

/-- Urysohn separation can be chosen binary on a compact totally disconnected set. -/
theorem exists_continuous_binary_on_compact {X : Type*} [TopologicalSpace X]
    [T2Space X] [NormalSpace X] {K A B : Set X}
    (hK : IsCompact K) (ht : IsTotallyDisconnected K)
    (hA : IsClosed A) (hB : IsClosed B) (hd : Disjoint A B) :
    ∃ f : C(X, ℝ), EqOn f 0 A ∧ EqOn f 1 B ∧
      (∀ x ∈ K, f x = 0 ∨ f x = 1) ∧ ∀ x, f x ∈ Icc (0 : ℝ) 1 := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let : TotallyDisconnectedSpace K := totallyDisconnectedSpace_subtype_iff.mpr ht
  obtain ⟨C, hC, hAC, hCB⟩ := exists_clopen_of_closed_subset_open
    (hA.preimage (continuous_subtypeVal : Continuous ((↑) : K → X)))
    ((hB.preimage (continuous_subtypeVal : Continuous ((↑) : K → X))).isOpen_compl)
    (by
      intro x hxA hxB
      exact Set.disjoint_left.mp hd hxA hxB)
  have hC0 : IsClosed (((↑) : K → X) '' C) :=
    hK.isClosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp hC.isClosed
  have hC1 : IsClosed (((↑) : K → X) '' Cᶜ) :=
    hK.isClosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp hC.compl.isClosed
  have hdisj : Disjoint (A ∪ ((↑) : K → X) '' C)
      (B ∪ ((↑) : K → X) '' Cᶜ) := by
    apply Set.disjoint_left.mpr
    intro x hx hy
    rcases hx with hxA | ⟨y, hyC, rfl⟩
    · rcases hy with hxB | ⟨y, hyC, rfl⟩
      · exact Set.disjoint_left.mp hd hxA hxB
      · exact hyC (hAC hxA)
    · rcases hy with hyB | ⟨z, hzC, he⟩
      · exact hCB hyC hyB
      · have he' : z = y := Subtype.ext he
        exact hzC (he' ▸ hyC)
  obtain ⟨f, hfA, hfB, hf⟩ := exists_continuous_zero_one_of_isClosed
    (hA.union hC0) (hB.union hC1) hdisj
  refine ⟨f, fun x hx ↦ hfA (Or.inl hx), fun x hx ↦ hfB (Or.inl hx), ?_, hf⟩
  intro x hx
  by_cases hxc : (⟨x, hx⟩ : K) ∈ C
  · exact Or.inl (hfA (Or.inr ⟨⟨x, hx⟩, hxc, rfl⟩))
  · exact Or.inr (hfB (Or.inr ⟨⟨x, hx⟩, hxc, rfl⟩))

/-- Two closed sets can be separated by signs without a zero on a compact
 totally disconnected set. -/
theorem exists_continuous_nonzero_on_compact {X : Type*} [TopologicalSpace X]
    [T2Space X] [NormalSpace X] {K A B : Set X}
    (hK : IsCompact K) (ht : IsTotallyDisconnected K)
    (hA : IsClosed A) (hB : IsClosed B) (hd : Disjoint A B) :
    ∃ g : C(X, ℝ), EqOn g (fun _ ↦ -1) A ∧ EqOn g 1 B ∧
      ∀ x ∈ K, g x ≠ 0 := by
  obtain ⟨f, hfA, hfB, hfK, _⟩ := exists_continuous_binary_on_compact hK ht hA hB hd
  let g : C(X, ℝ) := ⟨fun x ↦ 2 * f x - 1, by fun_prop⟩
  refine ⟨g, ?_, ?_, ?_⟩
  · intro x hx
    change 2 * f x - 1 = -1
    rw [hfA hx]
    norm_num
  · intro x hx
    change 2 * f x - 1 = 1
    rw [hfB hx]
    norm_num
  · intro x hx
    change 2 * f x - 1 ≠ 0
    rcases hfK x hx with h | h <;> rw [h] <;> norm_num

/-- Disjoint nonempty open sets admit a continuous signed separator whose zero set
is exactly the complement of their union. -/
theorem exists_signed_separator {X : Type*} [MetricSpace X] {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hUn : U.Nonempty) (hVn : V.Nonempty)
    (hd : Disjoint U V) :
    ∃ f : C(X, ℝ), (∀ x ∈ U, 0 < f x) ∧ (∀ x ∈ V, f x < 0) ∧
      ∀ x, f x = 0 ↔ x ∉ U ∪ V := by
  have hUc : Uᶜ.Nonempty := by
    obtain ⟨x, hx⟩ := hVn
    exact ⟨x, fun hxU ↦ Set.disjoint_left.mp hd hxU hx⟩
  have hVc : Vᶜ.Nonempty := by
    obtain ⟨x, hx⟩ := hUn
    exact ⟨x, fun hxV ↦ Set.disjoint_left.mp hd hx hxV⟩
  let f : C(X, ℝ) := ⟨fun x ↦ Metric.infDist x Uᶜ - Metric.infDist x Vᶜ,
    (Metric.continuous_infDist_pt Uᶜ).sub (Metric.continuous_infDist_pt Vᶜ)⟩
  have hp : ∀ x ∈ U, 0 < f x := by
    intro x hx
    have hp := (hU.isClosed_compl.notMem_iff_infDist_pos hUc).mp (by simpa using hx)
    have hz := Metric.infDist_zero_of_mem
      (show x ∈ Vᶜ from fun hxV ↦ Set.disjoint_left.mp hd hx hxV)
    change 0 < Metric.infDist x Uᶜ - Metric.infDist x Vᶜ
    rwa [hz, sub_zero]
  have hn : ∀ x ∈ V, f x < 0 := by
    intro x hx
    have hp := (hV.isClosed_compl.notMem_iff_infDist_pos hVc).mp (by simpa using hx)
    have hz := Metric.infDist_zero_of_mem
      (show x ∈ Uᶜ from fun hxU ↦ Set.disjoint_left.mp hd hxU hx)
    change Metric.infDist x Uᶜ - Metric.infDist x Vᶜ < 0
    rw [hz]
    linarith
  refine ⟨f, hp, hn, fun x ↦ ⟨?_, ?_⟩⟩
  · intro he hx
    rcases hx with hx | hx
    · have := hp x hx
      linarith
    · have := hn x hx
      linarith
  · intro hx
    change Metric.infDist x Uᶜ - Metric.infDist x Vᶜ = 0
    rw [Metric.infDist_zero_of_mem (show x ∈ Uᶜ from fun h ↦ hx (Or.inl h)),
      Metric.infDist_zero_of_mem (show x ∈ Vᶜ from fun h ↦ hx (Or.inr h)), sub_self]

end TopologyByExample.PlaneSeparation

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.RankedCuts
section _Consolidated_008

/-!
# Connected sets in a topology generated by ranked cuts

Each cut has two open sides. A point on neither side cannot use this cut
in a basic neighbourhood. Suppose a set realizes all finite side assignments,
and one can also omit any one cut while prescribing sides at finitely many
other cuts of at least its rank. Then the set is connected. In a separation,
opposite basic neighbourhoods would have to disagree at arbitrarily high ranks.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.FilterCuts

variable {I X : Type} (c : I → X → Option Bool)

/-- A basic neighbourhood of `x` contained in `U`, using the cuts in `K`. -/
private def Patch (U : Set X) (x : X) (K : Finset I) : Prop :=
  (∀ i ∈ K, (c i x).isSome) ∧ ∀ y, (∀ i ∈ K, c i y = c i x) → y ∈ U

/-- The topology generated by the open sides of the cuts. -/
private abbrev cutTopology : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ K, Patch c U x K
  isOpen_univ _ _ := ⟨∅, by simp, fun _ _ ↦ mem_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    classical
    obtain ⟨K, hk, hku⟩ := hu x hx.1
    obtain ⟨L, hl, hlv⟩ := hv x hx.2
    refine ⟨K ∪ L, fun i hi ↦ (Finset.mem_union.mp hi).elim (hk i) (hl i), fun y hy ↦ ?_⟩
    exact ⟨hku y fun i hi ↦ hy i (Finset.mem_union.mpr (.inl hi)),
      hlv y fun i hi ↦ hy i (Finset.mem_union.mpr (.inr hi))⟩
  isOpen_sUnion _ hu x hx := by
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨K, hk, hku⟩ := hu U hU x hxU
    exact ⟨K, hk, fun y hy ↦ mem_sUnion.mpr ⟨U, hU, hku y hy⟩⟩

private theorem side_open (i : I) (b : Bool) :
    @IsOpen X (cutTopology c) {x | c i x = some b} := by
  intro x hx
  change c i x = some b at hx
  refine ⟨{i}, ?_, fun y hy ↦ (hy i (Finset.mem_singleton_self i)).trans hx⟩
  simpa only [Finset.mem_singleton, forall_eq] using (show (c i x).isSome by simp [hx])

variable {c} {S U V : Set X}

/-- If the two patches agree where a prescription is required, one assignment
matches both of them there. -/
private theorem combine {x y : X} {K L : Finset I}
    (hx : Patch c U x K) (hy : Patch c V y L) (P : I → Prop)
    (h : ∀ i ∈ K, i ∈ L → P i → c i x = c i y) :
    ∃ v : I → Bool, (∀ i ∈ K, P i → some (v i) = c i x) ∧
      ∀ i ∈ L, P i → some (v i) = c i y := by
  classical
  have aux (a : Option Bool) (ha : a.isSome) : some (a.getD false) = a := by
    cases a <;> simp_all only [Option.isSome_none, Bool.false_eq_true, Option.getD_some]
  refine ⟨fun i ↦ (if i ∈ K then c i x else c i y).getD false, ?_, ?_⟩
  · intro i hi _
    simpa only [hi, ↓reduceIte] using aux _ (hx.1 i hi)
  · intro i hi hp
    by_cases hk : i ∈ K
    · simpa only [hk, ↓reduceIte, h i hk hi hp] using aux _ (hy.1 i hi)
    · simpa only [hk, ↓reduceIte] using aux _ (hy.1 i hi)

/-- Every pair of opposite patches disagrees somewhere in the specified region. -/
private def Conflict (c : I → X → Option Bool) (U V : Set X) (P : I → Prop) : Prop :=
  ∀ ⦃x y K L⦄, Patch c U x K → Patch c V y L → ∃ i ∈ K, i ∈ L ∧ P i ∧ c i x ≠ c i y

private theorem first_conflict
    (realize : ∀ (K : Finset I) (v : I → Bool), ∃ x ∈ S, ∀ t ∈ K, c t x = some (v t))
    (hd : ¬(S ∩ (U ∩ V)).Nonempty) : Conflict c U V (fun _ ↦ True) := by
  classical
  intro x y K L hx hy
  by_contra! h
  obtain ⟨v, hv, hw⟩ := combine hx hy (fun _ ↦ True) h
  obtain ⟨z, hz, he⟩ := realize (K ∪ L) v
  exact hd ⟨z, hz, hx.2 z fun i hi ↦
    (he i (Finset.mem_union.mpr (.inl hi))).trans (hv i hi trivial),
    hy.2 z fun i hi ↦ (he i (Finset.mem_union.mpr (.inr hi))).trans (hw i hi trivial)⟩

variable {r : I → ℕ}

/-- Remove a cut of least available rank from the possible conflicts. -/
private theorem remove_cut (hu : @IsOpen X (cutTopology c) U)
    (hv : @IsOpen X (cutTopology c) V) (hs : S ⊆ U ∪ V)
    (skip : ∀ (i : I) (K : Finset I) (v : I → Bool), i ∉ K → (∀ t ∈ K, r i ≤ r t) →
      ∃ x ∈ S, c i x = none ∧ ∀ t ∈ K, c t x = some (v t))
    {P : I → Prop} (hP : Conflict c U V P) (i : I) (hi : ∀ t, P t → r i ≤ r t) :
    Conflict c U V (fun t ↦ P t ∧ t ≠ i) := by
  classical
  intro x y K L hx hy
  by_contra! h
  let Q := fun t ↦ P t ∧ t ≠ i
  obtain ⟨v, hK, hL⟩ := combine hx hy Q h
  obtain ⟨z, hz, hzi, he⟩ := skip i ((K ∪ L).filter Q) v
    (fun he ↦ (Finset.mem_filter.mp he).2.2 rfl)
    (fun t ht ↦ hi t (Finset.mem_filter.mp ht).2.1)
  have free {t : I} (ht : (c t z).isSome) : t ≠ i := by
    rintro rfl
    simp [hzi] at ht
  rcases hs hz with hzu | hzv
  · obtain ⟨M, hm⟩ := hu z hzu
    obtain ⟨t, ht, hl, hp, hn⟩ := hP hm hy
    have hq : Q t := ⟨hp, free (hm.1 t ht)⟩
    exact hn ((he t (Finset.mem_filter.mpr ⟨Finset.mem_union.mpr (.inr hl), hq⟩)).trans
      (hL t hl hq))
  · obtain ⟨M, hm⟩ := hv z hzv
    obtain ⟨t, hk, ht, hp, hn⟩ := hP hx hm
    have hq : Q t := ⟨hp, free (hm.1 t ht)⟩
    exact hn ((he t (Finset.mem_filter.mpr ⟨Finset.mem_union.mpr (.inl hk), hq⟩)).trans
      (hK t hk hq)).symm

private theorem preconnected (r : I → ℕ)
    (realize : ∀ (K : Finset I) (v : I → Bool), ∃ x ∈ S, ∀ t ∈ K, c t x = some (v t))
    (skip : ∀ (i : I) (K : Finset I) (v : I → Bool), i ∉ K → (∀ t ∈ K, r i ≤ r t) →
      ∃ x ∈ S, c i x = none ∧ ∀ t ∈ K, c t x = some (v t)) :
    @IsPreconnected X (cutTopology c) S := by
  classical
  rintro U V hu hv hs ⟨x, -, hx⟩ ⟨y, -, hy⟩
  by_contra hd
  have high (n : ℕ) : Conflict c U V (fun t ↦ n ≤ r t) := by
    induction n with
    | zero => simpa only [Nat.zero_le] using first_conflict realize hd
    | succ n ih =>
      have avoid (E : Finset I) (he : ∀ i ∈ E, r i = n) :
          Conflict c U V (fun t ↦ n ≤ r t ∧ t ∉ E) := by
        induction E using Finset.induction_on with
        | empty => simpa using ih
        | @insert i E _ prev =>
          have hp := prev (fun j hj ↦ he j (Finset.mem_insert_of_mem hj))
          have hi := he i (Finset.mem_insert_self i E)
          have h := remove_cut hu hv hs skip hp i (fun t ht ↦ hi ▸ ht.1)
          simpa only [Finset.mem_insert, not_or, and_assoc, and_left_comm, and_comm] using h
      intro a b K L ha hb
      obtain ⟨t, hk, hl, ⟨ht, hn⟩, ne⟩ :=
        avoid (K.filter fun i ↦ r i = n) (fun _ h ↦ (Finset.mem_filter.mp h).2) ha hb
      exact ⟨t, hk, hl, lt_of_le_of_ne ht (fun h ↦ hn (Finset.mem_filter.mpr ⟨hk, h.symm⟩)), ne⟩
  obtain ⟨K, hk⟩ := hu x hx
  obtain ⟨L, hl⟩ := hv y hy
  obtain ⟨t, ht, -, hh, -⟩ := high (K.sup r + 1) hk hl
  exact Nat.not_succ_le_self _ (hh.trans (Finset.le_sup ht))

/-- The two finite pattern conditions make the members of the filter connected.
Cuts separating each nonmember give the converse for nondegenerate sets. -/
public theorem topology_of_cuts (c : I → X → Option Bool) (r : I → ℕ) (F : Filter X)
    (large : ∀ S ∈ F, Set.Nontrivial S)
    (realize : ∀ S ∈ F, ∀ (K : Finset I) (v : I → Bool),
      ∃ x ∈ S, ∀ t ∈ K, c t x = some (v t))
    (skip : ∀ S ∈ F, ∀ (i : I) (K : Finset I) (v : I → Bool),
      i ∉ K → (∀ t ∈ K, r i ≤ r t) → ∃ x ∈ S, c i x = none ∧ ∀ t ∈ K, c t x = some (v t))
    (sep : ∀ S ∉ F, ∀ x y, x ≠ y →
      ∃ i, c i x = some false ∧ c i y = some true ∧ ∀ z ∈ S, (c i z).isSome) :
    ∃ _ : TopologicalSpace X, T2Space X ∧ ∀ S : Set X, S ∈ F ↔ IsConnected S ∧ S.Nontrivial := by
  let := cutTopology c
  have disj (i : I) : Disjoint {x | c i x = some false} {x | c i x = some true} := by
    apply Set.disjoint_left.mpr
    intro x hx hy
    exact Bool.false_ne_true (Option.some.inj ((show c i x = some false from hx).symm.trans hy))
  refine ⟨cutTopology c, ⟨fun x y hxy ↦ ?_⟩, fun S ↦ ⟨fun hs ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨i, hx, hy, -⟩ := sep ∅ (fun h ↦ (large _ h).nonempty.ne_empty rfl) x y hxy
    exact ⟨_, _, side_open c i false, side_open c i true, hx, hy, disj i⟩
  · exact ⟨⟨(large S hs).nonempty, preconnected r (realize S hs) (skip S hs)⟩, large S hs⟩
  · by_contra hs
    obtain ⟨x, hx, y, hy, hxy⟩ := h.2
    obtain ⟨i, hix, hiy, cover⟩ := sep S hs x y hxy
    have sub : S ⊆ {z | c i z = some false} ∪ {z | c i z = some true} := by
      intro z hz
      have he := cover z hz
      change c i z = some false ∨ c i z = some true
      cases hcz : c i z with
      | none => simp [hcz] at he
      | some b => cases b <;> simp
    obtain ⟨z, -, hz, hw⟩ := h.1.2 _ _ (side_open c i false) (side_open c i true) sub
      ⟨x, hx, hix⟩ ⟨y, hy, hiy⟩
    exact Set.disjoint_left.mp (disj i) hz hw

end TopologyByExample.FilterCuts

end _Consolidated_008

-- Source: TopologyByExample.Theorems.SeparatedRealSubsets
section _Consolidated_009

/-!
# Disjoint real subsets and interval identifications

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.SeparatedRealSubsets

/-- A union of two disjoint relatively open sets is their topological sum. -/
def unionHomeomorph {X : Type*} [TopologicalSpace X] (s t : Set X)
    (hd : Disjoint s t) (hs : IsOpen (Subtype.val ⁻¹' s : Set ↥(s ∪ t)))
    (ht : IsOpen (Subtype.val ⁻¹' t : Set ↥(s ∪ t))) :
    (s ∪ t : Set X) ≃ₜ s ⊕ t := by
  classical
  exact ((Equiv.Set.union hd).symm.toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal.subtype_mk _,
      continuous_subtypeVal.subtype_mk _⟩)
    (isOpenMap_sum.mpr ⟨(Topology.IsOpenEmbedding.inclusion subset_union_left hs).isOpenMap,
      (Topology.IsOpenEmbedding.inclusion subset_union_right ht).isOpenMap⟩)).symm

/-- An omitted cut point separates the two parts of a real subspace. -/
def cutHomeomorph (s t : Set ℝ) (c : ℝ) (hs : s ⊆ Iio c) (ht : t ⊆ Ioi c) :
    (s ∪ t : Set ℝ) ≃ₜ s ⊕ t := by
  have hd : Disjoint s t := Set.disjoint_left.mpr (fun x hx hy ↦
    (lt_asymm (hs hx) (ht hy)))
  apply unionHomeomorph s t hd
  · have he : (Subtype.val ⁻¹' s : Set ↥(s ∪ t)) = Subtype.val ⁻¹' Iio c := by
      ext x
      exact ⟨fun h ↦ hs h, fun h ↦ x.property.resolve_right (fun hx ↦ lt_asymm h (ht hx))⟩
    rw [he]
    exact isOpen_Iio.preimage continuous_subtypeVal
  · have he : (Subtype.val ⁻¹' t : Set ↥(s ∪ t)) = Subtype.val ⁻¹' Ioi c := by
      ext x
      exact ⟨fun h ↦ ht h, fun h ↦ x.property.resolve_left (fun hx ↦ lt_asymm h (hs hx))⟩
    rw [he]
    exact isOpen_Ioi.preimage continuous_subtypeVal

/-- Affine rescaling identifies any nonempty bounded open interval with `(-1,1)`. -/
def intervalRescale (a b : ℝ) (h : a < b) : Ioo a b ≃ₜ Ioo (-1 : ℝ) 1 where
  toFun x := ⟨(2 * x.val - a - b) / (b - a), by
    constructor
    · rw [lt_div_iff₀ (sub_pos.mpr h)]
      linarith [x.property.1]
    · rw [div_lt_iff₀ (sub_pos.mpr h)]
      linarith [x.property.2]⟩
  invFun y := ⟨((b - a) * y.val + a + b) / 2, by
    constructor <;> nlinarith [y.property.1, y.property.2]⟩
  left_inv x := by
    apply Subtype.ext
    change ((b - a) * ((2 * x.val - a - b) / (b - a)) + a + b) / 2 = x.val
    field_simp
    ring
  right_inv y := by
    apply Subtype.ext
    change (2 * (((b - a) * y.val + a + b) / 2) - a - b) / (b - a) = y.val
    field_simp
    ring
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Every nonempty bounded open real interval is homeomorphic to the real line. -/
def intervalReal (a b : ℝ) (h : a < b) : Ioo a b ≃ₜ ℝ :=
  (intervalRescale a b h).trans (orderIsoIooNegOneOne ℝ).toHomeomorph.symm

end TopologyByExample.SeparatedRealSubsets

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.WellOrder
section _Consolidated_010

/-!
# Well orders: conditional completeness, and uncountable cofinality against perfect normality

In a well-ordered set every nonempty subset has a least element, which is its greatest lower
bound; and a nonempty subset with an upper bound has a least upper bound, the least element of
its (nonempty) set of upper bounds. Mathlib packages this as the structure
`WellFoundedLT.conditionallyCompleteLinearOrderBot`; this file states it as a theorem about the
given order, in the form used for complete linear orders elsewhere in the project
(`TopologyByExample.ProdLex.exists_isLUB_and_exists_isGLB`).

Next, let `α` be a nonempty well order without a greatest element, with the order topology, in
which every countable set is bounded above (for example `ω₁`, or any regular uncountable
cardinal). Then the set of non-isolated points of `α` is closed (in any space, the isolated points
form an open set) but not a Gδ set, so `α` is not perfectly normal. The two ingredients are:

* an open set containing every non-isolated point contains a tail `Set.Ici c`: otherwise there is
  a strictly increasing sequence outside it, whose supremum is a non-isolated point all of whose
  neighbourhoods meet the sequence;
* no tail consists of non-isolated points, since every successor is isolated.

Countably many tails have a common tail, as the countable set of their starting points is bounded.

## Main statements

* `TopologyByExample.exists_isLUB_and_exists_isGLB_of_wellFoundedLT`: in a well order, every
  nonempty subset with an upper bound has a least upper bound, and every nonempty subset has a
  greatest lower bound.
* `TopologyByExample.isOpen_singleton_succ`: in a linear order with the order topology, the
  successor of any point is isolated.
* `TopologyByExample.isClosed_setOf_not_isOpen_singleton`: the non-isolated points of any space
  form a closed set.
* `TopologyByExample.not_isGδ_setOf_not_isOpen_singleton`: in a well order as above they do not
  form a Gδ set.
* `TopologyByExample.not_perfectlyNormalSpace_of_bddAbove_of_countable`: such a well order is not
  perfectly normal.

## Tags

well order, conditionally complete, least upper bound, ordinal, ω₁, uncountable cofinality,
Gδ set, perfectly normal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- In a well order, every nonempty subset with an upper bound has a least upper bound, and every
nonempty subset has a greatest lower bound (its least element). -/
theorem exists_isLUB_and_exists_isGLB_of_wellFoundedLT {α : Type*} [LinearOrder α]
    [WellFoundedLT α] :
    (∀ s : Set α, s.Nonempty → BddAbove s → ∃ x, IsLUB s x) ∧
      ∀ s : Set α, s.Nonempty → ∃ x, IsGLB s x := by
  have least (t : Set α) (ht : t.Nonempty) : IsLeast t (wellFounded_lt.min t ht) :=
    ⟨wellFounded_lt.min_mem t ht, fun _ hy ↦ not_lt.1 (wellFounded_lt.not_lt_min t hy)⟩
  exact ⟨fun s _ hb ↦ ⟨_, least _ hb⟩, fun s hs ↦ ⟨_, (least s hs).isGLB⟩⟩

/-- In any topological space, the non-isolated points form a closed set. -/
theorem isClosed_setOf_not_isOpen_singleton {X : Type*} [TopologicalSpace X] :
    IsClosed {x : X | ¬IsOpen ({x} : Set X)} := by
  rw [← isOpen_compl_iff]
  convert isOpen_biUnion (s := {x : X | IsOpen ({x} : Set X)}) fun x hx ↦ hx using 1
  ext x
  simp

variable {α : Type*} [LinearOrder α] [WellFoundedLT α] [TopologicalSpace α] [OrderTopology α]

/-- In a linear order with the order topology and no greatest element, the successor `a + 1` of
any point is isolated: `{a + 1}` is the open set `(a, a + 2)`. -/
theorem isOpen_singleton_succ {β : Type*} [LinearOrder β] [SuccOrder β] [NoMaxOrder β]
    [TopologicalSpace β] [OrderTopology β] (a : β) : IsOpen ({Order.succ a} : Set β) := by
  convert isOpen_Ioo (a := a) (b := Order.succ (Order.succ a)) using 1
  ext y
  simp only [mem_singleton_iff, mem_Ioo]
  constructor
  · rintro rfl
    exact ⟨Order.lt_succ a, Order.lt_succ _⟩
  · rintro ⟨h₁, h₂⟩
    exact le_antisymm (Order.lt_succ_iff.1 h₂) (Order.succ_le_of_lt h₁)

/-- In a well order with the order topology, every point other than a greatest element has an
isolated point above it, its successor. -/
theorem exists_le_isOpen_singleton_of_wellFoundedLT [NoMaxOrder α] (c : α) :
    ∃ x, c ≤ x ∧ IsOpen ({x} : Set α) :=
  let := SuccOrder.ofLinearWellFoundedLT α
  ⟨Order.succ c, Order.le_succ c, isOpen_singleton_succ c⟩

/-- In a well order with the order topology in which every countable set is bounded above, an
open set containing every non-isolated point contains a tail. -/
theorem exists_Ici_subset_of_setOf_not_isOpen_singleton_subset [NoMaxOrder α] [Nonempty α]
    (h : ∀ s : Set α, s.Countable → BddAbove s) {U : Set α} (hU : IsOpen U)
    (hLU : {x : α | ¬IsOpen ({x} : Set α)} ⊆ U) : ∃ c, Ici c ⊆ U := by
  by_contra! hc
  choose f hcf hfU using fun c ↦ not_subset.1 (hc c)
  choose g hg using fun c : α ↦ exists_gt c
  let a : ℕ → α := fun n ↦ Nat.rec (f (Classical.arbitrary α)) (fun _ x ↦ f (g x)) n
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ (hg (a n)).trans_le (hcf (g (a n)))
  have haU (n : ℕ) : a n ∉ U := by
    cases n with
    | zero => exact hfU _
    | succ n => exact hfU _
  obtain ⟨s, hs⟩ := exists_isLUB_and_exists_isGLB_of_wellFoundedLT.1 _ (range_nonempty a)
    (h _ (countable_range a))
  -- every neighbourhood of the supremum meets the sequence
  have hmeet {V : Set α} (hV : V ∈ 𝓝 s) : ∃ n, a n ∈ V := by
    obtain ⟨l, hl, hlV⟩ := exists_Ioc_subset_of_mem_nhds hV
      ⟨a 0, (ha (Nat.zero_lt_one)).trans_le (hs.1 (mem_range_self 1))⟩
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (lt_isLUB_iff hs).1 hl
    exact ⟨n, hlV ⟨hn, hs.1 (mem_range_self n)⟩⟩
  have hsL : ¬IsOpen ({s} : Set α) := fun hs' ↦ by
    obtain ⟨n, hn⟩ := hmeet (hs'.mem_nhds rfl)
    exact (ha (Nat.lt_succ_self n)).not_ge (hn ▸ hs.1 (mem_range_self (n + 1)))
  obtain ⟨n, hn⟩ := hmeet (hU.mem_nhds (hLU hsL))
  exact haU n hn

/-- In a nonempty well order without a greatest element, with the order topology, in which every
countable set is bounded above, the non-isolated points do not form a Gδ set. -/
theorem not_isGδ_setOf_not_isOpen_singleton [NoMaxOrder α] [Nonempty α]
    (h : ∀ s : Set α, s.Countable → BddAbove s) :
    ¬IsGδ {x : α | ¬IsOpen ({x} : Set α)} := by
  intro hG
  obtain ⟨U, hUo, hU⟩ := isGδ_iff_eq_iInter_nat.1 hG
  choose c hc using fun n ↦ exists_Ici_subset_of_setOf_not_isOpen_singleton_subset h (hUo n)
    (hU ▸ iInter_subset _ n)
  obtain ⟨b, hb⟩ := h _ (countable_range c)
  obtain ⟨x, hbx, hx⟩ := exists_le_isOpen_singleton_of_wellFoundedLT b
  have : x ∈ ⋂ n, U n :=
    mem_iInter.2 fun n ↦ hc n ((hb (mem_range_self n)).trans hbx)
  rw [← hU] at this
  exact this hx

/-- A nonempty well order without a greatest element, with the order topology, in which every
countable set is bounded above (such as `ω₁`) is not perfectly normal. -/
theorem not_perfectlyNormalSpace_of_bddAbove_of_countable [NoMaxOrder α] [Nonempty α]
    (h : ∀ s : Set α, s.Countable → BddAbove s) : ¬PerfectlyNormalSpace α := fun _ ↦
  not_isGδ_setOf_not_isOpen_singleton h isClosed_setOf_not_isOpen_singleton.isGδ

end TopologyByExample

end
end _Consolidated_010
