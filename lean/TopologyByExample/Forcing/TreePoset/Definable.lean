/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Poset
public import TopologyByExample.Forcing.AxiomConsistency

/-!
# A uniform definition of the poset

One first-order formula without parameters defines the order of the tree poset in every
transitive model. So the poset can be evaluated over the successive models of an iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel

/-- A predicate defined by one formula in all transitive models. -/
@[expose]
def Uniform (P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∃ φ : ZFFormula, ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
    (∀ i, ρ i ∈ V) → (Realize V φ ρ ↔ P V ρ)

namespace Uniform

variable {P Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}

/-- A predicate equivalent to a uniform one on tuples of the model is uniform. -/
theorem of_iff (hP : Uniform P)
    (h : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) →
      (P V ρ ↔ Q V ρ)) : Uniform Q :=
  hP.imp fun _ hφ V _ ρ hρ ↦ (hφ V ρ hρ).trans (h V ρ hρ)

/-- Bounded predicates are uniform. -/
theorem bounded {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R) : Uniform fun _ _ ρ ↦ R ρ := by
  obtain ⟨φ, -, hφ⟩ := hR
  exact ⟨φ, fun V _ ρ hρ ↦ hφ V trans ρ hρ⟩

/-- Uniform predicates are closed under conjunction. -/
theorem and (hP : Uniform P) (hQ : Uniform Q) : Uniform fun V _ ρ ↦ P V ρ ∧ Q V ρ := by
  obtain ⟨φ, hφ⟩ := hP
  obtain ⟨ψ, hψ⟩ := hQ
  exact ⟨.and φ ψ, fun V _ ρ hρ ↦ and_congr (hφ V ρ hρ) (hψ V ρ hρ)⟩

/-- Uniform predicates are closed under negation. -/
theorem not (hP : Uniform P) : Uniform fun V _ ρ ↦ ¬ P V ρ := by
  obtain ⟨φ, hφ⟩ := hP
  exact ⟨.not φ, fun V _ ρ hρ ↦ not_congr (hφ V ρ hρ)⟩

/-- Uniform predicates are closed under disjunction. -/
theorem or (hP : Uniform P) (hQ : Uniform Q) : Uniform fun V _ ρ ↦ P V ρ ∨ Q V ρ :=
  (hP.not.and hQ.not).not.of_iff fun _ _ _ _ ↦ by rw [not_and_or, not_not, not_not]

/-- Uniform predicates are closed under equivalence. -/
theorem iff (hP : Uniform P) (hQ : Uniform Q) : Uniform fun V _ ρ ↦ (P V ρ ↔ Q V ρ) :=
  ((hP.and hQ).or (hP.not.and hQ.not)).of_iff fun _ _ _ _ ↦ iff_iff_and_or_not_and_not.symm

/-- Uniform predicates are closed under quantification over the model. -/
theorem ex (hP : Uniform P) : Uniform fun V _ ρ ↦ ∃ x ∈ V, P V (envCons x ρ) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨.ex φ, fun V _ ρ hρ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦ hφ V _ ?_⟩
  rintro (_ | i)
  exacts [hx, hρ i]

/-- Uniform predicates are closed under renaming of variables. -/
theorem reindex (hP : Uniform P) (σ : ℕ → ℕ) : Uniform fun V _ ρ ↦ P V (ρ ∘ σ) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨φ.reindex σ, fun V _ ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  exact hφ V _ fun i ↦ hρ (σ i)

/-- A set is uniformly definable if membership in it is. -/
theorem eq_value {F : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u}}
    (hm : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], F V ∈ V)
    (h : Uniform fun V _ ρ ↦ ρ 0 ∈ F V) : Uniform fun V _ ρ ↦ ρ 0 = F V := by
  refine ((bounded (PureDelta0.mem 0 1)).iff h).not.ex.not.of_iff fun V _ ρ hρ ↦ ?_
  push Not
  constructor
  · intro h
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x (trans (hρ 0) hx)).mp hx,
      fun hx ↦ (h x (trans (hm V) hx)).mpr hx⟩
  · intro h x _
    change x ∈ ρ 0 ↔ x ∈ F V
    rw [h]

