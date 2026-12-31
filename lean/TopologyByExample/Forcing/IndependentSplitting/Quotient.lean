/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.Extension
public import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.SouslinFree.Preserve

/-!
# Stages of an iteration as generic extensions of earlier stages

Let `V_α` be the stages of a finite support iteration given by one generic filter. The next stage
`V_{β+1}` is a generic extension of `V_β` by the relation used at `β`. More generally `V_α` is a
generic extension of `V_ζ` for `ζ ≤ α` by the conditions whose restrictions to `ζ` belong to the
filter. Finitely many such conditions with disjoint supports outside `ζ` have a common extension.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
variable {α β ζ p q r w : ZFSet.{u}}

/-! ### Conditions -/

section Conditions

theorem apply_eq {ξ : ZFSet.{u}} (hα : B.Index α) (hp : p ∈ U.frame.conds α)
    (h : ZFSet.pair β ξ ∈ p) : apply p β = ξ :=
  apply_eq_of_mem ((U.frame.mem_conds (B.index_mem hα)).mp hp).2.2.1 h

theorem dom_subset (hα : B.Index α) (hp : p ∈ U.frame.conds α) : dom p ⊆ α := fun x hx ↦ by
  obtain ⟨y, hy⟩ := mem_dom.mp hx
  exact (ZFSet.pair_mem_prod.mp (((U.frame.mem_conds (B.index_mem hα)).mp hp).2.1 hy)).1

/-- The order of the conditions is given by the coordinates. -/
theorem le_iff (hα : B.Index α) : (B.poset hα).Le q p ↔
    q ∈ U.frame.conds α ∧ p ∈ U.frame.conds α ∧ dom p ⊆ dom q ∧ ∀ β ∈ dom p, B.Good β →
      FSNameMem (U.frame.conds β) (U.frame.le B.f β) (apply B.f β) (restrict q β)
        (apply q β) (apply p β) :=
  U.frame.mem_le_iff (B.index_subset hα) (B.index_mem hα)

/-- Each countable ordinal is forced to be related to itself. -/
theorem nameMem_refl (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β) {ξ : ZFSet.{u}}
    (hr : r ∈ U.frame.conds β) (hξ : ξ ∈ U.frame.W) :
    FSNameMem (U.frame.conds β) (U.frame.le B.f β) (apply B.f β) r ξ ξ :=
  fsNameMem_of_le (fun _ _ _ h h' ↦ (B.poset (B.index_lt hβ)).le_trans h h')
    ((B.poset (B.index_lt hβ)).le_one r hr) ((U.frame.good_preorder hg).1 ξ hξ)

/-- A condition which extends another one as a set, apart from one coordinate, is stronger, if this
coordinate is stronger. -/
theorem le_of_coordinates (hα : B.Index α) (hq : q ∈ U.frame.conds α)
    (hp : p ∈ U.frame.conds α) (hd : dom p ⊆ dom q)
    (h : ∀ β ∈ dom p, B.Good β → apply q β = apply p β ∨
      FSNameMem (U.frame.conds β) (U.frame.le B.f β) (apply B.f β) (restrict q β)
        (apply q β) (apply p β)) : (B.poset hα).Le q p := by
  refine (le_iff hα).mpr ⟨hq, hp, hd, fun β hβ hg ↦ (h β hβ hg).elim (fun he ↦ ?_) id⟩
  have hβα := dom_subset hα hp hβ
  have hβ2 := B.index_subset hα hβα
  rw [he]
  exact nameMem_refl hβ2 hg (restrict_mem_domain hα (B.index_lt hβ2) (B.subset_of_mem hα hβα) hq)
    (dom_apply_label hα hp hβ).1

theorem le_of_subset (hα : B.Index α) (hq : q ∈ U.frame.conds α)
    (hp : p ∈ U.frame.conds α) (h : p ⊆ q) : (B.poset hα).Le q p := by
  refine le_of_coordinates hα hq hp (fun x hx ↦ ?_) fun β hβ _ ↦ .inl ?_
  · obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact mem_dom.mpr ⟨y, h hy⟩
  · exact apply_eq hα hq (h (dom_apply_label hα hp hβ).2)

