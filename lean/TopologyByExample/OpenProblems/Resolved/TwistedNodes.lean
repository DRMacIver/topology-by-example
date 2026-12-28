/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Finsupp.Indicator

/-!
# Twisted chains of nodes

A set of continuum many nodes carries finite binary words, finite sets of predecessors with
strictly shorter words, and labels in `ZMod 3` on the pairs of a predecessor and a node, so that
all finite patterns occur. A finite chain is a finite set of nodes, any two of them related, on
which the labels are the differences of a potential. For any two functions from the nodes to
`ZMod 3` some finite chain has no extension on which one of the functions follows the potential,
because one node can extend two disjoint chains with different offsets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TwistedCovering

/-- For a map into finite sets on an uncountable set some two points are free. -/
theorem exists_free_pair {α : Type} {T : Set α} (hT : ¬T.Countable) (D : α → Set α)
    (hD : ∀ a, (D a).Finite) : ∃ a ∈ T, ∃ b ∈ T, a ≠ b ∧ a ∉ D b ∧ b ∉ D a := by
  have hi : T.Infinite := fun h ↦ hT h.countable
  let f := hi.natEmbedding
  let A : Set α := range fun n ↦ (f n : α)
  have hA : A.Countable := countable_range _
  obtain ⟨b, hbT, hb⟩ := not_subset.mp fun h ↦
    hT ((hA.union (hA.biUnion fun a _ ↦ (hD a).countable)).mono h)
  have hAi : A.Infinite := infinite_range_of_injective
    (Subtype.val_injective.comp f.injective)
  obtain ⟨a, ⟨n, rfl⟩, han⟩ := (hAi.sdiff (hD b)).nonempty
  refine ⟨_, (f n).property, b, hbT, fun h ↦ hb (Or.inl (h ▸ mem_range_self n)), han, fun h ↦ ?_⟩
  exact hb (Or.inr (mem_iUnion₂.mpr ⟨_, mem_range_self n, h⟩))

/-- A system of nodes with words, predecessors and labels in which every finite pattern of
predecessors with words inside a given word is realised, and which has uncountably many nodes
without predecessors. -/
structure NodeSystem where
  /-- The nodes. -/
  I : Type
  /-- The word of a node. -/
  word : I → List Bool
  /-- The finite set of predecessors. -/
  pred : I → Finset I
  /-- The label of a pair. -/
  lab : I → I → ZMod 3
  /-- Words strictly increase from predecessors to nodes. -/
  word_lt : ∀ j, ∀ i ∈ pred j, word i <+: word j ∧ (word i).length < (word j).length
  /-- Every pattern occurs. -/
  realise : ∀ (P : Finset I) (s : List Bool) (f : I → ZMod 3),
    (∀ i ∈ P, word i <+: s ∧ (word i).length < s.length) →
    ∃ j, word j = s ∧ pred j = P ∧ ∀ i ∈ P, lab i j = f i
  /-- There are uncountably many nodes without predecessors. -/
  atoms : ¬{j | pred j = ∅}.Countable
  /-- There are at most continuum many nodes. -/
  card_le : #I ≤ 𝔠

