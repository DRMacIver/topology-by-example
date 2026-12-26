/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Model
public import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Partial colourings of a tree and demands

Let `T` be a strict partial order on the countable ordinals of a transitive model `V` which is
contained in the usual order and whose sets of predecessors are linearly ordered, and let `A` be a
set of countable ordinals without uncountable chains. We consider colourings of initial parts of
`A` with natural numbers which are injective on chains, and leave infinitely many colours free at
each node of `T`.

A demand is a finite set of pairs `(v, n)`. It asks that no predecessor of the node `v` gets the
colour `n`. A finite set of nodes kills a demand if one of its members is at most one of the nodes
of the demand: then this member could still be given the forbidden colour. A set of demands indexed
by countable ordinals is kept by a colouring of the part of `A` below `d` if, for each finite set of
nodes of `A` which are not below `d`, there are demands with arbitrarily large index which the
colouring satisfies and which are not killed.

* `IsTree`: the assumptions on `T` and `A`;
* `Avoid`, `Kills`, `Fre`: demands and free colours;
* `Often`: there are demands with arbitrarily large index;
* `Colouring`, `Keeps`: the parts of the conditions of the sealing poset.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber

/-- The assumptions on the order `T` and on the set `A` of nodes. -/
structure IsTree (V : Set ZFSet.{u}) [TransitiveModel V] (T A : ZFSet.{u}) : Prop where
  /-- The order belongs to the model. -/
  T_mem : T ∈ V
  /-- The set of nodes belongs to the model. -/
  A_mem : A ∈ V
  /-- The nodes are countable ordinals. -/
  A_sub : A ⊆ aleph1In V
  /-- The order is a relation on the countable ordinals. -/
  field : ∀ {s t : ZFSet.{u}}, ZFSet.pair s t ∈ T → s ∈ aleph1In V ∧ t ∈ aleph1In V
  /-- The order is contained in the usual order. -/
  lt : ∀ {s t : ZFSet.{u}}, ZFSet.pair s t ∈ T → s ∈ t
  /-- The order is transitive. -/
  trans : ∀ {r s t : ZFSet.{u}}, ZFSet.pair r s ∈ T → ZFSet.pair s t ∈ T → ZFSet.pair r t ∈ T
  /-- Two predecessors of a node are comparable. -/
  linear : ∀ {r s t : ZFSet.{u}}, ZFSet.pair r t ∈ T → ZFSet.pair s t ∈ T →
    r = s ∨ ZFSet.pair r s ∈ T ∨ ZFSet.pair s r ∈ T
  /-- The set `A` has no uncountable chains. -/
  thin : ∀ C ∈ V, C ⊆ A → (∀ r ∈ C, ∀ s ∈ C, r = s ∨ ZFSet.pair r s ∈ T ∨ ZFSet.pair s r ∈ T) →
    ∃ b ∈ aleph1In V, ∀ r ∈ C, r ∈ b

/-- The node `s` is at most the node `t`. -/
def LeT (T s t : ZFSet.{u}) : Prop := s = t ∨ ZFSet.pair s t ∈ T

/-- No predecessor of `v` has the colour `n`, for all `(v, n)` in `u`. -/
def Avoid (T c u : ZFSet.{u}) : Prop :=
  ∀ s v n, ZFSet.pair v n ∈ u → ZFSet.pair s v ∈ T → ZFSet.pair s n ∉ c

/-- Some member of `G` is at most a node of `u`. -/
def Kills (T G u : ZFSet.{u}) : Prop :=
  ∃ r ∈ G, ∃ v n, ZFSet.pair v n ∈ u ∧ LeT T r v

/-- The colour `n` is not used below `t`. -/
def Fre (T c t n : ZFSet.{u}) : Prop := ∀ s, ZFSet.pair s t ∈ T → ZFSet.pair s n ∉ c

section Model

variable (V : Set ZFSet.{u}) [TransitiveModel V]

/-- The finite subsets of `X`. -/
abbrev fins (X : ZFSet.{u}) : ZFSet.{u} := b3FinSubsetsIn V X

