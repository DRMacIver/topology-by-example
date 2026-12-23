/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.HereditaryRows3.Locale
public import TopologyByExample.Wip.HereditaryRows3.TwinFilters
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Generic filters which agree on a closed set and have opposite first values

Let `E` and `δ` be closed under the names of the relations of an iteration of normal copies, and let
`C` be a set of stages outside `E` at which Hechler forcing is used. There are two generic filters
which are equal at the stages before `γ`, agree at the stages in `E` below `δ`, and whose Hechler
reals at the stages in `C` from `γ` on have different first values. Both filters may contain any
given condition which is trivial at the stages in `C` and decides the statements on its own
coordinates.

* `Decided`, `NormalBook.exists_decided`: the conditions used here belong to every generic filter.
* `NormalBook.exists_twins`: the statement above.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

variable {M : CTM.{u}} {B : Book M} {J L Q E δ α β γ q q' : ZFSet.{u}} {C : Set ZFSet.{u}}
  {G G' K K' : Set ZFSet.{u}}

/-- The sets `g` and `g'` agree on `δ` if the stage is in `E`, and they give reals with different
first values if the stage is in `C`. -/
@[expose] def Opposite (O L E δ : ZFSet.{u}) (C : Set ZFSet.{u}) (β g g' : ZFSet.{u}) : Prop :=
  (β ∈ E → ∀ ξ ∈ δ, ξ ∈ g ↔ ξ ∈ g') ∧ (β ∈ C → (FirstZero O L g ↔ ¬FirstZero O L g'))

/-- At each stage at which `q` is not trivial, the restriction of `q` decides whether the finite set
given by the value of `q` is free. -/
@[expose] def Decided (B : Book M) (J q : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ ζ, ZFSet.pair β ζ ∈ q → ∀ a i,
    ZFSet.pair ζ (ZFSet.pair a i) ∈ J → ∃ η ∈ aleph1In M.carrier,
      ZFSet.pair η (ZFSet.pair a ∅) ∈ J ∧ ∀ K K', IsGeneric (B.poset (B.index_lt hβ)) K →
        IsGeneric (B.poset (B.index_lt hβ)) K' → restrict q β ∈ K → restrict q β ∈ K' →
          (ZFSet.pair ∅ η ∈ B.rel hβ K ↔ ZFSet.pair ∅ η ∈ B.rel hβ K')

/-- All stages from which `C` is chosen use normal copies of Hechler forcing. -/
@[expose] def HechlerStages (B : Book M) (L : ZFSet.{u}) (C : Set ZFSet.{u}) : Prop :=
  ∀ β ∈ C, ∀ hβ : β ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
    ∃ e φ, NormalCopy (M.extend _ hK).carrier (aleph1In M.carrier) L (B.rel hβ K) e φ

namespace NormalBook

/-- Filters which agree at the stages in `E` below `δ` agree about conditions with values there. -/
private theorem mem_iff_of_agree (hα : B.Index α) (hG : IsGeneric (B.poset hα) G)
    (hG' : IsGeneric (B.poset hα) G')
    (h : ∀ β ∈ α, β ∈ E → ∀ ξ ∈ δ, ξ ∈ B.coord G β ↔ ξ ∈ B.coord G' β) {t : ZFSet.{u}}
    (ht : t ∈ fsDomain M.carrier α) (htE : ∀ ε i, ZFSet.pair ε i ∈ t → ε ∈ E ∧ i ∈ δ) :
    t ∈ G ↔ t ∈ G' := by
  rw [Book.mem_iff_coord hα hG ht, Book.mem_iff_coord hα hG' ht]
  refine forall₂_congr fun β ζ ↦ imp_congr_right fun hβ ↦ ?_
  exact h β (Book.pair_mem_condition hα ht hβ).1 (htE β ζ hβ).1 ζ (htE β ζ hβ).2

/-- Twins agree at all stages in `E` below `δ`. -/
private theorem agree_of_twins (hα : B.Index α) (hγ : B.Index γ) (hs : γ ⊆ α)
    (hG : IsGeneric (B.poset hα) G) (hG' : IsGeneric (B.poset hα) G')
    (h : B.Twins (Opposite (aleph1In M.carrier) L E δ C) γ α G G') :
    ∀ β ∈ α, β ∈ E → ∀ ξ ∈ δ, ξ ∈ B.coord G β ↔ ξ ∈ B.coord G' β := by
  intro β hβ hβE ξ hξ
  by_cases hγβ : γ ⊆ β
  · exact (h.rel β hβ hγβ).1 hβE ξ hξ
  · have hβγ : β ∈ γ := by
      by_contra hn
      exact hγβ (((B.index_ordinal (B.index_of_mem hα hβ)).notMem_iff_subset
        (B.index_ordinal hγ)).mp hn)
    rw [← Book.coord_res hα hγ hs hG hβγ, ← Book.coord_res hα hγ hs hG' hβγ, h.base]

/-- The relations at a stage in `E` agree on `δ` for twins. -/
private theorem sameOn (hE : Locale M B J L E δ) (hβ : β ∈ aleph2In M.carrier) (hβE : β ∈ E)
    (hγ : B.Index γ) (hs : γ ⊆ β) (hK : IsGeneric (B.poset (B.index_lt hβ)) K)
    (hK' : IsGeneric (B.poset (B.index_lt hβ)) K')
    (h : B.Twins (Opposite (aleph1In M.carrier) L E δ C) γ β K K') :
    SameOn δ (B.rel hβ K) (B.rel hβ K') := by
  intro ζ hζ η hη
  have hi := B.index_lt hβ
  have hag := agree_of_twins hi hγ hs hK hK' h
  rw [Book.rel, Book.rel, mem_fsEvalRel, mem_fsEvalRel]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun t ↦
    and_congr_right fun ht ↦ ?_
  rw [mem_genericSet hK.subset, mem_genericSet hK'.subset]
  by_cases htd : t ∈ fsDomain M.carrier β
  · exact mem_iff_of_agree hi hK hK' hag htd (hE.support β hβE ζ hζ η hη t htd ht)
  · exact iff_of_false (fun h ↦ htd (hK.subset h)) fun h ↦ htd (hK'.subset h)

/-- The value of a condition, or `∅`. -/
private theorem exists_value (hα : B.Index α) (hq : q ∈ fsDomain M.carrier α) (β : ZFSet.{u}) :
    ∃ ζ ∈ aleph1In M.carrier, (∀ ζ', ZFSet.pair β ζ' ∈ q → ζ' = ζ) ∧
      (β ∈ dom q → ZFSet.pair β ζ ∈ q) ∧ (β ∉ dom q → ζ = ∅) := by
  by_cases h : β ∈ dom q
  · obtain ⟨h1, h2⟩ := Book.dom_apply hα hq h
    exact ⟨_, h1, fun ζ' h' ↦ (Book.pair_mem_condition hα hq h').2.2.2.symm, fun _ ↦ h2,
      fun h' ↦ (h' h).elim⟩
  · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun ζ' h' ↦
      (h (mem_dom.mpr ⟨_, h'⟩)).elim, fun h' ↦ (h h').elim, fun _ ↦ rfl⟩

/-- Two conditions are fair together if one of them is trivial at each stage, or if they are equal,
trivial at the stages in `C`, and decided. -/
private theorem fair (h : NormalBook M B J L Q) (hE : Locale M B J L E δ)
    (hC : HechlerStages B L C) (hCE : ∀ β ∈ C, β ∉ E) (hγ : B.Index γ) (hα : B.Index α)
    (hq : q ∈ fsDomain M.carrier α) (hq' : q' ∈ fsDomain M.carrier α)
    (hqq : (∀ β, β ∈ dom q → β ∉ dom q') ∨ q' = q ∧ (∀ β ∈ C, γ ⊆ β → β ∉ dom q) ∧ Decided B J q) :
    B.Fair (Opposite (aleph1In M.carrier) L E δ C) γ α q q' := by
  intro β hβ hβα hγβ K K' hK hK' ht hqK hqK'
  have hO := isOrdinal_aleph1In (M := M.carrier)
  obtain ⟨ζ, hζ, h1, h2, h3⟩ := exists_value hα hq β
  obtain ⟨ζ', hζ', h1', h2', h3'⟩ := exists_value hα hq' β
  have hN := (M.extend _ hK).countable
  have hN' := (M.extend _ hK').countable
  have hst := h.stage β hβ K hK
  have hst' := h.stage β hβ K' hK'
  suffices H : ∃ g g', IsGenericSet (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) g ∧
      IsGenericSet (M.extend _ hK').carrier (aleph1In M.carrier) (B.rel hβ K') g' ∧
        Opposite (aleph1In M.carrier) L E δ C β g g' ∧ ζ ∈ g ∧ ζ' ∈ g' by
    obtain ⟨g, g', hg, hg', hQ, h4, h5⟩ := H
    exact ⟨g, g', hg, hg', hQ, fun x hx ↦ h1 x hx ▸ h4, fun x hx ↦ h1' x hx ▸ h5⟩
  by_cases hβE : β ∈ E
  · obtain ⟨g, g', hg, hg', h4, h5, h6⟩ := hst.exists_twin hst' hN hN' h.coding h.finite hO
      hE.closed (sameOn hE hβ hβE hγ hγβ hK hK' ht) hζ hζ' (by
        rcases hqq with hqq | ⟨rfl, -, hd⟩
        · by_cases hβq : β ∈ dom q
          · exact .inl (h3' (hqq β hβq))
          · exact .inr (.inl (h3 hβq))
        · by_cases hβq : β ∈ dom q'
          · refine .inr (.inr ⟨h1 ζ' (h2' hβq), fun a i hJ ↦ ?_⟩)
            obtain ⟨η, hη, h4, h5⟩ := hd β hβ ζ (h2 hβq) a i hJ
            exact ⟨η, hη, h4, h5 K K' hK hK' hqK hqK'⟩
          · exact .inl (h3' hβq))
    exact ⟨g, g', hg, hg', ⟨fun _ ↦ h6, fun hβC ↦ (hCE β hβC hβE).elim⟩, h4, h5⟩
  by_cases hβC : β ∈ C
  · obtain ⟨e, φ, hc⟩ := hC β hβC hβ K hK
    obtain ⟨e', φ', hc'⟩ := hC β hβC hβ K' hK'
    obtain ⟨g, g', hg, hg', h4, h5, h6⟩ := exists_opposite hc hc' hN hN' h.coding hζ hζ' (by
      rcases hqq with hqq | ⟨rfl, hqC, -⟩
      · by_cases hβq : β ∈ dom q
        · exact .inr (h3' (hqq β hβq))
        · exact .inl (h3 hβq)
      · exact .inl (h3 (hqC β hβC hγβ)))
    exact ⟨g, g', hg, hg', ⟨fun h ↦ (hβE h).elim, fun _ ↦ h6⟩, h4, h5⟩
  · obtain ⟨g, -, hg, -, h4, -⟩ := hst.exists_twin hst hN hN h.coding h.finite hO hE.closed
      (fun _ _ _ _ ↦ Iff.rfl) hζ (omega_subset_aleph1In ZFSet.omega_zero) (.inl rfl)
    obtain ⟨g', -, hg', -, h5, -⟩ := hst'.exists_twin hst' hN' hN' h.coding h.finite hO hE.closed
      (fun _ _ _ _ ↦ Iff.rfl) hζ' (omega_subset_aleph1In ZFSet.omega_zero) (.inl rfl)
    exact ⟨g, g', hg, hg', ⟨fun h ↦ (hβE h).elim, fun h ↦ (hβC h).elim⟩, h4, h5⟩

/-- **Twins.** Two generic filters which contain a given condition, are equal before `γ`, agree at
the stages in `E` below `δ`, and have different first values at the stages in `C`. -/
theorem exists_twins (h : NormalBook M B J L Q) (hgood : ∀ α ∈ aleph2In M.carrier, B.Good α)
    (hE : Locale M B J L E δ) (hC : HechlerStages B L C) (hCE : ∀ β ∈ C, β ∉ E)
    (hγ : B.Index γ) (hK : IsGeneric (B.poset hγ) K)
    (hq : q ∈ fsDomain M.carrier (aleph2In M.carrier)) (hqK : restrict q γ ∈ K)
    (hqC : ∀ β ∈ C, γ ⊆ β → β ∉ dom q) (hd : Decided B J q) :
    ∃ G G', IsGeneric (B.poset B.index_top) G ∧ IsGeneric (B.poset B.index_top) G' ∧
      B.res G γ = K ∧ B.res G' γ = K ∧ q ∈ G ∧ q ∈ G' ∧
      (∀ t ∈ fsDomain M.carrier (aleph2In M.carrier),
        (∀ ε i, ZFSet.pair ε i ∈ t → ε ∈ E ∧ i ∈ δ) → (t ∈ G ↔ t ∈ G')) ∧
      ∀ β ∈ C, β ∈ aleph2In M.carrier → γ ⊆ β →
        (FirstZero (aleph1In M.carrier) L (B.coord G β) ↔
          ¬FirstZero (aleph1In M.carrier) L (B.coord G' β)) := by
  have hs := B.index_subset hγ
  have h0 (β : ZFSet.{u}) : β ∉ dom (∅ : ZFSet.{u}) := fun h ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp h
    exact ZFSet.notMem_empty _ hy
  obtain ⟨G, G', hG, hG', h1, h2, h3, h4, h5⟩ := Book.exists_twins
    (Q := Opposite (aleph1In M.carrier) L E δ C) hgood (fun α hα q hq ↦
      ⟨h.fair hE hC hCE hγ hα hq (empty_mem_fsDomain (B.index_mem hα)) (.inl fun β _ ↦ h0 β),
        h.fair hE hC hCE hγ hα (empty_mem_fsDomain (B.index_mem hα)) hq
          (.inl fun β h ↦ (h0 β h).elim)⟩) B.index_top hγ hγ (fun _ h ↦ h) hs hK hK
    ⟨rfl, fun ε hε h ↦ (ZFSet.mem_irrefl ε (h hε)).elim⟩ hq hq
    (h.fair hE hC hCE hγ B.index_top hq hq (.inr ⟨rfl, hqC, hd⟩)) hqK hqK
  exact ⟨G, G', hG, hG', h1, h2, h3, h4, fun t ht htE ↦ mem_iff_of_agree B.index_top hG hG'
    (agree_of_twins B.index_top hγ hs hG hG' h5) ht htE, fun β hβ hβ2 hγβ ↦
      (h5.rel β hβ2 hγβ).2 hβ⟩

/-- A condition in the generic filter decides whether the filter meets a set of conditions. -/
theorem exists_decides {P : ForcingPoset M.carrier} (hK : IsGeneric P K) {A : ZFSet.{u}}
    (hA : A ∈ M.carrier) : ∃ u ∈ K, ∀ K', IsGeneric P K' → u ∈ K' →
      ((∃ t ∈ A, t ∈ K) ↔ ∃ t ∈ A, t ∈ K') := by
  by_cases h : ∃ t ∈ A, t ∈ K
  · obtain ⟨t, ht, htK⟩ := h
    exact ⟨t, htK, fun K' _ h' ↦ iff_of_true ⟨t, ht, htK⟩ ⟨t, ht, h'⟩⟩
  have hP := P.P_mem
  have hle := P.le_mem
  let D := ZFSet.sep (fun p ↦ (∃ t ∈ A, ZFSet.pair p t ∈ P.le) ∨
    ∀ r ∈ P.P, ZFSet.pair r p ∈ P.le → ∀ t ∈ A, ZFSet.pair r t ∉ P.le) P.P
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef) hP
  obtain ⟨u, hu, huD⟩ := hK.meets_dense D hD fun p hp ↦ by
    by_cases h : ∃ r ∈ P.P, ZFSet.pair r p ∈ P.le ∧ ∃ t ∈ A, ZFSet.pair r t ∈ P.le
    · obtain ⟨r, hr, hrp, ht⟩ := h
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl ht⟩, hrp⟩
    · push Not at h
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr h⟩, P.le_refl p hp⟩
  refine ⟨u, hu, fun K' hK' huK' ↦ iff_of_false h ?_⟩
  rintro ⟨t, ht, htK'⟩
  rcases (ZFSet.mem_sep.mp huD).2 with ⟨t', ht', h'⟩ | h'
  · exact h ⟨t', ht', hK.upward hu (ZFSet.pair_mem_prod.mp (P.le_subset h')).2 h'⟩
  · obtain ⟨r, hr, hru, hrt⟩ := hK'.directed huK' htK'
    exact h' r (hK'.subset hr) hru t ht hrt

/-- **Deciding conditions.** Every condition in a generic filter is implied by a decided one. -/
theorem exists_decided (h : NormalBook M B J L Q) : ∀ α, ∀ hα : B.Index α, ∀ G,
    IsGeneric (B.poset hα) G → ∀ q ∈ G, ∃ r ∈ G, Decided B J r ∧
      ∀ G', IsGeneric (B.poset hα) G' → r ∈ G' → q ∈ G' := by
  intro α
  induction α using ZFSet.inductionOn with
  | h α ih =>
  intro hα G hG q hq
  have hqd := hG.subset hq
  have hqdf : {x | x ∈ dom q}.Finite :=
    CohenSymmetry.finite_out ((mem_fsDomain (B.index_mem hα)).mp hqd).2.2.2
  by_cases hne : {x | x ∈ dom q}.Nonempty
  swap
  · refine ⟨∅, hG.one_mem, fun β _ ζ h ↦ (ZFSet.notMem_empty _ h).elim, fun G' hG' _ ↦ ?_⟩
    exact (Book.mem_iff_coord hα hG' hqd).mpr fun β ζ h ↦ (hne ⟨β, mem_dom.mpr ⟨_, h⟩⟩).elim
  obtain ⟨β, hβq, hmax⟩ := Set.exists_max_image _ ZFSet.rank hqdf hne
  obtain ⟨hζ, hβζ⟩ := Book.dom_apply hα hqd hβq
  have hβα := (Book.pair_mem_condition hα hqd hβζ).1
  have hβ2 := B.index_subset hα hβα
  have hβi := B.index_lt hβ2
  have hs := B.subset_of_mem hα hβα
  have hK := Book.res_generic hα hβi hs hG
  have hJ := h.J_mem
  have hO := aleph1In_mem (M := M.carrier)
  obtain ⟨a, haO, haf, s, hs', i, hi, hJζ, -⟩ := h.coding.total _ hζ
  obtain ⟨η, hη, hJη, -⟩ := h.coding.surj a haO haf ∅ empty_mem_finSeqs_omega ∅
    (omega_subset_aleph1In ZFSet.omega_zero)
  have h0 : ZFSet.pair ∅ η ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) :=
    ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In ZFSet.omega_zero, hη⟩
  have hP2 := cntSubsetsIn_mem (fsDomain_mem (M := M.carrier) aleph2In_mem)
  obtain ⟨u, hu, huK⟩ := exists_decides hK (TransitiveModel.trans hP2
    (apply_mem_codomain ((mem_funsIn (prod_mem hO hO) hP2).mp (Book.name_mem (B := B) hβ2)).2 h0))
  have hqK := Book.restrict_mem_res hα hβi hs hG hq
  obtain ⟨v, hv, hvq, hvu⟩ := hK.directed hqK hu
  obtain ⟨r₀, hr₀, hd, hr⟩ := ih β hβα hβi _ hK v hv
  have hr₀d := hK.subset hr₀
  have hrd := B.insert_mem_domain hβ2 hr₀d hζ
  have hsi : insert β β ⊆ α := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [hβα, hs hx]
  have hrd' := Book.domain_mono hα (B.index_succ hβ2) hsi hrd
  have hres : restrict (insert (ZFSet.pair β (apply q β)) r₀) β = r₀ := by
    ext z
    rw [mem_restrict, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨rfl | hz, x, hx, y, he⟩
      · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
        exact (ZFSet.mem_irrefl _ hx).elim
      · exact hz
    · intro hz
      obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp
        (((mem_fsDomain (B.index_mem hβi)).mp hr₀d).2.1 hz)
      exact ⟨.inr hz, x, hx, y, rfl⟩
  refine ⟨_, (Book.mem_iff_coord hα hG hrd').mpr fun β' ζ' h' ↦ ?_, fun β' hβ' ζ' h' a' i' hJ' ↦ ?_,
    fun G' hG' hrG' ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp h' with h' | h'
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
      exact (Book.mem_iff_coord hα hG hqd).mp hq _ _ hβζ
    · have := (Book.mem_iff_coord hβi hK hr₀d).mp hr₀ _ _ h'
      rwa [Book.coord_res hα hβi hs hG (Book.pair_mem_condition hβi hr₀d h').1] at this
  · rcases ZFSet.mem_insert_iff.mp h' with h' | h'
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
      obtain ⟨rfl, rfl⟩ := h.coding.uniq _ _ _ _ _ hJ' hJζ
      refine ⟨η, hη, hJη, fun K₁ K₂ h1 h2 h3 h4 ↦ ?_⟩
      rw [hres] at h3 h4
      have key {K₁ : Set ZFSet.{u}} (h1 : IsGeneric (B.poset hβi) K₁) (h3 : r₀ ∈ K₁) :=
        huK K₁ h1 (h1.upward (hr K₁ h1 h3) (hK.subset hu) hvu)
      have h5 := (key h1 h3).symm.trans (key h2 h4)
      rw [Book.rel, Book.rel, mem_fsEvalRel, mem_fsEvalRel]
      simp only [mem_genericSet h1.subset, mem_genericSet h2.subset]
      exact and_congr_right fun _ ↦ and_congr_right fun _ ↦ h5
    · have hββ := (Book.pair_mem_condition hβi hr₀d h').1
      have hres' : restrict (insert (ZFSet.pair β (apply q β)) r₀) β' = restrict r₀ β' := by
        rw [← Book.restrict_restrict ((B.index_ordinal hβi).isTransitive _ hββ), hres]
      rw [hres']
      exact hd β' hβ' ζ' h' a' i' hJ'
  · have hK' := Book.res_generic hα hβi hs hG'
    have hrK' := Book.restrict_mem_res hα hβi hs hG' hrG'
    rw [hres] at hrK'
    have hqK' := hK'.upward (hr _ hK' hrK') (hK.subset hqK) hvq
    refine (Book.mem_iff_coord hα hG' hqd).mpr fun b ζ' hb ↦ ?_
    have hbd := Book.pair_mem_condition hα hqd hb
    by_cases hbβ : b = β
    · subst hbβ
      rw [← hbd.2.2.2]
      exact (Book.mem_iff_coord hα hG' hrd').mp hrG' _ _ (ZFSet.mem_insert _ _)
    have hbβ' : b ∈ β := by
      rcases (B.index_ordinal (B.index_of_mem hα hbd.1)).mem_trichotomous
        (B.index_ordinal hβi) with h1 | h1 | h1
      exacts [h1, (hbβ h1).elim,
        ((hmax b hbd.2.2.1).not_gt (ZFSet.rank_lt_of_mem h1)).elim]
    rw [← Book.coord_res hα hβi hs hG' hbβ']
    exact (Book.mem_iff_coord hβi hK' (hK.subset hqK)).mp hqK' _ _
      (Book.pair_mem_restrict.mpr ⟨hb, hbβ'⟩)

end NormalBook

end TopologyByExample.Forcing
