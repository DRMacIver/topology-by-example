/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Stage
public import TopologyByExample.Wip.EightModels.Mixed.Poset
public import TopologyByExample.Wip.EightModels.Mixed.System.Definable

/-!
# Names for the conditions of the poset of targets

Let `S` be a set of functions in `M` which contains the empty function, ordered by reverse
inclusion. For a poset `P` in `M` we define a set of `P`-names which contains names for all
conditions of the poset of targets of `S` in `M[G]`, uniformly in `P` and `S`.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit TreePoset

/-! ### Sets ordered by reverse inclusion -/

/-- Reverse inclusion on `S`, as a set. -/
def inclLe (S : ZFSet.{u}) : ZFSet.{u} := ZFSet.pairSep (fun q p ↦ p ⊆ q) S S

/-- Reverse inclusion is in the model. -/
theorem inclLe_mem {V : Set ZFSet.{u}} [TransitiveModel V] {S : ZFSet.{u}} (hS : S ∈ V) :
    inclLe S ∈ V := pairSep_mem (by zfdef) hS hS

/-- The set `S` ordered by reverse inclusion. -/
def inclPoset {V : Set ZFSet.{u}} [TransitiveModel V] {S : ZFSet.{u}} (hS : S ∈ V)
    (h0 : ∅ ∈ S) : ForcingPoset V where
  P := S
  le := inclLe S
  one := ∅
  P_mem := hS
  le_mem := inclLe_mem hS
  one_mem := empty_mem V
  one_mem_P := h0
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun _ hp ↦ pair_mem_sep.mpr ⟨hp, hp, fun _ h ↦ h⟩
  le_trans := fun _ _ _ h h' ↦ by
    obtain ⟨hp, -, h₁⟩ := pair_mem_sep.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_sep.mp h'
    exact pair_mem_sep.mpr ⟨hp, hr, h₂.trans h₁⟩
  le_one := fun _ hp ↦ pair_mem_sep.mpr ⟨hp, h0, ZFSet.empty_subset _⟩

/-- The order of `inclPoset`. -/
theorem inclPoset_le {V : Set ZFSet.{u}} [TransitiveModel V] {S p q : ZFSet.{u}} (hS : S ∈ V)
    (h0 : ∅ ∈ S) : (inclPoset hS h0).Le p q ↔ p ∈ S ∧ q ∈ S ∧ q ⊆ p := pair_mem_sep

/-- The functions in `T` which are undefined at all elements of `ξ`. -/
def tailSet (T ξ : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun t ↦ ∀ η ∈ ξ, η ∉ dom t) T

section Tail

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T ξ t : ZFSet.{u}}

/-- The defining property of `tailSet`. -/
theorem mem_tailSet : t ∈ tailSet T ξ ↔ t ∈ T ∧ ∀ η ∈ ξ, η ∉ dom t := ZFSet.mem_sep

/-- The set `tailSet` is in the model. -/
theorem tailSet_mem (hT : T ∈ V) (hξ : ξ ∈ V) : tailSet T ξ ∈ V :=
  sep_mem_of_definable (by zfdef) hT

/-- The empty function is in the tail. -/
theorem empty_mem_tailSet (h0 : ∅ ∈ T) : ∅ ∈ tailSet T ξ :=
  mem_tailSet.mpr ⟨h0, fun _ _ h ↦ by
    obtain ⟨b, h⟩ := mem_dom.mp h
    exact ZFSet.notMem_empty _ h⟩

