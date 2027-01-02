/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyReals
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyAction
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Book
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductSentence
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# A uniform definition of the colouring in the prefix extensions

The ground parameters list all countable tables and the supports allowed in each row.
Only entries meeting the generic filter can affect a read. The same parameters work
at every prefix, even when some conditions in a table are from later stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V}

namespace Formula

open FormulaMeta ProductModel

/-- The domain of a table reading the graph of a binary sequence. -/
def X : ZFSet.{u} := ZFSet.prod ZFSet.omega (zfNat 2)

theorem X_mem : X.{u} ∈ V := prod_mem omega_mem (zfNat_mem 2)

/-- All conditions permitted by a row of the memory, with or without the row itself. -/
def K (D : Memory V) (W : ZFSet.{u}) (b : Bool) :=
  ZFSet.pairSep (fun k p ↦
    (∀ i ∈ D.I, i ∈ codeIdx D (aleph1In V) p →
      ZFSet.pair k i ∈ D.R ∨ (b = true ∧ i = k)) ∧
    ∀ a ∈ D.L, a ∈ codeLab D (aleph1In V) p → ZFSet.pair k a ∈ D.A) D.I W

variable {W : ZFSet.{u}}

theorem K_mem (D : Memory V) (hW : W ∈ V) (b : Bool) : K D W b ∈ V := by
  have hI := D.memI
  have hL := D.memL
  have hR := D.memR
  have hA := D.memA
  have hd := aleph1In_mem (M := V)
  have ha := atoms_mem D
  refine pairSep_mem ?_ hI hW
  cases b <;> simp only [Bool.false_eq_true, false_and, or_false, true_and] <;>
    zfdef [def_codeIdx hd ha, def_codeLab hd ha]

/-- Existence of a table supported on a specified row. -/
def Read (T W X K g k x : ZFSet.{u}) : Prop :=
  ∃ R ∈ T, (∀ p ∈ W, ∀ n ∈ X, ZFSet.pair p n ∈ R → ZFSet.pair k p ∈ K) ∧
    ∀ n ∈ X, n ∈ x ↔ ∃ p ∈ g, ZFSet.pair p n ∈ R

/-- Each colour contributes its active labels to the value at a real. -/
def Spec (E I L A T W X J H g C : ZFSet.{u}) : Prop :=
  ∀ x ∈ E, apply C x ⊆ L ∧ ∀ a ∈ L, a ∈ apply C x ↔
    ∃ k ∈ I, ZFSet.pair k a ∈ A ∧ Read T W X J g k x ∧ ¬ Read T W X H g k x

/-- First three coordinates are the colouring, the generic filter and the stage. -/
def θ (N : Set ZFSet.{u}) [TransitiveModel N] (ρ : ℕ → ZFSet.{u}) : Prop :=
  Spec (cantorRealsIn N) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 1) (ρ 0)

