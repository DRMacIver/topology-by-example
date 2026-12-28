/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Combine
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Pairs of generic filters with corresponding coordinates

Consider an iteration of Hechler forcing with prescribed codes. Two generic filters are twins from
a stage `γ` on if they give the same extensions from this stage on and their later coordinates
contain the codes of the same conditions. The extensions at the later stages are the same as soon
as this is true at the stage `γ` and the coordinates correspond.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Book

variable {M : CTM.{u}} {B : Book M} {C α β γ δ p : ZFSet.{u}} {G G' G'' K K' : Set ZFSet.{u}}

/-- The iteration `B` consists of copies of Hechler forcing with codes prescribed by `C`. -/
structure IsCoded (B : Book M) (C : ZFSet.{u}) : Prop where
  mem : C ∈ M.carrier
  good : ∀ β ∈ aleph2In M.carrier, B.Good β
  copy : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K), ∃ e ∈ (M.extend _ hK).carrier,
      IsCodedCopy (M.extend _ hK).carrier (aleph1In M.carrier) C (B.rel hβ K) e

/-- A copy at one stage, in a model given by an equation. -/
theorem IsCoded.copy' (h : B.IsCoded C) (hβ : β ∈ aleph2In M.carrier)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K) {N : Set ZFSet.{u}} [TransitiveModel N]
    (hN : B.ext β K = N) : ∃ e ∈ N, IsCodedCopy N (aleph1In M.carrier) C (B.rel hβ K) e := by
  subst hN
  exact h.copy β hβ K hK

/-- The relation at the stage `β`, without a proof that `β` is a stage. -/
@[expose] noncomputable def relAt (B : Book M) (β : ZFSet.{u}) (K : Set ZFSet.{u}) : ZFSet.{u} :=
  fsEvalRel M.carrier (apply B.f β) (B.gset β K)

theorem rel_eq_relAt (hβ : β ∈ aleph2In M.carrier) : B.rel hβ K = B.relAt β K := rfl

