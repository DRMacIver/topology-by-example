/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Params
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.TreeIteration.SouslinPreserve

/-!
# Souslin trees with a ccc product

Let `Q` be a poset. A target is a Souslin tree `T` whose product with `Q` is ccc. We give this
condition in a bounded form, in terms of antichains of pairs of a node and a condition, and show
that dense sets of such pairs in a countable elementary submodel are met inside the submodel by
all pairs.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit TreePoset

/-- The nodes in the pairs `z` and `w` are comparable, and the conditions in them are compatible
in the order `L` on `P`. -/
def Clash (P L z w : ZFSet.{u}) : Prop :=
  ∃ x p, z = ZFSet.pair x p ∧ ∃ y q, w = ZFSet.pair y q ∧ (x ⊆ y ∨ y ⊆ x) ∧
    ∃ r ∈ P, ZFSet.pair r p ∈ L ∧ ZFSet.pair r q ∈ L

variable (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)

/-- Every set of pairwise unrelated pairs of a node of `T` and a condition of `Q` is countable. -/
def IsThin (T : ZFSet.{u}) : Prop :=
  ∀ A ∈ powersetIn V (ZFSet.prod (binPairs V) Q.P),
    (∀ z ∈ A, ∃ x p, z = ZFSet.pair x p ∧ x ∈ T) →
      (∀ z ∈ A, ∀ w ∈ A, Clash Q.P Q.le z w → z = w) → IsCountableIn V A

/-- The Souslin trees whose product with `Q` is ccc. -/
def targets : ZFSet.{u} := ZFSet.sep (IsThin V Q) (trees V)

/-- The nodes of the targets. -/
def tnodes : ZFSet.{u} := ZFSet.sep (fun c ↦ ∃ T x, c = ZFSet.pair T x ∧ T ∈ targets V Q) (nodes V)

/-- The finite sets of nodes of targets. -/
abbrev tfins : ZFSet.{u} := b3FinSubsetsIn V (tnodes V Q)

variable {V Q}
variable {T S x y c d e s t a p q r β γ δ D X θ K : ZFSet.{u}}

/-- The relation `Clash`, on pairs. -/
theorem clash_pair {P L : ZFSet.{u}} : Clash P L (ZFSet.pair x p) (ZFSet.pair y q) ↔
    (x ⊆ y ∨ y ⊆ x) ∧ ∃ r ∈ P, ZFSet.pair r p ∈ L ∧ ZFSet.pair r q ∈ L := by
  constructor
  · rintro ⟨_, _, h, _, _, h', h₁⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact h₁
  · exact fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩

/-- The relation `Clash` is bounded. -/
theorem pureDelta0_clash (P L i j : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Clash (ρ P) (ρ L) (ρ i) (ρ j)) :=
  (PureDelta0.bex_pair i (PureDelta0.bex_pair (j + 2) (((PureDelta0.subset 3 1).or
    (PureDelta0.subset 1 3)).and (PureDelta0.bex (P + 4) ((PureDelta0.pair_mem 0 3 (L + 5)).and
      (PureDelta0.pair_mem 0 1 (L + 5))))))).of_iff fun _ ↦ Iff.rfl

/-- The set of pairs of a binary sequence and a condition is in the model. -/
theorem pairs_mem : ZFSet.prod (binPairs V) Q.P ∈ V := prod_mem binPairs_mem Q.P_mem

/-- Being thin is definable. -/
theorem definable1_isThin : Definable1 V (IsThin V Q) := by
  have h₁ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z ∈ ρ 0, ∃ x p, z = ZFSet.pair x p ∧ x ∈ ρ 1) :=
    .ball 0 (.bex_pair 0 (PureDelta0.mem 1 4))
  have h₂ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ z ∈ ρ 0, ∀ w ∈ ρ 0,
      Clash (ρ 1) (ρ 2) z w → z = w) :=
    .ball 0 (.ball 1 ((pureDelta0_clash 3 4 1 0).imp (PureDelta0.eq 1 0)))
  have h₁' : Definable2 V (fun A T ↦ ∀ z ∈ A, ∃ x p, z = ZFSet.pair x p ∧ x ∈ T) :=
    h₁.toDefinablePred.of_iff fun _ _ ↦ Iff.rfl
  have h₂' : Definable1 V (fun A ↦ ∀ z ∈ A, ∀ w ∈ A, Clash Q.P Q.le z w → z = w) :=
    (h₂.toDefinable1 (M := V) [Q.P, Q.le]
      (by simp [Q.P_mem, Q.le_mem])).of_iff fun _ _ ↦ Iff.rfl
  exact (DefinablePred.ball_const trans (powersetIn_mem pairs_mem)
    ((h₁'.reindex (fun | 0 => 0 | _ => 1)).imp ((h₂'.reindex (fun _ ↦ 0)).imp
      (definable1_isCountableIn.reindex (fun _ ↦ 0))))).of_iff fun _ _ ↦ Iff.rfl