/-- Such systems exist: code the data of a node by the node itself. -/
theorem exists_nodeSystem : Nonempty NodeSystem := by
  classical
  let I : Type := ℕ → Bool
  have hI : #I = 𝔠 := by simp [I]
  have hinf : Infinite I := inferInstance
  have hcard : #I = #(I × List Bool × Finset I × (I →₀ ZMod 3)) := by
    have h1 : #(Finset I) = 𝔠 := by rw [mk_finset_of_infinite, hI]
    have h2 : #(I →₀ ZMod 3) = 𝔠 := by
      rw [mk_finsupp_lift_of_infinite, lift_id, lift_id, hI]
      exact max_eq_left ((mk_lt_aleph0 (α := ZMod 3)).le.trans aleph0_le_continuum)
    simp only [mk_prod, lift_id, hI, h1, h2, mk_list_eq_aleph0]
    simp
  obtain ⟨Φ⟩ := Cardinal.eq.mp hcard
  let word (j : I) : List Bool := (Φ j).2.1
  let pred (j : I) : Finset I :=
    (Φ j).2.2.1.filter fun i ↦ word i <+: word j ∧ (word i).length < (word j).length
  refine ⟨⟨I, word, pred, fun i j ↦ (Φ j).2.2.2 i, fun j i hi ↦ (Finset.mem_filter.mp hi).2,
    fun P s f hP ↦ ?_, ?_, hI.le⟩⟩
  · let j := Φ.symm (fun _ ↦ false, s, P, Finsupp.indicator P fun i _ ↦ f i)
    have hj : word j = s := by simp [word, j]
    refine ⟨j, hj, ?_, fun i hi ↦ ?_⟩
    · ext i
      simp only [pred, Finset.mem_filter, hj]
      simp only [j, Equiv.apply_symm_apply]
      exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, hP i h⟩⟩
    · simp only [j, Equiv.apply_symm_apply]
      exact Finsupp.indicator_of_mem hi _
  · intro hc
    let a (x : I) : I := Φ.symm (x, [], ∅, 0)
    have ha : Injective a := fun x y hxy ↦ by simpa [a] using hxy
    have : (range a).Countable := hc.mono (by
      rintro _ ⟨x, rfl⟩
      simp [pred, a])
    have hcu : Countable I := countable_univ_iff.mp
      (countable_of_injective_of_countable_image ha.injOn (by rwa [image_univ]))
    exact absurd (mk_le_aleph0_iff.mpr hcu) (by rw [hI]; exact aleph0_lt_continuum.not_ge)

namespace NodeSystem

variable (N : NodeSystem)

/-- A finite set of pairwise related nodes with a potential for the labels. -/
structure Chain where
  /-- The nodes of the chain. -/
  carrier : Finset N.I
  /-- The potential. -/
  pot : N.I → ZMod 3
  /-- Any two nodes are related, with label the difference of the potentials. -/
  related : ∀ i ∈ carrier, ∀ j ∈ carrier, i ≠ j →
    (i ∈ N.pred j ∧ N.lab i j = pot j - pot i) ∨ (j ∈ N.pred i ∧ N.lab j i = pot i - pot j)

variable {N}

/-- `j` extends the chain `Q` with potential value `u` at `j`. -/
def Extends (Q : N.Chain) (j : N.I) (u : ZMod 3) : Prop :=
  ∀ i ∈ Q.carrier, i ∈ N.pred j ∧ N.lab i j = u - Q.pot i

/-- `Q'` is a larger chain with the same potential on `Q`. -/
def Below (Q Q' : N.Chain) : Prop :=
  Q.carrier ⊆ Q'.carrier ∧ ∀ i ∈ Q.carrier, Q'.pot i = Q.pot i

theorem Below.refl (Q : N.Chain) : Below Q Q := ⟨Finset.Subset.refl _, fun _ _ ↦ rfl⟩

theorem Below.trans {Q Q' Q'' : N.Chain} (h : Below Q Q') (h' : Below Q' Q'') : Below Q Q'' :=
  ⟨h.1.trans h'.1, fun i hi ↦ (h'.2 i (h.1 hi)).trans (h.2 i hi)⟩

/-- One of the functions `g ν` follows the potential with a constant offset on all one-step
extensions of `Q` beyond a given word whose other predecessors avoid a finite set. -/
def Bad (g : Bool → N.I → ZMod 3) (Q : N.Chain) (ν : Bool) (t : List Bool) (e : ZMod 3)
    (F : Finset N.I) : Prop :=
  (∀ i ∈ Q.carrier, N.word i <+: t) ∧ ∀ j u, Extends Q j u → t <+: N.word j →
    (∀ i ∈ N.pred j, i ∉ Q.carrier → i ∉ F) → g ν j - u = e

