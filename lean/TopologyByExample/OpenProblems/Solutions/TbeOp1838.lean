/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Topology.UniformSpace.DiscreteUniformity

/-!
# A nonmetrizable submetrizable proximal space

Add one point to a discrete grid with uncountably many rows and countably many columns.
A basic neighbourhood there omits finitely many rows and columns. Observing just the
columns gives a coarser metrizable topology. In the proximal game, player A remembers
every row and column visited so far. Revisiting an observed coordinate eventually freezes
the play, while a play escaping all rows and columns converges to the added point.
The entourages are decreasing equivalence relations, so taking their fourth powers as
in Nyikos's game does not change them (Definition 1.3 of *Proximal and semi-proximal spaces*).

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1838

private inductive Point
  | inf
  | cell (r : ℝ) (c : ℕ)

private abbrev Key := ℝ ⊕ ℕ

private def keys : Point → Finset Key
  | .inf => ∅
  | .cell r c => {Sum.inl r, Sum.inr c}

private def obs (k : Key) (p : Point) : Point := if k ∈ keys p then p else .inf

private structure Label where
  val : Point

private instance : UniformSpace Label := ⊥
private instance : DiscreteUniformity Label := ⟨rfl⟩

private def code (p : Point) (k : Key) : Label := ⟨obs k p⟩
private instance : UniformSpace Point := UniformSpace.comap code inferInstance

private theorem inducing : IsUniformInducing code := ⟨rfl⟩

private theorem uc (k : Key) : UniformContinuous (fun p ↦ code p k) :=
  (Pi.uniformContinuous_proj (fun _ : Key ↦ Label) k).comp inducing.uniformContinuous

private def cols (p : Point) (c : ℕ) : Label := code p (.inr c)

private theorem cols_inj : Injective cols := by
  intro p q eq
  have he (c : ℕ) := congrArg Label.val (congrFun eq c)
  cases p with
  | inf =>
    cases q with
    | inf => rfl
    | cell r c => simpa [cols, code, obs, keys] using he c
  | cell r c =>
    have h := he c
    change obs (.inr c) (.cell r c) = obs (.inr c) q at h
    have hleft : obs (.inr c) (.cell r c) = .cell r c := by simp [obs, keys]
    rw [hleft] at h
    by_cases hk : Sum.inr c ∈ keys q
    · simpa [obs, hk] using h
    · simp [obs, hk] at h

private theorem code_inj : Injective code :=
  fun _ _ h ↦ cols_inj (funext fun c ↦ congrFun h (.inr c))

private theorem submetric : QagtPartQ2.IsSubmetrizable Point :=
  ⟨induced cols inferInstance, (continuous_pi fun c ↦ (uc (.inr c)).continuous).le_induced,
    @IsEmbedding.metrizableSpace _ _ (induced cols inferInstance) _ _ _
      cols_inj.isEmbedding_induced⟩

private theorem basic {U : Set Point} (hU : U ∈ 𝓝 Point.inf) :
    ∃ F : Set Key, F.Finite ∧ ∀ p : Point, (∀ k ∈ F, obs k p = .inf) → p ∈ U := by
  rw [inducing.isInducing.nhds_eq_comap, mem_comap] at hU
  obtain ⟨V,hV,hsub⟩ := hU
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨F,hF,S,hS,hinc⟩ := hV
  refine ⟨F,hF,fun p hp ↦ hsub (hinc ?_)⟩
  intro k hk
  have e : code p k = code .inf k := congrArg Label.mk ((hp k hk).trans (by simp [obs,keys]))
  rw [e]
  exact mem_of_mem_nhds (hS k)

private theorem nonmetric : ¬ MetrizableSpace Point := by
  intro _
  obtain ⟨U,hU⟩ := (𝓝 Point.inf).exists_antitone_basis
  choose F hF hsub using fun n ↦ basic (hU.mem n)
  have hc := (countable_iUnion fun n ↦ (hF n).countable).preimage
    (Sum.inl_injective (α := ℝ) (β := ℕ))
  obtain ⟨r,hr⟩ := nonempty_compl.mpr (fun h ↦ not_countable_univ (α := ℝ) (h ▸ hc))
  let V := {p : Point | code p (.inl r) = code .inf (.inl r)}
  have hn : V ∈ 𝓝 Point.inf := ((uc (.inl r)).continuous.isOpen_preimage _
    (isOpen_discrete {code .inf (.inl r)})).mem_nhds rfl
  obtain ⟨n,hn⟩ := hU.mem_iff.mp hn
  obtain ⟨c,hc⟩ := ((hF n).preimage (Sum.inr_injective (α := ℝ) (β := ℕ)).injOn).exists_notMem
  have hmem : Point.cell r c ∈ U n := hsub n _ (by
    intro k hk
    have hr' : Sum.inl r ∉ F n := fun h ↦ hr (mem_iUnion.mpr ⟨n,h⟩)
    have hc' : Sum.inr c ∉ F n := hc
    have ha : k ≠ .inl r := fun e ↦ hr' (e ▸ hk)
    have hb : k ≠ .inr c := fun e ↦ hc' (e ▸ hk)
    simp [obs,keys,ha,hb])
  have he := congrArg Label.val (hn hmem)
  simp [code,obs,keys] at he

