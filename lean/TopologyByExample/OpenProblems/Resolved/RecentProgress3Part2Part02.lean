/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster, Evgenii Pavlov
-/
module

import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Ordinal.Basic
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.MetricSpace.PiNat
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Resolved.Helpers.GammaSets
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer007
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer003
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part2
import all TopologyByExample.OpenProblems.Resolved.RecentProgress3Part2
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.Consolidated.GeneralLayer015
public import TopologyByExample.Theorems.Consolidated.TbeOp0752

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.RecentProgress3Part2Part02`

Consolidated from 19 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: WdsNotDs/NotDS.lean
section _Consolidated_001

/-!
# A normal space weakly determined by a selection: it is not determined by a selection

Suppose that `φ` is a weak selection on `Pt`, continuous for the topology of `Pt`, whose selection
topology is the topology of `Pt`. Assuming that the set `K` of infinite sequences is compact, we
derive a contradiction, so `Pt` is not determined by a selection.

The argument: by continuity of `φ` and compactness of `K`, there is a neighbourhood `U` of `p`
outside `K` on which the choice of `φ` against each point of `K` agrees with its choice at `p`.
Hence every neighbourhood of `p` contains a set `U ∩ ⋂ t ∈ J, S (str t)` for a finite set `J` of
strings, where `S y` is the `φ`-ray at `y` containing `p`. Each of these countably many sets
contains a basic neighbourhood `nbhdP F H` of `p`; choosing a sequence `b` outside the countably
many finite sets `H`, the open left `psi`-ray at `b` contains one of them, which contains a long
prefix of `b`, a contradiction.

The construction and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra)
asked for help on this problem, and checked by the agents and by Lean. They are not taken from a
published source, are not claimed as new, and have not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WdsNotDs

open TopologyByExample.OpenProblems.RecentProgress3Part2

/-- For a weak selection, a point `u ∉ K` is chosen over a point `w ∈ K` exactly when the chosen
point lies outside `K`. -/
theorem sel_eq_left_iff {φ : Pt × Pt → Pt} (hφ : IsWeakSelectionMap φ) {u w : Pt}
    (hu : u ∉ K) (hw : w ∈ K) : φ (u, w) = u ↔ φ (u, w) ∉ K := by
  rcases hφ.2 u w with h | h <;> rw [h]
  · simp only [hu, not_false_eq_true]
  · simp only [hw, not_true_eq_false, iff_false]
    rintro rfl
    exact hu hw

/-- Local form of the uniformity near `p`: for a continuous weak selection `φ` and `v ∈ K`, near
`(p, v)` the choice of `φ` between a point and a point of `K` agrees with its choice at `p`. -/
theorem eventually_sel_iff {φ : Pt × Pt → Pt} (hφ : IsWeakSelectionMap φ) (hc : Continuous φ)
    {v : Pt} (hv : v ∈ K) :
    ∀ᶠ z : Pt × Pt in 𝓝 (Pt.p, v),
      z.1 ∉ K ∧ (z.2 ∈ K → (φ (z.1, z.2) = z.1 ↔ φ (Pt.p, z.2) = Pt.p)) := by
  set G : Set Pt := {x | x ∈ K ↔ φ (Pt.p, v) ∈ K}
  have hG : IsOpen G := by
    by_cases h : φ (Pt.p, v) ∈ K
    · have : G = K := by ext x; simp only [h, iff_true, ofPred_mem_eq, G]
      exact this ▸ isOpen_K
    · have : G = Kᶜ := by ext x; simp only [h, iff_false, mem_ofPred_eq, mem_compl_iff, G]
      exact this ▸ isOpen_compl_K
  have hO : φ ⁻¹' G ∩ Kᶜ ×ˢ K ∈ 𝓝 (Pt.p, v) :=
    ((hG.preimage hc).inter (isOpen_compl_K.prod isOpen_K)).mem_nhds
      ⟨Iff.rfl, p_notMem_K, hv⟩
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 hO
  have hpU : Pt.p ∈ U := mem_of_mem_nhds hU
  filter_upwards [prod_mem_nhds hU hV] with z hz
  obtain ⟨h1, h2, -⟩ := hUV hz
  refine ⟨h2, fun hw => ?_⟩
  obtain ⟨h3, -⟩ := hUV (mk_mem_prod hpU hz.2)
  rw [sel_eq_left_iff hφ h2 hw, sel_eq_left_iff hφ p_notMem_K hw]
  exact not_congr (h1.trans h3.symm)

/-- If the set `K` of infinite sequences is compact, then `Pt` is not determined by a
selection. -/
theorem not_isDsSpace_of_isCompact (hK : IsCompact K) : ¬ IsDsSpace Pt := by
  classical
  rintro ⟨φ, hφ, hc, h⟩
  have hn : 𝓝 Pt.p = @nhds Pt (selectionTopology φ) Pt.p :=
    congrArg (fun t => @nhds Pt t Pt.p) h
  -- (a, b): a neighbourhood `U` of `p` on which `φ` behaves against `K` as at `p`
  set U : Set Pt := {u | u ∉ K ∧ ∀ w ∈ K, (φ (u, w) = u ↔ φ (Pt.p, w) = Pt.p)}
  have hU : U ∈ 𝓝 Pt.p := by
    have := hK.eventually_forall_of_forall_eventually (x₀ := Pt.p)
      (P := fun u w => u ∉ K ∧ (w ∈ K → (φ (u, w) = u ↔ φ (Pt.p, w) = Pt.p)))
      (fun v hv => eventually_sel_iff hφ hc hv)
    filter_upwards [this] with u hu
    exact ⟨(hu _ (br_mem_K fun _ => false)).1, fun w hw => (hu w hw).2 hw⟩
  -- (c): the `φ`-rays containing `p`
  set S : Pt → Set Pt := fun y => {z | z ≠ y ∧ (φ (z, y) = z ↔ φ (Pt.p, y) = Pt.p)}
  have hSopen : ∀ y, IsOpen (S y) := by
    intro y
    rw [h]
    by_cases hpy : φ (Pt.p, y) = Pt.p
    · have : S y = {z | z ≠ y ∧ φ (z, y) = z} := by ext z; simp only [ne_eq, hpy, iff_true,
        mem_ofPred_eq, S]
      rw [this]
      exact TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨y, rfl⟩)
    · have : S y = {z | z ≠ y ∧ φ (y, z) = y} := by
        ext z
        simp only [S, hpy, iff_false, mem_ofPred_eq, ne_eq, and_congr_right_iff]
        intro hzy
        rw [hφ.1 y z]
        rcases hφ.2 z y with h' | h' <;> rw [h']
        · simpa only [not_true_eq_false, false_iff] using hzy
        · simpa only [iff_true, ne_eq] using Ne.symm hzy
      rw [this]
      exact TopologicalSpace.GenerateOpen.basic _ (Or.inr ⟨y, rfl⟩)
  set W : Finset (List Bool) → Set Pt := fun J => U ∩ ⋂ t ∈ J, S (Pt.str t)
  have hW : ∀ J, W J ∈ 𝓝 Pt.p := fun J =>
    inter_mem hU <| (biInter_finset_mem J).2 fun t _ =>
      (hSopen _).mem_nhds ⟨by simp only [ne_eq, reduceCtorEq, not_false_eq_true], Iff.rfl⟩
  have hWanti : ∀ {J J'}, J ⊆ J' → W J' ⊆ W J := fun hJ =>
    inter_subset_inter_right _ (biInter_subset_biInter_left hJ)
  set G : Filter Pt := ⨅ J, 𝓟 (W J)
  have hdir : Directed (· ≥ ·) fun J => 𝓟 (W J) := by
    intro J J'
    refine ⟨J ∪ J', ?_, ?_⟩ <;> simp only [ge_iff_le, principal_mono]
    · exact hWanti Finset.subset_union_left
    · exact hWanti Finset.subset_union_right
  have hmem : ∀ T : Set Pt, (∃ J, W J ⊆ T) → T ∈ G := by
    rintro T ⟨J, hJ⟩
    exact mem_iInf_of_mem J (mem_principal.2 hJ)
  have hSsub : ∀ x, Pt.p ≠ x → ∃ J, W J ⊆ S x := by
    rintro (_ | t | c) hx
    · exact absurd rfl hx
    · refine ⟨{t}, fun z hz => ?_⟩
      exact mem_iInter₂.1 hz.2 t (Finset.mem_singleton_self t)
    · refine ⟨∅, fun z hz => ⟨?_, hz.1.2 _ (br_mem_K c)⟩⟩
      rintro rfl
      exact hz.1.1 (br_mem_K c)
  have hle : G ≤ @nhds Pt (selectionTopology φ) Pt.p := by
    refine le_nhds_selectionTopology φ Pt.p G (fun x hx hpx => hmem _ ?_)
      (fun x hx hxp => hmem _ ?_)
    · obtain ⟨J, hJ⟩ := hSsub x hx
      exact ⟨J, fun z hz => ⟨(hJ hz).1, (hJ hz).2.2 hpx⟩⟩
    · obtain ⟨J, hJ⟩ := hSsub x hx
      refine ⟨J, fun z hz => ⟨(hJ hz).1, ?_⟩⟩
      have hpx : φ (Pt.p, x) ≠ Pt.p := by rw [hφ.1, hxp]; exact Ne.symm hx
      have hzx : φ (z, x) ≠ z := fun e => hpx ((hJ hz).2.1 e)
      rw [hφ.1]
      exact (hφ.2 z x).resolve_left hzx
  have hray : ∀ b, ∃ J, W J ⊆ rayL (.br b) := by
    intro b
    have h1 : rayL (.br b) ∈ 𝓝 Pt.p := (isOpen_rayL _).mem_nhds p_mem_rayL_br
    rw [hn] at h1
    obtain ⟨J, hJ⟩ := (mem_iInf_of_directed hdir _).1 (hle h1)
    exact ⟨J, mem_principal.1 hJ⟩
  -- (d): the diagonal argument
  choose F H hFH using fun J => exists_nbhdP_subset (hW J)
  have hcount : (⋃ J, (H J : Set (ℕ → Bool))).Countable :=
    countable_iUnion fun J => (H J).countable_toSet
  obtain ⟨b, hb⟩ : ∃ b, b ∉ ⋃ J, (H J : Set (ℕ → Bool)) := by
    by_contra hcon
    push Not at hcon
    have : Uncountable (ℕ → Bool) := Cardinal.aleph0_lt_mk_iff.mp (by
      simpa using Cardinal.aleph0_lt_continuum)
    exact not_countable_univ (hcount.mono fun c _ => hcon c)
  obtain ⟨J, hJ⟩ := hray b
  have hev : ∀ᶠ n in atTop, (∀ s ∈ F J, pre b n ≠ s) ∧ ∀ c ∈ H J, ¬ IsPre (pre b n) c := by
    refine (eventually_all_finset _).2 (fun s _ => ?_) |>.and
      ((eventually_all_finset _).2 fun c hc => ?_)
    · filter_upwards [eventually_gt_atTop s.length] with n hn e
      rw [← e, length_pre] at hn
      exact lt_irrefl _ hn
    · have hcb : c ≠ b := by
        rintro rfl
        exact hb (mem_iUnion.2 ⟨J, hc⟩)
      obtain ⟨i, hi⟩ := Function.ne_iff.1 hcb
      filter_upwards [eventually_gt_atTop i] with n hn hpre
      exact hi (isPre_pre_iff.1 hpre i hn)
  obtain ⟨n, hnF, hnH⟩ := hev.exists
  have hmemN : Pt.str (pre b n) ∈ nbhdP (F J) (H J) :=
    Or.inr ⟨pre b n, rfl, fun hm => hnF _ hm rfl, hnH⟩
  exact str_mem_rayL_br.1 (hJ (hFH J hmemN)) (isPre_pre b n)

end TopologyByExample.OpenProblems.Solutions.WdsNotDs

end
end _Consolidated_001

-- Source: TbeOp3592.lean
section _Consolidated_002

/-!
# TBE-OP-3592: regular separable feebly compact semitopological groups are topological

Problem TBE-OP-3592 (Tkachenko, *Paratopological and semitopological groups versus topological
groups*, in Recent Progress in General Topology III (2014), Problem 3.19(a)) asks whether every
regular `T₁` feebly compact separable semitopological group is a topological group. The answer is
yes: E. Reznichenko, *Separately continuous maps into regular spaces and continuity of operations
in separable semitopological groups*, arXiv:2611.04891v2 (2026), Theorem 1.2. This is a recent
preprint; it was read directly.

## The proof

Let `G` be such a group.

* Feeble compactness gives open accumulation: every sequence of nonempty open sets accumulates
  at some point (`hasOpenAccumulation_of_isFeeblyCompact`, Reznichenko's Proposition 2.3).
* So `G` is a Baire space and is `Δ`-nonmeager (`HasOpenAccumulation.baireSpace`,
  `HasOpenAccumulation.deltaNonmeager`; Reznichenko's Lemma 2.2 and the facts he cites for step
  (1) of his proof).
* Reznichenko's Theorem 3.1 (`stronglyQuasicontinuousAt_of_hasOpenAccumulation`; where the
  preprint uses Oxtoby's theorem on the Banach–Mazur game, our proof uses a direct Baire category
  argument), applied to the separately continuous map `(x, y) ↦ y * x`, shows that every
  nonempty open `A` contains a nonempty open `A'` with `V * A' ⊆ A` for some neighbourhood `V`
  of `1`.
* A regular `Δ`-nonmeager semitopological group with that property is a topological group
  (`isTopologicalGroup_of_deltaNonmeager`). Reznichenko cites this step as his Theorem 1.3,
  from W. B. Moors, Topology Appl. 230 (2017) (not read) and from his *Continuity in right
  semitopological groups*, Topology Appl. 351 (2024). Our proof is a reconstruction, written for
  this development, of the argument of Theorem 10 of the arXiv version of the latter
  (arXiv:2205.06316v5), in the two-sided case and with the condition above on open sets in place
  of quasicontinuity of multiplication.

The `T₁` hypothesis of the problem is not used.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3592

open Set Filter Topology TopologyByExample.SeparateContinuity

/-- A feebly compact space (in the sense of the catalogue: every locally finite family of open
sets has only finitely many nonempty members) has open accumulation. -/
theorem hasOpenAccumulation_of_isFeeblyCompact {X : Type} [TopologicalSpace X]
    (h : RecentProgress3Part2.IsFeeblyCompact X) : HasOpenAccumulation X := by
  intro M hMo hMne
  by_contra! H
  have hlf : LocallyFinite M := by
    intro x
    have hx := H x
    simp only [AccumulatesAt, not_forall, not_exists, not_and] at hx
    obtain ⟨O, hO, N, hN⟩ := hx
    refine ⟨O, hO, (Set.finite_lt_nat N).subset fun n hn => ?_⟩
    by_contra hlt
    exact hN n (not_lt.mp hlt) (by rw [inter_comm]; exact hn)
  have hfin := h ℕ M hMo hlf
  exact Set.infinite_univ (hfin.subset fun n _ => by simpa using hMne n)

/-- **Reznichenko, Theorem 1.2.** A regular separable semitopological group with open
accumulation (for instance, a feebly compact one) is a topological group. -/
theorem isTopologicalGroup_of_separable {G : Type*} [Group G] [TopologicalSpace G]
    [SeparatelyContinuousMul G] [RegularSpace G] [TopologicalSpace.SeparableSpace G]
    (hG : HasOpenAccumulation G) : IsTopologicalGroup G := by
  have : BaireSpace G := hG.baireSpace
  refine isTopologicalGroup_of_deltaNonmeager hG.deltaNonmeager ?_
  rintro A hA ⟨a, ha⟩
  have hsq := stronglyQuasicontinuousAt_of_hasOpenAccumulation (f := fun x y : G => y * x) hG
    (fun y => continuous_const_mul y) (fun x => continuous_mul_const x) a 1
  obtain ⟨U', hU'o, hU'ne, hU'A, V', hV', hUV⟩ :=
    hsq A (hA.mem_nhds ha) A (by simpa only [one_mul] using hA.mem_nhds ha)
  refine ⟨U', interior V', hU'o, hU'ne, hU'A, isOpen_interior,
    mem_interior_iff_mem_nhds.2 hV', ?_⟩
  rintro _ ⟨v, hv, u, hu, rfl⟩
  exact hUV u hu v (interior_subset hv)

/-- **TBE-OP-3592.** Every regular `T₁` feebly compact separable semitopological group is a
topological group. -/
theorem proved : RecentProgress3Part2.TkachenkoRegularFeeblyCompactSeparableSemitopIsTopGroup := by
  intro G _ _ hsemi hreg _ hfc hsep
  have : SeparatelyContinuousMul G := ⟨fun {a} => hsemi.1 a, fun {a} => hsemi.2 a⟩
  have := hreg
  have := hsep
  exact isTopologicalGroup_of_separable (hasOpenAccumulation_of_isFeeblyCompact hfc)

end TopologyByExample.OpenProblems.Solutions.TbeOp3592

end
end _Consolidated_002

-- Source: TbeOp0752/Borel.lean
section _Consolidated_003

/-!
# Branches and the Borel matrix test

Following the almost disjoint family argument of Koszmider and Laustsen, we use the family of
branches of `TopologyByExample.BaireBranches`, which codes the finite prefixes of branches by
natural numbers. Membership of any fixed number is Borel.
For a fixed matrix, diagonal convergence and uniform off-diagonal tails on a union of
two branches can each be tested by countably many conditions involving membership.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Filter Topology MeasureTheory TopologyByExample.BaireBranches

private theorem continuous_prefixCode (n : ℕ) : Continuous fun x ↦ prefixCode x n := by
  let f : (Fin n → ℕ) → ℕ := fun v ↦ Encodable.encode (⟨n, v⟩ : Σ n : ℕ, Fin n → ℕ)
  have hc : Continuous f := continuous_of_discreteTopology
  exact hc.comp (continuous_pi (f := fun (x : ℕ → ℕ) (i : Fin n) ↦ x i)
    fun i ↦ continuous_apply i.val)

private theorem measurable_mem_branch (k : ℕ) : Measurable fun x ↦ k ∈ branch x := by
  refine Measurable.exists fun n ↦ measurableSet_setOfPred.mp ?_
  exact (isClosed_eq (continuous_prefixCode n) continuous_const).measurableSet

private theorem diag_iff (f : ℕ → ℝ) {D : Set ℕ} (hD : D.Infinite) :
    (∃ c, Tendsto f (atTop ⊓ 𝓟 D) (𝓝 c)) ↔
      ∀ m : ℕ, ∃ N : ℕ, ∀ k ∈ D, ∀ l ∈ D, N ≤ k → N ≤ l →
        dist (f k) (f l) < 1 / ((m : ℝ) + 1) := by
  have hn : NeBot (atTop ⊓ 𝓟 D) := by
    refine frequently_mem_iff_neBot.mp (frequently_atTop.mpr fun m ↦ ?_)
    obtain ⟨k, hk, hmk⟩ := hD.exists_gt m
    exact ⟨k, hmk.le, hk⟩
  constructor
  · rintro ⟨c, hc⟩ m
    obtain ⟨s, hs, ht⟩ := (Metric.cauchy_iff.mp hc.cauchy_map).2
      (1 / ((m : ℝ) + 1)) (by positivity)
    rw [mem_map, mem_inf_principal, mem_atTop_sets] at hs
    obtain ⟨N, hN⟩ := hs
    exact ⟨N, fun k hk l hl hnk hnl ↦ ht _ (hN k hnk hk) _ (hN l hnl hl)⟩
  · intro h
    apply CompleteSpace.complete
    refine Metric.cauchy_iff.mpr ⟨inferInstance, fun ε hε ↦ ?_⟩
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
    obtain ⟨N, hN⟩ := h m
    have hs : D ∩ Ici N ∈ atTop ⊓ 𝓟 D := by
      rw [mem_inf_principal, mem_atTop_sets]
      exact ⟨N, fun k hk hkd ↦ ⟨hkd, hk⟩⟩
    refine ⟨_, image_mem_map hs, ?_⟩
    rintro _ ⟨k, ⟨hk, hnk⟩, rfl⟩ _ ⟨l, ⟨hl, hnl⟩, rfl⟩
    exact (hN k hk l hl hnk hnl).trans hm

private theorem tails_iff (M : ℕ → ℕ → ℝ) (D : Set ℕ) :
    Tails M D D ↔ ∀ m : ℕ, ∃ N : ℕ, ∀ k ∈ D, ∀ s : Finset ℕ,
      (∀ n ∈ s, n ∈ D ∧ N ≤ n ∧ n ≠ k) → ∑ n ∈ s, |M k n| ≤ 1 / ((m : ℝ) + 1) := by
  constructor
  · exact fun h m ↦ h _ (by positivity)
  · intro h ε hε
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
    obtain ⟨N, hN⟩ := h m
    exact ⟨N, fun k hk s hs ↦ (hN k hk s hs).trans hm.le⟩

private theorem measurable_good {X : Type} [MeasurableSpace X] (M : ℕ → ℕ → ℝ)
    (D : X → Set ℕ) (hi : ∀ x, (D x).Infinite) (hd : ∀ k, Measurable fun x ↦ k ∈ D x) :
    Measurable fun x ↦ Good M (D x) := by
  simp only [Good, diag_iff _ (hi _), tails_iff]
  apply Measurable.and
  · refine Measurable.forall fun m ↦ Measurable.exists fun N ↦ Measurable.forall fun k ↦
      (hd k).imp (Measurable.forall fun l ↦ (hd l).imp ?_)
    exact measurable_const
  · refine Measurable.forall fun m ↦ Measurable.exists fun N ↦ Measurable.forall fun k ↦
      (hd k).imp (Measurable.forall fun s ↦ Measurable.imp ?_ measurable_const)
    exact Measurable.forall fun n ↦ measurable_const.imp ((hd n).and measurable_const)

/-- For each matrix, the pairs of branches on whose union it fails the matrix test
form a Borel relation. -/
theorem measurable_bad (M : ℕ → ℕ → ℝ) :
    MeasurableSet {p : (ℕ → ℕ) × (ℕ → ℕ) | ¬ Good M (branch p.1 ∪ branch p.2)} := by
  refine measurableSet_setOfPred.mpr (Measurable.not (measurable_good M _
    (fun p ↦ (branch_infinite p.1).mono subset_union_left) ?_))
  exact fun k ↦ ((measurable_mem_branch k).comp measurable_fst).or
    ((measurable_mem_branch k).comp measurable_snd)

end TopologyByExample.OpenProblems.Solutions.TbeOp0752

end
end _Consolidated_003

-- Source: TbeOp0752/Copy.lean
section _Consolidated_004


/-!
# A copy of the convergent sequences on a countable set of branches

For the operator decomposition of Koszmider and Laustsen, we give a direct embedding
into the functions on the compactification. Its image contains all functions
whose branch values agree with the value at infinity off a fixed countable family.
Coordinates for the isolated points and for the selected branches use disjoint sets
of integers. Each coordinate map has clopen fibers over the integers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Filter Topology _root_.OnePoint TbeOp1724
open TopologyByExample.CardinalCharacteristics
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace Copy

/-- A pairwise disjoint family of clopen sets with distinct integer labels induces a
continuous map to the one-point compactification, taking the remaining points to infinity. -/
public theorem label_clopens {X I : Type} [TopologicalSpace X] (j : I → ℕ)
    (hj : Function.Injective j) (U : I → Set X) (hU : ∀ i, IsClopen (U i))
    (hd : Pairwise fun i k => Disjoint (U i) (U k)) :
    ∃ p : C(X, OnePoint ℕ), (∀ i, ∀ x ∈ U i, p x = ↑(j i)) ∧
      ∀ x, (∀ i, x ∉ U i) → p x = ∞ := by
  classical
  let p (x : X) : OnePoint ℕ := if h : ∃ i, x ∈ U i then ↑(j h.choose) else ∞
  have hp (i : I) (x : X) (hx : x ∈ U i) : p x = ↑(j i) := by
    have h : ∃ i, x ∈ U i := ⟨i, hx⟩
    have he : h.choose = i := by
      by_contra hne
      exact disjoint_left.mp (hd hne) h.choose_spec hx
    rw [show p x = ↑(j h.choose) from dite_eq_left h, he]
  have hn (x : X) (hx : ∀ i, x ∉ U i) : p x = ∞ :=
    dite_eq_right (not_exists.mpr hx)
  refine ⟨⟨p, continuous_def.mpr ?_⟩, hp, hn⟩
  intro V hV
  by_cases hinf : ∞ ∈ V
  · let s : Set I := {i | (↑(j i) : OnePoint ℕ) ∉ V}
    have hs : s.Finite :=
      (isCompact_iff_finite.mp ((OnePoint.isOpen_iff_of_mem hinf).mp hV).2).preimage hj.injOn
    rw [← isClosed_compl_iff]
    have he : (p ⁻¹' V)ᶜ = ⋃ i ∈ s, U i := by
      ext x
      constructor
      · intro hx
        by_cases h : ∃ i, x ∈ U i
        · obtain ⟨i, hi⟩ := h
          exact mem_iUnion₂.mpr ⟨i, fun hmem => hx (show p x ∈ V by rw [hp i x hi]; exact hmem), hi⟩
        · exact False.elim (hx (show p x ∈ V by rw [hn x (not_exists.mp h)]; exact hinf))
      · intro hx
        obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
        change p x ∉ V
        rw [hp i x hxi]
        exact hi
    rw [he]
    exact hs.isClosed_biUnion fun i _ => (hU i).1
  · refine isOpen_iff_forall_mem_open.mpr fun x hx => ?_
    have h : ∃ i, x ∈ U i := by
      by_contra h
      exact hinf ((hn x (not_exists.mp h)) ▸ (show p x ∈ V from hx))
    obtain ⟨i, hi⟩ := h
    refine ⟨U i, ?_, (hU i).2, hi⟩
    intro y hy
    change p y ∈ V
    rw [hp i y hy, ← hp i x hi]
    exact hx

variable {A : Set (Set ℕ)} {s : Set A}

lemma disjoint_patches (hA : CardinalCharacteristics.IsAlmostDisjointFamily A) (j : s → ℕ)
    (hj : Function.Injective j) :
    ∃ F : s → Finset ℕ, Pairwise fun a b =>
      Disjoint (clopenAd a.val (F a)) (clopenAd b.val (F b)) := by
  let bad (a : s) := ⋃ b ∈ j ⁻¹' Iio (j a), (a.val.val ∩ b.val.val)
  have hbad (a : s) : (bad a).Finite := by
    apply ((finite_Iio _).preimage hj.injOn).biUnion
    intro b hb
    apply hA.2 _ a.val.property _ b.val.property
    intro he
    have hab : a = b := Subtype.ext (Subtype.ext he)
    exact (ne_of_lt (show j b < j a from hb)) (congrArg j hab.symm)
  let F (a : s) := (hbad a).toFinset
  have hd (a b : s) (hab : j b < j a) :
      Disjoint (clopenAd a.val (F a)) (clopenAd b.val (F b)) := by
    apply Set.disjoint_image_image
    intro x hx y hy hxy
    obtain rfl : x = y := OnePoint.coe_injective hxy
    rcases hx with ha | ⟨n, ⟨hna, hn⟩, rfl⟩
    · rcases hy with hb | ⟨n, _, he⟩
      · have he : a = b := Subtype.ext (Psi.inr_injective (ha.symm.trans hb))
        exact (ne_of_lt hab) (congrArg j he.symm)
      · exact Psi.inl_ne_inr n a.val (he.trans ha)
    · rcases hy with hb | ⟨m, ⟨hmb, _⟩, he⟩
      · exact Psi.inl_ne_inr n b.val hb
      obtain rfl : m = n := Psi.inl_injective he
      exact hn ((hbad a).mem_toFinset.mpr (mem_iUnion₂.mpr ⟨b, hab, hna, hmb⟩))
  refine ⟨F, fun a b hab => ?_⟩
  rcases lt_or_gt_of_ne (hj.ne hab) with h | h
  · exact (hd b a h).symm
  · exact hd a b h

/-- An enumeration of the two sets of coordinates and the two continuous maps selecting them. -/
structure Coordinates (A : Set (Set ℕ)) (s : Set A) where
  e : (ℕ ⊕ ↥s) ≃ ℕ
  p : C(OnePoint (Psi A), OnePoint ℕ)
  q : C(OnePoint (Psi A), OnePoint ℕ)
  p_inf : p ∞ = ∞
  q_inf : q ∞ = ∞
  p_nat : ∀ n, p (natPt A n) = ↑(e (.inl n))
  p_branch : ∀ a : A, p ↑(Psi.inr a) = ∞
  q_member : ∀ b : s, q ↑(Psi.inr b.val) = ↑(e (.inr b))
  q_other : ∀ a : A, a ∉ s → q ↑(Psi.inr a) = ∞
  q_range : ∀ x, q x = ∞ ∨ ∃ b : s, q x = ↑(e (.inr b))

lemma exists_coordinates (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (hs : s.Countable) :
    Nonempty (Coordinates A s) := by
  let _ := hs.toEncodable
  let _ := Denumerable.ofEncodableOfInfinite (ℕ ⊕ ↥s)
  let e := Denumerable.eqv (ℕ ⊕ ↥s)
  have hin : Function.Injective (fun n : ℕ => e (.inl n)) := e.injective.comp Sum.inl_injective
  have hib : Function.Injective (fun b : s => e (.inr b)) := e.injective.comp Sum.inr_injective
  obtain ⟨p, hp, hp'⟩ := label_clopens _ hin (fun n => {natPt A n}) isClopen_singleton_natPt
    (fun n m h => disjoint_singleton.mpr fun he => h
      (Psi.inl_injective (OnePoint.coe_injective he)))
  obtain ⟨F, hF⟩ := disjoint_patches hA _ hib
  obtain ⟨q, hq, hq'⟩ := label_clopens _ hib (fun b => clopenAd b.val (F b))
    (fun b => isClopen_clopenAd hA b.val (F b)) hF
  refine ⟨⟨e, p, q, hp' ∞ (fun n he => OnePoint.coe_ne_infty (Psi.inl n) (Eq.symm he)),
    ?_, fun n => hp n _ rfl, ?_, ?_, ?_, ?_⟩⟩
  · apply hq'
    rintro b ⟨x, _, hx⟩
    exact OnePoint.coe_ne_infty x hx
  · intro a
    exact hp' _ fun n he => Psi.inr_ne_inl a n (OnePoint.coe_injective he)
  · intro b
    exact hq b _ ⟨Psi.inr b.val, mem_insert _ _, rfl⟩
  · intro a ha
    apply hq'
    rintro b ⟨y, hy, he⟩
    obtain rfl : y = Psi.inr a := OnePoint.coe_injective he
    rcases hy with h | ⟨n, _, h⟩
    · exact ha ((Psi.inr_injective h).symm ▸ b.property)
    · exact Psi.inl_ne_inr n a h
  · intro x
    by_cases h : ∃ b : s, x ∈ clopenAd b.val (F b)
    · exact Or.inr ⟨h.choose, hq h.choose x h.choose_spec⟩
    · exact Or.inl (hq' x (not_exists.mp h))

namespace Coordinates

variable (d : Coordinates A s)

/-- Combine the isolated coordinates with the selected branch values. -/
def embed (g : C(OnePoint ℕ, ℝ)) : C(OnePoint (Psi A), ℝ) :=
  g.comp d.p + g.comp d.q - ContinuousMap.const _ (g ∞)

lemma embed_apply (g : C(OnePoint ℕ, ℝ)) (x : OnePoint (Psi A)) :
    d.embed g x = g (d.p x) + g (d.q x) - g ∞ := rfl

lemma embed_bounded : IsBoundedLinearCK d.embed := by
  refine ⟨fun f g x => ?_, fun c f x => ?_, 3, by norm_num, fun f r _ hf x => ?_⟩
  · simp only [embed_apply, ContinuousMap.coe_mk]
    ring
  · simp only [embed_apply, ContinuousMap.coe_mk]
    ring
  · rw [embed_apply]
    refine (abs_sub _ _).trans ((add_le_add (abs_add_le _ _) (hf ∞)).trans ?_)
    linarith [hf (d.p x), hf (d.q x)]

lemma embed_lower (g : C(OnePoint ℕ, ℝ)) (r : ℝ) (hr : 0 ≤ r)
    (h : ∀ x, |d.embed g x| ≤ r) (y : OnePoint ℕ) : 1 / 3 * |g y| ≤ r := by
  have h₀ : |g ∞| ≤ r := by
    simpa only [embed_apply, d.p_inf, d.q_inf, add_sub_cancel_right] using h ∞
  have h₁ (b : s) : |g ↑(d.e (.inr b))| ≤ r := by
    simpa only [embed_apply, d.p_branch, d.q_member, add_sub_cancel_left] using h ↑(Psi.inr b.val)
  cases y with
  | infty => linarith
  | coe n =>
    obtain ⟨i, rfl⟩ := d.e.surjective n
    rcases i with m | b
    · let x := natPt A m
      have hq : |g (d.q x)| ≤ r := by
        rcases d.q_range x with hq | ⟨b, hq⟩
        · rw [hq]
          exact h₀
        · rw [hq]
          exact h₁ b
      have he : g ↑(d.e (.inl m)) = d.embed g x + g ∞ - g (d.q x) := by
        rw [embed_apply, show d.p x = ↑(d.e (.inl m)) from d.p_nat m]
        ring
      rw [he]
      have hle := (abs_sub (d.embed g x + g ∞) (g (d.q x))).trans
        (add_le_add ((abs_add_le _ _).trans (add_le_add (h x) h₀)) hq)
      linarith
    · linarith [h₁ b]

end Coordinates

/-! ### Recovering the coordinates of a function -/

/-- Two families with a common limit can be combined into one convergent sequence. -/
lemma join_families {I : Type} (e : (ℕ ⊕ I) ≃ ℕ) (b : ℝ) (u : ℕ → ℝ) (v : I → ℝ)
    (hu : Tendsto u cofinite (𝓝 b)) (hv : Tendsto v cofinite (𝓝 b)) :
    ∃ g : C(OnePoint ℕ, ℝ), g ∞ = b ∧
      (∀ n, g ↑(e (.inl n)) = u n) ∧ ∀ a, g ↑(e (.inr a)) = v a := by
  let w : ℕ → ℝ := (Sum.elim u v) ∘ e.symm
  have hw : Tendsto w cofinite (𝓝 b) := by
    refine tendsto_nhds.mpr fun V hV hb => mem_cofinite.mpr ?_
    have h₁ := mem_cofinite.mp (hu (hV.mem_nhds hb))
    have h₂ := mem_cofinite.mp (hv (hV.mem_nhds hb))
    refine ((h₁.image fun n => e (.inl n)).union (h₂.image fun a => e (.inr a))).subset ?_
    intro n hn
    obtain ⟨i, rfl⟩ := e.surjective n
    rcases i with k | a
    · exact Or.inl ⟨k, by simpa [w] using hn, rfl⟩
    · exact Or.inr ⟨a, by simpa [w] using hn, rfl⟩
  refine ⟨OnePoint.continuousMapMkDiscrete w b hw, rfl, fun n => ?_, fun a => ?_⟩
  · change w (e (.inl n)) = _
    simp only [Function.comp_apply, Equiv.symm_apply_apply, Sum.elim_inl, w]
  · change w (e (.inr a)) = _
    simp only [Function.comp_apply, Equiv.symm_apply_apply, Sum.elim_inr, w]

lemma branch_tendsto (s : Set A) (f : C(OnePoint (Psi A), ℝ)) :
    Tendsto (fun b : s => f ↑(Psi.inr b.val)) cofinite (𝓝 (f ∞)) := by
  refine tendsto_nhds.mpr fun V hV hb => mem_cofinite.mpr ?_
  have hcomp := ((OnePoint.isOpen_iff_of_mem (s := f ⁻¹' V) hb).mp
    (hV.preimage f.continuous)).2
  exact (finite_inr_of_isCompact hcomp).preimage Subtype.val_injective.injOn

lemma isolated_tendsto (f : C(OnePoint (Psi A), ℝ))
    (hf : ∀ a : A, f ↑(Psi.inr a) = f ∞) :
    Tendsto (fun n => f (natPt A n)) cofinite (𝓝 (f ∞)) := by
  refine tendsto_nhds.mpr fun V hV hb => mem_cofinite.mpr ?_
  have hcomp := ((OnePoint.isOpen_iff_of_mem (s := f ⁻¹' V) hb).mp
    (hV.preimage f.continuous)).2
  have hbad := finite_inl_outside_of_isCompact hcomp ∅ (fun a h =>
    (h (show f ↑(Psi.inr a) ∈ V from (hf a).symm ▸ hb)).elim)
  exact hbad.subset fun _ hn => ⟨hn, by simp⟩

lemma Coordinates.embed_surj (d : Coordinates A s) (f : C(OnePoint (Psi A), ℝ))
    (hf : ∀ a : A, a ∉ s → f ↑(Psi.inr a) = f ∞) :
    ∃ g : C(OnePoint ℕ, ℝ), ∀ x, f x = d.embed g x := by
  -- First recover the branch coordinates, using the value at infinity as a placeholder.
  obtain ⟨j, hj, _, hjb⟩ := join_families d.e (f ∞) (fun _ => f ∞)
    (fun b : s => f ↑(Psi.inr b.val)) tendsto_const_nhds (branch_tendsto s f)
  have hbase (a : A) : j (d.q ↑(Psi.inr a)) = f ↑(Psi.inr a) := by
    by_cases ha : a ∈ s
    · rw [d.q_member ⟨a, ha⟩, hjb]
    · rw [d.q_other a ha, hj, hf a ha]
  -- Subtracting this baseline leaves a convergent sequence of isolated coordinates.
  let r := f - j.comp d.q + ContinuousMap.const _ (f ∞)
  have hr : r ∞ = f ∞ := by simp only [ContinuousMap.add_apply, ContinuousMap.sub_apply,
      ContinuousMap.comp_apply, d.q_inf, hj, sub_self, ContinuousMap.const_apply, zero_add, r]
  have hr' (a : A) : r ↑(Psi.inr a) = r ∞ := by
    rw [hr]
    simp only [ContinuousMap.add_apply, ContinuousMap.sub_apply, ContinuousMap.comp_apply, hbase,
        sub_self, ContinuousMap.const_apply, zero_add, r]
  have ht := isolated_tendsto r hr'
  rw [hr] at ht
  obtain ⟨g, hg, hgn, hgb⟩ := join_families d.e (f ∞) _ _ ht (branch_tendsto s f)
  have hq (x) : g (d.q x) = j (d.q x) := by
    rcases d.q_range x with h | ⟨b, h⟩
    · rw [h, hg, hj]
    · rw [h, hgb, hjb]
  refine ⟨g, fun x => ?_⟩
  rw [d.embed_apply, hq, hg]
  cases x with
  | infty => simp only [d.p_inf, hg, d.q_inf, hj, add_sub_cancel_right]
  | coe y =>
    rcases y with ⟨n | a⟩
    · change f (natPt A n) = g (d.p (natPt A n)) + j (d.q (natPt A n)) - f ∞
      rw [d.p_nat, hgn]
      simp only [r, ContinuousMap.add_apply, ContinuousMap.sub_apply, ContinuousMap.comp_apply,
        ContinuousMap.const_apply]
      ring
    · change f ↑(Psi.inr a) = g (d.p ↑(Psi.inr a)) + j (d.q ↑(Psi.inr a)) - f ∞
      rw [d.p_branch a, hg, hbase]
      ring

end Copy

/-- There is a bounded embedding of the convergent sequences containing all functions
that agree with their value at infinity outside the selected countable set of branches. -/
theorem copy (A : Set (Set ℕ)) (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (s : Set A) (hs : s.Countable) :
    ∃ i : C(OnePoint ℕ, ℝ) → C(OnePoint (Psi A), ℝ), IsBoundedLinearCK i ∧
      (∃ a : ℝ, 0 < a ∧ ∀ (g : C(OnePoint ℕ, ℝ)) (r : ℝ), 0 ≤ r →
        (∀ x, |i g x| ≤ r) → ∀ y, a * |g y| ≤ r) ∧
      ∀ f : C(OnePoint (Psi A), ℝ), (∀ a : A, a ∉ s → f ↑(Psi.inr a) = f ∞) →
        ∃ g : C(OnePoint ℕ, ℝ), ∀ x, f x = i g x := by
  obtain ⟨d⟩ := Copy.exists_coordinates hA hs
  exact ⟨d.embed, d.embed_bounded, ⟨1 / 3, by norm_num, d.embed_lower⟩, d.embed_surj⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0752

end
end _Consolidated_004

-- Source: TbeOp0752/Operator.lean
section _Consolidated_005


/-!
# From matrix estimates to a common scalar for an operator

We adapt the reduction in Koszmider and Laustsen, *A Banach space induced by an almost
disjoint family, admitting only few operators and decompositions*, Lemma 23, to the one-point
compactification. The row functionals are obtained by subtracting evaluation at infinity.
The clopen-indicator results for TBE-OP-1724 allow us to test equality on just the singleton
indicators, branch indicators and the constant function.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Filter Topology _root_.OnePoint TbeOp1724
open TopologyByExample.CardinalCharacteristics
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace Operator

/-! ### From uniform off-diagonal tails to row limits -/

lemma finite_bound {M : ℕ → ℕ → ℝ} {cols : Set ℕ} {k N : ℕ} {ε : ℝ}
    (ht : ∀ s : Finset ℕ, (∀ n ∈ s, n ∈ cols ∧ N ≤ n ∧ n ≠ k) →
      ∑ n ∈ s, |M k n| ≤ ε)
    {s : Finset ℕ} (hk : k ∈ s) :
    |(∑ n ∈ s, cols.indicator (M k) n) - cols.indicator (M k) k| ≤
      (∑ n ∈ Finset.range N, |M k n|) + ε := by
  classical
  rw [← Finset.sum_erase_eq_sub hk, Finset.sum_indicator_eq_sum_filter
    (s.erase k) (fun _ => M k) (fun _ => cols) (fun n => n)]
  let u := (s.erase k).filter (· ∈ cols)
  refine (Finset.abs_sum_le_sum_abs (M k) u).trans ?_
  rw [← Finset.sum_filter_add_sum_filter_not u (· < N)]
  refine add_le_add (Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun _ _ _ => abs_nonneg _)) (ht _ ?_)
  · exact fun _ hn => Finset.mem_range.mpr (Finset.mem_filter.mp hn).2
  · intro n hn
    obtain ⟨hu, hN⟩ := Finset.mem_filter.mp hn
    obtain ⟨hne, hc⟩ := Finset.mem_filter.mp hu
    exact ⟨hc, le_of_not_gt hN, (Finset.mem_erase.mp hne).1⟩

/-- With uniform off-diagonal tails and pointwise vanishing columns, the sum over the selected
columns differs from its diagonal contribution by a quantity tending to zero. -/
public lemma off_diagonal_limit {M : ℕ → ℕ → ℝ} {rows cols : Set ℕ} (ht : Tails M rows cols)
    (hs : ∀ k, Summable (cols.indicator (M k)))
    (hc : ∀ n, Tendsto (fun k => M k n) (atTop ⊓ 𝓟 rows) (𝓝 0)) :
    Tendsto (fun k => (∑' n, cols.indicator (M k) n) - cols.indicator (M k) k)
      (atTop ⊓ 𝓟 rows) (𝓝 0) := by
  refine Metric.tendsto_nhds.mpr fun ε hε => ?_
  obtain ⟨N, hN⟩ := ht (ε / 2) (half_pos hε)
  have hsmall : Tendsto (fun k => ∑ n ∈ Finset.range N, |M k n|)
      (atTop ⊓ 𝓟 rows) (𝓝 0) := by
    simpa using tendsto_finsetSum (f := fun n k => |M k n|) (Finset.range N)
      (fun n _ => (hc n).abs)
  filter_upwards [(eventually_mem_principal rows).filter_mono inf_le_right,
    hsmall.eventually_lt_const (half_pos hε)] with k hk hsum
  rw [Real.dist_eq, sub_zero]
  refine lt_of_le_of_lt ?_ (show (∑ n ∈ Finset.range N, |M k n|) + ε / 2 < ε by linarith)
  refine le_of_tendsto ((hs k).hasSum.sub_const (cols.indicator (M k) k)).abs ?_
  filter_upwards [eventually_ge_atTop ({k} : Finset ℕ)] with s hs'
  exact finite_bound (hN k hk) (hs' (Finset.mem_singleton_self k))

/-! ### Branch limits and exceptional sets in the one-point compactification -/

variable {A : Set (Set ℕ)}

lemma branch_neBot (hA : CardinalCharacteristics.IsAlmostDisjointFamily A) (a : A) :
    (atTop ⊓ 𝓟 a.val).NeBot := by
  refine frequently_mem_iff_neBot.mp (frequently_atTop.mpr fun n => ?_)
  obtain ⟨k, hk, hnk⟩ := (hA.1 a.val a.property).exists_gt n
  exact ⟨k, hnk.le, hk⟩

lemma branch_limit (a : A) :
    Tendsto (natPt A) (atTop ⊓ 𝓟 a.val) (𝓝 ↑(Psi.inr a)) := by
  refine tendsto_nhds.mpr fun U hU ha => ?_
  obtain ⟨F, hF⟩ := isOpen_psi_iff.mp (hU.preimage OnePoint.continuous_coe) a ha
  rw [mem_inf_principal]
  refine eventually_atTop.mpr ⟨F.sup id + 1, fun k hk hka => ?_⟩
  exact hF ⟨k, ⟨hka, fun h => (Nat.not_lt_of_le (Finset.le_sup (f := id) h)) hk⟩, rfl⟩

lemma countable_exception (f : C(OnePoint (Psi A), ℝ)) :
    {a : A | f ↑(Psi.inr a) ≠ f ∞}.Countable := by
  let bad (m : ℕ) := {a : A | 1 / ((m : ℝ) + 1) ≤ |f ↑(Psi.inr a) - f ∞|}
  have hbad (m : ℕ) : (bad m).Finite := by
    let V := {x | |f x - f ∞| < 1 / ((m : ℝ) + 1)}
    have hV : IsOpen V :=
      isOpen_lt (f.continuous.sub continuous_const).abs continuous_const
    have hinf : ∞ ∈ V := by
      simp only [V, mem_ofPred_eq, sub_self, abs_zero]
      positivity
    refine (finite_inr_of_isCompact ((OnePoint.isOpen_iff_of_mem hinf).mp hV).2).subset ?_
    intro a ha
    change ¬|f ↑(Psi.inr a) - f ∞| < 1 / ((m : ℝ) + 1)
    exact not_lt.mpr ha
  refine (countable_iUnion fun m => (hbad m).countable).mono ?_
  intro a ha
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr ha))
  exact mem_iUnion.mpr ⟨m, hm.le⟩

def patch (hA : CardinalCharacteristics.IsAlmostDisjointFamily A) (b : A) :
    C(OnePoint (Psi A), ℝ) :=
  clopenInd (clopenAd b ∅) (isClopen_clopenAd hA b ∅)

lemma patch_nat (hA : CardinalCharacteristics.IsAlmostDisjointFamily A) (b : A) (n : ℕ) :
    patch hA b (natPt A n) = b.val.indicator (fun _ => (1 : ℝ)) n := by
  have hmem : natPt A n ∈ clopenAd b ∅ ↔ n ∈ b.val := by
    constructor
    · rintro ⟨z, hz, hz'⟩
      obtain rfl : z = Psi.inl n := OnePoint.coe_injective hz'
      rcases hz with h | ⟨m, ⟨hm, _⟩, he⟩
      · exact (Psi.inl_ne_inr n b h).elim
      · exact Psi.inl_injective he ▸ hm
    · exact fun hn => ⟨Psi.inl n, Or.inr ⟨n, ⟨hn, by simp⟩, rfl⟩, rfl⟩
  classical
  simp only [patch, clopenInd_apply, indicator_apply, hmem]

lemma patch_infty (hA : CardinalCharacteristics.IsAlmostDisjointFamily A) (b : A) :
    patch hA b ∞ = 0 := by
  have h : ∞ ∉ clopenAd b ∅ := by
    rintro ⟨x, _, hx⟩
    exact OnePoint.coe_ne_infty x hx
  simp only [patch, clopenInd_apply, h, not_false_eq_true, indicator_of_notMem]

def spike (A : Set (Set ℕ)) (n : ℕ) : C(OnePoint (Psi A), ℝ) :=
  clopenInd {natPt A n} (isClopen_singleton_natPt n)

lemma spike_branch (a : A) (n : ℕ) : spike A n ↑(Psi.inr a) = spike A n ∞ := by
  have h : (↑(Psi.inr a) : OnePoint (Psi A)) ≠ natPt A n :=
    fun he => Psi.inr_ne_inl a n (OnePoint.coe_injective he)
  have h' : (∞ : OnePoint (Psi A)) ≠ natPt A n := (OnePoint.coe_ne_infty _).symm
  simp only [spike, clopenInd_apply, mem_singleton_iff, h, not_false_eq_true, indicator_of_notMem,
      h']

/-! ### The operator matrix, centered at infinity -/

variable {T : C(OnePoint (Psi A), ℝ) → C(OnePoint (Psi A), ℝ)}

lemma centered_bound (hT : IsBoundedLinearCK T) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (f : C(OnePoint (Psi A), ℝ)) (r : ℝ), 0 ≤ r →
      (∀ y, |f y| ≤ r) → ∀ x, |T f x - T f ∞| ≤ C * r := by
  obtain ⟨D, hD, hbound⟩ := hT.2.2
  refine ⟨D + D, add_nonneg hD hD, fun f r hr hf x => ?_⟩
  rw [add_mul]
  exact (abs_sub _ _).trans (add_le_add (hbound f r hr hf x) (hbound f r hr hf ∞))

def row (hT : IsBoundedLinearCK T) (x : OnePoint (Psi A)) :
    BoundedFunctional (OnePoint (Psi A)) where
  toFun f := T f x - T f ∞
  map_add f g := by rw [hT.1, hT.1]; ring
  map_smul c f := by rw [hT.2.1, hT.2.1, mul_sub]
  bound := by
    obtain ⟨D, hD, h⟩ := centered_bound hT
    exact ⟨D, hD, fun f r hr hf => h f r hr hf x⟩

def scalar (c : ℝ) (x : OnePoint (Psi A)) : BoundedFunctional (OnePoint (Psi A)) where
  toFun f := c * (f x - f ∞)
  map_add f g := by simp only [ContinuousMap.coe_mk]; ring
  map_smul d f := by simp only [ContinuousMap.coe_mk]; ring
  bound := by
    refine ⟨|c| * 2, by positivity, fun f r _ hf => ?_⟩
    rw [abs_mul, mul_assoc, two_mul]
    exact mul_le_mul_of_nonneg_left ((abs_sub _ _).trans (add_le_add (hf x) (hf ∞))) (abs_nonneg _)

def matrix (hT : IsBoundedLinearCK T) (k : ℕ) : ℕ → ℝ := (row hT (natPt A k)).atom

lemma matrix_bounded (hT : IsBoundedLinearCK T) : BoundedRows (matrix hT) := by
  obtain ⟨D, _, h⟩ := centered_bound hT
  refine ⟨D, fun k s => (row hT (natPt A k)).sum_abs_mu_le
    (fun f r hr hf => h f r hr hf _) s (fun n => isClopen_singleton_natPt n) ?_⟩
  intro n _ m _ hnm
  change Disjoint ({natPt A n} : Set (OnePoint (Psi A))) {natPt A m}
  rw [disjoint_singleton]
  exact fun he => hnm (Psi.inl_injective (OnePoint.coe_injective he))

def exceptional (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (hT : IsBoundedLinearCK T) : Set A :=
  ⋃ k : ℕ, {b : A | (row hT (natPt A k)).weight hA b ≠ 0}

lemma countable_exceptional (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (hT : IsBoundedLinearCK T) :
    (exceptional hA hT).Countable :=
  countable_iUnion fun k => (row hT (natPt A k)).countable_support_weight hA

lemma row_identity (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (hT : IsBoundedLinearCK T)
    {b : A} (hb : b ∉ exceptional hA hT) (k : ℕ) :
    (row hT (natPt A k)).toFun (patch hA b) = ∑' n, b.val.indicator (matrix hT k) n := by
  apply sub_eq_zero.mp
  by_contra h
  exact hb (mem_iUnion.mpr ⟨k, h⟩)

lemma row_limit (hT : IsBoundedLinearCK T) (a : A) (f : C(OnePoint (Psi A), ℝ)) :
    Tendsto (fun k => (row hT (natPt A k)).toFun f) (atTop ⊓ 𝓟 a.val)
      (𝓝 ((row hT ↑(Psi.inr a)).toFun f)) :=
  ((T f).continuous.continuousAt.tendsto.comp (branch_limit a)).sub_const (T f ∞)

lemma matrix_controls (hA : CardinalCharacteristics.IsAlmostDisjointFamily A) (hF : Few A)
    (hT : IsBoundedLinearCK T) : Controls A (matrix hT) := by
  refine hF _ (matrix_bounded hT) ((countable_exceptional hA hT).mono ?_)
  intro b hb
  by_contra h
  apply hb
  refine ⟨_, (row_limit hT b (patch hA b)).congr' ?_⟩
  exact Eventually.of_forall (row_identity hA hT h)

/-! ### Identification on all generators -/

lemma row_on_patch (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (hT : IsBoundedLinearCK T)
    {a b : A} {c : ℝ} (hb : b ∉ exceptional hA hT)
    (hd : Tendsto (fun k => matrix hT k k) (atTop ⊓ 𝓟 a.val) (𝓝 c))
    (ht : Tails (matrix hT) a.val b.val)
    (hc : ∀ n, T (spike A n) ↑(Psi.inr a) = T (spike A n) ∞) :
    (row hT ↑(Psi.inr a)).toFun (patch hA b) =
      (scalar (A := A) c ↑(Psi.inr a)).toFun (patch hA b) := by
  have hcol (n : ℕ) : Tendsto (fun k => matrix hT k n) (atTop ⊓ 𝓟 a.val) (𝓝 0) := by
    have he : (row hT ↑(Psi.inr a)).toFun (spike A n) = 0 := sub_eq_zero.mpr (hc n)
    rw [← he]
    exact row_limit hT a _
  have htail := off_diagonal_limit ht
    (fun k => (row hT (natPt A k)).summable_indicator_atom b.val) hcol
  have hdiag : Tendsto (fun k => b.val.indicator (matrix hT k) k)
      (atTop ⊓ 𝓟 a.val) (𝓝 ((scalar (A := A) c ↑(Psi.inr a)).toFun (patch hA b))) := by
    change Tendsto _ _ (𝓝 (c * (patch hA b ↑(Psi.inr a) - patch hA b ∞)))
    rw [patch_infty, sub_zero]
    refine (hd.mul ((patch hA b).continuous.continuousAt.tendsto.comp (branch_limit a))).congr'
      (Eventually.of_forall fun k => ?_)
    simp only [Function.comp_apply, patch_nat]
    by_cases h : k ∈ b.val <;> simp [h]
  have := branch_neBot hA a
  rw [← zero_add ((scalar (A := A) c ↑(Psi.inr a)).toFun (patch hA b))]
  refine tendsto_nhds_unique_of_eventuallyEq (row_limit hT a (patch hA b)) (htail.add hdiag) ?_
  exact Eventually.of_forall fun k => (row_identity hA hT hb k).trans (sub_add_cancel _ _).symm

lemma row_eq_scalar (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (hT : IsBoundedLinearCK T)
    {a : A} {c : ℝ} (hc : ∀ n, T (spike A n) ↑(Psi.inr a) = T (spike A n) ∞)
    (hu : T (clopenInd univ isClopen_univ) ↑(Psi.inr a) = T (clopenInd univ isClopen_univ) ∞)
    (hb : ∀ b : A, (row hT ↑(Psi.inr a)).toFun (patch hA b) =
      (scalar (A := A) c ↑(Psi.inr a)).toFun (patch hA b)) :
    row hT ↑(Psi.inr a) = scalar (A := A) c ↑(Psi.inr a) := by
  have hatom : (row hT ↑(Psi.inr a)).atom = (scalar (A := A) c ↑(Psi.inr a)).atom := by
    funext n
    change T (spike A n) ↑(Psi.inr a) - T (spike A n) ∞ =
      c * (spike A n ↑(Psi.inr a) - spike A n ∞)
    rw [hc, spike_branch, sub_self, sub_self, mul_zero]
  apply BoundedFunctional.eq_of_mu_eq hA
  refine BoundedFunctional.mu_eq_of_data_eq hA hatom ?_ ?_
  · funext b
    unfold BoundedFunctional.weight
    rw [hatom]
    exact congrArg (fun r => r - _) (hb b)
  · change T (clopenInd univ isClopen_univ) ↑(Psi.inr a) - T (clopenInd univ isClopen_univ) ∞ =
      c * (clopenInd univ isClopen_univ ↑(Psi.inr a) -
        clopenInd (univ : Set (OnePoint (Psi A))) isClopen_univ ∞)
    simp only [hu, clopenInd_apply, Set.indicator_of_mem (mem_univ _), sub_self, mul_zero]

end Operator

open Operator

/-- The scalar part of an operator is detected by every branch outside one countable set,
simultaneously for all inputs. -/
theorem operator (A : Set (Set ℕ)) (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (hF : Few A)
    (T : C(OnePoint (Psi A), ℝ) → C(OnePoint (Psi A), ℝ)) (hT : IsBoundedLinearCK T) :
    ∃ (c : ℝ) (s : Set A), s.Countable ∧ ∀ f : C(OnePoint (Psi A), ℝ), ∀ a : A, a ∉ s →
      T f ↑(Psi.inr a) - c * f ↑(Psi.inr a) = T f ∞ - c * f ∞ := by
  obtain ⟨c, s, hs, hcontrols⟩ := matrix_controls hA hF hT
  -- The bad input branches include *all* exceptions to the row identities.
  let e := s ∪ exceptional hA hT
  have he : e.Countable := hs.union (countable_exceptional hA hT)
  let bad (f : C(OnePoint (Psi A), ℝ)) := {a : A | f ↑(Psi.inr a) ≠ f ∞}
  let u := clopenInd (univ : Set (OnePoint (Psi A))) isClopen_univ
  let out (b : A) := bad (T (patch hA b)) ∪ bad (patch hA b)
  refine ⟨c, s ∪ (⋃ n, bad (T (spike A n))) ∪ bad (T u) ∪ (⋃ b ∈ e, out b),
    (((hs.union (countable_iUnion fun n => countable_exception (T (spike A n)))).union
      (countable_exception (T u))).union (he.biUnion fun b _ =>
        (countable_exception (T (patch hA b))).union (countable_exception (patch hA b)))), ?_⟩
  intro f a ha
  obtain ⟨⟨⟨has, hspike⟩, hu⟩, hout⟩ :=
    show ((a ∉ s ∧ a ∉ ⋃ n, bad (T (spike A n))) ∧ a ∉ bad (T u)) ∧
        a ∉ ⋃ b ∈ e, out b by simpa only [mem_union, not_or] using ha
  have hc (n : ℕ) : T (spike A n) ↑(Psi.inr a) = T (spike A n) ∞ :=
    by_contra fun h => hspike (mem_iUnion.mpr ⟨n, h⟩)
  have hrow : row hT ↑(Psi.inr a) = scalar (A := A) c ↑(Psi.inr a) := by
    refine row_eq_scalar hA hT hc (not_ne_iff.mp hu) fun b => ?_
    by_cases hb : b ∈ e
    · have hn : a ∉ out b := fun h => hout (mem_iUnion₂.mpr ⟨b, hb, h⟩)
      have h₁ : T (patch hA b) ↑(Psi.inr a) = T (patch hA b) ∞ :=
        by_contra fun h => hn (Or.inl h)
      have h₂ : patch hA b ↑(Psi.inr a) = patch hA b ∞ := by_contra fun h => hn (Or.inr h)
      simp only [row, scalar, h₁, h₂, sub_self, mul_zero]
    · obtain ⟨hd, ht⟩ := hcontrols a has
      exact row_on_patch hA hT (fun h => hb (Or.inr h)) hd (ht b (fun h => hb (Or.inl h))) hc
  have h : T f ↑(Psi.inr a) - T f ∞ = c * (f ↑(Psi.inr a) - f ∞) :=
    congrArg (fun φ => φ.toFun f) hrow
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0752

end
end _Consolidated_005

-- Source: TbeOp0752/Recursion.lean
section _Consolidated_006

/-!
# Selecting disjoint pairs for a family of tests

Enumerate real matrices with continuum many repetitions of each. At any stage fewer than
continuum many vertices have been used, so an edge in a prescribed matching of size continuum
can still be chosen. No regularity of the continuum is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Function Cardinal
open scoped Cardinal

/-- One stage for every matrix together with a repetition index. -/
abbrev Stage := (𝔠 : Cardinal.{0}).ord.ToType

/-- An enumeration with continuum many repetitions. -/
def tests : Stage ≃ (ℕ → ℕ → ℝ) × (ℕ → Bool) := by
  apply Classical.choice
  apply Cardinal.eq.mp
  unfold Stage
  simp only [mk_ord_toType, mk_prod, mk_arrow, mk_real, mk_nat, mk_bool, lift_id,
    continuum_power_aleph0, two_power_aleph0, continuum_mul_self]

/-- The stages testing a fixed matrix are uncountable. -/
theorem uncountable_tests (M : ℕ → ℕ → ℝ) : ¬ {i : Stage | (tests i).1 = M}.Countable := by
  intro h
  have sub : range (fun b : ℕ → Bool ↦ tests.symm (M, b)) ⊆ {i : Stage | (tests i).1 = M} := by
    rintro _ ⟨b, rfl⟩
    simp only [mem_ofPred_eq, Equiv.apply_symm_apply]
  have h' := (h.mono sub).to_subtype
  have hr := mk_le_aleph0_iff.mpr h'
  rw [mk_range_eq (f := fun b : ℕ → Bool ↦ tests.symm (M, b)) (by
    intro x y h
    simpa using tests.symm.injective h), mk_arrow, mk_bool, mk_nat, lift_id, lift_id,
    two_power_aleph0] at hr
  exact aleph0_lt_continuum.not_ge hr

private theorem fresh {X : Type} {s : Set X} (hs : #s < 𝔠)
    (g : (ℕ → Bool) → X × X)
    (hg : Pairwise fun i j ↦ Disjoint (vertices (g i)) (vertices (g j))) :
    ∃ i, Disjoint (vertices (g i)) s := by
  by_contra! h
  choose x hx hxs using fun i ↦ not_disjoint_iff.mp (h i)
  have hi : Injective (fun i ↦ (⟨x i, hxs i⟩ : s)) := by
    intro i j e
    by_contra hn
    exact disjoint_iff_forall_ne.mp (hg hn) (hx i) (hx j) (congrArg Subtype.val e)
  have hcard := (mk_le_of_injective hi).trans_lt hs
  simp only [mk_arrow, mk_bool, mk_nat, lift_id, two_power_aleph0, lt_self_iff_false] at hcard

private theorem select {X : Type} (A : Stage → Set (X × X))
    (h : ∀ i, ∃ g : (ℕ → Bool) → X × X, (∀ b, g b ∈ A i) ∧
      Pairwise fun b c ↦ Disjoint (vertices (g b)) (vertices (g c))) (i : Stage)
    (f : ∀ j : Stage, j < i → X × X) :
    ∃ p ∈ A i, ∀ j, ∀ hji : j < i, Disjoint (vertices p) (vertices (f j hji)) := by
  let u := fun j : Iio i ↦ (f j j.property).1
  let v := fun j : Iio i ↦ (f j j.property).2
  have hi : #(Iio i) < 𝔠 := by
    have hi := Cardinal.mk_Iio_lt i (by rw [mk_ord_toType, Ordinal.type_toType])
    rwa [mk_ord_toType] at hi
  have hs : #↥(range u ∪ range v) < 𝔠 := (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_lt_continuum.le (mk_range_le.trans_lt hi) (mk_range_le.trans_lt hi))
  obtain ⟨g, hg, hd⟩ := h i
  obtain ⟨b, hb⟩ := fresh hs g hd
  refine ⟨g b, hg b, fun j hji ↦ hb.mono_right ?_⟩
  rintro x (rfl | rfl)
  · exact Or.inl ⟨⟨j, hji⟩, rfl⟩
  · exact Or.inr ⟨⟨j, hji⟩, rfl⟩

/-- Select an edge at each stage, with different stages using disjoint vertex sets. -/
theorem choose_pairs {X : Type} (A : Stage → Set (X × X))
    (h : ∀ i, ∃ g : (ℕ → Bool) → X × X, (∀ b, g b ∈ A i) ∧
      Pairwise fun b c ↦ Disjoint (vertices (g b)) (vertices (g c))) :
    ∃ f : Stage → X × X, (∀ i, f i ∈ A i) ∧
      Pairwise fun i j ↦ Disjoint (vertices (f i)) (vertices (f j)) := by
  let F := fun i u ↦ (select A h i u).choose
  let f : Stage → X × X := wellFounded_lt.fix (C := fun _ ↦ X × X) F
  have hf (i : Stage) : f i ∈ A i ∧
      ∀ j, j < i → Disjoint (vertices (f i)) (vertices (f j)) := by
    have he : f i = F i (fun j _ ↦ f j) := WellFounded.fix_eq _ _ _
    rw [he]
    exact (select A h i (fun j _ ↦ f j)).choose_spec
  refine ⟨f, fun i ↦ (hf i).1, fun i j hij ↦ ?_⟩
  rcases lt_or_gt_of_ne hij with hlt | hlt
  · exact ((hf j).2 i hlt).symm
  · exact (hf i).2 j hlt

end TopologyByExample.OpenProblems.Solutions.TbeOp0752

end
end _Consolidated_006

-- Source: TbeOp0752/Test.lean
section _Consolidated_007

/-!
# Detecting uniform matrix tails by convergence on subsets

We prove the matrix test used in the argument of Koszmider and Laustsen on operators on
almost disjoint spaces. Baire category supplies a cylinder on which a single cutoff works
in the Cauchy criterion. Varying finitely many columns in that cylinder bounds the tail
of any late row by comparison with one fixed row. Applying convergence on a tail of the
original set then gives convergence of the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Filter Topology

variable {M : ℕ → ℕ → ℝ} {D : Set ℕ}

private def rowSum (M : ℕ → ℕ → ℝ) (B : Set ℕ) (k : ℕ) : ℝ :=
  ∑' n, B.indicator (M k) n

private theorem abs_summable (h : BoundedRows M) (k : ℕ) :
    Summable fun n ↦ |M k n| := by
  obtain ⟨C, hC⟩ := h
  exact summable_of_sum_le (fun _ ↦ abs_nonneg _) (hC k)

private theorem rowSum_union (h : BoundedRows M) {B : Set ℕ} {s : Finset ℕ}
    (hd : Disjoint B ↑s) (k : ℕ) :
    rowSum M (B ∪ ↑s) k = rowSum M B k + ∑ n ∈ s, M k n := by
  have hm := (abs_summable h k).of_abs
  unfold rowSum
  rw [indicator_union_of_disjoint hd, (hm.indicator B).tsum_add (hm.indicator ↑s),
    ← tsum_subtype (↑s : Set ℕ)]
  exact congrArg (_ + ·) (s.tsum_subtype (M k))

private theorem rows_close (ha : ∀ B ⊆ D, B.Infinite → Accepts M B)
    {B : Set ℕ} (hB : B ⊆ D) {δ : ℝ} (hδ : 0 < δ) :
    ∃ N : ℕ, ∀ k ∈ B, ∀ l ∈ B, N ≤ k → N ≤ l →
      |rowSum M B k - rowSum M B l| ≤ δ := by
  rcases B.finite_or_infinite with hf | hi
  · obtain ⟨m, hm⟩ := hf.bddAbove
    exact ⟨m + 1, fun k hk _ _ hmk _ ↦ False.elim ((hm hk).not_gt hmk)⟩
  obtain ⟨c, hc⟩ := ha B hB hi
  obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_inf_principal.mp
    (Metric.tendsto_nhds.mp hc _ (half_pos hδ)))
  refine ⟨N, fun k hk l hl hnk hnl ↦ ?_⟩
  rw [← Real.dist_eq]
  exact (dist_triangle_right _ _ c).trans
    ((add_le_add (hN _ hnk hk).le (hN _ hnl hl).le).trans_eq (add_halves δ))

private def mask (D : Set ℕ) (x : ℕ → Bool) : Set ℕ := {n | n ∈ D ∧ x n = true}

private theorem continuous_rowSum (h : BoundedRows M) (D : Set ℕ) (k : ℕ) :
    Continuous fun x ↦ rowSum M (mask D x) k := by
  classical
  refine continuous_tsum (f := fun n x ↦ (mask D x).indicator (M k) n) ?_
    (abs_summable h k) ?_
  · intro n
    let f : Bool → ℝ := fun b ↦ if n ∈ D ∧ b = true then M k n else 0
    have hc : Continuous f := continuous_of_discreteTopology
    convert hc.comp (continuous_apply (A := fun _ : ℕ ↦ Bool) n) using 1
    funext x
    by_cases hx : n ∈ D ∧ x n = true <;> simp [f, Set.indicator, mask, hx]
  · intro n x
    by_cases hn : n ∈ mask D x
    · rw [indicator_of_mem hn, Real.norm_eq_abs]
    · rw [indicator_of_notMem hn, norm_zero]
      exact abs_nonneg _

private def testSet (M : ℕ → ℕ → ℝ) (D : Set ℕ) (δ : ℝ) (N : ℕ) : Set (ℕ → Bool) :=
  {x | ∀ k ∈ D, ∀ l ∈ D, N ≤ k → N ≤ l → x k ≠ true ∨ x l ≠ true ∨
    |rowSum M (mask D x) k - rowSum M (mask D x) l| ≤ δ}

private theorem isClosed_testSet (h : BoundedRows M) (D : Set ℕ) (δ : ℝ) (N : ℕ) :
    IsClosed (testSet M D δ N) := by
  unfold testSet
  simp only [Set.ofPred_forall]
  refine isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun l ↦
    isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ ?_
  have hc (i : ℕ) : IsClosed {x : ℕ → Bool | x i ≠ true} :=
    (isClosed_discrete {b : Bool | b ≠ true}).preimage
      (continuous_apply (A := fun _ : ℕ ↦ Bool) i)
  exact (hc k).union ((hc l).union
    (isClosed_le ((continuous_rowSum h D k).sub (continuous_rowSum h D l)).abs
      continuous_const))

private theorem testSet_cover (ha : ∀ B ⊆ D, B.Infinite → Accepts M B)
    {δ : ℝ} (hδ : 0 < δ) : ⋃ N, testSet M D δ N = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨N, hN⟩ := rows_close ha (B := mask D x) (fun _ hn ↦ hn.1) hδ
  refine mem_iUnion.mpr ⟨N, fun k hk l hl hnk hnl ↦ ?_⟩
  by_cases hxk : x k = true
  · by_cases hxl : x l = true
    · exact Or.inr (Or.inr (hN k ⟨hk, hxk⟩ l ⟨hl, hxl⟩ hnk hnl))
    · exact Or.inr (Or.inl hxl)
  · exact Or.inl hxk

/-- After a fixed prefix is prescribed, every choice of later coordinates passes
the same Cauchy test. -/
private theorem uniform_prefix (h : BoundedRows M)
    (ha : ∀ B ⊆ D, B.Infinite → Accepts M B) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (N : ℕ) (P : Set ℕ), P ⊆ Iio N ∧ ∀ B ⊆ D ∩ Ici N, ∀ k ∈ B, ∀ l ∈ B,
      |rowSum M (P ∪ B) k - rowSum M (P ∪ B) l| ≤ δ := by
  classical
  obtain ⟨m, x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (isClosed_testSet h D δ) (testSet_cover ha hδ)
  obtain ⟨_, ⟨z, r, rfl⟩, _, hsub⟩ := (PiNat.isTopologicalBasis_cylinders
    (fun _ ↦ Bool)).exists_subset_of_mem_open hx isOpen_interior
  let N := max m r
  refine ⟨N, mask D z ∩ Iio N, inter_subset_right, fun B hB k hk l hl ↦ ?_⟩
  let y : ℕ → Bool := fun n ↦ if n < N then z n else decide (n ∈ B)
  have hy : y ∈ testSet M D δ m := interior_subset (hsub (PiNat.mem_cylinder_iff.mpr
    fun n hn ↦ ite_eq_left (show n < N from hn.trans_le (le_max_right _ _))))
  have he (n : ℕ) (hn : n ∈ B) : y n = true := by
    simp only [not_lt.mpr (show N ≤ n from (hB hn).2), ↓reduceIte, hn, decide_true, y]
  have hm : mask D y = mask D z ∩ Iio N ∪ B := by
    ext n
    by_cases hn : n < N
    · have hnb : n ∉ B := fun h' ↦ hn.not_ge (hB h').2
      simp only [mask, Bool.ite_eq_true_distrib, decide_eq_true_eq, mem_ofPred_eq, hn, ↓reduceIte,
          mem_union, mem_inter_iff, mem_Iio, and_true, hnb, or_false, y]
    · by_cases hb : n ∈ B
      · simp only [mask, Bool.ite_eq_true_distrib, decide_eq_true_eq, mem_ofPred_eq, (hB hb).1, hn,
          ↓reduceIte, hb, and_self, mem_union, mem_inter_iff, true_and, mem_Iio, and_false,
          or_true, y]
      · simp only [mask, Bool.ite_eq_true_distrib, decide_eq_true_eq, mem_ofPred_eq, hn,
          ↓reduceIte, hb, and_false, mem_union, mem_inter_iff, mem_Iio, or_self, y]
  rw [← hm]
  exact ((hy k (hB hk).1 l (hB hl).1 ((le_max_left _ _).trans (hB hk).2)
    ((le_max_left _ _).trans (hB hl).2)).resolve_left (not_not.mpr (he k hk))).resolve_left
      (not_not.mpr (he l hl))

private theorem small_row (h : BoundedRows M) (k : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ t in atTop, ∀ s : Finset ℕ, (∀ n ∈ s, t ≤ n) → ∑ n ∈ s, |M k n| ≤ δ := by
  obtain ⟨F, hF⟩ := summable_iff_vanishing_norm.mp (abs_summable h k) δ hδ
  obtain ⟨m, hm⟩ := F.bddAbove
  filter_upwards [eventually_gt_atTop m] with t ht s hs
  have hd : Disjoint s F := Finset.disjoint_left.mpr fun n hn hnf ↦
    ht.not_ge ((hs n hn).trans (hm hnf))
  exact (le_abs_self _).trans ((Real.norm_eq_abs _).symm.le.trans (hF s hd).le)

/-- Vary the coordinates in a finite set avoiding both row numbers. -/
private theorem compare_rows (h : BoundedRows M) {N k l : ℕ} {P : Set ℕ} {δ : ℝ}
    (hp : P ⊆ Iio N) (hu : ∀ B ⊆ D ∩ Ici N, ∀ k ∈ B, ∀ l ∈ B,
      |rowSum M (P ∪ B) k - rowSum M (P ∪ B) l| ≤ δ)
    (hk : k ∈ D ∩ Ici N) (hl : l ∈ D ∩ Ici N) {s : Finset ℕ}
    (hs : ∀ n ∈ s, n ∈ D ∩ Ici N ∧ n ≠ k ∧ n ≠ l) (hlow : |∑ n ∈ s, M l n| ≤ δ) :
    |∑ n ∈ s, M k n| ≤ 3 * δ := by
  have hpairs : {k, l} ⊆ D ∩ Ici N := by
    simp only [insert_subset_iff, singleton_subset_iff]
    exact ⟨hk, hl⟩
  have hd : Disjoint (P ∪ {k, l}) (↑s : Set ℕ) := by
    refine Set.disjoint_left.mpr fun n hn hns ↦ ?_
    obtain ⟨⟨_, hnN⟩, hnk, hnl⟩ := hs n hns
    rcases hn with hn | hn
    · exact (show n < N from hp hn).not_ge hnN
    · exact hn.elim hnk hnl
  have h₁ := hu {k, l} hpairs k (by simp) l (by simp)
  have h₂ := hu ({k, l} ∪ ↑s) (union_subset hpairs (fun n hn ↦ (hs n hn).1))
    k (by simp) l (by simp)
  rw [← union_assoc, rowSum_union h hd, rowSum_union h hd] at h₂
  rw [abs_le] at h₁ h₂ hlow ⊢
  constructor <;> linarith

private theorem abs_sum_bound {f : ℕ → ℝ} {s : Finset ℕ} {b : ℝ}
    (h : ∀ t ⊆ s, |∑ n ∈ t, f n| ≤ b) : ∑ n ∈ s, |f n| ≤ b + b := by
  rw [← Finset.sum_filter_add_sum_filter_not s (fun n ↦ 0 ≤ f n)]
  apply add_le_add
  · have he : ∑ n ∈ s with 0 ≤ f n, |f n| = ∑ n ∈ s with 0 ≤ f n, f n :=
      Finset.sum_congr rfl fun _ hn ↦ abs_of_nonneg (Finset.mem_filter.mp hn).2
    rw [he]
    exact (le_abs_self _).trans (h _ (Finset.filter_subset _ _))
  · have he : ∑ n ∈ s with ¬0 ≤ f n, |f n| = ∑ n ∈ s with ¬0 ≤ f n, -f n :=
      Finset.sum_congr rfl fun _ hn ↦ abs_of_neg (not_le.mp (Finset.mem_filter.mp hn).2)
    rw [he, Finset.sum_neg_distrib]
    exact (neg_le_abs _).trans (h _ (Finset.filter_subset _ _))

private theorem tails_of_accepts (h : BoundedRows M) (hD : D.Infinite)
    (ha : ∀ B ⊆ D, B.Infinite → Accepts M B) : Tails M D D := by
  intro ε hε
  let δ := ε / 6
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨N, P, hp, hu⟩ := uniform_prefix h ha hδ
  obtain ⟨l, hl, hNl⟩ := hD.exists_gt N
  have hrows : ∀ᶠ t in atTop, ∀ k ∈ Iic l, ∀ s : Finset ℕ,
      (∀ n ∈ s, t ≤ n) → ∑ n ∈ s, |M k n| ≤ δ :=
    (finite_Iic l).eventually_all.mpr fun k _ ↦ small_row h k hδ
  obtain ⟨t, hlt, ht⟩ := ((eventually_gt_atTop l).and hrows).exists
  refine ⟨t, fun k hk s hs ↦ ?_⟩
  rcases le_or_gt k l with hkl | hlk
  · exact (ht k hkl s fun n hn ↦ (hs n hn).2.1).trans (by unfold δ; linarith)
  refine (abs_sum_bound (b := 3 * δ) ?_).trans (by unfold δ; linarith)
  intro u hu'
  refine compare_rows h hp hu ⟨hk, hNl.le.trans hlk.le⟩ ⟨hl, hNl.le⟩ ?_ ?_
  · intro n hn
    obtain ⟨hnD, htn, hnk⟩ := hs n (hu' hn)
    exact ⟨⟨hnD, hNl.le.trans (hlt.le.trans htn)⟩, hnk, (hlt.trans_le htn).ne'⟩
  · exact (Finset.abs_sum_le_sum_abs _ _).trans
      (ht l (mem_Iic.mpr le_rfl) u fun n hn ↦ (hs n (hu' hn)).2.1)

private theorem rowSum_diag (h : BoundedRows M) {B : Set ℕ} {k : ℕ} (hk : k ∈ B)
    {δ : ℝ} (ht : ∀ s : Finset ℕ, (∀ n ∈ s, n ∈ B ∧ n ≠ k) → ∑ n ∈ s, |M k n| ≤ δ) :
    |rowSum M B k - M k k| ≤ δ := by
  classical
  let E := B \ {k}
  have hd : Disjoint E (↑({k} : Finset ℕ) : Set ℕ) := by
    rw [Finset.coe_singleton]
    exact disjoint_sdiff_left
  have he := rowSum_union h hd k
  rw [Finset.coe_singleton, show E ∪ {k} = B from
    sdiff_union_of_subset (singleton_subset_iff.mpr hk), Finset.sum_singleton] at he
  rw [he, add_sub_cancel_right]
  have hl : Tendsto (fun s : Finset ℕ ↦ ∑ n ∈ s, E.indicator (M k) n) atTop
      (𝓝 (rowSum M E k)) := ((abs_summable h k).of_abs.indicator E).hasSum
  refine le_of_tendsto hl.abs (Eventually.of_forall fun s ↦ ?_)
  have hs : ∑ n ∈ s, E.indicator (M k) n = ∑ n ∈ s with n ∈ E, M k n := by
    rw [Finset.sum_filter]
    exact Finset.sum_congr rfl fun n _ ↦ by
      by_cases hn : n ∈ E <;> simp [hn]
  rw [hs]
  exact (Finset.abs_sum_le_sum_abs _ _).trans
    (ht _ fun n hn ↦ (Finset.mem_filter.mp hn).2)

private theorem diag_of_tails (h : BoundedRows M) (hD : D.Infinite)
    (ha : ∀ B ⊆ D, B.Infinite → Accepts M B) (ht : Tails M D D) :
    ∃ c : ℝ, Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 D) (𝓝 c) := by
  have hn : NeBot (atTop ⊓ 𝓟 D) := by
    refine frequently_mem_iff_neBot.mp (frequently_atTop.mpr fun m ↦ ?_)
    obtain ⟨k, hk, hmk⟩ := hD.exists_gt m
    exact ⟨k, hmk.le, hk⟩
  apply CompleteSpace.complete
  refine Metric.cauchy_iff.mpr ⟨inferInstance, fun ε hε ↦ ?_⟩
  have hδ : 0 < ε / 4 := by positivity
  obtain ⟨t, ht⟩ := ht _ hδ
  let B := D ∩ Ici t
  obtain ⟨N, hN⟩ := rows_close ha (B := B) inter_subset_left hδ
  have hmem : B ∩ Ici N ∈ atTop ⊓ 𝓟 D := by
    rw [mem_inf_principal, mem_atTop_sets]
    exact ⟨max t N, fun k hk hkd ↦ ⟨⟨hkd, (le_max_left _ _).trans hk⟩,
      (le_max_right _ _).trans hk⟩⟩
  have he (k : ℕ) (hk : k ∈ B) : |rowSum M B k - M k k| ≤ ε / 4 :=
    rowSum_diag h hk fun s hs ↦ ht k hk.1 s fun n hn ↦
      ⟨(hs n hn).1.1, (hs n hn).1.2, (hs n hn).2⟩
  refine ⟨_, image_mem_map hmem, ?_⟩
  rintro _ ⟨k, ⟨hk, hnk⟩, rfl⟩ _ ⟨l, ⟨hl, hnl⟩, rfl⟩
  have hc := hN k hk l hl hnk hnl
  rw [Real.dist_eq, abs_lt]
  have hx := abs_le.mp (he k hk)
  have hy := abs_le.mp (he l hl)
  rw [abs_le] at hc
  constructor <;> linarith

/-- Convergence of restricted row sums on every infinite subset forces diagonal
convergence and uniform off-diagonal tails on the whole set. -/
public theorem good_of_accepts {M : ℕ → ℕ → ℝ} (h : BoundedRows M) {D : Set ℕ} (hD : D.Infinite)
    (ha : ∀ B ⊆ D, B.Infinite → Accepts M B) : Good M D := by
  have ht := tails_of_accepts h hD ha
  exact ⟨diag_of_tails h hD ha ht, ht⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0752

end
end _Consolidated_007

-- Source: TbeOp3749.lean
section _Consolidated_008

/-!
# A second-countable space with a selection on `[X]³` but no continuous weak selection

Hrušák and Martínez-Ruiz asked whether some second-countable Hausdorff space admits a continuous
Vietoris selection on `[X]^n` for some `n ≥ 3` but no continuous weak selection. The answer is
yes: take `X = G ∪ {(0, 1), (0, -1)}` in the plane, `G` the graph of `sin t⁻¹` over `(0, 1]`, and
`n = 3`. The space is a subspace of the plane, so it is Hausdorff and second countable; a
three-point subset has a unique point of largest first coordinate, and selecting it is
continuous; and `X` has no continuous weak selection.

The space and the selection are those of D. Buhagiar and V. Gutev, "Selections and deleted symmetric
products", Tsukuba J. Math. 41 (2017), 1–20, pp. 1–2 (see also Example 2.5 there). The source
deduces the absence of a continuous weak selection from `X` having three noncut points; the proof
given here is instead a direct argument, through the connectedness of the parameter region
`{0 < s < t ≤ 1}` and two sequences approaching `(0, 1)` and `(0, -1)`: the reference and this
argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3749

/-- The sine curve graph with the two points `(0, 1)` and `(0, -1)` added is a second-countable
Hausdorff space with a continuous selection on `[X]³` and no continuous weak selection. -/
theorem proved : HrusakMartinezRuizSecondCountableExactNSelectionNoWeakSelection :=
  ⟨Space, inferInstance, 3, inferInstance, inferInstance, le_rfl, hasExactNSelection,
    not_hasWeakSelection⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3749

end
end _Consolidated_008

-- Source: TbeOp4283.lean
section _Consolidated_009

/-!
# Nearest points and Wijsman continuity on the labelled levels

The ordered level metric and its Ball-continuous selector are due to the solution of
TBE-OP-4517. Each nonempty closed subset of that space contains a nearest point to
each center. Indeed, a set missing the tip meets only finitely many levels, and then
has only finitely many distances to the center. For a set containing the tip, the center
is either a member or has the tip as a nearest point. Consequently, avoiding a closed
ball is an open Wijsman condition. This transfers the existing selector to Gutev's
Wijsman question, TBE-OP-4283 (Problem 5.31 in V. Gutev, “Selections and hyperspaces”,
and Question 1 in V. Gutev and T. Nogura, “Selections for Vietoris-like hyperspace topologies”).
The level space and its selector are imported from Lucas Wiman’s contribution for TBE-OP-4517.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress3Part2
open TopologyByExample.OpenProblems.Solutions.TbeOp4517

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4283

open Point

private abbrev X := Point true
private abbrev H := VietorisHyperspace X

private theorem finite_heights {F : H} (h : tip ∉ F.val) : (height '' F.val).Finite := by
  obtain ⟨r, hr, hmiss⟩ := open_iff_tip.mp F.property.1.isOpen_compl h
  obtain ⟨N, hN⟩ : ∃ N, weight N < r := exists_pow_lt_of_lt_one hr (by norm_num)
  apply ((finite_Iic N).image weight).subset
  rintro _ ⟨(_ | ⟨m, a⟩), hm, rfl⟩
  · exact (h hm).elim
  · refine ⟨m, ?_, rfl⟩
    change m ≤ N
    by_contra! hlt
    exact hmiss (node m a) ((weight_anti hlt).trans hN) hm

private theorem finite_distances {F : H} (h : tip ∉ F.val) (x : X) :
    (dist x '' F.val).Finite := by
  have hh := finite_heights h
  refine (((finite_singleton 0).union (hh.image (max (height x)))).union
    (hh.image (height x + ·))).subset ?_
  rintro _ ⟨y, hy, rfl⟩
  change distance x y ∈ _
  classical
  unfold distance
  split
  · exact Or.inl (Or.inl rfl)
  split
  · exact Or.inl (Or.inr ⟨_, ⟨y, hy, rfl⟩, rfl⟩)
  · exact Or.inr ⟨_, ⟨y, hy, rfl⟩, rfl⟩

private theorem exists_nearest (x : X) (F : H) :
    ∃ y ∈ F.val, ∀ z ∈ F.val, dist x y ≤ dist x z := by
  by_cases hx : x ∈ F.val
  · exact ⟨x, hx, fun z _ ↦ by simp only [dist_self, dist_nonneg]⟩
  by_cases ht : tip ∈ F.val
  · refine ⟨tip, ht, fun z hz ↦ ?_⟩
    rw [dist_tip]
    exact height_le_dist (fun he ↦ hx (he ▸ hz))
  · obtain ⟨_, ⟨y, hy, rfl⟩, hmin⟩ := exists_min_image (dist x '' F.val) id
      (finite_distances ht x) (F.property.2.image _)
    exact ⟨y, hy, fun z hz ↦ hmin _ ⟨z, hz, rfl⟩⟩

private noncomputable def dSet (x : X) (F : H) : ℝ :=
  sInf {r : ℝ | ∃ y ∈ F.val, r = dist x y}

private theorem dSet_attained (x : X) (F : H) :
    ∃ y ∈ F.val, dSet x F = dist x y ∧ ∀ z ∈ F.val, dist x y ≤ dist x z := by
  obtain ⟨y, hy, hm⟩ := exists_nearest x F
  refine ⟨y, hy, IsLeast.csInf_eq ⟨⟨y, hy, rfl⟩, ?_⟩, hm⟩
  rintro _ ⟨z, hz, rfl⟩
  exact hm z hz

private theorem open_test (x : X) {U : Set ℝ} (h : IsOpen U) :
    @IsOpen H (wijsmanHyperTopology X) {F | dSet x F ∈ U} :=
  isOpen_generateFrom_of_mem ⟨x, U, h, rfl⟩

private theorem open_hit (U : Set X) (hU : IsOpen U) :
    @IsOpen H (wijsmanHyperTopology X) {F | (F.val ∩ U).Nonempty} := by
  let : TopologicalSpace H := wijsmanHyperTopology X
  apply isOpen_iff_mem_nhds.mpr
  rintro F ⟨x, hx, hxU⟩
  obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hU x hxU
  have hF : dSet x F < r := by
    obtain ⟨_, _, hd, hm⟩ := dSet_attained x F
    simpa only [hd, dist_self] using (hm x hx).trans_lt (by simpa using hr : dist x x < r)
  refine mem_of_superset ((open_test x (U := Iio r) isOpen_Iio).mem_nhds hF) ?_
  intro G hG
  obtain ⟨y, hy, hd, _⟩ := dSet_attained x G
  change dSet x G < r at hG
  exact ⟨y, hy, hsub (by simpa only [Metric.mem_ball, dist_comm y, ← hd] using hG)⟩

private theorem open_miss_ball (x : X) (r : ℝ) :
    @IsOpen H (wijsmanHyperTopology X) {F | ∀ y ∈ F.val, r < dist x y} := by
  convert open_test x (U := Ioi r) isOpen_Ioi using 1
  ext F
  obtain ⟨y, hy, hd, hm⟩ := dSet_attained x F
  change (∀ z ∈ F.val, r < dist x z) ↔ r < dSet x F
  rw [hd]
  exact ⟨fun h ↦ h y hy, fun h z hz ↦ h.trans_le (hm z hz)⟩

/-- In the ordered level metric each Ball subbasic open set is Wijsman-open. -/
theorem wijsman_le_ball_levels :
    wijsmanHyperTopology (Point true) ≤ ballHyperTopology (Point true) := by
  let : TopologicalSpace H := wijsmanHyperTopology X
  apply le_generateFrom
  rintro S (⟨U, hU, rfl⟩ | ⟨U, _, ⟨k, c, r, _, hballs⟩, rfl⟩)
  · exact open_hit U hU
  · have heq : {F : H | F.val ⊆ U} =
        ⋂ i, {F : H | ∀ y ∈ F.val, r i < dist (c i) y} := by
      ext F
      simp only [mem_ofPred_eq, mem_iInter]
      constructor
      · intro h i y hy
        by_contra! hn
        have hc : y ∈ Uᶜ := hballs.symm ▸ mem_iUnion.mpr ⟨i, by simpa [dist_comm] using hn⟩
        exact hc (h hy)
      · intro h y hy
        by_contra hn
        obtain ⟨i, hi⟩ := mem_iUnion.mp (hballs ▸ (show y ∈ Uᶜ from hn))
        exact (h i y hy).not_ge (by simpa only [dist_comm, mem_ofPred_eq] using hi)
    rw [heq]
    exact isOpen_iInter_of_finite fun i ↦ open_miss_ball (c i) (r i)

/-- The selector of TBE-OP-4517 is continuous for the Wijsman topology. -/
theorem continuous_wijsman_levels :
    @Continuous _ _ (wijsmanHyperTopology (Point true)) _ selectPoint :=
  continuous_iff_le_induced.mpr
    (wijsman_le_ball_levels.trans (continuous_iff_le_induced.mp continuous_ball))

/-- A nonseparable strongly zero-dimensional metric space with a Wijsman-continuous selection. -/
theorem proved : GutevNonseparableMetricWijsmanSelection :=
  ⟨Point true, inferInstance, stronglyZeroDimensional true, not_separableSpace true,
    selectPoint, continuous_wijsman_levels, selectPoint_mem⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4283

end
end _Consolidated_009

-- Source: TbeOp4513.lean
section _Consolidated_010

/-!
# Ball selectability depends on the compatible metric

Problem TBE-OP-4513 (V. Gutev, *Selections and hyperspaces*, Recent Progress in General Topology
III, Problem 5.30) asks for a strongly zero-dimensional metrizable space with two compatible
metrics `d` and `ρ` such that `ℱ(X)` has a `τ_{B(d)}`-continuous selection but no
`τ_{B(ρ)}`-continuous selection. On the space of `TbeOp4517.Levels`, the ordered metric admits
one (`TbeOp4517.continuous_ball`). For the plain metric, in which distinct points have distance
the sum of their heights, the Ball hyperspace does not separate a singleton on level zero from
the shrinking cylinders of level-zero points that agree with its label on an initial segment.
There are only countably many cylinders, so a continuous selection would have to take each of
the uncountably many isolated values on one of them.

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4513

open TbeOp4517 Point

private abbrev X := Point false
private abbrev Hyp := VietorisHyperspace X

private def copy {b c : Bool} : Point b → Point c
  | tip => tip
  | node n a => node n a

private theorem continuous_copy (b c : Bool) : Continuous (@copy b c) := by
  apply continuous_def.mpr
  intro U hU
  apply open_iff_tip.mpr
  intro ht
  obtain ⟨r, hr, hs⟩ := open_iff_tip.mp hU ht
  refine ⟨r, hr, fun x hx ↦ hs _ ?_⟩
  cases x <;> exact hx

private def betweenMetrics : Point true ≃ₜ Point false where
  toFun := copy
  invFun := copy
  left_inv := by rintro (_ | ⟨_, _⟩) <;> rfl
  right_inv := by rintro (_ | ⟨_, _⟩) <;> rfl
  continuous_toFun := continuous_copy _ _
  continuous_invFun := continuous_copy _ _

private def bits (a : Label) : Set ℕ := a

private def pattern (a : Label) (n : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range n).filter (fun k ↦ k ∈ bits a)

private theorem mem_pattern (a : Label) (n k : ℕ) :
    k ∈ pattern a n ↔ k < n ∧ k ∈ bits a := by
  classical
  simp only [pattern, Finset.mem_filter, Finset.mem_range]

private def cylinder (n : ℕ) (p : Finset ℕ) : Hyp := by
  classical
  let C : Set X := {x | ∃ a : Label, x = node 0 a ∧
    ∀ k < n, k ∈ bits a ↔ k ∈ p}
  refine ⟨C, isOpen_compl_iff.mp (open_iff_tip.mpr ?_), ?_⟩
  · intro _
    refine ⟨1, zero_lt_one, ?_⟩
    rintro _ hx ⟨a, rfl, _⟩
    simp only [height, weight, one_div, pow_zero, lt_self_iff_false] at hx
  · exact ⟨node 0 (p : Set ℕ), (p : Set ℕ), rfl, fun _ _ ↦ Iff.rfl⟩

private theorem mem_own_cylinder (a : Label) (n : ℕ) :
    node 0 a ∈ (cylinder n (pattern a n)).val :=
  ⟨a, rfl, fun k hk ↦ by simp only [mem_pattern, hk, true_and]⟩

private theorem eventually_omit (a : Label) {x : X} (hx : x ≠ node 0 a) :
    ∀ᶠ n : ℕ in atTop, x ∉ (cylinder n (pattern a n)).val := by
  cases x with
  | tip => exact Eventually.of_forall fun _ ⟨_, e, _⟩ ↦ by cases e
  | node m b =>
    by_cases hm : m = 0
    · subst m
      have hd : ∃ k : ℕ, ¬ (k ∈ bits b ↔ k ∈ bits a) := by
        by_contra! he
        exact hx (congrArg (node 0) (Set.ext he))
      obtain ⟨k, hk⟩ := hd
      filter_upwards [eventually_gt_atTop k] with n hkn
      rintro ⟨c, he, h⟩
      obtain rfl := (Point.node.inj he).2
      exact hk ((h k hkn).trans (by simp only [mem_pattern, hkn, true_and]))
    · refine Eventually.of_forall fun _ ⟨_, he, _⟩ ↦ hm (Point.node.inj he).1

private def singletonHyp (a : Label) : Hyp :=
  ⟨{node 0 a}, isClosed_singleton, singleton_nonempty _⟩

private theorem tendsto_singleton (a : Label) :
    Tendsto (fun n ↦ cylinder n (pattern a n)) atTop
      (@nhds Hyp (ballHyperTopology X) (singletonHyp a)) := by
  apply tendsto_nhds_generateFrom_iff.mpr
  rintro S (⟨U, _, rfl⟩ | ⟨U, _, ⟨m, c, r, hr, hballs⟩, rfl⟩) hF
  · obtain ⟨x, rfl, hx⟩ := hF
    exact Eventually.of_forall fun n ↦ ⟨_, mem_own_cylinder a n, hx⟩
  · have ha : node 0 a ∈ U := hF rfl
    have hout (i : Fin m) : r i < dist (node 0 a) (c i) := by
      apply lt_of_not_ge
      intro h
      exact (hballs ▸ mem_iUnion.mpr ⟨i, h⟩ : node 0 a ∈ Uᶜ) ha
    have hne (i : Fin m) : c i ≠ node 0 a := by
      intro he
      have := hout i
      rw [he, dist_self] at this
      exact (hr i).not_gt this
    filter_upwards [eventually_all.mpr (fun i ↦ eventually_omit a (hne i))] with n hn
    intro x hx
    by_contra hxU
    have hxK : x ∈ Uᶜ := hxU
    rw [hballs] at hxK
    obtain ⟨i, hi⟩ := mem_iUnion.mp hxK
    have hxc : x ≠ c i := fun h ↦ hn i (h ▸ hx)
    obtain ⟨d, rfl, _⟩ := hx
    have h := hout i
    rw [dist_plain (Ne.symm (hne i))] at h
    change dist (node 0 d) (c i) ≤ r i at hi
    rw [dist_plain hxc] at hi
    exact h.not_ge hi

private theorem no_selection :
    ¬ ∃ s : Hyp → X, @Continuous Hyp X (ballHyperTopology X) _ s ∧ ∀ F, s F ∈ F.val := by
  rintro ⟨s, hs, hmem⟩
  let : TopologicalSpace Hyp := ballHyperTopology X
  have hsur (a : Label) : node 0 a ∈ range (fun p : ℕ × Finset ℕ ↦ s (cylinder p.1 p.2)) := by
    have hval : s (singletonHyp a) = node 0 a := hmem (singletonHyp a)
    have ht := (@Continuous.continuousAt _ _ (ballHyperTopology X) _ _ (singletonHyp a) hs).tendsto
    have hev : ∀ᶠ n : ℕ in atTop, s (cylinder n (pattern a n)) ∈ ({node 0 a} : Set X) :=
      (ht.comp (tendsto_singleton a)) ((isOpen_node 0 a).mem_nhds hval)
    obtain ⟨n, hn⟩ := hev.exists
    exact ⟨⟨n, pattern a n⟩, hn⟩
  let R := range (fun p : ℕ × Finset ℕ ↦ s (cylinder p.1 p.2))
  have : Countable R := (countable_range _).to_subtype
  apply not_countable (α := Label)
  exact Function.Injective.countable (f := fun a ↦ (⟨node 0 a, hsur a⟩ : R))
    (by intro a c e; simpa only [node.injEq, true_and] using congrArg Subtype.val e)

/-- The Ball hyperspaces of two compatible metrics differ in whether they admit a selector. -/
theorem proved : GutevBallSelectionDependsOnCompatibleMetric :=
  ⟨Point true, Point false, inferInstance, inferInstance, stronglyZeroDimensional true,
    ⟨betweenMetrics⟩, ⟨selectPoint, continuous_ball, selectPoint_mem⟩, no_selection⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4513

end
end
end _Consolidated_010

-- Source: TbeOp4518.lean
section _Consolidated_011

/-!
# A Ball-topology selector on a nonseparable metric space

Problem TBE-OP-4518 (V. Gutev, *Selections and hyperspaces*, Recent Progress in General Topology
III, Problem 5.31, Ball case) asks for a strongly zero-dimensional nonseparable metric space
`(X, d)` such that `ℱ(X)` has a `τ_{B(d)}`-continuous selection. The space and selector built for
the Ball-proximal case (TBE-OP-4517) answer it: that selector is also continuous for the Ball
topology (`TbeOp4517.continuous_ball`), because the only miss-sets it needs are complements of a
single closed ball of positive radius.

The space, the selector and the proof of `TbeOp4517.continuous_ball` were written by an AI model
(OpenAI's Codex, GPT-6.2 Astra) and checked by Claude agents and by Lean; the reduction in this
file is a direct corollary.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4518

/-- The ordered metric on the labelled levels of TBE-OP-4517 has a Ball-continuous selection. -/
theorem proved : GutevNonseparableMetricBallSelection :=
  ⟨TbeOp4517.Point true, inferInstance, TbeOp4517.stronglyZeroDimensional true,
    TbeOp4517.not_separableSpace true, TbeOp4517.selectPoint, TbeOp4517.continuous_ball,
    TbeOp4517.selectPoint_mem⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4518

end
end _Consolidated_011

-- Source: TbeOp4284.lean
section _Consolidated_012

/-!
# TBE-OP-4284: a normal space weakly determined by a selection need not be determined by one

We disprove `HrusakMartinezRuizNormalWdsImpliesDs`: must every normal space that is weakly
determined by a selection (wDS: its topology is the selection topology `τ_f` of some weak
selection `f`) be determined by a continuous weak selection (DS)? The notions are those of
Hrušák and Martínez-Ruiz, *Spaces determined by selections*, Topology Appl. 157 (2010),
Definition 3.2, where the authors say they asked this question in an earlier version of the paper;
the catalogue takes it from Gutev's chapter of *Recent Progress in General Topology III* (2014),
Section 4.

The counterexample is the space `Pt` of `WdsNotDs`: a point `p`, the finite binary strings
(isolated), and a copy `K` of the Cantor set, with the selection topology of an explicit weak
selection `psi`. So `Pt` is wDS by definition (`WdsNotDs.isWdsSpace`). It is regular, since its
clopen sets form a base, and Lindelöf, since it is a countable set together with the compact set
`K`; hence it is normal (`WdsNotDs.normalSpace`). It is not DS
(`WdsNotDs.not_isDsSpace_of_isCompact`): if a continuous weak selection `φ` generated the topology,
compactness of `K` and continuity of `φ` would make all the `φ`-rays through `p` centred in `K`
contain one fixed neighbourhood of `p`, so that `p` would have a countable neighbourhood base; but
the neighbourhoods of `p` omit the prefixes of arbitrary finitely many branches, and a diagonal
choice of a branch rules out a countable base.

The construction and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra)
asked for help on this problem, and checked by the agents and by Lean. They are not taken from a
published source. The 2010 paper records a negative answer through its Example 3.6; this
formalization uses a different example. Definition 3.2 and Example 3.6 of the 2010 paper were read;
Gutev's chapter was not available and was not read. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4284

open TopologyByExample.OpenProblems.RecentProgress3Part2
open TopologyByExample.OpenProblems.Solutions.WdsNotDs

/-- **TBE-OP-4284** fails: there is a normal space weakly determined by a selection that is not
determined by any continuous weak selection. -/
theorem disproved : ¬ HrusakMartinezRuizNormalWdsImpliesDs := fun h =>
  not_isDsSpace_of_isCompact isCompact_K (h Pt normalSpace isWdsSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4284

end
end _Consolidated_012

-- Source: TbeOp3978.lean
section _Consolidated_013

/-!
# TBE-OP-3978: closures of feebly compact subgroups of regular paratopological groups

We prove `proved : TkachenkoClosureFeeblyCompactSubgroupRegularParatopIsSubgroup`: if `N` is a
feebly compact subgroup of a regular `T₁` paratopological group `G`, then the closure of `N` in
`G` is a subgroup.

The closure of any subgroup is closed under multiplication. For inverses: `N` is a regular feebly
compact paratopological group, hence a topological group (a theorem of Banakh and Ravsky; here we
use the library's form of Reznichenko's theorem for `Δ`-nonmeager groups). The usual separated
sequence argument shows that every identity neighbourhood of `N` has finitely many left translates
covering `N`. Given `x ∈ closure N` and an open `O ∋ x⁻¹`, regularity of `G` gives a closed identity
neighbourhood `C` with `C x⁻¹ ⊆ O`; finitely many closed translates `t C` (`t ∈ N`) cover `N`, hence
its closure, so `t⁻¹ x ∈ C` for some `t` and `t⁻¹ ∈ O ∩ N`. The regular case is thus a short
argument from published results. The Hausdorff case is a separate catalogue problem.

The proof was found and formalized by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by
Claude agents and by Lean. No published source recording this answer was found; the result is not
claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology TopologyByExample.SeparateContinuity

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3978

private theorem finite_translate_cover {H : Type*} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (hH : HasOpenAccumulation H) {U : Set H} (hU : U ∈ 𝓝 1) :
    ∃ F : Finset H, ∀ x : H, ∃ t ∈ F, t⁻¹ * x ∈ U := by
  classical
  by_contra! h
  obtain ⟨g, _, hg⟩ := exists_seq_of_forall_finset_exists (fun _ : H => True)
    (fun a b => a⁻¹ * b ∉ U) fun F _ => by
      obtain ⟨x, hx⟩ := h F
      exact ⟨x, trivial, hx⟩
  have h₁ : Continuous (fun p : H × H => p.1⁻¹ * p.2) := continuous_fst.inv.mul continuous_snd
  obtain ⟨W, hWo, hW1, hW⟩ := exists_nhds_square
    (h₁.tendsto' ((1 : H), 1) 1 (by simp only [inv_one, mul_one]) hU)
  have h₂ : Continuous (fun p : H × H => p.1 * p.2⁻¹) := continuous_fst.mul continuous_snd.inv
  obtain ⟨V, hVo, hV1, hV⟩ := exists_nhds_square
    (h₂.tendsto' ((1 : H), 1) 1 (by simp) (hWo.mem_nhds hW1))
  let L (t : H) := (fun y : H => t⁻¹ * y) ⁻¹' V
  have ho (t : H) : IsOpen (L t) := hVo.preimage (continuous_const.mul continuous_id)
  have ht (t : H) : t ∈ L t := by simpa [L] using hV1
  obtain ⟨p, hp⟩ := hH (fun n => L (g n)) (fun n => ho _) (fun n => ⟨_, ht _⟩)
  have hits (k : ℕ) : ∃ n ≥ k, p⁻¹ * g n ∈ W := by
    obtain ⟨n, hkn, y, hpy, hny⟩ := hp (L p) ((ho p).mem_nhds (ht p)) k
    have hmem := hV (show (p⁻¹ * y, (g n)⁻¹ * y) ∈ V ×ˢ V from ⟨hpy, hny⟩)
    refine ⟨n, hkn, ?_⟩
    change p⁻¹ * y * ((g n)⁻¹ * y)⁻¹ ∈ W at hmem
    simpa only [mul_inv_rev, inv_inv, mul_assoc, mul_inv_cancel_left] using hmem
  obtain ⟨n, _, hn⟩ := hits 0
  obtain ⟨m, hm, hm'⟩ := hits (n + 1)
  apply hg n m hm
  have hmem := hW (show (p⁻¹ * g n, p⁻¹ * g m) ∈ W ×ˢ W from ⟨hn, hm'⟩)
  change (p⁻¹ * g n)⁻¹ * (p⁻¹ * g m) ∈ U at hmem
  simpa only [mul_inv_rev, inv_inv, mul_assoc, mul_inv_cancel_left] using hmem

/-- The closure of a feebly compact subgroup of a regular T₁ paratopological group
is closed under multiplication and inversion. -/
public theorem proved :
    RecentProgress3Part2.TkachenkoClosureFeeblyCompactSubgroupRegularParatopIsSubgroup := by
  intro G _ _ N hmul hreg _ hfc x hx y hy
  let : ContinuousMul G := ⟨hmul⟩
  refine ⟨N.toSubmonoid.topologicalClosure.mul_mem hx hy, ?_⟩
  have hN := TbeOp3592.hasOpenAccumulation_of_isFeeblyCompact hfc
  let : ContinuousMul N := ⟨((continuous_subtypeVal.comp continuous_fst).mul
    (continuous_subtypeVal.comp continuous_snd)).subtype_mk _⟩
  let : IsTopologicalGroup N :=
    isTopologicalGroup_of_deltaNonmeager_of_continuousMul hN.deltaNonmeager
  apply mem_closure_iff.mpr
  intro O hOo hxO
  have h1 : (fun z : G => z * x⁻¹) ⁻¹' O ∈ 𝓝 1 :=
    (hOo.preimage (continuous_id.mul continuous_const)).mem_nhds (by simpa using hxO)
  obtain ⟨C, hC, hCc, hCO⟩ := exists_mem_nhds_isClosed_subset h1
  have hCN : ((↑) : N → G) ⁻¹' C ∈ 𝓝 1 := continuous_subtypeVal.continuousAt hC
  obtain ⟨F, hF⟩ := finite_translate_cover hN hCN
  let T (t : N) := (fun z : G => (t : G)⁻¹ * z) ⁻¹' C
  have hc : IsClosed (⋃ t ∈ F, T t) :=
    isClosed_biUnion_finset fun t _ => hCc.preimage (continuous_const.mul continuous_id)
  have hsub : (N : Set G) ⊆ ⋃ t ∈ F, T t := by
    intro z hz
    obtain ⟨t, ht, htz⟩ := hF ⟨z, hz⟩
    exact mem_iUnion₂.mpr ⟨t, ht, htz⟩
  obtain ⟨t, _, htx⟩ := mem_iUnion₂.mp (closure_minimal hsub hc hx)
  have hmem := hCO htx
  change (t : G)⁻¹ * x * x⁻¹ ∈ O at hmem
  exact ⟨(t : G)⁻¹, by simpa [mul_assoc] using hmem, N.inv_mem t.property⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3978

end _Consolidated_013

-- Source: TbeOp1292.lean
section _Consolidated_014

/-!
# TBE-OP-1292: a countable regular Fréchet–Urysohn space of uncountable `π`-weight

Juhász asked (Hrušák, Almost disjoint families and topology, in Recent Progress in General
Topology III, Problem 10.10) whether there is, in ZFC, a countable Fréchet–Urysohn space of
uncountable `π`-weight. Dow answered yes: A. Dow, `π`-weight and the Fréchet–Urysohn property,
Topology Appl. 174 (2014) 56–61, Theorem 3.5, builds in ZFC a countable regular Fréchet–Urysohn
topology on the finite sequences of naturals with `π`-weight at least `𝔟`. A preprint version of
the paper was read in full; the published version was not read.

We formalize Dow's construction (files `Tree`, `Scale`, `Convergence`, `Space` of this
directory) over the library's bounding scale of length `𝔟`, proving only that the `π`-weight is
uncountable (not that it is at least `𝔟`). The construction is uniform in ZFC; there is no case
split. Departures from the paper, all the agents' own: the sets `U_α` are given by an explicit
formula instead of the recursion of Dow's Lemma 3.1, the proof of Lemma 3.4 is reorganised, and
regularity (stated in Dow's abstract, not spelled out in the preprint) is proved from the fact
that every subbasic set is clopen.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1292

open TopologyByExample.CardinalCharacteristics

/-- Juhász's question (Recent Progress III, Problem 10.10) has a positive answer in ZFC:
Dow's space over a scale of length `𝔟` is countable, regular, `T₁`, Fréchet–Urysohn and has
uncountable `π`-weight. -/
theorem proved : RecentProgress3Part2.JuhaszZfcCountableFrechetUncountablePiWeight :=
  ⟨DowSpace boundingDowScale, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, aleph0_lt_topPiWeight⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1292

end
end _Consolidated_014

-- Source: TbeOp0752/Control.lean
section _Consolidated_015

/-!
# Matrix estimates on unions of branches

If the union of any two branches outside a countable set is good, then the diagonal has
a common limit there. Estimates on the off-diagonal entries combine across finite unions.
Both statements survive passing to subsets of the unions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Filter Topology Function

variable {M : ℕ → ℕ → ℝ} {R S U V : Set ℕ}

private theorem tails_mono (h : Tails M R S) (hr : U ⊆ R) (hs : V ⊆ S) : Tails M U V := by
  intro ε hε
  obtain ⟨N, hN⟩ := h ε hε
  exact ⟨N, fun k hk s H ↦ hN k (hr hk) s fun n hn ↦ ⟨hs (H n hn).1, (H n hn).2⟩⟩

private theorem tails_rows (h : Tails M R S) (g : Tails M U S) : Tails M (R ∪ U) S := by
  intro ε hε
  obtain ⟨m, hm⟩ := h ε hε
  obtain ⟨n, hn⟩ := g ε hε
  refine ⟨max m n, fun k hk t H ↦ ?_⟩
  rcases hk with hk | hk
  · exact hm k hk t fun i hi ↦ ⟨(H i hi).1, le_trans (le_max_left _ _) (H i hi).2.1, (H i hi).2.2⟩
  · exact hn k hk t fun i hi ↦ ⟨(H i hi).1, le_trans (le_max_right _ _) (H i hi).2.1, (H i hi).2.2⟩

private theorem tails_cols (h : Tails M R S) (g : Tails M R V) : Tails M R (S ∪ V) := by
  classical
  intro ε hε
  obtain ⟨m, hm⟩ := h _ (half_pos hε)
  obtain ⟨n, hn⟩ := g _ (half_pos hε)
  refine ⟨max m n, fun k hk t H ↦ ?_⟩
  rw [← Finset.sum_filter_add_sum_filter_not t (fun i ↦ i ∈ S)]
  refine (add_le_add (hm k hk _ ?_) (hn k hk _ ?_)).trans (le_of_eq (add_halves ε))
  · intro i hi
    obtain ⟨hi, hiS⟩ := Finset.mem_filter.mp hi
    exact ⟨hiS, le_trans (le_max_left _ _) (H i hi).2.1, (H i hi).2.2⟩
  · intro i hi
    obtain ⟨hi, hiS⟩ := Finset.mem_filter.mp hi
    exact ⟨(H i hi).1.resolve_left hiS, le_trans (le_max_right _ _) (H i hi).2.1, (H i hi).2.2⟩

private theorem diag_eq {c d : ℝ} (hr : R.Infinite)
    (h : Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 R) (𝓝 c))
    (g : Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 R) (𝓝 d)) : c = d := by
  have hn : ∃ᶠ k in atTop, k ∈ R := by
    refine frequently_atTop.mpr fun i ↦ ?_
    obtain ⟨n, hn, hi⟩ := not_bddAbove_iff.mp hr.not_bddAbove i
    exact ⟨n, hi.le, hn⟩
  have : NeBot (atTop ⊓ 𝓟 R) := frequently_iff_neBot.mp hn
  exact tendsto_nhds_unique h g

private theorem diag_join {c : ℝ}
    (h : Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 R) (𝓝 c))
    (g : Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 S) (𝓝 c)) :
    Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 (R ∪ S)) (𝓝 c) := by
  rw [← sup_principal, inf_sup_left]
  exact h.sup g

private theorem diag_sub {c : ℝ}
    (h : Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 S) (𝓝 c)) (hr : R ⊆ S) :
    Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 R) (𝓝 c) :=
  h.mono_left (inf_le_inf_left _ (principal_mono.mpr hr))

/-- Thin out the selected pairs that touch countably many exceptional branches. -/
theorem control_of_pairs {X : Type} (B : X → Set ℕ) (hB : ∀ x, (B x).Infinite)
    {A : Set (Set ℕ)} (p : A → X × X)
    (hd : Pairwise fun a b ↦ Disjoint (vertices (p a)) (vertices (p b)))
    (hb : ∀ a : A, a.val ⊆ B (p a).1 ∪ B (p a).2)
    (s : Set X) (hs : s.Countable) (x : X) (hx : x ∉ s)
    (hg : ∀ u ∉ s, ∀ v ∉ s, Good M (B u ∪ B v)) : Controls A M := by
  have h1 : Injective (fun a ↦ (p a).1) := by
    intro a b e
    exact Classical.byContradiction fun hn ↦ disjoint_iff_forall_ne.mp (hd hn)
      (show (p a).1 ∈ vertices (p a) by simp [vertices])
      (show (p b).1 ∈ vertices (p b) by simp [vertices]) e
  have h2 : Injective (fun a ↦ (p a).2) := by
    intro a b e
    exact Classical.byContradiction fun hn ↦ disjoint_iff_forall_ne.mp (hd hn)
      (show (p a).2 ∈ vertices (p a) by simp [vertices])
      (show (p b).2 ∈ vertices (p b) by simp [vertices]) e
  obtain ⟨c, hc⟩ := (hg x hx x hx).1
  have hv (v : X) (hv : v ∉ s) :
      Tendsto (fun k ↦ M k k) (atTop ⊓ 𝓟 (B v)) (𝓝 c) := by
    obtain ⟨d, hd⟩ := (hg x hx v hv).1
    have he : c = d := diag_eq (hB x) (diag_sub hc subset_union_left)
      (diag_sub hd subset_union_left)
    exact he.symm ▸ diag_sub hd subset_union_right
  have ht (u : X) (hu : u ∉ s) (v : X) (hv : v ∉ s) : Tails M (B u) (B v) :=
    tails_mono (hg u hu v hv).2 subset_union_left subset_union_right
  refine ⟨c, _, (hs.preimage h1).union (hs.preimage h2), fun a ha ↦ ?_⟩
  have ha₁ : (p a).1 ∉ s := fun h ↦ ha (Or.inl h)
  have ha₂ : (p a).2 ∉ s := fun h ↦ ha (Or.inr h)
  refine ⟨diag_sub (diag_join (hv _ ha₁) (hv _ ha₂)) (hb a), fun b h ↦ ?_⟩
  have hb₁ : (p b).1 ∉ s := fun e ↦ h (Or.inl e)
  have hb₂ : (p b).2 ∉ s := fun e ↦ h (Or.inr e)
  exact tails_mono (tails_rows (tails_cols (ht _ ha₁ _ hb₁) (ht _ ha₁ _ hb₂))
    (tails_cols (ht _ ha₂ _ hb₁) (ht _ ha₂ _ hb₂))) (hb a) (hb b)

end TopologyByExample.OpenProblems.Solutions.TbeOp0752

end
end _Consolidated_015

-- Source: GammaSets/MetrizableOfCH.lean
section _Consolidated_016

/-!
# Under CH, a metrizable `γ`-space of cardinality `𝔭`

Under CH the `Ω_Γ` subgroup of `ℤ^ℕ` of cardinality `𝔠` given by
`TopologyByExample.SelectionPrinciples.exists_omegaGamma_addSubgroup_of_ch` is a metrizable
`γ`-space of cardinality `𝔠 = ℵ₁ = 𝔭`, so the statement
`TopologyByExample.OpenProblems.RecentProgress3Part2.GerlitsNagyMetrizableGammaSpaceCardP`
holds under CH (`gerlitsNagyMetrizableGammaSpaceCardP_of_ch`).

This is a conditional consequence only. The catalogued question (TBE-OP-1061) asks whether such
a space exists in ZFC, and this file does not answer it: Orenshtein and Tsaban cite Miller's
result that there are no uncountable `γ`-sets in the Hechler model, which is not formalized here.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Sections 3 and 5.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal TopologyByExample.OpenProblems

namespace TopologyByExample.SelectionPrinciples

/-- Under CH there is a metrizable `γ`-space of cardinality `𝔭`. This is a conditional
consequence only: it does not settle whether such a space exists in ZFC. -/
theorem gerlitsNagyMetrizableGammaSpaceCardP_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    RecentProgress3Part2.GerlitsNagyMetrizableGammaSpaceCardP := by
  obtain ⟨G, hcard, hG⟩ := exists_omegaGamma_addSubgroup_of_ch hCH
  refine ⟨(G : Set (ℕ → ℤ)), inferInstance, inferInstance, omegaGamma_iff_isGammaSpace.1 hG, ?_⟩
  rw [CardinalCharacteristics.pseudoIntersectionNumber_eq_aleph_one_of_ch hCH, ← hCH]
  exact hcard

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_016

-- Source: TbeOp0752/Construction.lean
section _Consolidated_017

/-!
# Almost disjoint families chosen by matrix tests

At a stage where no countable set of vertices covers the bad pairs, we add a subset of a
bad pair of branches that the matrix does not accept. Repetitions ensure uncountably many
failures for this matrix. At other stages any fresh branch works. The construction follows
the argument of Koszmider and Laustsen for a space with few operators.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set Function Cardinal CardinalCharacteristics
open scoped Cardinal

private abbrev V := ℕ → ℕ
private abbrev Mat := ℕ → ℕ → ℝ

private def Ordinary (B : V → Set ℕ) (M : Mat) : Prop :=
  ∃ s : Set V, s.Countable ∧ ∀ u ∉ s, ∀ v ∉ s, Good M (B u ∪ B v)

private theorem pair_matching (B : V → Set ℕ) (M : Mat)
    (hm : MeasurableSet {p : V × V | ¬ Good M (B p.1 ∪ B p.2)}) :
    ∃ g : (ℕ → Bool) → V × V,
      (∀ b, BoundedRows M → ¬ Ordinary B M → ¬ Good M (B (g b).1 ∪ B (g b).2)) ∧
      Pairwise fun b c ↦ Disjoint (vertices (g b)) (vertices (g c)) := by
  by_cases h : Ordinary B M
  · obtain ⟨e⟩ : Nonempty ((ℕ → Bool) ↪ V) := by
      rw [← Cardinal.le_def]
      simp only [V, mk_arrow, mk_nat, mk_bool, lift_id, aleph0_power_aleph0, two_power_aleph0,
        le_refl]
    refine ⟨fun i ↦ (e i, e i), fun _ _ hn ↦ (hn h).elim, fun i j hij ↦ ?_⟩
    simpa only [vertices, mem_singleton_iff, insert_eq_of_mem, disjoint_singleton_left,
        EmbeddingLike.apply_eq_iff_eq, ne_eq] using e.injective.ne hij
  rcases borel_matching _ hm with ⟨s, hs, hc⟩ | ⟨g, hg, hd⟩
  · apply False.elim
    apply h
    refine ⟨s, hs, fun u hu v hv ↦ ?_⟩
    exact Classical.byContradiction fun hn ↦ (hc (u, v) hn).elim hu hv
  · exact ⟨g, fun i _ _ ↦ hg i, hd⟩

private theorem selected_ad {B : V → Set ℕ}
    (hB : ∀ {x y}, x ≠ y → (B x ∩ B y).Finite)
    (p : Stage → V × V) (hd : Pairwise fun i j ↦ Disjoint (vertices (p i)) (vertices (p j)))
    (b : Stage → Set ℕ) (hb : ∀ i, b i ⊆ B (p i).1 ∪ B (p i).2) :
    Pairwise fun i j ↦ (b i ∩ b j).Finite := by
  intro i j hij
  have hn := disjoint_iff_forall_ne.mp (hd hij)
  refine Set.Finite.subset ?_ (inter_subset_inter (hb i) (hb j))
  rw [union_inter_distrib_right, inter_union_distrib_left, inter_union_distrib_left]
  refine ((hB ?_).union (hB ?_)).union ((hB ?_).union (hB ?_)) <;>
    exact hn (by simp [vertices]) (by simp [vertices])

private theorem exception_free {s : Set V} (hs : s.Countable) : ∃ x, x ∉ s := by
  apply (ne_univ_iff_exists_notMem _).mp
  rintro rfl
  have h := mk_le_aleph0_iff.mpr (countable_univ_iff.mp hs)
  rw [mk_arrow, mk_nat, lift_id, aleph0_power_aleph0] at h
  exact aleph0_lt_continuum.not_ge h

/-- The matrix test and measurability of bad pairs suffice for the construction. -/
theorem construct (B : (ℕ → ℕ) → Set ℕ) (hi : ∀ x, (B x).Infinite)
    (ha : ∀ {x y}, x ≠ y → (B x ∩ B y).Finite)
    (hm : ∀ M, MeasurableSet {p : (ℕ → ℕ) × (ℕ → ℕ) | ¬ Good M (B p.1 ∪ B p.2)})
    (ht : ∀ {M}, BoundedRows M → ∀ {D : Set ℕ}, D.Infinite →
      (∀ b ⊆ D, b.Infinite → Accepts M b) → Good M D) :
    ∃ A : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A ∧
      ¬ A.Countable ∧ Few A := by
  let R (i : Stage) : Set (V × V) := {p | BoundedRows (tests i).1 →
    ¬ Ordinary B (tests i).1 → ¬ Good (tests i).1 (B p.1 ∪ B p.2)}
  obtain ⟨p, hp, hd⟩ := choose_pairs R (fun i ↦ pair_matching B _ (hm _))
  have select (i : Stage) : ∃ b : Set ℕ, b ⊆ B (p i).1 ∪ B (p i).2 ∧ b.Infinite ∧
      (BoundedRows (tests i).1 → ¬ Ordinary B (tests i).1 → ¬ Accepts (tests i).1 b) := by
    by_cases h : BoundedRows (tests i).1 ∧ ¬ Ordinary B (tests i).1
    · by_contra! hn
      apply hp i h.1 h.2
      refine ht h.1 ((hi _).mono subset_union_left) fun b hb hbi ↦ ?_
      exact (hn b hb hbi).2.2
    · exact ⟨_, subset_union_left, hi _, fun hb hn ↦ (h ⟨hb, hn⟩).elim⟩
  choose b hb hbi hba using select
  have hdis := selected_ad ha p hd b hb
  have hinj : Injective b := by
    intro i j he
    by_contra hn
    have hfin := hdis hn
    exact hbi j (by simpa only [he, Std.le_refl, inf_of_le_left] using hfin)
  refine ⟨range b, ⟨?_, ?_⟩, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact hbi i
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    exact hdis (fun e ↦ h (congrArg b e))
  · intro hc
    have h := mk_le_aleph0_iff.mpr hc.to_subtype
    rw [mk_range_eq _ hinj, mk_ord_toType] at h
    exact aleph0_lt_continuum.not_ge h
  intro M hM he
  let e := Equiv.ofInjective b hinj
  have ho : Ordinary B M := by
    by_contra hn
    apply uncountable_tests M
    refine (he.preimage e.injective).mono ?_
    intro i hi
    change ¬ Accepts M (b i)
    change (tests i).1 = M at hi
    subst M
    exact hba i hM hn
  obtain ⟨s, hs, hg⟩ := ho
  obtain ⟨x, hx⟩ := exception_free hs
  refine control_of_pairs B hi (fun a ↦ p (e.symm a)) (fun i j hij ↦ hd (e.symm.injective.ne hij))
    (fun a ↦ ?_) s hs x hx hg
  have he : b (e.symm a) = a.val := congrArg Subtype.val (e.apply_symm_apply a)
  exact he ▸ hb (e.symm a)

end TopologyByExample.OpenProblems.Solutions.TbeOp0752

end
end _Consolidated_017

-- Source: TbeOp0752/Family.lean
section _Consolidated_018

/-!
# An almost disjoint family controlling real matrices

The Borel dichotomy applies to a family of branches coded by Baire space. The category
argument in the matrix test provides a witness to failure of acceptance inside any bad pair.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open Set CardinalCharacteristics TopologyByExample.BaireBranches

/-- An uncountable almost disjoint family on which acceptance controls the matrix. -/
theorem exists_few :
    ∃ A : Set (Set ℕ), CardinalCharacteristics.IsAlmostDisjointFamily A ∧
      ¬ A.Countable ∧ Few A :=
  construct branch branch_infinite branch_ad measurable_bad good_of_accepts

end TopologyByExample.OpenProblems.Solutions.TbeOp0752

end
end _Consolidated_018

-- Source: TbeOp0752.lean
section _Consolidated_019


/-!
# Few operators on a Mrówka–Isbell compactum

We formalize the construction behind Theorem 2 of Koszmider and Laustsen,
*A Banach space induced by an almost disjoint family, admitting only few operators
and decompositions* (arXiv:2003.03832). A Borel matching argument supplies an almost
disjoint family controlling all matrices with uniformly bounded row sums. We use
the analysis of functionals on the one-point compactification from TBE-OP-1724.
After subtracting a scalar multiple of the identity, all outputs agree with their
value at infinity off a fixed countable set of branch points. Two coordinate maps
then give an explicit copy of the space of convergent sequences containing the range.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0752

open _root_.OnePoint TbeOp1724 RecentProgress3Part2

/-- An uncountable almost disjoint family giving the required operator decomposition. -/
public theorem proved : KoszmiderZfcPsiCompactFewOperators := by
  obtain ⟨A, hA, ha, hF⟩ := exists_few
  refine ⟨A, OnePoint (Psi A), inferInstance, ∞, hA, ha, inferInstance,
    t2Space_onePoint_psi hA, nonempty_homeomorph_onePoint_psi A, ?_⟩
  intro T hT
  obtain ⟨c, s, hs, he⟩ := operator A hA hF T hT
  obtain ⟨i, hi, hb, hc⟩ := copy A hA s hs
  refine ⟨c, i, hi, hb, ?_⟩
  intro f
  obtain ⟨g, hg⟩ := hc ⟨fun x ↦ T f x - c * f x,
    (T f).continuous.sub (continuous_const.mul f.continuous)⟩ (he f)
  exact ⟨g, fun x ↦ sub_eq_iff_eq_add'.mp (hg x)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0752

end _Consolidated_019