/-- The chain consisting of one node. -/
def single (j : N.I) : N.Chain where
  carrier := {j}
  pot := 0
  related i hi k hk hik := by
    rw [Finset.mem_singleton] at hi hk
    exact (hik (hi.trans hk.symm)).elim

/-- For any two functions some chain has no bad extension. -/
theorem exists_good (g : Bool → N.I → ZMod 3) :
    ∃ Q : N.Chain, Q.carrier.Nonempty ∧ ∀ Q', Below Q Q' → ∀ ν t e F, ¬Bad g Q' ν t e F := by
  classical
  by_contra! hcon
  let A : Set N.I := {j | N.pred j = ∅}
  choose Q hQ ν t e F hbad using fun a : A ↦ hcon (single a.val) (Finset.singleton_nonempty _)
  have hmem (a : A) : a.val ∈ (Q a).carrier := (hQ a).1 (Finset.mem_singleton_self _)
  -- an uncountable disjoint subfamily
  obtain ⟨S, hS⟩ := zorn_subset {S : Set A | S.PairwiseDisjoint fun a ↦ (Q a).carrier}
    fun c hc hchain ↦ ⟨⋃₀ c, by
      intro a ha b hb hab
      obtain ⟨s, hs, has⟩ := ha
      obtain ⟨s', hs', hbs⟩ := hb
      rcases hchain.total hs hs' with h | h
      · exact hc hs' (h has) hbs hab
      · exact hc hs has (h hbs) hab, fun s hs ↦ subset_sUnion_of_mem hs⟩
  have hSunc : ¬S.Countable := by
    intro hSc
    let W : Set N.I := ⋃ a ∈ S, ⋃ i ∈ ((Q a).carrier : Set N.I), insert i (N.pred i : Set N.I)
    have hW : W.Countable := hSc.biUnion fun a _ ↦ (Finset.countable_toSet _).biUnion
      fun i _ ↦ (Finset.countable_toSet _).insert i
    obtain ⟨j, hjA, hjW⟩ := not_subset.mp fun h ↦ N.atoms (hW.mono h)
    have hdis (a) (ha : a ∈ S) : Disjoint (Q a).carrier (Q ⟨j, hjA⟩).carrier := by
      rw [Finset.disjoint_left]
      intro i hi hi'
      refine hjW (mem_iUnion₂.mpr ⟨a, ha, mem_iUnion₂.mpr ⟨i, hi, ?_⟩⟩)
      by_cases hij : j = i
      · exact Or.inl hij
      · rcases (Q ⟨j, hjA⟩).related j (hmem ⟨j, hjA⟩) i hi' hij with h | h
        · exact Or.inr h.1
        · have hj0 : N.pred j = ∅ := hjA
          rw [hj0] at h
          exact (Finset.notMem_empty _ h.1).elim
    have hins : insert ⟨j, hjA⟩ S ∈ {S : Set A | S.PairwiseDisjoint fun a ↦ (Q a).carrier} :=
      hS.prop.insert fun a ha _ ↦ (hdis a ha).symm
    have hjS : ⟨j, hjA⟩ ∈ S := hS.le_of_ge hins (subset_insert _ _) (mem_insert _ _)
    exact hjW (mem_iUnion₂.mpr ⟨_, hjS, mem_iUnion₂.mpr ⟨j, hmem ⟨j, hjA⟩, Or.inl rfl⟩⟩)
  -- uniformise the finite data
  obtain ⟨⟨ν₀, t₀, e₀⟩, hT⟩ : ∃ y : Bool × List Bool × ZMod 3,
      ¬{a ∈ S | (ν a, t a, e a) = y}.Countable := by
    by_contra! hc
    refine hSunc ((countable_iUnion hc).mono fun a ha ↦ mem_iUnion.mpr ?_)
    exact ⟨(ν a, t a, e a), ha, rfl⟩
  set T := {a ∈ S | (ν a, t a, e a) = (ν₀, t₀, e₀)} with hTdef
  have hTS : T.PairwiseDisjoint fun a ↦ (Q a).carrier := hS.prop.subset fun a ha ↦ ha.1
  have hfin (G : Finset N.I) : {a ∈ T | ¬Disjoint (Q a).carrier G}.Finite := by
    have hc (a : {a // a ∈ T ∧ ¬Disjoint (Q a).carrier G}) :
        ∃ i ∈ (Q a.val).carrier, i ∈ G := Finset.not_disjoint_iff.mp a.property.2
    choose i hi hiG using hc
    have hinj : Injective fun a ↦ (⟨i a, hiG a⟩ : G) := by
      intro a b hab
      have hab' : i a = i b := congrArg Subtype.val hab
      by_contra hne
      exact Finset.disjoint_left.mp
        (hTS a.property.1 b.property.1 fun h ↦ hne (Subtype.ext h)) (hi a) (hab' ▸ hi b)
    exact Finite.of_injective _ hinj
  obtain ⟨a, ha, b, hb, hab, hab₁, hab₂⟩ := exists_free_pair hT _ fun a ↦ hfin (F a)
  have hdis : Disjoint (Q a).carrier (Q b).carrier := hTS ha hb hab
  have hda : Disjoint (Q a).carrier (F b) := by_contra fun h ↦ hab₁ ⟨ha, h⟩
  have hdb : Disjoint (Q b).carrier (F a) := by_contra fun h ↦ hab₂ ⟨hb, h⟩
  have hva : ν a = ν₀ ∧ t a = t₀ ∧ e a = e₀ := by simpa using ha.2
  have hvb : ν b = ν₀ ∧ t b = t₀ ∧ e b = e₀ := by simpa using hb.2
  -- one node extends both chains with different offsets
  obtain ⟨j, hjw, hjP, hjl⟩ := N.realise ((Q a).carrier ∪ (Q b).carrier) (t₀ ++ [false])
    (fun i ↦ if i ∈ (Q a).carrier then 0 - (Q a).pot i else 1 - (Q b).pot i) (by
      intro i hi
      have hit : N.word i <+: t₀ := by
        rcases Finset.mem_union.mp hi with hi | hi
        · exact hva.2.1 ▸ (hbad a).1 i hi
        · exact hvb.2.1 ▸ (hbad b).1 i hi
      refine ⟨hit.trans (List.prefix_append _ _), ?_⟩
      have := hit.length_le
      simp only [List.length_append, List.length_singleton]
      omega)
  have h1 := (hbad a).2 j 0 (fun i hi ↦ ⟨hjP ▸ Finset.mem_union_left _ hi, by
      rw [hjl i (Finset.mem_union_left _ hi), ite_eq_left hi]⟩)
    (by rw [hva.2.1, hjw]; exact List.prefix_append _ _) (fun i hi hia ↦ by
      rw [hjP] at hi
      exact Finset.disjoint_left.mp hdb ((Finset.mem_union.mp hi).resolve_left hia))
  have h2 := (hbad b).2 j 1 (fun i hi ↦ ⟨hjP ▸ Finset.mem_union_right _ hi, by
      rw [hjl i (Finset.mem_union_right _ hi),
        ite_eq_right (Finset.disjoint_right.mp hdis hi)]⟩)
    (by rw [hvb.2.1, hjw]; exact List.prefix_append _ _) (fun i hi hib ↦ by
      rw [hjP] at hi
      exact Finset.disjoint_left.mp hda ((Finset.mem_union.mp hi).resolve_right hib))
  rw [hva.1, hva.2.2] at h1
  rw [hvb.1, hvb.2.2] at h2
  have := h1.trans h2.symm
  rw [sub_right_inj] at this
  exact absurd this (by decide)

end NodeSystem

end TopologyByExample.OpenProblems.Resolved.TwistedCovering