private theorem uniform_read :
    TreePoset.Uniform.{u} fun _ _ ρ ↦ Read (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold Read
  uform_auto

theorem hθ : TreePoset.Uniform θ.{u} := by
  unfold θ Spec
  uform_auto [uniform_read, term_cantor]

/-- Ground parameters for the master carrier W of conditions. -/
def ξ (D : Memory V) (W : ZFSet.{u}) :=
  envCons D.I (envCons D.L (envCons D.A (envCons (cntSubsetsIn V (ZFSet.prod W X))
    (envCons W (envCons X (envCons (K D W true) (fun _ ↦ K D W false)))))))

theorem hξ (D : Memory V) (hW : W ∈ V) : ∀ i, ξ D W i ∈ V := by
  rintro (_|_|_|_|_|_|_|i)
  · exact D.memI
  · exact D.memL
  · exact D.memA
  · exact cntSubsetsIn_mem (prod_mem hW X_mem)
  · exact hW
  · exact X_mem
  · exact K_mem D hW true
  · exact K_mem D hW false


theorem exists_spec {N : Set ZFSet.{u}} [TransitiveModel N] {E I L A T Y Z J H g : ZFSet.{u}}
    (he : E ∈ N) (hi : I ∈ N) (hl : L ∈ N) (ha : A ∈ N) (ht : T ∈ N) (hy : Y ∈ N)
    (hz : Z ∈ N) (hj : J ∈ N) (hh : H ∈ N) (hg : g ∈ N) :
    ∃ C ∈ N, Spec E I L A T Y Z J H g C := by
  obtain ⟨C, hC, hf, hs⟩ := exists_selector_of_definable he (powersetIn_mem hl)
    (P := fun x s ↦ ∀ a ∈ L, a ∈ s ↔
      ∃ k ∈ I, ZFSet.pair k a ∈ A ∧ Read T Y Z J g k x ∧ ¬ Read T Y Z H g k x)
    (by unfold Read; zfdef) (by
      intro x hx
      have h := trans he hx
      refine ⟨ZFSet.sep (fun a ↦ ∃ k ∈ I, ZFSet.pair k a ∈ A ∧ Read T Y Z J g k x ∧
        ¬ Read T Y Z H g k x) L, (mem_powersetIn hl).2
          ⟨sep_mem_of_definable (by unfold Read; zfdef) hl, ZFSet.sep_subset⟩, fun a ha' ↦ ?_⟩
      rw [ZFSet.mem_sep, and_iff_right ha'])
  exact ⟨C, hC, fun x hx ↦ ⟨((mem_powersetIn hl).1 (apply_mem_codomain hf hx)).2, hs x hx⟩⟩

theorem hcol {M : CTM.{u}} (D : Memory M.carrier) (hW : W ∈ M.carrier)
    (β : ZFSet.{u}) (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hg : IsGeneric P G) :
    ∃ C ∈ (M.extend P hg).carrier, θ (M.extend P hg).carrier
      (envCons C (envCons (genericSet P G) (envCons β (ξ D W)))) := by
  have hs : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  exact exists_spec cantorRealsIn_mem (hs D.memI) (hs D.memL) (hs D.memA)
    (hs (cntSubsetsIn_mem (prod_mem hW X_mem))) (hs hW) (hs X_mem) (hs (K_mem D hW true))
    (hs (K_mem D hW false)) (genericSet_mem_genericExtension _ hg.toIsFilter)


variable {P : ForcingPoset V} {G : Set ZFSet.{u}} {x k J F : ZFSet.{u}}

/-- Restriction to actual conditions leaves every read unchanged. -/
theorem read_iff (hW : W ∈ V) (hp : P.P ⊆ W) (hg : G ⊆ P.P) (hx : x ⊆ X)
    (hf : ∀ p, p ∈ F ↔ p ∈ P.P ∧ ZFSet.pair k p ∈ J) :
    Read (cntSubsetsIn V (ZFSet.prod W X)) W X J (genericSet P G) k x ↔ x ∈ Rd P X G F := by
  have hX := X_mem (V := V)
  have hw := prod_mem hW hX
  constructor
  · rintro ⟨R, hr, hJ, he⟩
    obtain ⟨hR, -, hc⟩ := (mem_cntSubsetsIn hw).1 hr
    let S := R ∩ ZFSet.prod P.P X
    have hS : S ∈ V := inter_mem hR (prod_mem P.P_mem hX)
    refine ⟨S, ⟨hS, fun _ h ↦ (ZFSet.mem_inter.1 h).2,
      isCountableIn_of_subset hS hR (fun _ h ↦ (ZFSet.mem_inter.1 h).1) hc⟩, ?_, ?_⟩
    · intro z hz
      obtain ⟨hr', hz'⟩ := ZFSet.mem_inter.1 hz
      obtain ⟨p, hpp, n, hn, rfl⟩ := ZFSet.mem_prod.1 hz'
      exact ZFSet.pair_mem_prod.2 ⟨(hf p).2 ⟨hpp, hJ p (hp hpp) n hn hr'⟩, hn⟩
    · ext n
      rw [P.mem_readRelation hg]
      constructor
      · rintro ⟨hn, p, hpg, hs⟩
        exact (he n hn).2 ⟨p, (mem_genericSet hg).2 hpg, (ZFSet.mem_inter.1 hs).1⟩
      · intro h
        obtain ⟨p, hpg, hpn⟩ := (he n (hx h)).1 h
        have hpg' := (mem_genericSet hg).1 hpg
        exact ⟨hx h, p, hpg', ZFSet.mem_inter.2
          ⟨hpn, ZFSet.pair_mem_prod.2 ⟨hg hpg', hx h⟩⟩⟩
  · rintro ⟨R, hr, hs, rfl⟩
    refine ⟨R, (mem_cntSubsetsIn hw).2 ⟨hr.mem, ?_, hr.count⟩, ?_, ?_⟩
    · intro z hz
      obtain ⟨p, hpp, n, hn, rfl⟩ := ZFSet.mem_prod.1 (hr.sub hz)
      exact ZFSet.pair_mem_prod.2 ⟨hp hpp, hn⟩
    · exact fun p _ _ _ h ↦ ((hf p).1 (ZFSet.pair_mem_prod.1 (hs h)).1).2
    · intro n hn
      rw [P.mem_readRelation hg, and_iff_right hn]
      simp only [mem_genericSet hg]

end Formula

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
