/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.VaughanSpace
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.Compactness
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# A convex space containing Vaughan's space as a closed subspace

Use the clopen subsets of Vaughan's space as coordinates. Evaluation at each
point gives a vertex, and linear inequalities make the convex extension a
union of compact sets indexed by the countable ordinals. These compact sets
contain the closures of countable subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace Topology Set Filter

namespace TopologyByExample.OpenProblems.Resolved.ConvexVaughanExtension

open VaughanSpace

private abbrev V := VaughanSpace
private abbrev E := Clopens V → ℝ

private def block (a : OmegaOne) : Clopens V :=
  ⟨{x | rank x ≤ a}, isClosed_setOf_rank_le a, isOpen_setOf_rank_le a⟩

private theorem count_points (a : OmegaOne) : (block a : Set V).Countable := by
  classical
  let code : V → OmegaOne × (ℕ ⊕ Option Bool) :=
    fun x ↦ (rank x, match x with
      | pt _ i => Sum.inl i
      | tip _ _ => Sum.inr none
      | top _ _ b => Sum.inr (some b))
  have hi : Function.Injective code := by
    intro x y
    cases x <;> cases y <;> simp [code, rank]
  apply ((OmegaOne.countable_Iic a).prod (countable_univ (α := ℕ ⊕ Option Bool))).preimage hi
    |>.mono
  exact fun x hx ↦ ⟨hx, trivial⟩

