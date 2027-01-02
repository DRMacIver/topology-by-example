/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductCofinal
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitRead
public import TopologyByExample.Forcing.Iteration.FiniteSupport.LateNames
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.HighSplitting.BoundCcc
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The levels of the open splitting iteration

Each set of natural numbers of the model of a stage without countable cofinal sequences belongs to
the model of an earlier stage. The sequence of the power sets of `ω` in the models of the stages
belongs to the final model, since these sets have nice names in the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel FSFrame OpenSplit

section

variable {V V' : Set ZFSet.{u}} {δ : ZFSet.{u}}

theorem LongCut.mono (h : LongCut V' δ) (hs : V ⊆ V') : LongCut V δ :=
  ⟨h.ord, h.nonempty, h.limit, fun f hf ↦ h.long f (hs hf)⟩

variable [TransitiveModel V]

theorem longCut_of_regular (hδ : δ ∈ V) (h : IsRegularUncountableIn V δ) : LongCut V δ where
  ord := h.1.1.1
  nonempty := ⟨_, h.2⟩
  limit _ hi := ⟨_, (isLimitOrdinal_of_isCardinalIn hδ h.1.1 h.1.2.1).2.2 _ hi,
    ZFSet.mem_insert _ _⟩
  long f hf hff := h.1.2.2 _ h.2 f hf hff

/-- Countable subsets are bounded. -/
theorem LongCut.bound (h : LongCut V δ) (hδ : δ ∈ V) {K : ZFSet.{u}} (hK : K ∈ V)
    (hc : IsCountableIn V K) (hs : K ⊆ δ) : ∃ x ∈ δ, K ⊆ x := by
  by_cases hne : K = ∅
  · obtain ⟨x, hx⟩ := h.nonempty
    exact ⟨x, hx, hne ▸ ZFSet.empty_subset _⟩
  obtain ⟨x, hx⟩ : ∃ x, x ∈ K := by
    by_contra! hn
    exact hne ((ZFSet.eq_empty _).2 hn)
  obtain ⟨f, hf, hr⟩ := exists_funsIn_ran_eq_of_isCountableIn hK hδ hs hc hx
  obtain ⟨hfm, hff⟩ := (mem_funsIn omega_mem hδ).1 hf
  obtain ⟨b, hb, hbf⟩ := h.long f hfm hff
  refine ⟨b, hb, fun y hy ↦ ?_⟩
  rw [← hr] at hy
  obtain ⟨n, hn⟩ := mem_ran.1 hy
  exact apply_eq_of_mem (isFunction_of_isFunc hff) hn ▸ hbf n (ZFSet.pair_mem_prod.1 (hff.1 hn)).1

end

namespace Run

variable {M : CTM.{u}} {ν R δ β : ZFSet.{u}} (S : Run M ν R)

theorem ccc (hδ : δ ∈ insert ν ν) : HasCCC M.carrier (S.P hδ) := by
  obtain ⟨k, hk⟩ := exists_colour (M := M) (R := R)
  exact hasCCC (I := S.I) hk hδ fun β hβ _ ↦ S.follows β hβ

theorem exists_colours : ∃ C, GroundColours S.I S.mem S.func C := by
  obtain ⟨k, hk⟩ := exists_colour (M := M) (R := R)
  exact exists_groundColours (I := S.I) hk S.follows

/-- **Capture.** A subset of a countable set of the ground model in a stage without countable
cofinal sequences belongs to an earlier stage. -/
theorem capture (hδ : δ ∈ insert ν ν) (hc : LongCut M.carrier δ) {X A : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hXc : IsCountableIn M.carrier X) (hA : A ∈ (S.N hδ).carrier)
    (hs : A ⊆ X) : ∃ β, ∃ hβ : β ∈ δ, A ∈ (S.N (S.I.stage_of_mem hδ hβ)).carrier := by
  have := M.model
  have hδm := S.I.stage_mem hδ
  obtain ⟨β, hβ, hK, h⟩ := S.I.no_new_limit hδ (S.ccc hδ)
    (fun h ↦ hc.nonempty.elim fun i hi ↦ ZFSet.notMem_empty i (h ▸ hi)) (fun β hβ ↦ by
      by_contra hn
      obtain ⟨j, hj, hβj⟩ := hc.limit β hβ
      rw [← eq_succ_of_notMem hc.ord hβ hn] at hj
      rcases ZFSet.mem_insert_iff.1 hj with rfl | h
      · exact ZFSet.mem_irrefl _ hβj
      · exact ZFSet.mem_asymm h hβj)
    omega_mem subset_rfl (fun K hK hKc hKs ↦ hc.bound hδm hK hKc hKs) (S.res_generic hδ)
    hX hXc hA hs
  refine ⟨β, hβ, ?_⟩
  have he := S.I.res_res (S.I.stage_of_mem hδ hβ) hδ ((S.I.ordinal hδ).isTransitive _ hβ) S.G
  have key : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (S.P (S.I.stage_of_mem hδ hβ)) K),
      K = S.I.res S.G β → A ∈ (M.extend _ hK).carrier →
        A ∈ (S.N (S.I.stage_of_mem hδ hβ)).carrier := by
    rintro K hK rfl h
    exact h
  exact key _ hK he h

