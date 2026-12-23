/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.NoNew
public import TopologyByExample.Forcing.HechlerSplitting.Transfer
import all TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Coordinates of generic filters for a finite-support iteration

A generic filter for a finite-support iteration has a coordinate at each stage, which is generic
over the extension by the earlier stages. A condition belongs to the filter if and only if its
values belong to the coordinates. Conversely a generic filter for the first stages and a generic
filter for the next iterand combine to a generic filter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Book

variable {M : CTM.{u}} {B : Book M} {α β γ δ p : ZFSet.{u}} {G H K : Set ZFSet.{u}}

/-- The coordinate of `G` at the stage `β`. -/
@[expose] noncomputable def coord (_ : Book M) (G : Set ZFSet.{u}) (β : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun ζ ↦ ∃ p ∈ G, ZFSet.pair β ζ ∈ p) (aleph1In M.carrier)

theorem mem_coord {ζ : ZFSet.{u}} :
    ζ ∈ B.coord G β ↔ ζ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair β ζ ∈ p := ZFSet.mem_sep

/-- The extension of the ground model by a filter at the stage `δ`. -/
@[expose] noncomputable def ext (_ : Book M) (δ : ZFSet.{u}) (K : Set ZFSet.{u}) : Set ZFSet.{u} :=
  genericExtension M.carrier (fsDomain M.carrier δ) K

/-- Extensions are transitive models. -/
theorem ext_model (hδ : B.Index δ) (hK : IsGeneric (B.poset hδ) K) : TransitiveModel (B.ext δ K) :=
  (M.extend _ hK).model

theorem subset_ext (hδ : B.Index δ) (hK : IsGeneric (B.poset hδ) K) : M.carrier ⊆ B.ext δ K :=
  subset_genericExtension (B.poset hδ) hK.one_mem

/-- The generic filter as a set. -/
@[expose] noncomputable def gset (_ : Book M) (δ : ZFSet.{u}) (K : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (· ∈ K) (fsDomain M.carrier δ)

theorem mem_gset (hδ : B.Index δ) (hK : IsGeneric (B.poset hδ) K) : p ∈ B.gset δ K ↔ p ∈ K :=
  mem_genericSet hK.subset

theorem gset_mem_ext (hδ : B.Index δ) (hK : IsGeneric (B.poset hδ) K) :
    B.gset δ K ∈ B.ext δ K := genericSet_mem_genericExtension (B.poset hδ) hK.toIsFilter

/-- An extension is contained in every model with the generic filter. -/
theorem ext_subset (hδ : B.Index δ) (hK : IsGeneric (B.poset hδ) K) {V : Set ZFSet.{u}}
    [TransitiveModel V] (hV : M.carrier ⊆ V) (hg : B.gset δ K ∈ V) : B.ext δ K ⊆ V :=
  genericExtension_subset_of_mem (B.poset hδ) hK.subset hV hg

theorem res_res (hδ : B.Index δ) (hγ : B.Index γ) (hγδ : γ ⊆ δ) :
    B.res (B.res G δ) γ = B.res G γ :=
  Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, domain_mono hδ hγ hγδ h.2⟩, h.2⟩⟩

/-- Extensions by restrictions are smaller. -/
theorem ext_res_subset (hα : B.Index α) (hδ : B.Index δ) (hs : δ ⊆ α)
    (hG : IsGeneric (B.poset hα) G) : B.ext δ (B.res G δ) ⊆ B.ext α G := by
  have := ext_model hα hG
  have hK := res_generic hα hδ hs hG
  refine ext_subset hδ hK (subset_ext hα hG) ?_
  have hPM := subset_ext hα hG (fsDomain_mem (B.index_mem hδ))
  have hgM := gset_mem_ext hα hG
  have he : B.gset δ (B.res G δ) = ZFSet.sep (· ∈ B.gset α G) (fsDomain M.carrier δ) := by
    ext p
    rw [mem_gset hδ hK, ZFSet.mem_sep, mem_gset hα hG]
    exact and_comm
  rw [he]
  exact sep_mem_of_definable (by zfdef) hPM

/-- Pairs in a condition. -/
theorem pair_mem_condition (hα : B.Index α) (hp : p ∈ fsDomain M.carrier α) {ζ : ZFSet.{u}}
    (h : ZFSet.pair β ζ ∈ p) :
    β ∈ α ∧ ζ ∈ aleph1In M.carrier ∧ β ∈ dom p ∧ apply p β = ζ := by
  obtain ⟨-, hs, hf, -⟩ := (mem_fsDomain (B.index_mem hα)).mp hp
  obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hs h)
  exact ⟨h1, h2, mem_dom.mpr ⟨_, h⟩, apply_eq_of_mem hf h⟩

