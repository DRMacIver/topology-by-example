/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0316
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp2703
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216
public import TopologyByExample.OpenProblems.Resolved.Helpers.WijsmanBaire
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part03
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part04
public import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.Consolidated.KorovinOrbits
public import TopologyByExample.Theorems.Consolidated.TbeOp3279Part02
public import TopologyByExample.Theorems.Consolidated.WijsmanBaire
import TopologyByExample.Theorems.UltrafilterCardinalities

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part05`

Consolidated from 16 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0791.lean
section _Consolidated_001

/-!
# TBE-OP-0791. A compactum with no homogeneous compact preimage of equal weight

Arhangel'skii, *Coset spaces, algebraically structured mappings, and problems on homogeneity, 1*,
Questions Answers Gen. Topology **35** (2017), Problem 6.5, p. 98, asks whether each compactum
is the continuous image of a homogeneous compactum of the same weight.

The obstruction is Corollary 5.2 of Arhangel'skii and van Mill, *Topological homogeneity*,
in *Recent Progress in General Topology III* (2014), 1–68. No homogeneous compactum of weight
at most the continuum maps continuously onto βℕ. We prove a cardinal bound giving their
Theorem 5.1 for images of countable π-weight. We use basic open sets in the domain to code
the points of the image, with a simultaneous choice of limits by compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0791

open Set Cardinal TbeOp3216 TbeOp4715

variable {H Y : Type} [TopologicalSpace H] [CompactSpace H] [TopologicalSpace Y] [T2Space Y]

/-- Assign a point of a compact space to each member of a π-base of a Hausdorff space.
Every point of the latter has a common preimage under all continuous maps sending each
assigned point into the corresponding member of the π-base. -/
private theorem exists_common_preimage {P : Set (Set Y)} (hP : IsPiBase P) (s : P → H) (y : Y) :
    ∃ x : H, ∀ g : H → Y, Continuous g → (∀ U : P, g (s U) ∈ U.val) → g x = y := by
  -- Refine finitely many neighborhoods at once, then use compactness for all of them.
  let N := {V : Set Y // IsOpen V ∧ y ∈ V}
  let K (V : N) := closure (s '' {U : P | U.val ⊆ V.val})
  have hK : (⋂ V, K V).Nonempty := by
    apply CompactSpace.iInter_nonempty (fun _ ↦ isClosed_closure)
    intro F
    have ho : IsOpen (⋂ V ∈ F, V.val) := isOpen_biInter_finset fun V _ ↦ V.property.1
    obtain ⟨U, hU, hUF⟩ := hP.2 _ ho ⟨y, mem_iInter₂.mpr fun V _ ↦ V.property.2⟩
    refine ⟨s ⟨U, hU⟩, mem_iInter₂.mpr fun V hV ↦ subset_closure ?_⟩
    exact ⟨⟨U, hU⟩, fun _ ha ↦ mem_iInter₂.mp (hUF ha) V hV, rfl⟩
  obtain ⟨x, hx⟩ := hK
  refine ⟨x, fun g hg hs ↦ ?_⟩
  by_contra h
  obtain ⟨W, V, hW, hV, hxW, hyV, hd⟩ := t2_separation h
  have hxV := mem_iInter.mp hx ⟨V, hV, hyV⟩
  obtain ⟨_, ha, U, hUV, rfl⟩ :=
    mem_closure_iff.mp hxV (g ⁻¹' W) (hW.preimage hg) hxW
  exact disjoint_left.mp hd ha (hUV (hs U))

/-- The size of a Hausdorff image of a homogeneous compact space is bounded by the
weight of the domain raised to the π-weight of the image. -/
theorem mk_le_topWeight_pow_topPiWeight (hh : IsHomogeneousSpace H) {f : H → Y}
    (hf : Continuous f) (hsur : Function.Surjective f) : #Y ≤ topWeight H ^ topPiWeight Y := by
  rcases isEmpty_or_nonempty Y with h | h
  · simp
  obtain ⟨y₀⟩ := h
  obtain ⟨B, hB, hcardB⟩ := exists_isTopologicalBasis_mk_eq_topWeight H
  obtain ⟨P, hP, hcardP⟩ := exists_isPiBase_mk_eq_topPiWeight (X := Y)
  have hs : ∀ U : P, ∃ x : H, f x ∈ U.val := by
    intro U
    obtain ⟨y, hy⟩ := (hP.1 _ U.property).2
    obtain ⟨x, rfl⟩ := hsur y
    exact ⟨x, hy⟩
  choose s hs using hs
  -- Move each common preimage to the same point of H.
  choose x hx using exists_common_preimage hP s
  choose e he using fun y ↦ hh (x y) (x y₀)
  let g (y : Y) := f ∘ (e y).symm
  have hg (y : Y) : Continuous (g y) := hf.comp (e y).symm.continuous
  -- Record a basic neighborhood at each moved sample point inside the moved open set.
  have hcode : ∀ y : Y, ∀ U : P, ∃ A : B, e y (s U) ∈ A.val ∧ A.val ⊆ g y ⁻¹' U.val := by
    intro y U
    have hm : e y (s U) ∈ g y ⁻¹' U.val := by simpa [g] using hs U
    obtain ⟨A, hA, ha⟩ := hB.exists_subset_of_mem_open hm ((hP.1 _ U.property).1.preimage (hg y))
    exact ⟨⟨A, hA⟩, ha⟩
  choose code hmem hsub using hcode
  have hinj : Function.Injective code := by
    intro y z hyz
    -- Equal codes imply that g z ∘ e y sends every sample point into its assigned set.
    have h := hx y (g z ∘ e y) ((hg z).comp (e y).continuous) fun U ↦
      hsub z U (by rw [← hyz]; exact hmem y U)
    rw [Function.comp_apply, he y, ← he z] at h
    simpa [g, hx z f hf hs] using h.symm
  calc
    #Y ≤ #(P → B) := mk_le_of_injective hinj
    _ = topWeight H ^ topPiWeight Y := by simp [hcardB, hcardP]

/-- Arhangel'skii–van Mill, Theorem 5.1. A Hausdorff image of countable π-weight of a
homogeneous compact space of weight at most the continuum has size at most the continuum. -/
theorem mk_le_continuum (hh : IsHomogeneousSpace H) {f : H → Y}
    (hf : Continuous f) (hsur : Function.Surjective f) (hw : topWeight H ≤ 𝔠)
    (hp : topPiWeight Y ≤ ℵ₀) : #Y ≤ 𝔠 :=
  calc
    #Y ≤ topWeight H ^ topPiWeight Y := mk_le_topWeight_pow_topPiWeight hh hf hsur
    _ ≤ 𝔠 ^ topPiWeight Y := power_le_power_right hw
    _ ≤ 𝔠 ^ ℵ₀ := power_le_power_left continuum_pos.ne' hp
    _ = 𝔠 := continuum_power_aleph0

/-- The principal ultrafilters give a countable π-base of βℕ. -/
theorem topPiWeight_ultrafilter_nat_le : topPiWeight (Ultrafilter ℕ) ≤ ℵ₀ := by
  let P := range fun n : ℕ ↦ ({pure n} : Set (Ultrafilter ℕ))
  have hP : IsPiBase P := by
    constructor
    · rintro _ ⟨n, rfl⟩
      exact ⟨KorovinOrbits.isOpen_singleton_pure n, singleton_nonempty _⟩
    · intro V hV hne
      obtain ⟨n, hn⟩ := denseRange_pure.exists_mem_open hV hne
      exact ⟨_, ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩
  exact (topPiWeight_le_mk hP).trans (mk_range_le.trans_eq mk_nat)

/-- The standard clopen basis of βℕ is indexed by subsets of ℕ. -/
theorem topWeight_ultrafilter_nat_le : topWeight (Ultrafilter ℕ) ≤ 𝔠 :=
  calc
    _ ≤ #(ultrafilterBasis ℕ) := topWeight_le_of_isTopologicalBasis ultrafilterBasis_is_basis
    _ ≤ #(Set ℕ) := mk_range_le
    _ = 𝔠 := by rw [mk_set, mk_nat, two_power_aleph0]

/-- Arhangel'skii–van Mill, Corollary 5.2. A homogeneous compact space mapping continuously
onto βℕ has weight strictly greater than the continuum. -/
theorem continuum_lt_topWeight (hh : IsHomogeneousSpace H) {f : H → Ultrafilter ℕ}
    (hf : Continuous f) (hsur : Function.Surjective f) : 𝔠 < topWeight H := by
  by_contra! hw
  have h := mk_le_continuum hh hf hsur hw topPiWeight_ultrafilter_nat_le
  rw [UltrafilterCardinalities.stoneCech] at h
  exact (cantor 𝔠).not_ge h

/-- TBE-OP-0791. The example βℕ refutes the equal-weight assertion. -/
theorem disproved : ¬QagtPartQ2.ArhangelskiiEveryCompactumImageOfHomogeneousSameWeight := by
  intro h
  obtain ⟨H, t, f, hH, _, hh, hw, hf, hs⟩ :=
    h (Ultrafilter ℕ) inferInstance inferInstance inferInstance
  exact (continuum_lt_topWeight hh hf hs).not_ge (hw.le.trans topWeight_ultrafilter_nat_le)

end TopologyByExample.OpenProblems.Solutions.TbeOp0791

end
end _Consolidated_001

-- Source: TbeOp0809/Cover.lean
section _Consolidated_002

/-!
# Countable hitting sets for prescribed probes

Each recursion step remembers the current block together with a countable set of
exceptions. After the recursion we keep an uncountable set of stages with the same
kind of exception bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section


variable {X : Type} [MetricSpace X] {f : Spaced O X}

/-- Pairwise disjoint sets simultaneously splitting all specified large sets. -/
theorem split_many (P : O → Set O) (h : ∀ i, ¬(P i).Countable) :
    ∃ S : O → Set O, Pairwise (fun i j ↦ Disjoint (S i) (S j)) ∧
      ∀ i j, ¬(S i ∩ P j).Countable := by
  obtain ⟨e⟩ := repeat_requests
  let label (t : O) := (e t).1
  let task (t : O) := (e (e t).2).1
  obtain ⟨a, ha⟩ := select (fun i : O ↦ {i}) (fun _ ↦ countable_singleton _)
    (fun t N i ↦ i ∈ P (task t) ∧ i ∉ N) (fun t _ hn ↦ fresh (h (task t)) hn)
  have ne {i j} (hij : i < j) : a i ≠ a j :=
    fun he ↦ (ha j).2 (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨hij, he.symm⟩⟩)
  have ai : Injective a := by
    intro i j he
    exact le_antisymm (le_of_not_gt fun h ↦ ne h he.symm) (le_of_not_gt fun h ↦ ne h he)
  let S (i : O) := a '' {t | label t = i}
  refine ⟨S, ?_, ?_⟩
  · intro i j hn
    apply disjoint_left.mpr
    rintro _ ⟨k, hk, rfl⟩ ⟨l, hl, he⟩
    exact hn ((show label k = i from hk).symm.trans ((ai he) ▸ (show label l = j from hl)))
  · intro i j hc
    let t (k : O) := e.symm (i, e.symm (j, k))
    have inj : Injective t := by
      intro k l hk
      exact (Prod.mk.inj (e.symm.injective (Prod.mk.inj (e.symm.injective hk)).2)).2
    apply many_range (ai.comp inj)
    apply Countable.mono _ hc
    rintro _ ⟨k, rfl⟩
    refine ⟨⟨t k, ?_, rfl⟩, ?_⟩
    · simp [t, label]
    · simpa [t, task] using (ha (t k)).1

/-- One of countably many labels occurs uncountably often. -/
theorem thin {J : Type} [Countable J] (label : O → J) :
    ∃ a : O → O, Injective a ∧ ∀ i j, label (a i) = label (a j) := by
  obtain ⟨j, hj⟩ : ∃ j, ¬{i | label i = j}.Countable := by
    by_contra! h
    apply not_countable_univ (α := O)
    apply Countable.mono _ (countable_iUnion h)
    exact fun i _ ↦ mem_iUnion.mpr ⟨label i, rfl⟩
  obtain ⟨a, ha, h⟩ := many hj
  exact ⟨a, ha, fun i k ↦ (show label (a i) = j from h i).trans
    (show label (a k) = j from h k).symm⟩

/-- Extract a countably infinite block within a prescribed part of a probe. -/
theorem choose_block (p : Probe X) (S : Set O) (h : (near f p ∩ S).Infinite) :
    ∃ b : Block f, b.p = p ∧ b.B ⊆ S := by
  let a := Set.Infinite.natEmbedding _ h
  let g (n : ℕ) := (a n).val
  have hs : range g ⊆ near f p ∩ S := by
    rintro _ ⟨n, rfl⟩
    exact (a n).property
  exact ⟨⟨p, range g, infinite_range_of_injective (Subtype.val_injective.comp a.injective),
    countable_range g, hs.trans inter_subset_left⟩, rfl, hs.trans inter_subset_right⟩

private theorem local_block (hn : WNormal X) (q : Probe X) (S : Set O)
    (h : ¬(S ∩ near f q).Countable) (k : ¬(near f q \ S).Countable) :
    ∃ b : Block f, Disjoint (trace f b.p) (trace f q)ᶜ ∧
      ((b.B ⊆ S ∧ (trace f b.p \ S).Countable) ∨ (trace f b.p).Countable) := by
  let M := (trace f q)ᶜ
  let R := S \ M
  have split : Split f M R := by
    refine ⟨fun hc ↦ h (Countable.mono ?_ hc), disjoint_sdiff_left, ?_,
      Or.inr ⟨q, disjoint_compl_right, fun hc ↦ k (Countable.mono ?_ hc)⟩⟩
    · exact fun _ hi ↦ ⟨hi.1, fun hm ↦ hm (near_sub _ _ hi.2)⟩
    · intro hc
      apply k
      apply Countable.mono _ hc
      exact fun _ hi hh ↦ hh.elim (fun hm ↦ hm (near_sub _ _ hi.1)) (fun hr ↦ hi.2 hr.1)
    · exact fun _ hi ↦ ⟨hi.1, fun hr ↦ hi.2 hr.1⟩
  by_cases hl : LargeProbe f M R
  · obtain ⟨p, hd, hc, hp⟩ := hl
    have cs : (trace f p \ S).Countable :=
      Countable.mono (sdiff_subset_sdiff Subset.rfl sdiff_subset) hc
    have hi : (near f p ∩ S).Infinite := by
      intro hf
      apply hp
      apply Countable.mono _ (cs.union hf.countable)
      intro i hi
      by_cases hs : i ∈ S
      · exact Or.inr ⟨hi, hs⟩
      · exact Or.inl ⟨near_sub _ _ hi, hs⟩
    obtain ⟨b, rfl, hb⟩ := choose_block p S hi
    exact ⟨b, hd, Or.inl ⟨hb, cs⟩⟩
  · obtain ⟨p, hd, hc, hi, _⟩ :=
      tails_test hn split hl ∅ countable_empty (fun _ ↦ ∅) (fun _ ↦ countable_empty)
    exact ⟨⟨p, near f p, hi, Countable.mono (near_sub _ _) hc, Subset.rfl⟩, hd, Or.inr hc⟩

/-- A countable set hits every enlarged ball if all the inner traces are uncountable. -/
theorem cover (hn : WNormal X) (q : O → Probe X)
    (h : ∀ j, ¬(near f (q j)).Countable) :
    ∃ N : Set O, N.Countable ∧ ∀ j, ∃ k ∈ N, k ∈ trace f (q j) := by
  classical
  by_contra! hmiss
  obtain ⟨S, hs, hparts⟩ := split_many _ h
  let J := {z : Block f × Set O // z.2.Countable}
  let P (i : O) (N : Set O) (z : J) :=
    Disjoint (trace f z.val.1.p) N ∧ z.val.1.B ⊆ z.val.2 ∧
      ((z.val.1.B ⊆ S i ∧ trace f z.val.1.p \ S i ⊆ z.val.2) ∨
        trace f z.val.1.p ⊆ z.val.2)
  have step (i : O) (N : Set O) (hc : N.Countable) : ∃ z, P i N z := by
    obtain ⟨j, hj⟩ := hmiss N hc
    obtain ⟨k, hk⟩ := exists_ne i
    have hlarge : ¬(near f (q j) \ S i).Countable := by
      intro h'
      apply hparts k j
      apply Countable.mono _ h'
      exact fun _ hm ↦ ⟨hm.2, disjoint_left.mp (hs hk) hm.1⟩
    obtain ⟨b, hd, hb⟩ := local_block hn _ _ (hparts i j) hlarge
    have dn : Disjoint (trace f b.p) N := hd.mono_right (fun _ hy ↦ hj _ hy)
    rcases hb with ⟨hsub, he⟩ | he
    · exact ⟨⟨(b, b.B ∪ (trace f b.p \ S i)), b.small.union he⟩, dn, subset_union_left,
        Or.inl ⟨hsub, subset_union_right⟩⟩
    · exact ⟨⟨(b, trace f b.p), he⟩, dn, b.hit.trans (near_sub _ _), Or.inr Subset.rfl⟩
  obtain ⟨z, hz⟩ := select (fun j : J ↦ j.val.2) (fun j ↦ j.property) P step
  let C (i : O) := (z i).val.1
  let E (i : O) := (z i).val.2
  obtain ⟨a, ha, eq⟩ := thin (fun i ↦ decide ((C i).B ⊆ S i))
  apply no_blocks hn (fun i ↦ C (a i))
  intro i j hij
  apply disjoint_left.mpr
  intro k hk hj
  have prev {m n : O} (hlt : m < n) {w : O} (hw : w ∈ trace f (C n).p) : w ∉ E m :=
    fun h ↦ disjoint_left.mp (hz n).1 hw (mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨hlt, h⟩⟩)
  rcases lt_or_gt_of_ne (ha.ne hij) with hlt | hlt
  · apply prev hlt (near_sub _ _ ((C (a j)).hit hj))
    rcases (hz (a i)).2.2 with ⟨sub, hx⟩ | hx
    · have sub' : (C (a j)).B ⊆ S (a j) :=
        of_decide_eq_true ((eq i j).symm.trans (decide_eq_true sub))
      exact hx ⟨hk, fun h' ↦ disjoint_left.mp (hs (ha.ne hij)) h' (sub' hj)⟩
    · exact hx hk
  · exact prev hlt hk ((hz (a j)).2.1 hj)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809

end
end _Consolidated_002

-- Source: WijsmanBaire/CaoTomita.lean
section _Consolidated_003

/-!
# The Cao–Tomita space and the negative answers to Cao's Questions 4.4 and 4.5

J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris topology*,
Proc. Amer. Math. Soc. 135 (2007), Example 3.3 (read directly): there is a metric space `X`
all of whose finite powers are Baire while its Vietoris hyperspace of nonempty closed sets is not
Baire (`exists_caoTomita`). Here `X` is the space `ctSet A` of `CTDefs.lean` over the well-order
`CTK` of type `𝔠⁺` and the disjoint stationary sets of `CTCardinal.lean`, with the metric
`PiNat.metricSpace` of the ambient countable power of a discrete space (`ctMetric`).

Combined with the reduction of B. Beyer de Ryke, *On Baireness of the Wijsman topology*, preprint,
arXiv:2610.35921 (2026), Theorem 4.1 (see `Reduction.lean`), this refutes Cao's Questions 4.4
and 4.5 as formalized (`not_caoAllFinitePowersBaireWijsmanBaire`,
`not_caoZsilinszkyBaireMetricWijsmanBaire`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Order

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

open TopologyByExample.OpenProblems

/-- The metric on the Cao–Tomita space, restricted from the first-difference metric on the
ambient countable power of a discrete space. Its topology is the subspace topology. -/
@[instance_reducible]
noncomputable def ctMetric {K : Type*} [LinearOrder K] (A : (ℕ → ℕ) → Set K) :
    MetricSpace (ctSet A) :=
  @Subtype.metricSpace _ _ PiNat.metricSpace

/-- **Cao–Tomita, Example 3.3.** There is a metric space all of whose finite powers are Baire
and whose Vietoris hyperspace is not Baire. -/
theorem exists_caoTomita : ∃ (X : Type) (_ : MetricSpace X),
    (∀ n : ℕ, BaireSpace (Fin n → X)) ∧ ¬ BaireSpace (VietorisHyperspace X) := by
  obtain ⟨A, hdisj, hstat, hstar⟩ := exists_disjoint_stationary
  refine ⟨ctSet A, ctMetric A, fun n => ?_, ?_⟩
  · exact baireSpace_pow_ctSet aleph0_lt_cof_CTK mk_Iic_lt_cof
      (by rw [lift_id, cof_CTK]; exact lt_succ _) hstat hstar n
  · exact not_baireSpace_vietoris_ctSet hdisj (fun z => (hstat z).isCofinal) hstar

/-- Cao's Question 4.4 has a negative answer: there is a metric space with all finite powers
Baire whose Wijsman hyperspace is not Baire. -/
theorem not_caoAllFinitePowersBaireWijsmanBaire :
    ¬ QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire := by
  obtain ⟨X, _, h1, h2⟩ := exists_caoTomita
  exact not_caoAllFinitePowers_of X h1 h2

/-- Zsilinszky's question (Cao's Question 4.5) has a negative answer: there is a Baire metric
space whose Wijsman hyperspace is not Baire. -/
theorem not_caoZsilinszkyBaireMetricWijsmanBaire :
    ¬ QagtPartQ2.CaoZsilinszkyBaireMetricWijsmanBaire := by
  obtain ⟨X, _, h1, h2⟩ := exists_caoTomita
  exact not_caoZsilinszky_of X h1 h2

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire

end
end _Consolidated_003

-- Source: TbeOp0809/Transpose.lean
section _Consolidated_004

/-!
# Transposing the incidence between probes and points

For all but countably many points of any prescribed set C, the union of all open
ball traces in C that contain that point and are individually countable is itself
countable. To prove this, first fix rational margins. An uncountable counterexample
then yields a separated set of centres, to which we apply the countable hitting
theorem in the reverse direction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section


variable {X : Type} [MetricSpace X] {f : Spaced O X}

/-- Points that can occur with i in a countable outer trace on C. -/
@[expose] def together (f : Spaced O X) (C : Set O) (i : O) : Set O :=
  {j | j ∈ C ∧ ∃ p, (trace f p ∩ C).Countable ∧ i ∈ trace f p ∧ j ∈ trace f p}

private def same_margin (f : Spaced O X) (C : Set O) (r s : ℚ) (i : O) : Set O :=
  {j | j ∈ C ∧ ∃ p, (trace f p ∩ C).Countable ∧ i ∈ near f p ∧ j ∈ near f p ∧
    p.r = r ∧ p.s = s}

private theorem bounded_gap {p q : Probe X} {r s : ℚ} {i : O}
    (hi : i ∈ near f p) (hj : i ∉ trace f q) (hr : p.r = r) (hs : q.s = s) :
    (s : ℝ) - r ≤ dist p.x q.x := by
  have ha : dist p.x (f.pt i) ≤ r := hr ▸ (show dist _ _ ≤ _ from hi)
  have hb : (s : ℝ) ≤ dist q.x (f.pt i) :=
    hs ▸ le_of_not_gt (show ¬dist q.x (f.pt i) < q.s from hj)
  linarith [dist_triangle q.x p.x (f.pt i), dist_comm q.x p.x]

private theorem margin_small (hn : WNormal X) (f : Spaced O X) (C : Set O) (r s : ℚ) :
    {i | i ∈ C ∧ ¬(same_margin f C r s i).Countable}.Countable := by
  classical
  by_contra h
  obtain ⟨u, hu, hm⟩ := many h
  obtain ⟨e⟩ := repeat_requests
  let task (t : O) := u (e t).1
  let J := {p : Probe X // (trace f p ∩ C).Countable ∧ p.r = r ∧ p.s = s}
  let P (t : O) (N : Set O) (z : J) :=
    task t ∈ near f z.val ∧ ∃ j ∈ near f z.val, j ∈ C ∧ j ∉ N
  have step (t : O) (N : Set O) (hN : N.Countable) : ∃ z, P t N z := by
    obtain ⟨j, ⟨hj, p, hc, hi, hj', hr, hs⟩, h⟩ := fresh (hm (e t).1).2 hN
    exact ⟨⟨p, hc, hr, hs⟩, hi, j, hj', hj, h⟩
  obtain ⟨z, hz⟩ := select (fun a : J ↦ trace f a.val ∩ C)
    (fun a ↦ a.property.1) P step
  let c (i : O) := (z i).val.x
  have gap : (r : ℝ) < s := by
    simpa only [(z ⊥).property.2.1, (z ⊥).property.2.2] using (z ⊥).val.gap
  have sep {i j : O} (hij : i < j) : (s : ℝ) - r ≤ dist (c j) (c i) := by
    obtain ⟨k, hk, hkC, hno⟩ := (hz j).2
    apply bounded_gap (q := (z i).val) hk _ (z j).property.2.1 (z i).property.2.2
    intro hy
    exact hno (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨hij, hy, hkC⟩⟩)
  have pair : Pairwise fun i j ↦ (s : ℝ) - r ≤ dist (c i) (c j) := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with hlt | hlt
    · rw [dist_comm]; exact sep hlt
    · exact sep hlt
  let g : Spaced O X := ⟨c, _, sub_pos.mpr gap, pair⟩
  let q (i : O) : Probe X := ⟨f.pt (u i), r, s, gap⟩
  have hits (i : O) : ¬(near g (q i)).Countable := by
    intro hc
    let a (j : O) := e.symm (i, j)
    have ha : Injective a := fun _ _ he ↦ (Prod.mk.inj (e.symm.injective he)).2
    apply many_range ha
    apply Countable.mono _ hc
    rintro _ ⟨j, rfl⟩
    change dist (f.pt (u i)) (c (a j)) ≤ r
    rw [dist_comm, ← (z (a j)).property.2.1]
    have he : task (a j) = u i := by simp [task, a]
    exact he ▸ (hz (a j)).1
  obtain ⟨N, hN, hcover⟩ := cover hn q hits
  have small : (⋃ k ∈ N, trace f (z k).val ∩ C).Countable :=
    hN.biUnion fun k _ ↦ (z k).property.1
  apply many_range hu
  apply Countable.mono _ small
  rintro _ ⟨i, rfl⟩
  obtain ⟨k, hk, htrace⟩ := hcover i
  refine mem_biUnion hk ⟨?_, (hm i).1⟩
  change dist (z k).val.x (f.pt (u i)) < (z k).val.s
  rw [(z k).property.2.2, dist_comm]
  exact htrace

/-- Only countably many points have uncountable unions of countable traces. -/
theorem together_small (hn : WNormal X) (f : Spaced O X) (C : Set O) :
    {i | i ∈ C ∧ ¬(together f C i).Countable}.Countable := by
  let E (r s : ℚ) := {i | i ∈ C ∧ ¬(same_margin f C r s i).Countable}
  have hc : (⋃ r, ⋃ s, E r s).Countable :=
    countable_iUnion fun r ↦ countable_iUnion fun s ↦ margin_small hn f C r s
  apply Countable.mono _ hc
  rintro i ⟨hi, hn⟩
  by_contra he
  have small (r s) : (same_margin f C r s i).Countable := by
    by_contra h
    exact he (mem_iUnion.mpr ⟨r, mem_iUnion.mpr ⟨s, hi, h⟩⟩)
  apply hn
  apply Countable.mono _ (countable_iUnion fun r ↦ countable_iUnion (small r))
  rintro j ⟨hj, p, hp, hi', hj'⟩
  obtain ⟨r, hr, hgap⟩ := exists_rat_btwn
    (show max (dist p.x (f.pt i)) (dist p.x (f.pt j)) < p.s from max_lt hi' hj')
  obtain ⟨h₁, h₂⟩ := max_lt_iff.mp hr
  exact mem_iUnion.mpr ⟨r, mem_iUnion.mpr
    ⟨p.s, hj, ⟨p.x, r, p.s, hgap⟩, hp, h₁.le, h₂.le, rfl, rfl⟩⟩

private theorem avoid_blocks (hn : WNormal X) (b : O → Block f)
    (hd : Pairwise fun i j ↦ Disjoint (b i).B (b j).B)
    (hs : ∀ i, (trace f (b i).p ∩ (⋃ j, (b j).B)).Countable) : False := by
  classical
  let C := ⋃ j, (b j).B
  let E := {i | i ∈ C ∧ ¬(together f C i).Countable}
  have he : E.Countable := together_small hn f C
  have avoid (N : Set O) (hc : N.Countable) : ∃ i, Disjoint (b i).B N := by
    by_contra h
    have hh (i : O) : ∃ y ∈ (b i).B, y ∈ N := by
      by_contra! h'
      exact h ⟨i, disjoint_left.mpr (fun _ hy ↦ h' _ hy)⟩
    choose y hy hy' using hh
    have hinj : Injective y :=
      fun i j eq ↦ by
        by_contra hne
        exact disjoint_left.mp (hd hne) (hy i) (eq.symm ▸ hy j)
    exact many_range hinj (Countable.mono (range_subset_iff.mpr hy') hc)
  let J := {i | Disjoint (b i).B E}
  let D (i : ↥J) := ⋃ k ∈ (b i.val).B, together f C k
  have sub (i : O) : (b i).B ⊆ C := subset_iUnion (fun i ↦ (b i).B) i
  have small (i : ↥J) : (D i).Countable := by
    apply (b i.val).small.biUnion
    intro k hk
    by_contra he'
    exact disjoint_left.mp i.property hk ⟨sub _ hk, he'⟩
  let P (_ : O) (N : Set O) (i : ↥J) := Disjoint (b i.val).B N
  have step (i N) (hc : N.Countable) : ∃ j, P i N j := by
    obtain ⟨k, hk⟩ := avoid (E ∪ N) (he.union hc)
    exact ⟨⟨k, hk.mono_right subset_union_left⟩, hk.mono_right subset_union_right⟩
  obtain ⟨a, ha⟩ := select D small P step
  let t (i : O) := (a i).val
  have apart {i j} (hij : i < j) {x y : O} (hx : x ∈ (b (t i)).B) (hy : y ∈ (b (t j)).B)
      {p : Probe X} (hp : (trace f p ∩ C).Countable)
      (hx' : x ∈ trace f p) (hy' : y ∈ trace f p) : False := by
    apply disjoint_left.mp (ha j) hy
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨hij, mem_biUnion hx
      ⟨sub _ hy, p, hp, hx', hy'⟩⟩⟩
  apply no_blocks hn (fun i ↦ b (t i))
  intro i j hij
  refine disjoint_left.mpr fun y hy' hy ↦ ?_
  obtain ⟨x, hx⟩ := (b (t i)).inf.nonempty
  have hx' := near_sub _ _ ((b _).hit hx)
  rcases lt_or_gt_of_ne hij with h | h
  · exact apart h hx hy (hs _) hx' hy'
  · exact apart h hy hx (hs _) hy' hx'

/-- The transposition argument eliminates both tail alternatives. -/
theorem no_net (hn : WNormal X) (f : Spaced O X) : False := by
  classical
  obtain ⟨S, hd, hlarge⟩ := split_many (fun _ ↦ univ) (fun _ ↦ not_countable_univ)
  have hs (i) : ¬(S i).Countable := by simpa using hlarge i i
  have hprobe (i) : LargeProbe f ∅ (S i) := by
    by_contra hl
    obtain ⟨j, hj⟩ := exists_ne i
    have split : Split f ∅ (S i) := by
      refine ⟨hs i, disjoint_empty _, ?_, Or.inl rfl⟩
      simp only [empty_union]
      exact fun hc ↦ hs j (Countable.mono (fun _ hy ↦ disjoint_left.mp (hd hj) hy) hc)
    let E := {k | k ∈ (univ : Set O) ∧ ¬(together f univ k).Countable}
    have he : E.Countable := together_small hn f _
    let bad (k : O) := if k ∈ E then (∅ : Set O) else together f univ k
    have small (k : O) : (bad k).Countable := by
      unfold bad
      split
      · exact countable_empty
      · rename_i h
        exact of_not_not fun h' ↦ h ⟨mem_univ _, h'⟩
    obtain ⟨p, _, hc, _, x, hx, hn, y, hy, h⟩ := tails_test hn split hl E he bad small
    apply h
    simp only [bad, ite_eq_right hn]
    exact ⟨mem_univ _, p, Countable.mono inter_subset_left hc,
      near_sub _ _ hx, near_sub _ _ hy⟩
  have blocks (i) : ∃ b : Block f, b.B ⊆ S i ∧ (trace f b.p \ S i).Countable := by
    obtain ⟨p, _, hc, h⟩ := hprobe i
    have inf : (near f p ∩ S i).Infinite := by
      intro hfin
      apply h
      apply Countable.mono _ (hc.union hfin.countable)
      intro j hj
      by_cases hk : j ∈ S i
      · exact Or.inr ⟨hj, hk⟩
      · exact Or.inl ⟨near_sub _ _ hj, hk⟩
    obtain ⟨b, rfl, hb⟩ := choose_block p _ inf
    exact ⟨b, hb, hc⟩
  choose b hb hc using blocks
  apply avoid_blocks hn b (fun i j h ↦ (hd h).mono (hb i) (hb j))
  intro i
  apply Countable.mono _ ((hc i).union (b i).small)
  rintro x ⟨hx, hy⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp hy
  by_cases h : i = j
  · exact Or.inr (h.symm ▸ hj)
  · exact Or.inl ⟨hx, fun hk ↦ disjoint_left.mp (hd h) hk (hb j hj)⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809

end
end _Consolidated_004

-- Source: TbeOp2247.lean
section _Consolidated_005

/-!
# The strong Choquet game on a Wijsman hyperspace

J. Cao, *Three open problems on the Wijsman topology* (Questions and Answers in General
Topology 35 (2017); arXiv:1609.03119), Question 3.9, asks whether `(2^X, T_W(d))` must be strongly
Choquet or strongly `α`-favorable for every compatible metric `d` on a completely metrizable space
`X`; Piątkiewicz and Zsilinszky proved this for locally separable `X`. The answer is yes in
general: player `α` has a winning tactic (`TbeOp2247.all_metrics`, giving also `TbeOp2699`). Fix a
complete compatible metric `ρ`. Given a move `(A, U)`, `α` answers with a neighbourhood `W` of `A`
cut out by a finite lower-distance test and the requirement to hit finitely many small `ρ`-balls
centred in `A`; every finite set with one point in each ball lies in `W`, so a later move forced
inside `W` must contain a whole earlier ball. The radii are chosen from `(A, U)` alone so that the
forced balls shrink geometrically; following them gives `ρ`-Cauchy sequences of centres, and the
closure of the set of eventual centres lies in every move.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents
and by Lean. No published source recording this answer was found; it may well be known. It is not
claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2247

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2

/-- A compatible complete metric gives a winning strategy on the Wijsman hyperspace. -/
theorem proved : CaoCompleteMetricWijsmanStronglyChoquet := by
  intro Y d h
  obtain ⟨σ, legal, win⟩ := all_metrics Y h
  refine ⟨fun n history ↦ σ (history (Fin.last n)).1 (history (Fin.last n)).2,
    fun A U ↦ ⟨fun n hU _ ↦ legal _ _ (hU n le_rfl).1 (hU n le_rfl).2, win A U⟩⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2247

end
end _Consolidated_005

-- Source: TbeOp2699.lean
section _Consolidated_006

/-!
# Strong alpha-favorability for every compatible metric

The stationary-tactic form of Cao's Question 3.9: the Wijsman hyperspace of every completely
metrizable space is strongly `α`-favorable for every compatible metric. This is the tactic
constructed for `TbeOp2247` (`TbeOp2247.all_metrics`); see that file for the argument and its
provenance. Not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2699

open Set Filter Topology TopologicalSpace Function

noncomputable section

open QagtPartQ2

/-- The Wijsman hyperspace of every completely metrizable space is strongly α-favorable. -/
theorem proved : CaoCompletelyMetrizableWijsmanStronglyAlphaFavorable :=
  TbeOp2247.all_metrics

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2699

end
end _Consolidated_006

-- Source: TbeOp2703/SumMetric.lean
section _Consolidated_007

/-!
# A metric separating the auxiliary components by a constant distance

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by
Claude agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Filter Topology TopologicalSpace Function

noncomputable section

open WijsmanBaire Metric

instance (i : ℕ) : MetricSpace (Block i) := @Subtype.metricSpace _ _ PiNat.metricSpace

/-- Each auxiliary metric component contains a block and its isolated test points. -/
abbrev Component (i : ℕ) := AuxSpace (Block i)

/-- The metric sum on which to test the Wijsman topology. -/
@[expose] def Whole := (i : ℕ) × Component i

private theorem diam_bound {i : ℕ} (x y : Component i) : dist x y ≤ 2 := by
  rcases auxSpace_cases x with ⟨a, rfl⟩ | ⟨a, rfl⟩ <;>
    rcases auxSpace_cases y with ⟨b, rfl⟩ | ⟨b, rfl⟩
  · exact (min_le_right ..).trans (by norm_num : (1 : ℝ) ≤ 2)
  · rw [dist_comm, dist_auxPt_auxIncl]
    linarith [auxG_le_one b a]
  · rw [dist_auxPt_auxIncl]
    linarith [auxG_le_one a b]
  · exact auxD_le_two a b

/-- Distance on the sum, with distinct components four units apart. -/
@[expose] def sepDist (x y : Whole) : ℝ :=
  if h : x.1 = y.1 then dist (h ▸ x.2) y.2 else 4

instance : MetricSpace Whole where
  dist := sepDist
  dist_self := by rintro ⟨i, x⟩; simp [sepDist]
  dist_comm := by
    rintro ⟨i, x⟩ ⟨j, y⟩
    by_cases h : i = j
    · subst j; simp [sepDist, dist_comm]
    · simp [sepDist, h, Ne.symm h]
  dist_triangle := by
    rintro ⟨i, x⟩ ⟨j, y⟩ ⟨k, z⟩
    by_cases e : i = j <;> by_cases h : j = k
    · subst k; subst j; simpa [sepDist] using dist_triangle x y z
    · subst j; simp [sepDist, h, dist_nonneg]
    · subst k; simp [sepDist, e, dist_nonneg]
    · by_cases g : i = k
      · subst k; simp [sepDist, e, h]; linarith [diam_bound x z]
      · norm_num [sepDist, e, h, g]
  eq_of_dist_eq_zero := by
    rintro ⟨i, x⟩ ⟨j, y⟩ h
    by_cases e : i = j
    · subst j
      exact congrArg (Sigma.mk i) (show x = y by simpa [sepDist] using h)
    · simp [sepDist, e] at h

/-- Include one component into the metric sum. -/
@[expose] def inc (i : ℕ) (x : Component i) : Whole := ⟨i, x⟩

/-- Distance inside one component is unchanged. -/
theorem dist_inc (i : ℕ) (x y : Component i) : dist (inc i x) (inc i y) = dist x y := by
  change sepDist _ _ = _
  simp [sepDist, inc]
  rfl

/-- Any two points in different components are at distance four. -/
theorem dist_other {i j : ℕ} (h : i ≠ j) (x : Component i) (y : Component j) :
    dist (inc i x) (inc j y) = 4 := by
  change sepDist _ _ = _
  simp [sepDist, inc, h]

/-- A component is an open isometric subspace. -/
theorem inc_openEmbedding (i : ℕ) : IsOpenEmbedding (inc i) := by
  have he := (Isometry.of_dist_eq (dist_inc i)).isEmbedding
  refine ⟨he, Metric.isOpen_iff.mpr ?_⟩
  rintro _ ⟨a, rfl⟩
  refine ⟨1, zero_lt_one, ?_⟩
  rintro ⟨j, b⟩ hb
  by_cases e : i = j
  · subst j; exact mem_range_self b
  · change dist (inc j b) (inc i a) < 1 at hb
    rw [dist_other (Ne.symm e)] at hb
    norm_num at hb

/-- The intersections with the components determine whether a set in the sum is closed. -/
theorem closed_of_traces {F : Set Whole} (h : ∀ i, IsClosed (inc i ⁻¹' F)) : IsClosed F := by
  apply isOpen_compl_iff.mp
  have he : Fᶜ = ⋃ i, inc i '' (inc i ⁻¹' F)ᶜ := by
    ext z
    constructor
    · rintro hz
      exact mem_iUnion.mpr ⟨z.1, z.2, hz, rfl⟩
    · intro hz
      obtain ⟨i, a, ha, rfl⟩ := mem_iUnion.mp hz
      exact ha
  rw [he]
  exact isOpen_iUnion fun i ↦ (inc_openEmbedding i).isOpenMap _ (h i).isOpen_compl

/-- Uniform upper bound on the within-component distances. -/
theorem dist_component_le {i : ℕ} (x y : Component i) : dist x y ≤ 2 := diam_bound x y

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

end
end _Consolidated_007

-- Source: TbeOp1055.lean
section _Consolidated_008

/-!
# A Baire metric space with a non-Baire Wijsman hyperspace

We disprove `QagtPartQ2.CaoZsilinszkyBaireMetricWijsmanBaire`:
Zsilinszky's question (Cao's Question 4.5) asks whether every Baire metric space has a Baire
Wijsman hyperspace.
The answer is no.

The counterexample is the auxiliary space of B. Beyer de Ryke, *On Baireness of the Wijsman
topology*, preprint, arXiv:2610.35921 (2026), Theorem 4.1 and Corollary 4.2, built over the space
of J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris topology*,
Proc. Amer. Math. Soc. 135 (2007), 1565–1573, Example 3.3, whose finite powers are Baire and whose
Vietoris hyperspace is not Baire. Both papers were read directly, as was the proof of Lemma 1 of
W. G. Fleissner and K. Kunen, *Barely Baire spaces*, Fund. Math. 101 (1978), 229–240. The proof
is in the supporting files `WijsmanBaire/CTDefs`, `CTHyper`, `CTLemma32`, `CTPowers`,
`CTCardinal` and `CaoTomita` (the Cao–Tomita space) and `WijsmanBaire/AuxSpace`, `Vietoris`,
`Baire` and `Reduction` (de Ryke's reduction).

The formal proof departs from the published arguments in the following steps, which are our own:

* de Ryke's auxiliary metric space is used as published, but instead of identifying the Vietoris
  hyperspace with an open subspace of the ball hyperspace and quoting Zsilinszky's theorem that
  the ball and Wijsman topologies are Baire together, we transfer the Baire property directly
  between the Vietoris hyperspace of the Cao–Tomita space and an open subset of the Wijsman
  hyperspace of the auxiliary space;
* Cao and Tomita state their Lemma 3.2 without proof, as similar to Fleissner and Kunen's
  Lemma 1; the proof here is our reconstruction of the Fleissner–Kunen argument for tuples,
  using Mathlib's pressing-down lemma;
* the non-Baireness of the Vietoris hyperspace is proved with explicit dense open sets with
  empty intersection rather than with a winning strategy in the Choquet game;
* the disjoint stationary subsets of `𝔠⁺`, recalled without proof by Cao and Tomita, are obtained
  here by an Ulam-matrix argument (only `𝔠` of them, as needed), and they may contain successor
  ordinals as well as ordinals of countable cofinality.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1055

open TopologyByExample.OpenProblems

/-- Zsilinszky's question (Cao's Question 4.5) has a negative answer. -/
theorem disproved : ¬ QagtPartQ2.CaoZsilinszkyBaireMetricWijsmanBaire :=
  TopologyByExample.OpenProblems.Solutions.WijsmanBaire.not_caoZsilinszkyBaireMetricWijsmanBaire

end TopologyByExample.OpenProblems.Solutions.TbeOp1055

end
end _Consolidated_008

-- Source: TbeOp2698.lean
section _Consolidated_009

/-!
# Finite powers Baire do not make the Wijsman hyperspace Baire

We disprove `QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire`:
Cao's Question 4.4 asks whether a metric space `X` all of whose finite powers `Fin n → X` are
Baire must have a Baire Wijsman hyperspace.
The answer is no.

The counterexample is the auxiliary space of B. Beyer de Ryke, *On Baireness of the Wijsman
topology*, preprint, arXiv:2610.35921 (2026), Theorem 4.1 and Corollary 4.2, built over the space
of J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris topology*,
Proc. Amer. Math. Soc. 135 (2007), 1565–1573, Example 3.3, whose finite powers are Baire and whose
Vietoris hyperspace is not Baire. Both papers were read directly, as was the proof of Lemma 1 of
W. G. Fleissner and K. Kunen, *Barely Baire spaces*, Fund. Math. 101 (1978), 229–240. The proof
is in the supporting files `WijsmanBaire/CTDefs`, `CTHyper`, `CTLemma32`, `CTPowers`,
`CTCardinal` and `CaoTomita` (the Cao–Tomita space) and `WijsmanBaire/AuxSpace`, `Vietoris`,
`Baire` and `Reduction` (de Ryke's reduction).

The formal proof departs from the published arguments in the following steps, which are our own:

* de Ryke's auxiliary metric space is used as published, but instead of identifying the Vietoris
  hyperspace with an open subspace of the ball hyperspace and quoting Zsilinszky's theorem that
  the ball and Wijsman topologies are Baire together, we transfer the Baire property directly
  between the Vietoris hyperspace of the Cao–Tomita space and an open subset of the Wijsman
  hyperspace of the auxiliary space;
* Cao and Tomita state their Lemma 3.2 without proof, as similar to Fleissner and Kunen's
  Lemma 1; the proof here is our reconstruction of the Fleissner–Kunen argument for tuples,
  using Mathlib's pressing-down lemma;
* the non-Baireness of the Vietoris hyperspace is proved with explicit dense open sets with
  empty intersection rather than with a winning strategy in the Choquet game;
* the disjoint stationary subsets of `𝔠⁺`, recalled without proof by Cao and Tomita, are obtained
  here by an Ulam-matrix argument (only `𝔠` of them, as needed), and they may contain successor
  ordinals as well as ordinals of countable cofinality.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2698

open TopologyByExample.OpenProblems

/-- Cao's Question 4.4 has a negative answer. -/
theorem disproved : ¬ QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire :=
  TopologyByExample.OpenProblems.Solutions.WijsmanBaire.not_caoAllFinitePowersBaireWijsmanBaire

end TopologyByExample.OpenProblems.Solutions.TbeOp2698

end
end _Consolidated_009

-- Source: TbeOp0316/Extension.lean
section _Consolidated_010

/-!
# Lindelöf groups admitting a perfect map to a metric space

Use a compact factor of the Stone–Čech compactification to choose a separator.
The pullback on its frontier is perfect onto its range and collapses no nondegenerate
continuum. The small inductive dimension comparison supplies the next covering
dimension bound, and the same argument iterates on the closed frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

private abbrev Hilbert := ℕ → unitInterval

private theorem factor_separator {X : Type} [TopologicalSpace X] [NormalSpace X]
    {n : ℕ} (hdim : CoveringDimLe n X) (p : X → Hilbert) (hp : Continuous p)
    (u : X → unitInterval) (hu : Continuous u) :
    ∃ (M : Type) (_ : TopologicalSpace M), T2Space M ∧ CompactSpace M ∧
      SecondCountableTopology M ∧ CoveringDimLe n M ∧
      ∃ (f : X → M) (q : M → Hilbert) (v : M → unitInterval),
        Continuous f ∧ Continuous q ∧ Continuous v ∧ (∀ x, q (f x) = p x) ∧
        (∀ x, v (f x) = u x) := by
  let U : C(StoneCech X, unitInterval) :=
    ⟨stoneCechExtend hu, continuous_stoneCechExtend hu⟩
  have hi (i : ℕ) : Continuous (fun x ↦ p x i) := (continuous_apply i).comp hp
  let P (i : ℕ) : C(StoneCech X, unitInterval) :=
    ⟨stoneCechExtend (hi i), continuous_stoneCechExtend (hi i)⟩
  obtain ⟨M, t, ht, hc, hs, hd, g, hg, _, hfact⟩ :=
    factor (K := StoneCech X) (cozero_iff.mpr hdim) (insert U (range P))
      ((countable_range P).insert U)
  obtain ⟨v, hv, he⟩ := hfact U (mem_insert _ _)
  choose a ha hpa using fun i ↦ hfact (P i) (mem_insert_of_mem _ (mem_range_self _))
  refine ⟨M, t, ht, hc, hs, hd, g ∘ stoneCechUnit, fun z i ↦ a i z, v,
    hg.comp continuous_stoneCechUnit, continuous_pi ha, hv, fun x ↦ funext fun i ↦ ?_, ?_⟩
  · exact (hpa i (stoneCechUnit x)).trans (stoneCechExtend_stoneCechUnit (hi i) x)
  · exact fun x ↦ (he (stoneCechUnit x)).trans (stoneCechExtend_stoneCechUnit hu x)

private theorem restrict_cube {X : Type} [TopologicalSpace X] (p : X → Hilbert)
    (hp : Continuous p) (hc : IsClosedMap (rangeFactorization p))
    (hk : ∀ y, IsCompact (p ⁻¹' {y})) (F : Set X) (hF : IsClosed F) :
    IsClosedMap (rangeFactorization (p ∘ (Subtype.val : F → X))) ∧
      ∀ y, IsCompact ((p ∘ (Subtype.val : F → X)) ⁻¹' {y}) := by
  have hm : MapsTo p F univ := mapsTo_univ _ _
  obtain ⟨hclosed, hcomp⟩ := perfect_restrict p hc hk F hF univ hm
  exact enrich _ (hp.restrict hm) hclosed hcomp (p ∘ Subtype.val)
    (hp.comp continuous_subtypeVal) (fun y ↦ ⟨y, mem_univ _⟩)
    (continuous_id.subtype_mk _) (fun _ ↦ rfl)

private theorem perfect_large {X : Type} [TopologicalSpace X] [T2Space X] [NormalSpace X]
    [LindelofSpace X] {n : ℕ} (hdim : CoveringDimLe n X)
    (p : X → Hilbert) (hp : Continuous p) (hc : IsClosedMap (rangeFactorization p))
    (hk : ∀ y, IsCompact (p ⁻¹' {y}))
    (hl : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton) :
    LargeInductiveDimLe n X := by
  induction n generalizing X with
  | zero => exact TbeOp1242.largeInductiveDimLe_zero_of_coveringDimLe_zero hdim
  | succ n ih =>
    intro A O hA ho hao
    obtain ⟨w, h0, h1, hw⟩ := exists_continuous_zero_one_of_isClosed hA ho.isClosed_compl
      (disjoint_compl_right.mono_left hao)
    let u (x : X) : unitInterval := ⟨w x, hw x⟩
    obtain ⟨M, t, ht, hcomp, hs, hd, f, q, v, hf, hq, hv, he, hev⟩ :=
      factor_separator hdim p hp u (w.continuous.subtype_mk _)
    obtain ⟨hfc, hfk⟩ := enrich p hp hc hk f hf q hq he
    have h01 : v ⁻¹' {0} ⊆ (v ⁻¹' {1})ᶜ := by
      intro z hz h
      exact zero_ne_one ((show v z = 0 from hz).symm.trans h)
    obtain ⟨W, hwopen, hw0, hw1, hwfr⟩ := compact_large hd _ _
      (isClosed_singleton.preimage hv) (isClosed_singleton.preimage hv).isOpen_compl h01
    let V := f ⁻¹' W
    have hav : A ⊆ V := by
      intro x hx
      exact hw0 (show v (f x) = 0 from (hev x).trans (Subtype.ext (h0 hx)))
    have hvo : V ⊆ O := by
      intro x hx
      by_contra ho'
      exact hw1 hx (show v (f x) = 1 from (hev x).trans (Subtype.ext (h1 ho')))
    refine ⟨V, hwopen.preimage hf, hav, hvo, ?_⟩
    let F := frontier V
    have hF : IsClosed F := isClosed_frontier
    let : LindelofSpace F := isLindelof_iff_lindelofSpace.mp hF.isLindelof
    let : NormalSpace F := hF.isClosedEmbedding_subtypeVal.normalSpace
    have hm : MapsTo f F (frontier W) := hf.frontier_preimage_subset W
    let r := MapsTo.restrict f F (frontier W) hm
    obtain ⟨hrc, hrk⟩ := perfect_restrict f hfc hfk F hF (frontier W) hm
    have hpl : ∀ C : Set F, IsCompact C → IsConnected C →
        (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton := by
      intro C hc' hconn heq
      have h := hl (Subtype.val '' C) (hc'.image continuous_subtypeVal)
        (hconn.image _ continuous_subtypeVal.continuousOn) (by
          rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
          exact heq x hx y hy)
      intro x hx y hy
      exact Subtype.ext (h ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)
    have hrl : ∀ C : Set F, IsCompact C → IsConnected C →
        (∀ x ∈ C, ∀ y ∈ C, r x = r y) → C.Subsingleton := by
      intro C hc' hconn heq
      apply hpl C hc' hconn
      intro x hx y hy
      exact (he x).symm.trans ((congrArg q (congrArg Subtype.val (heq x hx y hy))).trans (he y))
    have hsm := small_of_perfect_light
      (TbeOp1242.smallInductiveDimLe_of_largeInductiveDimLe hwfr) r
      (hf.restrict hm) hrc hrk hrl
    obtain ⟨hcc, hck⟩ := restrict_cube p hp hc hk F hF
    exact ih (dim_of_small hsm) (p ∘ Subtype.val) (hp.comp continuous_subtypeVal) hcc hck hpl

/-- The covering bound implies the large inductive bound for a Lindelöf group with
a perfect map onto a subspace of the countable cube. -/
theorem large_of_perfect_map {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [LindelofSpace G] [LindelofSpace (G × G)] {n : ℕ}
    (hdim : CoveringDimLe n G) (π : G → (ℕ → unitInterval)) (hπ : Continuous π)
    (hc : IsClosedMap (rangeFactorization π)) (hk : ∀ y, IsCompact (π ⁻¹' {y})) :
    LargeInductiveDimLe n G := by
  obtain ⟨p, hp, hl⟩ := light_map hdim
  let f (x : G) (k : ℕ) :=
    if (Nat.unpair k).1 = 0 then π x (Nat.unpair k).2 else p x (Nat.unpair k).2
  have hf : Continuous f := by
    apply continuous_pi
    intro k
    by_cases ht : (Nat.unpair k).1 = 0
    · simpa [f, ht, Function.comp_def] using (continuous_apply (Nat.unpair k).2).comp hπ
    · simpa [f, ht, Function.comp_def] using (continuous_apply (Nat.unpair k).2).comp hp
  let q (z : Hilbert) (i : ℕ) := z (Nat.pair 0 i)
  obtain ⟨hfc, hfk⟩ := enrich π hπ hc hk f hf q (continuous_pi fun i ↦ continuous_apply _)
    (fun x ↦ funext fun i ↦ by simp [q, f])
  refine perfect_large hdim f hf hfc hfk fun C hC hconn h ↦ hl C hC hconn ?_
  intro x hx y hy
  exact funext fun i ↦ by simpa [f] using congrFun (h x hx y hy) (Nat.pair 1 i)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end
end _Consolidated_010

-- Source: TbeOp2703/Traces.lean
section _Consolidated_011

/-!
# Component traces of the Wijsman hyperspace

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by
Claude agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Filter Topology TopologicalSpace Function

noncomputable section

open WijsmanBaire Metric QagtPartQ2

/-- A closed component trace is allowed to be empty. -/
@[ext] structure State (i : ℕ) where
  /-- The part of the closed set in this component. -/
  carrier : Set (Component i)
  /-- Closedness in the component topology. -/
  closed : IsClosed carrier

/-- Use distance four for the trace that is empty. -/
@[expose] def value {i : ℕ} (s : State i) (x : Component i) : ℝ := by
  classical exact if s.carrier.Nonempty then infDist x s.carrier else 4

instance (i : ℕ) : TopologicalSpace (State i) := induced value inferInstance

/-- The trace in each component. -/
@[expose] def traces (F : VietorisHyperspace Whole) (i : ℕ) : State i :=
  ⟨inc i ⁻¹' F.val, F.property.1.preimage (inc_openEmbedding i).continuous⟩

private theorem recovers (F : VietorisHyperspace Whole) (i : ℕ) (x : Component i) :
    value (traces F i) x = infDist (inc i x) F.val := by
  classical
  by_cases h : (traces F i).carrier.Nonempty
  · simp only [value, h, ↓reduceIte]
    apply le_antisymm
    · apply (le_infDist F.property.2).mpr
      rintro ⟨j, y⟩ hy
      by_cases e : i = j
      · subst j
        rw [show (⟨i, y⟩ : Whole) = inc i y from rfl, dist_inc]
        exact infDist_le_dist_of_mem (show y ∈ (traces F i).carrier from hy)
      · obtain ⟨a, ha⟩ := h
        change _ ≤ dist (inc i x) (inc j y)
        rw [dist_other e]
        exact (infDist_le_dist_of_mem ha).trans ((dist_component_le x a).trans (by norm_num))
    · apply (le_infDist h).mpr
      intro y hy
      rw [← dist_inc i]
      exact infDist_le_dist_of_mem (show inc i y ∈ F.val from hy)
  · simp only [value, h, ↓reduceIte]
    have other {z : Whole} (hz : z ∈ F.val) : dist (inc i x) z = 4 := by
      obtain ⟨j, y⟩ := z
      apply dist_other
      rintro rfl
      exact h ⟨y, hz⟩
    obtain ⟨z, hz⟩ := F.property.2
    exact le_antisymm ((le_infDist F.property.2).mpr fun _ hz ↦ (other hz).ge)
      ((infDist_le_dist_of_mem hz).trans (other hz).le)

/-- The Wijsman topology on the hyperspace of the sum, used locally in this file. -/
local instance instWijsmanTraces : TopologicalSpace (VietorisHyperspace Whole) :=
  wijsmanTopology Whole

/-- The Wijsman topology of the sum is induced by its joint trace map. -/
theorem traces_inducing : IsInducing traces := by
  let phot (s : ∀ i, State i) (x : Whole) := value (s x.1) x.2
  have cv (i : ℕ) : Continuous (value (i := i)) := continuous_induced_dom
  have hphot : Continuous phot := continuous_pi fun x ↦ (continuous_apply x.2).comp
    ((cv x.1).comp (continuous_apply x.1))
  have eq : phot ∘ traces = wijsmanMap Whole := by
    funext F x
    exact (recovers F x.1 x.2).trans
      ((isGLB_infDist F.property.2).csInf_eq (F.property.2.image _)).symm
  have hi : IsInducing (phot ∘ traces) := eq ▸ ⟨rfl⟩
  apply IsInducing.of_comp _ hphot hi
  apply continuous_pi
  intro i
  apply continuous_induced_rng.mpr
  apply continuous_pi
  intro x
  have hc : Continuous (wijsmanMap Whole) := continuous_induced_dom
  exact ((continuous_apply (inc i x)).comp hc).congr fun F ↦
    (congrFun (congrFun eq F) (inc i x)).symm

private theorem realise (s : ∀ i, State i) (hne : ∃ i, (s i).carrier.Nonempty) :
    ∃ F, traces F = s := by
  let A := {x : Whole | x.2 ∈ (s x.1).carrier}
  have closed : IsClosed A := closed_of_traces fun i ↦ (s i).closed
  obtain ⟨i, x, hx⟩ := hne
  exact ⟨⟨A, closed, inc i x, hx⟩, funext fun _ ↦ State.ext rfl⟩

/-- The only absent trace tuple is the all-empty tuple, and the traces are dense. -/
theorem traces_dense : DenseRange traces := by
  rw [DenseRange, dense_iff_inter_open]
  intro U ho ⟨s, hs⟩
  obtain ⟨I, w, hw, sub⟩ := isOpen_pi_iff.mp ho s hs
  let k := I.sup id + 1
  have hk : k ∉ I := fun h ↦ by have := Finset.le_sup (f := id) h; dsimp [k] at *; omega
  let t := Function.update s k (⟨univ, isClosed_univ⟩ : State k)
  have he : (t k).carrier = univ := by simp [t]
  obtain ⟨F, hf⟩ := realise t ⟨k, he ▸ ⟨auxPt none, mem_univ _⟩⟩
  refine ⟨t, sub (fun i hi ↦ ?_), F, hf⟩
  have ne : i ≠ k := fun e ↦ hk (e ▸ (show i ∈ I from hi))
  simpa [t, Function.update_of_ne ne] using (hw i hi).2

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

end
end _Consolidated_011

-- Source: TbeOp3279.lean
section _Consolidated_012

/-!
# TBE-OP-3279: single-fixed-point involutions of subgroups of `ℝ` are conjugate to negation

Buzyakova and West (*Three questions on special homeomorphisms on subgroups of `ℝ` and `ℝ^∞`*,
arXiv:1703.01716, Question 1.3 and its re-formulation) ask whether every involution `f` of a
subgroup `G ⊆ ℝ` with a single fixed point is topologically conjugate to `x ↦ -x` on `G`
(catalogue statement `BuzyakovaWestSubgroupRealsInvolutionConjugateNegation`). The answer is yes,
for every subgroup.

After moving the fixed point to `0`, the sets `{x < f x}` and `{f x < x}` are open transversals of
`f` on `G \ {0}`, and it suffices to find a homeomorphism from one of them onto the positive part
of `G` that respects small neighbourhoods of `0`. For `G = ℝ` an involution with one fixed point is
decreasing; a non-dense subgroup is cyclic and discrete. For a dense proper subgroup, choosing cuts
in a coset `h + G` disjoint from `G`, traces on `G` of real open sets of equal Lebesgue measure are
homeomorphic (`TopologyByExample.OpenProblems.Solutions.TbeOp3279.Packing`); windows about `0` with
measures outside `G` (`Windows`) and an adjustment of the outer part (`Tail`) assemble the required
homeomorphism (`Layers`, `Double`, `Halves`).

The proof was found and formalized by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by
Claude agents and by Lean. No published source recording this answer was found; the result is not
claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3279

open Set Filter Topology

noncomputable section

variable {G : AddSubgroup ℝ}

private theorem infinite_half [Nontrivial G] {f : G ≃ₜ G} {S : Set G} (hs : Half f S)
    (hi : ∀ x, f (f x) = x) : S.Infinite := by
  intro h
  apply (infinite_univ (α := G)) (((h.union (h.image f)).union (finite_singleton 0)).subset ?_)
  intro x _
  by_cases hx : x = 0
  · exact Or.inr hx
  by_cases hm : x ∈ S
  · exact Or.inl (Or.inl hm)
  · exact Or.inl (Or.inr ⟨f x, (hs.exchange x hx).mpr hm, hi x⟩)

private theorem discrete_near [DiscreteTopology G] {S T : Set G} (hs : 0 ∉ S) (e : S → T) :
    NearZero e := by
  obtain ⟨δ, hδ, h⟩ := Metric.isOpen_iff.mp (isOpen_discrete ({0} : Set G)) 0 rfl
  refine fun _ _ ↦ ⟨δ, hδ, fun x hx ↦ ?_⟩
  have hx' : x.val ∈ Metric.ball (0 : G) δ := by
    change |x.val.val - 0| < δ
    simpa only [sub_zero] using hx
  have he : x.val = 0 := h hx'
  exact (hs (he ▸ x.property)).elim

private theorem cyclic_case [IsAddCyclic G] [Nontrivial G] (f : G ≃ₜ G)
    (hi : ∀ x, f (f x) = x) (h0 : f 0 = 0) (hu : ∀ x, f x = x → x = 0) :
    ∃ t : G ≃ₜ G, ∀ x, t (f x) = -(t x) := by
  have : DiscreteTopology G := AddSubgroup.isAddCyclic_iff_discreteTopology.mp inferInstance
  obtain ⟨_, hg⟩ := exists_zsmul_surjective G
  have : Countable G := hg.countable
  have hs := (order_halves f hi h0 hu).1
  have ht := positive_half G
  have := (infinite_half hs hi).to_subtype
  have := (infinite_half ht (fun x ↦ neg_neg x)).to_subtype
  obtain ⟨e⟩ : Nonempty (lower f ≃ positive G) := nonempty_equiv_of_countable
  exact conjugate_from_half hs ht hi (fun x ↦ neg_neg x) h0 neg_zero (Homeomorph.ofDiscrete e)
    (discrete_near hs.zero_notMem _) (discrete_near ht.zero_notMem _)

private theorem reals_case (f : (⊤ : AddSubgroup ℝ) ≃ₜ (⊤ : AddSubgroup ℝ))
    (hi : ∀ x, f (f x) = x) (h0 : f 0 = 0) (hu : ∀ x, f x = x → x = 0) :
    ∃ t : (⊤ : AddSubgroup ℝ) ≃ₜ (⊤ : AddSubgroup ℝ), ∀ x, t (f x) = -(t x) := by
  let j : (⊤ : AddSubgroup ℝ) ≃ₜ ℝ := Homeomorph.Set.univ ℝ
  let k := j.symm.trans (f.trans j)
  have hk (x : ℝ) : k (k x) = x := by simp [k, hi]
  have hanti : StrictAnti k := by
    rcases k.continuous.strictMono_of_inj k.injective with hm | ha
    · have hid (x : ℝ) : k x = x := by
        rcases lt_trichotomy (k x) x with h | he | h
        · have hh := hm h
          rw [hk] at hh
          exact (h.asymm hh).elim
        · exact he
        · have hh := hm h
          rw [hk] at hh
          exact (h.asymm hh).elim
      let one : (⊤ : AddSubgroup ℝ) := ⟨1, trivial⟩
      have he : f one = one := Subtype.ext (hid 1)
      have hh : (1 : ℝ) = 0 := congrArg Subtype.val (hu one he)
      norm_num at hh
    · exact ha
  have hp := positive_half (⊤ : AddSubgroup ℝ)
  have hs : Half f (positive (⊤ : AddSubgroup ℝ)) := by
    refine ⟨hp.isOpen, hp.zero_notMem, fun x hx ↦ ?_⟩
    have hx' : x.val ≠ 0 := fun he ↦ hx (Subtype.ext he)
    have hk0 : k 0 = 0 := congrArg Subtype.val h0
    change 0 < k x.val ↔ ¬ 0 < x.val
    rcases lt_or_gt_of_ne hx' with h | h
    · have ha := hanti h
      rw [hk0] at ha
      exact iff_of_true ha (not_lt_of_ge h.le)
    · have ha := hanti h
      rw [hk0] at ha
      exact iff_of_false (not_lt_of_ge ha.le) (not_not_intro h)
  let e := Homeomorph.refl (positive (⊤ : AddSubgroup ℝ))
  have hnear : NearZero e := fun ε hε ↦ ⟨ε, hε, fun _ h ↦ h⟩
  exact conjugate_from_half hs hp hi (fun x ↦ neg_neg x) h0 neg_zero e hnear hnear

private theorem at_origin (f : G ≃ₜ G) (hi : ∀ x, f (f x) = x) (h0 : f 0 = 0)
    (hu : ∀ x, f x = x → x = 0) : ∃ t : G ≃ₜ G, ∀ x, t (f x) = -(t x) := by
  classical
  rcases subsingleton_or_nontrivial G with _ | _
  · exact ⟨Homeomorph.refl _, fun _ ↦ Subsingleton.elim _ _⟩
  by_cases h : G = ⊤
  · subst G
    exact reals_case f hi h0 hu
  rcases G.dense_or_isCyclic with hd | hcy
  · obtain ⟨a, ha⟩ : ∃ a : ℝ, a ∉ G := by
      by_contra! hall
      exact h (top_unique fun x _ ↦ hall x)
    exact dense_proper_conjugacy hd ha f hi h0 hu
  · exact cyclic_case f hi h0 hu

/-- On every additive subgroup of the reals, each involution with exactly one fixed point
is topologically conjugate to negation. -/
theorem proved : QagtPartQ2.BuzyakovaWestSubgroupRealsInvolutionConjugateNegation := by
  intro S hS ha hn f hi hu
  let G : AddSubgroup ℝ :=
    { carrier := S, zero_mem' := hS, add_mem' := fun hx hy ↦ ha _ hx _ hy,
      neg_mem' := fun hx ↦ hn _ hx }
  change ∃! x : G, f x = x at hu
  obtain ⟨p, hp, huniq⟩ := hu
  let j : G ≃ₜ G := Homeomorph.addRight (-(p : G))
  let k : G ≃ₜ G := j.symm.trans (f.trans j)
  have hk (x : G) : k (k x) = x := by simp [k, hi]
  have hp0 : j p = 0 := add_neg_cancel (p : G)
  have hj : j.symm 0 = p := by rw [← hp0, j.symm_apply_apply]
  have hk0 : k 0 = 0 := by simp [k, hj, hp, hp0]
  have hku (x : G) (hx : k x = x) : x = 0 := by
    have he := congrArg j.symm hx
    change j.symm (j (f (j.symm x))) = j.symm x at he
    rw [j.symm_apply_apply] at he
    rw [← j.apply_symm_apply x, huniq _ he, hp0]
  obtain ⟨t, ht⟩ := at_origin k hk hk0 hku
  refine ⟨j.trans t, fun x ↦ ?_⟩
  have he := ht (j x)
  simpa [k] using congrArg Subtype.val he

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3279

end
end _Consolidated_012

-- Source: TbeOp2703/Active.lean
section _Consolidated_013

/-!
# Active and inactive components in the Wijsman trace spaces

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by
Claude agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Filter Topology TopologicalSpace Function

noncomputable section

open WijsmanBaire Metric QagtPartQ2

variable (i : ℕ)

/-- The Wijsman topology on the hyperspace of a component, used locally in this file. -/
local instance instWijsmanActive : TopologicalSpace (VietorisHyperspace (Component i)) :=
  wijsmanTopology (Component i)

/-- A nonempty closed set also defines a component trace. -/
@[expose] def forget (F : VietorisHyperspace (Component i)) : State i := ⟨F.val, F.property.1⟩

private theorem value_forget (F : VietorisHyperspace (Component i)) :
    value (forget i F) = wijsmanMap (Component i) F := by
  ext x
  simp only [value, forget, F.property.2, ↓reduceIte]
  exact ((isGLB_infDist F.property.2).csInf_eq (F.property.2.image _)).symm

private theorem coord (x : Component i) : Continuous (fun s : State i ↦ value s x) :=
  (continuous_apply x).comp (show Continuous (value (i := i)) from continuous_induced_dom)

private theorem forget_open : IsOpenEmbedding (forget i) := by
  have eq : value ∘ forget i = wijsmanMap (Component i) := funext (value_forget i)
  have he : IsInducing (forget i) := IsInducing.of_comp_iff (show IsInducing value from ⟨rfl⟩)
    |>.mp (show IsInducing (value ∘ forget i) from eq ▸ ⟨rfl⟩)
  refine ⟨⟨he, fun _ _ h ↦ Subtype.ext (congrArg State.carrier h)⟩, ?_⟩
  let q := auxPt (X := Block i) none
  have hr : range (forget i) = {s | value s q < 3} := by
    ext s
    by_cases h : s.carrier.Nonempty
    · obtain ⟨a, ha⟩ := h
      have hh : s ∈ range (forget i) := ⟨⟨s.carrier, s.closed, a, ha⟩, rfl⟩
      have h' : value s q < 3 := by
        have hne : s.carrier.Nonempty := ⟨a, ha⟩
        rw [show value s q = infDist q s.carrier by simp [value, hne]]
        exact (infDist_le_dist_of_mem ha).trans_lt ((dist_component_le q a).trans_lt (by norm_num))
      exact iff_of_true hh h'
    · constructor
      · rintro ⟨F, rfl⟩
        exact (h F.property.2).elim
      · change (value s q < 3) → _
        norm_num [value, h]
  rw [hr]
  exact isOpen_lt (coord i q) continuous_const

/-- Inclusion of a Vietoris block in the component trace space via the auxiliary metric. -/
@[expose] def active : VietorisHyperspace (Block i) → State i := forget i ∘ hyperIncl

/-- A block inclusion is continuous. -/
theorem active_cont : Continuous (active i) := (forget_open i).continuous.comp continuous_hyperIncl

/-- The traces consisting solely of a nonempty closed subset of the block form a clopen set. -/
theorem active_clopen : IsClopen (range (active i)) := by
  have ho : IsOpen (range (active i)) := by
    rw [active, range_comp]
    exact (forget_open i).isOpenMap _ isOpen_range_hyperIncl
  refine ⟨?_, ho⟩
  let q := auxPt (X := Block i) none
  have he : range (active i) = {s | value s q = 2} := by
    ext s
    constructor
    · rintro ⟨F, rfl⟩
      change value (forget i (hyperIncl F)) q = 2
      rw [value_forget, wijsmanMap_hyperIncl]
      simp only [q, dist_q_auxIncl, F.property.2.image_const, csInf_singleton]
    · intro h
      change value s q = 2 at h
      by_cases hn : s.carrier.Nonempty
      · let F : VietorisHyperspace (Component i) := ⟨s.carrier, s.closed, hn⟩
        have hx : F ∈ range (hyperIncl (X := Block i)) := by
          rw [range_hyperIncl]
          change 1 < wijsmanMap _ F q
          rw [← value_forget]
          change 1 < value s q
          linarith
        obtain ⟨E, heq⟩ := hx
        exact ⟨E, congrArg (forget i) heq⟩
      · simp [value, hn] at h
  rw [he]
  exact isClosed_eq (coord i q) continuous_const

/-- Each nonempty Vietoris open test contains the nonempty pullback of an open trace test. -/
theorem active_inside {U : Set (VietorisHyperspace (Block i))} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ W : Set (State i), IsOpen W ∧ ((active i) ⁻¹' W).Nonempty ∧ (active i) ⁻¹' W ⊆ U := by
  obtain ⟨V, hv, hne, hs⟩ := exists_wijsman_open_inside ho hn
  refine ⟨forget i '' V, (forget_open i).isOpenMap _ hv, ?_, ?_⟩
  · simpa only [active, preimage_comp, (forget_open i).injective.preimage_image] using hne
  · simpa only [active, preimage_comp, (forget_open i).injective.preimage_image] using hs

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

end
end _Consolidated_013

-- Source: TbeOp2703/WijsmanFailure.lean
section _Consolidated_014

/-!
# Failure of the Baire property for the Wijsman sum

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by
Claude agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Filter Topology TopologicalSpace Function

noncomputable section

open WijsmanBaire

private abbrev Bad (i : ℕ) := ↥(range (active i))ᶜ
private abbrev Split (i : ℕ) := VietorisHyperspace (Block i) ⊕ Bad i

private def merge (i : ℕ) : Split i → State i := Sum.elim (active i) Subtype.val

private theorem merge_surj (i : ℕ) : Surjective (merge i) := by
  intro s
  by_cases h : s ∈ range (active i)
  · obtain ⟨F, rfl⟩ := h
    exact ⟨.inl F, rfl⟩
  · exact ⟨.inr ⟨s, h⟩, rfl⟩

private theorem split_test (i : ℕ) {U : Set (Split i)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ W : Set (State i), IsOpen W ∧ ((merge i) ⁻¹' W).Nonempty ∧ (merge i) ⁻¹' W ⊆ U := by
  obtain ⟨v, hv⟩ := hn
  cases v with
  | inl x =>
    obtain ⟨W, hw, ⟨z, hz⟩, sub⟩ := active_inside i (ho.preimage continuous_inl) ⟨x, hv⟩
    refine ⟨W ∩ range (active i), hw.inter (active_clopen i).2,
      ⟨.inl z, hz, mem_range_self z⟩, ?_⟩
    rintro (y | y) hy
    · exact sub hy.1
    · exact (y.property hy.2).elim
  | inr x =>
    let V := Sum.inr ⁻¹' U
    have hv' : IsOpen V := ho.preimage continuous_inr
    refine ⟨Subtype.val '' V, (active_clopen i).1.isOpen_compl.isOpenMap_subtypeVal _ hv',
      ⟨.inr x, mem_image_of_mem _ hv⟩, ?_⟩
    rintro (y | y) ⟨z, hz, eq⟩
    · exact (z.property ⟨y, eq.symm⟩).elim
    · exact (Subtype.ext eq : z = y) ▸ hz

private theorem product_test {U : Set (∀ i, Split i)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ W : Set (∀ i, State i), IsOpen W ∧ ((Pi.map merge) ⁻¹' W).Nonempty ∧
      (Pi.map merge) ⁻¹' W ⊆ U := by
  classical
  obtain ⟨v, hv⟩ := hn
  obtain ⟨I, V, hV, sub⟩ := isOpen_pi_iff.mp ho v hv
  choose W hw ne hs using fun i (hi : i ∈ I) ↦ split_test i (hV i hi).1 ⟨v i, (hV i hi).2⟩
  let O (i : ℕ) : Set (State i) := if h : i ∈ I then W i h else univ
  refine ⟨(I : Set ℕ).pi O, isOpen_set_pi I.finite_toSet (fun i hi ↦ ?_), ?_, ?_⟩
  · change i ∈ I at hi
    simpa [O, hi] using hw i hi
  · let p (i : ℕ) : Split i := if h : i ∈ I then (ne i h).choose else v i
    refine ⟨p, fun i hi ↦ ?_⟩
    change i ∈ I at hi
    change merge i (p i) ∈ O i
    simpa [p, O, hi] using (ne i hi).choose_spec
  · intro p hp
    apply sub
    intro i hi
    apply hs i hi
    have hh := hp i hi
    change i ∈ I at hi
    simpa [O, hi, Pi.map] using hh

private def collapse (i : ℕ) : Split i → Entry i := Sum.map id (fun _ ↦ ())

private theorem collapse_quot (i : ℕ) : IsOpenQuotientMap (collapse i) := by
  refine ⟨?_, continuous_id.sumMap continuous_const, IsOpenMap.sumMap (.id) ?_⟩
  swap
  · exact fun _ _ ↦ isOpen_discrete _
  rintro (x | ⟨⟩)
  · exact ⟨.inl x, rfl⟩
  · let e : State i := ⟨∅, isClosed_empty⟩
    have he : e ∉ range (active i) := by
      rintro ⟨F, hh⟩
      have ne := (hyperIncl F).property.2
      have car := congrArg State.carrier hh
      change (hyperIncl F).val = ∅ at car
      exact ne.ne_empty car
    exact ⟨.inr ⟨e, he⟩, rfl⟩

/-- The four-separated metric sum has a non-Baire Wijsman hyperspace. -/
theorem not_baire_wijsman : ¬ @BaireSpace _ (QagtPartQ2.wijsmanTopology Whole) := by
  intro h
  let : TopologicalSpace (VietorisHyperspace Whole) := QagtPartQ2.wijsmanTopology Whole
  let : BaireSpace (VietorisHyperspace Whole) := h
  let : BaireSpace (∀ i, State i) :=
    baireSpace_of_isInducing_of_denseRange traces_inducing traces_dense
  have cont (i : ℕ) : Continuous (merge i) := (active_cont i).sumElim continuous_subtypeVal
  have surj : Surjective (Pi.map merge) := .piMap merge_surj
  let : BaireSpace (∀ i, Split i) := baireSpace_of_pi_embedding _ (Continuous.piMap cont)
    (surj.range_eq ▸ isOpen_univ) (fun _ ↦ product_test)
  exact not_baire_optional (IsOpenQuotientMap.piMap collapse_quot).baireSpace

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

end
end _Consolidated_014

-- Source: TbeOp2703/Charts.lean
section _Consolidated_015

/-!
# The Vietoris hyperspace of the metric sum is Baire

Let `e k : X k → Y` (for `k` in a finite type) be continuous, injective, open and closed maps
with pairwise disjoint ranges, and let `M ⊆ Y` be a finite set of isolated points outside these
ranges. Then `F ↦ ⋃ k, e k '' F k ∪ M` is a continuous open map from the product of the Vietoris
hyperspaces of the `X k` to the Vietoris hyperspace of `Y` (`continuous_chart`, `isOpenMap_chart`).

Every nonempty Vietoris open subset of the hyperspace of the metric sum `Whole` meets the range of
such a chart: a finite set of witnesses lies in finitely many blocks and finitely many isolated
points. The product of finitely many block hyperspaces is Baire (`baireSpace_blocks`), so the
Vietoris hyperspace of `Whole` is Baire (`baireSpace_vietoris_whole`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

open Set Function Topology WijsmanBaire

noncomputable section

/-- A space is a Baire space if every nonempty open set meets the range of a continuous open
map from a Baire space. -/
theorem baireSpace_of_local {T : Type*} [TopologicalSpace T]
    (h : ∀ V : Set T, IsOpen V → V.Nonempty → ∃ (Z : Type) (_ : TopologicalSpace Z)
      (_ : BaireSpace Z) (g : Z → T), Continuous g ∧ IsOpenMap g ∧ (range g ∩ V).Nonempty) :
    BaireSpace T := by
  refine ⟨fun G hGo hGd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro V hVo hVne
  obtain ⟨Z, _, _, g, hgc, hgo, _, ⟨z, rfl⟩, hz⟩ := h V hVo hVne
  have hd : ∀ n, Dense (g ⁻¹' G n) := by
    intro n
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨_, ⟨u, hu, rfl⟩, hG⟩ :=
      (hGd n).inter_open_nonempty _ (hgo U hUo) (hUne.image g)
    exact ⟨u, hu, hG⟩
  obtain ⟨w, hwV, hwG⟩ := (dense_iInter_of_isOpen_nat
    (fun n ↦ (hGo n).preimage hgc) hd).inter_open_nonempty _ (hVo.preimage hgc) ⟨z, hz⟩
  exact ⟨g w, hwV, by simpa using hwG⟩

section Chart

variable {Y : Type*} [TopologicalSpace Y] [T1Space Y] {ι : Type} [Finite ι]
  {X : ι → Type*} [∀ k, TopologicalSpace (X k)] (e : ∀ k, X k → Y) (M : Set Y)

/-- The union of the images of closed sets in finitely many pieces, together with `M`. -/
@[expose] def chart (hcl : ∀ k, IsClosedMap (e k)) (hM : M.Finite) (hne : Nonempty ι ∨ M.Nonempty)
    (F : ∀ k, VietorisHyperspace (X k)) : VietorisHyperspace Y :=
  ⟨(⋃ k, e k '' (F k).val) ∪ M,
    (isClosed_iUnion_of_finite fun k ↦ hcl k _ (F k).property.1).union hM.isClosed, by
      rcases hne with hι | hM
      · obtain ⟨k⟩ := hι
        exact ((F k).property.2.image (e k)).mono (subset_union_left.trans' (subset_iUnion
          (fun k ↦ e k '' (F k).val) k))
      · exact hM.mono subset_union_right⟩

variable {e M}

theorem chart_val (hcl : ∀ k, IsClosedMap (e k)) (hM : M.Finite)
    (hne : Nonempty ι ∨ M.Nonempty) (F : ∀ k, VietorisHyperspace (X k)) :
    (chart e M hcl hM hne F).val = (⋃ k, e k '' (F k).val) ∪ M := rfl

theorem continuous_chart (hc : ∀ k, Continuous (e k)) (hcl : ∀ k, IsClosedMap (e k))
    (hM : M.Finite) (hne : Nonempty ι ∨ M.Nonempty) : Continuous (chart e M hcl hM hne) := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have eq : chart e M hcl hM hne ⁻¹' {A | A.val ⊆ U} =
        {_F | M ⊆ U} ∩ ⋂ k, (fun F : ∀ k, VietorisHyperspace (X k) ↦ F k) ⁻¹'
          {A | A.val ⊆ e k ⁻¹' U} := by
      ext F
      simp only [mem_preimage, mem_ofPred_eq, chart_val, union_subset_iff, iUnion_subset_iff,
        image_subset_iff, mem_inter_iff, mem_iInter]
      exact and_comm
    rw [eq]
    exact isOpen_const.inter (isOpen_iInter_of_finite fun k ↦
      (isOpen_upper (hU.preimage (hc k))).preimage (continuous_apply k))
  · have eq : chart e M hcl hM hne ⁻¹' {A | (A.val ∩ U).Nonempty} =
        {_F | (M ∩ U).Nonempty} ∪ ⋃ k, (fun F : ∀ k, VietorisHyperspace (X k) ↦ F k) ⁻¹'
          {A | (A.val ∩ e k ⁻¹' U).Nonempty} := by
      ext F
      simp only [mem_preimage, mem_ofPred_eq, chart_val, union_inter_distrib_right, iUnion_inter,
        union_nonempty, nonempty_iUnion, mem_union, mem_iUnion, ← image_inter_preimage,
        image_nonempty]
      exact or_comm
    rw [eq]
    exact isOpen_const.union (isOpen_iUnion fun k ↦
      (isOpen_lower (hU.preimage (hc k))).preimage (continuous_apply k))

theorem isOpenMap_chart (hc : ∀ k, Continuous (e k)) (hinj : ∀ k, Injective (e k))
    (ho : ∀ k, IsOpenMap (e k)) (hcl : ∀ k, IsClosedMap (e k))
    (hd : Pairwise fun j k ↦ Disjoint (range (e j)) (range (e k)))
    (hM : M.Finite) (hMo : ∀ m ∈ M, IsOpen ({m} : Set Y)) (hMd : ∀ k, Disjoint M (range (e k)))
    (hne : Nonempty ι ∨ M.Nonempty) : IsOpenMap (chart e M hcl hM hne) := by
  intro W hW
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨F, hF, rfl⟩
  obtain ⟨u, hu, hsub⟩ := isOpen_pi_iff'.mp hW F hF
  choose U₀ 𝒱 hU₀ hFU hfin hV hin using fun k ↦ exists_basic_nhd (hu k).1 (hu k).2
  let O : Set Y := (⋃ k, e k '' U₀ k) ∪ M
  have hMopen : IsOpen M := by
    rw [← biUnion_of_singleton M]
    exact isOpen_biUnion hMo
  have hO : IsOpen O := (isOpen_iUnion fun k ↦ ho k _ (hU₀ k)).union hMopen
  let 𝒩 : Set (VietorisHyperspace Y) := {B | B.val ⊆ O} ∩
    (⋂ k, {B | (B.val ∩ range (e k)).Nonempty}) ∩
    (⋂ k, ⋂ V ∈ 𝒱 k, {B | (B.val ∩ e k '' V).Nonempty}) ∩
    ⋂ m ∈ M, {B | (B.val ∩ {m}).Nonempty}
  have h𝒩 : IsOpen 𝒩 := by
    refine (((isOpen_upper hO).inter (isOpen_iInter_of_finite fun k ↦
      isOpen_lower (by rw [← image_univ]; exact ho k _ isOpen_univ))).inter
      (isOpen_iInter_of_finite fun k ↦ (hfin k).isOpen_biInter fun V hV' ↦
        isOpen_lower (ho k _ (hV k V hV').1))).inter
      (hM.isOpen_biInter fun m hm ↦ isOpen_lower (hMo m hm))
  refine Filter.mem_of_superset (h𝒩.mem_nhds ?_) ?_
  · refine ⟨⟨⟨?_, mem_iInter.mpr fun k ↦ ?_⟩, mem_iInter.mpr fun k ↦ mem_iInter₂.mpr
      fun V hV' ↦ ?_⟩, mem_iInter₂.mpr fun m hm ↦ ⟨m, subset_union_right hm, rfl⟩⟩
    · change (chart e M hcl hM hne F).val ⊆ O
      rw [chart_val]
      exact union_subset_union (iUnion_mono fun k ↦ image_mono (hFU k)) le_rfl
    · obtain ⟨x, hx⟩ := (F k).property.2
      exact ⟨e k x, subset_union_left (mem_iUnion_of_mem k ⟨x, hx, rfl⟩), x, rfl⟩
    · obtain ⟨x, hx, hxV⟩ := (hV k V hV').2
      exact ⟨e k x, subset_union_left (mem_iUnion_of_mem k ⟨x, hx, rfl⟩), x, hxV, rfl⟩
  · rintro B ⟨⟨⟨hBO, hBr⟩, hBV⟩, hBM⟩
    have hBr' (k : ι) : (e k ⁻¹' B.val).Nonempty := by
      obtain ⟨_, hy, x, rfl⟩ := mem_iInter.mp hBr k
      exact ⟨x, hy⟩
    let F' : ∀ k, VietorisHyperspace (X k) := fun k ↦
      ⟨e k ⁻¹' B.val, B.property.1.preimage (hc k), hBr' k⟩
    refine ⟨F', hsub fun k _ ↦ hin k (F' k) ?_ fun V hV' ↦ ?_, ?_⟩
    · intro x hx
      rcases hBO hx with hx | hx
      · obtain ⟨j, y, hy, hyx⟩ := mem_iUnion.mp hx
        by_cases hjk : j = k
        · subst hjk
          exact hinj j hyx ▸ hy
        · exact absurd (⟨y, hyx⟩ : e k x ∈ range (e j))
            (disjoint_left.mp (hd hjk) |> fun h hh ↦ h hh ⟨x, rfl⟩)
      · exact absurd ⟨x, rfl⟩ (disjoint_left.mp (hMd k) hx)
    · obtain ⟨_, hy, x, hxV, rfl⟩ := mem_iInter₂.mp (mem_iInter.mp hBV k) V hV'
      exact ⟨x, hy, hxV⟩
    · apply Subtype.ext
      rw [chart_val]
      apply Subset.antisymm
      · refine union_subset (iUnion_subset fun k ↦ image_preimage_subset _ _) fun m hm ↦ ?_
        obtain ⟨_, hy, rfl⟩ := mem_iInter₂.mp hBM m hm
        exact hy
      · intro y hy
        rcases hBO hy with hy' | hy'
        · obtain ⟨k, x, -, rfl⟩ := mem_iUnion.mp hy'
          exact subset_union_left (mem_iUnion_of_mem k ⟨x, hy, rfl⟩)
        · exact subset_union_right hy'

end Chart

/-! ### The metric sum -/

/-- The inclusion of a component into the sum is a closed map. -/
theorem isClosedMap_inc (i : ℕ) : IsClosedMap (inc i) := by
  intro C hC
  apply closed_of_traces
  intro j
  by_cases hji : j = i
  · subst hji
    have : inc j ⁻¹' (inc j '' C) = C := (sigma_mk_injective).preimage_image C
    rw [this]
    exact hC
  · have : inc j ⁻¹' (inc i '' C) = ∅ := by
      ext x
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro y _ h
      exact hji (congrArg Sigma.fst h).symm
    rw [this]
    exact isClosed_empty

/-- A block point of the sum. -/
def blockIncl (i : ℕ) (x : Block i) : Whole := inc i (auxIncl x)

theorem continuous_blockIncl (i : ℕ) : Continuous (blockIncl i) :=
  (inc_openEmbedding i).continuous.comp continuous_auxIncl

theorem injective_blockIncl (i : ℕ) : Injective (blockIncl i) :=
  (inc_openEmbedding i).injective.comp auxIncl_injective

theorem isOpenMap_blockIncl (i : ℕ) : IsOpenMap (blockIncl i) :=
  (inc_openEmbedding i).isOpenMap.comp isOpenMap_auxIncl

theorem isClosedMap_blockIncl (i : ℕ) : IsClosedMap (blockIncl i) :=
  (isClosedMap_inc i).comp fun _ hF ↦ isClosed_image_auxIncl hF

/-- The Vietoris hyperspace of the metric sum is a Baire space. -/
theorem baireSpace_vietoris_whole : BaireSpace (VietorisHyperspace Whole) := by
  classical
  refine baireSpace_of_local fun V hV ⟨A, hA⟩ ↦ ?_
  obtain ⟨U₀, 𝒱, -, hAU, hfin, h𝒱, hin⟩ := exists_basic_nhd hV hA
  have := hfin.to_subtype
  choose w hwA hwV using fun V : ↥𝒱 ↦ (h𝒱 V.val V.property).2
  obtain ⟨w₀, hw₀⟩ := A.property.2
  let Wt : Set Whole := insert w₀ (range w)
  have hWt : Wt.Finite := (finite_range w).insert w₀
  have hWtA : Wt ⊆ A.val := insert_subset hw₀ (range_subset_iff.mpr hwA)
  let IsBlock (y : Whole) : Prop := y.2 ∈ range auxIncl
  let J : Set ℕ := Sigma.fst '' {y | y ∈ Wt ∧ IsBlock y}
  let M : Set Whole := {y | y ∈ Wt ∧ ¬ IsBlock y}
  have hJ : J.Finite :=
    (hWt.subset (t := {y | y ∈ Wt ∧ IsBlock y}) fun _ h ↦ h.1).image _
  have := hJ.to_subtype
  let e : ∀ k : ↥J, Block k.val → Whole := fun k ↦ blockIncl k.val
  have hM : M.Finite := hWt.subset (t := M) fun _ h ↦ h.1
  have hne : Nonempty ↥J ∨ M.Nonempty := by
    by_cases hb : IsBlock w₀
    · exact Or.inl ⟨⟨w₀.1, w₀, ⟨mem_insert _ _, hb⟩, rfl⟩⟩
    · exact Or.inr ⟨w₀, mem_insert _ _, hb⟩
  have hcl : ∀ k, IsClosedMap (e k) := fun k ↦ isClosedMap_blockIncl k.val
  have hd : Pairwise fun j k : ↥J ↦ Disjoint (range (e j)) (range (e k)) := by
    intro j k hjk
    rw [disjoint_left]
    rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
    exact hjk (Subtype.ext (congrArg Sigma.fst hy).symm)
  have hMo : ∀ m ∈ M, IsOpen ({m} : Set Whole) := by
    rintro ⟨i, y⟩ hm
    rcases auxSpace_cases y with ⟨x, rfl⟩ | ⟨p, rfl⟩
    · exact absurd ⟨x, rfl⟩ hm.2
    · have : ({⟨i, auxPt p⟩} : Set Whole) = inc i '' {auxPt p} := by
        rw [image_singleton]; rfl
      rw [this]
      exact (inc_openEmbedding i).isOpenMap _ (isOpen_singleton_auxPt p)
  have hMd : ∀ k, Disjoint M (range (e k)) := by
    intro k
    rw [disjoint_left]
    rintro m hm ⟨x, rfl⟩
    exact (hm : _ ∧ _).2 ⟨x, rfl⟩
  refine ⟨∀ k : ↥J, VietorisHyperspace (Block k.val), inferInstance,
    baireSpace_blocks (fun k : ↥J ↦ k.val), chart e M hcl hM hne,
    continuous_chart (fun k ↦ continuous_blockIncl k.val) hcl hM hne,
    isOpenMap_chart (fun k ↦ continuous_blockIncl k.val) (fun k ↦ injective_blockIncl k.val)
      (fun k ↦ isOpenMap_blockIncl k.val) hcl hd hM hMo hMd hne, ?_⟩
  -- the chart of the witnesses
  have hFne (k : ↥J) : ({x | e k x ∈ Wt} : Set (Block k.val)).Nonempty := by
    rcases k with ⟨k, ⟨⟨i, y⟩, ⟨hy, ⟨x, hx⟩⟩, rfl⟩⟩
    refine ⟨x, ?_⟩
    change (⟨i, auxIncl x⟩ : Whole) ∈ Wt
    rw [hx]
    exact hy
  let F : ∀ k : ↥J, VietorisHyperspace (Block k.val) := fun k ↦
    ⟨{x | e k x ∈ Wt}, ((hWt.preimage (injective_blockIncl k.val).injOn)).isClosed, hFne k⟩
  have hval : (chart e M hcl hM hne F).val = Wt := by
    rw [chart_val]
    apply Subset.antisymm
    · exact union_subset (iUnion_subset fun k ↦ image_subset_iff.mpr fun x hx ↦ hx)
        fun m hm ↦ hm.1
    · rintro ⟨i, y⟩ hy
      by_cases hb : IsBlock ⟨i, y⟩
      · obtain ⟨x, hx⟩ := hb
        let k : ↥J := ⟨i, ⟨i, y⟩, ⟨hy, x, hx⟩, rfl⟩
        have he : e k x = ⟨i, y⟩ := by
          change (⟨i, auxIncl x⟩ : Whole) = ⟨i, y⟩
          rw [hx]
        have hxk : e k x ∈ Wt := by rw [he]; exact hy
        exact subset_union_left (mem_iUnion_of_mem k ⟨x, hxk, he⟩)
      · exact subset_union_right ⟨hy, hb⟩
  refine ⟨_, mem_range_self F, hin _ ?_ fun V' hV' ↦ ?_⟩
  · rw [hval]
    exact hWtA.trans hAU
  · rw [hval]
    exact ⟨w ⟨V', hV'⟩, mem_insert_of_mem _ (mem_range_self _), hwV ⟨V', hV'⟩⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

end
end _Consolidated_015

-- Source: TbeOp2703.lean
section _Consolidated_016

/-!
# A Baire Vietoris hyperspace with a non-Baire Wijsman hyperspace

J. Cao, *Three open problems on the Wijsman topology* (Questions and Answers in General
Topology 35 (2017)), Question 4.9, asks whether, for a metrizable space `X` whose Vietoris
hyperspace of nonempty closed sets is Baire, the Wijsman hyperspace `(2^X, T_W(d))` must be Baire
for every compatible metric `d`. As formalized, the answer is no (`disproved`).

The space is the metric sum `Whole` of countably many components at mutual distance four. The
`i`th component is the auxiliary metric space of `WijsmanBaire/AuxSpace.lean` over a block: the
Cao–Tomita space for the constant family with value `tail i`, where the tails `tail i` are unions
of all but finitely many of countably many disjoint stationary subsets of `𝔠⁺`, so that no ordinal
lies in infinitely many tails.

* The Wijsman hyperspace of `Whole` is not Baire (`not_baire_wijsman`): it maps onto a product of
  the hyperspaces of the blocks, each with an added isolated point, which is not Baire because a
  point in a countable intersection of dense open sets would force one ordinal into infinitely
  many tails.
* The Vietoris hyperspace of `Whole` is Baire (`baireSpace_vietoris_whole`): every nonempty open
  set meets the range of a continuous open map from a finite product of block hyperspaces, and
  these finite products are Baire by a fusion argument with a stationary-set reflection
  (`baireSpace_blocks`), since a finite set of tails has a common stationary subset.

The construction and the outline of both halves were proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra), which formalized the Wijsman half and parts of the Vietoris half; the Vietoris half
was completed by Claude. The stationary-set method for the blocks is that of J. Cao and
A. H. Tomita (*Baire spaces, Tychonoff powers and the Vietoris topology*, Proc. Amer. Math. Soc.
135 (2007)), as formalized in `WijsmanBaire/`. No published source recording this answer was
found; it is not claimed as new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman); partial proof written by OpenAI's Codex (GPT-6.2 Astra), completed by
Claude.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2703

/-- Cao's Question 4.9 has a negative answer: the metric sum `Whole` has a Baire Vietoris
hyperspace and a non-Baire Wijsman hyperspace for its metric. -/
theorem disproved : ¬ QagtPartQ2.CaoZsilinszkyVietorisBaireImpliesAllWijsmanBaire := fun h ↦
  not_baire_wijsman (h Whole inferInstance baireSpace_vietoris_whole inferInstance rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp2703

end
end _Consolidated_016