/-- The tail is a definable operation. -/
theorem defTerm_tailSet {s t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hs : DefTerm V s)
    (ht : DefTerm V t) : DefTerm V fun ρ ↦ tailSet (s ρ) (t ρ) :=
  defTerm_of_mem (fun ρ hρ ↦ tailSet_mem (hs.mem ρ hρ) (ht.mem ρ hρ))
    ((DefinablePred.and (.mem' (.var 0) hs.shift) (.ball' ht.shift
      (.not (.mem' (.var 0) (.dom (.var 1)))))).of_iff fun _ _ ↦ mem_tailSet.symm)

/-- Reverse inclusion is a definable operation. -/
theorem defTerm_inclLe {s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hs : DefTerm V s) :
    DefTerm V fun ρ ↦ inclLe (s ρ) := by
  refine defTerm_of_mem (fun ρ hρ ↦ inclLe_mem (hs.mem ρ hρ)) ?_
  have h : DefinablePred V fun ρ ↦ ∃ a ∈ s fun n ↦ ρ (n + 1), ∃ b ∈ s fun n ↦ ρ (n + 1),
      ρ 0 = ZFSet.pair a b ∧ b ⊆ a :=
    .bex' hs.shift (.bex' hs.shift.shift (.and (.eq' (.var 2) (.pair (.var 1) (.var 0)))
      (.subset' (.var 0) (.var 1))))
  exact h.of_iff fun _ _ ↦ ZFSet.mem_pairSep.symm

/-- The canonical name is a definable operation. -/
theorem defTerm_check {s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hs : DefTerm V s) :
    DefTerm V fun ρ ↦ check ∅ (s ρ) :=
  .app1 (((definable2_check (empty_mem V)).reindex (fun | 0 => 1 | _ => 0)).of_iff
    fun _ _ ↦ Iff.rfl) (fun _ h ↦ check_mem (empty_mem V) h) hs

end Tail

/-! ### Sets of names -/

section Pool

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- Names for the elements of conditional promises. -/
def tripleN (P S : ZFSet.{u}) : ZFSet.{u} :=
  pairN (checkN S) (pairN (checkN (aleph1In M)) (powN M P (nodeN M P)))

/-- Names for all conditions. -/
def tpool (P S : ZFSet.{u}) : ZFSet.{u} :=
  pairN (powN M P (nodeN M P)) (powN M P (powN M P (tripleN M P S)))

variable {M} {P S τ : ZFSet.{u}}

/-- The set of names for elements of promises is in the model. -/
theorem tripleN_mem (hP : P ∈ M) (hS : S ∈ M) : tripleN M P S ∈ M :=
  pairN_mem (checkN_mem hS) (pairN_mem (checkN_mem aleph1In_mem) (powN_mem hP (nodeN_mem hP)))

/-- The set of names for conditions is in the model. -/
theorem tpool_mem (hP : P ∈ M) (hS : S ∈ M) : tpool M P S ∈ M :=
  pairN_mem (powN_mem hP (nodeN_mem hP)) (powN_mem hP (powN_mem hP (tripleN_mem hP hS)))

/-- The elements of `tripleN M P S` are names. -/
theorem isName_tripleN (hP : P ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ tripleN M P S) : IsName P τ :=
  isName_pairN h0 (fun _ ↦ isName_checkN h0) (fun _ ↦ isName_pairN h0 (fun _ ↦ isName_checkN h0)
    fun _ ↦ isName_powN hP (nodeN_mem hP) fun _ ↦ isName_nodeN hP h0) hτ

/-- The elements of the pool are names. -/
theorem isName_tpool (hP : P ∈ M) (hS : S ∈ M) (h0 : ∅ ∈ P) (hτ : τ ∈ tpool M P S) :
    IsName P τ :=
  isName_pairN h0 (fun _ ↦ isName_powN hP (nodeN_mem hP) fun _ ↦ isName_nodeN hP h0)
    (fun _ ↦ isName_powN hP (powN_mem hP (tripleN_mem hP hS)) fun _ ↦
      isName_powN hP (tripleN_mem hP hS) fun _ ↦ isName_tripleN hP h0) hτ

variable {s t : (ℕ → ZFSet.{u}) → ZFSet.{u}}

private theorem defTerm_powN (hs : DefTerm M s) (ht : DefTerm M t) :
    DefTerm M fun ρ ↦ powN M (s ρ) (t ρ) := by
  refine defTerm_of_mem (fun ρ hρ ↦ powN_mem (hs.mem ρ hρ) (ht.mem ρ hρ)) ?_
  have h : DefinablePred M fun ρ ↦ ∀ z ∈ ρ 0, ∃ c ∈ t fun n ↦ ρ (n + 1),
      ∃ p ∈ s fun n ↦ ρ (n + 1), z = ZFSet.pair c p :=
    .ball' (.var 0) (.bex' ht.shift.shift (.bex' hs.shift.shift.shift
      (.eq' (.var 2) (.pair (.var 1) (.var 0)))))
  refine h.of_iff fun ρ hρ ↦ ?_
  have hρ' : ∀ i, ρ (i + 1) ∈ M := fun i ↦ hρ (i + 1)
  rw [mem_powN (hs.mem _ hρ') (ht.mem _ hρ')]
  exact ⟨fun h ↦ ⟨hρ 0, fun z hz ↦ ZFSet.mem_prod.mpr (h z hz)⟩,
    fun h z hz ↦ ZFSet.mem_prod.mp (h.2 hz)⟩

/-- The set of names for pairs is a definable operation. -/
theorem defTerm_pairN (hs : DefTerm M s) (ht : DefTerm M t) :
    DefTerm M fun ρ ↦ pairN (s ρ) (t ρ) := by
  refine defTerm_of_mem (fun ρ hρ ↦ pairN_mem (hs.mem ρ hρ) (ht.mem ρ hρ)) ?_
  have h : DefinablePred M fun ρ ↦ ∃ a ∈ s fun n ↦ ρ (n + 1), ∃ b ∈ t fun n ↦ ρ (n + 1),
      ρ 0 = opairName ∅ a b :=
    .bex' hs.shift (.bex' ht.shift.shift (.eq' (.var 2)
      (defTerm_opairName (.var 1) (.var 0))))
  exact h.of_iff fun _ _ ↦ mem_pairN.symm

private theorem defTerm_checkN (hs : DefTerm M s) : DefTerm M fun ρ ↦ checkN (s ρ) :=
  (defTerm_check hs).dom

/-- The set of names for conditions is a definable operation. -/
theorem defTerm_tpool (hs : DefTerm M s) (ht : DefTerm M t) :
    DefTerm M fun ρ ↦ tpool M (s ρ) (t ρ) := by
  have h1 := defTerm_powN hs (.const (checkN_mem (M := M) square_mem))
  have hn := defTerm_powN hs (defTerm_pairN (defTerm_powN hs h1) h1)
  exact defTerm_pairN hn (defTerm_powN hs (defTerm_powN hs (defTerm_pairN (defTerm_checkN ht)
    (defTerm_pairN (.const (checkN_mem (M := M) aleph1In_mem)) hn))))

end Pool

/-! ### Evaluation of the names -/

section Eval

variable (M : CTM.{u}) {P : ForcingPoset M.carrier} (ho : P.one = ∅) {G : Set ZFSet.{u}}
  (hG : IsGeneric P G) (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)

include ho h1

/-- All conditional promises of the extension have names in the pool if `ω₁` is preserved. -/
theorem covers_tproms {Q : ForcingPoset (M.extend P hG).carrier} (hQ : Q.P ∈ M.carrier) :
    Covers G (powN M.carrier P.P (tripleN M.carrier P.P Q.P))
      (proms (M.extend P hG).carrier Q) := by
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  have h0P := hG.subset h0
  have hf : Covers G (powN M.carrier P.P (nodeN M.carrier P.P))
      (tfins (M.extend P hG).carrier Q) :=
    (covers_nodeN M ho hG h1).pow M hG (nodeN_mem P.P_mem) (fun _ ↦ isName_nodeN P.P_mem h0P)
      fun y hy ↦ ⟨trans tfins_mem hy, fun _ h ↦ tnodes_subset ((mem_tfins.mp hy).1 h)⟩
  refine (Covers.pair h0 (covers_checkN M ho hG _) (Covers.pair h0 (covers_checkN M ho hG _) hf
    fun _ h ↦ h) fun _ h ↦ h).pow M hG (tripleN_mem P.P_mem hQ)
      (fun _ ↦ isName_tripleN P.P_mem h0P) fun y hy ↦ ?_
  obtain ⟨hy, hs, -⟩ := mem_proms.mp hy
  refine ⟨hy, ?_⟩
  rw [← h1]
  exact hs

end Eval

end TopologyByExample.Forcing.EightModels.Mixed
