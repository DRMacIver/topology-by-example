/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# TBE-OP-2688: an open compact image of an `ℵ₀`-space that is not an `ℵ₀`-space

We disprove `Opit2Ch57To70.LinOpenCompactImageAlephZeroSpaceIsAlephZero`. The target `Y` is a
countable space with one non-isolated point, to which the nodes along each branch of the binary
tree converge; the neighbourhoods of that point separate each branch from the siblings of its
nodes, so no countable family is a k-network. The domain `X` replaces each node of level `n` by
`n + 1` isolated points, with apex neighbourhoods that may omit finitely many selector graphs;
every compact subset of `X` is finite, so the singletons form a countable k-network. The
projection `X → Y` is continuous, open and finite-to-one, and both spaces are regular `T₁`.

The construction was proposed by OpenAI's Codex; no published source recording this answer was
found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2688

private abbrev Branch := ℕ → Bool

private abbrev Node := ℕ × Finset ℕ × Bool

private def bitPrefix (r : Branch) (n : ℕ) := (Finset.range n).filter fun k => r k = true

private lemma bitPrefix_eq_iff (r s : Branch) (n : ℕ) :
    bitPrefix r n = bitPrefix s n ↔ ∀ k < n, r k = s k := by
  constructor
  · intro he k hk
    have hmem : k ∈ bitPrefix r n ↔ k ∈ bitPrefix s n := he ▸ Iff.rfl
    simpa [bitPrefix, hk] using hmem
  · intro h
    ext k
    by_cases hk : k < n
    · simp [bitPrefix, hk, h k hk]
    · simp [bitPrefix, hk]

private def node (r : Branch) (n : ℕ) : Node := (n, bitPrefix r n, r n)

private def sibling (r : Branch) (n : ℕ) : Node := (n, bitPrefix r n, !(r n))

private abbrev Y := Option Node

private def branchFilter : Filter Y := ⨆ r : Branch, map (fun n => some (node r n)) atTop

private instance : TopologicalSpace Y := nhdsAdjoint none branchFilter

private lemma openY {U : Set Y} :
    IsOpen U ↔ (none ∈ U → ∀ r : Branch, ∀ᶠ n in atTop, some (node r n) ∈ U) := by
  change (none ∈ U → U ∈ branchFilter) ↔ _
  simp only [branchFilter, Filter.mem_iSup]
  rfl

private lemma apex_t1 {D : Type*} (f : Filter (Option D))
    (h : ∀ d : D, {some d}ᶜ ∈ f) : @T1Space _ (nhdsAdjoint none f) := by
  let := nhdsAdjoint (none : Option D) f
  constructor
  intro x
  apply isOpen_compl_iff.mp
  cases x with
  | none => exact fun hn => False.elim (hn rfl)
  | some d => exact fun _ => h d

private lemma apex_regular {D : Type*} (f : Filter (Option D))
    (h : @T1Space _ (nhdsAdjoint none f)) : @RegularSpace _ (nhdsAdjoint none f) := by
  let := nhdsAdjoint (none : Option D) f
  let := h
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x U hU
  cases x with
  | none =>
    obtain ⟨V, hVU, ho, hv⟩ := mem_nhds_iff.mp hU
    exact ⟨V, ho.mem_nhds hv, isOpen_compl_iff.mp (fun hn => False.elim (hn hv)), hVU⟩
  | some d =>
    exact ⟨{some d}, (isOpen_singleton_nhdsAdjoint f (by simp)).mem_nhds rfl,
      isClosed_singleton, singleton_subset_iff.mpr (mem_of_mem_nhds hU)⟩

private instance : T1Space Y := apex_t1 branchFilter fun d => by
  change {some d}ᶜ ∈ ⨆ r : Branch, map (fun n => some (node r n)) atTop
  rw [Filter.mem_iSup]
  intro r
  apply eventually_atTop.mpr
  refine ⟨d.1 + 1, fun n hn he => ?_⟩
  have heq : n = d.1 := congrArg Prod.fst (Option.some.inj he)
  omega

private instance : RegularSpace Y := apex_regular branchFilter inferInstance

private def K (r : Branch) : Set Y := insert none (range fun n => some (node r n))

private def U (r : Branch) : Set Y := (range fun n => some (sibling r n))ᶜ

private lemma compact_K (r : Branch) : IsCompact (K r) := by
  apply Tendsto.isCompact_insert_range
  change map _ atTop ≤ @nhds _ (nhdsAdjoint none branchFilter) none
  rw [nhds_nhdsAdjoint_same]
  exact le_sup_of_le_right (le_iSup (fun s : Branch => map (fun n => some (node s n)) atTop) r)

private lemma node_not_own_sibling (r : Branch) (m n : ℕ) : node r n ≠ sibling r m := by
  intro h
  obtain rfl : n = m := congrArg Prod.fst h
  have he := congrArg (fun x : Node => x.2.2) h
  simp [node, sibling] at he

