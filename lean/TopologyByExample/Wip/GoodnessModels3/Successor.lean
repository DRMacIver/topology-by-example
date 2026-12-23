/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.GoodnessModels.Stages
public import TopologyByExample.Wip.GoodnessModels2.PatternStep
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.RandomGuess.Coordinate
import TopologyByExample.Forcing.SuppliedRates.Hereditary
import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.GoodnessModels.Bounded

/-!
# Successor stages as extensions by the iterand

Let `K` be a countable elementary submodel which contains a finite-support iteration, and let `K_β`
be its extension by the restriction of the generic filter to `β`. The next stage is an extension by
the filter which is generic for the iterand. We show that this filter and `K_β` determine the filter
of the next stage. So the subsets of a set in `K` which belong to `K_{β+1}` belong to the extension
of `K_β` by the iterand. Hence `K_{β+1}` is good if the extension by the iterand is good. This
applies to the Mathias–Prikry forcing of a filter.

* `iterand`, `iterand_generic`: the iterand and its generic filter;
* `HasPowers`: submodels which contain large sets of hereditarily small sets;
* `BookBase.cccBase_iterand`: the extensions of `K` can be extended by the iterands;
* `BookBase.mem_iterand_of_subset`: comparison of the two extensions;
* `BookBase.goodAt_mathias`: the stages with the Mathias–Prikry forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit Forcing.Book IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {Z : Set ZFSet.{u}}
variable {A C I K U b e h p q α β θ l χ : ZFSet.{u}}

/-! ### The iterand and its generic filter -/

/-- The generic filter for the iterand at the stage `β`. -/
def iterandFilter (B : Book M) (G : Set ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) :
    Set ZFSet.{u} :=
  {ξ | ξ ∈ aleph1In M.carrier ∧ ∃ q ∈ G, q ∈ fsDomain M.carrier (insert β β) ∧ β ∈ dom q ∧
    ZFSet.pair (apply q β) ξ ∈ B.rel hβ (B.res G β)}

/-- The iterand at the stage `β`, as a poset of the model of this stage. -/
noncomputable def iterand (hG : IsGeneric (B.poset B.index_top) G)
    (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β) : ForcingPoset (St hG (B.index_lt hβ)) :=
  fsStagePoset M B.mem B.func (B.index_lt hβ) (name_mem hβ) hg.1 (res_gen hG (B.index_lt hβ))

section Iterand

variable (hG : IsGeneric (B.poset B.index_top) G) (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β)

theorem iterand_P : (iterand hG hβ hg).P = aleph1In M.carrier := rfl

theorem iterand_le : (iterand hG hβ hg).le = B.rel hβ (B.res G β) := rfl

theorem iterand_one : (iterand hG hβ hg).one = ∅ := rfl

/-- The filter for the iterand is generic over the model of the stage. -/
theorem iterand_generic : IsGeneric (iterand hG hβ hg) (iterandFilter B G hβ) := by
  have hX := isGenExt_succ hG hβ hg
  refine ⟨⟨fun ξ hξ ↦ hξ.1, ?_, fun ξ η hξ hη h ↦ hX.upward ξ hξ η hη h,
    fun ξ η hξ hη ↦ hX.directed ξ hξ η hη⟩, fun D hD hd ↦ hX.meets D hD fun ξ hξ ↦ ?_⟩
  · obtain ⟨ξ, hξ⟩ := hX.nonempty
    exact hX.upward ξ hξ _ (iterand hG hβ hg).one_mem_P ((iterand hG hβ hg).le_one ξ hξ.1)
  · obtain ⟨η, hη, h⟩ := hd ξ hξ
    exact ⟨η, hη, h.mem_left, h⟩

theorem iterand_ccc : HasCCC (St hG (B.index_lt hβ)) (iterand hG hβ hg) :=
  (fsIter_isCCC_iff M B.mem B.func (B.index_lt hβ) (name_mem hβ) hg.1
    (fsIter_hasCCC M B.mem B.func β (B.index_lt hβ))).mp hg.2 _ (res_gen hG (B.index_lt hβ))