/-- The set of demands. -/
abbrev Dem : ZFSet.{u} := fins V (ZFSet.prod (aleph1In V) ZFSet.omega)

/-- There are demands with arbitrarily large index and the given property. -/
def Often (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ b ∈ aleph1In V, ∃ b' ∈ aleph1In V, b ∈ b' ∧ ∃ u ∈ Dem V, P b' u

/-- The set `c` is a colouring of the part of `A` below `d`. -/
structure Colouring (T A c d : ZFSet.{u}) : Prop where
  /-- The colouring consists of pairs. -/
  pairs : ∀ z ∈ c, ∃ s ∈ A, ∃ n ∈ ZFSet.omega.{u}, z = ZFSet.pair s n ∧ s ∈ d
  /-- Each node of `A` below `d` has a colour. -/
  total : ∀ s ∈ A, s ∈ d → ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair s n ∈ c
  /-- Each node has at most one colour. -/
  unique : ∀ s ∈ A, ∀ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair s m ∈ c →
    ZFSet.pair s n ∈ c → m = n
  /-- The colouring is injective on chains. -/
  inj : ∀ s ∈ A, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair s n ∈ c → Fre T c s n
  /-- Infinitely many colours are free at each node. -/
  free : ∀ t ∈ aleph1In V, ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ∈ n ∧ Fre T c t n

/-- Finitely many nodes of `A` which are not below `d` do not kill all demands of large index in
`Z` which the colouring satisfies. -/
def Keeps (T A c d Z : ZFSet.{u}) : Prop :=
  ∀ G ∈ fins V A, (∀ r ∈ G, r ∉ d) →
    Often V fun b u ↦ ZFSet.pair b u ∈ Z ∧ Avoid T c u ∧ ¬ Kills T G u

end Model

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A X F G a b c d r s t u v m n Z : ZFSet.{u}}

/-! ### The order -/