/-- The set of targets is in the model. -/
theorem targets_mem : targets V Q ∈ V := sep_mem_of_definable definable1_isThin trees_mem

/-- Targets are Souslin trees. -/
theorem target_tree (h : T ∈ targets V Q) : T ∈ trees V := (ZFSet.mem_sep.mp h).1

/-- The set of nodes of targets is in the model. -/
theorem tnodes_mem : tnodes V Q ∈ V :=
  sep_mem_of_definable (((PureDelta0.bex_pair 0 (PureDelta0.mem 1 3)).toDefinable1 (M := V)
    [targets V Q] (by simp [targets_mem])).of_iff fun _ _ ↦ Iff.rfl) nodes_mem

/-- The nodes of targets, as pairs. -/
theorem pair_mem_tnodes : ZFSet.pair T x ∈ tnodes V Q ↔ T ∈ targets V Q ∧ x ∈ T := by
  rw [tnodes, ZFSet.mem_sep, pair_mem_nodes]
  constructor
  · rintro ⟨⟨-, hx⟩, _, _, h, hT⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨hT, hx⟩
  · exact fun ⟨hT, hx⟩ ↦ ⟨⟨target_tree hT, hx⟩, _, _, rfl, hT⟩

/-- Nodes of targets are nodes. -/
theorem tnodes_subset : tnodes V Q ⊆ nodes V := ZFSet.sep_subset

/-- The set of finite sets of nodes of targets is in the model. -/
theorem tfins_mem : tfins V Q ∈ V := b3FinSubsetsIn_mem tnodes_mem

/-- The elements of `tfins V Q` are the finite sets of nodes of targets. -/
theorem mem_tfins : s ∈ tfins V Q ↔ s ⊆ tnodes V Q ∧ Set.Finite {x | x ∈ s} :=
  mem_finSubsetsIn_iff tnodes_mem

/-- Finite sets of nodes of targets are finite sets of nodes. -/
theorem tfins_subset : tfins V Q ⊆ fins V := fun _ h ↦
  mem_fins.mpr ⟨fun _ hc ↦ tnodes_subset ((mem_tfins.mp h).1 hc), (mem_tfins.mp h).2⟩

/-- The empty set is a finite set of nodes. -/
theorem empty_mem_tfins : ∅ ∈ tfins V Q := empty_mem_finSubsetsIn tnodes_mem

/-- The nodes below a set of branches of targets are nodes of targets. -/
theorem cut_subset (hX : ∀ T x, ZFSet.pair T x ∈ X → T ∈ targets V Q) :
    cut V X γ ⊆ tnodes V Q := fun c hc ↦ by
  obtain ⟨hn, -, _, hd, T, x, rfl, _, y, rfl, rfl, -⟩ := mem_cut.mp hc
  exact pair_mem_tnodes.mpr ⟨hX _ _ hd, (pair_mem_nodes.mp hn).2⟩

/-- The cut of a finite set of branches of targets is a finite set of nodes of targets. -/
theorem cut_mem_tfins (hX : ∀ T x, ZFSet.pair T x ∈ X → T ∈ targets V Q) (hF : Funs X)
    (hf : Set.Finite {x | x ∈ X}) : cut V X γ ∈ tfins V Q :=
  mem_tfins.mpr ⟨cut_subset hX, finite_cut hF hf⟩

/-- The trees of nodes of targets are targets. -/
theorem target_of_mem (hX : X ⊆ tnodes V Q) (T x : ZFSet.{u}) (h : ZFSet.pair T x ∈ X) :
    T ∈ targets V Q := (pair_mem_tnodes.mp (hX h)).1

/-! ### Products and submodels -/

section Product

variable (hTV : T ∈ V) (hT : IsBinarySouslinTreeIn V T)