private theorem count_cuts (a : OmegaOne) :
    Countable {s : Clopens V // s ≤ block a} := by
  let K := (block a : Set V)
  have : CompactSpace K := isCompact_iff_compactSpace.mp (isCompact_setOf_rank_le a)
  have : Countable K := count_points a
  have : Countable (Clopens K) := Clopens.countable_iff_secondCountable.mpr inferInstance
  let r : {s : Clopens V // s ≤ block a} → Clopens K := fun s ↦
    ⟨Subtype.val ⁻¹' (s.val : Set V), s.val.isClopen.preimage continuous_subtypeVal⟩
  apply Function.Injective.countable (f := r)
  intro s t h
  apply Subtype.ext
  apply SetLike.ext
  intro x
  by_cases hx : x ∈ K
  · exact SetLike.ext_iff.mp h ⟨x, hx⟩
  exact iff_of_false (fun hs ↦ hx (s.property hs)) (fun ht ↦ hx (t.property ht))

private def bounds : Set E :=
  {p | p ∈ Icc (0 : E) 1 ∧ (∀ a b, a ≤ b → p (block a) ≤ p (block b)) ∧
    ∀ a s, 0 ≤ p s - p (s ⊓ block a) ∧ p s - p (s ⊓ block a) ≤ 1 - p (block a)}

private def part (a : OmegaOne) : Set E := bounds ∩ {p | p (block a) = 1}

private def space : Set E := {p | ∃ a, p ∈ part a}

private theorem mono : Monotone part := by
  intro a b h p hp
  exact ⟨hp.1, le_antisymm (hp.1.1.2 _) (hp.2 ▸ hp.1.2.1 a b h)⟩

private theorem compact (a : OmegaOne) : IsCompact (part a) := by
  refine (isCompact_Icc (a := (0 : E)) (b := 1)).of_isClosed_subset ?_ (fun p hp ↦ hp.1.1)
  unfold part bounds
  simp only [ofPred_and, ofPred_forall]
  refine IsClosed.inter ?_ (isClosed_eq (continuous_apply _) continuous_const)
  refine isClosed_Icc.inter (IsClosed.inter ?_ ?_)
  · exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      isClosed_le (continuous_apply _) (continuous_apply _)
  apply isClosed_iInter
  intro i
  apply isClosed_iInter
  intro s
  exact (isClosed_le (continuous_const (y := (0 : ℝ)))
    ((continuous_apply s).sub (continuous_apply (s ⊓ block i)))).inter
    (isClosed_le ((continuous_apply s).sub (continuous_apply (s ⊓ block i)))
      ((continuous_const (y := (1 : ℝ))).sub (continuous_apply (block i))))


private theorem convex : Convex ℝ space := by
  rintro f ⟨i, hi⟩ g ⟨j, hj⟩ a b ha hb hab
  let k := max i j
  obtain ⟨⟨⟨hf, hf'⟩, fm, hd⟩, hfk⟩ := mono (show i ≤ k from le_max_left _ _) hi
  obtain ⟨⟨⟨hg, hg'⟩, gm, he⟩, hgk⟩ := mono (show j ≤ k from le_max_right _ _) hj
  refine ⟨k, ⟨⟨fun s ↦ ?_, fun s ↦ ?_⟩, fun x y h ↦ ?_, fun x s ↦ ?_⟩, ?_⟩
  · exact add_nonneg (mul_nonneg ha (hf s)) (mul_nonneg hb (hg s))
  · change a * f s + b * g s ≤ 1
    exact (add_le_add (mul_le_mul_of_nonneg_left (show f s ≤ 1 from hf' s) ha)
      (mul_le_mul_of_nonneg_left (show g s ≤ 1 from hg' s) hb)).trans (by simpa using hab.le)
  · exact add_le_add (mul_le_mul_of_nonneg_left (fm x y h) ha)
      (mul_le_mul_of_nonneg_left (gm x y h) hb)
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    constructor
    · nlinarith [(hd x s).1, (he x s).1]
    · nlinarith [(hd x s).2, (he x s).2]
  change f (block k) = 1 at hfk
  change g (block k) = 1 at hgk
  simp [hfk, hgk, hab]

private theorem bounded (s : Set space) (hs : s.Countable) : IsCompact (closure s) := by
  choose a ha using fun p : space ↦ p.property
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hs.image a)
  have hc : IsCompact (Subtype.val ⁻¹' part b : Set space) := by
    refine IsInducing.subtypeVal.isCompact_preimage' (compact b) ?_
    rw [Subtype.range_coe]
    exact fun p hp ↦ ⟨b, hp⟩
  exact hc.of_isClosed_subset isClosed_closure (closure_minimal
    (fun p hp ↦ mono (hb (mem_image_of_mem a hp)) (ha p)) hc.isClosed)

local instance : CountablyCompactSpace space := countablyCompactSpace_of_omegaBounded bounded

private theorem gdelta (p : space) : IsGδ ({p} : Set space) := by
  obtain ⟨a, hpa⟩ := p.property
  let T := {s : Clopens V // s ≤ block a}
  have : Countable T := count_cuts a
  have eq : ({p} : Set space) = ⋂ s : T, {q : space | q.val s = p.val s} := by
    ext q
    simp only [mem_singleton_iff, mem_iInter, mem_ofPred_eq]
    refine ⟨fun e _ ↦ by rw [e], fun h ↦ ?_⟩
    obtain ⟨b, hq⟩ := q.property
    have hp1 : p.val (block a) = 1 := hpa.2
    have hq1 : q.val (block a) = 1 := (h ⟨block a, le_rfl⟩).trans hp1
    apply Subtype.ext
    funext s
    have he : q.val (s ⊓ block a) = p.val (s ⊓ block a) := h ⟨_, inf_le_right⟩
    linarith [hpa.1.2.2 a s, hq.1.2.2 a s]
  rw [eq]
  exact IsGδ.iInter fun s ↦ isClosed_singleton.isGδ.preimage
    ((continuous_apply s.val).comp continuous_subtypeVal)

local instance : FirstCountableTopology space :=
  firstCountable_of_countablyCompact_of_gdeltaPoints gdelta

private noncomputable def vertex (x : V) (s : Clopens V) : ℝ :=
  (s : Set V).indicator (fun _ ↦ 1) x

private theorem vertex_mem (x : V) : vertex x ∈ space := by
  classical
  refine ⟨rank x, ⟨⟨fun s ↦ ?_, fun s ↦ ?_⟩, fun i j hij ↦ ?_, fun i s ↦ ?_⟩, ?_⟩
  · change (0 : ℝ) ≤ vertex x s
    simp [vertex, indicator]; split <;> simp
  · change vertex x s ≤ 1
    simp [vertex, indicator]; split <;> simp
  · by_cases h : rank x ≤ i
    · simp [vertex, indicator, show x ∈ block i from h, show x ∈ block j from h.trans hij]
    simp [vertex, indicator, show x ∉ block i from h]
    split <;> simp
  · by_cases hx : rank x ≤ i <;> by_cases hs : x ∈ s
    · simp [vertex, indicator, show x ∈ block i from hx, hs]
    · simp [vertex, indicator, show x ∈ block i from hx, hs]
    · simp [vertex, indicator, show x ∉ block i from hx, hs]
    · simp [vertex, indicator, show x ∉ block i from hx, hs]
  · change vertex x (block (rank x)) = 1
    simp [vertex, indicator, show x ∈ block (rank x) from le_refl (rank x)]

private noncomputable def inc (x : V) : space := ⟨vertex x, vertex_mem x⟩

private theorem closed_copy : IsClosedEmbedding inc := by
  have hc : Continuous inc := Continuous.subtype_mk (continuous_pi fun s ↦
    s.isClopen.continuous_indicator continuous_const) _
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap hc ?_ ?_
  · intro x y h
    by_contra hne
    obtain ⟨A, ha, hx, hs⟩ := exists_isClopen_mem_of_isOpen
      (isClosed_singleton (x := y)).isOpen_compl hne
    have hy : y ∉ A := fun h ↦ hs h rfl
    have e := congrFun (congrArg Subtype.val h) (⟨A, ha⟩ : Clopens V)
    change vertex x ⟨A, ha⟩ = vertex y ⟨A, ha⟩ at e
    simp [vertex, indicator, hx, hy] at e
  intro K hk
  apply isSeqClosed_iff_isClosed.mp
  intro u p hu hp
  obtain ⟨q, hq, φ, hm, ht⟩ := (hk.isCountablyCompact.isSeqCompact.image hc.seqContinuous) hu
  exact (tendsto_nhds_unique ht (hp.comp hm.tendsto_atTop)) ▸ hq

/-- The convex extension of Vaughan's space is first countable and sequentially compact.
The closed copy prevents normality and hence also separability by ω-boundedness. -/
public theorem op11671 : FrontierMined.GeneralObstructionRowMUA11671 := by
  have h : ¬ NormalSpace space := fun _ ↦ VaughanSpace.not_normalSpace closed_copy.normalSpace
  have : LocallyPathConnectedSpace space := convex.locallyPathConnectedSpace
  refine ⟨space, inferInstance, inferInstance, h, inferInstance, inferInstance, ?_, inferInstance⟩
  intro hs
  have : CompactSpace space := compactSpace_of_separableSpace_of_omegaBounded bounded
  exact h inferInstance

end TopologyByExample.OpenProblems.Resolved.ConvexVaughanExtension
