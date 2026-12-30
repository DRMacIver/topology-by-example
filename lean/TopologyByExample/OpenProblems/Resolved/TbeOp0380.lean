/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Forcing.Principles.Coding
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Submodels.HTheta
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.SmallSets
import TopologyByExample.Forcing.FarRelationRows.Components
import TopologyByExample.Forcing.Poset.Superset
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.CohenSymmetry.Delta
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Cardinals.Alephs
import TopologyByExample.Spaces.MooreGraphDevelopment
import TopologyByExample.Spaces.MooreGraphMetric
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Combinatorics.DeltaSystem
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Spaces.MooreGraphTwoSets
import TopologyByExample.Spaces.MooreGraphCrossings
import TopologyByExample.OpenProblems.Resolved.TransversalFanAdapter
import TopologyByExample.Theorems.Consolidated.GeneralLayer014

/-!
# Separation and submetrizability of normal Moore spaces

LaBerge, *A space with normal countable-to-one regular preimages*, gives a consistent
counterexample to the metrizability question. The finite forcing below gives a graph
construction for this question. For the related submetrizability question of Reed, see
Shakhmatov, Tall and Watson as reported in Gruenhage, *Metrizable spaces and
generalizations*, §7.

An edge of level m belongs to the kth star of either endpoint when k ≤ m.
A coloring by countable ordinals can be separated by choosing thresholds at
the vertices. Every set of ℵ₂ vertices contains edges at
arbitrarily high levels. Under CH this prevents any continuous injection into
a metrizable space, by the argument of Reed in *Open Problems in Topology*, Ch. 9.
This last implication is conditional. The certificate establishes the level matrix
alone, with CH used in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0380

open Set Topology TopologicalSpace Cardinal MooreGraphs MooreGraphs.Data MooreGraphs.Data.Space

/-- A level matrix separating colorings by countable ordinals. -/
private structure Matrix (V C : Type) where
  lev : V → V → ℕ
  size : #V = aleph 2
  colors : #C = ℵ₁
  separate : ∀ c : V → C, ∃ k : V → ℕ, ∀ x y, x ≠ y → 0 < lev x y →
    k x ≤ lev x y → k y ≤ lev x y → c x = c y
  high : ∀ n : ℕ, ∀ f : V → V, Function.Injective f →
    ∃ x y, x ≠ y ∧ n < lev (f x) (f y)

namespace Matrix

variable {V C : Type} (m : Matrix V C)

private def graph : Data V where
  pairs x y := {p | x ≠ y ∧ 0 < m.lev x y ∧ p = (m.lev x y, m.lev x y)}
  finite x y := (finite_singleton (m.lev x y, m.lev x y)).subset (fun _ h ↦ h.2.2)
  no_loops x := by simp

private theorem moore : IsMooreSpace m.graph.Space :=
  CompactTraceAdapter.moore m.graph.moore

private theorem stars (c : V → C) :
    ∃ k : V → ℕ, ∀ x y, (m.graph.star x (k x) ∩ m.graph.star y (k y)).Nonempty → c x = c y := by
  obtain ⟨k, hk⟩ := m.separate c
  refine ⟨k, fun x y ⟨p, hp, hq⟩ ↦ ?_⟩
  by_cases e : x = y
  · rw [e]
  cases p with
  | vertex z => exact (e ((vertex_mem_star.mp hp).symm.trans (vertex_mem_star.mp hq))).elim
  | edge d =>
    have h : d.left ≠ d.right ∧ 0 < m.lev d.left d.right ∧
        (d.l, d.r) = (m.lev d.left d.right, m.lev d.left d.right) := d.ok
    have h' := Prod.mk.inj h.2.2
    rcases Edge.ends e (edge_mem_star.mp hp) (edge_mem_star.mp hq) with
      ⟨rfl, rfl, ha, hb⟩ | ⟨rfl, rfl, ha, hb⟩
    · exact hk _ _ h.1 h.2.1 (ha.trans_eq h'.1) (hb.trans_eq h'.2)
    exact (hk _ _ h.1 h.2.1 (ha.trans_eq h'.1) (hb.trans_eq h'.2)).symm

private theorem normal : NormalSpace m.graph.Space := by
  classical
  have : Infinite C := aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.le.trans_eq m.colors.symm)
  obtain ⟨a,b,ne⟩ := exists_pair_ne C
  refine m.graph.normal_iff.mpr fun S T hd ↦ ?_
  obtain ⟨k, hk⟩ := m.stars fun x ↦ if x ∈ S then a else b
  refine ⟨k, k, fun x hx y hy ↦ disjoint_left.mpr fun z h g ↦ ?_⟩
  have eq := hk x y ⟨z, h, g⟩
  rw [ite_eq_left hx, ite_eq_right (disjoint_right.mp hd hy)] at eq
  exact ne eq

