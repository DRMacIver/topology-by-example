/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.TwoSteps
public import TopologyByExample.Forcing.PnRows.SetNames
public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.HechlerSouslin.Traces
import all TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.CoherentTree.Poset
import all TopologyByExample.Forcing.HechlerIteration.Poset

/-!
# Souslin orders on the first uncountable ordinal and orders which destroy them

A Souslin order is a tree order on `ω₁` which refines the order of the ordinals, without uncountable
chains or antichains, in which each element has arbitrarily large successors. We consider two
partial orders on `ω₁` with the countable chain condition: the reverse of the tree order, and the
finite partial colourings of an uncountable set of nodes for which comparable nodes have different
colours. After forcing with one of them the order is no longer a Souslin order.

* `IsSouslinOrder`: Souslin orders, as a first-order property.
* `AddsBranch`, `AddsColouring`: a partial order adds an uncountable chain, or a colouring of an
  uncountable set with countably many colours for which comparable elements have different colours.
* `isCccOrder_branch`, `isCccOrder_special`: the two partial orders have the countable chain
  condition.
* `not_isSouslinOrder_of_adds`: no Souslin order remains.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs CoherentTree HechlerSouslin PartitionPromise

/-- The relation `S` is a Souslin order on the ordinal `O` in the model `T`. -/
structure IsSouslinOrder (T : Set ZFSet.{u}) (O S : ZFSet.{u}) : Prop where
  /-- The relation refines the order of the ordinals. -/
  lt : ∀ z ∈ S, ∃ x ∈ O, ∃ y ∈ O, z = ZFSet.pair x y ∧ x ∈ y
  /-- The relation is transitive. -/
  trans : ∀ x ∈ O, ∀ y ∈ O, ∀ z ∈ O, ZFSet.pair x y ∈ S → ZFSet.pair y z ∈ S → ZFSet.pair x z ∈ S
  /-- Predecessors of the same element are comparable. -/
  pred : ∀ x ∈ O, ∀ y ∈ O, ∀ z ∈ O, ZFSet.pair x z ∈ S → ZFSet.pair y z ∈ S → x ∈ y →
    ZFSet.pair x y ∈ S
  /-- Each element has arbitrarily large successors. -/
  above : ∀ x ∈ O, ∀ γ ∈ O, ∃ y ∈ O, γ ∈ y ∧ ZFSet.pair x y ∈ S
  /-- Unbounded sets are not chains. -/
  chain : ∀ A ∈ T, A ⊆ O → (∀ γ ∈ O, ∃ x ∈ A, γ ∈ x) →
    ∃ x ∈ A, ∃ y ∈ A, x ∈ y ∧ ZFSet.pair x y ∉ S
  /-- Unbounded sets are not antichains. -/
  antichain : ∀ A ∈ T, A ⊆ O → (∀ γ ∈ O, ∃ x ∈ A, γ ∈ x) → ∃ x ∈ A, ∃ y ∈ A, ZFSet.pair x y ∈ S

/-- The order `R` on `O` adds an unbounded chain of `S`: the set `X` says which conditions put an
ordinal into the chain. -/
@[expose] def AddsBranch (T : Set ZFSet.{u}) (O R S : ZFSet.{u}) : Prop :=
  ∃ X ∈ T, (∀ γ ∈ O, ∀ ξ ∈ O, ∃ ζ ∈ O, ZFSet.pair ζ ξ ∈ R ∧ ∃ x ∈ O, γ ∈ x ∧ ZFSet.pair ζ x ∈ X) ∧
    ∀ ξ ∈ O, ∀ ξ' ∈ O, ∀ x ∈ O, ∀ y ∈ O, ZFSet.pair ξ x ∈ X → ZFSet.pair ξ' y ∈ X → x ∈ y →
      Meets O R ξ ξ' → ZFSet.pair x y ∈ S

/-- The order `R` on `O` adds a colouring of an unbounded set `E` with countably many colours such
that comparable elements have different colours: the set `X` says which conditions give the colour
`n` to `x`. -/
@[expose] def AddsColouring (T : Set ZFSet.{u}) (O R S : ZFSet.{u}) : Prop :=
  ∃ E ∈ T, ∃ X ∈ T, (E ⊆ O ∧ ∀ γ ∈ O, ∃ x ∈ E, γ ∈ x) ∧ ∃ δ ∈ O,
    (∀ x ∈ E, ∀ ξ ∈ O, ∃ ζ ∈ O, ZFSet.pair ζ ξ ∈ R ∧ ∃ n ∈ δ, Tr X ζ x n) ∧
      ∀ ξ ∈ O, ∀ ξ' ∈ O, ∀ x ∈ O, ∀ y ∈ O, ∀ n ∈ δ, Tr X ξ x n → Tr X ξ' y n →
        Meets O R ξ ξ' → ZFSet.pair x y ∉ S