/-- The union of two conditions which agree on their common domain is a condition. -/
theorem union_mem_domain (hα : B.Index α) (hp : p ∈ U.frame.conds α)
    (hq : q ∈ U.frame.conds α)
    (h : ∀ β ξ η, ZFSet.pair β ξ ∈ p → ZFSet.pair β η ∈ q → ξ = η) :
    p ∪ q ∈ U.frame.conds α := by
  have hαM := B.index_mem hα
  obtain ⟨hpM, hps, hpf, hpd⟩ := (U.frame.mem_conds hαM).mp hp
  obtain ⟨hqM, hqs, hqf, hqd⟩ := (U.frame.mem_conds hαM).mp hq
  refine (U.frame.mem_conds hαM).mpr ⟨union_mem hpM hqM, fun z hz ↦ (ZFSet.mem_union.mp hz).elim
    (hps ·) (hqs ·), ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hpf.1 z) (hqf.1 z),
      fun x y z h1 h2 ↦ ?_⟩, ?_⟩
  · rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    exacts [hpf.2 x y z h1 h2, h x y z h1 h2, (h x z y h2 h1).symm, hqf.2 x y z h1 h2]
  · have : dom (p ∪ q) = dom p ∪ dom q := by
      ext x
      simp only [mem_dom, ZFSet.mem_union, exists_or]
    rw [this]
    exact isFiniteIn_union (dom_mem hpM) (dom_mem hqM) hpd hqd

theorem dom_finite (hα : B.Index α) (hp : p ∈ U.frame.conds α) : {β | β ∈ dom p}.Finite := by
  obtain ⟨hpM, -, -, h⟩ := (U.frame.mem_conds (B.index_mem hα)).mp hp
  exact finite_of_mem_finSubsetsIn (dom_mem hpM) ((mem_finSubsetsIn (dom_mem hpM)).mpr
    ⟨dom_mem hpM, fun _ h ↦ h, h⟩)