private theorem expand (ι : Type) (F : ι → Set m.graph.Space) (hi : #ι = ℵ₁)
    (hd : OpenProblems.IsDiscreteFamily F) :
    ∃ U : ι → Set m.graph.Space, (∀ i, IsOpen (U i) ∧ F i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
  classical
  obtain ⟨e⟩ := Cardinal.eq.mp (hi.trans m.colors.symm)
  have : Infinite ι := aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.le.trans_eq hi.symm)
  choose N ho hN hu using hd
  have ex (x : V) : ∃ i, ∀ j, vertex x ∈ F j → i = j := by
    by_cases h : ∃ i, vertex x ∈ F i
    · obtain ⟨i, hx⟩ := h
      exact ⟨i, fun j hj ↦ hu _ i j ⟨_, hN _, hx⟩ ⟨_, hN _, hj⟩⟩
    exact ⟨Classical.arbitrary _, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  choose c hc using ex
  obtain ⟨k, hk⟩ := m.stars (e ∘ c)
  let B (x : V) := N (vertex x) ∩ m.graph.star x (k x)
  let U (i : ι) := F i ∪ ⋃ x ∈ m.graph.labels (F i), B x
  refine ⟨U, fun i ↦ ⟨Data.isOpen_iff.mpr fun x hx ↦ ?_, subset_union_left⟩, ?_⟩
  · have h : vertex x ∈ F i := by
      rcases hx with h | h
      · exact h
      obtain ⟨y, hy, _, h⟩ := mem_iUnion₂.mp h
      exact (vertex_mem_star.mp h).symm ▸ (show vertex y ∈ F i from hy)
    obtain ⟨n, hs⟩ := Data.isOpen_iff.mp ((ho _).inter (m.graph.isOpen_star x (k x))) x
      ⟨hN _, vertex_mem_star.mpr rfl⟩
    exact ⟨n, hs.trans ((subset_iUnion₂_of_subset x (show x ∈ m.graph.labels (F i) from h)
      (Subset.refl (B x))).trans subset_union_right)⟩
  intro i j ne
  refine disjoint_left.mpr fun z hz hw ↦ ne ?_
  rcases hz with hz | hz <;> rcases hw with hw | hw
  · exact hu z i j ⟨z, hN z, hz⟩ ⟨z, hN z, hw⟩
  · obtain ⟨y, hy, hn, _⟩ := mem_iUnion₂.mp hw
    exact hu _ i j ⟨z, hn, hz⟩ ⟨_, hN _, hy⟩
  · obtain ⟨x, hx, hn, _⟩ := mem_iUnion₂.mp hz
    exact hu _ i j ⟨_, hN _, hx⟩ ⟨z, hn, hw⟩
  obtain ⟨x, hx, _, h⟩ := mem_iUnion₂.mp hz
  obtain ⟨y, hy, _, g⟩ := mem_iUnion₂.mp hw
  exact (hc x i hx).symm.trans ((e.injective (hk x y ⟨z, h, g⟩)).trans (hc y j hy))

private theorem small (S : Set V) (k : V → ℕ)
    (hd : S.Pairwise fun x y ↦ Disjoint (m.graph.star x (k x)) (m.graph.star y (k y))) :
    #S ≤ ℵ₁ := by
  let F (n : ℕ) := {x ∈ S | k x = n}
  have hs : S ⊆ ⋃ n, F n := fun x hx ↦ mem_iUnion.mpr ⟨k x, hx, rfl⟩
  refine (mk_le_mk_of_subset hs).trans (mk_iUnion_nat aleph0_lt_aleph_one.le fun n ↦ ?_)
  by_contra! h
  have le : #V ≤ #(F n) := by
    rw [m.size, ← one_add_one_eq_two, ← succ_aleph]
    exact Order.succ_le_iff.mpr h
  obtain ⟨i⟩ := le
  let f (x : V) := (i x).val
  have inj : Function.Injective f := Subtype.val_injective.comp i.injective
  obtain ⟨x, y, ne, hxy⟩ := m.high n f inj
  let d : m.graph.Edge :=
    ⟨f x, f y, m.lev (f x) (f y), m.lev (f x) (f y), inj.ne ne, Nat.zero_le _ |>.trans_lt hxy, rfl⟩
  exact disjoint_left.mp (hd (i x).property.1 (i y).property.1 (inj.ne ne))
    ((edge_mem_star (e := d)).mpr (.inl ⟨rfl, (i x).property.2.trans_le hxy.le⟩))
    (edge_mem_star.mpr (.inr ⟨rfl, (i y).property.2.trans_le hxy.le⟩))

private theorem net {Y : Type} [MetricSpace Y] {f : m.graph.Space → Y} (hf : Continuous f)
    (r : ℝ) (hr : 0 < r) :
    ∃ g : V → C, ∀ x y, g x = g y → dist (f (vertex x)) (f (vertex y)) < r := by
  let j (x : V) := f (vertex x)
  let R (x y : V) := r / 2 ≤ dist (j x) (j y)
  obtain ⟨S, hs, hm⟩ := zorn_subset {S : Set V | S.Pairwise R} (by
    intro s h t
    refine ⟨⋃₀ s, ?_, fun _ ↦ subset_sUnion_of_mem⟩
    rintro x ⟨B, hb, hx⟩ y ⟨D, hd, hy⟩ ne
    rcases t.total hb hd with sub | sub
    · exact (h hd : D.Pairwise R) (sub hx) hy ne
    exact (h hb : B.Pairwise R) hx (sub hy) ne)
  change S.Pairwise R at hs
  have ex (x : V) : ∃ y : S, dist (j x) (j y.val) < r / 2 := by
    by_contra! h
    have h' (y) (hy : y ∈ S) : R x y := h ⟨y, hy⟩
    have hi : (insert x S).Pairwise R := by
      rintro a (rfl | ha) b (rfl | hb) ne
      · contradiction
      · exact h' b hb
      · exact (h' a ha : r / 2 ≤ dist _ _).trans_eq (dist_comm _ _)
      exact hs ha hb ne
    have hx := hm hi (subset_insert x S) (mem_insert x S)
    exact (half_pos hr).not_ge ((h ⟨x, hx⟩).trans_eq (dist_self _))
  choose b hb using ex
  have e (x : V) : ∃ k, m.graph.star x k ⊆ f ⁻¹' Metric.ball (j x) (r / 4) :=
    star_of_open (Metric.isOpen_ball.preimage hf) (Metric.mem_ball_self (by positivity))
  choose k hk using e
  have small' : #S ≤ #C := by
    rw [m.colors]
    refine m.small S k fun x hx y hy ne ↦ disjoint_left.mpr fun z hz hw ↦ ?_
    have h₁ : dist (f z) (j x) < r / 4 := hk x hz
    have h₂ : dist (f z) (j y) < r / 4 := hk y hw
    have h₃ : r / 2 ≤ dist (j x) (j y) := hs hx hy ne
    linarith [dist_triangle (j x) (f z) (j y), dist_comm (j x) (f z)]
  obtain ⟨i⟩ := small'
  refine ⟨i ∘ b, fun x y eq ↦ ?_⟩
  have h := hb x
  rw [i.injective eq] at h
  change dist (j x) (j y) < r
  linarith [hb y, dist_triangle (j x) (j (b y)) (j y), dist_comm (j y) (j (b y))]

private theorem not_submetric (ch : continuum.{0} = aleph 1) :
    ¬ SubmetrizableSpace m.graph.Space := by
  intro h
  obtain ⟨Y, _, f, hf, hinj⟩ := Solutions.SubmetrizableDieudonne.exists_metricSpace_injective
    (Y := m.graph.Space)
  choose g hg using fun n : ℕ ↦ m.net hf (1 / ((n : ℝ) + 1)) (by positivity)
  have hj : Function.Injective (fun x ↦ fun n ↦ g n x) := by
    intro x y he
    by_contra ne
    have hd := dist_pos.mpr (hinj.ne (show (vertex x : m.graph.Space) ≠ vertex y from
      fun e ↦ ne (vertex.inj e)))
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hd
    exact hn.not_ge (hg n x y (congrFun he n)).le
  have hle := mk_le_of_injective hj
  rw [m.size, mk_arrow, lift_id, lift_id, mk_nat, m.colors, ← ch, continuum_power_aleph0, ch] at hle
  exact (aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 from one_lt_two)).not_ge hle

end Matrix

open Forcing Forcing.TransitiveModel
private abbrev Z := ZFSet.{0}

private def TableIn (M : Set Z) [TransitiveModel M] : Prop :=
  ∃ L ∈ funsIn M (ZFSet.prod (aleph2In M) (aleph2In M)) ZFSet.omega,
    (∀ f ∈ funsIn M (aleph2In M) (aleph1In M), ∃ k ∈ funsIn M (aleph2In M) ZFSet.omega,
      ∀ x ∈ aleph2In M, ∀ y ∈ aleph2In M, x ≠ y →
        apply k x ∈ apply L (ZFSet.pair x y) → apply k y ∈ apply L (ZFSet.pair x y) →
          apply f x = apply f y) ∧
    ∀ f ∈ M, IsInjection (aleph2In M) (aleph2In M) f → ∀ n ∈ ZFSet.omega,
      ∃ x ∈ aleph2In M, ∃ y ∈ aleph2In M, x ≠ y ∧
        n ∈ apply L (ZFSet.pair (apply f x) (apply f y))

private theorem sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (M : Set Z) [TransitiveModel M]
      (ρ : ℕ → Z), (∀ i, ρ i ∈ M) → (Realize M φ ρ ↔ TableIn M) := by
  unfold TableIn
  zf_sentence

/-- The joint matrix principle in the ambient set universe. -/
public def Hypothesis := TableIn Set.univ

private theorem extract (h : Hypothesis) :
    ∃ V C : Type, Nonempty (Matrix V C) := by
  obtain ⟨L, hL, sep, high⟩ := h
  obtain ⟨V, v⟩ := UniverseCode.exists_type (aleph2In Set.univ)
  obtain ⟨C, c⟩ := UniverseCode.exists_type (aleph1In Set.univ)
  obtain ⟨v⟩ := v
  obtain ⟨c⟩ := c
  obtain ⟨l, rfl⟩ := (((v.pairs v).maps UniverseCode.nat).mem_iff L).mp hL
  have sz := v.card_eq.symm.trans card_aleph2In_univ
  have eq (x y) : apply ((v.pairs v).maps UniverseCode.nat |>.enc l)
      (ZFSet.pair (v.enc x) (v.enc y)) = zfNat (l (x,y)) :=
    (v.pairs v).apply_graph UniverseCode.nat l (x,y)
  refine ⟨V, C,
    ⟨⟨fun x y ↦ l (x,y), sz, c.card_eq.symm.trans card_aleph1In_univ, ?_, ?_⟩⟩⟩
  · intro f
    obtain ⟨k, hk, hs⟩ := sep _ ((v.maps c).mem f)
    obtain ⟨g, rfl⟩ := ((v.maps UniverseCode.nat).mem_iff k).mp hk
    refine ⟨fun x ↦ g x + 1, fun x y ne _ hx hy ↦ c.inj ?_⟩
    have h := hs _ (v.mem x) _ (v.mem y) (v.inj.ne ne)
    change apply (v.graph UniverseCode.nat g) _ ∈ _ →
      apply (v.graph UniverseCode.nat g) _ ∈ _ →
      apply (v.graph c f) _ = apply (v.graph c f) _ at h
    rw [eq, v.apply_graph, v.apply_graph, v.apply_graph, v.apply_graph] at h
    exact h (zfNat_mem_iff.mpr hx) (zfNat_mem_iff.mpr hy)
  intro n f inj
  have hf : IsInjection (aleph2In Set.univ) (aleph2In Set.univ) (v.graph v f) := by
    refine isInjection_of_apply_inj (v.isFunc_graph v f) ?_
    intro a ha b hb e
    obtain ⟨x, rfl⟩ := (v.mem_iff a).mp ha
    obtain ⟨y, rfl⟩ := (v.mem_iff b).mp hb
    rw [v.apply_graph, v.apply_graph] at e
    exact congrArg _ (inj (v.inj e))
  obtain ⟨a, ha, b, hb, ne, h⟩ := high _ (mem_univ _) hf _ (zfNat_mem_omega n)
  obtain ⟨x, rfl⟩ := (v.mem_iff a).mp ha
  obtain ⟨y, rfl⟩ := (v.mem_iff b).mp hb
  rw [v.apply_graph, v.apply_graph, eq, zfNat_mem_iff] at h
  exact ⟨x, y, fun e ↦ ne (congrArg _ e), h⟩

/-- A normal Moore space without a coarser metrizable topology. -/
public theorem disproved0380 (ch : continuum.{0} = aleph 1) (h : Hypothesis) :
    ¬ SetTheoreticFlagship.ReedNormalMooreSubmetrizable := by
  obtain ⟨V, C, ⟨m⟩⟩ := extract h
  exact fun e ↦ m.not_submetric ch (e _ m.moore m.normal)

/-- A nonmetrizable Moore space separating all ℵ₁-indexed discrete closed families. -/
public theorem disproved2116 (h : Hypothesis) :
    ¬ Opit1SetTheoretic.TallAlephOneCwnMooreMetrizable := by
  obtain ⟨V, C, ⟨m⟩⟩ := extract h
  intro e
  obtain ⟨k, hk⟩ := m.graph.metrizable_iff.mp (e _ m.moore fun ι F hi _ hd ↦ m.expand ι F hi hd)
  have h := m.small univ k fun x _ y _ ne ↦ disjoint_left.mpr fun z hx hy ↦ by
    cases z with
    | vertex v => exact ne ((vertex_mem_star.mp hx).symm.trans (vertex_mem_star.mp hy))
    | edge d =>
      rcases Edge.ends ne (edge_mem_star.mp hx) (edge_mem_star.mp hy) with
        ⟨rfl, rfl, ha, hb⟩ | ⟨rfl, rfl, ha, hb⟩
      · exact (hk d trivial trivial).elim ha.not_gt hb.not_gt
      exact (hk d trivial trivial).elim ha.not_gt hb.not_gt
  rw [mk_univ, m.size] at h
  exact (aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 from one_lt_two)).not_ge h