/-- Compatibility in the product of a tree and a poset. -/
theorem compat_iff (hx : x ∈ T) (hp : p ∈ Q.P) (hy : y ∈ T) (hq : q ∈ Q.P) :
    (b3ProdPoset (b3SouslinTreePoset T hTV hT) Q).Compat (ZFSet.pair x p) (ZFSet.pair y q) ↔
      Clash Q.P Q.le (ZFSet.pair x p) (ZFSet.pair y q) := by
  rw [b3ProdPoset_compat_iff hx hp hy hq, clash_pair]
  refine and_congr ⟨b3_souslin_compat_comparable hTV hT, ?_⟩ Iff.rfl
  rintro (h | h)
  · exact ⟨y, hy, (b3SouslinTreePoset_le_iff hTV hT).mpr ⟨hy, hx, h⟩, .refl hy⟩
  · exact ⟨x, hx, .refl hx, (b3SouslinTreePoset_le_iff hTV hT).mpr ⟨hx, hy, h⟩⟩

/-- A Souslin tree is a target if and only if its product with the poset is ccc. -/
theorem mem_targets_iff : T ∈ targets V Q ↔
    HasCCC V (b3ProdPoset (b3SouslinTreePoset T hTV hT) Q) := by
  have hTt : T ∈ trees V := mem_trees.mpr ⟨hTV, hT⟩
  rw [targets, ZFSet.mem_sep, and_iff_right hTt]
  constructor
  · intro h A hA hanti
    have hs {z} (hz : z ∈ A) : ∃ x ∈ T, ∃ p ∈ Q.P, z = ZFSet.pair x p :=
      ZFSet.mem_prod.mp (hanti.1 hz)
    refine h A ((mem_powersetIn pairs_mem).mpr ⟨hA, fun z hz ↦ ?_⟩) (fun z hz ↦ ?_)
      fun z hz w hw hc ↦ ?_
    · obtain ⟨x, hx, p, hp, rfl⟩ := hs hz
      exact ZFSet.pair_mem_prod.mpr ⟨(pair_mem_sep.mp (pair_mem_nodes.mpr ⟨hTt, hx⟩)).2.1, hp⟩
    · obtain ⟨x, hx, p, hp, rfl⟩ := hs hz
      exact ⟨x, p, rfl, hx⟩
    · by_contra hne
      obtain ⟨x, hx, p, hp, rfl⟩ := hs hz
      obtain ⟨y, hy, q, hq, rfl⟩ := hs hw
      exact hanti.2 _ hz _ hw hne ((compat_iff hTV hT hx hp hy hq).mpr hc)
  · intro h A hA hAT hc
    obtain ⟨hAV, hAs⟩ := (mem_powersetIn pairs_mem).mp hA
    have hs {z} (hz : z ∈ A) : ∃ x ∈ T, ∃ p ∈ Q.P, z = ZFSet.pair x p := by
      obtain ⟨x, p, rfl, hx⟩ := hAT z hz
      exact ⟨x, hx, p, (ZFSet.pair_mem_prod.mp (hAs hz)).2, rfl⟩
    refine h A hAV ⟨fun z hz ↦ ZFSet.mem_prod.mpr (hs hz), fun z hz w hw hne hcom ↦ hne ?_⟩
    refine hc z hz w hw ?_
    obtain ⟨x, hx, p, hp, rfl⟩ := hs hz
    obtain ⟨y, hy, q, hq, rfl⟩ := hs hw
    exact (compat_iff hTV hT hx hp hy hq).mp hcom

end Product