/-- Conditions `p` and `q` with disjoint supports outside `ζ` have a common extension with a given
restriction to `ζ`, whose coordinates outside `ζ` are those of `p` and `q`. -/
theorem exists_amalgam (hα : B.Index α) (hζ : B.Index ζ) (hs : ζ ⊆ α)
    (hp : p ∈ U.frame.conds α) (hq : q ∈ U.frame.conds α)
    (hd : ∀ β ∈ dom p, β ∈ dom q → β ∈ ζ) (hr : r ∈ U.frame.conds ζ)
    (h1 : (B.poset hζ).Le r (restrict p ζ)) (h2 : (B.poset hζ).Le r (restrict q ζ)) :
    ∃ w ∈ U.frame.conds α, (B.poset hα).Le w p ∧ (B.poset hα).Le w q ∧ restrict w ζ = r ∧
      ∀ β ξ, β ∉ ζ → (ZFSet.pair β ξ ∈ w ↔ ZFSet.pair β ξ ∈ p ∨ ZFSet.pair β ξ ∈ q) := by
  obtain ⟨hp1, hp2, -, hp4⟩ := U.frame.iter_compat_of_le_restrict (book := B.f) hα hζ hs hp hr h1
  obtain ⟨hq1, hq2, -, hq4⟩ := U.frame.iter_compat_of_le_restrict (book := B.f) hα hζ hs hq hr h2
  obtain ⟨-, hrs, hrf, -⟩ := (U.frame.mem_conds (B.index_mem hζ)).mp hr
  have hrd {β ξ : ZFSet.{u}} (h : ZFSet.pair β ξ ∈ r) : β ∈ ζ :=
    (ZFSet.pair_mem_prod.mp (hrs h)).1
  have hm {p β ξ : ZFSet.{u}} : ZFSet.pair β ξ ∈ r ∪ (p \ restrict p ζ) ↔
      ZFSet.pair β ξ ∈ r ∨ (β ∉ ζ ∧ ZFSet.pair β ξ ∈ p) := by
    rw [ZFSet.mem_union, ZFSet.mem_sdiff, mem_restrict]
    refine or_congr_right ⟨fun ⟨h, h'⟩ ↦ ⟨fun hβ ↦ h' ⟨h, β, hβ, ξ, rfl⟩, h⟩, fun ⟨h, h'⟩ ↦
      ⟨h', fun ⟨_, a, ha, b, he⟩ ↦ h ((ZFSet.pair_inj.mp he).1 ▸ ha)⟩⟩
  have hw := union_mem_domain hα hp1 hq1 fun β ξ η h h' ↦ by
    rcases hm.mp h with h | ⟨h, h3⟩ <;> rcases hm.mp h' with h' | ⟨h', h4⟩
    · exact hrf.2 _ _ _ h h'
    · exact (h' (hrd h)).elim
    · exact (h (hrd h')).elim
    · exact (h (hd β (mem_dom.mpr ⟨_, h3⟩) (mem_dom.mpr ⟨_, h4⟩))).elim
  refine ⟨_, hw, (B.poset hα).le_trans (le_of_subset hα hw hp1 fun _ h ↦
    ZFSet.mem_union.mpr (.inl h)) hp4, (B.poset hα).le_trans (le_of_subset hα hw hq1 fun _ h ↦
      ZFSet.mem_union.mpr (.inr h)) hq4, ?_, fun β ξ hβ ↦ ?_⟩
  · ext z
    constructor
    · intro h
      obtain ⟨h, β, hβ, ξ, rfl⟩ := mem_restrict.mp h
      rcases ZFSet.mem_union.mp h with h | h <;> rcases hm.mp h with h | h
      exacts [h, (h.1 hβ).elim, h, (h.1 hβ).elim]
    · intro h
      obtain ⟨β, hβ, ξ, -, rfl⟩ := ZFSet.mem_prod.mp (hrs h)
      exact mem_restrict.mpr ⟨ZFSet.mem_union.mpr (.inl (hm.mpr (.inl h))), β, hβ, ξ, rfl⟩
  · rw [ZFSet.mem_union, hm, hm]
    have := mt (hrd (β := β) (ξ := ξ)) hβ
    tauto

end Conditions

/-! ### The stages given by one generic filter -/

section Stages

variable (hG : IsGeneric (B.poset B.index_top) G)

include hG in
theorem res_gen (hα : B.Index α) : IsGeneric (B.poset hα) (B.res G α) :=
  res_generic B.index_top hα (B.index_subset hα) hG

/-- The extension by the restriction of the filter to `α`. -/
noncomputable abbrev St (hα : B.Index α) : Set ZFSet.{u} := (M.extend _ (res_gen hG hα)).carrier

/-- The restriction of the filter to `α`, as a set. -/
noncomputable def gs (hα : B.Index α) : ZFSet.{u} := genericSet (B.poset hα) (B.res G α)

theorem ground_subset (hα : B.Index α) : M.carrier ⊆ St hG hα :=
  subset_genericExtension _ (res_gen hG hα).one_mem

include hG in
theorem mem_gs (hα : B.Index α) : p ∈ gs (G := G) hα ↔ p ∈ G ∧ p ∈ U.frame.conds α :=
  mem_genericSet (res_gen hG hα).subset

theorem gs_mem (hα : B.Index α) : gs (G := G) hα ∈ St hG hα :=
  genericSet_mem_genericExtension _ (res_gen hG hα).toIsFilter

theorem st_mono (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α) : St hG hβ ⊆ St hG hα :=
  stage_mono hα hβ hs _ _

theorem aleph1_st [Book.Ccc B] (hα : B.Index α) : aleph1In (St hG hα) = aleph1In M.carrier :=
  ccc_aleph1In_eq M _ (B.hasCCC hα) _

/-- The conditions for `α` whose restrictions to `ζ` belong to the filter. -/
noncomputable def quot (G : Set ZFSet.{u}) (hζ : B.Index ζ) (α : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ r ∈ gs (G := G) hζ, r ⊆ p ∧ ∀ β ∈ ζ, ∀ ξ ∈ U.frame.W,
    ZFSet.pair β ξ ∈ p → ZFSet.pair β ξ ∈ r) (U.frame.conds α)

include hG in
theorem mem_quot (hζ : B.Index ζ) (hα : B.Index α) (hs : ζ ⊆ α) :
    p ∈ quot G hζ α ↔ p ∈ U.frame.conds α ∧ restrict p ζ ∈ G := by
  refine ZFSet.mem_sep.trans (and_congr_right fun hp ↦ ?_)
  have hr := restrict_mem_domain hα hζ hs hp
  constructor
  · rintro ⟨r, hr, hrp, h⟩
    obtain ⟨hrG, hrd⟩ := (mem_gs hG hζ).mp hr
    suffices restrict p ζ = r from this ▸ hrG
    ext z
    constructor
    · intro hz
      obtain ⟨hz, β, hβ, ξ, rfl⟩ := mem_restrict.mp hz
      exact h β hβ ξ (ZFSet.pair_mem_prod.mp
        (((U.frame.mem_conds (B.index_mem hα)).mp hp).2.1 hz)).2 hz
    · intro hz
      obtain ⟨β, hβ, ξ, -, rfl⟩ := ZFSet.mem_prod.mp
        (((U.frame.mem_conds (B.index_mem hζ)).mp hrd).2.1 hz)
      exact mem_restrict.mpr ⟨hrp hz, β, hβ, ξ, rfl⟩
  · exact fun h ↦ ⟨_, (mem_gs hG hζ).mpr ⟨h, hr⟩, fun z hz ↦ (mem_restrict.mp hz).1,
      fun β hβ ξ _ h ↦ mem_restrict.mpr ⟨h, β, hβ, ξ, rfl⟩⟩

theorem quot_mem (hζ : B.Index ζ) (hα : B.Index α) : quot G hζ α ∈ St hG hζ := by
  have hN := ground_subset hG hζ
  have h1 := hN (U.frame.conds_mem (B.index_mem hα))
  have h2 := hN (B.index_mem hζ)
  have h3 := hN U.frame.W_mem
  have h4 := gs_mem hG hζ
  exact sep_mem_of_definable (by tvdef) h1

/-- A later stage is a generic extension of an earlier one. -/
theorem isGenExt_quot [Book.Ccc B] (hζ : B.Index ζ) (hα : B.Index α) (hs : ζ ⊆ α) :
    IsGenExt (St hG hζ) (St hG hα) (quot G hζ α) (U.frame.le B.f α) (B.res G α) := by
  have hg := res_gen hG hα
  have hgζ := res_gen hG hζ
  have hm {p : ZFSet.{u}} := mem_quot (p := p) hG hζ hα hs
  have hres := res_res (B := B) (G := G) hα hζ hs
  have h1 := aleph1_st hG hζ
  refine ⟨st_mono hG hα hζ hs, (aleph1_st hG hα).trans h1.symm, quot_mem hG hζ hα,
    ground_subset hG hζ (B.poset hα).le_mem, fun p hp ↦ (B.poset hα).le_refl p (hm.mp hp).1,
    fun p _ q _ r _ h h' ↦ (B.poset hα).le_trans h h', fun p hp ↦ hm.mpr ⟨hp.2,
      (restrict_mem_res hα hζ hs hg hp).1.1⟩, ⟨_, hg.one_mem⟩, fun p hp q hq h ↦
        hg.upward hp (hm.mp hq).1 h, fun p hp q hq ↦ hg.directed hp hq, fun D hD hd ↦ ?_,
          fun C hC ↦ ?_⟩
  · obtain ⟨E, hE, hmono, hEm⟩ := exists_decisions M _ hgζ hD (U.frame.conds_mem (B.index_mem hα))
    let D₀ := ZFSet.sep (fun p ↦ ∃ d ∈ U.frame.conds α,
      ZFSet.pair p d ∈ U.frame.le B.f α ∧ ∃ r ∈ U.frame.conds ζ,
        r ⊆ p ∧ ZFSet.pair r d ∈ E) (U.frame.conds α)
    have hDα := U.frame.conds_mem (B.index_mem hα)
    have hDζ := U.frame.conds_mem (B.index_mem hζ)
    have hle : U.frame.le B.f α ∈ M.carrier := (B.poset hα).le_mem
    have hD₀ : D₀ ∈ M.carrier := sep_mem_of_definable (by tvdef) hDα
    by_contra! hno
    obtain ⟨p, hp, h2⟩ : ∃ p ∈ B.res G α, ∀ q ∈ D₀, ¬ (B.poset hα).Le q p := by
      obtain ⟨p, hp, h | h, -⟩ := hg.meets_definable_denseBelow hg.one_mem
        (Q := fun p ↦ p ∈ D₀ ∨ ∀ q ∈ D₀, ZFSet.pair q p ∉ U.frame.le B.f α)
        (by tvdef) fun q hq _ ↦ by
          by_cases h : ∃ q' ∈ D₀, ZFSet.pair q' q ∈ U.frame.le B.f α
          · obtain ⟨q', hq', h⟩ := h
            exact ⟨q', (ZFSet.mem_sep.mp hq').1, h, .inl hq'⟩
          · push Not at h
            exact ⟨q, hq, (B.poset hα).le_refl q hq, .inr h⟩
      · obtain ⟨-, d, hd, hpd, r, hr, hrp, hrE⟩ := ZFSet.mem_sep.mp h
        have hrG : r ∈ B.res G ζ := by
          rw [← hres]
          exact ⟨hg.upward hp (domain_mono_label hα hζ hs hr) (le_of_subset hα hp.2
            (domain_mono_label hα hζ hs hr) hrp), hr⟩
        exact (hno d (hg.upward hp hd hpd) ((hEm d hd).mpr ⟨r, hrG, hrE⟩)).elim
      · exact ⟨p, hp, h⟩
    obtain ⟨d, hdD, hdP, hdp⟩ := hd p (hm.mpr ⟨hp.2, (restrict_mem_res hα hζ hs hg hp).1.1⟩)
    obtain ⟨hdα, hdG⟩ := hm.mp hdP
    obtain ⟨r, hr, hrE⟩ := (hEm d hdα).mp hdD
    obtain ⟨v, hv, hvr, hvd⟩ := hgζ.directed hr
      (⟨hdG, restrict_mem_domain hα hζ hs hdα⟩ : restrict d ζ ∈ B.res G ζ)
    obtain ⟨h3, h4, -, h5⟩ := U.frame.iter_compat_of_le_restrict (book := B.f) hα hζ hs hdα hv.2 hvd
    exact h2 _ (ZFSet.mem_sep.mpr ⟨h3, d, hdα, h5, v, hv.2, fun z hz ↦
      ZFSet.mem_union.mpr (.inl hz), hmono r v d hvr hrE⟩) ((B.poset hα).le_trans h5 hdp)
  · obtain ⟨E, hE, hmono, hEm⟩ := exists_decisions M _ hg hC (aleph1In_mem (M := M.carrier))
    exact ⟨E, ground_subset hG hζ hE, fun p _ q _ i h h' ↦ hmono p q i h h', fun i hi ↦
      hEm i (h1 ▸ hi)⟩

theorem rel_mem (hβ : β ∈ aleph2In M.carrier) : B.rel hβ (B.res G β) ∈ St hG (B.index_lt hβ) := by
  rw [rel_eq]
  exact U.frame.eval_mem_ext (ground_subset hG _) (name_mem_label (B := B) hβ) (gs_mem hG _)

/-- The next stage is a generic extension by the relation which is used. -/
theorem isGenExt_step [Book.Ccc B] (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β) :
    IsGenExt (St hG (B.index_lt hβ)) (St hG (B.index_succ hβ)) (U.frame.W)
      (B.rel hβ (B.res G β)) {ξ | ξ ∈ U.frame.W ∧ ∃ q ∈ G,
        q ∈ U.frame.conds (insert β β) ∧ β ∈ dom q ∧
          ZFSet.pair (apply q β) ξ ∈ B.rel hβ (B.res G β)} := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hgi := res_gen hG hi
  have hgl := res_gen hG hil
  have hres := res_res (B := B) (G := G) hi hil hs
  have hpre := (U.frame.iter_isPreorder_iff B.mem B.func (B.index_lt hβ)
    (name_mem_label (B := B) hβ)).mp (U.frame.good_preorder hg) _ hgl
  rw [← B.rel_eq hβ] at hpre
  obtain ⟨hr, h0, ht⟩ := hpre
  have h1 := aleph1_st hG hil
  have hd {q : ZFSet.{u}} (hq : q ∈ G) (hq' : q ∈ U.frame.conds (insert β β)) :
      restrict q β ∈ B.res G β := by
    have := restrict_mem_res hi hil hs hgi (p := q) ⟨hq, hq'⟩
    rwa [hres] at this
  have key {D : ZFSet.{u}} : ∀ K, B.res (B.res G (insert β β)) β = K →
      ∀ hK : IsGeneric (B.poset hil) K,
      D ∈ (M.extend _ hK).carrier → (∀ ζ ∈ U.frame.W, ∃ η ∈ D,
        η ∈ U.frame.W ∧ ZFSet.pair η ζ ∈ B.rel hβ K) →
          ∃ q ∈ B.res G (insert β β), β ∈ dom q ∧ apply q β ∈ D := by
    rintro K rfl hK hD hd
    exact exists_top_mem_label hβ hgi hK hD hd
  refine ⟨st_mono hG hi hil hs, (aleph1_st hG hi).trans h1.symm, ground_subset hG hil
    U.frame.W_mem, rel_mem hG hβ, hr, fun p _ q _ r _ h h' ↦ ht p q r h h', fun ξ hξ ↦ hξ.1, ?_,
        fun ξ ⟨_, q, hq, hq', hqd, h⟩ η hη h' ↦ ⟨hη, q, hq, hq', hqd, ht _ _ _ h h'⟩,
          fun ξ ⟨hξ, p, hp, hp', hpd, h⟩ η ⟨hη, q, hq, hq', hqd, h'⟩ ↦ ?_, fun D hD hdD ↦ ?_,
            fun C hC ↦ ?_⟩
  · obtain ⟨q, hq, hqd, -⟩ := key _ hres hgl (ground_subset hG hil U.frame.W_mem)
      fun ξ hξ ↦ ⟨ξ, hξ, hξ, hr _ hξ⟩
    exact ⟨∅, U.frame.zero, q, hq.1, hq.2, hqd, h0 _ (dom_apply_label hi hq.2 hqd).1⟩
  · obtain ⟨r, hr', hrp, hrq⟩ := hgi.directed (⟨hp, hp'⟩ : p ∈ B.res G (insert β β)) ⟨hq, hq'⟩
    have hrd := ((le_iff hi).mp hrp).2.2.1 hpd
    have hrr := hd hr'.1 hr'.2
    have h2 := (dom_apply_label hi hr'.2 hrd).1
    exact ⟨apply r β, ⟨h2, r, hr'.1, hr'.2, hrd, hr _ h2⟩,
      ht _ _ _ (rel_of_le hβ hg hgl hrp hpd hrr) h, ht _ _ _ (rel_of_le hβ hg hgl hrq hqd hrr) h'⟩
  · obtain ⟨q, hq, hqd, hqD⟩ := key _ hres hgl hD hdD
    have h2 := (dom_apply_label hi hq.2 hqd).1
    exact ⟨_, ⟨h2, q, hq.1, hq.2, hqd, hr _ h2⟩, hqD⟩
  · have key : ∀ K, B.res (B.res G (insert β β)) β = K → ∀ hK : IsGeneric (B.poset hil) K,
        ∃ Y ∈ (M.extend _ hK).carrier, (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ B.rel hβ K →
          ZFSet.pair ζ i ∈ Y → ZFSet.pair ζ' i ∈ Y) ∧ ∀ i ∈ aleph1In M.carrier, i ∈ C ↔
            ∃ q ∈ B.res G (insert β β), β ∈ dom q ∧ ZFSet.pair (apply q β) i ∈ Y := by
      rintro K rfl hK
      exact exists_succ_table hβ hg hgi hK aleph1In_mem hC
    obtain ⟨Y, hY, hm, hY'⟩ := key _ hres hgl
    refine ⟨Y, hY, fun p _ q _ i h h' ↦ hm p q i h h', fun i hiO ↦ (hY' i (h1 ▸ hiO)).trans
      ⟨fun ⟨q, hq, hqd, h⟩ ↦ ?_, fun ⟨ξ, ⟨_, q, hq, hq', hqd, h⟩, h'⟩ ↦
        ⟨q, ⟨hq, hq'⟩, hqd, hm _ _ _ h h'⟩⟩⟩
    have h2 := (dom_apply_label hi hq.2 hqd).1
    exact ⟨_, ⟨h2, q, hq.1, hq.2, hqd, hr _ h2⟩, h⟩

/-- The filter of the next stage belongs to it. -/
theorem exists_filter_step (hβ : β ∈ aleph2In M.carrier) : ∃ X ∈ St hG (B.index_succ hβ),
    ∀ p, p ∈ X ↔ p ∈ {ξ | ξ ∈ U.frame.W ∧ ∃ q ∈ G,
      q ∈ U.frame.conds (insert β β) ∧ β ∈ dom q ∧
        ZFSet.pair (apply q β) ξ ∈ B.rel hβ (B.res G β)} := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hN := ground_subset hG hi
  have hO := hN U.frame.W_mem
  have hg := gs_mem hG hi
  have hβN := hN (B.index_mem hil)
  let R := B.rel hβ (B.res G β)
  have hR : R ∈ St hG hi := st_mono hG hi hil hs (rel_mem hG hβ)
  refine ⟨ZFSet.sep (fun ξ ↦ ∃ q ∈ gs (G := G) hi, ∃ η ∈ U.frame.W,
    ZFSet.pair β η ∈ q ∧ ZFSet.pair η ξ ∈ R) (U.frame.W),
      sep_mem_of_definable (by tvdef) hO, fun ξ ↦ ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ?_)⟩
  constructor
  · rintro ⟨q, hq, η, -, h, h'⟩
    obtain ⟨hq, hq'⟩ := (mem_gs hG hi).mp hq
    exact ⟨q, hq, hq', mem_dom.mpr ⟨η, h⟩, (apply_eq hi hq' h).symm ▸ h'⟩
  · rintro ⟨q, hq, hq', hqd, h⟩
    obtain ⟨h1, h2⟩ := dom_apply_label hi hq' hqd
    exact ⟨q, (mem_gs hG hi).mpr ⟨hq, hq'⟩, _, h1, h2, h⟩

section Standard

variable {B : Book M} (hG : IsGeneric (B.poset B.index_top) G)

/-- The next stage of a standard book is a generic extension on `ω₁`. -/
theorem isGenExt_succ (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β) :
    IsGenExt (St hG (B.index_lt hβ)) (St hG (B.index_succ hβ)) (aleph1In M.carrier)
      (B.rel hβ (B.res G β)) {ξ | ξ ∈ aleph1In M.carrier ∧ ∃ q ∈ G,
        q ∈ fsDomain M.carrier (insert β β) ∧ β ∈ dom q ∧
          ZFSet.pair (apply q β) ξ ∈ B.rel hβ (B.res G β)} :=
  isGenExt_step hG hβ hg

/-- The filter on `ω₁` at a standard successor belongs to that stage. -/
theorem exists_filter_succ (hβ : β ∈ aleph2In M.carrier) : ∃ X ∈ St hG (B.index_succ hβ),
    ∀ p, p ∈ X ↔ p ∈ {ξ | ξ ∈ aleph1In M.carrier ∧ ∃ q ∈ G,
      q ∈ fsDomain M.carrier (insert β β) ∧ β ∈ dom q ∧
        ZFSet.pair (apply q β) ξ ∈ B.rel hβ (B.res G β)} :=
  exists_filter_step hG hβ

end Standard

/-- Supports of conditions outside `ζ`, transported to `ω₁`. -/
noncomputable def quotSupp (P ζ i : ZFSet.{u}) (O : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p η ↦ ∃ β, β ∉ ζ ∧ ZFSet.pair β η ∈ i ∧ β ∈ dom p) P O

/-- The conditions over an earlier stage have finite supports. -/
theorem hasSupports_quot [Book.Ccc B] (hζ : B.Index ζ) (hα : B.Index α) (hs : ζ ⊆ α) {i : ZFSet.{u}}
    (hi : i ∈ M.carrier) (hif : ZFSet.IsFunc α (aleph1In M.carrier) i) :
    HasSupports (St hG hζ) (quot G hζ α) (U.frame.le B.f α)
      (quotSupp (quot G hζ α) ζ i (aleph1In M.carrier)) := by
  have hm {p : ZFSet.{u}} := mem_quot (p := p) hG hζ hα hs
  have h1 := aleph1_st hG hζ
  have hgζ := res_gen hG hζ
  have hsupp {p η : ZFSet.{u}} : ZFSet.pair p η ∈ quotSupp (quot G hζ α) ζ i (aleph1In M.carrier) ↔
      p ∈ quot G hζ α ∧ η ∈ aleph1In M.carrier ∧ ∃ β, β ∉ ζ ∧ ZFSet.pair β η ∈ i ∧ β ∈ dom p :=
    pair_mem_pairSep
  refine ⟨?_, fun p hp ↦ ?_, fun p _ η h ↦ h1 ▸ (hsupp.mp h).2.1, fun p hp q hq hd ↦ ?_⟩
  · have hN := ground_subset hG hζ
    have hQ := quot_mem hG hζ hα
    have hO := hN (aleph1In_mem (M := M.carrier))
    have hα' := hN (B.index_mem hα)
    have hζ' := hN (B.index_mem hζ)
    have hi' := hN hi
    have hw := hN U.frame.W_mem
    have he : quotSupp (quot G hζ α) ζ i (aleph1In M.carrier) = ZFSet.pairSep (fun p η ↦
        ∃ β ∈ α, β ∉ ζ ∧ ZFSet.pair β η ∈ i ∧ ∃ ξ ∈ U.frame.W, ZFSet.pair β ξ ∈ p)
          (quot G hζ α) (aleph1In M.carrier) := by
      ext z
      refine ZFSet.mem_pairSep.trans (Iff.trans ?_ ZFSet.mem_pairSep.symm)
      refine exists_congr fun p ↦ and_congr_right fun hp ↦ exists_congr fun η ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨fun ⟨β, h1, h2, h3⟩ ↦ ?_,
          fun ⟨β, _, h1, h2, ξ, _, h3⟩ ↦ ⟨β, h1, h2, mem_dom.mpr ⟨ξ, h3⟩⟩⟩
      have hpd := (hm.mp hp).1
      exact ⟨β, dom_subset hα hpd h3, h1, h2, _, dom_apply_label hα hpd h3⟩
    exact he ▸ pairSep_mem (by tvdef) hQ hO
  · refine ((dom_finite hα (hm.mp hp).1).image (apply i)).subset fun η hη ↦ ?_
    obtain ⟨-, -, β, -, h2, h3⟩ := hsupp.mp hη
    exact ⟨β, h3, apply_eq_of_mem (isFunction_of_isFunc hif) h2⟩
  · obtain ⟨hpd, hpG⟩ := hm.mp hp
    obtain ⟨hqd, hqG⟩ := hm.mp hq
    obtain ⟨r, hr, hrp, hrq⟩ := hgζ.directed
      (⟨hpG, restrict_mem_domain hα hζ hs hpd⟩ : restrict p ζ ∈ B.res G ζ)
      ⟨hqG, restrict_mem_domain hα hζ hs hqd⟩
    obtain ⟨w, hw, hwp, hwq, hwr, h⟩ := exists_amalgam hα hζ hs hpd hqd (fun β h2 h3 ↦ by
      by_contra hβ
      obtain ⟨η, hη, -⟩ := hif.2 β (dom_subset hα hpd h2)
      have hηO := (ZFSet.pair_mem_prod.mp (hif.1 hη)).2
      exact hd η (hsupp.mpr ⟨hp, hηO, β, hβ, hη, h2⟩) (hsupp.mpr ⟨hq, hηO, β, hβ, hη, h3⟩))
      hr.2 hrp hrq
    refine ⟨w, hm.mpr ⟨hw, hwr ▸ hr.1⟩, hwp, hwq, fun η hη ↦ ?_⟩
    obtain ⟨-, hηO, β, hβ, h2, h3⟩ := hsupp.mp hη
    obtain ⟨ξ, hξ⟩ := mem_dom.mp h3
    exact ((h β ξ hβ).mp hξ).imp (fun h ↦ hsupp.mpr ⟨hp, hηO, β, hβ, h2, mem_dom.mpr ⟨ξ, h⟩⟩)
      fun h ↦ hsupp.mpr ⟨hq, hηO, β, hβ, h2, mem_dom.mpr ⟨ξ, h⟩⟩

end Stages

end TopologyByExample.IndependentSplitting