include hG hg in
/-- A condition of the next stage belongs to the filter if and only if its restriction and its last
coordinate do. -/
theorem mem_iff_iterandFilter (hq : q ∈ fsDomain M.carrier (insert β β)) :
    q ∈ G ↔ restrict q β ∈ G ∧ ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair β ξ ∈ q →
      ξ ∈ iterandFilter B G hβ := by
  have hl := B.index_lt hβ
  have hi := B.index_succ hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hgl := res_gen hG hl
  have hgi := res_gen hG hi
  have hpre := (fsIter_isPreorder_iff M B.mem B.func hl (name_mem hβ)).mp hg.1 _ hgl
  constructor
  · intro h
    refine ⟨(restrict_mem_res hi hl hs hgi ⟨h, hq⟩).1.1, fun ξ hξ h1 ↦ ⟨hξ, q, h, hq,
      mem_dom.mpr ⟨ξ, h1⟩, ?_⟩⟩
    rw [apply_eq hi hq h1]
    exact hpre.1 ξ hξ
  · rintro ⟨h1, h2⟩
    have hr : restrict q β ∈ B.res G β := ⟨h1, restrict_mem_domain hi hl hs hq⟩
    by_cases hd : β ∈ dom q
    · obtain ⟨h3, h4⟩ := dom_apply hi hq hd
      obtain ⟨-, p, hp, hpd, hβp, h5⟩ := h2 _ h3 h4
      obtain ⟨u, hu, h6⟩ := exists_forces_rel hβ hgl h5
      obtain ⟨v, hv, h7, h8⟩ := hgl.directed hu hr
      have hv' : v ∈ B.res G (insert β β) := ⟨hv.1, domain_mono hi hl hs hv.2⟩
      obtain ⟨w, hw, h9, h10⟩ := hgi.directed (⟨hp, hpd⟩ : p ∈ B.res G (insert β β)) hv'
      have hwd := ((le_iff hi).mp h9).2.2.1 hβp
      have hwv : (B.poset hl).Le (restrict w β) v := by
        have h11 := fsIter_le_restrict (book := B.f) hi hl hs h10
        have h12 : restrict v β = v := by
          ext x
          rw [mem_restrict]
          refine ⟨fun h ↦ h.1, fun h3 ↦ ?_⟩
          obtain ⟨γ, hγ, η, -, rfl⟩ := ZFSet.mem_prod.mp
            (((mem_fsDomain (B.index_mem hl)).mp hv.2).2.1 h3)
          exact ⟨h3, γ, hγ, η, rfl⟩
        rwa [h12] at h11
      have hwr : restrict w β ∈ B.res G β :=
        ⟨(restrict_mem_res hi hl hs hgi hw).1.1, restrict_mem_domain hi hl hs hw.2⟩
      have hlt {a b c : ZFSet.{u}} := (B.poset hl).le_trans (p := a) (q := b) (r := c)
      -- the last coordinate of `w` is below that of `q`
      have hle : (B.poset hi).Le w q := by
        refine le_of_restrict hβ hw.2 hq hwd (hlt hwv h8) fun _ _ ↦ ?_
        refine (fsNameMem_iff_forall_generic M B.mem B.func hl (name_mem hβ) hwr.2
          (dom_apply hi hw.2 hwd).1 h3).mpr fun L hL hwL ↦ ?_
        refine ((fsIter_isPreorder_iff M B.mem B.func hl (name_mem hβ)).mp hg.1 _ hL).2.2 _ _ _
          (rel_of_le hβ hg hL h9 hβp hwL) ?_
        exact (fsNameMem_iff_forall_generic M B.mem B.func hl (name_mem hβ)
          hu.2 (dom_apply hi hpd hβp).1 h3).mp h6 L hL (hL.upward hwL hu.2 (hlt hwv h7))
      exact (hgi.upward hw hq hle).1
    · have h3 : restrict q β = q := by
        ext x
        rw [mem_restrict]
        refine ⟨fun h ↦ h.1, fun h3 ↦ ?_⟩
        obtain ⟨γ, hγ, η, -, rfl⟩ := ZFSet.mem_prod.mp
          (((mem_fsDomain (B.index_mem hi)).mp hq).2.1 h3)
        rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
        · exact (hd (mem_dom.mpr ⟨η, h3⟩)).elim
        · exact ⟨h3, γ, hγ, η, rfl⟩
      exact h3 ▸ h1

