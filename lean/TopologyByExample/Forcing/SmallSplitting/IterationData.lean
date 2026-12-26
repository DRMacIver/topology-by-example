/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Iteration
public import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinPair.Coherent
import all TopologyByExample.Forcing.CoherentTree.Book
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Finite support iterations of an arbitrary length

The library has finite support iterations of posets on `ω₁` of the lengths `ω₂` and `ℵ_{ω+1}`. The
structure `IterationData` collects the properties of these iterations which are needed for the
proof that a product with a fixed poset satisfies the countable chain condition and for the proof
of Martin's axiom, so that the proofs can be given for all lengths at once.

* `iterNames`: the nice names for relations on `ω₁`, for conditions with supports in a set `L`.
* `IterationData`: a finite support iteration with a bookkeeping function.
* `IterationData.Lawful`: the properties of the iteration.
* `exists_isTwistName_of_length`: names for the twists of relations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

/-- The nice names for relations on `ω₁`, for the finite partial functions from `L` to `ω₁`. -/
def iterNames (M : Set ZFSet.{u}) [TransitiveModel M] (L : ZFSet.{u}) : ZFSet.{u} :=
  funsIn M (ZFSet.prod (aleph1In M) (aleph1In M)) (cntSubsetsIn M (fsDomain M L))

section Names

variable {M : Set ZFSet.{u}} [TransitiveModel M] {L : ZFSet.{u}}

/-- The set of names belongs to the model. -/
theorem iterNames_mem (hL : L ∈ M) : iterNames M L ∈ M :=
  funsIn_mem (prod_mem aleph1In_mem aleph1In_mem) (cntSubsetsIn_mem (fsDomain_mem hL))

/-- The names are functions. -/
theorem isFunc_of_mem_iterNames (hL : L ∈ M) {F : ZFSet.{u}} (hF : F ∈ iterNames M L) :
    ZFSet.IsFunc (ZFSet.prod (aleph1In M) (aleph1In M)) (cntSubsetsIn M (fsDomain M L)) F :=
  ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem) (cntSubsetsIn_mem (fsDomain_mem hL))).mp hF).2

private theorem mem_apply_nice (hL : L ∈ M) {F z u : ZFSet.{u}} (hF : F ∈ iterNames M L)
    (hz : z ∈ ZFSet.prod (aleph1In M) (aleph1In M)) :
    u ∈ apply F z ↔ ∃ S ∈ cntSubsetsIn M (fsDomain M L), ZFSet.pair z S ∈ F ∧ u ∈ S := by
  have hf := isFunc_of_mem_iterNames hL hF
  have hn := isFunction_of_isFunc hf
  have hp := pair_apply_mem hn ((dom_eq_of_isFunc hf).symm ▸ hz)
  refine ⟨fun h ↦ ⟨_, (ZFSet.pair_mem_prod.mp (hf.1 hp)).2, hp, h⟩, ?_⟩
  rintro ⟨S, -, hS, h⟩
  rwa [apply_eq_of_mem hn hS]