/-! ## Finite conditions

A condition records finitely many levels and cutoffs. A row of cutoffs is indexed by
a table of positive witnesses for a name. The table for any generic coloring by
countable ordinals can be chosen in the ground model's H(ℵ₃). The definition of the
order allows arbitrary indices in this set. Whenever a condition specifies a cutoff,
it must already include a positive witness for some color at that vertex. When an
edge is above both cutoffs the witnesses must include a common color.

In the countable chain condition argument we thin the supports to a Δ-system and
match the records over the root. Each requirement of a common color then comes
from one of the two conditions. In the second Δ-system argument we can add a high
edge between two marked vertices. We first match color witnesses for each row
in the root, which costs only ℵ₁ possibilities by CH.
-/

namespace Ground

open FarRelationRows (snd snd_pair)

local notation "Ω" => (ZFSet.omega : Z)
local notation "P₂" => ZFSet.pair
local notation "×ₛ" => ZFSet.prod

variable {M : Set Z} [TransitiveModel M] {p q u v t x y z a b c d n k S T : Z}

private abbrev H (M : Set Z) [TransitiveModel M] := heredCardLtIn M (aleph3In M)

private theorem hm : H M ∈ M := heredCardLtIn_mem aleph3In_mem

private theorem reg : IsRegularCardinalIn M (aleph3In M) :=
  (isRegularCardinalIn_cardSuccIn aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2)).1

private theorem hw : Ω ∈ aleph3In M := alephNatIn_mem_of_lt (m := 0) (n := 3) (by decide)

private theorem hp (ha : a ∈ H M) (hb : b ∈ H M) : P₂ a b ∈ H M :=
  pair_mem_heredCardLtIn aleph3In_mem reg hw ha hb

private theorem hs (ha : a ∈ M) (h : a ⊆ H M) (hi : HasInjectionIn M a (aleph2In M)) :
    a ∈ H M := mem_heredCardLtIn_of_subset aleph3In_mem reg hw ha h
      ⟨_, alephNatIn_mem_succ 2, hi⟩

private theorem hc (ha : a ∈ M) (h : a ⊆ H M) (hi : IsCountableIn M a) : a ∈ H M :=
  hs ha h (hasInjectionIn_trans ha omega_mem aleph2In_mem hi
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2)))

private theorem hn (h : n ∈ Ω) : n ∈ H M :=
  ordinal_mem_heredCardLtIn aleph3In_mem isCardinalIn_aleph3In (omega_subset_alephNatIn 3 h)

private theorem hv (h : x ∈ aleph2In M) : x ∈ H M :=
  ordinal_mem_heredCardLtIn aleph3In_mem isCardinalIn_aleph3In
    (isOrdinal_aleph3In.isTransitive _ (alephNatIn_mem_succ 2) h)

private def facts (S : Z) := ×ₛ (×ₛ S S) (×ₛ Ω Ω)
private def edgeAt (x y n : Z) := P₂ (P₂ x y) (P₂ ∅ n)
private def cutsAt (t x k : Z) := P₂ (P₂ t x) (P₂ (zfNat 1) k)
private def supp (p : Z) := dom (dom p) ∪ ran (dom p)

private def Says (p t x c : Z) := ∃ r ∈ apply t (P₂ x c), r ⊆ p

private def Raw (M : Set Z) [TransitiveModel M] (p : Z) :=
  (∀ x ∈ H M, ∀ y ∈ H M, ∀ n ∈ Ω, edgeAt x y n ∈ p →
    ∀ m ∈ Ω, edgeAt x y m ∈ p → n = m) ∧
  (∀ t ∈ H M, ∀ x ∈ H M, ∀ k ∈ Ω, cutsAt t x k ∈ p → ∃ c ∈ aleph1In M, Says p t x c) ∧
  ∀ t ∈ H M, ∀ x ∈ H M, ∀ y ∈ H M, ∀ n ∈ Ω, edgeAt x y n ∈ p →
    ∀ k ∈ n, cutsAt t x k ∈ p → ∀ l ∈ n, cutsAt t y l ∈ p →
      ∃ c ∈ aleph1In M, Says p t x c ∧ Says p t y c

private def conditions (M : Set Z) [TransitiveModel M] :=
  ZFSet.sep (Raw M) (finSubsetsIn M (facts (H M)))

private theorem fm (hS : S ∈ M) : facts S ∈ M :=
  prod_mem (prod_mem hS hS) (prod_mem omega_mem omega_mem)

private theorem conditions_mem : conditions M ∈ M := by
  have h := hm (M := M)
  have h₁ := aleph1In_mem (M := M)
  have h₂ := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  refine sep_mem_of_definable ?_ (finSubsetsIn_mem (fm hm))
  unfold Raw Says edgeAt cutsAt
  zfdef

private def Legal (M : Set Z) [TransitiveModel M] (p : Z) := p ∈ conditions M

private theorem nil : Legal M ∅ := by
  refine ZFSet.mem_sep.mpr ⟨empty_mem_finSubsetsIn (fm hm), ?_⟩
  simp [Raw]

private def poset (M : Set Z) [TransitiveModel M] : ForcingPoset M :=
  supersetPoset conditions_mem nil (fun _ _ ↦ ZFSet.empty_subset _)

private theorem le : (poset M).Le p q ↔ Legal M p ∧ Legal M q ∧ q ⊆ p := supersetPoset_le

private theorem Legal.raw (h : Legal M p) : Raw M p := (ZFSet.mem_sep.mp h).2
private theorem Legal.fin (h : Legal M p) : p ∈ finSubsetsIn M (facts (H M)) :=
  (ZFSet.mem_sep.mp h).1
private theorem Legal.mem (h : Legal M p) : p ∈ M := trans conditions_mem h
private theorem Legal.finite (h : Legal M p) : {x | x ∈ p}.Finite :=
  finite_of_mem_finSubsetsIn (fm hm) h.fin

private theorem Legal.sm (h : Legal M p) : supp p ∈ M :=
  union_mem (dom_mem (dom_mem h.mem)) (ran_mem (dom_mem h.mem))

private theorem Legal.sf (h : Legal M p) : {x | x ∈ supp p}.Finite := by
  have hf := finite_dom h.finite
  refine ((finite_dom hf).union (hf.image snd)).subset fun x hx ↦ ?_
  rcases ZFSet.mem_union.mp hx with e | e
  · exact .inl e
  obtain ⟨a,ha⟩ := mem_ran.mp e
  exact .inr ⟨_,ha,snd_pair⟩

private theorem Legal.sh (h : Legal M p) : supp p ⊆ H M := by
  have sub := subset_of_mem_finSubsetsIn (fm hm) h.fin
  intro x hx
  rcases ZFSet.mem_union.mp hx with e | e
  · obtain ⟨y,hy⟩ := mem_dom.mp e
    obtain ⟨z,hz⟩ := mem_dom.mp hy
    exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (sub hz)).1).1
  obtain ⟨y,hy⟩ := mem_ran.mp e
  obtain ⟨z,hz⟩ := mem_dom.mp hy
  exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (sub hz)).1).2

private theorem coords (h : P₂ (P₂ x y) z ∈ p) : x ∈ supp p ∧ y ∈ supp p :=
  ⟨ZFSet.mem_union.mpr (.inl (mem_dom.mpr ⟨_,mem_dom.mpr ⟨_,h⟩⟩)),
    ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨_,mem_dom.mpr ⟨_,h⟩⟩))⟩

private theorem Says.mono (h : Says p t x c) (s : p ⊆ q) : Says q t x c :=
  h.imp fun _ e ↦ ⟨e.1, fun _ a ↦ s (e.2 a)⟩