/-- The coordinates of two filters at the stage `β` contain the codes of the same conditions. -/
@[expose] def SameAt (B : Book M) (C β : ZFSet.{u}) (G G' : Set ZFSet.{u}) : Prop :=
  ∀ ξ ∈ aleph1In M.carrier, ∀ ξ' ∈ aleph1In M.carrier,
    SameCode (ran C) (B.relAt β (B.res G β)) (B.relAt β (B.res G' β)) ξ ξ' →
      (ξ ∈ B.coord G β ↔ ξ' ∈ B.coord G' β)

/-- The filters `G` and `G'` give the same extensions from the stage `γ` on, and their later
coordinates contain the codes of the same conditions. -/
structure Twin (B : Book M) (C γ α : ZFSet.{u}) (G G' : Set ZFSet.{u}) : Prop where
  ext_eq : ∀ δ ∈ insert α α, γ ⊆ δ → B.ext δ (B.res G δ) = B.ext δ (B.res G' δ)
  same : ∀ β ∈ α, γ ⊆ β → B.SameAt C β G G'

theorem SameAt.symm (h : B.SameAt C β G G') : B.SameAt C β G' G :=
  fun ξ hξ ξ' hξ' hs ↦ (h ξ' hξ' ξ hξ hs.symm).symm

theorem Twin.symm (h : B.Twin C γ α G G') : B.Twin C γ α G' G :=
  ⟨fun δ hδ hs ↦ (h.ext_eq δ hδ hs).symm, fun β hβ hs ↦ (h.same β hβ hs).symm⟩

theorem Twin.mono (h : B.Twin C γ α G G') (hs : γ ⊆ δ) : B.Twin C δ α G G' :=
  ⟨fun ε hε h' ↦ h.ext_eq ε hε (hs.trans h'), fun β hβ h' ↦ h.same β hβ (hs.trans h')⟩

/-- Restrictions of filters have the same coordinates and the same relations. -/
theorem sameAt_res (hα : B.Index α) (hδ : B.Index δ) (hs : δ ⊆ α)
    (hG : IsGeneric (B.poset hα) G) (hG' : IsGeneric (B.poset hα) G') (hβ : β ∈ δ) :
    B.SameAt C β (B.res G δ) (B.res G' δ) ↔ B.SameAt C β G G' := by
  unfold SameAt
  have hβi := B.index_of_mem hδ hβ
  have hβs := B.subset_of_mem hδ hβ
  rw [res_res hδ hβi hβs, res_res hδ hβi hβs, coord_res hα hδ hs hG hβ, coord_res hα hδ hs hG' hβ]

/-- Twins up to a stage that are twins from this stage on are twins. -/
theorem Twin.glue (hα : B.Index α) (hδ : B.Index δ) (hs : δ ⊆ α)
    (hG : IsGeneric (B.poset hα) G) (hG' : IsGeneric (B.poset hα) G')
    (h : B.Twin C γ δ (B.res G δ) (B.res G' δ)) (h' : B.Twin C δ α G G') :
    B.Twin C γ α G G' := by
  have hO := B.index_ordinal hα
  have hO' := B.index_ordinal hδ
  refine ⟨fun ε hε hγ ↦ ?_, fun β hβ hγ ↦ ?_⟩
  · have hεO : ZFSet.IsOrdinal ε := by
      rcases ZFSet.mem_insert_iff.mp hε with rfl | h
      exacts [hO, hO.mem h]
    by_cases hεδ : ε ∈ δ
    · have := h.ext_eq ε (ZFSet.mem_insert_of_mem _ hεδ) hγ
      have hεi := B.index_of_mem hδ hεδ
      have hεs := B.subset_of_mem hδ hεδ
      rwa [res_res hδ hεi hεs, res_res hδ hεi hεs] at this
    · exact h'.ext_eq ε hε ((hεO.notMem_iff_subset hO').mp hεδ)
  · by_cases hβδ : β ∈ δ
    · exact (sameAt_res hα hδ hs hG hG' hβδ).mp (h.same β hβδ hγ)
    · exact h'.same β hβ (((hO.mem hβ).notMem_iff_subset hO').mp hβδ)

/-- All relations of the iteration in one set of the ground model. -/
theorem exists_flat (B : Book M) (hα : B.Index α) : ∃ F ∈ M.carrier,
    ∀ β ∈ α, ∀ ξ ∈ aleph1In M.carrier, ∀ n ∈ aleph1In M.carrier, ∀ t,
      ZFSet.pair (ZFSet.pair (ZFSet.pair β ξ) n) t ∈ F ↔
        t ∈ fsDomain M.carrier β ∧ t ∈ apply (apply B.f β) (ZFSet.pair ξ n) := by
  have hO := aleph1In_mem (M := M.carrier)
  have hαM := B.index_mem hα
  obtain ⟨P, hP⟩ : ∃ P, P = fsDomain M.carrier α := ⟨_, rfl⟩
  have hPM : P ∈ M.carrier := hP ▸ fsDomain_mem hαM
  have hf := B.mem
  let F := ZFSet.sep (fun z ↦ ∃ β ∈ α, ∃ ξ ∈ aleph1In M.carrier, ∃ n ∈ aleph1In M.carrier,
    ∃ t ∈ P, z = ZFSet.pair (ZFSet.pair (ZFSet.pair β ξ) n) t ∧ dom t ⊆ β ∧
      ∃ r ∈ M.carrier, ZFSet.pair β r ∈ B.f ∧ ∃ A ∈ M.carrier,
        ZFSet.pair (ZFSet.pair ξ n) A ∈ r ∧ t ∈ A)
    (ZFSet.prod (ZFSet.prod (ZFSet.prod α (aleph1In M.carrier)) (aleph1In M.carrier)) P)
  refine ⟨F, sep_mem_of_definable (by zfdef) (prod_mem (prod_mem (prod_mem hαM hO) hO) hPM),
    fun β hβ ξ hξ n hn t ↦ ?_⟩
  have hβ2 := B.index_subset hα hβ
  have hβi := B.index_of_mem hα hβ
  have hr : ZFSet.pair β (apply B.f β) ∈ B.f :=
    pair_apply_mem (isFunction_of_isFunc B.func) ((dom_eq_of_isFunc B.func).symm ▸ hβ2)
  have hrf := ((mem_funsIn (prod_mem hO hO) (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp
    (name_mem (B := B) hβ2)).2
  have hA : ZFSet.pair (ZFSet.pair ξ n) (apply (apply B.f β) (ZFSet.pair ξ n)) ∈ apply B.f β :=
    pair_apply_mem (isFunction_of_isFunc hrf) ((dom_eq_of_isFunc hrf).symm ▸
      ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩)
  have hdom := mem_fsDomain_iff_dom_subset (p := t) (B.index_mem hβi) hαM (B.subset_of_mem hα hβ)
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2⟩ ↦ ?_⟩
  · rintro ⟨-, β', -, ξ', -, n', -, t', ht, he, hd, r, -, hr', A, -, hA', htA⟩
    simp only [ZFSet.pair_inj] at he
    obtain ⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl⟩ := he
    obtain rfl := (isFunction_of_isFunc B.func).2 _ _ _ hr hr'
    obtain rfl := (isFunction_of_isFunc hrf).2 _ _ _ hA hA'
    exact ⟨hdom.mpr ⟨hP ▸ ht, hd⟩, htA⟩
  · have ht := hdom.mp h1
    have hrM := trans hf hr
    have hrM' : apply B.f β ∈ M.carrier := trans fsNicePreorders_mem (name_mem (B := B) hβ2)
    have hAM : apply (apply B.f β) (ZFSet.pair ξ n) ∈ M.carrier :=
      trans (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))
        (ZFSet.pair_mem_prod.mp (hrf.1 hA)).2
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hξ⟩, hn⟩,
      hP ▸ ht.1⟩, β, hβ, ξ, hξ, n, hn, t, hP ▸ ht.1, rfl, ht.2, _, hrM', hr, _, hAM, hA, h2⟩

/-- The relation at a stage, read from a set of conditions. -/
private theorem mem_relAt {F : ZFSet.{u}} (hF : ∀ β ∈ α, ∀ ξ ∈ aleph1In M.carrier,
      ∀ n ∈ aleph1In M.carrier, ∀ t, ZFSet.pair (ZFSet.pair (ZFSet.pair β ξ) n) t ∈ F ↔
        t ∈ fsDomain M.carrier β ∧ t ∈ apply (apply B.f β) (ZFSet.pair ξ n))
    (hβ : β ∈ α) {ξ n S : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (hn : n ∈ aleph1In M.carrier)
    (hS : ∀ t ∈ fsDomain M.carrier β, t ∈ S ↔ t ∈ K) :
    (∃ t ∈ S, ZFSet.pair (ZFSet.pair (ZFSet.pair β ξ) n) t ∈ F) ↔
      ZFSet.pair ξ n ∈ B.relAt β (B.res K β) := by
  rw [relAt, mem_fsEvalRel]
  simp only [gset, ZFSet.mem_sep]
  constructor
  · rintro ⟨t, htS, ht⟩
    obtain ⟨h1, h2⟩ := (hF β hβ ξ hξ n hn t).mp ht
    exact ⟨hξ, hn, t, h2, h1, (hS t h1).mp htS, h1⟩
  · rintro ⟨-, -, t, h2, h1, htK, -⟩
    exact ⟨t, (hS t h1).mpr htK, (hF β hβ ξ hξ n hn t).mpr ⟨h1, h2⟩⟩

/-- Suppose that the two filters give equal extensions at all prefixes from stage `γ` on.
If membership in the second coordinate filter can be read from the second filter below
that coordinate, uniformly in the first extension, the latter contains the second filter. -/
theorem ext_subset_of_read (hα : B.Index α) (hγ : γ ∈ α)
    (hG : IsGeneric (B.poset hα) G) (hG' : IsGeneric (B.poset hα) G')
    (h1 : ∀ δ ∈ α, γ ⊆ δ → B.ext δ (B.res G δ) = B.ext δ (B.res G' δ))
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable3 (B.ext α G) R)
    (hr : ∀ β ∈ α, γ ⊆ β → ∀ ζ ∈ aleph1In M.carrier, ∀ S,
      (∀ t ∈ fsDomain M.carrier β, t ∈ S ↔ t ∈ G') → (R S β ζ ↔ ζ ∈ B.coord G' β)) :
    B.ext α G' ⊆ B.ext α G := by
  have hV := ext_model hα hG
  have hMV := subset_ext hα hG
  have hO' := aleph1In_mem (M := M.carrier)
  obtain ⟨O, hOd⟩ : ∃ O, O = aleph1In M.carrier := ⟨_, rfl⟩
  have hO : O ∈ B.ext α G := hOd ▸ hMV hO'
  obtain ⟨P, hP⟩ : ∃ P, P = fsDomain M.carrier α := ⟨_, rfl⟩
  have hPV : P ∈ B.ext α G := hP ▸ hMV (fsDomain_mem (B.index_mem hα))
  have hγi := B.index_of_mem hα hγ
  have hγs := B.subset_of_mem hα hγ
  have hO1 := B.index_ordinal hα
  have hsub {δ : ZFSet.{u}} (hδ : δ ∈ α) (hγδ : γ ⊆ δ) : B.gset δ (B.res G' δ) ∈ B.ext α G := by
    have hδi := B.index_of_mem hα hδ
    have hδs := B.subset_of_mem hα hδ
    have := gset_mem_ext hδi (res_generic hα hδi hδs hG')
    rw [← h1 δ hδ hγδ] at this
    exact ext_res_subset hα hδi hδs hG this
  obtain ⟨k, hk⟩ : ∃ k, k = B.gset γ (B.res G' γ) := ⟨_, rfl⟩
  have hkV : k ∈ B.ext α G := hk ▸ hsub hγ fun _ h ↦ h
  have hαV := hMV (B.index_mem hα)
  have hγV := hMV (B.index_mem hγi)
  let E (S p : ZFSet.{u}) := restrict p γ ∈ k ∧ ∀ β ∈ α, γ ⊆ β → ∀ ζ ∈ O,
    ZFSet.pair β ζ ∈ p → R S β ζ
  have hE {S p : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier α)
      (hS : ∀ β ∈ dom p, ∀ t ∈ fsDomain M.carrier β, t ∈ S ↔ t ∈ G') : E S p ↔ p ∈ G' := by
    have h0 := mem_gset (p := restrict p γ) hγi (res_generic hα hγi hγs hG')
    constructor
    · rintro ⟨hr', hall⟩
      refine (mem_iff_coord hα hG' hp).mpr fun β ζ hβζ ↦ ?_
      have he := pair_mem_condition hα hp hβζ
      by_cases hβγ : β ∈ γ
      · have h' : restrict p γ ∈ G' := (h0.mp (hk ▸ hr')).1
        exact mem_coord.mpr ⟨he.2.1, _, h', pair_mem_restrict.mpr ⟨hβζ, hβγ⟩⟩
      have hγβ := ((hO1.mem he.1).notMem_iff_subset (B.index_ordinal hγi)).mp hβγ
      exact (hr β he.1 hγβ ζ he.2.1 S (hS β he.2.2.1)).mp
        (hall β he.1 hγβ ζ (hOd ▸ he.2.1) hβζ)
    · intro hpG
      exact ⟨hk ▸ h0.mpr (restrict_mem_res hα hγi hγs hG' hpG), fun β hβ hs ζ hζ hβζ ↦
        (hr β hβ hs ζ (hOd ▸ hζ) S (hS β (mem_dom.mpr ⟨ζ, hβζ⟩))).mpr
          (mem_coord.mpr ⟨hOd ▸ hζ, p, hpG, hβζ⟩)⟩
  have hE' {S ε p : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier α) (hpε : dom p ⊆ insert ε ε)
      (hε : ε ∈ α) (hS : ∀ t ∈ fsDomain M.carrier ε, t ∈ S ↔ t ∈ G') : E S p ↔ p ∈ G' := by
    refine hE hp fun β hβ t ht ↦ hS _ (domain_mono (B.index_of_mem hα hε)
      (B.index_of_mem hα ((pair_mem_condition hα hp (mem_dom.mp hβ).choose_spec).1)) ?_ ht)
    rcases ZFSet.mem_insert_iff.mp (hpε hβ) with rfl | h
    exacts [fun _ h ↦ h, (hO1.mem hε).isTransitive _ h]
  let Good (S ε : ZFSet.{u}) := ∀ p ∈ P, dom p ⊆ ε → (p ∈ S ↔ E S p)
  have hdom {ε p : ZFSet.{u}} (hε : ε ∈ α) :
      p ∈ fsDomain M.carrier ε ↔ p ∈ fsDomain M.carrier α ∧ dom p ⊆ ε :=
    mem_fsDomain_iff_dom_subset (B.index_mem (B.index_of_mem hα hε)) (B.index_mem hα)
      (B.subset_of_mem hα hε)
  have hgood {S ε : ZFSet.{u}} (hε : ε ∈ α) (hS : Good S ε) :
      ∀ β, β ∈ insert ε ε → ∀ t ∈ fsDomain M.carrier β, t ∈ S ↔ t ∈ G' := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβ t ht
      have hβα : β ∈ α := by
        rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
        exacts [hε, hO1.isTransitive _ hε h]
      have hβε : β ⊆ ε := by
        rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
        exacts [fun _ h ↦ h, (hO1.mem hε).isTransitive _ h]
      obtain ⟨htα, htβ⟩ := (hdom hβα).mp ht
      rw [hS t (hP ▸ htα) (htβ.trans hβε)]
      exact hE htα fun δ hδ ↦ ih δ (htβ hδ) (ZFSet.mem_insert_of_mem _ (hβε (htβ hδ)))
  refine ext_subset hα hG' hMV ?_
  have he : B.gset α G' = ZFSet.sep (fun p ↦ ∃ ε ∈ α, ∃ S ∈ B.ext α G, Good S ε ∧
      dom p ⊆ insert ε ε ∧ E S p) P := by
    ext p
    rw [mem_gset hα hG', ZFSet.mem_sep, hP]
    constructor
    · intro hp
      have hpα := hG'.subset hp
      obtain ⟨-, hps, -, hpf⟩ := (mem_fsDomain (B.index_mem hα)).mp hpα
      have hpd := ((mem_fsDomain_iff_dom_subset (B.index_mem hα) (B.index_mem hα)
        fun _ h ↦ h).mp hpα).2
      obtain ⟨ε, hε, hγε, hpε⟩ : ∃ ε ∈ α, γ ⊆ ε ∧ dom p ⊆ insert ε ε := by
        by_cases hlim : ∀ β ∈ α, insert β β ∈ α
        · obtain ⟨β, hβ, hs⟩ := exists_bound_finite_subset_limit hO1
            (fun h ↦ ZFSet.notMem_empty _ (h ▸ hγ)) hlim hpd hpf
          rcases (hO1.mem hγ).subset_total (hO1.mem hβ) with h | h
          · exact ⟨β, hβ, h, hs.trans (subset_insert_self β)⟩
          · exact ⟨γ, hγ, fun _ h ↦ h, (hs.trans h).trans (subset_insert_self γ)⟩
        · push Not at hlim
          obtain ⟨β, hβ, hn⟩ := hlim
          obtain rfl : insert β β = α := by
            rcases (ZFSet.isOrdinal_succ (hO1.mem hβ)).mem_trichotomous hO1 with he | he | he
            · exact (hn he).elim
            · exact he
            rcases ZFSet.mem_insert_iff.mp he with rfl | he
            · exact (ZFSet.mem_irrefl _ hβ).elim
            · exact (ZFSet.mem_irrefl _ (hO1.isTransitive _ hβ he)).elim
          refine ⟨β, hβ, ?_, hpd⟩
          rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
          exacts [fun _ h ↦ h, (hO1.mem hβ).isTransitive _ h]
      have hεi := B.index_of_mem hα hε
      have hS : ∀ t ∈ fsDomain M.carrier ε, t ∈ B.gset ε (B.res G' ε) ↔ t ∈ G' := fun t ht ↦
        (mem_gset hεi (res_generic hα hεi (B.subset_of_mem hα hε) hG')).trans
          ⟨And.left, fun h ↦ ⟨h, ht⟩⟩
      refine ⟨hpα, ε, hε, _, hsub hε hγε, fun q hq hqε ↦ ?_, hpε, (hE' hpα hpε hε hS).mpr hp⟩
      have hqα : q ∈ fsDomain M.carrier α := hP ▸ hq
      rw [hS q ((hdom hε).mpr ⟨hqα, hqε⟩), hE' hqα (hqε.trans (subset_insert_self ε)) hε hS]
    · rintro ⟨hp, ε, hε, S, -, hS, hpε, hEp⟩
      exact (hE' hp hpε hε (hgood hε hS ε (ZFSet.mem_insert _ _))).mp hEp
  rw [he]
  exact sep_mem_of_definable (by zfdef [hd]) hPV

/-- Coordinates with the same codes give the same extension, one inclusion. -/
private theorem ext_sub_of_same (h : B.IsCoded C) (hα : B.Index α) (hγ : γ ∈ α)
    (hG : IsGeneric (B.poset hα) G) (hG' : IsGeneric (B.poset hα) G')
    (h1 : ∀ δ ∈ α, γ ⊆ δ → B.ext δ (B.res G δ) = B.ext δ (B.res G' δ))
    (h2 : ∀ β ∈ α, γ ⊆ β → B.SameAt C β G G') : B.ext α G' ⊆ B.ext α G := by
  have hV := ext_model hα hG
  have hMV := subset_ext hα hG
  obtain ⟨F, hFM, hF⟩ := exists_flat B hα
  have hFV := hMV hFM
  have hO := hMV (aleph1In_mem (M := M.carrier))
  have hg := gset_mem_ext hα hG
  have hI := hMV (ran_mem h.mem)
  have hIO {n : ZFSet.{u}} (hn : n ∈ ran C) : n ∈ aleph1In M.carrier := by
    obtain ⟨x, hx⟩ := mem_ran.mp hn
    have h0 : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 ZFSet.omega_zero
    obtain ⟨K, hK, -⟩ := exists_generic M _ (B.poset (B.index_lt h0)).one_mem_P
    obtain ⟨e, -, he⟩ := h.copy _ h0 K hK
    exact (ZFSet.pair_mem_prod.mp (he.code_sub hx)).2
  let R (S β ζ : ZFSet.{u}) := ∃ ξ ∈ aleph1In M.carrier,
    (∃ q ∈ B.gset α G, ZFSet.pair β ξ ∈ q) ∧ ∀ n ∈ ran C,
      (∃ t ∈ B.gset α G, ZFSet.pair (ZFSet.pair (ZFSet.pair β ξ) n) t ∈ F) ↔
        ∃ t ∈ S, ZFSet.pair (ZFSet.pair (ZFSet.pair β ζ) n) t ∈ F
  refine ext_subset_of_read hα hγ hG hG' h1 (R := R) (by unfold R; zfdef)
    fun β hβ hγβ ζ hζ S hS ↦ ?_
  have hrel {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) :
      (∀ n ∈ ran C, (∃ t ∈ B.gset α G, ZFSet.pair (ZFSet.pair (ZFSet.pair β ξ) n) t ∈ F) ↔
        ∃ t ∈ S, ZFSet.pair (ZFSet.pair (ZFSet.pair β ζ) n) t ∈ F) ↔
      SameCode (ran C) (B.relAt β (B.res G β)) (B.relAt β (B.res G' β)) ξ ζ := by
    refine forall₂_congr fun n hn ↦ ?_
    rw [mem_relAt hF hβ hξ (hIO hn) (K := G) (fun _ _ ↦ mem_gset hα hG),
      mem_relAt hF hβ hζ (hIO hn) hS]
  constructor
  · rintro ⟨ξ, hξ, ⟨q, hq, hqξ⟩, hs⟩
    exact (h2 β hβ hγβ ξ hξ ζ hζ ((hrel hξ).mp hs)).mp
      (mem_coord.mpr ⟨hξ, q, (mem_gset hα hG).mp hq, hqξ⟩)
  intro hz
  have hi := B.index_of_mem hα hβ
  have hs := B.subset_of_mem hα hβ
  have hK := res_generic hα hi hs hG
  have hK' := res_generic hα hi hs hG'
  have := ext_model hi hK
  obtain ⟨e, -, he⟩ := h.copy' (B.index_subset hα hβ) hK rfl
  obtain ⟨e', -, he'⟩ := h.copy' (B.index_subset hα hβ) hK' (h1 β hβ hγβ).symm
  obtain ⟨ξ, hξ, hm⟩ := exists_sameCode he' he hζ
  obtain ⟨-, q, hq, hqξ⟩ := mem_coord.mp ((h2 β hβ hγβ ξ hξ ζ hζ hm.symm).mpr hz)
  exact ⟨ξ, hξ, ⟨q, (mem_gset hα hG).mpr hq, hqξ⟩, (hrel hξ).mpr hm.symm⟩

/-- Coordinates with the same codes give the same extension. -/
theorem twin_of_same (h : B.IsCoded C) (hα : B.Index α) (hγ : γ ⊆ α) (hγi : B.Index γ)
    (hG : IsGeneric (B.poset hα) G) (hG' : IsGeneric (B.poset hα) G')
    (h0 : B.ext γ (B.res G γ) = B.ext γ (B.res G' γ))
    (h1 : ∀ δ ∈ α, γ ⊆ δ → B.ext δ (B.res G δ) = B.ext δ (B.res G' δ))
    (h2 : ∀ β ∈ α, γ ⊆ β → B.SameAt C β G G') : B.Twin C γ α G G' := by
  refine ⟨fun δ hδ hγδ ↦ ?_, h2⟩
  rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ
  · by_cases hγα : γ ∈ δ
    · rw [Book.res_self hα hG, Book.res_self hα hG']
      exact (ext_sub_of_same h hα hγα hG' hG (fun δ hδ hs ↦ (h1 δ hδ hs).symm)
        fun β hβ hs ↦ (h2 β hβ hs).symm).antisymm (ext_sub_of_same h hα hγα hG hG' h1 h2)
    · obtain rfl : γ = δ := hγ.antisymm
        (((B.index_ordinal hγi).notMem_iff_subset (B.index_ordinal hα)).mp hγα)
      exact h0
  · exact h1 δ hδ hγδ

end Book

end TopologyByExample.Forcing