/-- The reals of the stages, as a sequence in the final model. -/
theorem exists_levels : ∃ l ∈ S.F.carrier, ZFSet.IsFunc ν
    (powersetIn S.F.carrier (powersetIn S.F.carrier ZFSet.omega)) l ∧
    ∀ β (hβ : β ∈ ν), ∀ x, x ∈ apply l β ↔
      x ∈ (S.N (ZFSet.mem_insert_of_mem _ hβ)).carrier ∧ x ⊆ ZFSet.omega := by
  have hν := ZFSet.mem_insert ν ν
  have hw : ZFSet.omega.{u} ∈ S.F.carrier := omega_mem
  have hw' : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := powersetIn_mem hw
  have hPP := powersetIn_mem hP
  have hcL := S.I.conds_mem S.I.L_mem
  have hF' := funsIn_mem hw' (cntSubsetsIn_mem hcL)
  have hF := S.base hν hF'
  have hνm := S.base hν S.nmem
  have hK := S.res_generic hν
  have hg : genericSet (S.P hν) (S.I.res S.G ν) ∈ S.F.carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  let g' := genericSet (S.P hν) (S.I.res S.G ν)
  have hg' {t : ZFSet.{u}} : t ∈ g' ↔ t ∈ S.G ∧ t ∈ S.I.conds ν := mem_genericSet hK.subset
  let Q (β x : ZFSet.{u}) := ∃ F ∈ S.I.setNames ZFSet.omega,
    (∀ n ∈ ZFSet.omega, ∀ t ∈ apply F n, dom t ⊆ β) ∧
      ∀ n ∈ ZFSet.omega, n ∈ x ↔ ∃ t ∈ apply F n, t ∈ g'
  have hQ (β) (hβ : β ∈ ν) (x) (hx : x ⊆ ZFSet.omega) :
      Q β x ↔ x ∈ (S.N (ZFSet.mem_insert_of_mem _ hβ)).carrier := by
    have hβ' := ZFSet.mem_insert_of_mem ν hβ
    have hβm := S.I.stage_mem hβ'
    have hKβ := S.res_generic hβ'
    have hgβ {t : ZFSet.{u}} : t ∈ genericSet (S.P hβ') (S.I.res S.G β) ↔
        t ∈ S.G ∧ t ∈ S.I.conds β := mem_genericSet hKβ.subset
    constructor
    · rintro ⟨F, hF, hd, h⟩
      obtain ⟨hFm, hFf⟩ := (mem_funsIn hw' (cntSubsetsIn_mem hcL)).1 hF
      have he : x = nameValue ZFSet.omega F (genericSet (S.P hβ') (S.I.res S.G β)) := by
        ext n
        rw [mem_nameValue]
        refine ⟨fun hn ↦ ⟨hx hn, ?_⟩, fun ⟨hn, t, ht, htg⟩ ↦ (h n hn).2 ⟨t, ht, ?_⟩⟩
        · obtain ⟨t, ht, htg⟩ := (h n (hx hn)).1 hn
          obtain ⟨h1, h2⟩ := hg'.1 htg
          exact ⟨t, ht, hgβ.2 ⟨h1, (S.I.mem_conds_iff hβm S.I.L_mem (S.sub hβ')).2
            ⟨h2, hd n (hx hn) t ht⟩⟩⟩
        · obtain ⟨h1, h2⟩ := hgβ.1 htg
          exact hg'.2 ⟨h1, S.I.conds_mono hβm S.I.L_mem (S.sub hβ') h2⟩
      rw [he]
      exact nameValue_mem omega_mem (S.base hβ' hFm)
        (genericSet_mem_genericExtension _ hKβ.toIsFilter)
    · rintro ⟨τ, hτ, hτn, rfl⟩
      obtain ⟨F, hF, h1, h2⟩ := S.I.exists_nice_name S.mem S.func hβ' (S.ccc hβ') hw' hτ hτn
      have he := h2 _ hKβ hx
      refine ⟨F, hF, fun n hn t ht ↦ ?_, fun n hn ↦ ?_⟩
      · exact ((S.I.mem_conds_iff hβm S.I.L_mem (S.sub hβ')).1 (h1 n hn ht)).2
      · rw [← he, mem_nameValue, and_iff_right hn]
        refine exists_congr fun t ↦ and_congr_right fun ht ↦ ?_
        rw [hgβ, hg']
        exact and_congr_right fun _ ↦ ⟨fun h ↦ S.I.conds_mono hβm S.I.L_mem (S.sub hβ') h,
          fun _ ↦ h1 n hn ht⟩
  obtain ⟨l, hl, hlf, hlQ⟩ := exists_selector_of_definable hνm hPP
    (P := fun β y ↦ ∀ x ∈ powersetIn S.F.carrier ZFSet.omega, x ∈ y ↔ Q β x)
    (by unfold Q; zfdef) fun β hβ ↦ by
      have hβm := trans hνm hβ
      refine ⟨ZFSet.sep (Q β) (powersetIn S.F.carrier ZFSet.omega), (mem_powersetIn hP).2
        ⟨sep_mem_of_definable (by unfold Q; zfdef) hP, ZFSet.sep_subset⟩, fun x hx ↦ ?_⟩
      exact ZFSet.mem_sep.trans (and_iff_right hx)
  refine ⟨l, hl, hlf, fun β hβ x ↦ ?_⟩
  have hs := ((mem_powersetIn hP).1 (apply_mem_codomain hlf hβ)).2
  constructor
  · intro hx
    have hx' := hs hx
    have hxw := ((mem_powersetIn hw).1 hx').2
    exact ⟨(hQ β hβ x hxw).1 ((hlQ β hβ x hx').1 hx), hxw⟩
  · rintro ⟨hx, hxw⟩
    have hx' := (mem_powersetIn hw).2
      ⟨S.mono hν (ZFSet.mem_insert_of_mem _ hβ) (S.sub (ZFSet.mem_insert_of_mem _ hβ)) hx, hxw⟩
    exact (hlQ β hβ x hx').2 ((hQ β hβ x hxw).2 hx)

end Run

end TopologyByExample.Forcing.ProductModel