theorem pair_mem_restrict {ζ : ZFSet.{u}} :
    ZFSet.pair β ζ ∈ restrict p δ ↔ ZFSet.pair β ζ ∈ p ∧ β ∈ δ := by
  rw [mem_restrict]
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨β, h, ζ, rfl⟩⟩
  rintro ⟨x, hx, y, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact hx

/-- The coordinate at an earlier stage depends only on the restriction. -/
theorem coord_res (hα : B.Index α) (hδ : B.Index δ) (hs : δ ⊆ α)
    (hG : IsGeneric (B.poset hα) G) (hβ : β ∈ δ) : B.coord (B.res G δ) β = B.coord G β := by
  ext ζ
  rw [mem_coord, mem_coord]
  refine and_congr_right fun _ ↦ ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp.1, h⟩, fun ⟨p, hp, h⟩ ↦
    ⟨_, restrict_mem_res hα hδ hs hG hp, pair_mem_restrict.mpr ⟨h, hβ⟩⟩⟩

theorem restrict_restrict (h : γ ⊆ δ) : restrict (restrict p δ) γ = restrict p γ := by
  ext z
  simp only [mem_restrict]
  constructor
  · rintro ⟨⟨h1, -⟩, h2⟩
    exact ⟨h1, h2⟩
  · rintro ⟨h1, x, hx, y, rfl⟩
    exact ⟨⟨h1, x, h hx, y, rfl⟩, x, hx, y, rfl⟩

theorem sub_succ (β : ZFSet.{u}) : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h

/-- The relation at a good stage is a preorder. -/
theorem rel_isPre (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
    IsPre (aleph1In M.carrier) (B.rel hβ K) := by
  obtain ⟨h1, h2, h3⟩ := (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ)
    (name_mem hβ)).mp hgood.1 K hK
  exact ⟨fun x h ↦ ZFSet.sep_subset (show x ∈ fsEvalRel M.carrier (apply B.f β) _ from h),
    omega_subset_aleph1In ZFSet.omega_zero, h1, h2, h3⟩

