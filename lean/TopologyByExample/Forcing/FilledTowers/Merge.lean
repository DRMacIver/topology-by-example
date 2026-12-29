/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Merge
public import TopologyByExample.Forcing.FilledTowers.Chain

/-!
# Merging normal conditions

There is a normal condition with any given finite support, stems of a common height and list of
promises. A normal condition `p` of height `k` can be merged with a normal condition `r` of larger
height, also when their supports are different: outside the support of `r` all stems of `p` are
continued by one common stem `G`. This works if the stems of `r` and the stem `G` keep the promises
of `p`. The free coordinates are copied from `r`, or from `p` outside the support of `r`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Tower

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {K : Set ZFSet.{u}}
  {α β γ ζ ν p q r t L L' : ZFSet.{u}} {n m k : ℕ}

/-- There is a normal condition with given stems and promises and given free coordinates. -/
theorem exists_normal (ok : D.Ok N.carrier) (hα : B.Index α) {S : Set ZFSet.{u}} (hS : S.Finite)
    (hSα : S ⊆ {x | x ∈ α}) (hSp : ∀ δ ∈ S, δ ∉ D.T → δ ≠ ∅ → ∃ θ ∈ S, D.Prev δ θ)
    (g : ZFSet.{u} → ℕ → ℕ → Prop) (hg : ∀ γ ∈ S, γ ∈ D.T → IsStem n (g γ))
    (c : ZFSet.{u} → ZFSet.{u}) (hc : ∀ γ ∈ S, γ ∉ D.T → c γ ∈ aleph1In N.carrier)
    (hL : L ∈ D.X) (hLS : ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ S) :
    ∃ t ∈ fsDomain N.carrier α, (∀ γ, γ ∈ dom t ↔ γ ∈ S) ∧ NormalAt D n L t ∧
      (∀ γ ∈ S, γ ∈ D.T → D.st γ (apply t γ) = g γ) ∧ ∀ γ ∈ S, γ ∉ D.T → apply t γ = c γ := by
  have hex : ∀ γ ∈ S, ∃ a ∈ aleph1In N.carrier,
      (γ ∈ D.T → D.st γ a = g γ ∧ D.pr γ a = low L γ) ∧ (γ ∉ D.T → a = c γ) := by
    intro γ hγ
    by_cases hT : γ ∈ D.T
    · have hγ2 := B.index_subset hα (hSα hγ)
      obtain ⟨a, ha, h⟩ := ok.surj γ hγ2 n _ (hg γ hγ hT) _ (ok.low L hL γ (B.index_lt hγ2))
        (low_low fun _ h ↦ h)
      exact ⟨a, ha, fun _ ↦ h, fun h ↦ (h hT).elim⟩
    · exact ⟨c γ, hc γ hγ hT, fun h ↦ (hT h).elim, fun _ ↦ rfl⟩
  choose! a ha h1 h2 using hex
  obtain ⟨t, ht, hd, hta⟩ := exists_cond hα hS hSα a ha
  have hst' (γ : ZFSet.{u}) (hγ : γ ∈ S) (hT : γ ∈ D.T) : D.st γ (apply t γ) = g γ := by
    rw [hta γ hγ, (h1 γ hγ hT).1]
  refine ⟨t, ht, hd, ⟨hL, fun ζ ν hx ↦ (hd ζ).mpr (hLS ζ ν hx), fun γ hγ hT ↦ ?_,
    fun γ hγ hT ↦ ?_, fun δ hδ hT hn ↦ ?_⟩, hst', fun γ hγ hT ↦ by rw [hta γ hγ, h2 γ hγ hT]⟩
  · rw [hst' γ ((hd γ).mp hγ) hT]
    exact hg γ ((hd γ).mp hγ) hT
  · rw [hta γ ((hd γ).mp hγ), (h1 γ ((hd γ).mp hγ) hT).2]
  · obtain ⟨θ, hθ, h⟩ := hSp δ ((hd δ).mp hδ) hT hn
    exact ⟨θ, (hd θ).mpr hθ, h⟩

/-- The condition `t` is stronger than `p` at each coordinate of the support of `p`. For stages in
`D.T` this is required whether or not the iteration uses the forcing of this stage. -/
structure Below (D : Code.{u}) (B : Book N) (t p : ZFSet.{u}) : Prop where
  dom : dom p ⊆ Forcing.dom t
  rel : ∀ γ ∈ Forcing.dom p, ∀ hγ : γ ∈ aleph2In N.carrier, ∀ K,
    IsGeneric (B.poset (B.index_lt hγ)) K → restrict t γ ∈ K →
      Rel' D B hγ K (apply t γ) (apply p γ)

theorem Below.le (h : Below D B t p) (ht : IsTower D B) (hα : B.Index α)
    (htd : t ∈ fsDomain N.carrier α) (hp : p ∈ fsDomain N.carrier α) : (B.poset hα).Le t p :=
  le_of_rel hα ht htd hp h.dom h.rel

section Order

variable (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
  (hg : ∀ γ ∈ α, ∀ β ∈ γ, β ∈ D.T → B.Good β)

include ok ht hα hg

/-- Between normal conditions the order at a coordinate is given by the stems and promises. -/
private theorem rel_of_ext (htd : t ∈ fsDomain N.carrier α) (hnt : NormalAt D n L' t)
    (hnp : NormalAt D k L p) (hγt : γ ∈ dom t) (hγp : γ ∈ dom p) (hT : γ ∈ D.T)
    (hγ : γ ∈ aleph2In N.carrier) (hK : IsGeneric (B.poset (B.index_lt hγ)) K)
    (htK : restrict t γ ∈ K) (hL : L ⊆ L')
    (hs : ∀ i j, D.st γ (apply p γ) i j → D.st γ (apply t γ) i j)
    (hf : ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ γ →
      Follows k (D.st γ (apply t γ)) (tow D K ζ) (ev K ν)) :
    Rel D K γ (apply t γ) (apply p γ) := by
  have hi := B.index_lt hγ
  have hγα := (cond_spec hα htd).2.2.1 hγt
  have hc := NormalAt.coh ok ht hi (hg γ hγα) hK
    (normal_restrict hα ok hnt htd hi) htK (B.index_ordinal hi)
  rw [low_low fun _ h ↦ h] at hc
  refine fun _ ↦ ⟨⟨k, hnp.stem γ hγp hT, hs, ?_, fun ζ ν hx ↦ ?_⟩,
    .inl ⟨n, hnt.stem γ hγt hT, by rwa [hnt.prom γ hγt hT]⟩⟩
  · rw [hnp.prom γ hγp hT, hnt.prom γ hγt hT]
    exact low_mono hL
  · rw [hnp.prom γ hγp hT] at hx
    exact hf ζ ν (pair_mem_low.mp hx).1 (pair_mem_low.mp hx).2

/-- More promises and a larger support give a stronger normal condition. -/
theorem below_of_same (htd : t ∈ fsDomain N.carrier α)
    (hnt : NormalAt D n L' t) (hnr : NormalAt D n L r) (hd : dom r ⊆ dom t) (hL : L ⊆ L')
    (hs : ∀ γ ∈ dom r, γ ∈ D.T → D.st γ (apply t γ) = D.st γ (apply r γ))
    (hf : ∀ γ ∈ dom r, γ ∉ D.T → apply t γ = apply r γ) : Below D B t r := by
  refine ⟨hd, fun γ hγr hγ K hK htK ↦ ?_⟩
  by_cases hT : γ ∈ D.T
  swap
  · rw [hf γ hγr hT, ← hf γ hγr hT]
    exact Rel'.refl hK ((cond_spec hα htd).2.2.2 γ (hd hγr)).1
  refine ⟨fun _ ↦ ?_, fun h ↦ (h hT).elim⟩
  refine rel_of_ext ok ht hα hg htd hnt hnr (hd hγr) hγr hT hγ hK htK hL
    (fun i j h ↦ hs γ hγr hT ▸ h) fun ζ ν hx hζ ↦ ?_
  rw [hs γ hγr hT]
  exact (hnr.stem γ hγr hT).follows ((normal_restrict hα ok hnt htd (B.index_lt hγ)).cut_tow htK
    (mem_dom_restrict.mpr ⟨hd (hnr.level ζ ν hx), hζ⟩) (ok.level L hnr.mem ζ ν hx))

/-- The order of normal conditions given by `below_of_same` passes to restrictions. -/
theorem le_of_same_restrict (hγ : B.Index γ) (hγα : γ ⊆ α) (htd : t ∈ fsDomain N.carrier α)
    (hrd : r ∈ fsDomain N.carrier α) (hnt : NormalAt D n L' t) (hnr : NormalAt D n L r)
    (hd : dom r ⊆ dom t) (hL : L ⊆ L')
    (hs : ∀ γ ∈ dom r, γ ∈ D.T → D.st γ (apply t γ) = D.st γ (apply r γ))
    (hf : ∀ γ ∈ dom r, γ ∉ D.T → apply t γ = apply r γ) :
    (B.poset hγ).Le (restrict t γ) (restrict r γ) := by
  refine (below_of_same ok ht hγ (fun β hβ ↦ hg β (hγα hβ))
    (Book.restrict_mem_domain hα hγ hγα htd)
    (normal_restrict hα ok hnt htd hγ) (normal_restrict hα ok hnr hrd hγ) (fun ζ hζ ↦ ?_)
    (low_mono hL) (fun ζ hζ hT ↦ ?_) fun ζ hζ hT ↦ ?_).le ht hγ
      (Book.restrict_mem_domain hα hγ hγα htd)
      (Book.restrict_mem_domain hα hγ hγα hrd)
  · have := mem_dom_restrict.mp hζ
    exact mem_dom_restrict.mpr ⟨hd this.1, this.2⟩
  · obtain ⟨h1, h2⟩ := mem_dom_restrict.mp hζ
    rw [apply_restrict (cond_spec hα htd).1 (hd h1) h2, apply_restrict (cond_spec hα hrd).1 h1 h2,
      hs ζ h1 hT]
  · obtain ⟨h1, h2⟩ := mem_dom_restrict.mp hζ
    rw [apply_restrict (cond_spec hα htd).1 (hd h1) h2, apply_restrict (cond_spec hα hrd).1 h1 h2,
      hf ζ h1 hT]

/-- Merging a normal condition `p` with a normal condition `r` of larger height. Outside the support
of `r` the stems of `p` are continued by `G`. -/
theorem merge (hpd : p ∈ fsDomain N.carrier α) (hrd : r ∈ fsDomain N.carrier α)
    (hnp : NormalAt D k L p) (hnr : NormalAt D n L' r) {G : ℕ → ℕ → Prop} (hG : IsStem n G)
    (hc : Cut G k) (h1 : ∀ γ ∈ dom p, γ ∈ dom r → γ ∈ D.T → ∀ i j, D.st γ (apply p γ) i j →
      D.st γ (apply r γ) i j)
    (h2 : ∀ γ ∈ dom p, γ ∈ dom r → γ ∈ D.T → ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ γ → ζ ∈ dom r →
      ∀ hγ : γ ∈ aleph2In N.carrier, ∀ K, IsGeneric (B.poset (B.index_lt hγ)) K →
        restrict r γ ∈ K → Follows k (D.st γ (apply r γ)) (tow D K ζ) (ev K ν))
    (h3 : ∀ γ ∈ dom p, γ ∈ dom r → γ ∈ D.T → ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ γ → ζ ∉ dom r →
      ∀ i, k ≤ i → ∀ j, D.st γ (apply r γ) i j → G i j)
    (h4 : ∀ γ ∈ dom p, γ ∉ dom r → γ ∈ D.T → ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ γ → ζ ∈ dom r →
      ∀ hγ : γ ∈ aleph2In N.carrier, ∀ K, IsGeneric (B.poset (B.index_lt hγ)) K →
        restrict r γ ∈ K → Follows k G (tow D K ζ) (ev K ν))
    (h5 : ∀ γ ∈ dom p, γ ∈ dom r → γ ∉ D.T → ∀ hγ : γ ∈ aleph2In N.carrier, ∀ K,
      IsGeneric (B.poset (B.index_lt hγ)) K → restrict r γ ∈ K →
        Rel' D B hγ K (apply r γ) (apply p γ)) :
    ∃ t ∈ fsDomain N.carrier α, NormalAt D n (L ∪ L') t ∧
      (∀ γ, γ ∈ dom t ↔ γ ∈ dom p ∨ γ ∈ dom r) ∧ Below D B t p ∧ Below D B t r ∧
      (∀ γ ∈ dom r, γ ∈ D.T → D.st γ (apply t γ) = D.st γ (apply r γ)) ∧
      (∀ γ ∈ dom p, γ ∉ dom r → γ ∈ D.T →
        D.st γ (apply t γ) = glue k (D.st γ (apply p γ)) G) ∧
      ∀ γ ∈ dom r, γ ∉ D.T → apply t γ = apply r γ := by
  classical
  obtain ⟨-, hpf, hps, hpa⟩ := cond_spec hα hpd
  obtain ⟨-, hrf, hrs, hra⟩ := cond_spec hα hrd
  let g (γ : ZFSet.{u}) : ℕ → ℕ → Prop :=
    if γ ∈ dom r then D.st γ (apply r γ) else glue k (D.st γ (apply p γ)) G
  have hg1 {γ : ZFSet.{u}} (h : γ ∈ dom r) : g γ = D.st γ (apply r γ) := ite_eq_left h
  have hg2 {γ : ZFSet.{u}} (h : γ ∉ dom r) : g γ = glue k (D.st γ (apply p γ)) G := ite_eq_right h
  let c (γ : ZFSet.{u}) : ZFSet.{u} := if γ ∈ dom r then apply r γ else apply p γ
  have hc1 {γ : ZFSet.{u}} (h : γ ∈ dom r) : c γ = apply r γ := ite_eq_left h
  have hc2 {γ : ZFSet.{u}} (h : γ ∉ dom r) : c γ = apply p γ := ite_eq_right h
  obtain ⟨t, htd, hd, hnt, hst, hfr⟩ := exists_normal (S := {γ | γ ∈ dom p ∨ γ ∈ dom r}) (n := n)
    (L := L ∪ L') ok hα (hpf.union hrf) (fun γ hγ ↦ hγ.elim (fun h ↦ hps h) fun h ↦ hrs h)
    (fun δ hδ hT hn ↦ hδ.elim
      (fun h ↦ let ⟨θ, hθ, h'⟩ := hnp.prev δ h hT hn; ⟨θ, .inl hθ, h'⟩)
      fun h ↦ let ⟨θ, hθ, h'⟩ := hnr.prev δ h hT hn; ⟨θ, .inr hθ, h'⟩) g
    (fun γ hγ hT ↦ by
      by_cases h : γ ∈ dom r
      · exact hg1 h ▸ hnr.stem γ h hT
      · exact hg2 h ▸ (hnp.stem γ (hγ.resolve_right h) hT).glue hG hc)
    c (fun γ hγ _ ↦ by
      by_cases h : γ ∈ dom r
      · exact hc1 h ▸ (hra γ h).1
      · exact hc2 h ▸ (hpa γ (hγ.resolve_right h)).1)
    (ok.union L hnp.mem L' hnr.mem) fun ζ ν hx ↦ (ZFSet.mem_union.mp hx).imp
      (hnp.level ζ ν) (hnr.level ζ ν)
  have hsr : ∀ γ ∈ dom r, γ ∈ D.T → D.st γ (apply t γ) = D.st γ (apply r γ) :=
    fun γ hγ hT ↦ by rw [hst γ (.inr hγ) hT, hg1 hγ]
  have hsp : ∀ γ ∈ dom p, γ ∉ dom r → γ ∈ D.T →
      D.st γ (apply t γ) = glue k (D.st γ (apply p γ)) G :=
    fun γ hγ hγ' hT ↦ by rw [hst γ (.inl hγ) hT, hg2 hγ']
  have hfr' : ∀ γ ∈ dom r, γ ∉ D.T → apply t γ = apply r γ :=
    fun γ hγ hT ↦ by rw [hfr γ (.inr hγ) hT, hc1 hγ]
  have hdr : dom r ⊆ dom t := fun γ hγ ↦ (hd γ).mpr (.inr hγ)
  have hLr : L' ⊆ L ∪ L' := fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)
  refine ⟨t, htd, hnt, hd, ?_, below_of_same ok ht hα hg htd hnt hnr hdr hLr hsr hfr', hsr, hsp,
    hfr'⟩
  refine ⟨fun γ hγ ↦ (hd γ).mpr (.inl hγ), fun γ hγp hγ K hK htK ↦ ?_⟩
  have hi := B.index_lt hγ
  have hγα := hps hγp
  have hsub := B.subset_of_mem hα hγα
  have hrK : restrict r γ ∈ K := hK.upward htK (Book.restrict_mem_domain hα hi hsub hrd)
    (le_of_same_restrict ok ht hα hg hi hsub htd hrd hnt hnr hdr hLr hsr hfr')
  by_cases hT : γ ∈ D.T
  swap
  · by_cases hγr : γ ∈ dom r
    · rw [hfr' γ hγr hT]
      exact h5 γ hγp hγr hT hγ K hK hrK
    · rw [hfr γ (.inl hγp) hT, hc2 hγr]
      exact Rel'.refl hK (hpa γ hγp).1
  refine ⟨fun _ ↦ ?_, fun h ↦ (h hT).elim⟩
  -- outside the support of `r` the permutations contain the part of `G` from `k` on
  have hout {ζ : ZFSet.{u}} (hζp : ζ ∈ dom p) (hζr : ζ ∉ dom r) (hζ : ζ ∈ γ)
      (hζT : ζ ∈ D.T) : Inj (tow D K ζ) ∧ Cut (tow D K ζ) k ∧
        ∀ i, k ≤ i → ∀ x, G i x → tow D K ζ i x := by
    have hζt := (hd ζ).mpr (.inl hζp)
    have hs (i j : ℕ) (h : glue k (D.st ζ (apply p ζ)) G i j) : tow D K ζ i j := by
      refine (normal_restrict hα ok hnt htd hi).sub_tow htK (mem_dom_restrict.mpr ⟨hζt, hζ⟩) i j ?_
      rwa [apply_restrict (cond_spec hα htd).1 hζt hζ, hsp ζ hζp hζr hζT]
    exact ⟨inj_tow ok ht hi (hg γ hγα) hK hζ hζT,
      (hnp.stem ζ hζp hζT).cut.mono fun i j h ↦ hs i j (.inl h),
      fun i hi x h ↦ hs i x (.inr ⟨hi, h⟩)⟩
  refine rel_of_ext ok ht hα hg htd hnt hnp ((hd γ).mpr (.inl hγp)) hγp hT hγ hK htK
    (fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)) (fun i j h ↦ ?_) fun ζ ν hx hζ ↦ ?_
  · by_cases hγr : γ ∈ dom r
    · exact hsr γ hγr hT ▸ h1 γ hγp hγr hT i j h
    · exact hsp γ hγp hγr hT ▸ .inl h
  have hζp := hnp.level ζ ν hx
  have hζT := ok.level L hnp.mem ζ ν hx
  by_cases hγr : γ ∈ dom r
  · rw [hsr γ hγr hT]
    by_cases hζr : ζ ∈ dom r
    · exact h2 γ hγp hγr hT ζ ν hx hζ hζr hγ K hK hrK
    · obtain ⟨hF, hFc, hs⟩ := hout hζp hζr hζ hζT
      exact follows_of_ge hF hFc fun i hi x h ↦ hs i hi x (h3 γ hγp hγr hT ζ ν hx hζ hζr i hi x h)
  · rw [hsp γ hγp hγr hT]
    by_cases hζr : ζ ∈ dom r
    · exact (h4 γ hγp hγr hT ζ ν hx hζ hζr hγ K hK hrK).glue (hnp.stem γ hγp hT) hc
    · obtain ⟨hF, hFc, hs⟩ := hout hζp hζr hζ hζT
      refine follows_of_ge hF hFc fun i hi x h ↦ hs i hi x (h.elim (fun h ↦ ?_) And.right)
      exact absurd ((hnp.stem γ hγp hT).lt h).1 (by omega)

end Order

end TopologyByExample.Forcing.MixedTower