variable (B) in
include B hβ in
/-- Adding a last coordinate to a condition for the stage `β`. -/
theorem insert_last {v ξ : ZFSet.{u}} (hv : v ∈ fsDomain M.carrier β)
    (hξ : ξ ∈ aleph1In M.carrier) : insert (ZFSet.pair β ξ) v ∈ fsDomain M.carrier (insert β β) ∧
      restrict (insert (ZFSet.pair β ξ) v) β = v := by
  have hl := B.index_lt hβ
  have hi := B.index_succ hβ
  have h1 := (insert_le (B := B) hβ hv hξ (empty_mem_fsDomain (B.index_mem hi))
    ((B.poset hl).le_trans ((B.poset hl).le_one v hv) (by
      rw [show restrict (∅ : ZFSet.{u}) β = ∅ from by ext; simp [mem_restrict]]
      exact (B.poset hl).le_refl _ (B.poset hl).one_mem_P)) fun _ h ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp h
        exact (ZFSet.notMem_empty _ hy).elim).mem_left
  refine ⟨h1, ?_⟩
  ext w
  rw [mem_restrict]
  constructor
  · rintro ⟨h3, γ, hγ, η, rfl⟩
    rcases ZFSet.mem_insert_iff.mp h3 with h3 | h3
    · exact (ZFSet.mem_irrefl β ((ZFSet.pair_inj.mp h3).1 ▸ hγ)).elim
    · exact h3
  · intro h3
    obtain ⟨γ, hγ, η, -, rfl⟩ := ZFSet.mem_prod.mp
      (((mem_fsDomain (B.index_mem hl)).mp hv).2.1 h3)
    exact ⟨ZFSet.mem_insert_of_mem _ h3, γ, hγ, η, rfl⟩

include hG hg in
/-- The relation of the iterand is given by the order of the next stage. -/
theorem rel_iff {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) :
    ZFSet.pair ξ η ∈ B.rel hβ (B.res G β) ↔ ∃ w ∈ quot G (B.index_lt hβ) (insert β β),
      ∃ p ∈ fsDomain M.carrier (insert β β), ZFSet.pair w p ∈ fsIterLe M.carrier B.f (insert β β) ∧
        ZFSet.pair β ξ ∈ w ∧ ZFSet.pair β η ∈ p := by
  have hl := B.index_lt hβ
  have hi := B.index_succ hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hgl := res_gen hG hl
  constructor
  · intro h
    obtain ⟨v, hv, h1⟩ := exists_forces_rel hβ hgl h
    obtain ⟨h2, h3⟩ := insert_last B hβ hv.2 hξ
    obtain ⟨h4, h5⟩ := insert_last B hβ (empty_mem_fsDomain (B.index_mem hl)) hη
    have h6 := ZFSet.mem_insert (ZFSet.pair β η) ∅
    refine ⟨_, (mem_quot hG hl hi hs).mpr ⟨h2, h3.symm ▸ hv.1⟩, _, h4, ?_,
      ZFSet.mem_insert _ _, h6⟩
    exact insert_le hβ hv.2 hξ h4 (h5.symm ▸ (B.poset hl).le_one v hv.2) fun _ _ ↦
      (apply_eq hi h4 h6).symm ▸ h1
  · rintro ⟨w, hw, p, hp, hle, h1, h2⟩
    obtain ⟨hwd, hwG⟩ := (mem_quot hG hl hi hs).mp hw
    have h3 := rel_of_le hβ hg hgl hle (mem_dom.mpr ⟨η, h2⟩)
      ⟨hwG, restrict_mem_domain hi hl hs hwd⟩
    rwa [apply_eq hi hwd h1, apply_eq hi hp h2] at h3

end Iterand