theorem rel_mem_ext (hβ : β ∈ aleph2In M.carrier) (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
    B.rel hβ K ∈ B.ext β K :=
  have := ext_model (B.index_lt hβ) hK
  fsEvalRel_mem_ext (subset_ext (B.index_lt hβ) hK) (name_mem hβ) (gset_mem_ext _ hK)

/-- A condition whose restriction and last value belong to a generic filter belongs to it. -/
theorem mem_of_top (hβ : β ∈ aleph2In M.carrier) (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hp : p ∈ fsDomain M.carrier (insert β β)) (hr : restrict p β ∈ G)
    (h : ∀ ζ, ZFSet.pair β ζ ∈ p → ζ ∈ B.coord G β) : p ∈ G := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  obtain ⟨r₀, hr₀, hr₀d⟩ : ∃ r₀ ∈ G, ∀ ζ, ZFSet.pair β ζ ∈ p → ZFSet.pair β ζ ∈ r₀ := by
    by_cases hd : β ∈ dom p
    · obtain ⟨ζ, hζ⟩ := mem_dom.mp hd
      obtain ⟨-, r₀, hr₀, h0⟩ := mem_coord.mp (h ζ hζ)
      refine ⟨r₀, hr₀, fun ζ' hζ' ↦ ?_⟩
      rwa [((mem_fsDomain (B.index_mem hi)).mp hp).2.2.1.2 _ _ _ hζ' hζ]
    · exact ⟨_, hr, fun ζ hζ ↦ (hd (mem_dom.mpr ⟨ζ, hζ⟩)).elim⟩
  obtain ⟨r₁, hr₁, h1, h2⟩ := hG.directed hr₀ hr
  obtain ⟨q, hq, hqd, hq1⟩ := exists_top hβ hG hr₁
  have hq0 := (B.poset hi).le_trans hq1 h1
  refine hG.upward hq hp (le_of_restrict hβ (hG.subset hq) hp hqd ?_ fun hg hd ↦ ?_)
  · have := fsIter_le_restrict (book := B.f) hi hil (sub_succ β)
      ((B.poset hi).le_trans hq1 h2)
    rwa [restrict_restrict fun _ h ↦ h] at this
  · obtain ⟨ζ, hζ⟩ := mem_dom.mp hd
    have h3 := hr₀d ζ hζ
    have := ((mem_fsIterLe_iff (B.index_subset hi) (B.index_mem hi)).mp hq0).2.2.2 β
      (mem_dom.mpr ⟨ζ, h3⟩) hg
    rwa [(pair_mem_condition hi (hG.subset hr₀) h3).2.2.2,
      ← (pair_mem_condition hi hp hζ).2.2.2] at this

/-- The conditions with one coordinate added. -/
theorem insert_mem_domain (B : Book M) (hβ : β ∈ aleph2In M.carrier) {u ζ : ZFSet.{u}}
    (hu : u ∈ fsDomain M.carrier β) (hζ : ζ ∈ aleph1In M.carrier) :
    insert (ZFSet.pair β ζ) u ∈ fsDomain M.carrier (insert β β) :=
  (insert_le hβ hu hζ (empty_mem_fsDomain (B.index_mem (B.index_succ hβ))) (by
      have : restrict (∅ : ZFSet.{u}) β = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦
        ZFSet.notMem_empty x (mem_restrict.mp hx).1
      change (B.poset (B.index_lt hβ)).Le u (restrict ∅ β)
      rw [this]
      exact (B.poset (B.index_lt hβ)).le_one u hu) fun _ hd ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hd
        exact (ZFSet.notMem_empty _ hy).elim).mem_left

/-- The last coordinate of a generic filter is generic over the previous extension. -/
theorem coord_isGenericSet (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G) :
    IsGenericSet (B.ext β (B.res G β)) (aleph1In M.carrier) (B.rel hβ (B.res G β))
      (B.coord G β) := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs := sub_succ β
  have hK := res_generic hi hil hs hG
  have hpre := rel_isPre hβ hgood hK
  have hup : ∀ ξ ∈ B.coord G β, ∀ η, ZFSet.pair ξ η ∈ B.rel hβ (B.res G β) → η ∈ B.coord G β := by
    intro ξ hξ η hle
    obtain ⟨hξ1, p, hp, hξp⟩ := mem_coord.mp hξ
    have hη := hpre.right hle
    obtain ⟨u, hu, hf⟩ := exists_forces_rel hβ hK hle
    obtain ⟨r₁, hr₁, h1, h2⟩ := hG.directed hp hu.1
    obtain ⟨r, hr, hrd, hr1⟩ := exists_top hβ hG hr₁
    have hrp := (B.poset hi).le_trans hr1 h1
    have hrK := restrict_mem_res hi hil hs hG hr
    have hqu : (B.poset hil).Le (restrict r β) u := by
      have := fsIter_le_restrict (book := B.f) hi hil hs ((B.poset hi).le_trans hr1 h2)
      rwa [show restrict u β = u from (restrict_eq_iff B hβ (domain_mono hi hil hs hu.2) hu.2).mpr
        ⟨fun _ h ↦ h, fun z hz ↦ .inl hz⟩] at this
    have hq := insert_mem_domain B hβ hu.2 hη
    refine mem_coord.mpr ⟨hη, _, hG.upward hr hq (le_of_restrict hβ (hG.subset hr) hq hrd ?_
      fun _ _ ↦ ?_), ZFSet.mem_insert _ _⟩
    · rwa [restrict_insert B hβ hu.2 hη hq]
    · rw [(pair_mem_condition hi hq (ZFSet.mem_insert _ _)).2.2.2]
      refine (fsNameMem_iff_forall_generic M B.mem B.func hil (name_mem hβ) hrK.2
        (dom_apply hi (hG.subset hr) hrd).1 hη).mpr fun K' hK' hrK' ↦ ?_
      have hd := pair_mem_condition hi (hG.subset hp) hξp
      have h3 := rel_of_le hβ hgood hK' hrp hd.2.2.1 hrK'
      rw [hd.2.2.2] at h3
      exact (rel_isPre hβ hgood hK').trans _ _ _ h3
        ((fsNameMem_iff_forall_generic M B.mem B.func hil (name_mem hβ) hu.2 hξ1 hη).mp hf K' hK'
          (hK'.upward hrK' hu.2 hqu))
  have hval {r : ZFSet.{u}} (hr : r ∈ G) (hrd : β ∈ dom r) : apply r β ∈ B.coord G β :=
    have h := dom_apply hi (hG.subset hr) hrd
    mem_coord.mpr ⟨h.1, r, hr, h.2⟩
  refine ⟨ZFSet.sep_subset, ?_, hup, fun ξ hξ η hη ↦ ?_, fun D hD hd ↦ ?_⟩
  · obtain ⟨r, hr, hrd, -⟩ := exists_top hβ hG hG.one_mem
    exact hup _ (hval hr hrd) ∅ (hpre.top _ (dom_apply hi (hG.subset hr) hrd).1)
  · obtain ⟨-, p, hp, hξp⟩ := mem_coord.mp hξ
    obtain ⟨-, q, hq, hηq⟩ := mem_coord.mp hη
    obtain ⟨r₁, hr₁, h1, h2⟩ := hG.directed hp hq
    obtain ⟨r, hr, hrd, hr1⟩ := exists_top hβ hG hr₁
    have hrK := restrict_mem_res hi hil hs hG hr
    have hd := pair_mem_condition hi (hG.subset hp) hξp
    have hd' := pair_mem_condition hi (hG.subset hq) hηq
    have h3 := rel_of_le hβ hgood hK ((B.poset hi).le_trans hr1 h1) hd.2.2.1 hrK
    have h4 := rel_of_le hβ hgood hK ((B.poset hi).le_trans hr1 h2) hd'.2.2.1 hrK
    exact ⟨_, hval hr hrd, hd.2.2.2 ▸ h3, hd'.2.2.2 ▸ h4⟩
  · obtain ⟨q, hq, hqd, hqD⟩ := exists_top_mem hβ hG hK hD fun ζ hζ ↦ by
      obtain ⟨η, hη, hle⟩ := hd ζ hζ
      exact ⟨η, hη, hpre.left hle, hle⟩
    exact ⟨_, hval hq hqd, hqD⟩

/-- A generic filter for the first stages and a generic filter for the next iterand combine to a
generic filter. -/
theorem exists_combine (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K) {g : ZFSet.{u}}
    (hg : IsGenericSet (B.ext β K) (aleph1In M.carrier) (B.rel hβ K) g) :
    ∃ G, IsGeneric (B.poset (B.index_succ hβ)) G ∧ B.res G β = K ∧ B.coord G β = g := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs := sub_succ β
  have hpre := rel_isPre hβ hgood hK
  have := ext_model hil hK
  have hr0 : restrict (∅ : ZFSet.{u}) β = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦
    ZFSet.notMem_empty x (mem_restrict.mp hx).1
  have hself {u : ZFSet.{u}} (hu : u ∈ fsDomain M.carrier β) : restrict u β = u :=
    (restrict_eq_iff B hβ (domain_mono hi hil hs hu) hu).mpr
      ⟨fun _ h ↦ h, fun z hz ↦ .inl hz⟩
  let G : Set ZFSet.{u} := {p | p ∈ fsDomain M.carrier (insert β β) ∧ restrict p β ∈ K ∧
    ∀ ζ, ZFSet.pair β ζ ∈ p → ζ ∈ g}
  have hup {p q : ZFSet.{u}} (hp : p ∈ G) (hq : q ∈ fsDomain M.carrier (insert β β))
      (hle : (B.poset hi).Le p q) : q ∈ G := by
    refine ⟨hq, hK.upward hp.2.1 (restrict_mem_domain hi hil hs hq)
      (fsIter_le_restrict (book := B.f) hi hil hs hle), fun ζ hζ ↦ ?_⟩
    have hd := pair_mem_condition hi hq hζ
    have hpd := ((mem_fsIterLe_iff (B.index_subset hi) (B.index_mem hi)).mp hle).2.2.1 hd.2.2.1
    have h := rel_of_le hβ hgood hK hle hd.2.2.1 hp.2.1
    rw [hd.2.2.2] at h
    exact hg.up _ (hp.2.2 _ (dom_apply hi hp.1 hpd).2) _ h
  have hins {u ζ : ZFSet.{u}} (hu : u ∈ K) (hζ : ζ ∈ g) : insert (ZFSet.pair β ζ) u ∈ G := by
    have hq := insert_mem_domain B hβ (hK.subset hu) (hg.sub hζ)
    refine ⟨hq, ?_, fun ζ' hζ' ↦ ?_⟩
    · rwa [restrict_insert B hβ (hK.subset hu) (hg.sub hζ) hq]
    · rwa [← (pair_mem_condition hi hq hζ').2.2.2,
        (pair_mem_condition hi hq (ZFSet.mem_insert _ _)).2.2.2]
  have hbelow {p : ZFSet.{u}} (hp : p ∈ G) : ∃ ζ ∈ g, ∀ η ∈ g, ZFSet.pair η ζ ∈ B.rel hβ K →
      ∃ u ∈ K, ∀ v ∈ K, (B.poset hil).Le v u →
        (B.poset hi).Le (insert (ZFSet.pair β η) v) p := by
    by_cases hd : β ∈ dom p
    · obtain ⟨ζ, hζ⟩ := mem_dom.mp hd
      refine ⟨ζ, hp.2.2 ζ hζ, fun η hη hle ↦ ?_⟩
      obtain ⟨u₁, hu₁, hf⟩ := exists_forces_rel hβ hK hle
      obtain ⟨u, hu, h1, h2⟩ := hK.directed hu₁ hp.2.1
      refine ⟨u, hu, fun v hv hvu ↦ insert_le hβ (hK.subset hv) (hg.sub hη) hp.1
        ((B.poset hil).le_trans hvu h2) fun _ _ ↦ ?_⟩
      rw [(pair_mem_condition hi hp.1 hζ).2.2.2]
      exact fsNameMem_of_le (fun _ _ _ h h' ↦ (B.poset hil).le_trans h h')
        ((B.poset hil).le_trans hvu h1) hf
    · exact ⟨∅, hg.zero, fun η hη _ ↦ ⟨_, hp.2.1, fun v hv hvu ↦
        insert_le hβ (hK.subset hv) (hg.sub hη) hp.1 hvu fun _ h ↦ (hd h).elim⟩⟩
  have hG : IsGeneric (B.poset hi) G := by
    refine ⟨⟨fun p hp ↦ hp.1, ?_, fun p q hp hq hle ↦ hup hp hq hle, fun p q hp hq ↦ ?_⟩,
      fun D hD hd ↦ ?_⟩
    · exact ⟨(B.poset hi).one_mem_P, hr0.symm ▸ hK.one_mem,
        fun ζ hζ ↦ (ZFSet.notMem_empty _ hζ).elim⟩
    · obtain ⟨ζ₁, hζ₁, h1⟩ := hbelow hp
      obtain ⟨ζ₂, hζ₂, h2⟩ := hbelow hq
      obtain ⟨η, hη, hη1, hη2⟩ := hg.dir _ hζ₁ _ hζ₂
      obtain ⟨u₁, hu₁, h1⟩ := h1 η hη hη1
      obtain ⟨u₂, hu₂, h2⟩ := h2 η hη hη2
      obtain ⟨u, hu, hu1, hu2⟩ := hK.directed hu₁ hu₂
      exact ⟨_, hins hu hη, h1 u hu hu1, h2 u hu hu2⟩
    · obtain ⟨R, hR⟩ : ∃ R, R = B.rel hβ K := ⟨_, rfl⟩
      obtain ⟨g', hg'⟩ : ∃ g', g' = B.gset β K := ⟨_, rfl⟩
      have hRN : R ∈ B.ext β K := hR ▸ rel_mem_ext hβ hK
      have hgN : g' ∈ B.ext β K := hg' ▸ gset_mem_ext hil hK
      have hO := subset_ext hil hK aleph1In_mem
      have hDN := subset_ext hil hK hD
      obtain ⟨P, hP⟩ : ∃ P, P = fsDomain M.carrier (insert β β) := ⟨_, rfl⟩
      have hPN := subset_ext hil hK (hP ▸ fsDomain_mem (B.index_mem hi))
      have hβN := subset_ext hil hK (B.index_mem hil)
      have hE : ZFSet.sep (fun ζ ↦ ∃ p ∈ D, p ∈ P ∧ restrict p β ∈ g' ∧
          ∀ ζ' ∈ aleph1In M.carrier, ZFSet.pair β ζ' ∈ p → ZFSet.pair ζ ζ' ∈ R)
            (aleph1In M.carrier) ∈ B.ext β K :=
        sep_mem_of_definable (by zfdef) hO
      obtain ⟨ζ, hζ, hζE⟩ := hg.meets _ hE fun ζ₀ hζ₀ ↦ by
        have hq := insert_mem_domain B hβ (hK.subset hK.one_mem) hζ₀
        obtain ⟨G', hG', hqG, hres⟩ := exists_extend hi hil hs hK hq
          (by rw [restrict_insert B hβ (hK.subset hK.one_mem) hζ₀ hq]; exact hK.one_mem)
        obtain ⟨p, hp, hpD⟩ := hG'.meets_dense D hD hd
        obtain ⟨r₁, hr₁, h1, h2⟩ := hG'.directed hp hqG
        obtain ⟨r, hr, hrd, hr1⟩ := exists_top hβ hG' hr₁
        have hrK : restrict r β ∈ K := hres ▸ restrict_mem_res hi hil hs hG' hr
        have hpK : restrict p β ∈ K := hres ▸ restrict_mem_res hi hil hs hG' hp
        have hd0 := pair_mem_condition hi hq (ZFSet.mem_insert _ _)
        have h3 := rel_of_le hβ hgood hK ((B.poset hi).le_trans hr1 h2) hd0.2.2.1 hrK
        rw [hd0.2.2.2] at h3
        refine ⟨_, ZFSet.mem_sep.mpr ⟨(dom_apply hi (hG'.subset hr) hrd).1, p, hpD,
          hP ▸ hG'.subset hp, hg' ▸ (mem_gset hil hK).mpr hpK, fun ζ' _ hζ' ↦ ?_⟩, h3⟩
        have hd1 := pair_mem_condition hi (hG'.subset hp) hζ'
        have h4 := rel_of_le hβ hgood hK ((B.poset hi).le_trans hr1 h1) hd1.2.2.1 hrK
        rwa [hd1.2.2.2, ← hR] at h4
      obtain ⟨-, p, hpD, hpd, hpg, hall⟩ := ZFSet.mem_sep.mp hζE
      rw [hP] at hpd
      refine ⟨p, ⟨hpd, (mem_gset hil hK).mp (hg' ▸ hpg), fun ζ' hζ' ↦ ?_⟩, hpD⟩
      exact hg.up ζ hζ ζ' (hR ▸ hall ζ' (pair_mem_condition hi hpd hζ').2.1 hζ')
  refine ⟨G, hG, Set.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩, ZFSet.ext fun ζ ↦ ⟨fun hζ ↦ ?_,
    fun hζ ↦ ?_⟩⟩
  · have := hp.1.2.1
    rwa [hself hp.2] at this
  · refine ⟨⟨domain_mono hi hil hs (hK.subset hp), ?_, fun ζ hζ ↦ ?_⟩, hK.subset hp⟩
    · rwa [hself (hK.subset hp)]
    · exact (ZFSet.mem_irrefl _ (pair_mem_condition hil (hK.subset hp) hζ).1).elim
  · obtain ⟨-, p, hp, h⟩ := mem_coord.mp hζ
    exact hp.2.2 ζ h
  · exact mem_coord.mpr ⟨hg.sub hζ, _, hins hK.one_mem hζ, ZFSet.mem_insert _ _⟩

/-- A condition belongs to a generic filter exactly when its values belong to the coordinates. -/
theorem mem_iff_coord (hα : B.Index α) (hG : IsGeneric (B.poset hα) G)
    (hp : p ∈ fsDomain M.carrier α) :
    p ∈ G ↔ ∀ β ζ, ZFSet.pair β ζ ∈ p → ζ ∈ B.coord G β := by
  refine ⟨fun h β ζ hβ ↦ mem_coord.mpr ⟨(pair_mem_condition hα hp hβ).2.1, p, h, hβ⟩, fun h ↦ ?_⟩
  suffices H : ∀ δ, δ ∈ insert α α → restrict p δ ∈ G by
    have := H α (ZFSet.mem_insert _ _)
    rwa [show restrict p α = p from ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
      obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp
        (((mem_fsDomain (B.index_mem hα)).mp hp).2.1 hz)
      exact pair_mem_restrict.mpr ⟨hz, hx⟩⟩] at this
  intro δ
  induction δ using ZFSet.inductionOn with
  | h δ ih =>
    intro hδ
    have hδα : δ ⊆ α := by
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | h
      exacts [fun _ h ↦ h, B.subset_of_mem hα h]
    have hδi : B.Index δ := by
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | h
      exacts [hα, B.index_of_mem hα h]
    have hpδ := restrict_mem_domain hα hδi hδα hp
    by_cases h0 : δ = ∅
    · subst h0
      rw [show restrict p ∅ = ∅ from (ZFSet.eq_empty _).mpr fun x hx ↦ by
        obtain ⟨-, a, ha, -⟩ := mem_restrict.mp hx
        exact ZFSet.notMem_empty a ha]
      exact hG.one_mem
    by_cases hlim : ∀ β ∈ δ, insert β β ∈ δ
    · obtain ⟨β, hβ, hsub⟩ := exists_bound_finite_subset_limit (B.index_ordinal hδi) h0 hlim
        ((mem_fsDomain_iff_dom_subset (B.index_mem hδi) (B.index_mem hα) hδα).mp hpδ).2
        ((mem_fsDomain (B.index_mem hδi)).mp hpδ).2.2.2
      have := ih β hβ (ZFSet.mem_insert_of_mem _ (hδα hβ))
      rwa [show restrict p β = restrict p δ from ZFSet.ext fun z ↦ ?_] at this
      constructor
      · intro hz
        obtain ⟨hz, x, hx, y, rfl⟩ := mem_restrict.mp hz
        exact pair_mem_restrict.mpr ⟨hz, B.subset_of_mem hδi hβ hx⟩
      · intro hz
        obtain ⟨hzp, x, hx, y, rfl⟩ := mem_restrict.mp hz
        exact pair_mem_restrict.mpr ⟨hzp, hsub (mem_dom.mpr ⟨y, hz⟩)⟩
    · push Not at hlim
      obtain ⟨β, hβ, hn⟩ := hlim
      obtain rfl : insert β β = δ := by
        have hO := B.index_ordinal hδi
        rcases (ZFSet.isOrdinal_succ (hO.mem hβ)).mem_trichotomous hO with he | he | he
        · exact (hn he).elim
        · exact he
        rcases ZFSet.mem_insert_iff.mp he with rfl | he
        · exact (ZFSet.mem_irrefl _ hβ).elim
        · exact (ZFSet.mem_irrefl _ (hO.isTransitive _ hβ he)).elim
      have hβ2 : β ∈ aleph2In M.carrier := B.index_subset hα (hδα hβ)
      have hK := res_generic hα hδi hδα hG
      have hr := ih β hβ (ZFSet.mem_insert_of_mem _ (hδα hβ))
      refine (mem_of_top hβ2 hK hpδ ⟨?_, ?_⟩ fun ζ hζ ↦ ?_).1
      · rwa [restrict_restrict (sub_succ β)]
      · rw [restrict_restrict (sub_succ β)]
        exact domain_mono hδi (B.index_lt hβ2) (sub_succ β)
          (restrict_mem_domain hα (B.index_lt hβ2) (fun _ h ↦ hδα (sub_succ β h)) hp)
      · rw [coord_res hα hδi hδα hG (ZFSet.mem_insert _ _)]
        exact h β ζ (pair_mem_restrict.mp hζ).1

end Book

end TopologyByExample.Forcing