/-- An order on `ω₁` which destroys the given relation if it is a Souslin order, and which has
countable traces. The entries of `ρ` are the order, the relation and `ω₁`. -/
@[expose] def Destroys (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  CountableTraces (ρ 2) (ρ 0) ∧ (IsSouslinOrder T (ρ 2) (ρ 1) →
    AddsBranch T (ρ 2) (ρ 0) (ρ 1) ∨ AddsColouring T (ρ 2) (ρ 0) (ρ 1))

private theorem delta0_triple (i x p e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Tr (ρ i) (ρ x) (ρ p) (ρ e)) :=
  (PureDelta0.bex_ran i ((PureDelta0.isPair (p + 1) (e + 1) 0).and
    (PureDelta0.pair_mem (x + 1) 0 (i + 1)))).of_iff fun ρ ↦
      ⟨fun ⟨q, _, he, h⟩ ↦ by
        simp only [envCons_zero, envCons_succ] at he h
        rwa [he] at h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩

private theorem delta0_unbounded (A O : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ A ⊆ ρ O ∧ ∀ γ ∈ ρ O, ∃ x ∈ ρ A, γ ∈ x) :=
  (PureDelta0.subset A O).and (.ball O (.bex (A + 1) (.mem 1 0)))

/-- To be a Souslin order is a first-order property. -/
theorem pureFormula_isSouslinOrder (O S : ℕ) :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ IsSouslinOrder T (ρ O) (ρ S) := by
  have h1 := PureDelta0.ball.{u} S (.bex (O + 1) (.bex (O + 2)
    ((PureDelta0.isPair 1 0 2).and (.mem 1 0))))
  have h2 := PureDelta0.ball.{u} O (.ball (O + 1) (.ball (O + 2)
    ((PureDelta0.pair_mem 2 1 (S + 3)).imp ((PureDelta0.pair_mem 1 0 (S + 3)).imp
      (PureDelta0.pair_mem 2 0 (S + 3))))))
  have h3 := PureDelta0.ball.{u} O (.ball (O + 1) (.ball (O + 2)
    ((PureDelta0.pair_mem 2 0 (S + 3)).imp ((PureDelta0.pair_mem 1 0 (S + 3)).imp
      ((PureDelta0.mem 2 1).imp (PureDelta0.pair_mem 2 1 (S + 3)))))))
  have h4 := PureDelta0.ball.{u} O (.ball (O + 1) (.bex (O + 2)
    ((PureDelta0.mem 1 0).and (PureDelta0.pair_mem 2 0 (S + 3)))))
  have h5 := ((delta0_unbounded.{u} 0 (O + 1)).imp (.bex 0 (.bex 1
    ((PureDelta0.mem 1 0).and (PureDelta0.pair_mem 1 0 (S + 3)).not)))).toPureFormula.all
  have h6 := ((delta0_unbounded.{u} 0 (O + 1)).imp (.bex 0 (.bex 1
    (PureDelta0.pair_mem 1 0 (S + 3))))).toPureFormula.all
  exact (h1.toPureFormula.and (h2.toPureFormula.and (h3.toPureFormula.and
    (h4.toPureFormula.and (h5.and h6))))).of_iff fun _ _ _ _ ↦
      ⟨fun ⟨a, b, c, d, e, f⟩ ↦ ⟨a, b, c, d, fun A h h1 h2 ↦ e A h ⟨h1, h2⟩,
        fun A h h1 h2 ↦ f A h ⟨h1, h2⟩⟩,
        fun ⟨a, b, c, d, e, f⟩ ↦ ⟨a, b, c, d, fun A h h1 ↦ e A h h1.1 h1.2,
          fun A h h1 ↦ f A h h1.1 h1.2⟩⟩

/-- To destroy a Souslin order is a first-order property. -/
theorem pureFormula_destroys : PureFormula.{u} Destroys := by
  have hb := (((PureDelta0.ball.{u} 3 (.ball 4 (.bex 5 ((PureDelta0.pair_mem 0 1 4).and
    (.bex 6 ((PureDelta0.mem 3 0).and (PureDelta0.pair_mem 1 0 4))))))).and
      (.ball 3 (.ball 4 (.ball 5 (.ball 6 ((PureDelta0.pair_mem 3 1 4).imp
        ((PureDelta0.pair_mem 2 0 4).imp ((PureDelta0.mem 1 0).imp
          ((pureDelta0_meets 7 5 3 2).imp (PureDelta0.pair_mem 1 0 6)))))))))).toPureFormula).ex
  have hc := ((delta0_unbounded.{u} 1 4).and (.bex 4 ((PureDelta0.ball 2 (.ball 6 (.bex 7
    ((PureDelta0.pair_mem 0 1 6).and (.bex 3 (delta0_triple 5 1 3 0)))))).and
      (.ball 5 (.ball 6 (.ball 7 (.ball 8 (.ball 4 ((delta0_triple 6 4 2 0).imp
        ((delta0_triple 6 3 1 0).imp ((pureDelta0_meets 10 8 4 3).imp
          (PureDelta0.pair_mem 2 1 9).not)))))))))) ).toPureFormula.ex.ex
  exact ((pureDelta0_countableTraces 2 0).toPureFormula.and
    ((pureFormula_isSouslinOrder 2 1).imp (hb.or hc))).of_iff fun _ _ _ _ ↦ Iff.rfl

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S R E ρ : ZFSet.{u}}

/-- Members of a related pair. -/
theorem IsSouslinOrder.mem {T : Set ZFSet.{u}} {O x y : ZFSet.{u}} (h : IsSouslinOrder T O S)
    (hxy : ZFSet.pair x y ∈ S) : x ∈ O ∧ y ∈ O ∧ x ∈ y := by
  obtain ⟨x', hx, y', hy, he, h⟩ := h.lt _ hxy
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hx, hy, h⟩

/-- A Souslin order is a tree order. -/
theorem IsSouslinOrder.isTreeOrder (h : IsSouslinOrder N (aleph1In N) S) : IsTreeOrder N S :=
  ⟨fun _ _ hxy ↦ ⟨(h.mem hxy).2.2, (h.mem hxy).2.1⟩, fun x y z hxy hyz ↦
    h.trans x (h.mem hxy).1 y (h.mem hxy).2.1 z (h.mem hyz).2.1 hxy hyz, fun x y z hxz hyz hxy ↦
      h.pred x (h.mem hxz).1 y (h.mem hyz).1 z (h.mem hxz).2.1 hxz hyz hxy⟩

/-- Chains of a Souslin order are countable. -/
theorem IsSouslinOrder.countable_chain (h : IsSouslinOrder N (aleph1In N) S) {C : ZFSet.{u}}
    (hC : C ∈ N) (hCO : C ⊆ aleph1In N)
    (hc : ∀ x ∈ C, ∀ y ∈ C, x ∈ y → ZFSet.pair x y ∈ S) : IsCountableIn N C := by
  by_contra hn
  obtain ⟨x, hx, y, hy, hxy, h'⟩ := h.chain C hC hCO (isCofinal_of_uncountable hC hCO hn)
  exact h' (hc x hx y hy hxy)

/-- Antichains of a Souslin order are countable. -/
theorem IsSouslinOrder.countable_antichain (h : IsSouslinOrder N (aleph1In N) S) {C : ZFSet.{u}}
    (hC : C ∈ N) (hCO : C ⊆ aleph1In N) (hc : ∀ x ∈ C, ∀ y ∈ C, ZFSet.pair x y ∉ S) :
    IsCountableIn N C := by
  by_contra hn
  obtain ⟨x, hx, y, hy, h'⟩ := h.antichain C hC hCO (isCofinal_of_uncountable hC hCO hn)
  exact hc x hx y hy h'

/-! ### The tree with the reverse order -/

/-- The reverse of a Souslin order, with `∅` as an additional greatest element, has the countable
chain condition. -/
theorem isCccOrder_branch (h : IsSouslinOrder N (aleph1In N) S)
    (hR : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ZFSet.pair ξ η ∈ R ↔
      η = ∅ ∨ ξ = η ∨ ZFSet.pair η ξ ∈ S) (hRO : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) :
    Book.IsCccOrder N (aleph1In N) R := by
  have h0 : ∅ ∈ aleph1In N := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  refine ⟨fun ξ hξ ↦ (hR ξ hξ ξ hξ).mpr (.inr (.inl rfl)), fun ξ hξ ↦ (hR ξ hξ ∅ h0).mpr (.inl rfl),
    fun ξ η ζ h1 h2 ↦ ?_, fun A hA hAO ha ↦ h.countable_antichain hA hAO fun x hx y hy hxy ↦ ?_⟩
  · obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (hRO h1)
    have hζ := (ZFSet.pair_mem_prod.mp (hRO h2)).2
    refine (hR ξ hξ ζ hζ).mpr ?_
    rcases (hR ξ hξ η hη).mp h1 with rfl | rfl | h1
    · rcases (hR ∅ hη ζ hζ).mp h2 with rfl | rfl | h2
      · exact .inl rfl
      · exact .inl rfl
      · exact (ZFSet.notMem_empty _ (h.mem h2).2.2).elim
    · exact (hR ξ hξ ζ hζ).mp h2
    · rcases (hR η hη ζ hζ).mp h2 with rfl | rfl | h2
      · exact .inl rfl
      · exact .inr (.inr h1)
      · exact .inr (.inr (h.trans ζ hζ η hη ξ hξ h2 h1))
  · refine ha x hx y hy (fun he ↦ ZFSet.mem_irrefl y (he ▸ (h.mem hxy).2.2)) ⟨y, hAO hy,
      (hR y (hAO hy) x (hAO hx)).mpr (.inr (.inr hxy)),
      (hR y (hAO hy) y (hAO hy)).mpr (.inr (.inl rfl))⟩

