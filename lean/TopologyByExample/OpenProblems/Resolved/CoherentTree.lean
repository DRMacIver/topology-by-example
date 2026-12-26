/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.OpenProblems.Resolved.CoherentFinite

/-!
# Closures in regular pseudoradial spaces

Arhangel'skii asks whether in a regular pseudoradial space the closure of a set `A` has at most
`2 ^ |A|` points. We show that the answer is negative if `2 ^ ℵ₁ > 𝔠`, in particular under the
continuum hypothesis. Dow and Juhász (*On the cardinality of separable pseudoradial spaces*,
arXiv:2012.02751) proved this under the weaker hypothesis `𝔠 ≤ ℵ₂`; the space here is different.

The points of the space are the elements of a countable set, which are isolated, the nodes `t` of
the tree of 0-1-sequences of countable length, and its branches of length `ω₁`. Finite subsets of
the countable ordinals which cohere in the sense of Todorcevic give an isolated point `(n, c n t)`
for each `n` and `t`. The point `t` is the limit of this sequence. A neighbourhood of a branch `x`
contains, for some countable `α`, all nodes and branches which extend the restriction of `x` to `α`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CoherentTree

open CoherentFinite

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The 0-1-sequences of countable length, extended by zero. -/
@[ext] structure Node where
  /-- The length. -/
  len : Ω₁
  /-- The sequence. -/
  val : Ω₁ → Bool
  off : ∀ ξ, len ≤ ξ → val ξ = false

/-- The points of the space. -/
inductive Pt where
  /-- The isolated points. -/
  | iso (n : ℕ) (h : Finset (ℕ × Bool)) : Pt
  /-- The nodes of the tree. -/
  | node (t : Node) : Pt
  /-- The branches of length `ω₁`. -/
  | br (x : Ω₁ → Bool) : Pt

/-- The restriction of a branch. -/
def restr (x : Ω₁ → Bool) (α : Ω₁) : Node where
  len := α
  val ξ := if ξ < α then x ξ else false
  off _ h := ite_eq_right (not_lt.2 h)

theorem restr_val {x : Ω₁ → Bool} {α ξ : Ω₁} (h : ξ < α) : (restr x α).val ξ = x ξ :=
  ite_eq_left h

/-- The code of the restriction of a node to the `n`-th finite set. -/
def code (F : Ω₁ → ℕ → Finset Ω₁) (t : Node) (n : ℕ) : Finset (ℕ × Bool) :=
  ((F t.len n).erase t.len).image fun ξ ↦ ((F ξ n).card, t.val ξ)

/-- The point is above the node `s`. -/
def Sub (F : Ω₁ → ℕ → Finset Ω₁) (s : Node) : Pt → Prop
  | .iso n h => code F s n ⊆ h
  | .node t => s.len ≤ t.len ∧ ∀ ξ < s.len, s.val ξ = t.val ξ
  | .br x => ∀ ξ < s.len, s.val ξ = x ξ

/-- The points which are not isolated. -/
def Tip (p : Pt) : Prop := ∀ n h, p ≠ .iso n h

variable {F : Ω₁ → ℕ → Finset Ω₁}

