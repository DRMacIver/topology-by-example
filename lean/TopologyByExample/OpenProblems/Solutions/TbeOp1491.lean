/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Metrizable.Uniformity
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.TbeOp1491.CountableDependence

/-!
# No uncountable power of the Sorgenfrey line is homeomorphic to a topological group

Problem TBE-OP-1491 (Arhangel'skii–Tkachenko, Open Problem 3.3.10) asks whether some power `S^τ`,
`τ > ω`, of the Sorgenfrey line `S` is homeomorphic to a topological group. It is not: Ridderbos
proved that no power of `S` is even rectifiable (Bull. Pol. Acad. Sci. Math. 55 (2007),
Corollary 2.4). We give the argument specialised to groups. A continuous map from a power of `S`
to `S` depends on countably many coordinates
(`TopologyByExample.OpenProblems.Solutions.TbeOp1491.exists_countable_dependsOn_of_continuous`),
so a group structure on `S^I` descends to a group structure on `S^A` for a nonempty countable set
`A` of coordinates. That group is first countable and Hausdorff, hence metrizable
(Birkhoff–Kakutani), but contains a copy of `S`, which is not metrizable.

## Main results

* `metrizableSpace_of_group_ops`: Birkhoff–Kakutani, for continuous group operations.
* `homeomorph_isTopologicalGroup_false`: no nonempty power of `S` is homeomorphic to a
  topological group.
* `disproved`: the negation of the catalogue statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologicalSpace
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1491

open TopologyByExample.SorgenfreyLine

/-- Birkhoff–Kakutani, in the form used here: a first-countable Hausdorff space carrying
continuous group operations is metrizable. -/
theorem metrizableSpace_of_group_ops {T : Type*} [TopologicalSpace T] [FirstCountableTopology T]
    [T2Space T] (mul : T → T → T) (inv : T → T) (one : T)
    (hmul : Continuous fun p : T × T => mul p.1 p.2) (hinv : Continuous inv)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)) (one_mul : ∀ a, mul one a = a)
    (inv_mul : ∀ a, mul (inv a) a = one) : MetrizableSpace T := by
  let : Mul T := ⟨mul⟩
  let : Inv T := ⟨inv⟩
  let : One T := ⟨one⟩
  let : Group T := Group.ofLeftAxioms assoc one_mul inv_mul
  have : IsTopologicalGroup T := { continuous_mul := hmul, continuous_inv := hinv }
  let := IsTopologicalGroup.rightUniformSpace T
  have : (uniformity T).IsCountablyGenerated := Filter.comap.isCountablyGenerated _ _
  exact UniformSpace.metrizableSpace

/-- No nonempty power of the Sorgenfrey line is homeomorphic to a topological group.