/-- Substitution of a uniformly definable set for the first variable. -/
theorem subst {F : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u}}
    (hm : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], F V ∈ V)
    (hF : Uniform fun V _ ρ ↦ ρ 0 = F V) (hP : Uniform P) :
    Uniform fun V _ ρ ↦ P V (envCons (F V) ρ) :=
  (hF.and hP).ex.of_iff fun V _ _ _ ↦
    ⟨fun ⟨_, _, h, hp⟩ ↦ (show _ = F V from h) ▸ hp, fun h ↦ ⟨F V, hm V, rfl, h⟩⟩

end Uniform

/-- The first uncountable cardinal of the model is uniformly definable. -/
theorem uniform_aleph1 : Uniform.{u} fun V _ ρ ↦ ρ 0 = aleph1In V := by
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 = ZFSet.omega → ρ 1 = aleph1In V := by
    refine ⟨.not (.and (ZFFormula.isOmega 0) (.not (ZFFormula.isCardSuccF 0 1))),
      fun V _ ρ hρ ↦ ?_⟩
    rw [realize_not, realize_and, realize_not, realize_isOmega_iff trans (hρ 0), not_and_not_right]
    exact forall_congr' fun h ↦ realize_isCardSuccF_omega h (hρ 1)
  have hw : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ZFSet.omega := .bounded (PureDelta0.isOmega 0)
  refine (hw.and h).ex.of_iff fun V _ ρ _ ↦ ⟨fun ⟨_, _, h₁, h₂⟩ ↦ h₂ h₁, fun h ↦ ?_⟩
  exact ⟨ZFSet.omega, omega_mem, rfl, fun _ ↦ h⟩

/-- Being a binary Souslin tree is uniformly definable. -/
theorem uniform_tree : Uniform.{u} fun V _ ρ ↦ IsBinarySouslinTreeIn V (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦ (ρ 0 = ZFSet.omega ∧ ρ 1 = aleph1In V ∧ ρ 2 = zfNat 2) ∧
      IsBinarySouslinTreeIn V (ρ 3) := by
    refine ⟨.and (.and (ZFFormula.isOmega 0) (.and (.and (ZFFormula.isOmega 0)
      (ZFFormula.isCardSuccF 0 1)) (ZFFormula.isTwoF 2)))
      (ZFFormula.isBinarySouslinTreeF 0 1 2 3), fun V _ ρ hρ ↦ ?_⟩
    rw [realize_and, realize_and, realize_and, realize_and, realize_isOmega_iff trans (hρ 0),
      realize_isTwoF (hρ 2)]
    constructor
    · rintro ⟨⟨h0, ⟨-, h1⟩, h2⟩, h⟩
      have h1 := (realize_isCardSuccF_omega h0 (hρ 1)).mp h1
      exact ⟨⟨h0, h1, h2⟩, (realize_isBinarySouslinTreeF h0 h1 h2 (hρ 3)).mp h⟩
    · rintro ⟨⟨h0, h1, h2⟩, h⟩
      exact ⟨⟨h0, ⟨h0, (realize_isCardSuccF_omega h0 (hρ 1)).mpr h1⟩, h2⟩,
        (realize_isBinarySouslinTreeF h0 h1 h2 (hρ 3)).mpr h⟩
  refine h.ex.ex.ex.of_iff fun V _ ρ _ ↦ ⟨fun ⟨_, _, _, _, _, _, _, h⟩ ↦ h, fun h ↦ ?_⟩
  exact ⟨_, zfNat_mem 2, _, aleph1In_mem, _, omega_mem, ⟨rfl, rfl, rfl⟩, h⟩

/-- The set of nodes is uniformly definable. -/
theorem uniform_nodes : Uniform.{u} fun V _ ρ ↦ ρ 0 = nodes V := by
  refine .eq_value (fun _ ↦ nodes_mem) ((uniform_tree.and (.bounded (.bex 0
    (PureDelta0.isPair 1 0 2)))).ex.of_iff fun V _ ρ _ ↦ ?_)
  rw [mem_nodes]
  constructor
  · rintro ⟨T, hT, h, x, hx, he⟩
    exact ⟨T, mem_trees.mpr ⟨hT, h⟩, x, hx, he⟩
  · rintro ⟨T, hT, x, hx, he⟩
    exact ⟨T, (mem_trees.mp hT).1, (mem_trees.mp hT).2, x, hx, he⟩

private theorem pureDelta0_injection (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ a) (ρ b) (ρ f)) :=
  ((PureDelta0.isFunc a b f).and (PureDelta0.ball a (PureDelta0.ball (a + 1)
    (PureDelta0.ball (b + 2) ((PureDelta0.pair_mem 2 0 (f + 3)).imp
      ((PureDelta0.pair_mem 1 0 (f + 3)).imp (PureDelta0.eq 2 1))))))).of_iff fun _ ↦ Iff.rfl