private def kernel (k : Key) : Set (Point × Point) := {z | obs k z.1 = obs k z.2}

private theorem kernel_mem (k : Key) : kernel k ∈ uniformity Point := by
  filter_upwards [uc k (DiscreteUniformity.relId_mem_uniformity Label)] with z hz
  exact congrArg Label.val hz

private def play (n : ℕ) (h : Fin n → Point) : Set (Point × Point) :=
  ⋂ j, ⋂ k ∈ keys (h j), kernel k

/-- The strategy also meets the decreasing-entourage and fourth-power rules in the
printed game. Every move is an equivalence relation. -/
private theorem legal_entourages (x : ℕ → Point) :
    let R (n : ℕ) := play n (fun j ↦ x j.val)
    Antitone R ∧ ∀ n, Equivalence (fun a b ↦ (a,b) ∈ R n) := by
  constructor
  · intro n m h z hm
    apply mem_iInter.mpr
    intro j
    exact mem_iInter.mp hm (⟨j.val,j.isLt.trans_le h⟩ : Fin m)
  · intro n
    have spec (a b : Point) : (a,b) ∈ play n (fun j ↦ x j.val) ↔
        ∀ j : Fin n, ∀ k ∈ keys (x j.val), obs k a = obs k b := by
      simp [play,kernel]
    exact ⟨fun a ↦ (spec a a).mpr (fun _ _ _ ↦ rfl),
      fun hab ↦ (spec _ _).mpr (fun j k hk ↦ ((spec _ _).mp hab j k hk).symm),
      fun hab hbc ↦ (spec _ _).mpr (fun j k hk ↦
        ((spec _ _).mp hab j k hk).trans ((spec _ _).mp hbc j k hk))⟩

private theorem winning : QagtPartQ2.ProximalPlayerAWins Point := by
  refine ⟨play,fun n h ↦ Filter.iInter_mem.mpr (fun j ↦ (biInter_finset_mem _).mpr
    (fun k _ ↦ kernel_mem k)),fun x legal ↦ Or.inr ?_⟩
  have ev (k : Key) : ∃ p, ∀ᶠ n in atTop, obs k (x n) = p := by
    by_cases h : ∃ j, k ∈ keys (x j)
    · obtain ⟨j,hj⟩ := h
      refine ⟨obs k (x (j+1)), eventually_atTop.mpr ⟨j+1,?_⟩⟩
      intro n hn
      induction n, hn using Nat.le_induction with
      | base => rfl
      | succ n hn ih =>
        have h := mem_iInter.mp (legal n) (⟨j,by omega⟩ : Fin n)
        exact (mem_iInter₂.mp h k hj).symm.trans ih
    · exact ⟨.inf, Eventually.of_forall fun n ↦ by
        simp [obs, show k ∉ keys (x n) from fun hk ↦ h ⟨n,hk⟩]⟩
  choose p hp using ev
  by_cases h : ∃ k, p k ≠ .inf
  · obtain ⟨k,hk⟩ := h
    refine ⟨p k,tendsto_nhds_of_eventually_eq ?_⟩
    filter_upwards [hp k] with n hn
    unfold obs at hn
    split at hn
    · exact hn
    · exact (hk hn.symm).elim
  · refine ⟨.inf,inducing.isInducing.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr ?_)⟩
    intro k
    have hk : p k = .inf := by_contra fun hh ↦ h ⟨k,hh⟩
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [hp k] with n hn
    change code (x n) k = code .inf k
    exact congrArg Label.mk (hn.trans (hk.trans (by simp [obs,keys])))

/-- Nyikos's Problem 9 has a negative answer. -/
theorem disproved : ¬ QagtPartQ2.NyikosSubmetrizableProximalMetrizable := by
  intro h
  have emb : IsEmbedding code := ⟨inducing.isInducing,code_inj⟩
  exact nonmetric (h Point ⟨_,rfl,⟨emb.t2Space, winning⟩⟩ submetric)

end TopologyByExample.OpenProblems.Solutions.TbeOp1838
