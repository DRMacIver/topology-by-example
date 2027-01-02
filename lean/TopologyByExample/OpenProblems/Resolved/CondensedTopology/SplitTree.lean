/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Sapirovskii.Basic
public import TopologyByExample.Theorems.NyikosExtensions.Basic
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Diagonalizing transfinite sequences in compact spaces

If every infinite closed subset contains convergent sequences of certain increasing
regular lengths, a bound on products of these lengths gives an ordinary convergent
sequence. The bound only needs to apply to as many functions as the weight of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Filter Function Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.CondensedTopology.OpenSplit

open Sapirovskii

variable {Λ : ℕ → Type} [∀ n, LinearOrder (Λ n)] {κ : Cardinal.{0}}

/-- The product bound and the size and regularity conditions on its factors. -/
structure ProductBound (κ : Cardinal.{0}) (Λ : ℕ → Type) [∀ n, LinearOrder (Λ n)] : Prop where
  /-- Every factor is regular and uncountable. -/
  regular : ∀ n, IsRegularIndex (Λ n)
  /-- The factors grow in cardinality. -/
  grow : ∀ n, #(Λ n) < #(Λ (n + 1))
  /-- Each length is smaller than the given cardinal. -/
  small : ∀ n, #(Λ n) < κ
  /-- Simultaneous eventual strict domination of families of the prescribed size. -/
  bound : ∀ {J : Type}, #J ≤ κ → ∀ g : J → ∀ n, Λ n,
    ∃ f : ∀ n, Λ n, ∀ i, ∀ᶠ n in atTop, g i n < f n

variable {X : Type} [TopologicalSpace X]

/-- An injective sequence with convergence along the final segments of the index. -/
def HasLongSequence (I : Type) [LinearOrder I] (F : Set X) : Prop :=
  ∃ (u : I → X) (x : X), Injective u ∧ (∀ i, u i ∈ F) ∧ Tendsto u atTop (𝓝 x)

private theorem infinite_away (hn : ¬ HasNontrivialConvergentSequence X)
    {A : Set X} (ha : A.Infinite) (x : X) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ (A \ V).Infinite := by
  let u := ha.natEmbedding A
  let f : ℕ → X := fun n ↦ (u n).val
  have hf : Injective f := Subtype.val_injective.comp u.injective
  by_contra! h
  refine hn ⟨f, x, hf, tendsto_def.2 fun s hs ↦ ?_⟩
  obtain ⟨V, hV, ho, hx⟩ := mem_nhds_iff.1 hs
  have he : (A \ V)ᶜ ∈ (cofinite : Filter X) := (h V ho hx).compl_mem_cofinite
  rw [← Nat.cofinite_eq_atTop]
  exact mem_of_superset (hf.tendsto_cofinite he) fun n hn ↦
    hV (by_contra fun hnv ↦ hn ⟨(u n).property, hnv⟩)

variable [CompactSpace X] [T2Space X]

