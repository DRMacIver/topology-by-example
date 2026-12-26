/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IndependentSplitting.StageBook
public import TopologyByExample.Forcing.RandomSplitting.Table
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.SouslinExtension.Basic
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.IndependentSplitting.StageFormula

/-!
# An iteration with coding

Let `V` be a transitive model which is contained in the model `M` and has the same `ω₁`. The
iteration of length `ω₂` over `M` uses at each limit stage the order of the finite partial functions
from `ω₁` to `2`. After the stage `a` it uses the twist of a fixed table of `V` by the relation
which has the name given at `a` by a function in `M`. So all iterands are twists of tables of `V`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber

variable {M : CTM.{u}} {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {e d c raw C L D R g a α : ZFSet.{u}}

/-! ### The parameters -/

/-- The parameters of the iteration: an indexing `e`, blocks `d`, a coding `c` of the finite partial
functions, a function `raw` whose values are names, the order `C` of the finite partial functions
and a table with the order `L` and the supports `D`. -/
structure IsCodingSetup (M : CTM.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (e d c raw C L D : ZFSet.{u}) : Prop where
  ground : V ⊆ M.carrier
  aleph1 : aleph1In M.carrier = aleph1In V
  indexing : IsIndexing (aleph1In M.carrier) e
  e_mem : e ∈ M.carrier
  blocks : IsBlocks M.carrier d
  code : IsCohenCode M c
  code_unique : ∀ ξ p q, ZFSet.pair ξ p ∈ c → ZFSet.pair ξ q ∈ c → p = q
  raw_mem : raw ∈ M.carrier
  raw_func : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) raw
  cohen_order : IsCohenOrder M c C
  cohen_sub : C ⊆ ZFSet.prod (aleph1In V) (aleph1In V)
  cohen_table : ∃ k z, IsOrderTable V C ∅ k z
  table : ∃ k z, IsOrderTable V L D k z ∧ IsDirectedTable V L D k
  support : D ⊆ ZFSet.prod (aleph1In V) (aleph1In V)

/-- The iterand at the stage `α`. -/
def IsCodingStage (M : CTM.{u}) (raw C L D g α R : ZFSet.{u}) : Prop :=
  (IsLim α ∧ R = C) ∨ ∃ a ∈ α, α = insert a a ∧ ∃ F₀, ZFSet.pair a F₀ ∈ raw ∧
    R = twist (aleph1In M.carrier) L D (fsEvalRel M.carrier F₀ g)

/-! ### The formula -/

private def TwistRaw (O L D v o R : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair ξ η ∈ R ↔
    ((¬ ∀ β ∈ O, ZFSet.pair η β ∈ D → ZFSet.pair o β ∈ v) ∨ ZFSet.pair o η ∈ L ∨
      ((∀ β ∈ O, ZFSet.pair ξ β ∈ D → ZFSet.pair o β ∈ v) ∧ ZFSet.pair ξ η ∈ L))

private def SameRaw (O C R : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair ξ η ∈ R ↔ ZFSet.pair ξ η ∈ C

private theorem twistRaw_def (O L D v o R : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    TwistRaw (ρ O) (ρ L) (ρ D) (ρ v) (ρ o) (ρ R)) := by
  have h1 (ξ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ β ∈ ρ (O + 2), ZFSet.pair (ρ ξ) β ∈ ρ (D + 2) → ZFSet.pair (ρ (o + 2)) β ∈ ρ (v + 2)) :=
    PureDelta0.ball (O + 2) ((PureDelta0.pair_mem (ξ + 1) 0 (D + 3)).imp
      (PureDelta0.pair_mem (o + 3) 0 (v + 3)))
  exact (PureDelta0.ball O (PureDelta0.ball (O + 1) ((PureDelta0.pair_mem 1 0 (R + 2)).iff
    ((h1 0).not.or ((PureDelta0.pair_mem (o + 2) 0 (L + 2)).or
      ((h1 1).and (PureDelta0.pair_mem 1 0 (L + 2)))))))).toPureFormula

private theorem sameRaw_def (O C R : ℕ) : PureFormula (fun (_ : Set ZFSet.{u}) ρ ↦
    SameRaw (ρ O) (ρ C) (ρ R)) :=
  (PureDelta0.ball O (PureDelta0.ball (O + 1) ((PureDelta0.pair_mem 1 0 (R + 2)).iff
    (PureDelta0.pair_mem 1 0 (C + 2))))).toPureFormula

private theorem eq_of_pairs {O R R' : ZFSet.{u}} (hR : R ⊆ ZFSet.prod O O)
    (hR' : R' ⊆ ZFSet.prod O O) (h : SameRaw O R' R) : R = R' := by
  ext z
  constructor
  · intro hz
    obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp (hR hz)
    exact (h ξ hξ η hη).mp hz
  · intro hz
    obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp (hR' hz)
    exact (h ξ hξ η hη).mpr hz

private theorem sameRaw_iff {O R : ZFSet.{u}} (hR : R ⊆ ZFSet.prod O O)
    (hC : C ⊆ ZFSet.prod O O) : SameRaw O C R ↔ R = C :=
  ⟨eq_of_pairs hR hC, fun h _ _ _ _ ↦ h ▸ Iff.rfl⟩

private theorem twistRaw_iff {O v R : ZFSet.{u}} (hR : R ⊆ ZFSet.prod O O) :
    TwistRaw O L D v ∅ R ↔ R = twist O L D v := by
  have ht : twist O L D v ⊆ ZFSet.prod O O := Filling.pairSep_subset
  refine Iff.trans ?_ (sameRaw_iff hR ht)
  refine forall₂_congr fun ξ hξ ↦ forall₂_congr fun η hη ↦ iff_congr Iff.rfl ?_
  exact (pair_mem_twist.trans (by simp only [hξ, hη, true_and]; rfl)).symm

/-- The iterands are described by a first-order formula. -/
theorem exists_codingStage_formula (M : CTM.{u}) :
    ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
      ∀ (raw C L D : ZFSet.{u}) (N : Set ZFSet.{u}) [TransitiveModel N], M.carrier ⊆ N →
        ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) raw →
        C ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
        ∀ R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier), ∀ g ∈ N, ∀ α,
          (Φ N (stageEnv R g (aleph1In M.carrier) (ZFSet.pair α (tuple [C, L, D, raw, ∅]))) ↔
            IsCodingStage M raw C L D g α R) := by
  have h1 := (limRaw_def.{u} 5).and (sameRaw_def 8 4 6)
  have h2 := PureFormula.bex 5 ((insert_def.{u} 0 0 6).and (PureFormula.ex
    (((PureDelta0.pair_mem 1 0 3).toPureFormula).and (PureFormula.ex
      ((valueRaw_def 0 1 10 11).and (twistRaw_def 11 6 5 0 3 9))))))
  obtain ⟨Ψ, hΨ, h⟩ := exists_tuple_formula (h1.or h2) 6
  refine ⟨_, hΨ.reindex (fun | 0 => 3 | n + 1 => n), fun raw C L D N _ hs hraw hC R hR g hg α ↦ ?_⟩
  have he : (stageEnv R g (aleph1In M.carrier) (ZFSet.pair α (tuple [C, L, D, raw, ∅]))) ∘
      (fun | 0 => 3 | n + 1 => n : ℕ → ℕ) = envCons (tuple [α, C, L, D, raw, ∅])
        (stageEnv R g (aleph1In M.carrier) (ZFSet.pair α (tuple [C, L, D, raw, ∅]))) := by
    funext i
    match i with
    | 0 => rfl
    | _ + 1 => rfl
  simp only [he]
  refine (h N _ _ rfl).trans (or_congr (and_congr limRaw_iff (sameRaw_iff hR hC)) ?_)
  refine exists_congr fun a ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun F₀ ↦
    ?_
  constructor
  · rintro ⟨-, hF, v, -, h1, h2⟩
    have hF : ZFSet.pair a F₀ ∈ raw := hF
    have hF₀ := (ZFSet.pair_mem_prod.mp (hraw.1 hF)).2
    obtain rfl : v = fsEvalRel M.carrier F₀ g := (valueRaw_iff hF₀).mp h1
    exact ⟨hF, (twistRaw_iff hR).mp h2⟩
  · rintro ⟨hF, h2⟩
    have hF₀ := (ZFSet.pair_mem_prod.mp (hraw.1 hF)).2
    exact ⟨hs (trans fsNicePreorders_mem hF₀), hF, _, fsEvalRel_mem_ext (N := N) hs hF₀ hg,
      (valueRaw_iff hF₀).mpr rfl, (twistRaw_iff hR).mpr h2⟩

/-! ### The iteration -/

/-- All iterands of the iteration are as described. -/
def IsCodingBook (raw C L D : ZFSet.{u}) (B : Book M) : Prop :=
  ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (_ : IsGeneric (B.poset (B.index_lt hα)) K), IsCodingStage M raw C L D
      (genericSet (B.poset (B.index_lt hα)) K) α (B.rel hα K)

namespace IsCodingSetup

variable (S : IsCodingSetup M V e d c raw C L D)
include S

/-- There is an iteration of this kind. -/
theorem exists_isCodingBook : ∃ B : Book M, IsCodingBook raw C L D B := by
  obtain ⟨Φ, hΦ, hspec⟩ := exists_codingStage_formula M
  have hC := S.cohen_sub
  rw [← S.aleph1] at hC
  obtain ⟨k, z, hT, -⟩ := S.table
  obtain ⟨k', z', hT'⟩ := S.cohen_table
  have key (B : Book M) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u})
      (hR : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :=
    hspec raw C L D (M.extend _ hK).carrier (subset_genericExtension _ hK.one_mem) S.raw_func hC
      R hR _ (genericSet_mem_genericExtension _ hK.toIsFilter) α
  have hp : tuple [C, L, D, raw, ∅] ∈ M.carrier := by
    refine tuple_mem fun x hx ↦ ?_
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    exacts [S.ground hT'.L_mem, S.ground hT.L_mem, S.ground hT.D_mem, S.raw_mem, empty_mem _]
  obtain ⟨B, hB⟩ := exists_generic_book M hΦ hp fun B α hα K hK ↦ by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hg : genericSet (B.poset (B.index_lt hα)) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    rcases isLim_or_succ (isOrdinal_aleph2In.mem hα) with hl | ⟨a, ha, rfl⟩
    · exact ⟨C, hs (S.ground hT'.L_mem), hC, (key B hα hK C hC).mpr (.inl ⟨hl, rfl⟩)⟩
    · have ha2 := isOrdinal_aleph2In.isTransitive _ hα ha
      have hF := pair_apply_mem (isFunction_of_isFunc S.raw_func)
        ((dom_eq_of_isFunc S.raw_func).symm ▸ ha2)
      refine ⟨_, twist_mem (hs aleph1In_mem) (hs (S.ground hT.L_mem)) (hs (S.ground hT.D_mem))
        (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs
          (apply_mem_codomain S.raw_func ha2) hg), Filling.pairSep_subset,
            (key B hα hK _ Filling.pairSep_subset).mpr (.inr ⟨a, ha, rfl, _, hF, rfl⟩)⟩
  exact ⟨B, fun α hα K hK ↦ (key B hα hK _ (rel_subset B hα K)).mp (hB α hα K hK)⟩

/-- Every iterand is the twist of a table. -/
theorem exists_twist (h : IsCodingStage M raw C L D g α R) (hN : M.carrier ⊆ N) (hg : g ∈ N) :
    ∃ L' D' k z, IsOrderTable V L' D' k z ∧ D' ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧
      ∃ v ∈ N, R = twist (aleph1In V) L' D' v := by
  rcases h with ⟨-, rfl⟩ | ⟨a, -, -, F₀, hF, rfl⟩
  · obtain ⟨k, z, h⟩ := S.cohen_table
    exact ⟨_, ∅, k, z, h, ZFSet.empty_subset _, ∅, empty_mem N,
      (h.twist_eq (fun _ _ ↦ ZFSet.notMem_empty _) S.cohen_sub).symm⟩
  · obtain ⟨k, z, h, -⟩ := S.table
    exact ⟨L, D, k, z, h, S.support, _, fsEvalRel_mem_ext (N := N) hN
      (ZFSet.pair_mem_prod.mp (S.raw_func.1 hF)).2 hg, by rw [S.aleph1]⟩

/-- Every iterand is centred. -/
theorem exists_centring (h : IsCodingStage M raw C L D g α R) (hN : M.carrier ⊆ N) (hg : g ∈ N) :
    ∃ I W, IsCentring N (aleph1In M.carrier) R I W := by
  rcases h with ⟨-, rfl⟩ | ⟨a, -, -, F₀, hF, rfl⟩
  · obtain ⟨x, i, B, hB⟩ := Avoid.exists_codes (N := M.carrier)
    obtain ⟨I, W, h⟩ := isCentring_cohen hB S.code.mem S.code.total S.code.surj S.cohen_order
    exact ⟨I, W, h.up hN⟩
  · obtain ⟨k, z, h, h'⟩ := S.table
    rw [S.aleph1]
    exact h.isCentring S.support h' (S.ground.trans hN) (fsEvalRel_mem_ext (N := N) hN
      (ZFSet.pair_mem_prod.mp (S.raw_func.1 hF)).2 hg)

variable {B : Book M} (hB : IsCodingBook raw C L D B)
include hB

theorem isPreorder (hα : α ∈ aleph2In M.carrier) :
    FSIsPreorder M.carrier α (fsIterLe M.carrier B.f α) (apply B.f α) := by
  refine (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hα) (Book.name_mem hα)).mpr
    fun K hK ↦ ?_
  obtain ⟨L', D', k, z, h, -, v, -, hR⟩ := S.exists_twist (N := (M.extend _ hK).carrier)
    (hB α hα K hK) (subset_genericExtension _ hK.one_mem)
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  change (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ B.rel hα K) ∧
    (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ B.rel hα K) ∧
      ∀ ξ η ζ, ZFSet.pair ξ η ∈ B.rel hα K → ZFSet.pair η ζ ∈ B.rel hα K →
        ZFSet.pair ξ ζ ∈ B.rel hα K
  rw [hR, S.aleph1]
  exact ⟨fun ξ hξ ↦ h.twist_refl hξ, fun ξ hξ ↦ h.twist_top hξ, fun ξ η ζ ↦ h.twist_trans⟩

/-- The iterands are `σ`-centred. -/
theorem isSigmaCentredIn (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) : IsSigmaCentredIn (M.extend _ hK).carrier
      (fsStagePoset M B.mem B.func (B.index_lt hα) (Book.name_mem hα) (S.isPreorder hB hα) hK) :=
  let ⟨_, _, h⟩ := S.exists_centring (N := (M.extend _ hK).carrier) (hB α hα K hK)
    (subset_genericExtension _ hK.one_mem)
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  h.isSigmaCentredIn rfl rfl

/-- All stages use their iterands. -/
theorem good (hα : α ∈ aleph2In M.carrier) : B.Good α :=
  ⟨S.isPreorder hB hα, (fsIter_isCCC_iff M B.mem B.func (B.index_lt hα) (Book.name_mem hα)
    (S.isPreorder hB hα) (fsIter_hasCCC M B.mem B.func α (B.index_lt hα))).mpr fun _ hK ↦
      isSigmaCentredIn_implies_hasCCC _ (S.isSigmaCentredIn hB hα hK)⟩

theorem centredAt {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)
    (hα : α ∈ aleph2In M.carrier) : CentredAt hG hα := by
  have hK := res_gen hG (B.index_lt hα)
  obtain ⟨_, _, h⟩ := S.exists_centring (N := (M.extend _ hK).carrier) (hB α hα _ hK)
    (subset_genericExtension _ hK.one_mem)
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  exact h.exists_map (ground_subset hG (B.index_lt hα) aleph1In_mem)

omit [TransitiveModel V] S in
theorem _root_.TopologyByExample.IndependentSplitting.IsCodingBook.rel_of_lim
    (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) : B.rel hα K = C := by
  rcases hB α hα K hK with ⟨-, h⟩ | ⟨a, -, rfl, -⟩
  exacts [h, (not_isLim_succ hl).elim]

theorem cohenAt (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) : CohenAt B c hα := by
  intro K hK ξ hξ η hη p hp q hq h1 h2
  rw [hB.rel_of_lim hα hl hK]
  refine (S.cohen_order ξ hξ η hη).trans ⟨?_, fun h ↦ ⟨p, hp, q, hq, h1, h2, h⟩⟩
  rintro ⟨p', -, q', -, h3, h4, h5⟩
  exact S.code_unique _ _ _ h1 h3 ▸ S.code_unique _ _ _ h2 h4 ▸ h5

end IsCodingSetup

end TopologyByExample.IndependentSplitting