/-! ### Submodels with large sets of hereditarily small sets -/

/-- The submodel `K` contains the set `H(χ)` and a smaller regular cardinal `l` such that all
conditions and all pairs of a countable ordinal and an item form sets in `H(l)`. -/
structure HasPowers (M : CTM.{u}) (K l χ : ZFSet.{u}) : Prop where
  /-- The cardinal `χ`. -/
  regular : IsRegularCardinalIn M.carrier χ
  /-- The cardinal `χ` belongs to the model. -/
  mem : χ ∈ M.carrier
  /-- The set `H(χ)` belongs to the submodel. -/
  hered : heredCardLtIn M.carrier χ ∈ K
  /-- The cardinal `l`. -/
  regular' : IsRegularCardinalIn M.carrier l
  /-- The cardinal `l` is smaller. -/
  lt : l ∈ χ
  /-- The cardinal `l` belongs to the submodel. -/
  mem' : l ∈ K
  /-- The cardinal `l` is larger than `ℵ₁`. -/
  aleph1_lt : aleph1In M.carrier ∈ l
  /-- The conditions. -/
  domain : fsDomain M.carrier (aleph2In M.carrier) ∈ heredCardLtIn M.carrier l
  /-- The items. -/
  items : ZFSet.prod (aleph1In M.carrier) (items (aleph1In M.carrier)) ∈ heredCardLtIn M.carrier l

namespace BookBase