/-- The reverse of a Souslin order adds an unbounded chain. -/
theorem addsBranch_branch (h : IsSouslinOrder N (aleph1In N) S)
    (hR : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ZFSet.pair ξ η ∈ R ↔
      η = ∅ ∨ ξ = η ∨ ZFSet.pair η ξ ∈ S) : AddsBranch N (aleph1In N) R S := by
  have hO := aleph1In_mem (M := N)
  have h0 : ∅ ∈ aleph1In N := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have ho := isOrdinal_aleph1In (M := N)
  let X := ZFSet.pairSep (fun ξ x ↦ x = ξ ∧ ∅ ∈ x) (aleph1In N) (aleph1In N)
  have hXm {ξ x} : ZFSet.pair ξ x ∈ X ↔ ξ ∈ aleph1In N ∧ x = ξ ∧ ∅ ∈ x := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, ha, b, _, he, h⟩ ↦ ?_, fun ⟨h1, h2, h3⟩ ↦
      ⟨ξ, h1, x, h2 ▸ h1, rfl, h2, h3⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, h⟩
  refine ⟨X, pairSep_mem (by zfdef) hO hO, fun γ hγ ξ hξ ↦ ?_,
    fun ξ hξ ξ' hξ' x hx y hy h1 h2 hxy hm ↦ ?_⟩
  · obtain ⟨y, hy, hγy, hξy⟩ := h.above ξ hξ γ hγ
    refine ⟨y, hy, (hR y hy ξ hξ).mpr (.inr (.inr hξy)), y, hy, hγy, hXm.mpr ⟨hy, rfl, ?_⟩⟩
    rcases (ho.mem h0).mem_trichotomous (ho.mem hy) with h | h | h
    · exact h
    · exact (ZFSet.notMem_empty γ (h ▸ hγy)).elim
    · exact (ZFSet.notMem_empty _ h).elim
  · obtain ⟨-, rfl, h7⟩ := hXm.mp h1
    obtain ⟨-, rfl, h8⟩ := hXm.mp h2
    obtain ⟨ζ, hζ, h3, h4⟩ := hm
    have hne {z : ZFSet.{u}} (h : ∅ ∈ z) : z ≠ ∅ := fun he ↦ ZFSet.notMem_empty _ (he ▸ h)
    rcases ((hR ζ hζ x hx).mp h3).resolve_left (hne h7) with rfl | h3 <;>
      rcases ((hR ζ hζ y hy).mp h4).resolve_left (hne h8) with h5 | h4
    · exact (ZFSet.mem_irrefl _ (h5 ▸ hxy)).elim
    · exact (ZFSet.mem_asymm hxy (h.mem h4).2.2).elim
    · exact h5 ▸ h3
    · exact h.pred x hx y hy ζ hζ h3 h4 hxy

/-- The reverse of a Souslin order has countable traces: below a countable ordinal, an element has
the same trace as its least predecessor above this ordinal. -/
theorem countableTraces_branch (hS : S ∈ N) (h : IsSouslinOrder N (aleph1In N) S)
    (hR : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ZFSet.pair ξ η ∈ R ↔
      η = ∅ ∨ ξ = η ∨ ZFSet.pair η ξ ∈ S) : CountableTraces (aleph1In N) R := by
  intro δ hδ
  have hO := aleph1In_mem (M := N)
  have hδN := trans hO hδ
  have ho := isOrdinal_aleph1In (M := N)
  have hδo := ho.mem hδ
  -- the minimal elements which are not below `δ`
  let A := ZFSet.sep (fun x ↦ x ∉ δ ∧ ∀ y ∈ aleph1In N, ZFSet.pair y x ∈ S → y ∈ δ) (aleph1In N)
  have hA : A ∈ N := sep_mem_of_definable (by zfdef) hO
  obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hA ZFSet.sep_subset
    (h.countable_antichain hA ZFSet.sep_subset fun x hx y hy hxy ↦ by
      obtain ⟨h1, h2, -⟩ := ZFSet.mem_sep.mp hx
      exact h2 ((ZFSet.mem_sep.mp hy).2.2 x h1 hxy))
  have hu : δ ∪ γ ∈ aleph1In N := by
    rcases (hδo.mem_trichotomous (ho.mem hγ)) with h | h | h
    · have : δ ∪ γ = γ := ZFSet.ext fun z ↦ ZFSet.mem_union.trans
        ⟨fun h' ↦ h'.elim ((ho.mem hγ).isTransitive _ h ·) id, .inr⟩
      rwa [this]
    · subst h
      have : δ ∪ δ = δ := ZFSet.ext fun z ↦ ZFSet.mem_union.trans or_self_iff
      rwa [this]
    · have : δ ∪ γ = δ := ZFSet.ext fun z ↦ ZFSet.mem_union.trans
        ⟨fun h' ↦ h'.elim id (hδo.isTransitive _ h ·), .inl⟩
      rwa [this]
  refine ⟨_, hu, fun ζ hζ ↦ ?_⟩
  by_cases hζδ : ζ ∈ δ
  · exact ⟨ζ, ZFSet.mem_union.mpr (.inl hζδ), fun _ _ ↦ Iff.rfl⟩
  -- the least predecessor
  have hmin (ζ : ZFSet.{u}) : ζ ∈ aleph1In N → ζ ∉ δ → ∃ x ∈ A, x = ζ ∨ ZFSet.pair x ζ ∈ S := by
    induction ζ using ZFSet.inductionOn with
    | h ζ ih =>
      intro hζ hζδ
      by_cases h' : ∀ y ∈ aleph1In N, ZFSet.pair y ζ ∈ S → y ∈ δ
      · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, hζδ, h'⟩, .inl rfl⟩
      push Not at h'
      obtain ⟨y, hy, hyζ, hyδ⟩ := h'
      obtain ⟨x, hx, h'⟩ := ih y (h.mem hyζ).2.2 hy hyδ
      refine ⟨x, hx, .inr ?_⟩
      rcases h' with rfl | h'
      · exact hyζ
      · exact h.trans x (ZFSet.mem_sep.mp hx).1 y hy ζ hζ h' hyζ
  obtain ⟨x, hx, hxζ⟩ := hmin ζ hζ hζδ
  obtain ⟨hxO, hxδ, -⟩ := ZFSet.mem_sep.mp hx
  -- below `δ`, two elements are compatible if and only if the smaller one is a predecessor
  have key {ζ κ} (hζ : ζ ∈ aleph1In N) (hζδ : ζ ∉ δ) (hκ : κ ∈ δ) :
      Meets (aleph1In N) R κ ζ ↔ κ = ∅ ∨ ZFSet.pair κ ζ ∈ S := by
    have hκO := ho.isTransitive _ hδ hκ
    have hκζ : κ ∈ ζ := by
      rcases hδo.mem_trichotomous (ho.mem hζ) with h | h | h
      · exact (ho.mem hζ).isTransitive _ h hκ
      · exact h ▸ hκ
      · exact (hζδ h).elim
    have hζ0 : ζ ≠ ∅ := fun h ↦ ZFSet.notMem_empty κ (h ▸ hκζ)
    constructor
    · rintro ⟨r, hr, h1, h2⟩
      refine or_iff_not_imp_left.mpr fun h0 ↦ ?_
      rcases ((hR r hr κ hκO).mp h1).resolve_left h0 with rfl | h1 <;>
        rcases ((hR r hr ζ hζ).mp h2).resolve_left hζ0 with h3 | h2
      · exact (ZFSet.mem_irrefl _ (h3 ▸ hκζ)).elim
      · exact (ZFSet.mem_asymm hκζ (h.mem h2).2.2).elim
      · exact h3 ▸ h1
      · exact h.pred κ hκO ζ hζ r hr h1 h2 hκζ
    · exact fun h1 ↦ ⟨ζ, hζ, (hR ζ hζ κ hκO).mpr (h1.imp_right .inr),
        (hR ζ hζ ζ hζ).mpr (.inr (.inl rfl))⟩
  refine ⟨x, ZFSet.mem_union.mpr (.inr (hb x hx)), fun κ hκ ↦ ?_⟩
  rw [key hζ hζδ hκ, key hxO hxδ hκ]
  have hκO := ho.isTransitive _ hδ hκ
  refine or_congr_right ?_
  rcases hxζ with rfl | hxζ
  · exact Iff.rfl
  refine ⟨fun h1 ↦ h.pred κ hκO x hxO ζ hζ h1 hxζ ?_, fun h1 ↦ h.trans κ hκO x hxO ζ hζ h1 hxζ⟩
  rcases hδo.mem_trichotomous (ho.mem hxO) with h | h | h
  · exact (ho.mem hxO).isTransitive _ h hκ
  · exact h ▸ hκ
  · exact (hxδ h).elim