/-- The value of a name belongs to all models which contain the filter. -/
theorem fsEvalRel_mem_of_iterNames (hL : L ∈ M) {N : Set ZFSet.{u}} [TransitiveModel N]
    (hs : M ⊆ N) {F G : ZFSet.{u}} (hF : F ∈ iterNames M L) (hG : G ∈ N) :
    fsEvalRel M F G ∈ N := by
  have h1 := prod_mem (hs (aleph1In_mem (M := M))) (hs (aleph1In_mem (M := M)))
  have hc := hs (cntSubsetsIn_mem (fsDomain_mem hL))
  have hFN := hs (trans (iterNames_mem hL) hF)
  have he : fsEvalRel M F G = ZFSet.sep (fun z ↦ ∃ S ∈ cntSubsetsIn M (fsDomain M L),
      ZFSet.pair z S ∈ F ∧ ∃ t ∈ S, t ∈ G) (ZFSet.prod (aleph1In M) (aleph1In M)) := by
    ext z
    simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz ↦ ⟨fun ⟨t, ht, hG⟩ ↦ ?_, fun ⟨S, hS, h, t, ht, hG⟩ ↦
      ⟨t, (mem_apply_nice hL hF hz).mpr ⟨S, hS, h, ht⟩, hG⟩⟩
    obtain ⟨S, hS, h, ht⟩ := (mem_apply_nice hL hF hz).mp ht
    exact ⟨S, hS, h, t, ht, hG⟩
  rw [he]
  exact sep_mem_of_definable ((Delta0Pred.bex_const trans hc
    ((Delta0Pred.pair_mem_const trans nonempty hFN 1 0).and (Delta0Pred.bex trans 0
      (Delta0Pred.mem_const hG 0)))).toDefinable.of_iff fun _ _ ↦ Iff.rfl) h1