/-- The components of a pair in a set of the model. -/
theorem parts_mem (hX : X ∈ V) (h : ZFSet.pair a b ∈ X) : a ∈ V ∧ b ∈ V := by
  have hp := TransitiveModel.trans hX h
  have h' : ({a, b} : ZFSet.{u}) ∈ V :=
    TransitiveModel.trans hp (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨TransitiveModel.trans h' (ZFSet.mem_pair.mpr (.inl rfl)),
    TransitiveModel.trans h' (ZFSet.mem_pair.mpr (.inr rfl))⟩

/-- The first component of a pair in a set of the model. -/
theorem fst_mem (hX : X ∈ V) (h : ZFSet.pair a b ∈ X) : a ∈ V := (parts_mem hX h).1

/-- The second component of a pair in a set of the model. -/
theorem snd_mem (hX : X ∈ V) (h : ZFSet.pair a b ∈ X) : b ∈ V := (parts_mem hX h).2

theorem LeT.trans (hT : IsTree V T A) (h : LeT T r s) (h' : LeT T s t) : LeT T r t := by
  rcases h with rfl | h
  · exact h'
  rcases h' with rfl | h'
  exacts [.inr h, .inr (hT.trans h h')]

/-- Two nodes at most a third one are comparable. -/
theorem LeT.linear (hT : IsTree V T A) (h : LeT T r t) (h' : LeT T s t) :
    LeT T r s ∨ LeT T s r := by
  rcases h with rfl | h
  · exact .inr h'
  rcases h' with rfl | h'
  · exact .inl (.inr h)
  rcases hT.linear h h' with h | h | h
  exacts [.inl (.inl h), .inl (.inr h), .inr (.inr h)]

/-- A node at most `t` is a subset of `t`. -/
theorem LeT.subset (hT : IsTree V T A) (h : LeT T s t) : s ⊆ t := by
  rcases h with rfl | h
  · exact fun _ h ↦ h
  · exact (isOrdinal_aleph1In.mem (hT.field h).2).isTransitive _ (hT.lt h)

/-- Of two comparable nodes the one in `b` is at most the one outside `b`. -/
theorem LeT.of_mem (hT : IsTree V T A) (h : LeT T r s ∨ LeT T s r) (hb : b ∈ aleph1In V)
    (hr : r ∈ b) (hs : s ∉ b) : LeT T r s := by
  rcases h with h | h | h
  · exact h
  · exact (hs (h ▸ hr)).elim
  · exact (hs ((isOrdinal_aleph1In.mem hb).isTransitive _ hr (hT.lt h))).elim

/-- Two countable ordinals have a countable ordinal above them. -/
theorem exists_above (ha : a ∈ aleph1In V) (hb : b ∈ aleph1In V) :
    ∃ e ∈ aleph1In V, a ∈ e ∧ b ∈ e := by
  have h := exists_bound_of_isCountableIn_aleph1 (M := V) (A := {a, b})
    (upair_mem (TransitiveModel.trans aleph1In_mem ha) (TransitiveModel.trans aleph1In_mem hb))
    (fun x hx ↦ by rcases ZFSet.mem_pair.mp hx with rfl | rfl <;> assumption)
    (isCountableIn_upair (TransitiveModel.trans aleph1In_mem ha)
      (TransitiveModel.trans aleph1In_mem hb))
  obtain ⟨e, he, h⟩ := h
  exact ⟨e, he, h a (ZFSet.mem_pair.mpr (.inl rfl)), h b (ZFSet.mem_pair.mpr (.inr rfl))⟩

/-- Elements of members of `ω₁` belong to larger members. -/
theorem mem_of_mem (hc : c ∈ aleph1In V) (hab : a ∈ b) (hbc : b ∈ c) : a ∈ c :=
  (isOrdinal_aleph1In.mem hc).isTransitive _ hbc hab

/-- Elements of countable ordinals are countable ordinals. -/
theorem mem_aleph1 (hb : b ∈ aleph1In V) (hab : a ∈ b) : a ∈ aleph1In V :=
  isOrdinal_aleph1In.isTransitive _ hb hab

/-- Two countable ordinals are comparable. -/
theorem subset_or_mem (ha : a ∈ aleph1In V) (hb : b ∈ aleph1In V) : a ⊆ b ∨ b ∈ a := by
  have ho := isOrdinal_aleph1In (M := V)
  rcases (ho.mem ha).mem_trichotomous (ho.mem hb) with h | rfl | h
  exacts [.inl ((ho.mem hb).isTransitive _ h), .inl fun _ h ↦ h, .inr h]

/-! ### Finite sets -/

/-- The members of `fins V X` are the finite subsets of `X`. -/
theorem mem_fin (hX : X ∈ V) : F ∈ fins V X ↔ F ⊆ X ∧ {x | x ∈ F}.Finite := by
  rw [mem_b3FinSubsetsIn hX]
  refine ⟨fun h ↦ ⟨h.2.1, CohenSymmetry.finite_out h.2.2⟩, fun ⟨h, hf⟩ ↦ ?_⟩
  obtain ⟨B, hB, -, he⟩ := CohenSymmetry.realise_finite (M := V) hf
    fun _ hx ↦ TransitiveModel.trans hX (h hx)
  obtain rfl : B = F := ZFSet.ext he
  exact ⟨hB, h, CohenSymmetry.finite_in hB hf⟩

theorem fin_mem (hX : X ∈ V) : fins V X ∈ V := b3FinSubsetsIn_mem hX

theorem nodes_mem : ZFSet.prod (aleph1In V) ZFSet.omega ∈ V := prod_mem aleph1In_mem omega_mem

theorem dem_mem : Dem V ∈ V := fin_mem nodes_mem

theorem mem_dem : u ∈ Dem V ↔ u ⊆ ZFSet.prod (aleph1In V) ZFSet.omega ∧ {x | x ∈ u}.Finite :=
  mem_fin nodes_mem

/-- The node and the colour of a member of a demand. -/
theorem pair_mem_dem (hu : u ∈ Dem V) (h : ZFSet.pair v n ∈ u) :
    v ∈ aleph1In V ∧ n ∈ ZFSet.omega := ZFSet.pair_mem_prod.mp ((mem_dem.mp hu).1 h)

/-- A finite set of countable ordinals is bounded. -/
theorem exists_bound {S : Set ZFSet.{u}} (hS : S.Finite) (h : S ⊆ {x | x ∈ aleph1In V}) :
    ∃ b ∈ aleph1In V, ∀ x ∈ S, x ∈ b := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨_, omega_mem_aleph1In, fun _ h ↦ h.elim⟩
  | @insert a S _ _ ih =>
    obtain ⟨b, hb, hb'⟩ := ih fun x hx ↦ h (.inr hx)
    obtain ⟨e, he, h1, h2⟩ := exists_above (h (.inl rfl)) hb
    refine ⟨e, he, ?_⟩
    rintro x (rfl | hx)
    exacts [h1, mem_of_mem he (hb' x hx) h2]

/-! ### Demands with large index -/

theorem Often.mono {P Q : ZFSet.{u} → ZFSet.{u} → Prop} (h : Often V P)
    (hPQ : ∀ b ∈ aleph1In V, ∀ u ∈ Dem V, P b u → Q b u) : Often V Q := fun b hb ↦ by
  obtain ⟨b', hb', hbb, u, hu, hP⟩ := h b hb
  exact ⟨b', hb', hbb, u, hu, hPQ b' hb' u hu hP⟩

/-- A version of `Often.mono` in which the demand is changed. -/
theorem Often.imp_cut {P Q : ZFSet.{u} → ZFSet.{u} → Prop} (h : Often V P)
    (hPQ : ∀ b ∈ aleph1In V, ∀ u ∈ Dem V, P b u → ∃ u' ∈ Dem V, Q b u') : Often V Q := fun b hb ↦ by
  obtain ⟨b', hb', hbb, u, hu, hP⟩ := h b hb
  exact ⟨b', hb', hbb, hPQ b' hb' u hu hP⟩

/-- Of finitely many properties which together are true often, one is true often. -/
theorem Often.pigeonhole {ι : Type*} {S : Set ι} (hS : S.Finite)
    {P : ι → ZFSet.{u} → ZFSet.{u} → Prop} (h : Often V fun b u ↦ ∃ i ∈ S, P i b u) :
    ∃ i ∈ S, Often V (P i) := by
  by_contra! hno
  have (i : ι) (hi : i ∈ S) : ∃ b ∈ aleph1In V, ∀ b' ∈ aleph1In V, b ∈ b' → ∀ u ∈ Dem V,
      ¬ P i b' u := by
    have := hno i hi
    unfold Often at this
    push Not at this
    exact this
  choose! f hf hf' using this
  obtain ⟨b, hb, hb'⟩ := exists_bound (V := V) (hS.image f) (by
    rintro _ ⟨i, hi, rfl⟩
    exact hf i hi)
  obtain ⟨b', hbΩ, hbb, u, hu, i, hi, hP⟩ := h b hb
  exact hf' i hi b' hbΩ (mem_of_mem hbΩ (hb' _ ⟨i, hi, rfl⟩) hbb) u hu hP

/-! ### Free colours -/

/-- If `s` is not in `d` and at most `t`, then the same colours are free at `s` and at `t` for a
colouring below `d`. -/
theorem fre_congr (hT : IsTree V T A) (hd : d ∈ aleph1In V)
    (hc : ∀ z ∈ c, ∃ s ∈ A, ∃ n ∈ ZFSet.omega.{u}, z = ZFSet.pair s n ∧ s ∈ d)
    (hs : s ∉ d) (hst : LeT T s t) : Fre T c s n ↔ Fre T c t n := by
  rcases hst with rfl | hst
  · rfl
  refine ⟨fun h r hr hrc ↦ ?_, fun h r hr ↦ h r (hT.trans hr hst)⟩
  obtain ⟨r', -, n', -, he, hrd⟩ := hc _ hrc
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rcases LeT.of_mem hT (LeT.linear hT (.inr hr) (.inr hst)) hd hrd hs with rfl | h'
  exacts [hs hrd, h r h' hrc]

/-- Monotonicity of `Fre`. -/
theorem Fre.mono (h : Fre T d t n) (hs : c ⊆ d) : Fre T c t n := fun s hst hsc ↦ h s hst (hs hsc)

theorem Avoid.mono (h : Avoid T d u) (hs : c ⊆ d) : Avoid T c u :=
  fun s v n hn hs' hc ↦ h s v n hn hs' (hs hc)

theorem avoid_iff : Avoid T c u ↔ ∀ v n, ZFSet.pair v n ∈ u → Fre T c v n :=
  ⟨fun h v n hn s hs ↦ h s v n hn hs, fun h s v n hn hs ↦ h v n hn s hs⟩

/-! ### Definability -/

section Definability

theorem definable_leT (hT : T ∈ V) : Definable2 V (LeT T) :=
  (show Definable2 V (fun s t ↦ s = t ∨ ZFSet.pair s t ∈ T) by tvdef).of_iff fun _ _ ↦ Iff.rfl

theorem definable_fre (hT : T ∈ V) : Definable3 V (Fre T) := by
  have h : Definable3 V fun c t n ↦ ∀ s ∈ V, ZFSet.pair s t ∈ T → ¬ ZFSet.pair s n ∈ c := by tvdef
  exact h.of_iff fun _ _ ↦ ⟨fun h s hs ↦ h s (fst_mem hT hs) hs, fun h s _ ↦ h s⟩

theorem definable_avoid (hT : T ∈ V) : Definable2 V (Avoid T) := by
  have h : Definable2 V fun c u ↦ ∀ s ∈ V, ∀ v ∈ V, ∀ n ∈ V, ZFSet.pair v n ∈ u →
    ZFSet.pair s v ∈ T → ¬ ZFSet.pair s n ∈ c := by tvdef
  exact h.of_iff fun ρ hρ ↦ ⟨fun h s v n hn hs ↦ h s (fst_mem hT hs) v (snd_mem hT hs) n
    (snd_mem (hρ 1) hn) hn hs, fun h s _ v _ n _ ↦ h s v n⟩

theorem definable_kills (hT : T ∈ V) : Definable2 V (Kills T) := by
  have h : Definable2 V fun G u ↦ ∃ r ∈ G, ∃ v ∈ V, ∃ n ∈ V, ZFSet.pair v n ∈ u ∧ LeT T r v := by
    tvdef [definable_leT hT]
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨r, hr, v, _, n, _, h⟩ ↦ ⟨r, hr, v, n, h⟩,
    fun ⟨r, hr, v, n, h⟩ ↦ ⟨r, hr, v, fst_mem (hρ 1) h.1, n, snd_mem (hρ 1) h.1, h⟩⟩

theorem definable_colouring (hT : T ∈ V) (hA : A ∈ V) : Definable2 V (Colouring V T A) := by
  have h : Definable2 V fun c d ↦ (∀ z ∈ c, ∃ s ∈ A, ∃ n ∈ ZFSet.omega.{u}, z = ZFSet.pair s n ∧
      s ∈ d) ∧ (∀ s ∈ A, s ∈ d → ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair s n ∈ c) ∧
      (∀ s ∈ A, ∀ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair s m ∈ c →
        ZFSet.pair s n ∈ c → m = n) ∧
      (∀ s ∈ A, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair s n ∈ c → Fre T c s n) ∧
      ∀ t ∈ aleph1In V, ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ∈ n ∧ Fre T c t n := by
    tvdef [definable_fre hT]
  exact h.of_iff fun _ _ ↦ ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2⟩,
    fun h ↦ ⟨h.pairs, h.total, h.unique, h.inj, h.free⟩⟩

theorem definable_keeps (hT : T ∈ V) (hA : A ∈ V) : Definable3 V (Keeps V T A) := by
  have hF := fin_mem hA
  have hD := dem_mem (V := V)
  unfold Keeps Often
  tvdef [definable_kills hT, definable_avoid hT]

end Definability

end TopologyByExample.Forcing.SealingTree