/-! ### The finite partial colourings -/

/-- The set `ρ` of triples `(ξ, x, n)` lists all finite relations between `O` and the natural
numbers. The number `∅` belongs to the empty relation. -/
structure IsFiniteListing (O ρ : ZFSet.{u}) : Prop where
  /-- The members are relations between the two sets. -/
  subset : ρ ⊆ ZFSet.prod O (ZFSet.prod O ZFSet.omega)
  /-- The members are finite. -/
  finite : ∀ ξ ∈ O, {a | ZFSet.pair ξ a ∈ ρ}.Finite
  /-- All finite relations are listed. -/
  surj : ∀ F : Finset ZFSet.{u}, (∀ a ∈ F, a ∈ ZFSet.prod O ZFSet.omega) →
    ∃ ξ ∈ O, ∀ a, ZFSet.pair ξ a ∈ ρ ↔ a ∈ F
  /-- The empty relation is listed first. -/
  empty : ∀ a, ZFSet.pair ∅ a ∉ ρ

/-- The relation with the number `ξ` has its domain in `E`, and elements with a common value are
incomparable. -/
@[expose] def Fits (E S ρ ξ : ZFSet.{u}) : Prop :=
  ∀ x n, Tr ρ ξ x n → x ∈ E ∧ ∀ y, Tr ρ ξ y n → ZFSet.pair x y ∉ S

/-- The order of the finite partial colourings, in terms of their numbers. The numbers which do not
belong to a colouring are equivalent to the empty colouring. -/
@[expose] def SpecialLe (E S ρ ξ η : ZFSet.{u}) : Prop :=
  Fits E S ρ η → (∀ a, ZFSet.pair η a ∉ ρ) ∨
    (Fits E S ρ ξ ∧ ∀ a, ZFSet.pair η a ∈ ρ → ZFSet.pair ξ a ∈ ρ)