private lemma K_subset_U (r : Branch) : K r ⊆ U r := by
  rintro y (rfl | ⟨n, rfl⟩) ⟨m, he⟩
  · cases he
  · exact node_not_own_sibling r m n (Option.some.inj he.symm)

private lemma open_U (r : Branch) : IsOpen (U r) := by
  apply openY.mpr
  intro _ s
  by_cases hrs : r = s
  · subst s
    exact Eventually.of_forall fun n ⟨m, he⟩ => node_not_own_sibling r m n (Option.some.inj he.symm)
  obtain ⟨k, hk⟩ := Function.ne_iff.mp hrs
  filter_upwards [eventually_ge_atTop (k + 1)] with n hn
  rintro ⟨m, he⟩
  have e := Option.some.inj he
  obtain rfl : m = n := congrArg Prod.fst e
  have ep := congrArg (fun x : Node => x.2.1) e
  exact hk ((bitPrefix_eq_iff r s m).mp ep k (by omega))

private lemma cross {r s : Branch} (hrs : r ≠ s) : ∃ n, node r n = sibling s n := by
  classical
  have h := Function.ne_iff.mp hrs
  let k := Nat.find h
  have hk : r k ≠ s k := Nat.find_spec h
  have hp : bitPrefix r k = bitPrefix s k := (bitPrefix_eq_iff ..).mpr fun i hi =>
    not_ne_iff.mp (Nat.find_min h hi)
  refine ⟨k, ?_⟩
  simp only [node, sibling, hp, Prod.mk.injEq, true_and]
  cases hr : r k <;> cases hs : s k <;> simp_all

private lemma not_aleph_Y : ¬ IsAlephZeroSpace Y := by
  classical
  rintro ⟨_, _, P, hP, hnet⟩
  choose F hFP hK hU using fun r => hnet (K r) (U r) (compact_K r) (open_U r) (K_subset_U r)
  let A := {S : Set (Set Y) | S.Finite ∧ S ⊆ P}
  have : Countable A := (countable_ofPred_finite_subset hP).to_subtype
  let f (r : Branch) : A := ⟨F r, (F r).finite_toSet, fun _ => hFP r _⟩
  have : Uncountable Branch := uncountable_iff_forall_not_surjective.mpr fun g hg => by
    obtain ⟨n, hn⟩ := hg (fun i => !(g i i))
    have hc := congrFun hn n
    cases hb : g n n <;> simp_all
  apply not_injective_uncountable_countable f
  intro r s he
  by_contra hrs
  obtain ⟨n, hn⟩ := cross hrs
  have hsame : F r = F s := Finset.coe_injective (congrArg Subtype.val he)
  have hy := hK r (show some (node r n) ∈ K r from Or.inr ⟨n, rfl⟩)
  rw [hsame] at hy
  exact hU s hy ⟨n, congrArg some hn.symm⟩

private abbrev Sheet (t : Node) := Fin (t.1 + 1)

private abbrev Selector := ∀ t : Node, Sheet t

private abbrev X := Option (Σ t : Node, Sheet t)

private def proj : X → Y := Option.map Sigma.fst

private noncomputable def sheetFilter : Filter X := by
  classical
  exact {
    sets := {W | ∃ U ∈ branchFilter, ∃ S : Finset Selector, ∀ t i, some t ∈ U →
      (∀ s ∈ S, i ≠ s t) → some ⟨t, i⟩ ∈ W}
    univ_sets := ⟨univ, univ_mem, ∅, fun _ _ _ _ => trivial⟩
    sets_of_superset := by
      rintro V W ⟨U, hU, S, hS⟩ hVW
      exact ⟨U, hU, S, fun t i ht hi => hVW (hS t i ht hi)⟩
    inter_sets := by
      rintro V W ⟨U₁, hU₁, S₁, hS₁⟩ ⟨U₂, hU₂, S₂, hS₂⟩
      refine ⟨U₁ ∩ U₂, inter_mem hU₁ hU₂, S₁ ∪ S₂, ?_⟩
      intro t i ht hi
      exact ⟨hS₁ t i ht.1 (fun s hs => hi s (Finset.mem_union_left _ hs)),
        hS₂ t i ht.2 (fun s hs => hi s (Finset.mem_union_right _ hs))⟩ }

private noncomputable instance : TopologicalSpace X := nhdsAdjoint none sheetFilter

private lemma proj_surj : Surjective proj := by
  rintro (_ | t)
  · exact ⟨none, rfl⟩
  · exact ⟨some ⟨t, 0⟩, rfl⟩

private lemma proj_cont : Continuous proj := by
  apply continuous_def.mpr
  intro U hU hn
  exact ⟨U, hU hn, ∅, fun _ _ ht _ => ht⟩