/-- **Meeting dense sets of pairs.** Every pair of a node of a target and a condition is related
to a pair in the submodel from a given dense set in the submodel. -/
theorem exists_meet (hK : Model V θ K) (hT : T ∈ targets V Q) (hTK : T ∈ K) (hPK : Q.P ∈ K)
    (hLK : Q.le ∈ K) (hDK : D ∈ K) (hDs : D ⊆ ZFSet.prod T Q.P)
    (hd : ∀ x ∈ T, ∀ p ∈ Q.P, ∃ y q, ZFSet.pair y q ∈ D ∧ x ⊆ y ∧ Q.Le q p)
    (hx : x ∈ T) (hp : p ∈ Q.P) : ∃ y q, ZFSet.pair y q ∈ D ∧ y ∈ K ∧ q ∈ K ∧ (x ⊆ y ∨ y ⊆ x) ∧
      ∃ r, Q.Le r p ∧ Q.Le r q := by
  obtain ⟨hTV, hTS⟩ := mem_trees.mp (target_tree hT)
  let R := b3ProdPoset (b3SouslinTreePoset T hTV hTS) Q
  have hRP : R.P = ZFSet.prod T Q.P := rfl
  have hprod := model_prod_mem hK hTK hPK
  have hle : R.le ∈ K := by
    have h := hK.sep (model_prod_mem hK hprod hprod) (P := fun z ↦ z ∈ R.le)
      (R := fun ρ ↦ ∃ a b, ρ 0 = ZFSet.pair a b ∧ ∃ x p, a = ZFSet.pair x p ∧ ∃ y q,
        b = ZFSet.pair y q ∧ y ⊆ x ∧ ZFSet.pair p q ∈ ρ 1)
      (.bex_pair 0 (.bex_pair 1 (.bex_pair 2 ((PureDelta0.subset 1 3).and
        (PureDelta0.pair_mem 2 0 7))))) [Q.le] (by simpa using hLK) fun z hz ↦ ?_
    · have he : ZFSet.sep (fun z ↦ z ∈ R.le) (ZFSet.prod (ZFSet.prod T Q.P) (ZFSet.prod T Q.P)) =
          R.le := ZFSet.ext fun z ↦ by
        rw [ZFSet.mem_sep]
        exact ⟨fun h ↦ h.2, fun h ↦ ⟨R.le_subset h, h⟩⟩
      rwa [he] at h
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨x, hx, p, hp, rfl⟩ := ZFSet.mem_prod.mp ha
    obtain ⟨y, hy, q, hq, rfl⟩ := ZFSet.mem_prod.mp hb
    have key : R.Le (ZFSet.pair x p) (ZFSet.pair y q) ↔ y ⊆ x ∧ Q.Le p q := by
      refine b3ProdPoset_le_iff.trans ?_
      rw [b3SouslinTreePoset_le_iff]
      exact ⟨fun h ↦ ⟨h.2.2.2.2.1.2.2, h.2.2.2.2.2⟩, fun h ↦ ⟨hx, hp, hy, hq, ⟨hx, hy, h.1⟩, h.2⟩⟩
    refine Iff.trans ⟨?_, fun h ↦ ?_⟩ key.symm
    · rintro ⟨_, _, h, _, _, h', _, _, h'', h₁, h₂⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h''
      exact ⟨h₁, h₂⟩
    · exact ⟨_, _, rfl, _, _, rfl, _, _, rfl, h.1, h.2⟩
  have hdense : R.IsDense D := fun z hz ↦ by
    obtain ⟨x, hx, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hRP ▸ hz)
    obtain ⟨y, q, hD, hxy, hqp⟩ := hd x hx p hp
    obtain ⟨hy, hq⟩ := ZFSet.pair_mem_prod.mp (hDs hD)
    exact ⟨_, hD, b3ProdPoset_le_iff.mpr ⟨hy, hq, hx, hp,
      (b3SouslinTreePoset_le_iff hTV hTS).mpr ⟨hy, hx, hxy⟩, hqp⟩⟩
  obtain ⟨A, hAK, hAm, hAD⟩ := elemSubmodel_exists_maxAntichain_in hK.mem hK.regular hK.elem.2.2 R
    hprod hle hDK hDs hdense
  have hAc := (mem_targets_iff hTV hTS).mp hT A (hK.trans hAK) hAm.1
  obtain ⟨z, hzA, hz⟩ := hAm.2 _ (show ZFSet.pair x p ∈ R.P from
    ZFSet.pair_mem_prod.mpr ⟨hx, hp⟩)
  obtain ⟨y, hy, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hDs (hAD hzA))
  obtain ⟨h, r, -, h₁, h₂⟩ := clash_pair.mp ((compat_iff hTV hTS hx hp hy hq).mp hz)
  obtain ⟨hyK, hqK⟩ := hK.unpair (hK.countable_subset hAK hAc hzA)
  exact ⟨y, q, hAD hzA, hyK, hqK, h, r, h₁, h₂⟩

/-- A ccc poset meets the dense sets of a submodel inside the submodel. -/
theorem exists_meet_poset (hQ : HasCCC V Q) (hK : Model V θ K) (hPK : Q.P ∈ K) (hLK : Q.le ∈ K)
    (hDK : D ∈ K) (hDs : D ⊆ Q.P) (hd : Q.IsDense D) (hp : p ∈ Q.P) :
    ∃ q ∈ D, q ∈ K ∧ ∃ r, Q.Le r p ∧ Q.Le r q := by
  obtain ⟨A, hAK, hAm, hAD⟩ := elemSubmodel_exists_maxAntichain_in hK.mem hK.regular hK.elem.2.2 Q
    hPK hLK hDK hDs hd
  obtain ⟨q, hq, r, -, h₁, h₂⟩ := hAm.2 p hp
  exact ⟨q, hAD hq, hK.countable_subset hAK (hQ A (hK.trans hAK) hAm.1) hq, r, h₁, h₂⟩

end TopologyByExample.Forcing.EightModels.Mixed