/-- The finite partial colourings are the image of `ω₁` under a function in the model. -/
private theorem exists_number (hS : S ∈ N) (hE : E ∈ N) (hEO : E ⊆ aleph1In N) (hρ : ρ ∈ N)
    (hl : IsFiniteListing (aleph1In N) ρ)
    (hR : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ZFSet.pair ξ η ∈ R ↔ SpecialLe E S ρ ξ η) :
    ∃ π ∈ N, ZFSet.IsFunc (aleph1In N) (colourPoset N E S hE hS).P π ∧
      (∀ p ∈ (colourPoset N E S hE hS).P, ∃ ξ ∈ aleph1In N, apply π ξ = p) ∧
      ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ZFSet.pair ξ η ∈ R ↔
        (colourPoset N E S hE hS).Le (apply π ξ) (apply π η) := by
  classical
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hW := prod_mem hO hw
  have hm {ξ x n} (h : Tr ρ ξ x n) : ξ ∈ aleph1In N ∧ x ∈ aleph1In N ∧ n ∈ ZFSet.omega :=
    (ZFSet.pair_mem_prod.mp (hl.subset h)).imp_right ZFSet.pair_mem_prod.mp
  have hW' {ξ a} (h : ZFSet.pair ξ a ∈ ρ) : a ∈ ZFSet.prod (aleph1In N) ZFSet.omega :=
    (ZFSet.pair_mem_prod.mp (hl.subset h)).2
  have hTd : Definable3 N (Tr ρ) := by unfold Tr; zfdef
  have hF : Definable1 N (Fits E S ρ) := by
    have h : Definable1 N fun ξ ↦ ∀ x ∈ aleph1In N, ∀ n ∈ ZFSet.omega, Tr ρ ξ x n →
      x ∈ E ∧ ∀ y ∈ aleph1In N, Tr ρ ξ y n → ZFSet.pair x y ∉ S := by zfdef [hTd]
    exact h.of_iff fun ξ _ ↦ ⟨fun h x n hx ↦
      ⟨(h x (hm hx).2.1 n (hm hx).2.2 hx).1, fun y hy ↦
        (h x (hm hx).2.1 n (hm hx).2.2 hx).2 y (hm hy).2.1 hy⟩,
      fun h x _ n _ hx ↦ ⟨(h x n hx).1, fun y _ hy ↦ (h x n hx).2 y hy⟩⟩
  -- a relation which fits is a condition
  have hcond {p} (hp : p ∈ N) (hpf : {a | a ∈ p}.Finite) {ξ}
      (hξ : ∀ a, a ∈ p ↔ ZFSet.pair ξ a ∈ ρ) : Fits E S ρ ξ ↔ p ∈ colourConditions N E S := by
    rw [mem_colourConditions hE]
    constructor
    · intro h
      refine ⟨hp, fun a ha ↦ ?_, isFiniteIn_of_finite hp hpf, fun a ha b hb hab ↦ ?_⟩
      · have ha' := (hξ a).mp ha
        obtain ⟨x, -, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hW' ha')
        exact ZFSet.pair_mem_prod.mpr ⟨(h x n ha').1, hn⟩
      · obtain ⟨x, -, y, -, n, -, rfl, rfl, h'⟩ := mem_colourOrder.mp hab
        exact (h x n ((hξ _).mp ha)).2 y ((hξ _).mp hb) h'
    · rintro ⟨-, h1, -, h2⟩ x n hx
      have hx' := h1 ((hξ _).mpr hx)
      refine ⟨(ZFSet.pair_mem_prod.mp hx').1, fun y hy hxy ↦ ?_⟩
      exact h2 _ ((hξ _).mpr hx) _ ((hξ _).mpr hy) (mem_colourOrder.mpr
        ⟨x, (ZFSet.pair_mem_prod.mp hx').1, y, (ZFSet.pair_mem_prod.mp (h1 ((hξ _).mpr hy))).1, n,
          (ZFSet.pair_mem_prod.mp hx').2, rfl, rfl, hxy⟩)
  let V ξ := ZFSet.sep (fun a ↦ ZFSet.pair ξ a ∈ ρ) (ZFSet.prod (aleph1In N) ZFSet.omega)
  have hVm {ξ} (a) : a ∈ V ξ ↔ ZFSet.pair ξ a ∈ ρ :=
    ZFSet.mem_sep.trans ⟨fun h ↦ h.2, fun h ↦ ⟨hW' h, h⟩⟩
  have hV {ξ} (hξ : ξ ∈ aleph1In N) : V ξ ∈ N := by
    have hξN := trans hO hξ
    exact sep_mem_of_definable (by zfdef) hW
  have hVf {ξ} (hξ : ξ ∈ aleph1In N) : {a | a ∈ V ξ}.Finite :=
    (hl.finite ξ hξ).subset fun a ha ↦ (hVm a).mp ha
  let Q := colourPoset N E S hE hS
  obtain ⟨π, hπ, hπf, hπs⟩ := exists_selector_of_definable hO Q.P_mem
    (P := fun ξ p ↦ (Fits E S ρ ξ → (∀ a ∈ p, ZFSet.pair ξ a ∈ ρ) ∧
      ∀ a ∈ ZFSet.prod (aleph1In N) ZFSet.omega, ZFSet.pair ξ a ∈ ρ → a ∈ p) ∧
        (¬ Fits E S ρ ξ → p = ∅)) (by zfdef [hF]) fun ξ hξ ↦ by
          by_cases h : Fits E S ρ ξ
          · exact ⟨V ξ, (hcond (hV hξ) (hVf hξ) hVm).mp h, fun _ ↦ ⟨fun a ha ↦ (hVm a).mp ha,
              fun a _ ha ↦ (hVm a).mpr ha⟩, fun h' ↦ (h' h).elim⟩
          · exact ⟨∅, Q.one_mem_P, fun h' ↦ (h h').elim, fun _ ↦ rfl⟩
  have hπm {ξ} (hξ : ξ ∈ aleph1In N) (h : Fits E S ρ ξ) (a) :
      a ∈ apply π ξ ↔ ZFSet.pair ξ a ∈ ρ :=
    ⟨((hπs ξ hξ).1 h).1 a, fun h' ↦ ((hπs ξ hξ).1 h).2 a (hW' h') h'⟩
  refine ⟨π, hπ, hπf, fun p hp ↦ ?_, fun ξ hξ η hη ↦ ?_⟩
  · obtain ⟨hpN, hpE, hpf, -⟩ := (mem_colourConditions hE).mp hp
    have hpf := CohenSymmetry.finite_out hpf
    obtain ⟨ξ, hξ, h⟩ := hl.surj hpf.toFinset fun a ha ↦ by
      obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hpE (hpf.mem_toFinset.mp ha))
      exact ZFSet.pair_mem_prod.mpr ⟨hEO hx, hn⟩
    have h' (a) : a ∈ p ↔ ZFSet.pair ξ a ∈ ρ := hpf.mem_toFinset.symm.trans (h a).symm
    exact ⟨ξ, hξ, ZFSet.ext fun a ↦
      (hπm hξ ((hcond hpN hpf h').mpr hp) a).trans (h' a).symm⟩
  · rw [hR ξ hξ η hη, colourPoset_le_iff]
    have h1 := apply_mem_codomain hπf hξ
    have h2 := apply_mem_codomain hπf hη
    refine Iff.trans ?_ (⟨fun h ↦ ⟨h1, h2, h⟩, fun h ↦ h.2.2⟩ : apply π η ⊆ apply π ξ ↔ _)
    unfold SpecialLe
    by_cases h : Fits E S ρ η
    · refine ⟨fun h' a ha ↦ ?_, fun h' _ ↦ ?_⟩
      · have ha := (hπm hη h a).mp ha
        rcases h' h with h' | ⟨h3, h4⟩
        · exact (h' a ha).elim
        · exact (hπm hξ h3 a).mpr (h4 a ha)
      · by_cases h3 : Fits E S ρ ξ
        · exact .inr ⟨h3, fun a ha ↦ (hπm hξ h3 a).mp (h' ((hπm hη h a).mpr ha))⟩
        · refine .inl fun a ha ↦ ZFSet.notMem_empty a ?_
          rw [← (hπs ξ hξ).2 h3]
          exact h' ((hπm hη h a).mpr ha)
    · rw [(hπs η hη).2 h]
      exact ⟨fun _ a ha ↦ (ZFSet.notMem_empty a ha).elim, fun _ h' ↦ (h h').elim⟩

/-- The order of the numbers of finite partial colourings has the countable chain condition. -/
theorem isCccOrder_special (h : IsSouslinOrder N (aleph1In N) S) (hS : S ∈ N) (hE : E ∈ N)
    (hEO : E ⊆ aleph1In N) (hρ : ρ ∈ N) (hl : IsFiniteListing (aleph1In N) ρ)
    (hR : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ZFSet.pair ξ η ∈ R ↔ SpecialLe E S ρ ξ η)
    (hRO : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) :
    Book.IsCccOrder N (aleph1In N) R ∧ CountableTraces (aleph1In N) R := by
  have hO := aleph1In_mem (M := N)
  have h0 : ∅ ∈ aleph1In N := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨π, hπ, hπf, hπs, hπR⟩ := exists_number hS hE hEO hρ hl hR
  let Q := colourPoset N E S hE hS
  have hirr (x) : ZFSet.pair x x ∉ S := fun hx ↦ ZFSet.mem_irrefl x (h.mem hx).2.2
  have ht := h.isTreeOrder
  have htree (x y z) (hxz : ZFSet.pair x z ∈ S) (hyz : ZFSet.pair y z ∈ S) :
      x = y ∨ ZFSet.pair x y ∈ S ∨ ZFSet.pair y x ∈ S := by
    rcases (ho.mem (h.mem hxz).1).mem_trichotomous (ho.mem (h.mem hyz).1) with h | h | h
    · exact .inr (.inl (ht.pred x y z hxz hyz h))
    · exact .inl h
    · exact .inr (.inr (ht.pred y x z hyz hxz h))
  have hpred (y) (hy : y ∈ E) : IsCountableIn N (ZFSet.sep (fun x ↦ ZFSet.pair x y ∈ S) E) := by
    have hyN := trans hE hy
    exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hE) hyN
      (fun x hx ↦ (h.mem (ZFSet.mem_sep.mp hx).2).2.2) (isCountableIn_of_mem_aleph1In (hEO hy))
  have hthin : ThinOrder N E S := by
    refine ⟨hirr, ht.trans, htree, hpred, fun C hC hCE hc ↦ h.countable_chain hC
      (fun x hx ↦ hEO (hCE hx)) fun x hx y hy hxy ↦ ?_⟩
    exact (hc x hx y hy fun he ↦ ZFSet.mem_irrefl y (he ▸ hxy)).resolve_right fun h' ↦
      ZFSet.mem_asymm hxy (h.mem h').2.2
  have hπi := isFunction_of_isFunc hπf
  have hπp {ξ} (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ (apply π ξ) ∈ π :=
    pair_apply_mem hπi ((dom_eq_of_isFunc hπf).symm ▸ hξ)
  have hπm {ξ} (hξ : ξ ∈ aleph1In N) := apply_mem_codomain hπf hξ
  constructor
  · refine ⟨fun ξ hξ ↦ (hπR ξ hξ ξ hξ).mpr (Q.le_refl _ (hπm hξ)), fun ξ hξ ↦
      (hR ξ hξ ∅ h0).mpr fun _ ↦ .inl hl.empty, fun ξ η ζ h1 h2 ↦ ?_, fun A hA hAO ha ↦ ?_⟩
    · obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (hRO h1)
      have hζ := (ZFSet.pair_mem_prod.mp (hRO h2)).2
      exact (hπR ξ hξ ζ hζ).mpr (Q.le_trans ((hπR ξ hξ η hη).mp h1) ((hπR η hη ζ hζ).mp h2))
    · have hcomp {x y} (hx : x ∈ A) (hy : y ∈ A) (hc : Q.Compat (apply π x) (apply π y)) :
          x = y := by
        by_contra hne
        obtain ⟨r, hr, h1, h2⟩ := hc
        obtain ⟨z, hz, rfl⟩ := hπs r hr
        exact ha x hx y hy hne ⟨z, hz, (hπR z hz x (hAO hx)).mpr h1, (hπR z hz y (hAO hy)).mpr h2⟩
      have hQP := Q.P_mem
      let A' := ZFSet.sep (fun p ↦ ∃ x ∈ A, ZFSet.pair x p ∈ π) Q.P
      have hA' : A' ∈ N := sep_mem_of_definable (by zfdef) hQP
      refine SouslinPair.countable_of_relation hA hA' (hthin.thinIn (fun _ h ↦ h) A' hA'
        ZFSet.sep_subset fun p hp q hq hne hc ↦ hne ?_) (R := fun x p ↦ ZFSet.pair x p ∈ π)
          (by zfdef) (fun x hx ↦ ⟨_, ZFSet.mem_sep.mpr ⟨hπm (hAO hx), x, hx, hπp (hAO hx)⟩,
            hπp (hAO hx)⟩) fun x hx y hy p hp h1 h2 ↦ hcomp hx hy ?_
      · obtain ⟨-, x, hx, h1⟩ := ZFSet.mem_sep.mp hp
        obtain ⟨-, y, hy, h2⟩ := ZFSet.mem_sep.mp hq
        rw [← apply_eq_of_mem hπi h1, ← apply_eq_of_mem hπi h2] at hc ⊢
        rw [hcomp hx hy hc]
      · rw [apply_eq_of_mem hπi h1, apply_eq_of_mem hπi h2]
        have hpP := (ZFSet.mem_sep.mp hp).1
        exact ⟨p, hpP, Q.le_refl p hpP, Q.le_refl p hpP⟩
  · exact (hasCountableTraces_colourPoset (hasInjectionIn_of_subset hE hEO) hirr ht.trans htree
      hpred fun A hA hAE ha ↦ h.countable_antichain hA (fun x hx ↦ hEO (hAE hx)) ha).pullback hπ
        hπf hπs hπR

/-- The order of the numbers of finite partial colourings adds a colouring. -/
theorem addsColouring_special (h : IsSouslinOrder N (aleph1In N) S) (hS : S ∈ N) (hE : E ∈ N)
    (hEO : E ⊆ aleph1In N) (hEu : IsCofinalAleph1In N E) (hρ : ρ ∈ N)
    (hl : IsFiniteListing (aleph1In N) ρ)
    (hR : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ZFSet.pair ξ η ∈ R ↔ SpecialLe E S ρ ξ η) :
    AddsColouring N (aleph1In N) R S := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  obtain ⟨π, hπ, hπf, hπs, hπR⟩ := exists_number hS hE hEO hρ hl hR
  let Q := colourPoset N E S hE hS
  have hπi := isFunction_of_isFunc hπf
  have hπp {ξ} (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ (apply π ξ) ∈ π :=
    pair_apply_mem hπi ((dom_eq_of_isFunc hπf).symm ▸ hξ)
  have hW := prod_mem hO hw
  have hQP := Q.P_mem
  let X := ZFSet.pairSep (fun ξ a ↦ ∃ p ∈ Q.P, ZFSet.pair ξ p ∈ π ∧ a ∈ p) (aleph1In N)
    (ZFSet.prod (aleph1In N) ZFSet.omega)
  have hXm {ξ x n} : Tr X ξ x n ↔ ξ ∈ aleph1In N ∧ ZFSet.pair x n ∈ apply π ξ := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, ha, b, _, he, p, _, h1, h2⟩ ↦ ?_, fun ⟨h1, h2⟩ ↦ ?_⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, apply_eq_of_mem hπi h1 ▸ h2⟩
    · have hp := apply_mem_codomain hπf h1
      obtain ⟨hx, hn⟩ := ZFSet.pair_mem_prod.mp (((mem_colourConditions hE).mp hp).2.1 h2)
      exact ⟨ξ, h1, _, ZFSet.pair_mem_prod.mpr ⟨hEO hx, hn⟩, rfl, _, hp, hπp h1, h2⟩
  refine ⟨E, hE, X, pairSep_mem (by zfdef) hO hW, ⟨hEO, hEu⟩, ZFSet.omega, omega_mem_aleph1In,
    fun x hx ξ hξ ↦ ?_, fun ξ hξ ξ' hξ' x _ y _ n _ h1 h2 hm hxy ↦ ?_⟩
  · obtain ⟨q, hq, hqξ⟩ := coloured_dense (hX := hE) (hD := hS) hx
      (fun h' ↦ ZFSet.mem_irrefl x (h.mem h').2.2) _ (apply_mem_codomain hπf hξ)
    obtain ⟨hqQ, n, hn, h'⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨ζ, hζ, rfl⟩ := hπs q hqQ
    exact ⟨ζ, hζ, (hπR ζ hζ ξ hξ).mpr hqξ, n, hn, hXm.mpr ⟨hζ, h'⟩⟩
  · obtain ⟨ζ, hζ, h3, h4⟩ := hm
    have h3 := colourPoset_le_iff.mp ((hπR ζ hζ ξ hξ).mp h3)
    have h4 := colourPoset_le_iff.mp ((hπR ζ hζ ξ' hξ').mp h4)
    have h1 := h3.2.2 (hXm.mp h1).2
    have h2 := h4.2.2 (hXm.mp h2).2
    obtain ⟨-, h5, -, h6⟩ := (mem_colourConditions hE).mp h3.1
    obtain ⟨hx, hn⟩ := ZFSet.pair_mem_prod.mp (h5 h1)
    exact h6 _ h1 _ h2 (mem_colourOrder.mpr
      ⟨x, hx, y, (ZFSet.pair_mem_prod.mp (h5 h2)).1, n, hn, rfl, rfl, hxy⟩)

/-! ### Destruction -/

/-- After forcing with an order with the countable chain condition which adds a chain or a
colouring, the relation is no longer a Souslin order. -/
theorem not_isSouslinOrder_of_adds {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQP : Q.P = aleph1In N.carrier) (hQ : HasCCC N.carrier Q)
    (h : AddsBranch N.carrier (aleph1In N.carrier) Q.le S ∨
      AddsColouring N.carrier (aleph1In N.carrier) Q.le S)
    {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    ¬ IsSouslinOrder (N.extend _ hH).carrier (aleph1In (N.extend _ hH).carrier) S := by
  have hs : N.carrier ⊆ (N.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  have h1 := ccc_aleph1In_eq N Q hQ hH
  have hHm : genericSet Q H ∈ (N.extend _ hH).carrier :=
    genericSet_mem_genericExtension _ hH.toIsFilter
  have hHg {q} : q ∈ genericSet Q H ↔ q ∈ H := mem_genericSet hH.subset
  have hO := aleph1In_mem (M := N.carrier)
  have hOs := hs hO
  have hle := Q.le_mem
  have hP {q} (hq : q ∈ H) : q ∈ aleph1In N.carrier := hQP ▸ hH.subset hq
  have hmeets {a b} (ha : a ∈ H) (hb : b ∈ H) : Meets (aleph1In N.carrier) Q.le a b := by
    obtain ⟨r, hr, h1, h2⟩ := hH.directed ha hb
    exact ⟨r, hP hr, h1, h2⟩
  intro hS
  rw [h1] at hS
  rcases h with ⟨X, hX, hd, hc⟩ | ⟨E, hE, X, hX, ⟨hEO, hEu⟩, δ, hδ, hd, hc⟩
  · have hXs := hs hX
    let A := ZFSet.sep (fun x ↦ ∃ q ∈ genericSet Q H, ZFSet.pair q x ∈ X) (aleph1In N.carrier)
    have hA : A ∈ (N.extend _ hH).carrier := sep_mem_of_definable (by zfdef) hOs
    obtain ⟨x, hx, y, hy, hxy, h'⟩ := hS.chain A hA ZFSet.sep_subset fun γ hγ ↦ by
      have hγN := trans hO hγ
      let D := ZFSet.sep (fun ζ ↦ ∃ x ∈ aleph1In N.carrier, γ ∈ x ∧ ZFSet.pair ζ x ∈ X)
        (aleph1In N.carrier)
      obtain ⟨ζ, hζ, hζD⟩ := hH.meets_dense D (sep_mem_of_definable (by zfdef) hO)
        fun ξ hξ ↦ by
          obtain ⟨ζ, hζ, h1, h2⟩ := hd γ hγ ξ (hQP ▸ hξ)
          exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, h2⟩, h1⟩
      obtain ⟨-, x, hx, h1, h2⟩ := ZFSet.mem_sep.mp hζD
      exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, ζ, hHg.mpr hζ, h2⟩, h1⟩
    obtain ⟨hx, a, ha, h2⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨hy, b, hb, h3⟩ := ZFSet.mem_sep.mp hy
    have ha := hHg.mp ha
    have hb := hHg.mp hb
    exact h' (hc a (hP ha) b (hP hb) x hx y hy h2 h3 hxy (hmeets ha hb))
  · have hXs := hs hX
    have hEs := hs hE
    have hδN := trans hO hδ
    have hTd : Definable3 (N.extend _ hH).carrier (Tr X) := by unfold Tr; zfdef
    have hTd' : Definable3 N.carrier (Tr X) := by unfold Tr; zfdef
    have hu : IsCofinalAleph1In (N.extend _ hH).carrier E := by
      unfold IsCofinalAleph1In
      rwa [h1]
    obtain ⟨n, hn, hnu⟩ := hu.exists_fibre hEs (h1 ▸ hEO) (hs hδN)
      (isCountableIn_of_mem_aleph1In (h1 ▸ hδ))
        (K := fun x n ↦ ∃ q ∈ genericSet Q H, Tr X q x n) (by zfdef [hTd]) fun x hx ↦ by
          have hxN := trans hE hx
          let D := ZFSet.sep (fun ζ ↦ ∃ n ∈ δ, Tr X ζ x n) (aleph1In N.carrier)
          obtain ⟨ζ, hζ, hζD⟩ := hH.meets_dense D
            (sep_mem_of_definable (by zfdef [hTd']) hO) fun ξ hξ ↦ by
              obtain ⟨ζ, hζ, h1, h2⟩ := hd x hx ξ (hQP ▸ hξ)
              exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, h2⟩, h1⟩
          obtain ⟨-, n, hn, h2⟩ := ZFSet.mem_sep.mp hζD
          exact ⟨n, hn, ζ, hHg.mpr hζ, h2⟩
    have hnN := trans (hs hδN) hn
    unfold IsCofinalAleph1In at hnu
    rw [h1] at hnu
    obtain ⟨x, hx, y, hy, hxy⟩ := hS.antichain _ (sep_mem_of_definable (by zfdef [hTd]) hEs)
      (fun x hx ↦ hEO (ZFSet.mem_sep.mp hx).1) hnu
    obtain ⟨hx, a, ha, h2⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨hy, b, hb, h3⟩ := ZFSet.mem_sep.mp hy
    have ha := hHg.mp ha
    have hb := hHg.mp hb
    exact hc a (hP ha) b (hP hb) x (hEO hx) y (hEO hy) n hn h2 h3 (hmeets ha hb) hxy

/-- All finite relations between `ω₁` and the natural numbers can be listed. -/
theorem exists_finiteListing (N : Set ZFSet.{u}) [TransitiveModel N] :
    ∃ ρ ∈ N, IsFiniteListing (aleph1In N) ρ := by
  classical
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hW := prod_mem hO hw
  have hs := omega_subset_alephNatIn (M := N) 1
  let F := b3FinSubsetsIn N (ZFSet.prod (aleph1In N) ZFSet.omega)
  have hF : F ∈ N := b3FinSubsetsIn_mem hW
  have hFm {p} : p ∈ F ↔ _ := mem_b3FinSubsetsIn hW
  have h0 : ∅ ∈ F := hFm.mpr ⟨empty_mem N, ZFSet.empty_subset _, isFiniteIn_empty⟩
  have hi : HasInjectionIn N (ZFSet.prod (aleph1In N) ZFSet.omega) (aleph1In N) :=
    hasInjectionIn_trans hW (prod_mem hO hO) hO (hasInjectionIn_prod_map hO hw hO hO
      (hasInjectionIn_of_subset hO fun _ h ↦ h) (hasInjectionIn_of_subset hw hs))
        (hasInjectionIn_card_prod_self hO isCardinalIn_aleph1In hs)
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hF hO h0
    (b3_hasInjectionIn_finSubsetsIn hW hO isCardinalIn_aleph1In hs hi)
  have hei := isFunction_of_isFunc hef
  -- the member with the number `η` gets the number `η + 1`
  let ρ := ZFSet.pairSep (fun ξ a ↦ ∃ η ∈ ξ, (∀ x ∈ ξ, x ∈ η ∨ x = η) ∧ ∃ p ∈ F,
    ZFSet.pair η p ∈ e ∧ a ∈ p) (aleph1In N) (ZFSet.prod (aleph1In N) ZFSet.omega)
  have hρ {ξ a} : ZFSet.pair ξ a ∈ ρ ↔ ξ ∈ aleph1In N ∧ ∃ η ∈ ξ, (∀ x ∈ ξ, x ∈ η ∨ x = η) ∧
      ∃ p ∈ F, ZFSet.pair η p ∈ e ∧ a ∈ p := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨b, hb, c, _, he, h⟩ ↦ ?_, fun ⟨h1, h2⟩ ↦ ?_⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hb, h⟩
    · have h3 := h2
      obtain ⟨-, -, -, p, hp, -, ha⟩ := h3
      exact ⟨ξ, h1, a, (hFm.mp hp).2.1 ha, rfl, h2⟩
  refine ⟨ρ, pairSep_mem (by zfdef) hO hW, fun z hz ↦ ?_, fun ξ hξ ↦ ?_, fun E hE ↦ ?_,
    fun a ha ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · by_cases h : ∃ a, ZFSet.pair ξ a ∈ ρ
    · obtain ⟨a, ha⟩ := h
      obtain ⟨-, η, hη, h1, p, hp, hηp, -⟩ := hρ.mp ha
      refine (CohenSymmetry.finite_out (hFm.mp hp).2.2).subset fun b hb ↦ ?_
      obtain ⟨-, η', hη', h2, p', hp', hηp', hb⟩ := hρ.mp hb
      obtain rfl : η' = η := by
        rcases h1 η' hη' with h | h
        · exact ((h2 η hη).resolve_left (ZFSet.mem_asymm h)).symm
        · exact h
      rw [← apply_eq_of_mem hei hηp', apply_eq_of_mem hei hηp] at hb
      exact hb
    · push Not at h
      exact Set.finite_empty.subset fun a ha ↦ (h a ha).elim
  · have hEN (a) (ha : a ∈ E) : a ∈ N := trans hW (hE a ha)
    obtain ⟨p, hp, h⟩ : ∃ p ∈ N, ∀ a, a ∈ p ↔ a ∈ E := by
      clear hE
      induction E using Finset.induction_on with
      | empty => exact ⟨∅, empty_mem N, fun a ↦ by simp⟩
      | insert a E _ ih =>
        obtain ⟨p, hp, h⟩ := ih fun b hb ↦ hEN b (Finset.mem_insert_of_mem hb)
        exact ⟨insert a p, insert_mem (hEN a (Finset.mem_insert_self _ _)) hp, fun b ↦ by
          rw [ZFSet.mem_insert_iff, Finset.mem_insert, h]⟩
    have hpF : p ∈ F := hFm.mpr ⟨hp, fun a ha ↦ hE a ((h a).mp ha), isFiniteIn_of_finite hp
      (E.finite_toSet.subset fun a ha ↦ (h a).mp ha)⟩
    obtain ⟨η, hη, hηp⟩ := hes p hpF
    have hξ := isLimitOrdinal_aleph1In.2.2 η hη
    refine ⟨_, hξ, fun a ↦ hρ.trans ⟨?_, fun ha ↦ ⟨hξ, η, ZFSet.mem_insert _ _, fun x hx ↦
      (ZFSet.mem_insert_iff.mp hx).symm, p, hpF, hηp, (h a).mpr ha⟩⟩⟩
    rintro ⟨-, η', hη', h2, p', -, hηp', ha⟩
    obtain rfl : η' = η := by
      rcases ZFSet.mem_insert_iff.mp hη' with h | h
      · exact h
      · exact ((h2 η (ZFSet.mem_insert _ _)).resolve_left (ZFSet.mem_asymm h)).symm
    rw [← apply_eq_of_mem hei hηp', apply_eq_of_mem hei hηp] at ha
    exact (h a).mp ha
  · obtain ⟨-, η, hη, -⟩ := hρ.mp ha
    exact ZFSet.notMem_empty _ hη

assert_standard_axioms pureFormula_destroys
assert_standard_axioms exists_finiteListing
assert_standard_axioms countableTraces_branch
assert_standard_axioms isCccOrder_special
assert_standard_axioms addsColouring_special
assert_standard_axioms not_isSouslinOrder_of_adds

end TopologyByExample.Forcing.PnRows