private theorem isTwistName_iff (hL : L ∈ M) {Λ F F₂ : ZFSet.{u}} (hF : F ∈ iterNames M L)
    (hF₂ : F₂ ∈ iterNames M L) : IsTwistName M Λ F F₂ ↔
      ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∀ u ∈ fsDomain M L,
        (∃ S ∈ cntSubsetsIn M (fsDomain M L), ZFSet.pair z S ∈ F₂ ∧ u ∈ S) ↔
          ∃ w ∈ ZFSet.prod (aleph1In M) (aleph1In M), ZFSet.pair z w ∈ Λ ∧
            ∃ S ∈ cntSubsetsIn M (fsDomain M L), ZFSet.pair w S ∈ F ∧ u ∈ S := by
  have h2 := fsDomain_mem hL
  have hr (z u) : (∃ w ∈ ZFSet.prod (aleph1In M) (aleph1In M), ZFSet.pair z w ∈ Λ ∧
      u ∈ apply F w) ↔ ∃ w ∈ ZFSet.prod (aleph1In M) (aleph1In M), ZFSet.pair z w ∈ Λ ∧
        ∃ S ∈ cntSubsetsIn M (fsDomain M L), ZFSet.pair w S ∈ F ∧ u ∈ S :=
    exists_congr fun w ↦ and_congr_right fun hw ↦ and_congr_right fun _ ↦ mem_apply_nice hL hF hw
  refine forall₂_congr fun z hz ↦ ⟨fun h u _ ↦ ?_, fun h u ↦ ?_⟩
  · rw [← mem_apply_nice hL hF₂ hz, h, hr]
  · rw [mem_apply_nice hL hF₂ hz, hr]
    by_cases hu : u ∈ fsDomain M L
    · exact h u hu
    · refine iff_of_false ?_ ?_
      · rintro ⟨S, hS, -, h'⟩
        exact hu (((mem_cntSubsetsIn h2).mp hS).2.1 h')
      · rintro ⟨w, -, -, S, hS, -, h'⟩
        exact hu (((mem_cntSubsetsIn h2).mp hS).2.1 h')

/-- Being the name for the twist is definable. -/
theorem definable2_isTwistName_of_length (hL : L ∈ M) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M) :
    Definable2 M (fun F F₂ ↦ F ∈ iterNames M L ∧ F₂ ∈ iterNames M L ∧ IsTwistName M Λ F F₂) := by
  have h1 := aleph1In_mem (M := M)
  have h2 := fsDomain_mem hL
  have hc := cntSubsetsIn_mem h2
  have hin (z u F : ℕ) : Delta0Pred M (fun ρ ↦ ∃ S ∈ cntSubsetsIn M (fsDomain M L),
      ZFSet.pair (ρ z) S ∈ ρ F ∧ ρ u ∈ S) := Delta0Pred.bex_const trans hc
    ((Delta0Pred.pair_mem trans nonempty (z + 1) 0 (F + 1)).and
      (Delta0Pred.mem nonempty (u + 1) 0))
  have hd := Delta0Pred.ball_const trans (prod_mem h1 h1) (Delta0Pred.ball_const trans h2
    ((hin 1 0 3).iff (Delta0Pred.bex_const trans (prod_mem h1 h1)
      ((Delta0Pred.pair_mem_const trans nonempty hΛ 2 0).and (hin 0 1 3)))))
  refine ((Delta0Pred.mem_const (iterNames_mem hL) 0).and
    ((Delta0Pred.mem_const (iterNames_mem hL) 1).and hd)).toDefinable.of_iff fun ρ _ ↦ ?_
  exact and_congr_right fun hF ↦ and_congr_right fun hF₂ ↦ (isTwistName_iff hL hF hF₂).symm

/-- Every name for a relation has a name for its twist. -/
theorem exists_isTwistName_of_length (hL : L ∈ M) {T : ForcingPoset M} {θ Λ : ZFSet.{u}}
    {f g : ZFSet.{u} → ZFSet.{u}} (hC : IsCode T θ Λ f g) {F : ZFSet.{u}}
    (hF : F ∈ iterNames M L) : ∃ F₂ ∈ iterNames M L, IsTwistName M Λ F F₂ := by
  have h1 := aleph1In_mem (M := M)
  have h2 := fsDomain_mem hL
  have hc := cntSubsetsIn_mem h2
  let R (z S : ZFSet.{u}) := ∀ u ∈ fsDomain M L, u ∈ S ↔
    ∃ w ∈ ZFSet.prod (aleph1In M) (aleph1In M), ZFSet.pair z w ∈ Λ ∧
      ∃ S ∈ cntSubsetsIn M (fsDomain M L), ZFSet.pair w S ∈ F ∧ u ∈ S
  have hR : Definable2 M R := by
    refine (Delta0Pred.ball_const trans h2 ((Delta0Pred.mem nonempty 0 2).iff
      (Delta0Pred.bex_const trans (prod_mem h1 h1)
        ((Delta0Pred.pair_mem_const trans nonempty hC.mem' 2 0).and
          (Delta0Pred.bex_const trans hc ((Delta0Pred.pair_mem_const trans nonempty
            (trans (iterNames_mem hL) hF) 1 0).and
              (Delta0Pred.mem nonempty 2 0))))))).toDefinable.of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨F₂, hF₂, hf, hs⟩ := exists_selector_of_definable (prod_mem h1 h1) hc hR fun z hz ↦ by
    obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp hz
    have hfs := isFunc_of_mem_iterNames hL hF
    by_cases hle : T.Le (g ξ) (g η)
    · have hw := ZFSet.pair_mem_prod.mpr ⟨hC.fst ξ hξ, hC.fst η hη⟩
      refine ⟨_, apply_mem_codomain hfs hw, fun u _ ↦ ?_⟩
      rw [mem_apply_nice hL hF hw]
      constructor
      · exact fun h ↦ ⟨_, hw, (hC.twist ξ hξ η hη _).mpr ⟨rfl, hle⟩, h⟩
      · rintro ⟨w, -, h, h'⟩
        rwa [((hC.twist ξ hξ η hη _).mp h).1] at h'
    · refine ⟨∅, (mem_cntSubsetsIn h2).mpr ⟨empty_mem M, ZFSet.empty_subset _,
        isCountableIn_empty⟩, fun u _ ↦ iff_of_false (ZFSet.notMem_empty u) ?_⟩
      rintro ⟨w, -, h, -⟩
      exact hle ((hC.twist ξ hξ η hη _).mp h).2
  have hN : F₂ ∈ iterNames M L := (mem_funsIn (prod_mem h1 h1) hc).mpr ⟨hF₂, hf⟩
  refine ⟨F₂, hN, (isTwistName_iff hL hF hN).mpr fun z hz u hu ↦ ?_⟩
  rw [← mem_apply_nice hL hN hz]
  exact hs z hz u hu

end Names

/-- `R` is a preorder on `W` with the largest element `∅` and has no uncountable antichain. -/
def IsCccPreorder (N : Set ZFSet.{u}) (W R : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ W, ZFSet.pair ξ ∅ ∈ R) ∧
    (∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) ∧ RelThin N W R

/-- The poset given by a preorder. -/
def IsCccPreorder.poset {N : Set ZFSet.{u}} [TransitiveModel N] {W R : ZFSet.{u}}
    (h : IsCccPreorder N W R) (hW : W ∈ N) (hR : R ∈ N) (hs : R ⊆ ZFSet.prod W W) (h0 : ∅ ∈ W) :
    ForcingPoset N where
  P := W
  le := R
  one := ∅
  P_mem := hW
  le_mem := hR
  one_mem := empty_mem N
  one_mem_P := h0
  le_subset := hs
  le_refl := h.1
  le_trans := h.2.2.1
  le_one := h.2.1

/-- A finite support iteration of posets on `ω₁`, of the length `len`, with a bookkeeping function
`book` whose values are names for relations. The iterand is trivial at the stages `α` where the name
`book α` is not `Good`. -/
structure IterationData (M : CTM.{u}) where
  /-- The length of the iteration. -/
  len : ZFSet.{u}
  /-- The bookkeeping function. -/
  book : ZFSet.{u}
  /-- The order of a stage. -/
  le : ZFSet.{u} → ZFSet.{u}
  /-- The names which are used at a stage. -/
  Good : ZFSet.{u} → ZFSet.{u} → Prop
  /-- The length belongs to the model. -/
  len_mem : len ∈ M.carrier
  /-- The length is an ordinal. -/
  isOrdinal_len : ZFSet.IsOrdinal len
  /-- The length has a cofinality greater than `ℵ₁`. -/
  exists_bound : ∀ S ∈ M.carrier, S ⊆ len → HasInjectionIn M.carrier S (aleph1In M.carrier) →
    ∃ β ∈ len, S ⊆ β
  /-- The bookkeeping function belongs to the model. -/
  book_mem : book ∈ M.carrier
  /-- The bookkeeping function is a function. -/
  book_func : ZFSet.IsFunc len (iterNames M.carrier len) book
  /-- The orders belong to the model. -/
  le_mem : ∀ α ∈ insert len len, le α ∈ M.carrier
  /-- The orders are relations on the sets of conditions. -/
  le_subset : ∀ α ∈ insert len len,
    le α ⊆ ZFSet.prod (fsDomain M.carrier α) (fsDomain M.carrier α)
  /-- The orders are reflexive. -/
  le_refl : ∀ α ∈ insert len len, ∀ p ∈ fsDomain M.carrier α, ZFSet.pair p p ∈ le α
  /-- The orders are transitive. -/
  le_trans : ∀ α ∈ insert len len, ∀ p q r, ZFSet.pair p q ∈ le α → ZFSet.pair q r ∈ le α →
    ZFSet.pair p r ∈ le α
  /-- The empty function is the largest condition. -/
  le_empty : ∀ α ∈ insert len len, ∀ p ∈ fsDomain M.carrier α, ZFSet.pair p ∅ ∈ le α

namespace IterationData

variable {M : CTM.{u}} (I : IterationData M) {α β : ZFSet.{u}}

/-- The stages of the iteration. -/
def IsStage (α : ZFSet.{u}) : Prop := α ∈ insert I.len I.len

variable {I}

theorem isStage_len : I.IsStage I.len := ZFSet.mem_insert _ _

theorem isStage_of_mem (h : α ∈ I.len) : I.IsStage α := ZFSet.mem_insert_of_mem _ h

theorem IsStage.ord (h : I.IsStage α) : ZFSet.IsOrdinal α := by
  rcases ZFSet.mem_insert_iff.mp h with rfl | h
  exacts [I.isOrdinal_len, I.isOrdinal_len.mem h]

theorem IsStage.mem (h : I.IsStage α) : α ∈ M.carrier := by
  rcases ZFSet.mem_insert_iff.mp h with rfl | h
  exacts [I.len_mem, M.model.trans I.len_mem h]

theorem IsStage.sub (h : I.IsStage α) : α ⊆ I.len := by
  rcases ZFSet.mem_insert_iff.mp h with rfl | h
  exacts [fun _ h ↦ h, I.isOrdinal_len.isTransitive _ h]

theorem IsStage.down (h : I.IsStage α) (hβ : β ∈ α) : I.IsStage β := isStage_of_mem (h.sub hβ)

variable (I)

/-- The poset of a stage of the iteration. -/
def stage (h : I.IsStage α) : ForcingPoset M.carrier where
  P := fsDomain M.carrier α
  le := I.le α
  one := ∅
  P_mem := fsDomain_mem h.mem
  le_mem := I.le_mem α h
  one_mem := empty_mem _
  one_mem_P := (mem_fsDomain h.mem).mpr ⟨empty_mem _, ZFSet.empty_subset _,
    ⟨fun z hz ↦ (ZFSet.notMem_empty z hz).elim, fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, by
      rw [show dom (∅ : ZFSet.{u}) = ∅ from (ZFSet.eq_empty _).mpr fun x hx ↦
        let ⟨_, h⟩ := mem_dom.mp hx; ZFSet.notMem_empty _ h]
      exact isFiniteIn_empty⟩
  le_subset := I.le_subset α h
  le_refl := I.le_refl α h
  le_trans := fun p q r ↦ I.le_trans α h p q r
  le_one := I.le_empty α h

/-- The value of a name for a relation in the extension by a filter for a stage. -/
abbrev eval (h : I.IsStage α) (F : ZFSet.{u}) (K : Set ZFSet.{u}) : ZFSet.{u} :=
  fsEvalRel M.carrier F (genericSet (I.stage h) K)

/-- The properties of the stages of a finite support iteration. -/
structure Lawful : Prop where
  /-- The stages satisfy the countable chain condition. -/
  hasCCC : ∀ α (h : I.IsStage α), HasCCC M.carrier (I.stage h)
  /-- The good names are the names for ccc preorders on `ω₁`. -/
  good_iff : ∀ α (h : α ∈ I.len), ∀ F ∈ iterNames M.carrier I.len, I.Good α F ↔
    ∀ K (hK : IsGeneric (I.stage (isStage_of_mem h)) K), IsCccPreorder (M.extend _ hK).carrier
      (aleph1In M.carrier) (I.eval (isStage_of_mem h) F K)
  /-- Conditions whose supports meet inside `β` are compatible if their restrictions are. -/
  compat_of_disjoint : ∀ α (h : I.IsStage α) β (hβ : β ∈ α), ∀ p ∈ fsDomain M.carrier α,
    ∀ q ∈ fsDomain M.carrier α, (∀ γ, γ ∈ dom p → γ ∈ dom q → γ ∈ β) →
      (I.stage (h.down hβ)).Compat (restrict p β) (restrict q β) → (I.stage h).Compat p q
  /-- The successor step of the iteration. -/
  compat_succ : ∀ β (_ : β ∈ I.len) (hi : I.IsStage (insert β β)),
    ∀ p ∈ fsDomain M.carrier (insert β β), ∀ q ∈ fsDomain M.carrier (insert β β),
    β ∈ dom p → β ∈ dom q → ∀ u ∈ fsDomain M.carrier β, ∀ ζ ∈ aleph1In M.carrier,
      ZFSet.pair u (restrict p β) ∈ I.le β → ZFSet.pair u (restrict q β) ∈ I.le β →
      (I.Good β (apply I.book β) →
        FSNameMem (fsDomain M.carrier β) (I.le β) (apply I.book β) u ζ (apply p β) ∧
        FSNameMem (fsDomain M.carrier β) (I.le β) (apply I.book β) u ζ (apply q β)) →
      (I.stage hi).Compat p q
  /-- A generic filter for a stage gives a generic filter for the earlier stages. -/
  restrict : ∀ α (h : I.IsStage α) β (hβ : I.IsStage β), β ⊆ α → ∀ G, IsGeneric (I.stage h) G →
    IsGeneric (I.stage hβ) {p | p ∈ G ∧ p ∈ fsDomain M.carrier β}
  /-- A generic filter for a stage extends to generic filters for the whole iteration. -/
  extend : ∀ β (hβ : I.IsStage β) K, IsGeneric (I.stage hβ) K → ∀ p ∈ K,
    ∃ K', IsGeneric (I.stage I.isStage_len) K' ∧ p ∈ K' ∧
      {q | q ∈ K' ∧ q ∈ fsDomain M.carrier β} = K
  /-- The extensions by the stages are increasing. -/
  extension_subset : ∀ β (hβ : I.IsStage β) K K' (hK : IsGeneric (I.stage hβ) K)
    (hK' : IsGeneric (I.stage I.isStage_len) K'), {q | q ∈ K' ∧ q ∈ fsDomain M.carrier β} = K →
      (M.extend _ hK).carrier ⊆ (M.extend _ hK').carrier
  /-- The supports of the names are bounded. -/
  support : ∀ F ∈ iterNames M.carrier I.len, ∃ β ∈ I.len,
    ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier), ∀ t ∈ apply F z,
      t ∈ fsDomain M.carrier β
  /-- A name for a ccc preorder is one below some condition of the filter. -/
  forced : ∀ F ∈ iterNames M.carrier I.len, ∀ G (hG : IsGeneric (I.stage I.isStage_len) G),
    IsCccPreorder (M.extend _ hG).carrier (aleph1In M.carrier) (I.eval I.isStage_len F G) →
      ∃ p ∈ G, ∀ H (hH : IsGeneric (I.stage I.isStage_len) H), p ∈ H →
        IsCccPreorder (M.extend _ hH).carrier (aleph1In M.carrier) (I.eval I.isStage_len F H)
  /-- A name can be replaced by a name for the full relation outside a given condition. -/
  conditioned : ∀ F ∈ iterNames M.carrier I.len, ∀ β ∈ I.len, ∀ p ∈ fsDomain M.carrier β,
    ∃ F' ∈ iterNames M.carrier I.len, ∀ α (h : α ∈ I.len), β ⊆ α →
      ∀ K, IsGeneric (I.stage (isStage_of_mem h)) K →
        (p ∈ K → I.eval (isStage_of_mem h) F' K = I.eval (isStage_of_mem h) F K) ∧
        (p ∉ K → I.eval (isStage_of_mem h) F' K =
          ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
  /-- The iteration adds generic filters for the iterands. -/
  filter : ∀ α (h : α ∈ I.len), I.Good α (apply I.book α) →
    ∀ G (hG : IsGeneric (I.stage I.isStage_len) G) K
      (hK : IsGeneric (I.stage (isStage_of_mem h)) K), K = {p | p ∈ G ∧ p ∈ fsDomain M.carrier α} →
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ aleph1In M.carrier ∧ (∅ : ZFSet.{u}) ∈ H ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H,
        ZFSet.pair ζ ξ ∈ I.eval (isStage_of_mem h) (apply I.book α) K ∧
        ZFSet.pair ζ η ∈ I.eval (isStage_of_mem h) (apply I.book α) K) ∧
      ∀ D ∈ (M.extend _ hK).carrier, (∀ ξ ∈ aleph1In M.carrier, ∃ η ∈ D,
          η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈
            I.eval (isStage_of_mem h) (apply I.book α) K) → ∃ ξ ∈ H, ξ ∈ D

end IterationData

end TopologyByExample.Forcing.CoherentTree