/-- The infinite closed subsets used as nodes. -/
private abbrev Node (X : Type) [TopologicalSpace X] :=
  {F : Set X // IsClosed F ∧ F.Infinite}

private theorem children {I : Type} [LinearOrder I] (hi : IsRegularIndex I)
    (hn : ¬ HasNontrivialConvergentSequence X) (F : Node X)
    (hl : HasLongSequence I F.val) :
    ∃ (x : X) (child : I → Node X), x ∈ F.val ∧
      (∀ i, (child i).val ⊆ F.val ∧ x ∉ (child i).val) ∧
      ∀ U ∈ 𝓝 x, ∀ᶠ i in atTop, (child i).val ⊆ U := by
  obtain ⟨u, x, hu, he, ht⟩ := hl
  have := hi.nonempty
  have ha (i : I) : (u '' Ici i).Infinite := by
    refine Infinite.image hu.injOn ?_
    intro h
    have hb := le_aleph0_iff_set_countable.2 h.countable
    obtain ⟨j, hj⟩ := hi.exists_gt _ (hb.trans_lt hi.aleph0_lt)
    exact (hj (max i j) (le_max_left i j)).not_ge (le_max_right i j)
  choose V ho hx hv using fun i ↦ infinite_away hn (ha i) x
  let C (i : I) : Node X := ⟨closure (u '' Ici i \ V i), isClosed_closure,
    (hv i).mono subset_closure⟩
  refine ⟨x, C, F.property.1.mem_of_tendsto ht (.of_forall he), fun i ↦ ⟨?_, ?_⟩, ?_⟩
  · apply closure_minimal _ F.property.1
    rintro _ ⟨⟨j, -, rfl⟩, -⟩
    exact he j
  · exact fun h ↦ closure_minimal (sdiff_subset_compl _ _) (ho i).isClosed_compl h (hx i)
  · intro U hU
    obtain ⟨W, hw, hc, hsub⟩ := exists_mem_nhds_isClosed_subset hU
    obtain ⟨i, hi⟩ := eventually_atTop.1 (ht.eventually hw)
    filter_upwards [eventually_ge_atTop i] with j hj
    refine (closure_minimal ?_ hc).trans hsub
    rintro _ ⟨⟨k, hk, rfl⟩, -⟩
    exact hi k (hj.trans hk)

omit [CompactSpace X] [T2Space X] in
private theorem level_bound (p : ProductBound κ Λ)
    (C : ∀ n, Node X → Λ n → Node X) (A : ℕ → Set (Node X))
    (hz : #(A 0) = 1) (hs : ∀ n, A (n + 1) = ⋃ F ∈ A n, range (C n F)) :
    ∀ n, #(A n) < #(Λ n) := by
  intro n
  induction n with
  | zero => exact hz.trans_lt (one_lt_aleph0.trans (p.regular 0).aleph0_lt)
  | succ n ih =>
    rw [hs n]
    apply lt_of_le_of_lt _ (p.grow n)
    refine (mk_biUnion_le (fun F ↦ range (C n F)) (A n)).trans ?_
    have hs : (⨆ F : A n, #(range (C n F.val))) ≤ #(Λ n) := ciSup_le' fun _ ↦ mk_range_le
    exact (mul_le_mul' ih.le hs).trans_eq (mul_eq_self (p.regular n).aleph0_lt.le)

/-- A single branch succeeds for all basic open sets. The restriction on the
number of functions to be bounded is therefore a weight bound. -/
theorem ProductBound.convergent [Infinite X] (p : ProductBound κ Λ) (hw : topWeight X ≤ κ)
    (hl : ∀ n, ∀ F : Set X, IsClosed F → F.Infinite → HasLongSequence (Λ n) F) :
    HasNontrivialConvergentSequence X := by
  classical
  by_contra hn
  obtain ⟨B, hb, high⟩ := Nyikos.exists_basis X
  choose x C hx hc ht using fun n (F : Node X) ↦ children (p.regular n) hn F
    (hl n F.val F.property.1 F.property.2)
  let root : Node X := ⟨univ, isClosed_univ, infinite_univ⟩
  let A : ℕ → Set (Node X) := Nat.rec {root} fun n D ↦ ⋃ F ∈ D, range (C n F)
  have ha := level_bound p C A (mk_singleton _) (fun _ ↦ rfl)
  have thresholds (U : B) (n : ℕ) : ∃ b : Λ n, ∀ F ∈ A n, x n F ∈ U.val →
      ∀ i ≥ b, (C n F i).val ⊆ U.val := by
    have := (p.regular n).nonempty
    have bound (F : A n) : ∃ b : Λ n, x n F.val ∈ U.val →
        ∀ i ≥ b, (C n F.val i).val ⊆ U.val := by
      by_cases h : x n F.val ∈ U.val
      · exact (eventually_atTop.1
          (ht n F.val _ ((hb.isOpen U.property).mem_nhds h))).imp fun _ h' _ ↦ h'
      exact ⟨Classical.arbitrary _, fun h' ↦ (h h').elim⟩
    choose g hg using bound
    obtain ⟨b, h⟩ := (p.regular n).exists_gt_range (ha n) g
    exact ⟨b, fun F hF hh i hi ↦ hg ⟨F, hF⟩ hh i ((h ⟨F, hF⟩).le.trans hi)⟩
  choose g hg using thresholds
  obtain ⟨f, hf⟩ := p.bound (high.trans_le hw) g
  let t : ℕ → Node X := Nat.rec root (fun n F ↦ C n F (f n))
  let z : ℕ → X := fun n ↦ x n (t n)
  have hlev (n : ℕ) : t n ∈ A n := by
    induction n with
    | zero => exact mem_singleton _
    | succ n ih => exact mem_iUnion₂.2 ⟨t n, ih, f n, rfl⟩
  have nested : Antitone fun n ↦ (t n).val :=
    antitone_nat_of_succ_le fun n ↦ (hc n (t n) (f n)).1
  have hne (i j : ℕ) (hij : i < j) : z i ≠ z j := by
    have h : z j ∈ (t (i + 1)).val := nested hij (hx j _)
    intro he
    rw [← he] at h
    exact (hc i (t i) (f i)).2 h
  have hi : Injective z := fun {i j} h ↦
    le_antisymm (le_of_not_gt fun h' ↦ hne j i h' h.symm)
      (le_of_not_gt fun h' ↦ hne i j h' h)
  obtain ⟨y, hy⟩ := exists_clusterPt_of_compactSpace (map z atTop)
  refine hn ⟨z, y, hi, tendsto_def.2 fun U hU ↦ ?_⟩
  obtain ⟨V, hv, hyv, hsub⟩ := hb.mem_nhds_iff.1 hU
  have hvisit := mapClusterPt_iff_frequently.1 hy V ((hb.isOpen hv).mem_nhds hyv)
  obtain ⟨n, hnV, hfg⟩ := (hvisit.and_eventually (hf ⟨V, hv⟩)).exists
  have htrap : (t (n + 1)).val ⊆ V :=
    hg ⟨V, hv⟩ n (t n) (hlev n) hnV (f n) hfg.le
  exact mem_atTop_sets.2 ⟨n + 1, fun j hj ↦ hsub (htrap (nested hj (hx j _)))⟩

end TopologyByExample.OpenProblems.CondensedTopology.OpenSplit