/-- Countability is uniformly definable. -/
theorem uniform_countable : Uniform.{u} fun V _ ρ ↦ IsCountableIn V (ρ 0) :=
  (Uniform.subst (P := fun V _ ρ ↦ HasInjectionIn V (ρ 1) (ρ 0)) (fun _ ↦ omega_mem)
    (.bounded (PureDelta0.isOmega 0))
    ((Uniform.bounded (pureDelta0_injection 2 1 0)).ex.of_iff fun _ _ _ _ ↦ Iff.rfl)).of_iff
      fun _ _ _ _ ↦ Iff.rfl

/-- Finiteness is uniformly definable. -/
theorem uniform_finite : Uniform.{u} fun V _ ρ ↦ IsFiniteIn V (ρ 0) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ ρ 1, IsBijection n (ρ 3) (ρ 2)) :=
    .bex 1 (((pureDelta0_injection 0 4 3).and ((PureDelta0.isFunc 0 4 3).and
      (PureDelta0.ball 4 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 5))))).of_iff fun _ ↦ Iff.rfl)
  have hw : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ZFSet.omega := .bounded (PureDelta0.isOmega 0)
  refine ((hw.and (Uniform.bounded (h.reindex
    (fun | 0 => 3 | 1 => 0 | 2 => 1 | _ => 2)))).ex.ex).of_iff fun V _ ρ _ ↦ ?_
  constructor
  · rintro ⟨f, hf, w, _, (rfl : w = _), n, hn, h⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨k, f, hf, h⟩
  · rintro ⟨k, f, hf, h⟩
    exact ⟨f, hf, _, omega_mem, rfl, _, zfNat_mem_omega k, h⟩

/-- The set of finite sets of nodes is uniformly definable. -/
theorem uniform_fins : Uniform.{u} fun V _ ρ ↦ ρ 0 = fins V := by
  refine .eq_value (fun _ ↦ fins_mem) ((Uniform.subst (fun _ ↦ nodes_mem) uniform_nodes
    ((Uniform.bounded (PureDelta0.subset 1 0)).and
      (uniform_finite.reindex (fun _ ↦ 1)))).of_iff fun V _ ρ hρ ↦ ?_)
  rw [fins, mem_b3FinSubsetsIn nodes_mem]
  exact ⟨fun h ↦ ⟨hρ 0, h⟩, fun h ↦ h.2⟩

/-- The set of promises is uniformly definable. -/
theorem uniform_proms : Uniform.{u} fun V _ ρ ↦ ρ 0 = proms V := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ z ∈ ρ 2, ∃ β ∈ ρ 0, ∃ s ∈ ρ 1,
      z = ZFSet.pair β s) ∧ ∀ β ∈ ρ 0, ∀ s ∈ ρ 1, ZFSet.pair β s ∈ ρ 2 → (∀ c ∈ s, Lev c β) ∧
        ∀ γ ∈ ρ 0, β ⊆ γ → ∃ t ∈ ρ 1, ZFSet.pair γ t ∈ ρ 2 ∧ Above t s) :=
    (PureDelta0.ball 2 (.bex 1 (.bex 3 (PureDelta0.isPair 1 0 2)))).and
      (pureDelta0_isPromise 0 1 2)
  refine .eq_value (fun _ ↦ proms_mem) ((Uniform.subst (fun _ ↦ fins_mem) uniform_fins
    (Uniform.subst (fun _ ↦ aleph1In_mem) uniform_aleph1 (.bounded h))).of_iff fun V _ ρ hρ ↦ ?_)
  rw [mem_proms]
  refine ⟨fun ⟨h₁, h₂⟩ ↦ ⟨hρ 0, fun z hz ↦ ZFSet.mem_prod.mpr (h₁ z hz), h₂⟩,
    fun ⟨_, h₁, h₂⟩ ↦ ⟨fun z hz ↦ ZFSet.mem_prod.mp (h₁ hz), h₂⟩⟩

