/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Chain
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Merging normal conditions

There is a normal condition with any given finite support, stems of a common height and list of
promises. A normal condition `p` of height `k` can be merged with a normal condition `r` of larger
height, also when their supports are different: outside the support of `r` all stems of `p` are
continued by one common stem `G`. This works if the stems of `r` and the stem `G` keep the promises
of `p`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {K : Set ZFSet.{u}}
  {α β γ ζ ν p q r t L L' : ZFSet.{u}} {n m k : ℕ}

/-- A relation which contains the part of `f` from `k` on and has the cut `k` is followed by `f`. -/
theorem follows_of_ge {f F : ℕ → ℕ → Prop} {A : Set ℕ} (hF : Inj F) (hc : Cut F k)
    (h : ∀ i, k ≤ i → ∀ x, f i x → F i x) : Follows k f F A := by
  refine ⟨fun m hm hf i hi ↦ ?_, fun i hi x j hx hj ↦ by rw [hF.inj (h i hi x hx) hj]⟩
  rcases lt_or_ge i k with h' | h'
  · obtain ⟨j, hj, h⟩ := hc i h'
    exact ⟨j, by omega, h⟩
  · obtain ⟨j, hj, h''⟩ := hf i hi
    exact ⟨j, hj, h i h' j h''⟩

/-- There is a condition with given values on a given finite support. -/
theorem exists_cond (hα : B.Index α) {S : Set ZFSet.{u}} (hS : S.Finite) (hSα : S ⊆ {x | x ∈ α})
    (a : ZFSet.{u} → ZFSet.{u}) (ha : ∀ γ ∈ S, a γ ∈ aleph1In N.carrier) :
    ∃ t ∈ fsDomain N.carrier α, (∀ γ, γ ∈ dom t ↔ γ ∈ S) ∧ ∀ γ ∈ S, apply t γ = a γ := by
  have hαM := B.index_mem hα
  suffices ∃ t ∈ N.carrier, ∀ z, z ∈ t ↔ ∃ γ ∈ S, z = ZFSet.pair γ (a γ) by
    obtain ⟨t, htM, h⟩ := this
    have hf : IsFunction t := by
      refine ⟨fun z hz ↦ ?_, fun x y y' h1 h2 ↦ ?_⟩
      · obtain ⟨γ, -, rfl⟩ := (h z).mp hz
        exact ⟨_, _, rfl⟩
      · obtain ⟨γ, -, h1⟩ := (h _).mp h1
        obtain ⟨γ', -, h2⟩ := (h _).mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
        rfl
    have hd (γ : ZFSet.{u}) : γ ∈ dom t ↔ γ ∈ S := by
      refine mem_dom.trans ⟨fun ⟨y, hy⟩ ↦ ?_, fun hγ ↦ ⟨a γ, (h _).mpr ⟨γ, hγ, rfl⟩⟩⟩
      obtain ⟨γ', hγ', he⟩ := (h _).mp hy
      exact (ZFSet.pair_inj.mp he).1 ▸ hγ'
    refine ⟨t, (mem_fsDomain hαM).mpr ⟨htM, fun z hz ↦ ?_, hf, ?_⟩, hd,
      fun γ hγ ↦ apply_eq_of_mem hf ((h _).mpr ⟨γ, hγ, rfl⟩)⟩
    · obtain ⟨γ, hγ, rfl⟩ := (h z).mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hSα hγ, ha γ hγ⟩
    · refine CohenSymmetry.finite_in (dom_mem htM) (hS.subset fun x hx ↦ (hd x).mp hx)
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨∅, empty_mem _, by simp⟩
  | @insert x S _ _ ih =>
    obtain ⟨t, htM, h⟩ := ih (fun _ h ↦ hSα (.inr h)) fun γ hγ ↦ ha γ (.inr hγ)
    refine ⟨insert (ZFSet.pair x (a x)) t, insert_mem (pair_mem (trans hαM (hSα (.inl rfl)))
      (trans aleph1In_mem (ha x (.inl rfl)))) htM, fun z ↦ ?_⟩
    rw [ZFSet.mem_insert_iff, h]
    simp [Set.mem_insert_iff]

/-- There is a normal condition with given stems and promises. -/
theorem exists_normal (ok : D.Ok N.carrier) (hα : B.Index α) {S : Set ZFSet.{u}} (hS : S.Finite)
    (hSα : S ⊆ {x | x ∈ α}) (g : ZFSet.{u} → ℕ → ℕ → Prop) (hg : ∀ γ ∈ S, IsStem n (g γ))
    (hL : L ∈ D.X) (hLS : ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ S) :
    ∃ t ∈ fsDomain N.carrier α, (∀ γ, γ ∈ dom t ↔ γ ∈ S) ∧ NormalAt D n L t ∧
      ∀ γ ∈ S, D.st γ (apply t γ) = g γ := by
  have hex : ∀ γ ∈ S, ∃ a ∈ aleph1In N.carrier, D.st γ a = g γ ∧ D.pr γ a = low L γ := by
    intro γ hγ
    have hγ2 := B.index_subset hα (hSα hγ)
    exact ok.surj γ hγ2 n _ (hg γ hγ) _ (ok.low L hL γ (B.index_lt hγ2)) (low_low fun _ h ↦ h)
  choose! a ha hst hpr using hex
  obtain ⟨t, ht, hd, hta⟩ := exists_cond hα hS hSα a ha
  have hst' (γ : ZFSet.{u}) (hγ : γ ∈ S) : D.st γ (apply t γ) = g γ := by rw [hta γ hγ, hst γ hγ]
  refine ⟨t, ht, hd, ⟨hL, fun ζ ν hx ↦ (hd ζ).mpr (hLS ζ ν hx), fun γ hγ ↦ ?_, fun γ hγ ↦ ?_⟩,
    hst'⟩
  · rw [hst' γ ((hd γ).mp hγ)]
    exact hg γ ((hd γ).mp hγ)
  · rw [hta γ ((hd γ).mp hγ), hpr γ ((hd γ).mp hγ)]

theorem mem_dom_restrict {p γ ζ : ZFSet.{u}} : ζ ∈ dom (restrict p γ) ↔ ζ ∈ dom p ∧ ζ ∈ γ := by
  rw [dom_restrict, ZFSet.mem_inter]

/-- The condition `t` is stronger than `p` at each coordinate of the support of `p`, whether or not
the iteration uses the forcing of this coordinate. -/
structure Below (D : Code.{u}) (B : Book N) (t p : ZFSet.{u}) : Prop where
  dom : dom p ⊆ Forcing.dom t
  rel : ∀ γ ∈ Forcing.dom p, ∀ hγ : γ ∈ aleph2In N.carrier, ∀ K,
    IsGeneric (B.poset (B.index_lt hγ)) K → restrict t γ ∈ K →
      Rel D K γ (apply t γ) (apply p γ)

theorem Below.le (h : Below D B t p) (ht : IsTower D B) (hα : B.Index α)
    (htd : t ∈ fsDomain N.carrier α) (hp : p ∈ fsDomain N.carrier α) : (B.poset hα).Le t p :=
  le_of_rel hα ht htd hp h.dom h.rel

section Order

variable (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
  (hg : ∀ γ ∈ α, ∀ β ∈ γ, B.Good β)

include ok ht hα hg

/-- Between normal conditions the order at a coordinate is given by the stems and promises. -/
private theorem rel_of_ext (htd : t ∈ fsDomain N.carrier α) (hnt : NormalAt D n L' t)
    (hnp : NormalAt D k L p) (hγt : γ ∈ dom t) (hγp : γ ∈ dom p)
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
  refine fun _ ↦ ⟨⟨k, hnp.stem γ hγp, hs, ?_, fun ζ ν hx ↦ ?_⟩,
    .inl ⟨n, hnt.stem γ hγt, by rwa [hnt.prom γ hγt]⟩⟩
  · rw [hnp.prom γ hγp, hnt.prom γ hγt]
    exact low_mono hL
  · rw [hnp.prom γ hγp] at hx
    exact hf ζ ν (pair_mem_low.mp hx).1 (pair_mem_low.mp hx).2

/-- More promises and a larger support give a stronger normal condition. -/
theorem below_of_same (htd : t ∈ fsDomain N.carrier α)
    (hnt : NormalAt D n L' t) (hnr : NormalAt D n L r) (hd : dom r ⊆ dom t) (hL : L ⊆ L')
    (hs : ∀ γ ∈ dom r, D.st γ (apply t γ) = D.st γ (apply r γ)) : Below D B t r := by
  refine ⟨hd, fun γ hγr hγ K hK htK ↦ ?_⟩
  refine rel_of_ext ok ht hα hg htd hnt hnr (hd hγr) hγr hγ hK htK hL
    (fun i j h ↦ hs γ hγr ▸ h) fun ζ ν hx hζ ↦ ?_
  rw [hs γ hγr]
  exact (hnr.stem γ hγr).follows ((normal_restrict hα ok hnt htd (B.index_lt hγ)).cut_tow htK
    (mem_dom_restrict.mpr ⟨hd (hnr.level ζ ν hx), hζ⟩))

/-- The order of normal conditions given by `below_of_same` passes to restrictions. -/
theorem le_of_same_restrict (hγ : B.Index γ) (hγα : γ ⊆ α) (htd : t ∈ fsDomain N.carrier α)
    (hrd : r ∈ fsDomain N.carrier α) (hnt : NormalAt D n L' t) (hnr : NormalAt D n L r)
    (hd : dom r ⊆ dom t) (hL : L ⊆ L')
    (hs : ∀ γ ∈ dom r, D.st γ (apply t γ) = D.st γ (apply r γ)) :
    (B.poset hγ).Le (restrict t γ) (restrict r γ) := by
  refine (below_of_same ok ht hγ (fun β hβ ↦ hg β (hγα hβ))
    (Book.restrict_mem_domain hα hγ hγα htd)
    (normal_restrict hα ok hnt htd hγ) (normal_restrict hα ok hnr hrd hγ) (fun ζ hζ ↦ ?_)
    (low_mono hL) fun ζ hζ ↦ ?_).le ht hγ (Book.restrict_mem_domain hα hγ hγα htd)
      (Book.restrict_mem_domain hα hγ hγα hrd)
  · have := mem_dom_restrict.mp hζ
    exact mem_dom_restrict.mpr ⟨hd this.1, this.2⟩
  · obtain ⟨h1, h2⟩ := mem_dom_restrict.mp hζ
    rw [apply_restrict (cond_spec hα htd).1 (hd h1) h2, apply_restrict (cond_spec hα hrd).1 h1 h2,
      hs ζ h1]

/-- Merging a normal condition `p` with a normal condition `r` of larger height. Outside the support
of `r` the stems of `p` are continued by `G`. -/
theorem merge (hpd : p ∈ fsDomain N.carrier α) (hrd : r ∈ fsDomain N.carrier α)
    (hnp : NormalAt D k L p) (hnr : NormalAt D n L' r) {G : ℕ → ℕ → Prop} (hG : IsStem n G)
    (hc : Cut G k) (h1 : ∀ γ ∈ dom p, γ ∈ dom r → ∀ i j, D.st γ (apply p γ) i j →
      D.st γ (apply r γ) i j)
    (h2 : ∀ γ ∈ dom p, γ ∈ dom r → ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ γ → ζ ∈ dom r →
      ∀ hγ : γ ∈ aleph2In N.carrier, ∀ K, IsGeneric (B.poset (B.index_lt hγ)) K →
        restrict r γ ∈ K → Follows k (D.st γ (apply r γ)) (tow D K ζ) (ev K ν))
    (h3 : ∀ γ ∈ dom p, γ ∈ dom r → ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ γ → ζ ∉ dom r →
      ∀ i, k ≤ i → ∀ j, D.st γ (apply r γ) i j → G i j)
    (h4 : ∀ γ ∈ dom p, γ ∉ dom r → ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ γ → ζ ∈ dom r →
      ∀ hγ : γ ∈ aleph2In N.carrier, ∀ K, IsGeneric (B.poset (B.index_lt hγ)) K →
        restrict r γ ∈ K → Follows k G (tow D K ζ) (ev K ν)) :
    ∃ t ∈ fsDomain N.carrier α, NormalAt D n (L ∪ L') t ∧
      (∀ γ, γ ∈ dom t ↔ γ ∈ dom p ∨ γ ∈ dom r) ∧ Below D B t p ∧ Below D B t r ∧
      (∀ γ ∈ dom r, D.st γ (apply t γ) = D.st γ (apply r γ)) ∧
      ∀ γ ∈ dom p, γ ∉ dom r → D.st γ (apply t γ) = glue k (D.st γ (apply p γ)) G := by
  classical
  obtain ⟨-, hpf, hps, -⟩ := cond_spec hα hpd
  obtain ⟨-, hrf, hrs, -⟩ := cond_spec hα hrd
  let g (γ : ZFSet.{u}) : ℕ → ℕ → Prop :=
    if γ ∈ dom r then D.st γ (apply r γ) else glue k (D.st γ (apply p γ)) G
  have hg1 {γ : ZFSet.{u}} (h : γ ∈ dom r) : g γ = D.st γ (apply r γ) := ite_eq_left h
  have hg2 {γ : ZFSet.{u}} (h : γ ∉ dom r) : g γ = glue k (D.st γ (apply p γ)) G := ite_eq_right h
  obtain ⟨t, htd, hd, hnt, hst⟩ := exists_normal (S := {γ | γ ∈ dom p ∨ γ ∈ dom r}) (n := n)
    (L := L ∪ L') ok hα (hpf.union hrf) (fun γ hγ ↦ hγ.elim (fun h ↦ hps h) fun h ↦ hrs h) g
    (fun γ hγ ↦ by
      by_cases h : γ ∈ dom r
      · exact hg1 h ▸ hnr.stem γ h
      · exact hg2 h ▸ (hnp.stem γ (hγ.resolve_right h)).glue hG hc)
    (ok.union L hnp.mem L' hnr.mem) fun ζ ν hx ↦ (ZFSet.mem_union.mp hx).imp
      (hnp.level ζ ν) (hnr.level ζ ν)
  have hsr : ∀ γ ∈ dom r, D.st γ (apply t γ) = D.st γ (apply r γ) := fun γ hγ ↦ by
    rw [hst γ (.inr hγ), hg1 hγ]
  have hsp : ∀ γ ∈ dom p, γ ∉ dom r → D.st γ (apply t γ) = glue k (D.st γ (apply p γ)) G :=
    fun γ hγ hγ' ↦ by
      rw [hst γ (.inl hγ), hg2 hγ']
  have hdr : dom r ⊆ dom t := fun γ hγ ↦ (hd γ).mpr (.inr hγ)
  have hLr : L' ⊆ L ∪ L' := fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)
  refine ⟨t, htd, hnt, hd, ?_, below_of_same ok ht hα hg htd hnt hnr hdr hLr hsr, hsr, hsp⟩
  refine ⟨fun γ hγ ↦ (hd γ).mpr (.inl hγ), fun γ hγp hγ K hK htK ↦ ?_⟩
  have hi := B.index_lt hγ
  have hγα := hps hγp
  have hsub := B.subset_of_mem hα hγα
  have hrK : restrict r γ ∈ K := hK.upward htK (Book.restrict_mem_domain hα hi hsub hrd)
    (le_of_same_restrict ok ht hα hg hi hsub htd hrd hnt hnr hdr hLr hsr)
  -- outside the support of `r` the permutations contain the part of `G` from `k` on
  have hout {ζ : ZFSet.{u}} (hζp : ζ ∈ dom p) (hζr : ζ ∉ dom r) (hζ : ζ ∈ γ) :
      Inj (tow D K ζ) ∧ Cut (tow D K ζ) k ∧ ∀ i, k ≤ i → ∀ x, G i x → tow D K ζ i x := by
    have hζt := (hd ζ).mpr (.inl hζp)
    have hs (i j : ℕ) (h : glue k (D.st ζ (apply p ζ)) G i j) : tow D K ζ i j := by
      refine (normal_restrict hα ok hnt htd hi).sub_tow htK (mem_dom_restrict.mpr ⟨hζt, hζ⟩) i j ?_
      rwa [apply_restrict (cond_spec hα htd).1 hζt hζ, hsp ζ hζp hζr]
    exact ⟨inj_tow ok ht hi (hg γ hγα) hK hζ,
      (hnp.stem ζ hζp).cut.mono fun i j h ↦ hs i j (.inl h), fun i hi x h ↦ hs i x (.inr ⟨hi, h⟩)⟩
  refine rel_of_ext ok ht hα hg htd hnt hnp ((hd γ).mpr (.inl hγp)) hγp hγ hK htK
    (fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)) (fun i j h ↦ ?_) fun ζ ν hx hζ ↦ ?_
  · by_cases hγr : γ ∈ dom r
    · exact hsr γ hγr ▸ h1 γ hγp hγr i j h
    · exact hsp γ hγp hγr ▸ .inl h
  have hζp := hnp.level ζ ν hx
  by_cases hγr : γ ∈ dom r
  · rw [hsr γ hγr]
    by_cases hζr : ζ ∈ dom r
    · exact h2 γ hγp hγr ζ ν hx hζ hζr hγ K hK hrK
    · obtain ⟨hF, hFc, hs⟩ := hout hζp hζr hζ
      exact follows_of_ge hF hFc fun i hi x h ↦ hs i hi x (h3 γ hγp hγr ζ ν hx hζ hζr i hi x h)
  · rw [hsp γ hγp hγr]
    by_cases hζr : ζ ∈ dom r
    · exact (h4 γ hγp hγr ζ ν hx hζ hζr hγ K hK hrK).glue (hnp.stem γ hγp) hc
    · obtain ⟨hF, hFc, hs⟩ := hout hζp hζr hζ
      refine follows_of_ge hF hFc fun i hi x h ↦ hs i hi x (h.elim (fun h ↦ ?_) And.right)
      exact absurd ((hnp.stem γ hγp).lt h).1 (by omega)

end Order

end TopologyByExample.Forcing.Tower
