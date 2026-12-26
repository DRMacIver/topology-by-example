/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Quotient
public import TopologyByExample.Forcing.SubOstaszewski.Iteration
public import TopologyByExample.Forcing.HitSystems.StemPosets
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Systems which are hit by single points in finite support iterations

Finite support iterations of `σ`-centred posets with stems keep the dense systems of neighbourhoods
on `ω₁` which are hit by single points. Successor stages are generic extensions by posets with
stems. At a limit with a countable cofinal set, consider for each earlier stage of this set the
points which some condition compatible with the generic filter of the stage puts into a given set. A
point after the countably many bounds given by the earlier stages belongs to the closure of the set,
since a condition which forces the opposite belongs to one of the stages. At the other limits
countable sets come from earlier stages, and the uncountable sets have late points in their closure
since the system is dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit IndependentSplitting Book

/-- A set of a smaller model with the same `ω₁` has late points in its closure. -/
private theorem HitsPoints.of_mem {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    {T Y : ZFSet.{u}} (hf : HitsPoints N T) (h1 : aleph1In N' = aleph1In N) (hY : Y ∈ N)
    (hYs : Y ⊆ aleph1In N') (hYl : ∀ c ∈ codes N', ∃ y ∈ Y, ¬ Cov N' T c y) :
    ∃ β ∈ aleph1In N', ∀ a ∈ aleph1In N', β ∈ a → ∀ n ∈ ZFSet.omega.{u}, ∃ y ∈ Y,
      Nb T a n y := by
  have hcov {c x : ZFSet.{u}} : Cov N' T c x ↔ Cov N T c x := by
    unfold Cov
    rw [h1]
  simp only [codes_congr h1, hcov] at hYl
  rw [h1] at hYs ⊢
  exact hf Y hY hYs hYl

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {T α : ZFSet.{u}}

/-- Every iterand which is used is `σ`-centred and is a copy of a poset with stems. -/
@[expose] def _root_.TopologyByExample.Forcing.Book.IsStemmed (B : Book M) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ hg : B.Good β, ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      IsSigmaCentredIn (M.extend _ hK).carrier
        (fsStagePoset M B.mem B.func (B.index_lt hβ) (Book.name_mem hβ) hg.1 hK) ∧
      ∃ L F e, IsStemCopy (M.extend _ hK).carrier L F (B.rel hβ K) (aleph1In M.carrier) e

/-- A limit with a countable cofinal set. -/
private theorem hitsPoints_limit (hG : IsGeneric (B.poset B.index_top) G) (hα : B.Index α)
    (h0 : α ≠ ∅) (hlim : ∀ β ∈ α, insert β β ∈ α) {K : ZFSet.{u}} (hK : K ∈ M.carrier)
    (hKc : IsCountableIn M.carrier K) (hKα : K ⊆ α) (hcof : ∀ γ ∈ α, ¬ K ⊆ γ) (hT : T ∈ M.carrier)
    (ih : ∀ β, ∀ hβ : β ∈ α, HitsPoints (St hG (B.index_of_mem hα hβ)) T) :
    HitsPoints (St hG hα) T := by
  intro Y hY hYs hYl
  have hαo := B.index_ordinal hα
  have hg := res_gen hG hα
  have h1 := aleph1_st hG hα
  have hMG := ground_subset hG hα
  have hW := aleph1In_mem (M := M.carrier)
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hDα := fsDomain_mem (M := M.carrier) (B.index_mem hα)
  have hle : fsIterLe M.carrier B.f α ∈ M.carrier := (B.poset hα).le_mem
  obtain ⟨E, hE, hmono, hYE⟩ := exists_decisions M _ hg hY hW
  have hcov {c x : ZFSet.{u}} : Cov (St hG hα) T c x ↔ Cov M.carrier T c x := by
    unfold Cov
    rw [h1]
  simp only [codes_congr h1, hcov] at hYl
  rw [h1] at hYs ⊢
  -- the points which `γ` allows in the set
  let R (γ β : ZFSet.{u}) : Prop := ∀ a ∈ aleph1In M.carrier, β ∈ a → ∀ n ∈ ZFSet.omega.{u},
    ∃ y ∈ aleph1In M.carrier, Nb T a n y ∧ ∃ q ∈ fsDomain M.carrier α, ZFSet.pair q y ∈ E ∧
      ∃ r ∈ gs (G := G) hα, r ⊆ q ∧ ∀ β ∈ γ, ∀ ξ ∈ aleph1In M.carrier,
        ZFSet.pair β ξ ∈ q → ZFSet.pair β ξ ∈ r
  have hR : Definable2 (St hG hα) R := by
    have hnb : Definable3 (St hG hα) (Nb T) := definable_nb (hMG hT)
    have h2 := hMG hW
    have h3 := hMG hw
    have h4 := hMG hDα
    have h5 := hMG hE
    have h6 := gs_mem hG hα
    unfold R
    zfdef [hnb]
  obtain ⟨δ, hδ, hδR⟩ := exists_countable_bound (hMG hK)
    (let ⟨f, hf, h⟩ := hKc; ⟨f, hMG hf, h⟩) hR fun γ hγ ↦ by
      have hγα := hKα hγ
      have hγi := B.index_of_mem hα hγα
      have hs := B.subset_of_mem hα hγα
      have h1γ := aleph1_st hG hγi
      have hX := isGenExt_quot hG hγi hα hs
      have hMγ := ground_subset hG hγi
      have hQ := quot_mem hG hγi hα
      have h2 := hMγ hE
      have h3 := hMγ hW
      let Z := ZFSet.sep (fun y ↦ ∃ q ∈ quot G hγi α, ZFSet.pair q y ∈ E) (aleph1In M.carrier)
      have hZ : Z ∈ St hG hγi := sep_mem_of_definable (by zfdef) h3
      obtain ⟨β, hβ, h⟩ := ih γ hγα Z hZ (h1γ.symm ▸ ZFSet.sep_subset) fun c hc ↦ by
        rw [codes_congr h1γ] at hc
        obtain ⟨y, hy, hcy⟩ := hYl c hc
        obtain ⟨q, hq, hqy⟩ := (hYE y (hYs hy)).mp hy
        refine ⟨y, ZFSet.mem_sep.mpr ⟨hYs hy, q, hX.subset q hq, hqy⟩, ?_⟩
        unfold Cov at hcy ⊢
        rwa [h1γ]
      rw [h1γ] at hβ h
      refine ⟨β, h1.symm ▸ hβ, fun a ha hβa n hn ↦ ?_⟩
      obtain ⟨y, hy, hay⟩ := h a ha hβa n hn
      obtain ⟨hy, q, hq, hqy⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨hq, r, hr, hrq, hr'⟩ := ZFSet.mem_sep.mp hq
      obtain ⟨hrG, hrd⟩ := (mem_gs hG hγi).mp hr
      exact ⟨y, hy, hay, q, hq, hqy, r, (mem_gs hG hα).mpr ⟨hrG, domain_mono hα hγi hs hrd⟩,
        hrq, hr'⟩
  rw [h1] at hδ
  refine ⟨δ, hδ, fun a ha hδa n hn ↦ ?_⟩
  by_contra! hno
  have hnb : Definable3 M.carrier (Nb T) := definable_nb hT
  have haM := trans hW ha
  have hnM := trans hw hn
  obtain ⟨p, hp, hpn⟩ : ∃ p ∈ B.res G α, ∀ q ∈ fsDomain M.carrier α, (B.poset hα).Le q p →
      ∀ y ∈ aleph1In M.carrier, Nb T a n y → ZFSet.pair q y ∉ E := by
    obtain ⟨p, hp, ⟨y, hy, hay, hpy⟩ | h, -⟩ := hg.meets_definable_denseBelow hg.one_mem
      (Q := fun p ↦ (∃ y ∈ aleph1In M.carrier, Nb T a n y ∧ ZFSet.pair p y ∈ E) ∨
        ∀ q ∈ fsDomain M.carrier α, ZFSet.pair q p ∈ fsIterLe M.carrier B.f α →
          ∀ y ∈ aleph1In M.carrier, Nb T a n y → ZFSet.pair q y ∉ E)
      (by zfdef [hnb]) fun p hp _ ↦ by
        by_cases h : ∃ q ∈ fsDomain M.carrier α, ZFSet.pair q p ∈ fsIterLe M.carrier B.f α ∧
            ∃ y ∈ aleph1In M.carrier, Nb T a n y ∧ ZFSet.pair q y ∈ E
        · obtain ⟨q, hq, hqp, h⟩ := h
          exact ⟨q, hq, hqp, .inl h⟩
        · push Not at h
          exact ⟨p, hp, (B.poset hα).le_refl p hp, .inr h⟩
    · exact (hno y ((hYE y hy).mpr ⟨p, hp, hpy⟩) hay).elim
    · exact ⟨p, hp, h⟩
  -- this condition belongs to one of the stages
  obtain ⟨-, hps, -, hpf⟩ := (mem_fsDomain (B.index_mem hα)).mp hp.2
  obtain ⟨γ₀, hγ₀, hpγ⟩ := exists_bound_finite_subset_limit hαo h0 hlim (fun x hx ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact (ZFSet.pair_mem_prod.mp (hps hy)).1) hpf
  obtain ⟨γ, hγ, hγγ⟩ : ∃ γ ∈ K, γ ∉ γ₀ := by
    by_contra! h
    exact hcof γ₀ hγ₀ h
  have hγs : γ₀ ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hγ₀) (hαo.mem (hKα hγ)) with h | rfl | h
    exacts [(hαo.mem (hKα hγ)).isTransitive _ h, fun _ h ↦ h, (hγγ h).elim]
  have hγi := B.index_of_mem hα (hKα hγ)
  have hs := B.subset_of_mem hα (hKα hγ)
  have hpd : p ∈ fsDomain M.carrier γ :=
    (mem_fsDomain_iff_dom_subset (B.index_mem hγi) (B.index_mem hα) hs).mpr
      ⟨hp.2, fun x hx ↦ hγs (hpγ hx)⟩
  obtain ⟨β, hβ, h⟩ := hδR γ hγ
  obtain ⟨y, hy, hay, q, hq, hqy, r, hr, hrq, hr'⟩ :=
    h a ha ((isOrdinal_aleph1In.mem ha).isTransitive.mem_trans hβ hδa) n hn
  have hrd := restrict_mem_domain hα hγi hs hq
  have hqG : restrict q γ ∈ B.res G γ := by
    refine ⟨(hg.upward ((mem_gs hG hα).mp hr) (domain_mono hα hγi hs hrd) (le_of_subset hα
      ((mem_gs hG hα).mp hr).2 (domain_mono hα hγi hs hrd) fun z hz ↦ ?_)).1, hrd⟩
    obtain ⟨hz, β, hβ, ξ, rfl⟩ := mem_restrict.mp hz
    exact hr' β hβ ξ (ZFSet.pair_mem_prod.mp
      (((mem_fsDomain (B.index_mem hα)).mp hq).2.1 hz)).2 hz
  obtain ⟨t, ht, htp, htq⟩ := (res_gen hG hγi).directed (⟨hp.1, hpd⟩ : p ∈ B.res G γ) hqG
  obtain ⟨hwd, -, hwt, hwq⟩ := fsIter_compat_of_le_restrict (book := B.f) hα hγi hs hq ht.2 htq
  have htp' : (B.poset hα).Le t p := (le_iff hα).mpr ⟨domain_mono hα hγi hs ht.2, hp.2,
    ((le_iff hγi).mp htp).2.2⟩
  exact hpn _ hwd ((B.poset hα).le_trans hwt htp') y hy hay (hmono _ _ _ hwq hqy)

/-- **Finite support iterations of `σ`-centred posets with stems** keep the dense systems which are
hit by single points, at all stages. -/
theorem hitsPoints_iteration (hB : B.IsStemmed) (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hf : HitsPoints M.carrier T)
    (hG : IsGeneric (B.poset B.index_top) G) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, IsDenseSystemIn (St hG hα) T ∧ HitsPoints (St hG hα) T := by
  have hd (α : ZFSet.{u}) (hα : B.Index α) : IsDenseSystemIn (St hG hα) T :=
    h.fsIter M B.mem B.func hT (fun β hβ hg K hK ↦ (hB β hβ hg K hK).1) hα (res_gen hG hα)
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα
  refine ⟨hd α hα, ?_⟩
  have h1 := aleph1_st hG hα
  have hW := aleph1In_mem (M := M.carrier)
  have hcast {β γ : ZFSet.{u}} {X : ZFSet.{u}} (hγ : B.Index γ) (hβ : B.Index β) (hs : β ⊆ γ)
      (hK : IsGeneric (B.poset hβ) (B.res (B.res G γ) β)) (hX : X ∈ (M.extend _ hK).carrier) :
      X ∈ St hG hβ := by
    have := res_res (G := G) hγ hβ hs
    generalize B.res (B.res G γ) β = K at hK hX this
    subst this
    exact hX
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · intro Y hY hYs
    exact hf.of_mem h1 (no_new_zero (res_gen hG hα) hW hY (h1 ▸ hYs)) hYs
  · have hβi := B.index_lt hβ
    have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
    obtain ⟨hdβ, hfβ⟩ := ih β (ZFSet.mem_insert _ _) hβi
    by_cases hg : B.Good β
    · obtain ⟨-, L, F, e, hC⟩ := hB β hβ hg _ (res_gen hG hβi)
      exact hfβ.of_isStemCopy (isGenExt_succ hG hβ hg) hC (ground_subset hG hβi hT) hdβ
    · intro Y hY hYs
      have hK := res_generic hα hβi hs (res_gen hG hα)
      exact hfβ.of_mem (h1.trans (aleph1_st hG hβi).symm) (hcast hα hβi hs hK
        (no_new_bad hβ hg (res_gen hG hα) hK hW hY (h1 ▸ hYs))) hYs
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYs hYl
      by_cases hYc : IsCountableIn (St hG hα) Y
      · obtain ⟨γ, hγ, hYγ⟩ := exists_bound_of_isCountableIn_aleph1 hY hYs hYc
        rw [h1] at hγ
        obtain ⟨β, hβ, hK, hYK⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno
          (res_gen hG hα) (trans hW hγ) (isCountableIn_of_mem_aleph1In hγ) hY hYγ
        have hβi := B.index_of_mem hα hβ
        exact (ih β hβ hβi).2.of_mem (h1.trans (aleph1_st hG hβi).symm)
          (hcast hα hβi (B.subset_of_mem hα hβ) hK hYK) hYs hYl
      · exact (hd α hα).2.2.2 Y hY hYs hYc
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact hitsPoints_limit hG hα h0 hlim hK hKc hKα hcof hT fun β hβ ↦ (ih β hβ _).2

/-- The final model has a system which is hit by single points if the ground model has one. -/
theorem _root_.TopologyByExample.Forcing.Book.IsStemmed.existsHitSystemIn (hB : B.IsStemmed)
    (h : ExistsHitSystemIn 1 M.carrier) (hG : IsGeneric (B.poset B.index_top) G) :
    ExistsHitSystemIn 1 (M.extend _ hG).carrier := by
  obtain ⟨T, hT, hd, hf⟩ := h
  have hM := subset_genericExtension _ hG.one_mem hT
  have h := hitsPoints_iteration hB hT hd (isHitIn_one_iff_hitsPoints.mp hf) hG _ B.index_top
  have he := res_self B.index_top hG
  have hg := res_gen hG B.index_top
  have h' : IsDenseSystemIn (M.extend _ hg).carrier T ∧ HitsPoints (M.extend _ hg).carrier T := h
  clear h
  generalize B.res G (aleph2In M.carrier) = G' at hg h' he
  subst he
  exact ⟨T, hM, h'.1, isHitIn_one_iff_hitsPoints.mpr h'.2⟩

end TopologyByExample.Forcing.SubOstaszewski