private lemma proj_open : IsOpenMap proj := by
  classical
  intro W hW
  apply openY.mpr
  rintro ⟨x, hx, he⟩ r
  obtain rfl : x = none := by cases x <;> simp_all [proj]
  obtain ⟨U, hU, S, hS⟩ := hW hx
  have hevent : ∀ᶠ n in atTop, some (node r n) ∈ U :=
    (Filter.mem_iSup.mp hU) r
  filter_upwards [hevent, eventually_ge_atTop S.card] with n hn hsize
  let t := node r n
  let A := S.image (fun s => s t)
  have hcard : A.card < Fintype.card (Sheet t) := by
    calc
      A.card ≤ S.card := Finset.card_image_le
      _ < Fintype.card (Sheet t) := by simpa [t, node, Sheet] using Nat.lt_succ_of_le hsize
  obtain ⟨i, hi⟩ : ∃ i, i ∉ A := by
    by_contra! hfull
    rw [Finset.eq_univ_of_forall hfull, Finset.card_univ] at hcard
    exact hcard.false
  exact ⟨some ⟨t, i⟩, hS t i hn (fun s hs heq => hi (Finset.mem_image.mpr ⟨s, hs, heq.symm⟩)),
    rfl⟩

private lemma proj_finite (y : Y) : (proj ⁻¹' {y}).Finite := by
  cases y with
  | none =>
    apply (finite_singleton none).subset
    rintro (_ | ⟨t, i⟩) hx
    · rfl
    · cases hx
  | some t =>
    apply (finite_range (fun i : Sheet t => some (Sigma.mk t i))).subset
    rintro (_ | ⟨w, i⟩) hx
    · cases hx
    · obtain rfl : w = t := Option.some.inj hx
      exact ⟨i, rfl⟩

private instance : T1Space X := apex_t1 sheetFilter fun ⟨t, i⟩ => by
  classical
  have hU : IsOpen ({some t}ᶜ : Set Y) := isOpen_compl_iff.mpr isClosed_singleton
  refine ⟨{some t}ᶜ, hU (by simp), ∅, ?_⟩
  intro w j hw _ he
  cases he
  exact hw rfl

private instance : RegularSpace X := apex_regular sheetFilter inferInstance

private def graph (s : Selector) : Set X := range fun t => some (Sigma.mk t (s t))

private lemma graph_closed (s : Selector) : IsClosed (graph s) := by
  classical
  apply isOpen_compl_iff.mp
  intro _
  refine ⟨univ, univ_mem, {s}, ?_⟩
  rintro t i _ hi ⟨u, he⟩
  cases he
  exact hi s (by simp) rfl

private lemma compact_finite {K : Set X} (hK : IsCompact K) : K.Finite := by
  classical
  let s (t : Node) : Sheet t :=
    if h : ∃ i, some (Sigma.mk t i) ∈ K then h.choose else 0
  have hs {t : Node} {i : Sheet t} (hi : some (Sigma.mk t i) ∈ K) :
      some (Sigma.mk t (s t)) ∈ K := by
    have hex : ∃ j, some (Sigma.mk t j) ∈ K := ⟨i, hi⟩
    simpa only [s, dite_eq_left hex] using hex.choose_spec
  have hc := hK.inter_right (graph_closed s)
  have hdisc : IsDiscrete (K ∩ graph s) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro x ⟨hx, ⟨t, rfl⟩⟩
    refine ⟨{some (Sigma.mk t (s t))}, isOpen_singleton_nhdsAdjoint sheetFilter (by simp), ?_⟩
    exact inter_eq_left.mpr (singleton_subset_iff.mpr ⟨hx, ⟨t, rfl⟩⟩)
  have hfin := (hc.finite hdisc).image proj
  apply Set.Finite.of_finite_fibers proj
  · apply (hfin.insert none).subset
    rintro _ ⟨x, hx, rfl⟩
    cases x with
    | none => exact Or.inl rfl
    | some p =>
      rcases p with ⟨t, i⟩
      exact Or.inr ⟨some ⟨t, s t⟩, ⟨hs hx, ⟨t, rfl⟩⟩, rfl⟩
  · exact fun y _ => (proj_finite y).subset inter_subset_right

private lemma aleph_X : IsAlephZeroSpace X := by
  classical
  refine ⟨inferInstance, inferInstance, range (fun x : X => {x}), countable_range _, ?_⟩
  intro K U hK _ hKU
  let F := (compact_finite hK).toFinset.image fun x => ({x} : Set X)
  have hF : (⋃ A ∈ F, A) = K := by ext x; simp [F]
  refine ⟨F, ?_, hF.ge, hF ▸ hKU⟩
  intro A hA
  obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hA
  exact ⟨x, rfl⟩

/-- The finite-to-one open projection onto the binary tree fan refutes Lin's assertion. -/
theorem disproved : ¬ Opit2Ch57To70.LinOpenCompactImageAlephZeroSpaceIsAlephZero := by
  intro h
  exact not_aleph_Y (h X Y aleph_X inferInstance inferInstance proj proj_cont proj_open proj_surj
    (fun y => (proj_finite y).isCompact))

end TopologyByExample.OpenProblems.Solutions.TbeOp2688