theorem Sub.antisymm {s t : Node} (h : Sub F s (.node t)) (h' : Sub F t (.node s)) : s = t := by
  have h1 : s.len = t.len := le_antisymm h.1 h'.1
  refine Node.ext h1 (funext fun ξ ↦ ?_)
  by_cases hξ : ξ < s.len
  · exact h.2 ξ hξ
  · rw [s.off ξ (not_lt.1 hξ), t.off ξ (h1 ▸ not_lt.1 hξ)]

theorem Sub.mono {s t : Node} {p : Pt} (hp : Tip p) (h : Sub F s (.node t)) (h' : Sub F t p) :
    Sub F s p := by
  cases p with
  | iso n c => exact (hp n c rfl).elim
  | node u => exact ⟨h.1.trans h'.1, fun ξ hξ ↦ (h.2 ξ hξ).trans (h'.2 ξ (hξ.trans_le h.1))⟩
  | br x => exact fun ξ hξ ↦ (h.2 ξ hξ).trans (h' ξ (hξ.trans_le h.1))

theorem sub_restr {x : Ω₁ → Bool} {α β : Ω₁} (h : α ≤ β) :
    Sub F (restr x α) (.node (restr x β)) :=
  ⟨h, fun _ hξ ↦ (restr_val hξ).trans (restr_val (hξ.trans_le h)).symm⟩

section Codes

variable (hF : ∀ α, Good F α)
include hF

theorem finite_of_sub {s t : Node} (h : Sub F s (.node t)) :
    {n | ¬ code F s n ⊆ code F t n}.Finite := by
  rcases h.1.eq_or_lt with h1 | h1
  · obtain rfl := h.antisymm ⟨h1.ge, fun ξ hξ ↦ (h.2 ξ (h1.symm ▸ hξ)).symm⟩
    simp
  obtain ⟨N, hN⟩ := (hF t.len).exists_mem _ h1.le
  refine (finite_lt_nat N).subset fun n hn ↦ mem_ofPred_eq ▸ not_le.1 fun hNn ↦ hn fun c hc ↦ ?_
  obtain ⟨ξ, hξ, rfl⟩ := Finset.mem_image.1 hc
  obtain ⟨hξs, hξF⟩ := Finset.mem_erase.1 hξ
  have h2 := ((hF t.len).coherent n _ ((hF t.len).mono N n hNn hN) ξ).1 hξF
  have h3 : ξ < s.len := h2.2.lt_of_ne hξs
  exact Finset.mem_image.2 ⟨ξ, Finset.mem_erase.2 ⟨(h3.trans h1).ne, h2.1⟩, by rw [h.2 ξ h3]⟩

private theorem card_lt {α ξ η : Ω₁} {n : ℕ} (hξ : ξ ∈ F α n) (hη : η ∈ F α n) (h : ξ < η) :
    (F ξ n).card < (F η n).card := by
  refine Finset.card_lt_card (Finset.ssubset_iff_subset_ne.2 ⟨fun ζ hζ ↦ ?_, fun h1 ↦ ?_⟩)
  · obtain ⟨h1, h2⟩ := ((hF α).coherent n ξ hξ ζ).1 hζ
    exact ((hF α).coherent n η hη ζ).2 ⟨h1, h2.trans h.le⟩
  · exact not_le.2 h ((hF ξ).le n η (h1 ▸ (hF η).self_mem n))

private theorem eq_of_card {α ξ η : Ω₁} {n : ℕ} (hξ : ξ ∈ F α n) (hη : η ∈ F α n)
    (h : (F ξ n).card = (F η n).card) : ξ = η := by
  rcases lt_trichotomy ξ η with h1 | h1 | h1
  · exact ((card_lt hF hξ hη h1).ne h).elim
  · exact h1
  · exact ((card_lt hF hη hξ h1).ne' h).elim

theorem finite_of_not_sub {s t : Node} (h : ¬ Sub F s (.node t)) :
    {n | code F s n ⊆ code F t n}.Finite := by
  obtain ⟨γ, hγs, hγt, hγ⟩ : ∃ γ < s.len, γ ≤ t.len ∧ (γ = t.len ∨ s.val γ ≠ t.val γ) := by
    by_cases h1 : s.len ≤ t.len
    · obtain ⟨γ, hγ, hne⟩ : ∃ γ < s.len, s.val γ ≠ t.val γ := by
        by_contra! h2
        exact h ⟨h1, h2⟩
      exact ⟨γ, hγ, hγ.le.trans h1, Or.inr hne⟩
    · exact ⟨t.len, not_le.1 h1, le_rfl, Or.inl rfl⟩
  obtain ⟨N, hN⟩ := (hF s.len).exists_mem γ hγs.le
  obtain ⟨M, hM⟩ := (hF t.len).exists_mem γ hγt
  refine (finite_lt_nat (max N M)).subset fun n hn ↦ mem_ofPred_eq ▸ not_le.1 fun hNn ↦ ?_
  have h1 := (hF s.len).mono N n ((le_max_left _ _).trans hNn) hN
  have h2 := (hF t.len).mono M n ((le_max_right _ _).trans hNn) hM
  obtain ⟨ξ, hξ, he⟩ := Finset.mem_image.1
    (hn (Finset.mem_image_of_mem _ (Finset.mem_erase.2 ⟨hγs.ne, h1⟩)))
  obtain ⟨hξt, hξF⟩ := Finset.mem_erase.1 hξ
  obtain rfl := eq_of_card hF hξF h2 (congrArg Prod.fst he)
  rcases hγ with rfl | hγ
  · exact hξt rfl
  · exact hγ (congrArg Prod.snd he).symm

end Codes

/-! ### The space -/

/-- The space. -/
def X (_ : Ω₁ → ℕ → Finset Ω₁) : Type := Pt

/-- The sequence of isolated points which converges to a node. -/
def seq (F : Ω₁ → ℕ → Finset Ω₁) (t : Node) (n : ℕ) : X F := Pt.iso n (code F t n)

/-- The open sets. -/
def IsOpenSet (F : Ω₁ → ℕ → Finset Ω₁) (U : Set (X F)) : Prop :=
  (∀ t : Node, (Pt.node t : X F) ∈ U → {n | seq F t n ∉ U}.Finite) ∧
    ∀ x : Ω₁ → Bool, (Pt.br x : X F) ∈ U →
      ∃ α, ∀ p : Pt, Tip p → Sub F (restr x α) p → (p : X F) ∈ U

instance (F : Ω₁ → ℕ → Finset Ω₁) : TopologicalSpace (X F) where
  IsOpen := IsOpenSet F
  isOpen_univ := ⟨fun t _ ↦ by simp, fun _ _ ↦ ⟨Classical.arbitrary _, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun t ht ↦ ((hU.1 t ht.1).union (hV.1 t ht.2)).subset fun n hn ↦ ?_, fun x hx ↦ ?_⟩
    · by_cases h : seq F t n ∈ U
      · exact Or.inr fun h' ↦ hn ⟨h, h'⟩
      · exact Or.inl h
    · obtain ⟨α, hα⟩ := hU.2 x hx.1
      obtain ⟨β, hβ⟩ := hV.2 x hx.2
      exact ⟨max α β, fun p hp h ↦ ⟨hα p hp ((sub_restr (le_max_left _ _)).mono hp h),
        hβ p hp ((sub_restr (le_max_right _ _)).mono hp h)⟩⟩
  isOpen_sUnion 𝒰 h𝒰 := by
    refine ⟨fun t ⟨U, hU, ht⟩ ↦ ((h𝒰 U hU).1 t ht).subset fun n hn h ↦ hn ⟨U, hU, h⟩,
      fun x ⟨U, hU, hx⟩ ↦ ?_⟩
    obtain ⟨α, hα⟩ := (h𝒰 U hU).2 x hx
    exact ⟨α, fun p hp h ↦ ⟨U, hU, hα p hp h⟩⟩

theorem isOpen_iff {U : Set (X F)} : IsOpen U ↔ IsOpenSet F U := Iff.rfl

theorem seq_injective (t : Node) : Function.Injective (seq F t) := fun m n h ↦ by
  injection h

/-- The points above a node which are not isolated points in a given closed set. -/
def cone (F : Ω₁ → ℕ → Finset Ω₁) (s : Node) (C : Set (X F)) : Set (X F) :=
  {p | Sub F s (p : Pt) ∧ (Tip (p : Pt) ∨ p ∉ C)}

/-- A node together with the points of its sequence which are not in a given closed set. -/
def tail (F : Ω₁ → ℕ → Finset Ω₁) (t : Node) (C : Set (X F)) : Set (X F) :=
  insert (Pt.node t : Pt) {p | p ∉ C ∧ ∃ n, p = seq F t n}

section Clopen

variable (hF : ∀ α, Good F α)
include hF

theorem isClopen_cone {s : Node} {C : Set (X F)} (hC : IsClosed C)
    (hsC : ∀ p : Pt, Tip p → Sub F s p → (p : X F) ∉ C) : IsClopen (cone F s C) := by
  constructor
  · refine isOpen_compl_iff.1 ⟨fun t ht ↦ ?_, fun x hx ↦ ⟨s.len, fun p hp hsp hpC ↦ hx ?_⟩⟩
    · refine (finite_of_not_sub hF (s := s) (t := t) fun h ↦ ht ⟨h, Or.inl ?_⟩).subset
        fun n hn ↦ (not_not.1 hn).1
      exact fun _ _ h ↦ by cases h
    · refine ⟨fun ξ hξ ↦ ?_, Or.inl fun _ _ h ↦ by cases h⟩
      have h1 := hpC.1
      cases p with
      | iso n c => exact (hp n c rfl).elim
      | node u => exact (h1.2 ξ hξ).trans ((hsp.2 ξ hξ).symm.trans (restr_val hξ))
      | br y => exact (h1 ξ hξ).trans ((hsp ξ hξ).symm.trans (restr_val hξ))
  · refine ⟨fun t ht ↦ ?_, fun x hx ↦ ⟨s.len, fun p hp hsp ↦ ⟨?_, Or.inl hp⟩⟩⟩
    · have h1 : (Pt.node t : X F) ∈ Cᶜ := hsC _ (fun _ _ h ↦ by cases h) ht.1
      refine ((finite_of_sub hF ht.1).union (hC.isOpen_compl.1 t h1)).subset fun n hn ↦ ?_
      by_cases h2 : seq F t n ∈ Cᶜ
      · exact Or.inl fun h3 ↦ hn ⟨h3, Or.inr h2⟩
      · exact Or.inr h2
    · refine Sub.mono (t := restr x s.len) hp ⟨le_rfl, fun ξ hξ ↦ ?_⟩ hsp
      exact (hx.1 ξ hξ).trans (restr_val hξ).symm

theorem isClopen_tail {t : Node} {C : Set (X F)} (hC : IsClosed C)
    (htC : (Pt.node t : X F) ∉ C) : IsClopen (tail F t C) := by
  constructor
  · refine isOpen_compl_iff.1 ⟨fun u hu ↦ ?_, fun x hx ↦ ?_⟩
    · have h1 : u ≠ t := fun h ↦ hu (Or.inl (h ▸ rfl))
      have h2 : {n | code F u n = code F t n}.Finite := by
        by_cases h : Sub F u (.node t)
        · exact (finite_of_not_sub hF fun h' ↦ h1 (h.antisymm h')).subset fun n hn ↦ hn.ge
        · exact (finite_of_not_sub hF h).subset fun n hn ↦ hn.le
      refine h2.subset fun n hn ↦ ?_
      rcases not_not.1 hn with h | ⟨-, m, h⟩
      · cases h
      · injection h with h3 h4
        subst h3
        exact h4
    · obtain ⟨α, hα⟩ := exists_gt t.len
      refine ⟨α, fun p hp hsp ↦ ?_⟩
      rintro (rfl | ⟨-, m, rfl⟩)
      · exact not_le.2 hα hsp.1
      · exact hp _ _ rfl
  · refine ⟨fun u hu ↦ ?_, fun x hx ↦ ?_⟩
    · obtain rfl : u = t := by
        rcases hu with h | ⟨-, m, h⟩
        · injection h
        · cases h
      exact (hC.isOpen_compl.1 u htC).subset fun n hn h ↦ hn (Or.inr ⟨h, n, rfl⟩)
    · rcases hx with h | ⟨-, m, h⟩ <;> cases h

omit hF in
theorem t1Space (F : Ω₁ → ℕ → Finset Ω₁) : T1Space (X F) := by
  refine ⟨fun y ↦ isOpen_compl_iff.1 ⟨fun t ht ↦ ?_, fun x hx ↦ ?_⟩⟩
  · refine Set.Subsingleton.finite fun m hm n hn ↦ seq_injective (F := F) t ?_
    exact (not_not.1 hm : _ = y).trans (not_not.1 hn : _ = y).symm
  · cases y with
    | iso n c => exact ⟨Classical.arbitrary _, fun p hp _ h ↦ hp n c h⟩
    | node t =>
      obtain ⟨α, hα⟩ := exists_gt t.len
      refine ⟨α, fun p hp hsp h ↦ ?_⟩
      obtain rfl : p = .node t := h
      exact not_le.2 hα hsp.1
    | br z =>
      obtain ⟨ξ, hξ⟩ : ∃ ξ, x ξ ≠ z ξ := by
        by_contra! h
        exact hx (congrArg Pt.br (funext h))
      obtain ⟨α, hα⟩ := exists_gt ξ
      refine ⟨α, fun p hp hsp h ↦ hξ ?_⟩
      obtain rfl : p = .br z := h
      exact (restr_val hα).symm.trans (hsp ξ hα)

omit hF in
theorem isOpen_iso (n : ℕ) (c : Finset (ℕ × Bool)) : IsOpen ({Pt.iso n c} : Set (X F)) :=
  isOpen_iff.2 ⟨fun _ ht ↦ (by cases ht), fun _ hx ↦ (by cases hx)⟩

theorem regularSpace : RegularSpace (X F) := by
  have := t1Space F
  refine .of_exists_mem_nhds_isClosed_subset fun y V hV ↦ ?_
  obtain ⟨U, hUV, hU, hy⟩ := mem_nhds_iff.1 hV
  suffices h : ∃ W, IsClopen W ∧ y ∈ W ∧ W ⊆ U by
    obtain ⟨W, hW, hyW, hWU⟩ := h
    exact ⟨W, hW.isOpen.mem_nhds hyW, hW.isClosed, hWU.trans hUV⟩
  cases y with
  | iso n c =>
    exact ⟨{Pt.iso n c}, ⟨isClosed_singleton, isOpen_iso n c⟩, rfl, singleton_subset_iff.2 hy⟩
  | node t =>
    refine ⟨tail F t Uᶜ, isClopen_tail hF hU.isClosed_compl fun h ↦ h hy, Or.inl rfl, ?_⟩
    rintro p (rfl | ⟨h, -⟩)
    · exact hy
    · exact not_not.1 h
  | br x =>
    obtain ⟨α, hα⟩ := hU.2 x hy
    refine ⟨cone F (restr x α) Uᶜ, isClopen_cone hF hU.isClosed_compl fun p hp h h' ↦
      h' (hα p hp h), ⟨fun ξ hξ ↦ restr_val hξ, Or.inl fun _ _ h ↦ by cases h⟩, ?_⟩
    rintro p ⟨h, h' | h'⟩
    · exact hα p h' h
    · exact not_not.1 h'

end Clopen

private theorem mem_of_net {S : Set (X F)} (hS : IsRadiallyClosed S) {I : Type} [Nonempty I]
    [LinearOrder I] [WellFoundedLT I] {f : I → X F} (hf : ∀ i, f i ∈ S) {y : X F}
    (h : Tendsto f atTop (𝓝 y)) : y ∈ S := by
  obtain ⟨S', h1, h2, h3, h4, h5⟩ := exists_wellOrdered_subset_of_net hf h
  exact hS S' h1 h2 h3 y h4 h5

theorem tendsto_seq (t : Node) : Tendsto (seq F t) atTop (𝓝 (Pt.node t : X F)) := by
  refine tendsto_nhds.2 fun U hU ht ↦ ?_
  rw [← Nat.cofinite_eq_atTop]
  exact hU.1 t ht

theorem isPseudoradialSpace (F : Ω₁ → ℕ → Finset Ω₁) : IsPseudoradialSpace (X F) := by
  refine fun S hS ↦ isOpen_compl_iff.1 ⟨fun t ht ↦ ?_, fun x hx ↦ ?_⟩
  · by_contra h
    let e := Set.Infinite.natEmbedding _ h
    refine ht (mem_of_net hS (f := fun k ↦ seq F t (e k)) (fun k ↦ not_not.1 (e k).property) ?_)
    refine (tendsto_seq t).comp ?_
    rw [← Nat.cofinite_eq_atTop]
    exact (Subtype.val_injective.comp e.injective).tendsto_cofinite
  · by_contra! h
    choose f hf hfs hfS using h
    refine hx (mem_of_net hS (f := f) (fun α ↦ not_not.1 (hfS α)) ?_)
    refine tendsto_nhds.2 fun U hU hxU ↦ ?_
    obtain ⟨α, hα⟩ := hU.2 x hxU
    filter_upwards [eventually_ge_atTop α] with β hβ
    exact hα _ (hf β) ((sub_restr hβ).mono (hf β) (hfs β))

/-- The set of isolated points. -/
def isolated (F : Ω₁ → ℕ → Finset Ω₁) : Set (X F) := range fun q : ℕ × Finset (ℕ × Bool) ↦
  (Pt.iso q.1 q.2 : Pt)

theorem closure_isolated (F : Ω₁ → ℕ → Finset Ω₁) : closure (isolated F) = univ := by
  have h1 (t : Node) : (Pt.node t : X F) ∈ closure (isolated F) :=
    mem_closure_of_tendsto (X := X F) (tendsto_seq t) (Eventually.of_forall fun n ↦ ⟨(n, _), rfl⟩)
  refine eq_univ_of_forall fun p ↦ ?_
  cases p with
  | iso n c => exact subset_closure ⟨(n, c), rfl⟩
  | node t => exact h1 t
  | br x =>
    refine (mem_closure_iff (X := X F)).2 fun U hU hx ↦ ?_
    obtain ⟨α, hα⟩ := hU.2 x hx
    exact (mem_closure_iff (X := X F)).1 (h1 (restr x α)) U hU
      (hα _ (fun _ _ h ↦ by cases h) (sub_restr le_rfl))

/-- If `2 ^ ℵ₁ > 𝔠`, closures in regular pseudoradial spaces can be large. -/
theorem not_op3670_of_lt (h : 𝔠 < 2 ^ (ℵ₁ : Cardinal.{0})) :
    ¬ PearlTopologyProceedings2.ArhangelskiiS13P4RegularPseudoradialClosureBound := by
  intro hP
  obtain ⟨F, hF⟩ := exists_good
  have h1 := hP (X F) (regularSpace hF) (t1Space F) (isPseudoradialSpace F) (isolated F)
  rw [closure_isolated, Cardinal.mk_univ] at h1
  have h2 : (2 : Cardinal.{0}) ^ #(isolated F) ≤ 𝔠 := by
    rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left two_ne_zero (countable_range _).le_aleph0
  have h3 : (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) ≤ #(X F) := by
    have h4 : #(Ω₁ → Bool) ≤ #(X F) := Cardinal.mk_le_of_injective (f := Pt.br) fun x y h ↦ by
      injection h
    have h5 : #Ω₁ = ℵ₁ := by
      change #(RudinDowker.Index 0) = ℵ₁
      rw [RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
    rwa [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool, h5] at h4
  exact not_lt.2 (h3.trans (h1.trans h2)) h

/-- TBE-OP-3670: under the continuum hypothesis there is a separable regular pseudoradial space with
more than `𝔠` points. -/
theorem not_op3670_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ PearlTopologyProceedings2.ArhangelskiiS13P4RegularPseudoradialClosureBound :=
  not_op3670_of_lt (hCH ▸ Cardinal.cantor _)

end TopologyByExample.OpenProblems.Resolved.CoherentTree