private def Agree (p q : Z) :=
  ∀ x ∈ supp p, x ∈ supp q → ∀ y ∈ supp p, y ∈ supp q →
    ∀ z ∈ ×ₛ Ω Ω, P₂ (P₂ x y) z ∈ p ↔ P₂ (P₂ x y) z ∈ q

private theorem Agree.flip (h : Agree p q) : Agree q p :=
  fun _ hx hx' _ hy hy' _ hz ↦ (h _ hx' hx _ hy' hy _ hz).symm

private theorem Agree.read (h : Agree p q) (hx : x ∈ supp p) (hy : y ∈ supp p)
    (hz : z ∈ ×ₛ Ω Ω) (a : P₂ (P₂ x y) z ∈ p ∨ P₂ (P₂ x y) z ∈ q) :
    P₂ (P₂ x y) z ∈ p := by
  rcases a with e | e
  · exact e
  exact (h _ hx (coords e).1 _ hy (coords e).2 _ hz).mpr e

private theorem Agree.path {l : Z} (h : Agree p q)
    (he : edgeAt x y n ∈ p) (hn : n ∈ Ω) (hk : k ∈ Ω) (hl : l ∈ Ω)
    (a : cutsAt t x k ∈ p ∨ cutsAt t x k ∈ q)
    (b : cutsAt t y l ∈ p ∨ cutsAt t y l ∈ q) :
    (edgeAt x y n ∈ p ∧ cutsAt t x k ∈ p ∧ cutsAt t y l ∈ p) ∨
    (edgeAt x y n ∈ q ∧ cutsAt t x k ∈ q ∧ cutsAt t y l ∈ q) := by
  by_cases ht : t ∈ supp p
  · exact .inl ⟨he,
      h.read ht (coords he).1 (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1,hk⟩) a,
      h.read ht (coords he).2 (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1,hl⟩) b⟩
  have ha := a.resolve_left fun e ↦ ht (coords e).1
  have hb := b.resolve_left fun e ↦ ht (coords e).1
  exact .inr ⟨h.flip.read (coords ha).2 (coords hb).2
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero,hn⟩) (.inr he),ha,hb⟩

private theorem left_sub (p q : Z) : p ⊆ p ∪ q := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
private theorem right_sub (p q : Z) : q ⊆ p ∪ q := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

private theorem merge (h : Legal M p) (h' : Legal M q) (a : Agree p q) :
    Legal M (p ∪ q) := by
  have l := left_sub p q
  have r := right_sub p q
  refine ZFSet.mem_sep.mpr ⟨union_mem_finSubsetsIn (fm hm) h.fin h'.fin, ?_, ?_, ?_⟩
  · intro x hx y hy n hn e m hm' e'
    rcases ZFSet.mem_union.mp e with he | he
    · exact h.raw.1 _ hx _ hy _ hn he _ hm' (a.read (coords he).1 (coords he).2
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero,hm'⟩) (ZFSet.mem_union.mp e'))
    exact h'.raw.1 _ hx _ hy _ hn he _ hm' (a.flip.read (coords he).1 (coords he).2
      (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero,hm'⟩) (ZFSet.mem_union.mp e').symm)
  · intro t ht x hx k hk e
    rcases ZFSet.mem_union.mp e with he | he
    · obtain ⟨c,hc,hv⟩ := h.raw.2.1 _ ht _ hx _ hk he
      exact ⟨c,hc,hv.mono l⟩
    obtain ⟨c,hc,hv⟩ := h'.raw.2.1 _ ht _ hx _ hk he
    exact ⟨c,hc,hv.mono r⟩
  intro t ht x hx y hy n hn e k hk e₁ m hm' e₂
  have hk' := isOrdinal_omega.isTransitive _ hn hk
  have hm'' := isOrdinal_omega.isTransitive _ hn hm'
  have hb := ZFSet.mem_union.mp e₁
  have hd := ZFSet.mem_union.mp e₂
  have path : (edgeAt x y n ∈ p ∧ cutsAt t x k ∈ p ∧ cutsAt t y m ∈ p) ∨
      (edgeAt x y n ∈ q ∧ cutsAt t x k ∈ q ∧ cutsAt t y m ∈ q) :=
    (ZFSet.mem_union.mp e).elim (fun he ↦ a.path he hn hk' hm'' hb hd)
      (fun he ↦ (a.flip.path he hn hk' hm'' hb.symm hd.symm).symm)
  rcases path with ⟨e,b,d⟩ | ⟨e,b,d⟩
  · obtain ⟨c,hc,u,v⟩ := h.raw.2.2 _ ht _ hx _ hy _ hn e _ hk b _ hm' d
    exact ⟨c,hc,u.mono l,v.mono l⟩
  obtain ⟨c,hc,u,v⟩ := h'.raw.2.2 _ ht _ hx _ hy _ hn e _ hk b _ hm' d
  exact ⟨c,hc,u.mono r,v.mono r⟩

private theorem no_edge_cut : edgeAt a b n ≠ cutsAt t x k := by
  intro e
  have eq : ∅ = (zfNat 1 : Z) := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp e).2).1
  have h : ∅ ∈ (zfNat 1 : Z) := ZFSet.mem_insert _ _
  rw [← eq] at h
  exact ZFSet.notMem_empty _ h

private theorem add_cut (h : Legal M p) (ht : t ∈ H M) (hx : x ∈ H M)
    (hc : c ∈ aleph1In M) (w : Says p t x c) :
    ∃ q, Legal M q ∧ p ⊆ q ∧ ∃ k ∈ Ω, cutsAt t x k ∈ q := by
  let D := {n : Z | n ∈ Ω ∧ ∃ a b, edgeAt a b n ∈ p}
  have hd : D.Finite := by
    refine (h.finite.image (fun z ↦ snd (snd z))).subset ?_
    rintro n ⟨_,a,b,e⟩
    exact ⟨_,e,by simp [edgeAt]⟩
  obtain ⟨k,hk,high⟩ := exists_omega_bound_finite hd fun _ hn ↦ hn.1
  let q := insert (cutsAt t x k) p
  have sub : p ⊆ q := fun _ e ↦ ZFSet.mem_insert_iff.mpr (.inr e)
  have old {a b n} (e : edgeAt a b n ∈ q) : edgeAt a b n ∈ p :=
    (ZFSet.mem_insert_iff.mp e).resolve_left no_edge_cut
  have prev {a b n l r u} (hn : n ∈ Ω) (e : edgeAt a b n ∈ q) (hl : l ∈ n)
      (v : cutsAt r u l ∈ q) : cutsAt r u l ∈ p := by
    refine (ZFSet.mem_insert_iff.mp v).resolve_left fun eq ↦ ?_
    have el : l = k := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).2).2
    subst l
    exact ZFSet.mem_irrefl k ((isOrdinal_omega.mem hk).isTransitive _ (high _ ⟨hn,a,b,old e⟩) hl)
  refine ⟨q,ZFSet.mem_sep.mpr ⟨insert_mem_finSubsetsIn (fm hm)
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht,hx⟩,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1,hk⟩⟩) h.fin,?_,?_,?_⟩,sub,
    k,hk,ZFSet.mem_insert _ _⟩
  · exact fun _ ha _ hb _ hn e _ hl e' ↦ h.raw.1 _ ha _ hb _ hn (old e) _ hl (old e')
  · intro r hr y hy l hl ev
    rcases ZFSet.mem_insert_iff.mp ev with eq | e
    · obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).1
      exact ⟨_,hc,w.mono sub⟩
    obtain ⟨d,hd,hw⟩ := h.raw.2.1 _ hr _ hy _ hl e
    exact ⟨d,hd,hw.mono sub⟩
  intro r hr a ha b hb n hn e l hl u m hm' v
  obtain ⟨d,hd,u',v'⟩ := h.raw.2.2 _ hr _ ha _ hb _ hn (old e)
    _ hl (prev hn e hl u) _ hm' (prev hn e hm' v)
  exact ⟨d,hd,u'.mono sub,v'.mono sub⟩

