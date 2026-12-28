/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.Generic
public import TopologyByExample.Forcing.Preservation.Hitting
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# What finite support iterations preserve

A sequence `T` of the ground model which hits the large sets (`EventuallyHits`) is kept by a finite
support iteration if each iterand satisfies the condition `HitsBelow`.

* `FSFrame.exists_code`: a subset of a countable set of the ground model is given by countably many
  antichains, whose conditions have their domains in one countable set.
* `FSFrame.exists_succ_table`: a subset of a set of the ground model in the extension by a successor
  stage is given by a table of the previous extension, whose rows are indexed by the conditions of
  the last iterand.
* `FSFrame.eventuallyHits_limit`: `T` is kept at a stage if it is kept in the ground model and at
  the successors of the earlier stages.
* `FSFrame.eventuallyHits_succ`: `T` is kept at a successor stage if the last iterand satisfies the
  condition.
* `FSFrame.eventuallyHits`: `T` is kept at all stages.

At a limit, let `D` be a large set, and let the countable set `S` contain the domains of the
conditions in a code of `D`. For `γ ∈ S` the generic filter up to the stage `γ + 1` gives a set of
an earlier extension which contains `D`. These countably many large sets are all hit from one point
on. A condition which forced `D` to miss a set hit by all of them would be incompatible with a
condition which agrees with the generic filter up to the last member of its domain in `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Of a finite set of ordinals, the members in `S` have a largest element. -/
theorem exists_last_mem {M : Set ZFSet.{u}} {d S : ZFSet.{u}} (hd : IsFiniteIn M d)
    (ho : ∀ γ ∈ d, ZFSet.IsOrdinal γ) :
    (∀ γ ∈ d, γ ∉ S) ∨ ∃ γ ∈ d, γ ∈ S ∧ ∀ δ ∈ d, δ ∈ S → δ ∈ insert γ γ := by
  by_cases h : ∃ γ ∈ d, γ ∈ S
  · obtain ⟨γ, ⟨hγ, hγS⟩, hm⟩ := (hd.finite.subset (t := {γ | γ ∈ d ∧ γ ∈ S})
      fun _ h ↦ h.1).exists_maximalFor ZFSet.rank _ h
    refine .inr ⟨γ, hγ, hγS, fun δ hδ hδS ↦ ?_⟩
    rcases (ho δ hδ).mem_trichotomous (ho γ hγ) with h | rfl | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact ZFSet.mem_insert _ _
    · exact absurd (hm ⟨hδ, hδS⟩ (ZFSet.rank_lt_of_mem h).le) (ZFSet.rank_lt_of_mem h).not_ge
  · exact .inl fun γ hγ hS ↦ h ⟨γ, hγ, hS⟩

namespace FSFrame

/-- The empty stage. -/
theorem empty_stage {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M) :
    ∅ ∈ insert I.L I.L := by
  rcases I.L_ord.mem_trichotomous ZFSet.isOrdinal_empty with h | h | h
  · exact (ZFSet.notMem_empty _ h).elim
  · exact h ▸ ZFSet.mem_insert _ _
  · exact ZFSet.mem_insert_of_mem _ h

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book α β : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book}

/-- The part of a filter in an earlier stage does not change if one first restricts to a stage
between. -/
theorem res_res {γ : ZFSet.{u}} (hβ : β ∈ insert I.L I.L) (hγ : γ ∈ insert I.L I.L) (hs : β ⊆ γ)
    (G : Set ZFSet.{u}) : I.res (I.res G γ) β = I.res G β :=
  Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦
    ⟨⟨h.1, I.conds_mono (I.stage_mem hβ) (I.stage_mem hγ) hs h.2⟩, h.2⟩⟩

/-- **Codes of subsets of a countable set.** Such a set in the extension by a stage is given by a
function whose values are sets of conditions, and one countable set contains the domains of these
conditions. -/
theorem exists_code (hα : α ∈ insert I.L I.L) (hccc : HasCCC M.carrier (I.poset book hb hbf α hα))
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G) {X D : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hXc : IsCountableIn M.carrier X) (hD : D ∈ (M.extend _ hG).carrier) :
    ∃ F ∈ M.carrier, (∀ i ∈ X, apply F i ⊆ I.conds α) ∧
      (∀ i ∈ X, i ∈ D ↔ ∃ q ∈ G, q ∈ apply F i) ∧
      ∃ S ∈ M.carrier, IsCountableIn M.carrier S ∧ S ⊆ α ∧
        ∀ i ∈ X, ∀ q ∈ apply F i, dom q ⊆ S := by
  let P := I.poset book hb hbf α hα
  have hP := P.P_mem
  have hαM := I.stage_mem hα
  obtain ⟨τ, hτ, hn, rfl⟩ := hD
  obtain ⟨F, hF, -, hFτ⟩ := ccc_nice_antichain_map M P hX hτ hn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hX (antichainsIn_mem P)).mp hF
  have hFi {i : ZFSet.{u}} (hi : i ∈ X) := (mem_antichainsIn P).mp (apply_mem_codomain hFf hi)
  have h1 : Definable2 M.carrier fun i q ↦ q ∈ apply F i := by zfdef
  have h2 : Definable2 M.carrier fun q γ ↦ γ ∈ dom q := by zfdef
  let Q := ZFSet.sep (fun q ↦ ∃ i ∈ X, q ∈ apply F i) P.P
  have hQ : Q ∈ M.carrier := sep_mem_of_definable (by zfdef) hP
  have hQc : IsCountableIn M.carrier Q := isCountableIn_biUnion hX hP hXc h1 fun i hi ↦
    have hiM := trans hX hi
    isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hP) (hFi hi).1
      (fun q hq ↦ (ZFSet.mem_sep.mp hq).2) (hccc _ (hFi hi).1 (hFi hi).2)
  refine ⟨F, hFM, fun i hi ↦ (hFi hi).2.1, fun i hi ↦ (hFτ i hi G hG).trans
    ⟨fun ⟨q, h, h'⟩ ↦ ⟨q, h', h⟩, fun ⟨q, h, h'⟩ ↦ ⟨q, h', h⟩⟩,
    ZFSet.sep (fun γ ↦ ∃ q ∈ Q, γ ∈ dom q) α, sep_mem_of_definable (by zfdef) hαM,
    isCountableIn_biUnion hQ hαM hQc h2 fun q hq ↦ ?_, ZFSet.sep_subset, fun i hi q hq γ hγ ↦ ?_⟩
  · obtain ⟨hqM, -, -, hqf⟩ := (I.mem_conds hαM).mp (ZFSet.mem_sep.mp hq).1
    exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hαM) (dom_mem hqM)
      (fun γ hγ ↦ (ZFSet.mem_sep.mp hγ).2) (isCountableIn_of_isFiniteIn (dom_mem hqM) hqf)
  · have hqP := (hFi hi).2.1 hq
    exact ZFSet.mem_sep.mpr ⟨I.mem_dom_or_lt hα hqP hγ, q, ZFSet.mem_sep.mpr ⟨hqP, i, hi, hq⟩, hγ⟩

section Successor

variable {hβ : β ∈ I.L} {hα : insert β β ∈ insert I.L I.L} {G : Set ZFSet.{u}}

/-- Some member of a generic filter of a successor stage has the last coordinate in its domain. -/
theorem exists_mem_dom (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G) (hβ : β ∈ I.L) :
    ∃ q ∈ G, β ∈ dom q := by
  have hP := (I.poset book hb hbf (insert β β) hα).P_mem
  have hβM := trans I.L_mem hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβ' := ZFSet.mem_insert_of_mem I.L hβ
  obtain ⟨q, hq, h⟩ := hG.meets_dense (ZFSet.sep (fun q ↦ β ∈ dom q) (I.conds (insert β β)))
    (sep_mem_of_definable (by zfdef) hP) fun p hp ↦ by
      by_cases hd : β ∈ dom p
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, hd⟩, (I.poset book hb hbf _ hα).le_refl p hp⟩
      · have hu := I.restrict_mem_conds (I.stage_mem hα) hβM hs hp
        obtain ⟨hw, -, hle⟩ := I.insert_spec (book := book) hβ hu I.zero
        exact ⟨_, ZFSet.mem_sep.mpr ⟨hw, mem_dom.mpr ⟨_, ZFSet.mem_insert _ _⟩⟩,
          hle p hp ((I.before hb hbf hβ).le_refl _ hu) fun _ h ↦ (hd h).elim⟩
  exact ⟨q, hq, (ZFSet.mem_sep.mp h).2⟩

/-- A condition belongs to a generic filter if its restriction and its last value do. -/
theorem mem_of_restrict (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G) (hβ : β ∈ I.L)
    {p : ZFSet.{u}} (hp : p ∈ I.conds (insert β β)) (hpG : restrict p β ∈ G)
    (h : β ∈ dom p → I.Good β (I.le book β) (apply book β) →
      ∃ q ∈ G, β ∈ dom q ∧ apply q β = apply p β) : p ∈ G := by
  have hM := I.stage_mem hα
  have hpf := ((I.mem_conds hM).mp hp).2.2.1
  obtain ⟨q, hq, hqd, hqp⟩ : ∃ q ∈ G, β ∈ dom q ∧ (β ∈ dom p →
      I.Good β (I.le book β) (apply book β) → apply q β = apply p β) := by
    by_cases hc : β ∈ dom p ∧ I.Good β (I.le book β) (apply book β)
    · obtain ⟨q, hq, h1, h2⟩ := h hc.1 hc.2
      exact ⟨q, hq, h1, fun _ _ ↦ h2⟩
    · obtain ⟨q, hq, h1⟩ := I.exists_mem_dom hG hβ
      exact ⟨q, hq, h1, fun h2 h3 ↦ (hc ⟨h2, h3⟩).elim⟩
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hpG hq
  obtain ⟨hrP, -, h1, h2⟩ := (I.mem_le_iff (I.stage_subset hα) hM).mp hrp
  obtain ⟨-, -, h3, h4⟩ := (I.mem_le_iff (I.stage_subset hα) hM).mp hrq
  refine hG.upward hr hp ((I.mem_le_iff (I.stage_subset hα) hM).mpr ⟨hrP, hp, fun γ hγ ↦ ?_,
    fun γ hγ hgγ ↦ ?_⟩) <;>
    rcases ZFSet.mem_insert_iff.mp (I.mem_dom_or_lt hα hp hγ) with rfl | hγβ
  · exact h3 hqd
  · exact h1 (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩)
  · exact hqp hγ hgγ ▸ h4 γ hqd hgγ
  · have h5 := h2 γ (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩) hgγ
    rwa [apply_restrict hpf hγ hγβ] at h5

/-- The empty stage adds no sets. -/
theorem no_new_zero (hα : ∅ ∈ insert I.L I.L)
    (hG : IsGeneric (I.poset book hb hbf ∅ hα) G) {X C : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hC : C ∈ (M.extend _ hG).carrier) (hCX : C ⊆ X) : C ∈ M.carrier := by
  obtain ⟨E, hE, -, hCE⟩ := exists_decisions M _ hG hC hX
  have hD : Definable1 M.carrier (fun i ↦ ZFSet.pair ∅ i ∈ E) :=
    ((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := M.carrier) [∅, E]
      (by simp [empty_mem, hE])).of_iff fun _ _ ↦ Iff.rfl
  have h0 {p : ZFSet.{u}} (hp : p ∈ G) : p = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ by
    obtain ⟨x, hx, -⟩ := ZFSet.mem_prod.mp
      (((I.mem_conds (empty_mem M.carrier)).mp (hG.subset hp)).2.1 hz)
    exact ZFSet.notMem_empty _ hx
  have he : C = ZFSet.sep (fun i ↦ ZFSet.pair ∅ i ∈ E) X := by
    ext i
    rw [ZFSet.mem_sep]
    constructor
    · intro hi
      obtain ⟨p, hp, h⟩ := (hCE i (hCX hi)).mp hi
      exact ⟨hCX hi, h0 hp ▸ h⟩
    · exact fun ⟨hi, h⟩ ↦ (hCE i hi).mpr ⟨_, hG.one_mem, (h0 hG.one_mem).symm ▸ h⟩
  exact he ▸ sep_mem_of_definable hD hX

/-- A stage whose name is not used adds no subset of a set of the ground model. -/
theorem no_new_bad (hbad : ¬ I.Good β (I.le book β) (apply book β))
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β)) {X C : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hC : C ∈ (M.extend _ hG).carrier) (hCX : C ⊆ X) : C ∈ (M.extend _ hK).carrier := by
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨E, hE, -, hCE⟩ := exists_decisions M _ hG hC hX
  have hg : genericSet _ (I.res G β) ∈ (M.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hP := hMN (I.conds_mem (I.stage_mem hα))
  have hE' := hMN hE
  have hβM := hMN (trans I.L_mem hβ)
  have he : C = ZFSet.sep (fun i ↦ ∃ p ∈ I.conds (insert β β), ZFSet.pair p i ∈ E ∧
      restrict p β ∈ genericSet (I.before hb hbf hβ) (I.res G β)) X := by
    ext i
    refine ⟨fun hi ↦ ?_, fun hi ↦ ?_⟩
    · obtain ⟨p, hp, hpE⟩ := (hCE i (hCX hi)).mp hi
      exact ZFSet.mem_sep.mpr ⟨hCX hi, p, hG.subset hp, hpE, (mem_genericSet hK.subset).mpr
        (I.restrict_mem_res hb hbf hG hs (ZFSet.mem_insert_of_mem _ hβ) hp)⟩
    · obtain ⟨hiX, p, hp, hpE, hpK⟩ := ZFSet.mem_sep.mp hi
      exact (hCE i hiX).mpr ⟨p, I.mem_of_restrict hG hβ hp ((mem_genericSet hK.subset).mp hpK).1
        fun _ h ↦ (hbad h).elim, hpE⟩
  exact he ▸ sep_mem_of_definable (by zfdef) (hMN hX)

/-- **Tables at a successor.** A subset of a set of the ground model in the extension by a successor
stage is given by a table in the previous extension, whose rows are indexed by the conditions of the
last iterand and grow as the conditions become stronger. -/
theorem exists_succ_table (hgood : I.Good β (I.le book β) (apply book β))
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β)) {X C : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hC : C ∈ (M.extend _ hG).carrier) :
    ∃ Y ∈ (M.extend _ hK).carrier,
      (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ I.eval (apply book β) (genericSet (I.before hb hbf hβ)
        (I.res G β)) → ZFSet.pair ζ i ∈ Y → ZFSet.pair ζ' i ∈ Y) ∧
      ∀ i ∈ X, i ∈ C ↔ ∃ ζ ∈ I.coord (genericSet (I.poset book hb hbf (insert β β) hα) G) β,
        ZFSet.pair ζ i ∈ Y := by
  have hM := I.stage_mem hα
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨E, hE, hmono, hCE⟩ := exists_decisions M _ hG hC hX
  have hg : genericSet _ (I.res G β) ∈ (M.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  let R := I.eval (apply book β) (genericSet (I.before hb hbf hβ) (I.res G β))
  have hF := apply_mem_codomain hbf hβ
  have hR : R ∈ (M.extend _ hK).carrier := I.eval_mem_ext hMN hF hg
  let Q := I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ) hF hgood hK
  have hP := hMN (I.conds_mem hM)
  have hE' := hMN hE
  have hβM := hMN (trans I.L_mem hβ)
  have hW := hMN I.W_mem
  have hQ : Definable2 (M.extend _ hK).carrier fun ζ i ↦ ∃ p ∈ I.conds (insert β β),
      ZFSet.pair p i ∈ E ∧ restrict p β ∈ genericSet (I.before hb hbf hβ) (I.res G β) ∧
        ∀ η ∈ I.W, ZFSet.pair β η ∈ p → ZFSet.pair ζ η ∈ R := by zfdef
  refine ⟨_, pairSep_mem hQ hW (hMN hX), fun ζ ζ' i hle h ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨-, hi, p, hp, hpE, hpK, h⟩ := pair_mem_pairSep.mp h
    exact pair_mem_pairSep.mpr ⟨(I.mem_eval.mp hle).1, hi, p, hp, hpE, hpK, fun η hη hη' ↦
      Q.le_trans hle (h η hη hη')⟩
  · refine (hCE i hi).trans ⟨fun ⟨p, hp, hpE⟩ ↦ ?_, fun ⟨ζ, hζ, h⟩ ↦ ?_⟩
    · obtain ⟨q, hq, hqd⟩ := I.exists_mem_dom hG hβ
      obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
      have hrP := hG.subset hr
      have hrd := ((I.mem_le_iff (I.stage_subset hα) hM).mp hrq).2.2.1 hqd
      have hrf := ((I.mem_conds hM).mp hrP).2.2.1
      have hζ := I.apply_mem_aleph1 hα hrP hrd
      refine ⟨apply r β, (I.mem_coord hG.subset).mpr ⟨hζ, r, hr, pair_apply_mem hrf hrd⟩,
        pair_mem_pairSep.mpr ⟨hζ, hi, r, hrP, hmono _ _ _ hrp hpE, (mem_genericSet hK.subset).mpr
          (I.restrict_mem_res hb hbf hG hs (ZFSet.mem_insert_of_mem _ hβ) hr), fun η _ hη ↦ ?_⟩⟩
      exact apply_eq_of_mem hrf hη ▸ Q.le_refl _ hζ
    · obtain ⟨-, -, p, hp, hpE, hpK, h⟩ := pair_mem_pairSep.mp h
      obtain ⟨hζW, q, hq, hqζ⟩ := (I.mem_coord hG.subset).mp hζ
      refine ⟨p, I.mem_of_restrict hG hβ hp ((mem_genericSet hK.subset).mp hpK).1 fun hpd _ ↦ ?_,
        hpE⟩
      have hη := I.apply_mem_aleph1 hα hp hpd
      obtain ⟨r, hr, hrη⟩ := I.exists_mem_of_rel (hβ := hβ) hG hK hgood hq hqζ
        (h _ hη (pair_apply_mem ((I.mem_conds hM).mp hp).2.2.1 hpd))
      exact ⟨r, hr, mem_dom.mpr ⟨_, hrη⟩,
        apply_eq_of_mem ((I.mem_conds hM).mp (hG.subset hr)).2.2.1 hrη⟩

variable {X E T O : ZFSet.{u}}

/-- A successor stage keeps a sequence if the last iterand satisfies `HitsBelow`. If the name at
this stage is not used, then the sequence has to be kept by the previous stage. -/
theorem eventuallyHits_succ (hX : X ∈ M.carrier) (hE : E ∈ M.carrier) (hT : T ∈ M.carrier)
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β))
    (h : ¬ I.Good β (I.le book β) (apply book β) → EventuallyHits (M.extend _ hK).carrier X E T O)
    (hstep : I.Good β (I.le book β) (apply book β) → HitsBelow (M.extend _ hK).carrier I.W
      (I.eval (apply book β) (genericSet (I.before hb hbf hβ) (I.res G β))) X E T O) :
    EventuallyHits (M.extend _ hG).carrier X E T O := by
  intro D hD hDX hl
  by_cases hgood : I.Good β (I.le book β) (apply book β)
  swap
  · exact h hgood D (I.no_new_bad hgood hG hK hX hD hDX) hDX hl
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hF := apply_mem_codomain hbf hβ
  let Q := I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ) hF hgood hK
  obtain ⟨Y, hY, hYd, hYD⟩ := I.exists_succ_table hgood hG hK hX hD
  obtain ⟨-, hdir, hgen⟩ := I.coord_succ (hβ := hβ) hgood hG hK
  exact (hstep hgood).eventuallyHits (hMN I.W_mem) Q.le_mem nameValue_subset (hMN hX) (hMN hE)
    (hMN hT) Q.le_refl (fun _ _ _ h h' ↦ Q.le_trans h h') ZFSet.sep_subset hdir hgen hY hYd hDX
      hYD hl

end Successor

section Limit

variable {X E T O : ZFSet.{u}}

/-- A sequence is kept at a stage if it is kept in the ground model and at the successor of each
earlier stage. -/
theorem eventuallyHits_limit (hα : α ∈ insert I.L I.L)
    (hccc : HasCCC M.carrier (I.poset book hb hbf α hα)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G) (hX : X ∈ M.carrier)
    (hXc : IsCountableIn M.carrier X) (hT : T ∈ M.carrier) (hO : O ∈ M.carrier)
    (hOo : ZFSet.IsOrdinal O) (hOb : ∀ K ∈ (M.extend _ hG).carrier,
      IsCountableIn (M.extend _ hG).carrier K → K ⊆ O → ∃ ξ ∈ O, K ⊆ ξ)
    (h0 : EventuallyHits M.carrier X E T O)
    (h : ∀ γ ∈ α, ∀ hγ : insert γ γ ∈ insert I.L I.L,
      ∀ hK : IsGeneric (I.poset book hb hbf (insert γ γ) hγ) (I.res G (insert γ γ)),
        EventuallyHits (M.extend _ hK).carrier X E T O) :
    EventuallyHits (M.extend _ hG).carrier X E T O := by
  intro D hD hDX hl
  obtain ⟨F, hF, hFα, hFD, S, hS, hSc, hSα, hFS⟩ := I.exists_code hα hccc hG hX hXc hD
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hαM := I.stage_mem hα
  have hP := I.conds_mem hαM
  have hαo := I.ordinal hα
  have hFM := hsub hF
  have hXM := hsub hX
  have hTM := hsub hT
  have hOM := hsub hO
  have hg : genericSet (I.poset book hb hbf α hα) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  -- The approximation of `D` in the ground model.
  obtain ⟨ξ₀, hξ₀, hhit₀⟩ := h0 (ZFSet.sep (fun i ↦ ∃ q ∈ I.conds α, q ∈ apply F i) X)
    (sep_mem_of_definable (by zfdef) hX) ZFSet.sep_subset fun e he ↦ by
      obtain ⟨i, hie, hi⟩ := hl e he
      obtain ⟨q, hq, hqF⟩ := (hFD i (hDX hi)).mp hi
      exact ⟨i, hie, ZFSet.mem_sep.mpr ⟨hDX hi, q, hG.subset hq, hqF⟩⟩
  -- The approximations at the successors of the members of the support.
  let R (γ ξ : ZFSet.{u}) := ∀ η ∈ O, ξ ∈ η → ∀ a ∈ ran T, ZFSet.pair η a ∈ T → ∃ i ∈ a, i ∈ X ∧
    ∃ q ∈ apply F i, restrict q (insert γ γ) ∈ genericSet (I.poset book hb hbf α hα) G
  have hR : Definable2 (M.extend _ hG).carrier R := by unfold R; zfdef
  obtain ⟨ξ₁, hξ₁, hhit₁⟩ := exists_bound_of_definable hOM omega_mem hOb (hsub hS)
    (let ⟨e, he, hi⟩ := hSc; ⟨e, hsub he, hi⟩) hR fun γ hγ ↦ by
      obtain ⟨hδ, hδα⟩ := I.succ_stage hα (hSα hγ)
      have hK : IsGeneric (I.poset book hb hbf (insert γ γ) hδ) (I.res G (insert γ γ)) :=
        I.iter_generic_restrict hb hbf hα hδ hδα hG
      have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have hgK : genericSet (I.poset book hb hbf (insert γ γ) hδ) (I.res G (insert γ γ)) ∈
        (M.extend _ hK).carrier := genericSet_mem_genericExtension _ hK.toIsFilter
      have hδK := hsK (I.stage_mem hδ)
      have hFK := hsK hF
      obtain ⟨ξ, hξ, hc⟩ := h γ (hSα hγ) hδ hK (ZFSet.sep (fun i ↦ ∃ q ∈ apply F i,
        restrict q (insert γ γ) ∈ genericSet (I.poset book hb hbf (insert γ γ) hδ)
          (I.res G (insert γ γ))) X) (sep_mem_of_definable (by zfdef) (hsK hX)) ZFSet.sep_subset
        fun e he ↦ by
          obtain ⟨i, hie, hi⟩ := hl e he
          obtain ⟨q, hq, hqF⟩ := (hFD i (hDX hi)).mp hi
          exact ⟨i, hie, ZFSet.mem_sep.mpr ⟨hDX hi, q, hqF, (mem_genericSet hK.subset).mpr
            (I.restrict_mem_res hb hbf hG hδα hδ hq)⟩⟩
      refine ⟨ξ, hξ, fun η hη hlt a _ ha ↦ ?_⟩
      obtain ⟨i, hi, hi'⟩ := hc η hη hlt a ha
      obtain ⟨hiX, q, hqF, hq⟩ := ZFSet.mem_sep.mp hi'
      exact ⟨i, hi, hiX, q, hqF,
        (mem_genericSet hG.subset).mpr ((mem_genericSet hK.subset).mp hq).1⟩
  obtain ⟨ξ, hξ, hs₀, hs₁⟩ : ∃ ξ ∈ O, ξ₀ ⊆ ξ ∧ ξ₁ ⊆ ξ := by
    rcases (hOo.mem hξ₀).subset_total (hOo.mem hξ₁) with h | h
    exacts [⟨ξ₁, hξ₁, h, subset_rfl⟩, ⟨ξ₀, hξ₀, subset_rfl, h⟩]
  refine ⟨ξ, hξ, fun η hη hξη a ha ↦ ?_⟩
  have hlt {ξ' : ZFSet.{u}} (hξ' : ξ' ∈ O) (hs : ξ' ⊆ ξ) : ξ' ∈ η :=
    (hOo.mem hξ').mem_of_subset_of_mem (hOo.mem hη) hs hξη
  -- A condition which forces `D` to miss `a`.
  by_contra hno
  have haM := trans (ran_mem hT) (mem_ran.mpr ⟨η, ha⟩)
  have hle := (I.poset book hb hbf α hα).le_mem
  obtain ⟨p, hp, -, hav⟩ := exists_cond_avoiding_of_generic _ hG (E := ZFSet.sep (fun r ↦ ∃ i ∈ a,
      i ∈ X ∧ ∃ q ∈ apply F i, ZFSet.pair r q ∈ (I.poset book hb hbf α hα).le) (I.conds α))
    hG.one_mem (sep_mem_of_definable (by zfdef) hP) fun r hr hrG ↦ by
      obtain ⟨-, i, hi, hiX, q, hqF, hrq⟩ := ZFSet.mem_sep.mp hr
      exact hno ⟨i, hi, (hFD i hiX).mpr ⟨q, hG.upward hrG (hFα i hiX hqF) hrq, hqF⟩⟩
  have hinc {δ i q : ZFSet.{u}} (hδ : δ ∈ insert I.L I.L) (hδα : δ ⊆ α) (hi : i ∈ a) (hiX : i ∈ X)
      (hq : q ∈ apply F i) (hqG : restrict q δ ∈ G) (hd : dom p ∩ dom q ⊆ δ) : False := by
    have hqα := hFα i hiX hq
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hqG
    have h1 := I.iter_le_restrict hα hδ hδα hrp
    have h2 := I.iter_le_restrict hα hδ hδα hrq
    rw [I.restrict_eq_self (I.stage_mem hδ) (I.restrict_mem_conds hαM (I.stage_mem hδ) hδα hqα)]
      at h2
    obtain ⟨s, hs, hsp, hsq⟩ := I.compat_of_restrict hb hbf (hα := hα) hδα hδ (hG.subset hp) hqα hd
      (I.restrict_mem_res hb hbf hG hδα hδ hr).2 h1 h2
    exact hav s hs hsp (ZFSet.mem_sep.mpr ⟨hs, i, hi, hiX, q, hq, hsq⟩)
  have hpd := (I.mem_conds hαM).mp (hG.subset hp)
  rcases exists_last_mem (S := S) hpd.2.2.2
    fun γ hγ ↦ hαo.mem (I.mem_dom_or_lt hα (hG.subset hp) hγ) with hn | ⟨γ, hγ, hγS, hm⟩
  · obtain ⟨i, hi, hi'⟩ := hhit₀ η hη (hlt hξ₀ hs₀) a ha
    obtain ⟨hiX, q, -, hq⟩ := ZFSet.mem_sep.mp hi'
    have h0 : restrict q ∅ = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ by
      obtain ⟨-, x, hx, -⟩ := mem_restrict.mp hz
      exact ZFSet.notMem_empty x hx
    exact hinc I.empty_stage (ZFSet.empty_subset _) hi hiX hq (h0.symm ▸ hG.one_mem) fun γ hγ ↦
      (hn γ (ZFSet.mem_inter.mp hγ).1 (hFS i hiX q hq (ZFSet.mem_inter.mp hγ).2)).elim
  · obtain ⟨ξ', hξ', hc⟩ := hhit₁ γ hγS
    obtain ⟨i, hi, hiX, q, hq, hqG⟩ := hc η hη ((hOo.mem hη).isTransitive _ (hlt hξ₁ hs₁) hξ') a
      (mem_ran.mpr ⟨η, ha⟩) ha
    obtain ⟨hδ, hδα⟩ := I.succ_stage hα (hSα hγS)
    exact hinc hδ hδα hi hiX hq ((mem_genericSet hG.subset).mp hqG) fun δ hδ ↦
      hm δ (ZFSet.mem_inter.mp hδ).1 (hFS i hiX q hq (ZFSet.mem_inter.mp hδ).2)

/-- **What finite support iterations preserve.** Suppose that the ground model keeps the sequences
`T i`, and that each iterand satisfies `HitsBelow` for each `T i` in the extension by the earlier
stages if this extension keeps all of them. Then the extension by every stage keeps them. Countable
subsets of the ordinal `O` have to be bounded in this extension. -/
theorem eventuallyHits {ι : Type*} {E T : ι → ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (hccc : ∀ γ (hγ : γ ∈ insert I.L I.L), γ ⊆ α → HasCCC M.carrier (I.poset book hb hbf γ hγ))
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G) (hX : X ∈ M.carrier)
    (hXc : IsCountableIn M.carrier X) (hE : ∀ i, E i ∈ M.carrier) (hT : ∀ i, T i ∈ M.carrier)
    (hO : O ∈ M.carrier) (hOo : ZFSet.IsOrdinal O) (hOb : ∀ K ∈ (M.extend _ hG).carrier,
      IsCountableIn (M.extend _ hG).carrier K → K ⊆ O → ∃ ξ ∈ O, K ⊆ ξ)
    (h0 : ∀ i, EventuallyHits M.carrier X (E i) (T i) O)
    (hstep : ∀ β, ∀ hβ : β ∈ I.L, β ∈ α → I.Good β (I.le book β) (apply book β) →
      ∀ hK : IsGeneric (I.before hb hbf hβ) (I.res G β),
        (∀ i, EventuallyHits (M.extend _ hK).carrier X (E i) (T i) O) →
          ∀ i, HitsBelow (M.extend _ hK).carrier I.W (I.eval (apply book β)
            (genericSet (I.before hb hbf hβ) (I.res G β))) X (E i) (T i) O) (i : ι) :
    EventuallyHits (M.extend _ hG).carrier X (E i) (T i) O := by
  have key (γ : ZFSet.{u}) : ∀ (hγ : γ ∈ insert I.L I.L), γ ⊆ α →
      ∀ hK : IsGeneric (I.poset book hb hbf γ hγ) (I.res G γ),
        ∀ i, EventuallyHits (M.extend _ hK).carrier X (E i) (T i) O := by
    induction γ using ZFSet.inductionOn with
    | h γ ih =>
    intro hγ hγα hK i
    have hsub := I.extension_res_subset hb hbf hα hγ hG hK
    refine I.eventuallyHits_limit hγ (hccc γ hγ hγα) hK hX hXc (hT i) hO hOo
      (fun K hKM ⟨e, he, hi⟩ ↦ hOb K (hsub hKM) ⟨e, hsub he, hi⟩) (h0 i) fun β hβγ hδ hL ↦ ?_
    have hβ := I.stage_subset hγ hβγ
    have hβ' := ZFSet.mem_insert_of_mem I.L hβ
    have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
    have hδγ := (I.succ_stage hγ hβγ).2
    have hr : I.res (I.res (I.res G γ) (insert β β)) β = I.res G β := by
      rw [I.res_res hβ' hδ hs, I.res_res hβ' hγ (hs.trans hδγ)]
    have hL' : IsGeneric (I.before hb hbf hβ) (I.res (I.res (I.res G γ) (insert β β)) β) :=
      I.iter_generic_restrict hb hbf hδ hβ' hs hL
    refine I.eventuallyHits_succ hX (hE i) (hT i) hL hL' ?_ ?_
    all_goals revert hL'; rw [hr]; intro hL'
    · exact fun _ ↦ ih β hβγ hβ' ((hs.trans hδγ).trans hγα) hL' i
    · exact fun hgood ↦ hstep β hβ (hγα hβγ) hgood hL'
        (ih β hβγ hβ' ((hs.trans hδγ).trans hγα) hL') i
  have hr : I.res G α = G := Set.ext fun p ↦ ⟨fun h ↦ h.1, fun h ↦ ⟨h, hG.subset h⟩⟩
  have := key α hα subset_rfl
  rw [hr] at this
  exact this hG i

end Limit

end FSFrame

end TopologyByExample.Forcing