variable (h' : BookBase B θ K I) (hw : HasPowers M K l χ) (hG : IsGeneric (B.poset B.index_top) G)

include h' hw

theorem domain_hered (hα : B.Index α) : fsDomain M.carrier α ∈ heredCardLtIn M.carrier l :=
  subset_mem_heredCardLtIn_of_mem (h'.model.trans hw.mem') hw.regular'.1
    (fsDomain_mem (B.index_mem hα)) hw.domain (domain_mono B.index_top hα (B.index_subset hα))

include hG in
/-- The cardinal `l` is regular at each stage. -/
theorem regular_st (hα : B.Index α) : IsRegularCardinalIn (St hG hα) l :=
  isRegularCardinalIn_of_mem_heredCardLtIn M (B.poset hα) (h'.model.trans hw.mem') hw.regular'
    (hw.regular'.1.1.isTransitive.mem_trans omega_mem_aleph1In hw.aleph1_lt)
      (h'.domain_hered hw hα) (res_gen hG hα)

/-- The set `H(l)` of the stage `α` belongs to the extension of the submodel. -/
theorem hered_st (hα : B.Index α) (hαK : α ∈ K) :
    heredCardLtIn (St hG hα) l ∈ subSt G K hα := by
  have hb := h'.base hα hαK
  have hlM := h'.model.trans hw.mem'
  refine SuppliedRates.heredCardLtIn_mem_extend (res_gen hG hα) h'.model
    (h'.model_st hG hα hαK) hb.P_mem hb.one_mem hw.mem hw.regular
      (hw.regular.1.1.isTransitive.mem_trans (hw.regular'.1.1.isTransitive.mem_trans
        omega_mem_aleph1In hw.aleph1_lt) hw.lt) ?_ hw.hered hw.lt hw.mem' (h'.regular_st hw hG hα).1
  obtain ⟨h1, κ, hκ, h2⟩ := (mem_heredCardLtIn hlM hw.regular'.1).mp (h'.domain_hered hw hα)
  exact (mem_heredCardLtIn hw.mem hw.regular.1).mpr
    ⟨h1, κ, hw.regular.1.1.isTransitive.mem_trans hκ hw.lt, h2⟩

/-- The set `H(l)` of the ground model is contained in that of the stage `α`. -/
theorem hered_subset (hα : B.Index α) (hA : A ∈ heredCardLtIn M.carrier l) :
    A ∈ heredCardLtIn (St hG hα) l := by
  have hlM := h'.model.trans hw.mem'
  have hN := ground_subset hG hα
  obtain ⟨h1, κ, hκ, f, hf, h2⟩ := (mem_heredCardLtIn hlM hw.regular'.1).mp hA
  exact (mem_heredCardLtIn (hN hlM) (h'.regular_st hw hG hα).1).mpr ⟨hN h1, κ, hκ, f, hN hf, h2⟩

/-- Power sets in the sense of the stage `α` belong to the extension of the submodel. -/
theorem power_st (hα : B.Index α) (hαK : α ∈ K) (hA : A ∈ subSt G K hα)
    (hAl : A ∈ heredCardLtIn (St hG hα) l) : powersetIn (St hG hα) A ∈ subSt G K hα := by
  have hm := h'.model_st hG hα hαK
  have hl := ground_subset hG hα (h'.model.trans hw.mem')
  have hr := (h'.regular_st hw hG hα).1
  have he : powersetIn (St hG hα) A = ZFSet.sep (· ⊆ A) (heredCardLtIn (St hG hα) l) := by
    ext x
    rw [mem_powersetIn (hm.trans hA), ZFSet.mem_sep]
    refine ⟨fun h ↦ ⟨subset_mem_heredCardLtIn_of_mem hl hr h.1 hAl h.2, h.2⟩,
      fun h ↦ ⟨((mem_heredCardLtIn hl hr).mp h.1).1, h.2⟩⟩
  rw [he]
  exact hm.sep (h'.hered_st hw hG hα hαK) (R := fun ρ ↦ ρ 0 ⊆ ρ 1) (by bounded) [A]
    (by simpa using hA) fun _ _ ↦ Iff.rfl

variable (hβ : β ∈ aleph2In M.carrier) (hβK : β ∈ K) (hβK' : insert β β ∈ K) (hg : B.Good β)

include hβK hβK'

/-- The extension of the submodel at the stage `β` can be extended by the iterand. -/
theorem cccBase_iterand : CccBase (M := M.extend _ (res_gen hG (B.index_lt hβ)))
    (iterand hG hβ hg) θ (subSt G K (B.index_lt hβ)) := by
  have hl := B.index_lt hβ
  have hi := B.index_succ hβ
  have hm := h'.model_st hG hl hβK
  have hS {x : ZFSet.{u}} (hx : x ∈ K) := h'.sub_st hG hl hβK hx
  have hO := hS (h'.model.aleph1 hβK)
  have hlM := h'.model.trans hw.mem'
  refine ⟨hm, iterand_ccc hG hβ hg, hO, ?_, ?_, ?_⟩
  · have he : B.rel hβ (B.res G β) = ZFSet.sep (fun x ↦ ∃ ξ ∈ aleph1In M.carrier,
        ∃ η ∈ aleph1In M.carrier, x = ZFSet.pair ξ η ∧ ∃ w ∈ quot G hl (insert β β),
          ∃ p ∈ fsDomain M.carrier (insert β β), ZFSet.pair w p ∈
            fsIterLe M.carrier B.f (insert β β) ∧ ZFSet.pair β ξ ∈ w ∧ ZFSet.pair β η ∈ p)
              (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) := by
      ext x
      rw [ZFSet.mem_sep]
      constructor
      · intro hx
        have hx' := (iterand hG hβ hg).le_subset hx
        obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp hx'
        exact ⟨hx', ξ, hξ, η, hη, rfl, (rel_iff hG hβ hg hξ hη).mp hx⟩
      · rintro ⟨-, ξ, hξ, η, hη, rfl, h⟩
        exact (rel_iff hG hβ hg hξ hη).mpr h
    rw [iterand_le, he]
    exact hm.sep (TreePoset.model_prod_mem hm hO hO) (R := fun ρ ↦ ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1,
      ρ 0 = ZFSet.pair ξ η ∧ ∃ w ∈ ρ 2, ∃ p ∈ ρ 3, ZFSet.pair w p ∈ ρ 4 ∧ ZFSet.pair (ρ 5) ξ ∈ w ∧
        ZFSet.pair (ρ 5) η ∈ p) (by bounded)
      [aleph1In M.carrier, quot G hl (insert β β), fsDomain M.carrier (insert β β),
        fsIterLe M.carrier B.f (insert β β), β]
      (by simp [hO, h'.quot_mem_st hG hl hβK hi hβK', hS (h'.domain_mem hi hβK'),
        hS (h'.order_mem hi hβK'), hS hβK]) fun _ _ ↦ Iff.rfl
  · exact hm.countable_subset (hm.omega_mem hO) isCountableIn_omega ZFSet.omega_zero
  · exact hm.hered (h'.power_st hw hG hl hβK hO (h'.hered_subset hw hG hl
      (ordinal_mem_heredCardLtIn hlM hw.regular'.1 hw.aleph1_lt)))

/-- The subsets of `I` which belong to the extension of the submodel at the next stage belong to the
extension of `K_β` by the iterand. -/
theorem mem_iterand_of_subset (hC : C ∈ subSt G K (B.index_succ hβ)) (hCI : C ⊆ I) :
    C ∈ genericSubmodel (iterand hG hβ hg) (subSt G K (B.index_lt hβ)) (iterandFilter B G hβ) := by
  have hl := B.index_lt hβ
  have hi := B.index_succ hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hb := h'.cccBase_iterand hw hG hβ hβK hβK' hg
  have hH := iterand_generic hG hβ hg
  have hm' := hb.extend hH
  have hS {x : ZFSet.{u}} (hx : x ∈ K) := h'.sub_st hG hl hβK hx
  have hS' {x : ZFSet.{u}} (hx : x ∈ subSt G K hl) := hb.sub hH hx
  have hX := RandomGuess.genericSet_extend hb.model hb.one_mem hH.one_mem hb.P_mem hH
  obtain ⟨E, hE, hT⟩ := h'.exists_table_mem hG hi hβK' hC
  have hT' := hT _ fun _ h ↦ h
  let F := ZFSet.sep (fun q ↦ ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair β ξ ∈ q →
    ξ ∈ genericSet (iterand hG hβ hg) (iterandFilter B G hβ)) (quot G hl (insert β β))
  have hF := hm'.sep (hS' (h'.quot_mem_st hG hl hβK hi hβK')) (P := fun q ↦
    ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair β ξ ∈ q →
      ξ ∈ genericSet (iterand hG hβ hg) (iterandFilter B G hβ))
    (R := fun ρ ↦ ∀ ξ ∈ ρ 1, ZFSet.pair (ρ 2) ξ ∈ ρ 0 → ξ ∈ ρ 3) (by bounded)
      [aleph1In M.carrier, β, genericSet (iterand hG hβ hg) (iterandFilter B G hβ)]
        (by simp [hS' (hS (h'.model.aleph1 hβK)), hS' (hS hβK), hX]) fun _ _ ↦ Iff.rfl
  have hFm (q : ZFSet.{u}) : q ∈ F ↔ q ∈ B.res G (insert β β) := by
    rw [ZFSet.mem_sep, mem_quot hG hl hi hs]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩
      exact ⟨(mem_iff_iterandFilter hG hβ hg h1).mpr ⟨h2, fun ξ hξ h ↦
        (mem_genericSet hH.subset).mp (h3 ξ hξ h)⟩, h1⟩
    · rintro ⟨h1, h2⟩
      obtain ⟨h3, h4⟩ := (mem_iff_iterandFilter hG hβ hg h2).mp h1
      exact ⟨⟨h2, h3⟩, fun ξ hξ h ↦ (mem_genericSet hH.subset).mpr (h4 ξ hξ h)⟩
  have he : C = ZFSet.sep (fun i ↦ ∃ q ∈ F, ZFSet.pair q i ∈ E) I := by
    ext i
    rw [ZFSet.mem_sep]
    constructor
    · intro hi
      obtain ⟨q, hq, h⟩ := (hT'.mem_iff i (hCI hi)).mp hi
      exact ⟨hCI hi, q, (hFm q).mpr hq, h⟩
    · rintro ⟨hi, q, hq, h⟩
      exact (hT'.mem_iff i hi).mpr ⟨q, (hFm q).mp hq, h⟩
  rw [he]
  exact hm'.sep (hS' (hS h'.index)) (R := fun ρ ↦ ∃ q ∈ ρ 1, ZFSet.pair q (ρ 0) ∈ ρ 2)
    (by bounded) [F, E] (by simpa using ⟨hF, hS' (hS hE)⟩) fun _ _ ↦ Iff.rfl

end BookBase

/-- **Stages with the Mathias–Prikry forcing.** Let the iterand at the stage `β` be the
Mathias–Prikry forcing of `U`. If `U` treats the proposals in `K_β`, then the extension of `K` at
the next stage is good. -/
theorem BookBase.goodAt_mathias (h' : BookBase B θ K (items (aleph1In M.carrier)))
    (hw : HasPowers M K l χ) (hG : IsGeneric (B.poset B.index_top) G)
    (hR : Rich (aleph1In M.carrier) K) (hβ : β ∈ aleph2In M.carrier) (hβK : β ∈ K)
    (hβK' : insert β β ∈ K) (hg : B.Good β) (hPe : IsMathias (iterand hG hβ hg) U b)
    (hU : ∀ A ∈ U, ∀ A' ∈ U, A ∩ A' ∈ U) (hUK : U ∈ subSt G K (B.index_lt hβ))
    (hb : b ∈ subSt G K (B.index_lt hβ)) (hZ : Z ⊆ St hG (B.index_lt hβ)) (he : e ∈ M.carrier)
    (hh : h ∈ St hG (B.index_lt hβ))
    (ht : TreatsAt (subSt G K (B.index_lt hβ)) U Z (aleph1In M.carrier) e h
      (Model.height M.carrier K)) :
    GoodAt (subSt G K (B.index_succ hβ)) Z (aleph1In M.carrier) e h
      (Model.height M.carrier K) := by
  have hl := B.index_lt hβ
  have hi := B.index_succ hβ
  have hm := h'.model_st hG hl hβK
  have h1 := aleph1_st hG hl
  have hd := h'.height_st hG hl hβK
  have hb' := h'.cccBase_iterand hw hG hβ hβK hβK' hg
  have hH := iterand_generic hG hβ hg
  have hR' := h'.rich_st hG hl hβK hR
  have hpow := h'.power_st hw hG hl hβK (TreePoset.model_prod_mem hm hR'.base hR'.items)
    (h'.hered_subset hw hG hl hw.items)
  have key := goodAt_extend (M := M.extend _ (res_gen hG hl)) (Z := Z) (e := e) (h := h) hb' hH hPe
    hU hUK hb (h1.symm ▸ hR') (h1.symm ▸ hpow) hZ (ground_subset hG hl he) hh
      (by rw [h1, hd]; exact ht)
  rw [h1, hd] at key
  intro C hC hCe z hz hc
  have hCm := h'.mem_iterand_of_subset hw hG hβ hβK hβK' hg hC hCe.subset
  have hdown {Y : ZFSet.{u}} (hY : Y ∈ subSt G K hi) (hYz : Y ∈ zsect C z) : Y ∈ K := by
    obtain ⟨s, -, h2⟩ := mem_zsect.mp hYz
    exact h'.ground_st hG hi hβK' hY hR.sets (ZFSet.pair_mem_prod.mp (hCe.subset h2)).2
  obtain ⟨Y, h1Y, h2, h3, h4⟩ := key C hCm hCe z hz fun H ↦ by
    obtain ⟨Y, h2, h3, h4⟩ := hc H
    exact ⟨Y, hb'.sub hH (h'.sub_st hG hl hβK (hdown h2 h3)), h3, h4⟩
  obtain ⟨s, -, h5⟩ := mem_zsect.mp h2
  have h6 := hb'.ground hH h1Y hR'.sets (ZFSet.pair_mem_prod.mp (hCe.subset h5)).2
  exact ⟨Y, h'.sub_st hG hi hβK' (h'.ground_st hG hl hβK h6 hR.sets
    (ZFSet.pair_mem_prod.mp (hCe.subset h5)).2), h2, h3, h4⟩

end TopologyByExample.GoodnessModels