private theorem add_edge (h : Legal M p) (ha : a ∈ H M) (hb : b ∈ H M) (hn : n ∈ Ω)
    (fresh : ∀ k, edgeAt a b k ∉ p)
    (same : ∀ t ∈ H M, ∀ k ∈ Ω, cutsAt t a k ∈ p → ∀ l ∈ Ω, cutsAt t b l ∈ p →
      ∃ c ∈ aleph1In M, Says p t a c ∧ Says p t b c) :
    Legal M (insert (edgeAt a b n) p) := by
  let q := insert (edgeAt a b n) p
  have sub : p ⊆ q := fun _ e ↦ ZFSet.mem_insert_iff.mpr (.inr e)
  have old {r x k} (e : cutsAt r x k ∈ q) : cutsAt r x k ∈ p :=
    (ZFSet.mem_insert_iff.mp e).resolve_left no_edge_cut.symm
  refine ZFSet.mem_sep.mpr ⟨insert_mem_finSubsetsIn (fm hm)
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha,hb⟩,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero,hn⟩⟩) h.fin,?_,?_,?_⟩
  · intro x hx y hy k hk e l hl v
    rcases ZFSet.mem_insert_iff.mp e with eq | eo <;>
      rcases ZFSet.mem_insert_iff.mp v with eq' | vo
    · exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (eq.trans eq'.symm)).2).2
    · obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).1
      exact (fresh _ vo).elim
    · obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq').1
      exact (fresh _ eo).elim
    exact h.raw.1 _ hx _ hy _ hk eo _ hl vo
  · intro t ht x hx k hk e
    obtain ⟨d,hd,hw⟩ := h.raw.2.1 _ ht _ hx _ hk (old e)
    exact ⟨d,hd,hw.mono sub⟩
  intro t ht x hx y hy m hm' e k hk u l hl v
  rcases ZFSet.mem_insert_iff.mp e with eq | e
  · obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).1
    obtain ⟨c,hc,u',v'⟩ := same _ ht _ (isOrdinal_omega.isTransitive _ hm' hk) (old u)
      _ (isOrdinal_omega.isTransitive _ hm' hl) (old v)
    exact ⟨c,hc,u'.mono sub,v'.mono sub⟩
  obtain ⟨c,hc,u',v'⟩ := h.raw.2.2 _ ht _ hx _ hy _ hm' e _ hk (old u) _ hl (old v)
  exact ⟨c,hc,u'.mono sub,v'.mono sub⟩

private theorem Legal.trace (h : Legal M p) (hr : S ∈ M) :
    p ∩ facts S ∈ finSubsetsIn M (facts S) :=
  mem_finSubsetsIn_of_finite (fm hr) (h.finite.subset fun _ e ↦ (ZFSet.mem_inter.mp e).1)
    fun _ e ↦ (ZFSet.mem_inter.mp e).2

private theorem agree_of_trace (hs : supp p ∩ supp q ⊆ S)
    (eq : p ∩ facts S = q ∩ facts S) : Agree p q := by
  intro x hx hx' y hy hy' z hz
  have h : P₂ (P₂ x y) z ∈ facts S := ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hs (ZFSet.mem_inter.mpr ⟨hx,hx'⟩),
      hs (ZFSet.mem_inter.mpr ⟨hy,hy'⟩)⟩,hz⟩
  exact ⟨fun e ↦ (ZFSet.mem_inter.mp (show P₂ (P₂ x y) z ∈ q ∩ facts S from
    eq ▸ ZFSet.mem_inter.mpr ⟨e,h⟩)).1,
    fun e ↦ (ZFSet.mem_inter.mp (show P₂ (P₂ x y) z ∈ p ∩ facts S from
      eq.symm ▸ ZFSet.mem_inter.mpr ⟨e,h⟩)).1⟩

private theorem facts_cnt (hr : S ∈ M) (hc : IsCountableIn M S) :
    IsCountableIn M (finSubsetsIn M (facts S)) :=
  isCountableIn_finSubsetsIn (fm hr) (isCountableIn_prod (prod_mem hr hr)
    (prod_mem omega_mem omega_mem) (isCountableIn_prod hr hr hc hc)
    (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega))

private theorem ccc : HasCCC M (poset M) := by
  intro A ha ant
  by_contra hu
  have leg (p) (h : p ∈ A) : Legal M p := ant.1 h
  obtain ⟨f,hf,hff,he⟩ := exists_selector_of_definable ha (finSubsetsIn_mem hm)
    (P := fun p r ↦ r = supp p) (by unfold supp; zfdef)
    fun p h ↦ ⟨_,mem_finSubsetsIn_of_finite hm (leg _ h).sf (leg _ h).sh,rfl⟩
  obtain ⟨B,hb,hba,hbig,R,hr,hfr,-,hd⟩ := exists_uncountable_delta_subset ha hm hf hu hff
  have hc := facts_cnt hr (isCountableIn_of_isFiniteIn hr hfr)
  refine hbig (hasInjectionIn_trans hb (finSubsetsIn_mem (fm hr)) omega_mem
    (hasInjectionIn_of_selector hb (finSubsetsIn_mem (fm hr))
      (P := fun p u ↦ u = p ∩ facts R) (by have := fm hr; zfdef)
      (fun _ h ↦ ⟨_,(leg _ (hba h)).trace hr,rfl⟩) ?_) hc)
  intro p hp q hq u _ ep eq
  by_contra ne
  have hs := hd p hp q hq ne
  rw [he _ (hba hp),he _ (hba hq)] at hs
  have a := leg _ (hba hp)
  have b := leg _ (hba hq)
  have g := merge a b (agree_of_trace (fun _ e ↦ hs ▸ e) (ep.symm.trans eq))
  exact ant.2 _ (hba hp) _ (hba hq) ne ⟨_,g,le.mpr ⟨g,a,left_sub p q⟩,
    le.mpr ⟨g,b,right_sub p q⟩⟩

/-! ### Amalgamating a high edge -/

private theorem count2 (hs : S ∈ M) (hc : IsCountableIn M S) :
    HasInjectionIn M S (aleph2In M) := hasInjectionIn_trans hs omega_mem aleph2In_mem hc
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))

private theorem delta (ch : CHIn M) (hf : p ∈ M)
    (hf' : ZFSet.IsFunc (aleph2In M) (finSubsetsIn M (H M)) p) :
    ∃ R ∈ M, IsCountableIn M R ∧ ∃ J ∈ M, J ⊆ aleph2In M ∧ ¬ SmallIn M J ∧
      ∀ i ∈ J, ∀ j ∈ J, i ≠ j → apply p i ∩ apply p j ⊆ R := by
  have h₂ := aleph2In_mem (M := M)
  have c (i) (hi : i ∈ aleph2In M) : IsCountableIn M (apply p i) := by
    have h := (mem_finSubsetsIn hm).mp (apply_mem_codomain hf' hi)
    exact isCountableIn_of_isFiniteIn h.1 h.2.2
  let U := ZFSet.sUnion (ran p)
  have hu : U ∈ M := sUnion_mem (ran_mem hf)
  have sub (i) (hi : i ∈ aleph2In M) : apply p i ⊆ U :=
    fun _ e ↦ ZFSet.mem_sUnion.mpr ⟨_,mem_ran.mpr ⟨i,pair_apply_mem_of_isFunc hf' hi⟩,e⟩
  obtain ⟨e,he,hei⟩ := hasInjectionIn_sUnion_of_indexed_card h₂ isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) h₂ (hasInjectionIn_refl h₂) hf (isFunction_of_isFunc hf')
    (dom_eq_of_isFunc hf') fun i hi ↦ count2 (apply_mem hf (trans h₂ hi)) (c i hi)
  obtain ⟨g,hg,hgf,hw⟩ := exists_selector_of_definable h₂ (cntSubsetsIn_mem h₂)
    (P := fun i S ↦ ∀ x ∈ apply p i, apply e x ∈ S) (by zfdef) fun i hi ↦ by
      obtain ⟨S,hs,hs',hc,hw⟩ := exists_isCountableIn_image he hei.1 h₂
        (apply_mem hf (trans h₂ hi)) (sub i hi) (c i hi)
      exact ⟨S,(mem_cntSubsetsIn h₂).mpr ⟨hs,hs',hc⟩,fun x hx ↦
        hw x hx _ (pair_apply_mem_of_isFunc hei.1 (sub i hi hx))⟩
  obtain ⟨R,hr,J,hj,hj',hbig,-,hd⟩ := CohenSymmetry.countable_delta_system ch hg hgf
  obtain ⟨hrm,-,hrc⟩ := (mem_cntSubsetsIn h₂).mp hr
  let X := ZFSet.sep (fun x ↦ apply e x ∈ R) U
  have hx : X ∈ M := sep_mem_of_definable (by zfdef) hu
  refine ⟨X,hx,hasInjectionIn_trans hx hrm omega_mem
    (hasInjectionIn_of_selector hx hrm (P := fun x y ↦ y = apply e x) (by zfdef)
      (fun _ h ↦ ⟨_,(ZFSet.mem_sep.mp h).2,rfl⟩) ?_) hrc,J,hj,hj',hbig,?_⟩
  · exact fun _ ha _ hb _ _ ea eb ↦ hei.apply_inj (ZFSet.mem_sep.mp ha).1
      (ZFSet.mem_sep.mp hb).1 (ea.symm.trans eb)
  intro i hi j hj'' ne x hx'
  obtain ⟨hp,hq⟩ := ZFSet.mem_inter.mp hx'
  exact ZFSet.mem_sep.mpr ⟨sub _ (hj' hi) hp, by
    rw [← hd i hi j hj'' ne]
    exact ZFSet.mem_inter.mpr ⟨hw _ (hj' hi) _ hp, hw _ (hj' hj'') _ hq⟩⟩

private def colors (M : Set Z) [TransitiveModel M] (R : Z) := funsIn M R (aleph1In M)

private def palette (M : Set Z) [TransitiveModel M] (R : Z) :=
  ×ₛ (finSubsetsIn M (facts R)) (×ₛ (finSubsetsIn M R) (colors M R))

private theorem palette_mem (hr : S ∈ M) : palette M S ∈ M :=
  prod_mem (finSubsetsIn_mem (fm hr)) (prod_mem (finSubsetsIn_mem hr)
    (funsIn_mem hr aleph1In_mem))

private theorem palette_size (ch : CHIn M) (hr : S ∈ M) (hcnt : IsCountableIn M S) :
    SmallIn M (palette M S) := by
  have h₁ := aleph1In_mem (M := M)
  have hf := finSubsetsIn_mem (fm hr)
  have hs := finSubsetsIn_mem hr
  have hc := funsIn_mem hr h₁
  exact size_product 1 hf (prod_mem hs hc)
    (smallIn_of_isCountableIn hf (facts_cnt hr hcnt)) (size_product 1 hs hc
      (smallIn_of_isCountableIn hs (isCountableIn_finSubsetsIn hr hcnt))
      (hasInjectionIn_trans hc (funsIn_mem omega_mem h₁) h₁
        (hasInjectionIn_funsIn_of_domain_inj hr omega_mem h₁
          (omega_subset_aleph1In ZFSet.omega_zero) hcnt)
        (hasInjectionIn_funsIn_omega_aleph1_of_ch ch)))

private def Pattern (M : Set Z) [TransitiveModel M] (R p x u : Z) :=
  ∃ g ∈ colors M R, u = P₂ (p ∩ facts R) (P₂ (R ∩ ({x} : Z)) g) ∧
    ∀ t ∈ R, ∀ k ∈ Ω, cutsAt t x k ∈ p → Says p t x (apply g t)

private theorem pattern (hr : S ∈ M) (h : Legal M p) (hx : x ∈ H M) :
    ∃ u ∈ palette M S, Pattern M S p x u := by
  have h₁ := aleph1In_mem (M := M)
  have h₂ := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  have hxm := trans hm hx
  have hpm := h.mem
  obtain ⟨g,hg,hgf,hw⟩ := exists_selector_of_definable hr h₁
    (P := fun t c ↦ ∀ k ∈ Ω, cutsAt t x k ∈ p → Says p t x c)
    (by unfold Says cutsAt; zfdef) fun t ht ↦ by
      by_cases hv : ∃ k ∈ Ω, cutsAt t x k ∈ p
      · obtain ⟨k,hk,hv⟩ := hv
        obtain ⟨c,hc,e⟩ := h.raw.2.1 _ (h.sh (coords hv).1) _ hx _ hk hv
        exact ⟨c,hc,fun _ _ _ ↦ e⟩
      exact ⟨_,omega_subset_aleph1In ZFSet.omega_zero,
        fun _ hk hf ↦ (hv ⟨_,hk,hf⟩).elim⟩
  have hgc : g ∈ colors M S := (mem_funsIn hr h₁).mpr ⟨hg,hgf⟩
  have hf : S ∩ ({x} : Z) ∈ finSubsetsIn M S :=
    mem_finSubsetsIn_of_finite hr ((finite_singleton x).subset fun _ e ↦
      ZFSet.mem_singleton.mp (ZFSet.mem_inter.mp e).2) (fun _ e ↦ (ZFSet.mem_inter.mp e).1)
  exact ⟨_,ZFSet.pair_mem_prod.mpr ⟨h.trace hr,ZFSet.pair_mem_prod.mpr ⟨hf,hgc⟩⟩,
    g,hgc,rfl,hw⟩

private theorem bridge (hS : S ∈ M) (h : Legal M p) (h' : Legal M q) (ha : a ∈ H M) (hb : b ∈ H M)
    (hn : n ∈ Ω) (hd : insert a (supp p) ∩ insert b (supp q) ⊆ S)
    (w : Pattern M S p a u) (w' : Pattern M S q b u) :
    ∃ r, Legal M r ∧ p ⊆ r ∧ q ⊆ r ∧ (a = b ∨ edgeAt a b n ∈ r) := by
  obtain ⟨g,hg,ep,hw⟩ := w
  obtain ⟨g',_,eq,hw'⟩ := w'
  obtain ⟨e,e'⟩ := ZFSet.pair_inj.mp (ep.symm.trans eq)
  obtain ⟨flag,rfl⟩ := ZFSet.pair_inj.mp e'
  have sub : supp p ∩ supp q ⊆ S := fun _ e ↦ hd (ZFSet.mem_inter.mpr
    ⟨ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_inter.mp e).1),
      ZFSet.mem_insert_iff.mpr (.inr (ZFSet.mem_inter.mp e).2)⟩)
  have hm' := merge h h' (agree_of_trace sub e)
  have l := left_sub p q
  have r := right_sub p q
  by_cases ne : a = b
  · exact ⟨_,hm',l,r,.inl ne⟩
  have na : a ∉ supp q := by
    intro he
    have hs : a ∈ S := hd (ZFSet.mem_inter.mpr
      ⟨ZFSet.mem_insert _ _,ZFSet.mem_insert_iff.mpr (.inr he)⟩)
    have h₁ : a ∈ S ∩ ({a} : Z) := ZFSet.mem_inter.mpr ⟨hs,ZFSet.mem_singleton.mpr rfl⟩
    rw [flag] at h₁
    exact ne (ZFSet.mem_singleton.mp (ZFSet.mem_inter.mp h₁).2)
  have nb : b ∉ supp p := by
    intro he
    have hs : b ∈ S := hd (ZFSet.mem_inter.mpr
      ⟨ZFSet.mem_insert_iff.mpr (.inr he),ZFSet.mem_insert _ _⟩)
    have h₁ : b ∈ S ∩ ({b} : Z) := ZFSet.mem_inter.mpr ⟨hs,ZFSet.mem_singleton.mpr rfl⟩
    rw [← flag] at h₁
    exact ne (ZFSet.mem_singleton.mp (ZFSet.mem_inter.mp h₁).2).symm
  have fresh (k) : edgeAt a b k ∉ p ∪ q := fun he ↦
    (ZFSet.mem_union.mp he).elim (fun e ↦ nb (coords e).2) (fun e ↦ na (coords e).1)
  refine ⟨_,add_edge hm' ha hb hn fresh ?_,
    fun _ e ↦ ZFSet.mem_insert_iff.mpr (.inr (l e)),
    fun _ e ↦ ZFSet.mem_insert_iff.mpr (.inr (r e)),.inr (ZFSet.mem_insert _ _)⟩
  intro t _ k hk h₁ j hj h₂
  have hp := (ZFSet.mem_union.mp h₁).resolve_right fun e ↦ na (coords e).2
  have hq := (ZFSet.mem_union.mp h₂).resolve_left fun e ↦ nb (coords e).2
  have ht := sub (ZFSet.mem_inter.mpr ⟨(coords hp).1,(coords hq).1⟩)
  exact ⟨_,apply_mem_codomain ((mem_funsIn hS aleph1In_mem).mp hg).2 ht,
    (hw t ht k hk hp).mono l,(hw' t ht j hj hq).mono r⟩

private theorem pair_high (ch : CHIn M) (hn : n ∈ Ω)
    (hp' : p ∈ M) (ha' : a ∈ M)
    (hp : ∀ i ∈ aleph2In M, Legal M (apply p i))
    (ha : ∀ i ∈ aleph2In M, apply a i ∈ aleph2In M) :
    ∃ i ∈ aleph2In M, ∃ j ∈ aleph2In M, i ≠ j ∧
      ∃ r, Legal M r ∧ apply p i ⊆ r ∧ apply p j ⊆ r ∧
        (apply a i = apply a j ∨ edgeAt (apply a i) (apply a j) n ∈ r) := by
  have h₂ := aleph2In_mem (M := M)
  obtain ⟨f,hf,hff,he⟩ := exists_selector_of_definable h₂ (finSubsetsIn_mem hm)
    (P := fun i S ↦ S = insert (apply a i) (supp (apply p i))) (by unfold supp; zfdef)
    fun i hi ↦ ⟨_,insert_mem_finSubsetsIn hm (hv (ha i hi))
      (mem_finSubsetsIn_of_finite hm (hp i hi).sf (hp i hi).sh),rfl⟩
  obtain ⟨R,hr,hcnt,J,hj,hs,hbig,hd⟩ := delta ch hf hff
  have hc : colors M R ∈ M := funsIn_mem hr aleph1In_mem
  have hfr := fm hr
  have h₁ := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  by_contra hn'
  refine hbig (hasInjectionIn_trans hj (palette_mem hr) aleph1In_mem
    (hasInjectionIn_of_selector hj (palette_mem hr)
      (P := fun i u ↦ Pattern M R (apply p i) (apply a i) u)
      (by unfold Pattern Says cutsAt; zfdef)
      (fun i hi ↦ pattern hr (hp _ (hs hi)) (hv (ha _ (hs hi)))) ?_)
    (palette_size ch hr hcnt))
  intro i hi j hj' u _ w w'
  by_contra ne
  have h := hd _ hi _ hj' ne
  rw [he _ (hs hi),he _ (hs hj')] at h
  exact hn' ⟨i,hs hi,j,hs hj',ne,bridge hr (hp _ (hs hi)) (hp _ (hs hj'))
    (hv (ha _ (hs hi))) (hv (ha _ (hs hj'))) hn h w w'⟩

/-! ### Reading functions from the generic filter -/

private theorem Legal.inH (h : Legal M p) : p ∈ H M := by
  refine hc h.mem ?_ (isCountableIn_of_isFiniteIn h.mem (isFiniteIn_of_finite h.mem h.finite))
  intro z hz
  obtain ⟨x,hx,y,hy,rfl⟩ := ZFSet.mem_prod.mp (subset_of_mem_finSubsetsIn (fm hm) h.fin hz)
  obtain ⟨a,ha,b,hb,rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨c,hc',d,hd,rfl⟩ := ZFSet.mem_prod.mp hy
  exact hp (hp ha hb) (hp (hn hc') (hn hd))

private theorem name_small (hs' : S ∈ M) (hs'' : S ⊆ aleph2In M)
    (h : t ∈ funsIn M (×ₛ (aleph2In M) S) (antichainsIn M (poset M))) :
    t ∈ H M := by
  have h₂ := aleph2In_mem (M := M)
  have hX := prod_mem h₂ hs'
  obtain ⟨ht,hf⟩ := (mem_funsIn hX (antichainsIn_mem (poset M))).mp h
  have hf' := isFunction_of_isFunc hf
  refine hs ht ?_ (hasInjectionIn_trans ht hX h₂
    (hasInjectionIn_of_selector ht hX (P := fun z x ↦ z = P₂ x (apply t x)) (by zfdef)
      (fun z hz ↦ ?_) (fun _ _ _ _ _ _ e e' ↦ e.trans e'.symm))
    (size_product 2 h₂ hs' (hasInjectionIn_refl h₂) (hasInjectionIn_of_subset hs' hs'')))
  · intro z hz
    obtain ⟨x,hx,A,ha,rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨a,ha',b,hb,rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨hm',hant⟩ := (mem_antichainsIn (poset M)).mp ha
    exact hp (hp (hv ha') (hv (hs'' hb)))
      (hc hm' (fun _ h ↦ Legal.inH (hant.1 h)) (ccc _ hm' hant))
  obtain ⟨x,hx,y,_,rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ⟨x,hx,congrArg _ (apply_eq_of_mem hf' hz).symm⟩

variable {N : CTM.{0}} {G : Set Z} {F L : Z}

private structure Reads (M : Set Z) [TransitiveModel M] (G : Set Z) (F S t : Z) : Prop where
  tag : t ∈ H M
  read : ∀ x ∈ aleph2In M, ∀ y ∈ S, P₂ x y ∈ F ↔ ∃ p ∈ G, Says p t x y

private theorem name (hg : IsGeneric (poset N.carrier) G)
    (hs : S ∈ N.carrier) (hsub : S ⊆ aleph2In N.carrier)
    (hf : F ∈ (N.extend _ hg).carrier) :
    ∃ t, Reads N.carrier G F S t := by
  obtain ⟨τ,hτ,hτn,rfl⟩ := hf
  have hX := prod_mem (aleph2In_mem (M := N.carrier)) hs
  obtain ⟨t,ht,-,hr⟩ := ccc_nice_antichain_map N (poset N.carrier) hX hτ hτn
  have htf := ((mem_funsIn hX (antichainsIn_mem _)).mp ht).2
  refine ⟨t,name_small hs hsub ht,fun x hx y hy ↦ ?_⟩
  have hxy := ZFSet.pair_mem_prod.mpr ⟨hx,hy⟩
  refine (hr _ hxy G hg).trans ⟨?_,?_⟩
  · exact fun ⟨p,hp,hpg⟩ ↦ ⟨p,hpg,p,hp,fun _ e ↦ e⟩
  rintro ⟨p,hpg,q,hq,sub⟩
  have hq' := ((mem_antichainsIn _).mp (apply_mem_codomain htf hxy)).2.1 hq
  exact ⟨q,hq,hg.upward hpg hq' (le.mpr ⟨hg.subset hpg,hq',sub⟩)⟩

private theorem high (ch : CHIn M) (hg : IsGeneric (poset M) G) (hn : n ∈ Ω)
    (hf : IsInjection (aleph2In M) (aleph2In M) F) (hw : Reads M G F (aleph2In M) t) :
    ∃ i ∈ aleph2In M, ∃ j ∈ aleph2In M, i ≠ j ∧ ∃ p ∈ G,
      edgeAt (apply F i) (apply F j) n ∈ p := by
  let W := aleph2In M
  have hW := aleph2In_mem (M := M)
  have ht := trans hm hw.tag
  have hnm := trans (omega_mem (M := M)) hn
  let Q (p : Z) := ∃ i ∈ W, ∃ j ∈ W, i ≠ j ∧ ∃ x ∈ W, ∃ y ∈ W,
    Says p t i x ∧ Says p t j y ∧ (x = y ∨ edgeAt x y n ∈ p)
  have hd : Definable1 M Q := by
    unfold Q W Says edgeAt
    zfdef
  obtain ⟨q,hq,-,hq'⟩ := hg.exists_decides hg.one_mem hd
  rcases hq' with ⟨i,hi,j,hj,ne,x,hx,y,hy,h₁,h₂,h⟩ | hq'
  · have eq := apply_eq_of_mem (isFunction_of_isFunc hf.1)
      ((hw.read _ hi _ hx).mpr ⟨_,hq,h₁⟩)
    have eq' := apply_eq_of_mem (isFunction_of_isFunc hf.1)
      ((hw.read _ hj _ hy).mpr ⟨_,hq,h₂⟩)
    refine ⟨i,hi,j,hj,ne,q,hq,?_⟩
    rw [eq,eq']
    exact h.resolve_left fun e ↦ ne (hf.apply_inj hi hj (eq.trans (e.trans eq'.symm)))
  have hqm := trans conditions_mem (hg.subset hq)
  have hm' := conditions_mem (M := M)
  obtain ⟨a,ha,haf,ha'⟩ := exists_selector_of_definable hW hW
    (P := fun i x ↦ ∃ p ∈ conditions M, q ⊆ p ∧ Says p t i x) (by unfold Says; zfdef)
    fun i hi ↦ by
      have hx := apply_mem_codomain hf.1 hi
      obtain ⟨p,hp,hp'⟩ := (hw.read _ hi _ hx).mp (pair_apply_mem_of_isFunc hf.1 hi)
      obtain ⟨r,hr,hrq,hrp⟩ := hg.directed hq hp
      exact ⟨_,hx,r,hg.subset hr,(le.mp hrq).2.2,hp'.mono (le.mp hrp).2.2⟩
  obtain ⟨p,hp,hpf,hp'⟩ := exists_selector_of_definable hW hm'
    (P := fun i u ↦ q ⊆ u ∧ Says u t i (apply a i)) (by unfold Says; zfdef) ha'
  obtain ⟨i,hi,j,hj,ne,r,hr,li,lj,e⟩ := pair_high ch hn hp ha
    (fun _ he ↦ apply_mem_codomain hpf he) (fun _ he ↦ apply_mem_codomain haf he)
  exact (hq' _ hr (le.mpr ⟨hr,hg.subset hq,fun _ e ↦ li ((hp' _ hi).1 e)⟩)
    ⟨i,hi,j,hj,ne,_,apply_mem_codomain haf hi,_,apply_mem_codomain haf hj,
      (hp' i hi).2.mono li,(hp' j hj).2.mono lj,e⟩).elim

private theorem get_cut (hg : IsGeneric (poset M) G) (hf : ZFSet.IsFunc
    (aleph2In M) (aleph1In M) F) (hw : Reads M G F (aleph1In M) t) (hx : x ∈ aleph2In M) :
    ∃ k ∈ Ω, ∃ p ∈ G, cutsAt t x k ∈ p := by
  have hc := apply_mem_codomain hf hx
  obtain ⟨p,hp,hpv⟩ := (hw.read _ hx _ hc).mp (pair_apply_mem_of_isFunc hf hx)
  have ht := trans hm hw.tag
  have hxm := trans (aleph2In_mem (M := M)) hx
  have h₁ := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  obtain ⟨q,hq,⟨k,hk,he⟩,-⟩ := hg.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ k ∈ Ω, cutsAt t x k ∈ q) (by unfold cutsAt; zfdef)
    fun r hr hrp ↦ by
      obtain ⟨u,hu,sub,w⟩ := add_cut hr hw.tag (hv hx) hc (hpv.mono (le.mp hrp).2.2)
      exact ⟨u,hu,le.mpr ⟨hu,hr,sub⟩,w⟩
  exact ⟨_,hk,_,hq,he⟩

private theorem equality {l : Z} (hg : IsGeneric (poset M) G)
    (hf : ZFSet.IsFunc (aleph2In M) (aleph1In M) F) (hw : Reads M G F (aleph1In M) t)
    (hx : x ∈ aleph2In M) (hy : y ∈ aleph2In M) (hn : n ∈ Ω)
    (hk : k ∈ n) (hl : l ∈ n)
    (e : ∃ p ∈ G, edgeAt x y n ∈ p) (a : ∃ p ∈ G, cutsAt t x k ∈ p)
    (b : ∃ p ∈ G, cutsAt t y l ∈ p) :
    apply F x = apply F y := by
  obtain ⟨p,hp,he⟩ := e
  obtain ⟨q,hq,ha⟩ := a
  obtain ⟨r,hr,hb⟩ := b
  obtain ⟨u,hu,up,uq⟩ := hg.directed hp hq
  obtain ⟨v,hv',vu,vr⟩ := hg.directed hu hr
  have h : Legal M v := hg.subset hv'
  obtain ⟨c,hc,h₁,h₂⟩ := h.raw.2.2 _ hw.tag _ (hv hx) _ (hv hy) _ hn
    ((le.mp vu).2.2 ((le.mp up).2.2 he)) _ hk ((le.mp vu).2.2 ((le.mp uq).2.2 ha))
    _ hl ((le.mp vr).2.2 hb)
  exact (apply_eq_of_mem (isFunction_of_isFunc hf)
    ((hw.read _ hx _ hc).mpr ⟨_,hv',h₁⟩)).trans
    (apply_eq_of_mem (isFunction_of_isFunc hf) ((hw.read _ hy _ hc).mpr ⟨_,hv',h₂⟩)).symm

private def Level (G : Set Z) (x y n : Z) :=
  (n = ∅ ∨ ∃ p ∈ G, edgeAt x y n ∈ p) ∧
    ∀ m ∈ Ω, ∀ p ∈ G, edgeAt x y m ∈ p → n = m

private theorem level (hg : IsGeneric (poset M) G) (hx : x ∈ aleph2In M)
    (hy : y ∈ aleph2In M) : ∃ n ∈ Ω, Level G x y n := by
  by_cases h : ∃ n ∈ Ω, ∃ p ∈ G, edgeAt x y n ∈ p
  · obtain ⟨n,hn,p,hp,he⟩ := h
    refine ⟨n,hn,.inr ⟨p,hp,he⟩,fun m hm' q hq he' ↦ ?_⟩
    obtain ⟨r,hr,rp,rq⟩ := hg.directed hp hq
    have h : Legal M r := hg.subset hr
    exact h.raw.1 _ (hv hx) _ (hv hy) _ hn ((le.mp rp).2.2 he)
      _ hm' ((le.mp rq).2.2 he')
  exact ⟨_,ZFSet.omega_zero,.inl rfl,fun m hm' p hp e ↦ (h ⟨m,hm',p,hp,e⟩).elim⟩

private theorem matrix (hg : IsGeneric (poset N.carrier) G) :
    ∃ L ∈ funsIn (N.extend _ hg).carrier (×ₛ (aleph2In N.carrier) (aleph2In N.carrier)) Ω,
      ∀ x ∈ aleph2In N.carrier, ∀ y ∈ aleph2In N.carrier,
        Level G x y (apply L (P₂ x y)) := by
  let W := aleph2In N.carrier
  let E := (N.extend _ hg).carrier
  let A := genericSet (poset N.carrier) G
  have hw : W ∈ E := subset_genericExtension _ hg.one_mem (aleph2In_mem (M := N.carrier))
  have ha : A ∈ E := genericSet_mem_genericExtension _ hg.toIsFilter
  let B (x y n : Z) := (n = ∅ ∨ ∃ p ∈ A, edgeAt x y n ∈ p) ∧
    ∀ m ∈ Ω, ∀ p ∈ A, edgeAt x y m ∈ p → n = m
  have e (x y n) : B x y n ↔ Level G x y n := by
    simp only [B, A, Level, mem_genericSet hg.subset]
  obtain ⟨L,hL,hf,hv'⟩ := exists_selector_of_definable (prod_mem hw hw) omega_mem
    (P := fun z n ↦ ∀ x ∈ W, ∀ y ∈ W, z = P₂ x y → B x y n)
    (by unfold B edgeAt; zfdef) fun z hz ↦ by
      obtain ⟨x,hx,y,hy,rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨n,hn,h⟩ := level hg hx hy
      refine ⟨n,hn,fun a _ b _ eq ↦ ?_⟩
      obtain ⟨rfl,rfl⟩ := ZFSet.pair_inj.mp eq
      exact (e _ _ _).mpr h
  exact ⟨L,(mem_funsIn (prod_mem hw hw) omega_mem).mpr ⟨hL,hf⟩,
    fun x hx y hy ↦ (e _ _ _).mp (hv' _ (ZFSet.pair_mem_prod.mpr ⟨hx,hy⟩) x hx y hy rfl)⟩

private theorem table (ch : CHIn N.carrier) (hg : IsGeneric (poset N.carrier) G) :
    TableIn (N.extend _ hg).carrier := by
  let W := aleph2In N.carrier
  let E := (N.extend _ hg).carrier
  let A := genericSet (poset N.carrier) G
  have sub : N.carrier ⊆ E := subset_genericExtension _ hg.one_mem
  have hw : W ∈ E := sub aleph2In_mem
  have ha : A ∈ E := genericSet_mem_genericExtension _ hg.toIsFilter
  obtain ⟨L,hL,hl⟩ := matrix hg
  have lf := ((mem_funsIn (prod_mem hw hw) omega_mem).mp hL).2
  unfold TableIn
  rw [ccc_aleph1In_eq N _ ccc hg,ccc_aleph2In_eq N _ ccc hg]
  refine ⟨L,hL,?_,?_⟩
  · intro F hF
    have h₁ := aleph1In_mem (M := N.carrier)
    obtain ⟨hf,hff⟩ := (mem_funsIn hw (sub h₁)).mp hF
    obtain ⟨t,ht⟩ := name hg h₁ (isOrdinal_aleph2In.subset_of_mem aleph1In_mem_aleph2In) hf
    have htm := sub (trans hm ht.tag)
    have ho := trans (omega_mem (M := E)) (zfNat_mem_omega 1)
    obtain ⟨k,hk,hkf,he⟩ := exists_selector_of_definable hw omega_mem
      (P := fun x z ↦ ∃ p ∈ A, cutsAt t x z ∈ p) (by unfold cutsAt; zfdef)
      fun x hx ↦ by
        obtain ⟨l,h₁,p,hp,hc⟩ := get_cut hg hff ht hx
        exact ⟨l,h₁,p,(mem_genericSet hg.subset).mpr hp,hc⟩
    have hc (x) (hx : x ∈ W) : ∃ p ∈ G, cutsAt t x (apply k x) ∈ p := by
      obtain ⟨p,hp,e⟩ := he x hx
      exact ⟨p,(mem_genericSet hg.subset).mp hp,e⟩
    refine ⟨k,(mem_funsIn hw omega_mem).mpr ⟨hk,hkf⟩,fun x hx y hy _ ax ay ↦ ?_⟩
    have ed := (hl _ hx _ hy).1.resolve_left fun e ↦ ZFSet.notMem_empty _ (e ▸ ax)
    exact equality hg hff ht hx hy (apply_mem_codomain lf (ZFSet.pair_mem_prod.mpr ⟨hx,hy⟩))
      ax ay ed (hc _ hx) (hc _ hy)
  intro F hf hi n hn
  obtain ⟨t,ht⟩ := name hg aleph2In_mem (fun _ e ↦ e) hf
  obtain ⟨i,hi',j,hj,ne,p,hp,he⟩ := high ch hg (ZFSet.omega_succ hn) hi ht
  refine ⟨i,hi',j,hj,ne,?_⟩
  have h := (hl _ (apply_mem_codomain hi.1 hi') _ (apply_mem_codomain hi.1 hj)).2
    _ (ZFSet.omega_succ hn) _ hp he
  rw [h]
  exact ZFSet.mem_insert _ _

end Ground

/-- Finite conditions give the level matrix in a ccc extension of a model of CH. -/
public def consistent : ConsistentWithZFC Hypothesis := by
  apply Classical.choice
  obtain ⟨φ,hs,hφ⟩ := sentence
  obtain ⟨N,ch⟩ := exists_ctm_ch_constructible.{0}
  obtain ⟨G,hg,-⟩ := exists_generic N (Ground.poset N.carrier) (Ground.nil (M := N.carrier))
  exact ⟨φ,hs,hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _),N.extend _ hg,
    (hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _)).mpr (Ground.table ch hg)⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0380