/-- The set of conditions is uniformly definable. -/
theorem uniform_conds : Uniform.{u} fun V _ ρ ↦ ρ 0 = conds V := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 6 = ZFSet.pair (ρ 1) (ρ 0) ∧
      ρ 1 ⊆ ρ 5 ∧ ρ 0 ⊆ ρ 4 ∧
      (∀ c ∈ ρ 1, ∀ d ∈ ρ 1, NodeLe c d → c = d) ∧ (∀ c ∈ ρ 1, ∃ Z ∈ ρ 0, Watches Z c) ∧
      ∃ α ∈ ρ 2, (∀ c ∈ ρ 1, LevLe c α) ∧ ∀ Z ∈ ρ 0, ∀ E ∈ ρ 3, ∃ s ∈ ρ 3,
        ZFSet.pair α s ∈ Z ∧ (∀ c ∈ s, c ∉ E) ∧ Free s (ρ 1)) :=
    (PureDelta0.isPair 1 0 6).and ((PureDelta0.subset 1 5).and ((PureDelta0.subset 0 4).and
      ((PureDelta0.ball 1 (PureDelta0.ball 2 ((pureDelta0_nodeLe 1 0).imp
        (PureDelta0.eq 1 0)))).and ((PureDelta0.ball 1 (PureDelta0.bex 1
          (pureDelta0_watches 0 1))).and (PureDelta0.bex 2 ((PureDelta0.ball 2
            (pureDelta0_levLe 0 1)).and (pureDelta0_spread 4 2 1 0)))))))
  refine .eq_value (fun _ ↦ conds_mem) ((Uniform.subst (fun _ ↦ nodes_mem) uniform_nodes
    (Uniform.subst (fun _ ↦ proms_mem) uniform_proms (Uniform.subst (fun _ ↦ fins_mem) uniform_fins
      (Uniform.subst (fun _ ↦ aleph1In_mem) uniform_aleph1 (((uniform_countable.reindex
        (fun _ ↦ 1)).and (uniform_countable.and (.bounded h))).ex.ex))))).of_iff fun V _ ρ _ ↦ ?_)
  constructor
  · rintro ⟨a, ha, F, hF, hac, hFc, he, han, hFp, h⟩
    rw [show ρ 0 = ZFSet.pair a F from he]
    exact pair_mem_conds.mpr ⟨⟨ha, han, hac⟩, ⟨hF, hFp, hFc⟩, h⟩
  · intro hp
    obtain ⟨a, F, he⟩ := exists_of_mem_conds hp
    obtain ⟨⟨ha, han, hac⟩, ⟨hF, hFp, hFc⟩, h⟩ := pair_mem_conds.mp (he ▸ hp)
    exact ⟨a, ha, F, hF, hac, hFc, he, han, hFp, h⟩

/-- **Uniform definability.** One formula without parameters defines the order of the poset in
every transitive model. -/
theorem uniform_le : Uniform.{u} fun V _ ρ ↦ (treePoset V).Le (ρ 0) (ρ 1) :=
  (Uniform.subst (fun _ ↦ conds_mem) uniform_conds (.bounded ((PureDelta0.mem 1 0).and
    ((PureDelta0.mem 2 0).and (pureDelta0_condLe 1 2))))).of_iff fun _ _ _ _ ↦ le_iff.symm

end TopologyByExample.Forcing.TreePoset
