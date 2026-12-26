/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.TwoSteps
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.IndependentSplitting.Covering
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import all TopologyByExample.Forcing.CoveredNodes.Delta

/-!
# Thinning families of finite sets with a specialising function

Let a tree order on `ω₁` refine the order of the ordinals, and let an uncountable family of finite
sets be given. Suppose that some function from the union of the family to the natural numbers takes
different values at comparable elements. Then there is an uncountable subfamily such that elements
which belong to only one of two members are incomparable with the elements which belong only to the
other. The proof uses a `Δ`-system and a regressive function on a closed unbounded set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R ρ K Y f : ZFSet.{u}}

/-- Finite subsets of a limit ordinal are bounded. -/
theorem exists_bound_finite {δ : ZFSet.{u}} (hδ : ZFSet.IsOrdinal δ) (h0 : ∅ ∈ δ)
    (hl : ∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β) {T : Set ZFSet.{u}} (hT : T.Finite) (hTδ : ∀ y ∈ T, y ∈ δ) :
    ∃ ξ ∈ δ, ∀ y ∈ T, y ∈ ξ := by
  induction T, hT using Set.Finite.induction_on with
  | empty => exact ⟨∅, h0, by simp⟩
  | @insert y T _ _ ih =>
    obtain ⟨ξ, hξ, h⟩ := ih fun y hy ↦ hTδ y (.inr hy)
    obtain ⟨β, hβ, hyβ⟩ := hl y (hTδ y (.inl rfl))
    rcases (hδ.mem hξ).mem_trichotomous (hδ.mem hβ) with h' | h' | h'
    · exact ⟨β, hβ, fun z hz ↦ hz.elim (fun h ↦ h ▸ hyβ) fun hz ↦
        (hδ.mem hβ).isTransitive.mem_trans (h z hz) h'⟩
    · exact ⟨β, hβ, fun z hz ↦ hz.elim (fun h ↦ h ▸ hyβ) fun hz ↦ h' ▸ h z hz⟩
    · exact ⟨ξ, hξ, fun z hz ↦ hz.elim (fun h ↦ h ▸
        (hδ.mem hξ).isTransitive.mem_trans hyβ h') (h z)⟩

/-- **Thinning with a specialising function.** -/
theorem exists_thin_of_injective (hR : IsTreeOrder N R) (hRm : R ∈ N) (hρ : ρ ∈ N)
    (hρs : ρ ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) (hK : K ∈ N) (hKs : K ⊆ aleph1In N)
    (hKu : IsCofinalAleph1In N K) (hfin : ∀ k ∈ K, {x | ZFSet.pair k x ∈ ρ}.Finite)
    (hf : f ∈ N) (hff : ZFSet.IsFunc Y ZFSet.omega f)
    (hY : ∀ k ∈ K, ∀ x, ZFSet.pair k x ∈ ρ → x ∈ Y)
    (hinj : ∀ x ∈ Y, ∀ y ∈ Y, ZFSet.pair x y ∈ R → apply f x ≠ apply f y) :
    ∃ J ∈ N, J ⊆ K ∧ IsCofinalAleph1In N J ∧ ∀ k ∈ J, ∀ l ∈ J, ∀ x y, ZFSet.pair k x ∈ ρ →
      ZFSet.pair l y ∈ ρ → ZFSet.pair l x ∉ ρ → ZFSet.pair k y ∉ ρ → ZFSet.pair x y ∉ R := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hW := prod_mem hO hw
  have ho := isOrdinal_aleph1In (M := N)
  have h0 : ∅ ∈ aleph1In N := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hlim := (isLimitOrdinal_aleph1In (M := N)).2.2
  have hρO {k x} (h : ZFSet.pair k x ∈ ρ) := ZFSet.pair_mem_prod.mp (hρs h)
  have hfi := isFunction_of_isFunc hff
  have hfp {x} (hx : x ∈ Y) : ZFSet.pair x (apply f x) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hx)
  -- a `Δ`-system
  let g := ZFSet.pairSep (fun k a ↦ ∃ x ∈ aleph1In N, ∃ n ∈ ZFSet.omega, a = ZFSet.pair x n ∧
    ZFSet.pair k x ∈ ρ ∧ ZFSet.pair x n ∈ f) (aleph1In N) (ZFSet.prod (aleph1In N) ZFSet.omega)
  have hg : g ∈ N := pairSep_mem (by zfdef) hO hW
  have hgm {k x n} : Tr g k x n ↔ ZFSet.pair k x ∈ ρ ∧ ZFSet.pair x n ∈ f := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, _, b, _, he, x', _, n', _, hb, h⟩ ↦ ?_,
      fun ⟨h1, h2⟩ ↦ ?_⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hb
      exact h
    · obtain ⟨hk, hx⟩ := hρO h1
      have hn := (ZFSet.pair_mem_prod.mp (hff.1 h2)).2
      exact ⟨k, hk, _, ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩, rfl, x, hx, n, hn, rfl, h1, h2⟩
  obtain ⟨L, hL, hLK, hLu, r, hr, -, hr1, hr2⟩ := exists_deltaSystem hK hKs hKu hg
    (fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩) fun k hk ↦ by
        refine ((hfin k hk).image fun x ↦ ZFSet.pair x (apply f x)).subset fun a ha ↦ ?_
        obtain ⟨_, _, _, _, he, x, _, n, _, rfl, h1, h2⟩ := ZFSet.mem_pairSep.mp ha
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨x, h1, congrArg (ZFSet.pair x) (apply_eq_of_mem hfi h2)⟩
  have hroot {k l x} (hk : k ∈ L) (hl : l ∈ L) (hx : ZFSet.pair k x ∈ ρ) (hxr : x ∈ r) :
      ZFSet.pair l x ∈ ρ :=
    (hgm.mp (hr2 k hk l hl x hxr _ (hgm.mpr ⟨hx, hfp (hY k (hLK hk) x hx)⟩))).1
  have hcommon {k l x} (hk : k ∈ L) (hl : l ∈ L) (hx : ZFSet.pair k x ∈ ρ)
      (hx' : ZFSet.pair l x ∈ ρ) (hxr : x ∉ r) : k = l := by
    by_contra hne
    have h1 := hfp (hY k (hLK hk) x hx)
    exact hxr (hr1 k hk l hl hne x _ _ (hgm.mpr ⟨hx, h1⟩) (hgm.mpr ⟨hx', h1⟩))
  -- a common bound for the values
  obtain ⟨F, hF, hLF⟩ := hLu.exists_fibre hL (fun k hk ↦ hKs (hLK hk)) hw isCountableIn_omega
    (K := fun k F ↦ ∀ x ∈ aleph1In N, ZFSet.pair k x ∈ ρ → ∀ n ∈ ZFSet.omega,
      ZFSet.pair x n ∈ f → n ∈ F) (by zfdef) fun k hk ↦ by
        obtain ⟨F, hF, h⟩ := exists_bound_finite isOrdinal_omega ZFSet.omega_zero
          (fun n hn ↦ ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩)
          ((hfin k (hLK hk)).image (apply f)) (by
            rintro _ ⟨x, hx, rfl⟩
            exact apply_mem_codomain hff (hY k (hLK hk) x hx))
        exact ⟨F, hF, fun x _ hx n _ hn ↦ apply_eq_of_mem hfi hn ▸ h _ ⟨x, hx, rfl⟩⟩
  have hFN := trans hw hF
  set L₁ := ZFSet.sep (fun k ↦ ∀ x ∈ aleph1In N, ZFSet.pair k x ∈ ρ → ∀ n ∈ ZFSet.omega,
      ZFSet.pair x n ∈ f → n ∈ F) L with hL₁e
  have hL₁ : L₁ ∈ N := sep_mem_of_definable (by zfdef) hL
  have hL₁L : L₁ ⊆ L := ZFSet.sep_subset
  have hL₁O : L₁ ⊆ aleph1In N := fun k hk ↦ hKs (hLK (hL₁L hk))
  have hval {k x} (hk : k ∈ L₁) (hx : ZFSet.pair k x ∈ ρ) (n) (hn : n ∈ ZFSet.omega)
      (hxn : ZFSet.pair x n ∈ f) : n ∈ F :=
    (ZFSet.mem_sep.mp hk).2 x (hρO hx).2 hx n hn hxn
  -- members which outside the root lie above a given ordinal
  obtain ⟨h, hh, hhf, hhs⟩ := exists_selector_of_definable hO hL₁
    (P := fun δ k ↦ δ ∈ k ∧ ∀ x ∈ δ, x ∉ r → ZFSet.pair k x ∉ ρ) (by zfdef) fun δ hδ ↦ by
      have hδN := trans hO hδ
      let D := ZFSet.sep (fun k ↦ ∃ x ∈ δ, x ∉ r ∧ ZFSet.pair k x ∈ ρ) L₁
      have hD : D ∈ N := sep_mem_of_definable (by zfdef) hL₁
      have hDc : IsCountableIn N D := SouslinPair.countable_of_relation hD hδN
        (isCountableIn_of_mem_aleph1In hδ) (R := fun k x ↦ x ∉ r ∧ ZFSet.pair k x ∈ ρ) (by zfdef)
          (fun k hk ↦ (ZFSet.mem_sep.mp hk).2) fun k hk l hl x _ h1 h2 ↦
            hcommon (hL₁L (ZFSet.mem_sep.mp hk).1) (hL₁L (ZFSet.mem_sep.mp hl).1) h1.2 h2.2 h1.1
      obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hD
        (fun k hk ↦ hL₁O (ZFSet.mem_sep.mp hk).1) hDc
      have key : ∃ k ∈ L₁, δ ∈ k ∧ β ∈ k := by
        rcases (ho.mem hδ).mem_trichotomous (ho.mem hβ) with h | h | h
        · obtain ⟨k, hk, h'⟩ := hLF β hβ
          exact ⟨k, hk, (ho.mem (hL₁O hk)).isTransitive.mem_trans h h', h'⟩
        · obtain ⟨k, hk, h'⟩ := hLF β hβ
          exact ⟨k, hk, h ▸ h', h'⟩
        · obtain ⟨k, hk, h'⟩ := hLF δ hδ
          exact ⟨k, hk, h', (ho.mem (hL₁O hk)).isTransitive.mem_trans h h'⟩
      obtain ⟨k, hk, h1, h2⟩ := key
      exact ⟨k, hk, h1, fun x hx hxr hkx ↦
        ZFSet.mem_asymm h2 (hb k (ZFSet.mem_sep.mpr ⟨hk, x, hx, hxr, hkx⟩))⟩
  have hhi := isFunction_of_isFunc hhf
  have hhm {δ} (hδ : δ ∈ aleph1In N) := apply_mem_codomain hhf hδ
  have hhp {δ} (hδ : δ ∈ aleph1In N) : ZFSet.pair δ (apply h δ) ∈ h :=
    pair_apply_mem hhi ((dom_eq_of_isFunc hhf).symm ▸ hδ)
  -- a closed unbounded set of ordinals which bound the earlier members
  obtain ⟨C, hC, hCc, hCl⟩ := exists_club_closed (M := N)
    (R := fun δ β ↦ ∃ k ∈ L₁, ZFSet.pair δ k ∈ h ∧ ∀ x ∈ aleph1In N, ZFSet.pair k x ∈ ρ → x ∈ β)
      (by zfdef) fun δ hδ ↦ by
        obtain ⟨β, hβ, hb⟩ := exists_bound_finite ho h0 (fun γ hγ ↦ ⟨_, hlim γ hγ,
          ZFSet.mem_insert _ _⟩) (hfin _ (hLK (hL₁L (hhm hδ)))) fun x hx ↦ (hρO hx).2
        exact ⟨β, hβ, _, hhm hδ, hhp hδ, fun x _ hx ↦ hb x hx⟩
  have hclosed {δ ε x} (hε : ε ∈ C) (hδε : δ ∈ ε) (hx : ZFSet.pair (apply h δ) x ∈ ρ) : x ∈ ε := by
    obtain ⟨-, h1⟩ := hCl ε hε
    obtain ⟨β, hβ, -, β', hβ', k, -, hk, h2⟩ := h1 δ hδε
    have hεt := (ho.mem (hCc.1 hε)).isTransitive
    refine hεt.mem_trans (h2 x (hρO hx).2 ?_) (hεt.mem_trans hβ' hβ)
    exact apply_eq_of_mem hhi hk ▸ hx
  -- the predecessors with small values are bounded below each ordinal in this set
  let Low (ξ δ : ZFSet.{u}) : Prop := ∀ k ∈ L₁, ZFSet.pair δ k ∈ h → ∀ x ∈ aleph1In N,
    ZFSet.pair k x ∈ ρ → ∀ y ∈ δ, ZFSet.pair y x ∈ R →
      (∃ n ∈ F, ZFSet.pair y n ∈ f) → y ∈ ξ
  have hLd : Definable2 N Low := by zfdef
  have hS := (isStationaryIn_aleph1 (M := N)).inter_club hC hCc
  obtain ⟨c, hc, hS₁⟩ := hS.press (inter_mem hO hC) hLd fun δ hδ ↦ by
    obtain ⟨hδ, hδC⟩ := ZFSet.mem_inter.mp hδ
    obtain ⟨h1, h2⟩ := hCl δ hδC
    have hkK := hLK (hL₁L (hhm hδ))
    have hYm {y n} (hy : ZFSet.pair y n ∈ f) := (ZFSet.pair_mem_prod.mp (hff.1 hy)).1
    let T : Set ZFSet.{u} := ⋃ x ∈ {x | ZFSet.pair (apply h δ) x ∈ ρ},
      {y | y ∈ δ ∧ ZFSet.pair y x ∈ R ∧ ∃ n ∈ F, ZFSet.pair y n ∈ f}
    have hFf : {n | n ∈ F}.Finite := CohenSymmetry.finite_out (by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hF
      exact ⟨m, hasBijectionIn_refl hFN⟩)
    have hT : T.Finite := by
      refine (hfin _ hkK).biUnion fun x _ ↦ Set.Finite.of_finite_image (f := apply f)
        (hFf.subset ?_) ?_
      · rintro _ ⟨y, ⟨-, -, n, hn, hyn⟩, rfl⟩
        exact (apply_eq_of_mem hfi hyn).symm ▸ hn
      · rintro y ⟨-, hy, n, -, hyn⟩ z ⟨-, hz, m, -, hzm⟩ he
        rcases (ho.mem (ho.isTransitive.mem_trans (hR.lt _ _ hy).1
          (hR.lt _ _ hy).2)).mem_trichotomous (ho.mem (ho.isTransitive.mem_trans
            (hR.lt _ _ hz).1 (hR.lt _ _ hz).2)) with h' | h' | h'
        · exact (hinj y (hYm hyn) z (hYm hzm) (hR.pred _ _ _ hy hz h') he).elim
        · exact h'
        · exact (hinj z (hYm hzm) y (hYm hyn) (hR.pred _ _ _ hz hy h') he.symm).elim
    obtain ⟨ξ, hξ, hb⟩ := exists_bound_finite (ho.mem hδ) h1
      (fun γ hγ ↦ let ⟨β, hβ, h, _⟩ := h2 γ hγ; ⟨β, hβ, h⟩) hT fun y hy ↦ by
        obtain ⟨x, -, hy⟩ := Set.mem_iUnion₂.mp hy
        exact hy.1
    exact ⟨ξ, hξ, fun k _ hk x _ hx y hy hyx hn ↦ hb y (Set.mem_iUnion₂.mpr
      ⟨x, apply_eq_of_mem hhi hk ▸ hx, hy, hyx, hn⟩)⟩
  have hcN := trans hO hc
  have hS₂ := hS₁.inter_club (isClubIn_above hc).1 (isClubIn_above hc).2
  set S := ZFSet.sep (Low c) (aleph1In N ∩ C) ∩ ZFSet.sep (fun δ ↦ c ∈ δ) (aleph1In N) with hSe
  have hSm : S ∈ N := inter_mem (sep_mem_of_definable (by zfdef [hLd]) (inter_mem hO hC))
    (isClubIn_above hc).1
  have hSd {δ} (hδ : δ ∈ S) : δ ∈ aleph1In N ∧ δ ∈ C ∧ Low c δ ∧ c ∈ δ := by
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hδ
    obtain ⟨h1, h3⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨h1, h4⟩ := ZFSet.mem_inter.mp h1
    exact ⟨h1, h4, h3, (ZFSet.mem_sep.mp h2).2⟩
  refine ⟨ZFSet.sep (fun k ↦ ∃ δ ∈ S, ZFSet.pair δ k ∈ h) K, sep_mem_of_definable (by zfdef) hK,
    ZFSet.sep_subset, fun γ hγ ↦ ?_, fun k hk l hl x y hx hy hlx hky hxy ↦ ?_⟩
  · obtain ⟨δ, hδ, h1⟩ := hS₂.2 _ (isClubIn_above hγ).1 (isClubIn_above hγ).2
    have hδO := (hSd hδ).1
    refine ⟨apply h δ, ZFSet.mem_sep.mpr ⟨hLK (hL₁L (hhm hδO)), δ, hδ, hhp hδO⟩, ?_⟩
    exact (ho.mem (hL₁O (hhm hδO))).isTransitive.mem_trans (ZFSet.mem_sep.mp h1).2 (hhs δ hδO).1
  · obtain ⟨-, δ, hδ, hk⟩ := ZFSet.mem_sep.mp hk
    obtain ⟨-, ε, hε, hl⟩ := ZFSet.mem_sep.mp hl
    obtain rfl := apply_eq_of_mem hhi hk
    obtain rfl := apply_eq_of_mem hhi hl
    obtain ⟨hδO, hδC, -, hcδ⟩ := hSd hδ
    obtain ⟨hεO, hεC, hlow, -⟩ := hSd hε
    have hkL := hL₁L (hhm hδO)
    have hlL := hL₁L (hhm hεO)
    have hxr : x ∉ r := fun h ↦ hlx (hroot hkL hlL hx h)
    have hxδ : x ∉ δ := fun h' ↦ (hhs δ hδO).2 x h' hxr hx
    have hδt := (ho.mem hδO).isTransitive
    rcases (ho.mem hδO).mem_trichotomous (ho.mem hεO) with h' | h' | h'
    · have hxY := hY _ (hLK hkL) x hx
      have hn := hval (hhm hδO) hx _ (apply_mem_codomain hff hxY) (hfp hxY)
      exact hxδ (hδt.mem_trans (hlow _ (hhm hεO) hl y (hρO hy).2 hy x (hclosed hεC h' hx) hxy
        ⟨_, hn, hfp hxY⟩) hcδ)
    · subst h'
      exact hlx hx
    · exact hxδ (hδt.mem_trans (hR.lt x y hxy).1 (hclosed hδC h' hy))

assert_standard_axioms exists_thin_of_injective

end TopologyByExample.Forcing.PnRows