Transport the group operations to `I → ℝₗ`. Each output coordinate of multiplication and
inversion depends on countably many input coordinates, so some nonempty countable set `A` of
coordinates is closed under these supports, and the operations descend to `A → ℝₗ` through the
restriction map (with the section that is `0` off `A`). There they form a first-countable
Hausdorff topological group, which is metrizable; but `A → ℝₗ` contains a copy of `ℝₗ`. -/
theorem homeomorph_isTopologicalGroup_false {I G : Type*} [Nonempty I] [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] (e : (I → ℝₗ) ≃ₜ G) : False := by
  classical
  set m : (I → ℝₗ) → (I → ℝₗ) → (I → ℝₗ) := fun x y => e.symm (e x * e y)
  set n : (I → ℝₗ) → (I → ℝₗ) := fun x => e.symm (e x)⁻¹
  have hmc : Continuous fun p : (I → ℝₗ) × (I → ℝₗ) => m p.1 p.2 :=
    e.symm.continuous.comp
      ((e.continuous.comp continuous_fst).mul (e.continuous.comp continuous_snd))
  have hnc : Continuous n := e.symm.continuous.comp (e.continuous.inv)
  -- countable supports of the output coordinates of `m` and `n`
  have hD : ∀ i, ∃ D : Set I, D.Countable ∧ ∀ x x' y y' : I → ℝₗ, (∀ j ∈ D, x j = x' j) →
      (∀ j ∈ D, y j = y' j) → m x y i = m x' y' i := by
    intro i
    have hc : Continuous fun z : I ⊕ I → ℝₗ =>
        m (fun k => z (.inl k)) (fun k => z (.inr k)) i := by
      have h2 : Continuous fun z : I ⊕ I → ℝₗ => ((fun k => z (.inl k)), (fun k => z (.inr k))) :=
        by fun_prop
      exact (continuous_apply i).comp (hmc.comp h2)
    obtain ⟨D', hD', hdep⟩ := exists_countable_dependsOn_of_continuous hc
    refine ⟨Sum.inl ⁻¹' D' ∪ Sum.inr ⁻¹' D',
      (hD'.preimage Sum.inl_injective).union (hD'.preimage Sum.inr_injective), ?_⟩
    intro x x' y y' hx hy
    have := @hdep (Sum.elim x y) (Sum.elim x' y') (by
      rintro (k | k) hk
      · exact hx k (Or.inl hk)
      · exact hy k (Or.inr hk))
    simpa using this
  have hE : ∀ i, ∃ E : Set I, E.Countable ∧ ∀ x x' : I → ℝₗ, (∀ j ∈ E, x j = x' j) →
      n x i = n x' i := by
    intro i
    obtain ⟨E, hE, hdep⟩ := exists_countable_dependsOn_of_continuous ((continuous_apply i).comp hnc)
    exact ⟨E, hE, fun x x' h => hdep h⟩
  choose D hDc hDdep using hD
  choose E hEc hEdep using hE
  -- close a countable set of coordinates under the supports
  obtain ⟨i₀⟩ := ‹Nonempty I›
  let seq : ℕ → Set I := fun k => Nat.rec {i₀} (fun _ S => S ∪ ⋃ i ∈ S, (D i ∪ E i)) k
  have hseq : ∀ k, (seq k).Countable := by
    intro k
    induction k with
    | zero => exact countable_singleton _
    | succ k ih => exact ih.union (ih.biUnion fun i _ => (hDc i).union (hEc i))
  set A := ⋃ k, seq k
  have hA : A.Countable := countable_iUnion hseq
  have hAD : ∀ i ∈ A, D i ⊆ A := by
    intro i hi j hj
    obtain ⟨k, hk⟩ := mem_iUnion.1 hi
    exact mem_iUnion.2 ⟨k + 1, Or.inr (mem_biUnion hk (Or.inl hj))⟩
  have hAE : ∀ i ∈ A, E i ⊆ A := by
    intro i hi j hj
    obtain ⟨k, hk⟩ := mem_iUnion.1 hi
    exact mem_iUnion.2 ⟨k + 1, Or.inr (mem_biUnion hk (Or.inr hj))⟩
  have hi₀ : i₀ ∈ A := mem_iUnion.2 ⟨0, rfl⟩
  -- descent to `A → ℝₗ`
  have : Countable A := hA.to_subtype
  let p : (I → ℝₗ) → (A → ℝₗ) := fun x a => x a
  let s : (A → ℝₗ) → (I → ℝₗ) := fun y i => if h : i ∈ A then y ⟨i, h⟩ else 0
  have hp : Continuous p := continuous_pi fun a => continuous_apply _
  have hs : Continuous s := continuous_pi fun i => by
    by_cases h : i ∈ A
    · simp only [s, h, dite_true]; exact continuous_apply _
    · simp only [s, h, dite_false]; exact continuous_const
  have hps : ∀ y, p (s y) = y := fun y => funext fun a => by simp [p, s, a.prop]
  have hsp : ∀ x, ∀ j ∈ A, s (p x) j = x j := fun x j hj => by simp [p, s, hj]
  have hpm : ∀ x x' y y', p x = p x' → p y = p y' → p (m x y) = p (m x' y') := by
    intro x x' y y' hx hy
    funext a
    exact hDdep a x x' y y' (fun j hj => congrFun hx ⟨j, hAD a a.prop hj⟩)
      (fun j hj => congrFun hy ⟨j, hAD a a.prop hj⟩)
  have hpn : ∀ x x', p x = p x' → p (n x) = p (n x') := by
    intro x x' hx
    funext a
    exact hEdep a x x' (fun j hj => congrFun hx ⟨j, hAE a a.prop hj⟩)
  have hpsp : ∀ x, p (s (p x)) = p x := fun x => hps (p x)
  let mul : (A → ℝₗ) → (A → ℝₗ) → (A → ℝₗ) := fun y z => p (m (s y) (s z))
  let inv : (A → ℝₗ) → (A → ℝₗ) := fun y => p (n (s y))
  have hmulp : ∀ x y, p (m x y) = mul (p x) (p y) :=
    fun x y => hpm _ _ _ _ (hpsp x).symm (hpsp y).symm
  have hinvp : ∀ x, p (n x) = inv (p x) := fun x => hpn _ _ (hpsp x).symm
  have hmetr : MetrizableSpace (A → ℝₗ) := by
    refine metrizableSpace_of_group_ops mul inv (p (e.symm 1)) ?_ ?_ ?_ ?_ ?_
    · exact hp.comp (hmc.comp ((hs.comp continuous_fst).prodMk (hs.comp continuous_snd)))
    · exact hp.comp (hnc.comp hs)
    · intro a b c
      rw [← hps a, ← hps b, ← hps c]
      calc mul (mul (p (s a)) (p (s b))) (p (s c)) = p (m (m (s a) (s b)) (s c)) := by
            rw [hmulp, hmulp]
        _ = p (m (s a) (m (s b) (s c))) := by simp [m, mul_assoc]
        _ = _ := by rw [hmulp, hmulp]
    · intro a
      rw [← hps a]
      calc mul (p (e.symm 1)) (p (s a)) = p (m (e.symm 1) (s a)) := by rw [hmulp]
        _ = p (s a) := by simp [m]
    · intro a
      rw [← hps a]
      calc mul (inv (p (s a))) (p (s a)) = p (m (n (s a)) (s a)) := by rw [hmulp, hinvp]
        _ = p (e.symm 1) := by simp [m, n]
  -- the diagonal copy of `ℝₗ`
  have hemb : Topology.IsEmbedding (fun t : ℝₗ => fun _ : A => t) :=
    Function.LeftInverse.isEmbedding (f := fun y : A → ℝₗ => y ⟨i₀, hi₀⟩) (fun _ => rfl)
      (continuous_apply _) (continuous_pi fun _ => continuous_id)
  exact not_metrizableSpace hemb.metrizableSpace

/-- **TBE-OP-1491** fails: no power `S^I` of the Sorgenfrey line with `I` uncountable (indeed
with `I` nonempty) is homeomorphic to a topological group. -/
theorem disproved : ¬ ArhangelskiiTkachenkoGroups1.At3310UncountablePowerSorgenfreyHomeoGroup := by
  rintro ⟨I, G, _, _, hI, _, _, ⟨e⟩⟩
  have : Nonempty I := Cardinal.mk_ne_zero_iff.1 (Cardinal.aleph0_pos.trans hI).ne'
  exact homeomorph_isTopologicalGroup_false e

end TopologyByExample.OpenProblems.Solutions.TbeOp1491
