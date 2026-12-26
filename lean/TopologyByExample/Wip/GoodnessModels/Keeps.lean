/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Cohen
public import TopologyByExample.Forcing.GoodnessModels.Internal
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.GoodnessModels.Bounded

/-!
# Extensions which keep submodels good

Let `N'` be a generic extension of `N` by a preorder `P`, and let `K` be a good submodel of `N`.
Labelled sets of the extension consist of ground model objects, and they are given by tables: sets
`E` of pairs `(p, v)` which say that the condition `p` puts the item `v` into the labelled set.

Let `p` be a condition and let `Q` in `K` be a set of conditions which contains `p` and all stronger
ones, such that all members of `Q` in `K` are compatible with `p`. The items which some member of
`Q` puts into the labelled set form a labelled set in `K`. If `p` does not exclude that the sections
of the labelled set cluster, then the sections of this set in `K` cluster too. So a hit is found in
`K`, and it is compatible with `p`.

* `exists_table_grow`: tables of extendable labelled sets;
* `exists_shows_below`: the argument for one table in the submodel;
* `exists_shows_ext`: the version for a labelled set of the extension;
* `Reflects`, `GoodAt.extend`: if each condition has a reflection in `K`, then the extension of `K`
  is good;
* `reflects_of_dense`, `reflects_cohen`, `Reflects.of_copy`: this holds for posets with a countable
  dense set in `K`, for the poset of finite partial functions from `ω₁` to `2`, and for copies.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Set

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit IndependentSplitting

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
variable {Z G : Set ZFSet.{u}} {C E K K' O P Q R e h p z θ θ' : ZFSet.{u}}

/-- The set `Q` in `K` contains `p` and with each member all stronger conditions, and its members
in `K` are compatible with `p`. -/
structure Near (K P R Q p : ZFSet.{u}) : Prop where
  /-- The set belongs to the submodel. -/
  mem : Q ∈ K
  /-- Its members are conditions. -/
  subset : Q ⊆ P
  /-- It contains the condition. -/
  self : p ∈ Q
  /-- It is closed under stronger conditions. -/
  down : ∀ q ∈ Q, ∀ r ∈ P, ZFSet.pair r q ∈ R → r ∈ Q
  /-- Its members in the submodel are compatible with the condition. -/
  compat : ∀ q ∈ Q, q ∈ K → ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R

/-- A table for an extendable labelled set in a good submodel. If the condition `p` leaves it
possible that the section at `z` clusters, then it leaves a hit possible. -/
theorem exists_shows_below (hK : Model N θ K) (hR : Rich O K) (hEK : E ∈ K)
    (hgood : GoodAt K Z O e h (Model.height N K))
    (hmono : ∀ p ∈ P, ∀ q ∈ P, ∀ i, ZFSet.pair q p ∈ R → ZFSet.pair p i ∈ E → ZFSet.pair q i ∈ E)
    (hgrow : ∀ q ∈ P, ∀ s Y, ZFSet.pair q (ZFSet.pair s Y) ∈ E → ∀ H ∈ fins O,
      ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ ∃ Y', ZFSet.pair s Y' ∈ items O ∧
        ZFSet.pair r (ZFSet.pair s Y') ∈ E ∧ ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y)
    (hQ : Near K P R Q p) (hz : z ∈ Z)
    (hc : ∀ H ∈ fins (Model.height N K), ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ∃ s Y, StemOf z s ∧
      ZFSet.pair s Y ∈ items O ∧ ZFSet.pair r (ZFSet.pair s Y) ∈ E ∧ ∀ y ∈ Y, Misses O H y) :
    ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ∃ s Y, StemOf z s ∧ ZFSet.pair s Y ∈ items O ∧
      ZFSet.pair s Y ∈ K ∧ ZFSet.pair r (ZFSet.pair s Y) ∈ E ∧
        ∀ y ∈ Y, Shows O e h (Model.height N K) y := by
  let B := ZFSet.sep (fun v ↦ ∃ q ∈ Q, ZFSet.pair q v ∈ E) (items O)
  have hB : B ∈ K := hK.sep hR.items (R := fun ρ ↦ ∃ q ∈ ρ 1, ZFSet.pair q (ρ 0) ∈ ρ 2)
    (by bounded) [Q, E] (by simp [hQ.mem, hEK]) fun _ _ ↦ Iff.rfl
  have hBe : Extendable O B := by
    refine ⟨ZFSet.sep_subset, fun s Y hY H hH ↦ ?_⟩
    obtain ⟨-, q, hq, hqE⟩ := ZFSet.mem_sep.mp hY
    obtain ⟨r, hr, hrq, Y', h1, h2, h3⟩ := hgrow q (hQ.subset hq) s Y hqE H hH
    exact ⟨Y', ZFSet.mem_sep.mpr ⟨h1, r, hQ.down q hq r hr hrq, h2⟩, h3⟩
  obtain ⟨Y, hY, hYs, h1⟩ := hgood.exists_shows hK hR hB hBe hz fun H hH ↦ by
    obtain ⟨r, hr, hrp, s, Y, hs, h1, h2, h3⟩ := hc H hH
    exact ⟨Y, mem_zsect.mpr ⟨s, hs, ZFSet.mem_sep.mpr ⟨h1, r, hQ.down p hQ.self r hr hrp, h2⟩⟩, h3⟩
  obtain ⟨s, hs, hsY⟩ := mem_zsect.mp hYs
  obtain ⟨hsO, hsQ⟩ := ZFSet.mem_sep.mp hsY
  have hsK := hK.pair (hs.mem hK hY) hY
  obtain ⟨q, hqK, hq, hqE⟩ := hK.witness hQ.mem (P := fun q ↦ ZFSet.pair q (ZFSet.pair s Y) ∈ E)
    (R := fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) (by bounded) [ZFSet.pair s Y, E]
      (by simp [hsK, hEK]) (fun _ _ ↦ Iff.rfl) hsQ
  obtain ⟨r, hr, hrp, hrq⟩ := hQ.compat q hq hqK
  exact ⟨r, hr, hrp, s, Y, hs, hsO, hsK, hmono q (hQ.subset hq) r hr _ hrq hqE, h1⟩

/-- The condition `r` forces that the labelled set with table `E` can be extended. -/
def Forces (O P R E r : ZFSet.{u}) : Prop :=
  ∀ q ∈ P, ZFSet.pair q r ∈ R → ∀ s ∈ stemSet.{u}, ∀ Y ∈ fins (patterns O),
    ZFSet.pair q (ZFSet.pair s Y) ∈ E → ∀ H ∈ fins O, ∃ t ∈ P, ZFSet.pair t q ∈ R ∧
      ∃ Y' ∈ fins (patterns O), ZFSet.pair t (ZFSet.pair s Y') ∈ E ∧
        ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y

/-- Some condition of the filter forces that the labelled set can be extended. -/
theorem exists_forces (hX : IsGenExt N N' P R G) (hO : O ∈ N) (hE : E ∈ N) (hC : Extendable O C)
    (hT : IsTable P R G (items O) C E) : ∃ r ∈ G, Forces O P R E r := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hF := fins_mem hO
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hS : stemSet.{u} ∈ N := prod_mem hω (fins_mem hω)
  have hYs : fins (patterns O) ∈ N := fins_mem (pairSep_mem (by tvdef) hF hF)
  obtain ⟨r, hr, h1⟩ := hX.meets_dense (Φ := fun r ↦ Forces O P R E r ∨
    ∃ s ∈ stemSet.{u}, ∃ Y ∈ fins (patterns O), ZFSet.pair r (ZFSet.pair s Y) ∈ E ∧ ∃ H ∈ fins O,
      ∀ t ∈ P, ZFSet.pair t r ∈ R → ∀ Y' ∈ fins (patterns O), ZFSet.pair t (ZFSet.pair s Y') ∈ E →
        ¬∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y) (by
      unfold Forces Grows
      generalize fins (patterns O) = S, stemSet.{u} = S', fins O = F at *
      tvdef) fun q hq ↦ by
    by_cases h : Forces O P R E q
    · exact ⟨q, hq, hX.le_refl q hq, .inl h⟩
    · unfold Forces at h
      push Not at h
      obtain ⟨r, hr, hrq, s, hs, Y, hY, h1, H, hH, h2⟩ := h
      refine ⟨r, hr, hrq, .inr ⟨s, hs, Y, hY, h1, H, hH, fun t ht htr Y' hY' h3 h4 ↦ ?_⟩⟩
      obtain ⟨y', hy', h5⟩ := h2 t ht htr Y' hY' h3
      obtain ⟨y, hy, h6⟩ := h4 y' hy'
      exact h5 y hy h6
  refine ⟨r, hr, h1.resolve_right ?_⟩
  rintro ⟨s, hs, Y, hY, h2, H, hH, h3⟩
  obtain ⟨Y', hY', h4⟩ := hC.grow s Y ((hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨hs, hY⟩)).mpr
    ⟨r, hr, h2⟩) H hH
  have h5 := hC.subset hY'
  obtain ⟨q, hq, h6⟩ := (hT.mem_iff _ h5).mp hY'
  obtain ⟨t, ht, htr, htq⟩ := hX.directed r hr q hq
  have htP := hX.subset t ht
  exact h3 t htP htr Y' (ZFSet.pair_mem_prod.mp h5).2
    (hT.mono q (hX.subset q hq) t htP _ htq h6) h4

/-- A table for an extendable labelled set can be thinned out in the submodel, so that every
condition of the table allows to extend the patterns. -/
theorem exists_table_grow (hX : IsGenExt N N' P R G) (hK : Model N θ K) (hR : Rich O K)
    (hPK : P ∈ K) (hRK : R ∈ K) (hEK : E ∈ K) (hC : Extendable O C)
    (hT : IsTable P R G (items O) C E) : ∃ E' ∈ K, (∀ x ∈ E', x ∈ E) ∧
      (∀ p ∈ P, ∀ q ∈ P, ∀ i, ZFSet.pair q p ∈ R → ZFSet.pair p i ∈ E' → ZFSet.pair q i ∈ E') ∧
      (∀ q ∈ P, ∀ s Y, ZFSet.pair q (ZFSet.pair s Y) ∈ E' → ∀ H ∈ fins O,
        ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ ∃ Y', ZFSet.pair s Y' ∈ items O ∧
          ZFSet.pair r (ZFSet.pair s Y') ∈ E' ∧ ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H y' y) ∧
      ∀ p ∈ G, ∀ z H, (∃ Y ∈ zsect C z, ∀ y ∈ Y, Misses O H y) →
        ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ∃ s Y, StemOf z s ∧ ZFSet.pair s Y ∈ items O ∧
          ZFSet.pair r (ZFSet.pair s Y) ∈ E' ∧ ∀ y ∈ Y, Misses O H y := by
  have hO := hK.trans hR.base
  obtain ⟨r₀, hr₀, h0⟩ := exists_forces hX hO (hK.trans hEK) hC hT
  have hr₀P := hX.subset r₀ hr₀
  let E' := ZFSet.sep (fun x ↦ ∃ r ∈ P, ∃ v ∈ items O, x = ZFSet.pair r v ∧ Forces O P R E r) E
  have hE' : E' ∈ K := by
    refine hK.sep hEK (R := fun ρ ↦ ∃ r ∈ ρ 1, ∃ v ∈ ρ 2, ρ 0 = ZFSet.pair r v ∧
      ∀ q ∈ ρ 1, ZFSet.pair q r ∈ ρ 3 → ∀ s ∈ ρ 4, ∀ Y ∈ ρ 5, ZFSet.pair q (ZFSet.pair s Y) ∈ ρ 6 →
        ∀ H ∈ ρ 7, ∃ t ∈ ρ 1, ZFSet.pair t q ∈ ρ 3 ∧ ∃ Y' ∈ ρ 5,
          ZFSet.pair t (ZFSet.pair s Y') ∈ ρ 6 ∧ ∀ y' ∈ Y', ∃ y ∈ Y, ∃ k ∈ ρ 7, ∃ a ∈ ρ 7,
            ∃ k' ∈ ρ 7, ∃ a' ∈ ρ 7, y = ZFSet.pair k a ∧ y' = ZFSet.pair k' a' ∧ k' = k ∪ H ∧
              ∀ x ∈ k, x ∈ a' ↔ x ∈ a) (by bounded)
      [P, items O, R, stemSet, fins (patterns O), E, fins O]
      (by simp [hPK, hR.items, hRK, hR.stems, hR.sets, hEK, hR.fins]) fun _ _ ↦ Iff.rfl
  have hm {r v : ZFSet.{u}} : ZFSet.pair r v ∈ E' ↔
      ZFSet.pair r v ∈ E ∧ r ∈ P ∧ v ∈ items O ∧ Forces O P R E r := by
    refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨?_, fun ⟨h1, h2, h3⟩ ↦
      ⟨r, h1, v, h2, rfl, h3⟩⟩)
    rintro ⟨r', h1, v', h2, h3, h4⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
    exact ⟨h1, h2, h4⟩
  have hdown {q r : ZFSet.{u}} (hq : q ∈ P) (hr : r ∈ P) (h1 : ZFSet.pair r q ∈ R)
      (h2 : Forces O P R E q) : Forces O P R E r := fun t ht htr ↦
    h2 t ht (hX.le_trans t ht r hr q hq htr h1)
  refine ⟨E', hE', fun x hx ↦ ZFSet.sep_subset hx, fun p hp q hq i h1 h2 ↦ ?_,
    fun q hq s Y h1 H hH ↦ ?_, fun p hp z H ⟨Y, hY, h1⟩ ↦ ?_⟩
  · obtain ⟨h3, -, h4, h5⟩ := hm.mp h2
    exact hm.mpr ⟨hT.mono p hp q hq i h1 h3, hq, h4, hdown hp hq h1 h5⟩
  · obtain ⟨h3, -, h4, h5⟩ := hm.mp h1
    obtain ⟨hs, hY⟩ := ZFSet.pair_mem_prod.mp h4
    obtain ⟨t, ht, htq, Y', hY', h6, h7⟩ := h5 q hq (hX.le_refl q hq) s hs Y hY h3 H hH
    have h8 := ZFSet.pair_mem_prod.mpr ⟨hs, hY'⟩
    exact ⟨t, ht, htq, Y', h8, hm.mpr ⟨h6, ht, h8, hdown hq ht htq h5⟩, h7⟩
  · obtain ⟨s, hs, hsY⟩ := mem_zsect.mp hY
    have h2 := hC.subset hsY
    obtain ⟨q, hq, h3⟩ := (hT.mem_iff _ h2).mp hsY
    obtain ⟨r, hr, hrp, hrq⟩ := hX.directed p hp q hq
    obtain ⟨t, ht, htr, htr₀⟩ := hX.directed r hr r₀ hr₀
    have hrP := hX.subset r hr
    have htP := hX.subset t ht
    have hqP := hX.subset q hq
    exact ⟨t, htP, hX.le_trans t htP r hrP p (hX.subset p hp) htr hrp, s, Y, hs, h2,
      hm.mpr ⟨hT.mono q hqP t htP _ (hX.le_trans t htP r hrP q hqP htr hrq) h3, htP, h2,
        hdown hr₀P htP htr₀ h0⟩, h1⟩

/-- A labelled set of the extension with a table in a good submodel. If its section at `z` clusters,
then no condition of the filter with a set `Q` as above excludes a hit. -/
theorem exists_shows_ext (hX : IsGenExt N N' P R G) (hK : Model N θ K) (hR : Rich O K)
    (hPK : P ∈ K) (hRK : R ∈ K) (hEK : E ∈ K) (hgood : GoodAt K Z O e h (Model.height N K))
    (hC : Extendable O C) (hT : IsTable P R G (items O) C E) (hp : p ∈ G) (hQ : Near K P R Q p)
    (hz : z ∈ Z)
    (hc : ∀ H ∈ fins (Model.height N K), ∃ Y ∈ zsect C z, ∀ y ∈ Y, Misses O H y) :
    ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ∃ s Y, StemOf z s ∧ ZFSet.pair s Y ∈ items O ∧
      ZFSet.pair s Y ∈ K ∧ ZFSet.pair r (ZFSet.pair s Y) ∈ E ∧
        ∀ y ∈ Y, Shows O e h (Model.height N K) y := by
  obtain ⟨E', hE', hsub, hmono, hgrow, hcl⟩ := exists_table_grow hX hK hR hPK hRK hEK hC hT
  exact (exists_shows_below (E := E') hK hR hE' hgood hmono hgrow hQ hz fun H hH ↦
    hcl p hp z H (hc H hH)).imp fun r ⟨h1, h2, s, Y, h3, h4, h5, h6, h7⟩ ↦
      ⟨h1, h2, s, Y, h3, h4, h5, hsub _ h6, h7⟩

/-- The items of `K` at the label `z` which show a hit. -/
def shown (K O e h δ z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun v ↦ v ∈ K ∧ ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ fins ZFSet.omega.{u},
    ∃ Y ∈ fins (patterns O), v = ZFSet.pair (ZFSet.pair n a) Y ∧
      (∀ x ∈ ZFSet.omega.{u}, x ∈ a ↔ x ∈ z ∧ x ∈ n) ∧ ∀ y ∈ Y, Shows O e h δ y) (items O)

theorem mem_shown {s Y δ : ZFSet.{u}} : ZFSet.pair s Y ∈ shown K O e h δ z ↔
    ZFSet.pair s Y ∈ items O ∧ ZFSet.pair s Y ∈ K ∧ StemOf z s ∧ ∀ y ∈ Y, Shows O e h δ y := by
  refine ZFSet.mem_sep.trans (and_congr_right fun hi ↦ and_congr_right fun _ ↦ ?_)
  constructor
  · rintro ⟨n, hn, a, ha, Y', -, h1, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨⟨n, congrArg _ (ZFSet.ext fun x ↦ ?_)⟩, h3⟩
    rw [ZFSet.mem_inter]
    exact ⟨fun hx ↦ (h2 x ((mem_fins.mp ha).1 hx)).mp hx,
      fun hx ↦ (h2 x (zfNat_subset_omega n hx.2)).mpr hx⟩
  · rintro ⟨⟨n, rfl⟩, h3⟩
    exact ⟨_, zfNat_mem_omega n, _, (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hi).1).2, Y,
      (ZFSet.pair_mem_prod.mp hi).2, rfl, fun x _ ↦ ZFSet.mem_inter, h3⟩

theorem shown_mem {δ : ZFSet.{u}} (hO : O ∈ N) (hK : K ∈ N) (he : e ∈ N) (hh : h ∈ N) (hδ : δ ∈ N)
    (hz : z ∈ N) : shown K O e h δ z ∈ N := by
  have hF := fins_mem hO
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hS := fins_mem hω
  have hYs : fins (patterns O) ∈ N := fins_mem (pairSep_mem (by tvdef) hF hF)
  have hI : items O ∈ N := prod_mem (prod_mem hω hS) hYs
  refine sep_mem_of_definable ?_ hI
  unfold Shows HitsAt
  generalize fins (patterns O) = S, fins ZFSet.omega.{u} = S', fins O = F at *
  tvdef

/-- If no condition of the filter excludes a hit, then the filter provides one. -/
theorem exists_shows_of_forall (hX : IsGenExt N N' P R G) (hE : E ∈ N)
    (hT : IsTable P R G (items O) C E) {δ : ZFSet.{u}} (hT' : shown K O e h δ z ∈ N)
    (H : ∀ p ∈ G, ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ∃ v ∈ shown K O e h δ z, ZFSet.pair r v ∈ E) :
    ∃ Y ∈ zsect C z, ∃ s, ZFSet.pair s Y ∈ items O ∧ ZFSet.pair s Y ∈ K ∧
      ∀ y ∈ Y, Shows O e h δ y := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  obtain ⟨p, hp, h1⟩ := hX.meets_dense (Φ := fun p ↦ (∃ v ∈ shown K O e h δ z, ZFSet.pair p v ∈ E) ∨
    ∀ r ∈ P, ZFSet.pair r p ∈ R → ∀ v ∈ shown K O e h δ z, ZFSet.pair r v ∉ E) (by
      generalize shown K O e h δ z = T at *
      tvdef) fun q hq ↦ by
    by_cases h : ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ ∃ v ∈ shown K O e h δ z, ZFSet.pair r v ∈ E
    · obtain ⟨r, hr, hrq, h⟩ := h
      exact ⟨r, hr, hrq, .inl h⟩
    · exact ⟨q, hq, hX.le_refl q hq, .inr fun r hr hrq v hv hE ↦ h ⟨r, hr, hrq, v, hv, hE⟩⟩
  obtain ⟨v, hv, hpv⟩ := h1.resolve_right fun h1 ↦ by
    obtain ⟨r, hr, hrp, v, hv, h2⟩ := H p hp
    exact h1 r hr hrp v hv h2
  obtain ⟨s, -, Y, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hv)
  obtain ⟨h2, h3, h4, h5⟩ := mem_shown.mp hv
  exact ⟨Y, mem_zsect.mpr ⟨s, h4, (hT.mem_iff _ h2).mpr ⟨p, hp, hpv⟩⟩, s, h2, h3, h5⟩

/-- Each condition of the filter has a stronger one which is reflected by a condition `q` in the
submodel: conditions of the submodel below `q` are compatible with it. -/
def Reflects (K P R : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop :=
  ∀ p ∈ G, ∃ p' ∈ G, ZFSet.pair p' p ∈ R ∧ ∃ q ∈ K, q ∈ P ∧ ZFSet.pair p' q ∈ R ∧
    ∀ r ∈ P, r ∈ K → ZFSet.pair r q ∈ R → ∃ t ∈ P, ZFSet.pair t p' ∈ R ∧ ZFSet.pair t r ∈ R

/-- The goodness of a submodel of the extension follows, if hits are found for all its labelled
sets. -/
theorem goodAt_of_forall (hK' : Model N' θ' K') {δ : ZFSet.{u}}
    (H : ∀ C ∈ K', Extendable O C → ∀ z ∈ Z, (∀ H ∈ fins δ, ∃ Y ∈ zsect C z,
      ∀ y ∈ Y, Misses O H y) → ∃ Y ∈ zsect C z, ∃ s, ZFSet.pair s Y ∈ K' ∧
        ∀ y ∈ Y, Shows O e h δ y) : GoodAt K' Z O e h δ := by
  intro C hC hCe z hz hc
  obtain ⟨Y, h1, s, h2, h3⟩ := H C hC hCe z hz fun H hH ↦
    let ⟨Y, _, h1, _, h2⟩ := hc ⟨H, hH⟩; ⟨Y, h1, fun y hy ↦ not_not.mp (h2 y hy)⟩
  obtain ⟨n, hn⟩ := id h1
  exact ⟨Y, (hK'.unpair h2).2, h1, (mem_fins.mp (ZFSet.pair_mem_prod.mp (hCe.subset hn)).2).2, h3⟩

/-- **Goodness is kept** by an extension in which the conditions are reflected by the submodel. -/
theorem GoodAt.extend (hX : IsGenExt N N' P R G) (hK : Model N θ K) (hR : Rich O K)
    (hK' : Model N' θ' K') (hKK : ∀ x ∈ items O, x ∈ K → x ∈ K')
    (hδ : Model.height N' K' = Model.height N K)
    (hPK : P ∈ K) (hRK : R ∈ K)
    (htab : ∀ C ∈ K', C ⊆ items O → ∃ E ∈ K, IsTable P R G (items O) C E)
    (href : Reflects K P R G) (hZ : Z ⊆ N) (he : e ∈ N) (hh : h ∈ N)
    (hgood : GoodAt K Z O e h (Model.height N K)) : GoodAt K' Z O e h (Model.height N' K') := by
  have hO := hK.trans hR.base
  have hKN := hK.elem.1
  have hδN : Model.height N K ∈ N := trans aleph1In_mem hK.height_mem
  refine goodAt_of_forall hK' fun C hC hCe z hz hc ↦ ?_
  rw [hδ] at hc ⊢
  obtain ⟨E, hEK, hT⟩ := htab C hC hCe.subset
  obtain ⟨Y, h1, s, h4, h2, h3⟩ := exists_shows_of_forall hX (hK.trans hEK) hT
    (shown_mem hO hKN he hh hδN (hZ hz)) fun p hp ↦ by
      obtain ⟨p', hp', hpp, q, hqK, hq, hpq, h1⟩ := href p hp
      have hp'P := hX.subset p' hp'
      have hQ : Near K P R (ZFSet.sep (fun r ↦ ZFSet.pair r q ∈ R) P) p' :=
        ⟨hK.sep hPK (R := fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) (by bounded) [q, R]
          (by simp [hqK, hRK]) fun _ _ ↦ Iff.rfl, ZFSet.sep_subset,
          ZFSet.mem_sep.mpr ⟨hp'P, hpq⟩, fun r hr t ht htr ↦ ZFSet.mem_sep.mpr ⟨ht,
            hX.le_trans t ht r (ZFSet.mem_sep.mp hr).1 q hq htr (ZFSet.mem_sep.mp hr).2⟩,
          fun r hr hrK ↦ h1 r (ZFSet.mem_sep.mp hr).1 hrK (ZFSet.mem_sep.mp hr).2⟩
      obtain ⟨r, hr, hrp, s, Y, h2, h3, h4, h5, h6⟩ :=
        exists_shows_ext hX hK hR hPK hRK hEK hgood hCe hT hp' hQ hz hc
      exact ⟨r, hr, hX.le_trans r hr p' hp'P p (hX.subset p hp) hrp hpp, _,
        mem_shown.mpr ⟨h3, h4, h2, h6⟩, h5⟩
  exact ⟨Y, h1, s, hKK _ h4 h2, h3⟩

/-- Posets with a countable dense set in the submodel. -/
theorem reflects_of_dense (hX : IsGenExt N N' P R G) (hK : Model N θ K) {D : ZFSet.{u}} (hD : D ∈ K)
    (hDc : IsCountableIn N D) (hDd : ∀ p ∈ P, ∃ q ∈ D, q ∈ P ∧ ZFSet.pair q p ∈ R) :
    Reflects K P R G := by
  intro p hp
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hDN := hK.trans hD
  have hpP := hX.subset p hp
  obtain ⟨q, hq, hqp, hqD⟩ := hX.meets_below (Φ := fun q ↦ q ∈ D) (by tvdef) hp fun q hq _ ↦
    let ⟨r, hr, hrP, hrq⟩ := hDd q hq; ⟨r, hrP, hrq, hr⟩
  have hqP := hX.subset q hq
  exact ⟨q, hq, hqp, q, hK.countable_subset hD hDc hqD, hqP, hX.le_refl q hqP, fun r hr _ hrq ↦
    ⟨r, hr, hrq, hX.le_refl r hr⟩⟩

/-- The part of a finite partial function in the submodel belongs to the submodel, and the function
is compatible with each stronger one in the submodel. -/
theorem cohen_part (hK : Model N θ K) {x : ZFSet.{u}} (hx : x ∈ K) (hp : p ∈ cohen N) :
    ZFSet.sep (· ∈ K) p ∈ K ∧ ZFSet.sep (· ∈ K) p ∈ cohen N ∧
      ∀ r ∈ cohen N, r ∈ K → ZFSet.sep (· ∈ K) p ⊆ r → p ∪ r ∈ cohen N := by
  obtain ⟨h1, h2, h3⟩ := mem_cohen.mp hp
  have hωK := hK.countable_subset (hK.omega_mem hx) isCountableIn_omega
  have h0 : (∅ : ZFSet.{u}) ∈ K := hωK ZFSet.omega_zero
  have h10 : ({∅} : ZFSet.{u}) ∈ K := hK.finite_mem hx (by simp) fun y hy ↦
    ZFSet.mem_singleton.mp hy ▸ h0
  refine ⟨hK.finite_mem hx (h1.subset fun z hz ↦ (ZFSet.mem_sep.mp hz).1)
    fun z hz ↦ (ZFSet.mem_sep.mp hz).2, mem_cohen.mpr ⟨h1.subset fun z hz ↦
      (ZFSet.mem_sep.mp hz).1, fun z hz ↦ h2 (ZFSet.mem_sep.mp hz).1, fun ξ h h' ↦
        h3 ξ (ZFSet.mem_sep.mp h).1 (ZFSet.mem_sep.mp h').1⟩, fun r hr hrK hqr ↦ ?_⟩
  obtain ⟨h4, h5, h6⟩ := mem_cohen.mp hr
  have hrs := hK.countable_subset hrK (CccPrecaliber.isCountableIn_of_finite (hK.trans hrK) h4)
  have key {ξ i j : ZFSet.{u}} (hi : i ∈ K) (h : ZFSet.pair ξ i ∈ p) (h' : ZFSet.pair ξ j ∈ r) :
      ZFSet.pair ξ i ∈ r :=
    hqr (ZFSet.mem_sep.mpr ⟨h, hK.pair (hK.unpair (hrs h')).1 hi⟩)
  refine mem_cohen.mpr ⟨(h1.union h4).subset fun z hz ↦ ZFSet.mem_union.mp hz, fun z hz ↦
    (ZFSet.mem_union.mp hz).elim (h2 ·) (h5 ·), fun ξ h h' ↦ ?_⟩
  rcases ZFSet.mem_union.mp h with h | h <;> rcases ZFSet.mem_union.mp h' with h' | h'
  exacts [h3 ξ h h', h6 ξ (key h0 h h') h', h6 ξ h (key h10 h' h), h6 ξ h h']

/-- The poset of finite partial functions from `ω₁` to `2`: the restriction of a condition to the
height of the submodel is a reflection. -/
theorem reflects_cohen (hX : IsGenExt N N' (cohen N) (cohenLe N) G) (hK : Model N θ K)
    {x : ZFSet.{u}} (hx : x ∈ K) : Reflects K (cohen N) (cohenLe N) G := by
  intro p hp
  have hpc := hX.subset p hp
  obtain ⟨hqK, hqc, h1⟩ := cohen_part hK hx hpc
  refine ⟨p, hp, hX.le_refl p hpc, _, hqK, hqc, pair_mem_cohenLe.mpr ⟨hpc, hqc,
    ZFSet.sep_subset⟩, fun r hr hrK hrq ↦ ?_⟩
  have hpr := h1 r hr hrK (pair_mem_cohenLe.mp hrq).2.2
  exact ⟨_, hpr, pair_mem_cohenLe.mpr ⟨hpr, hpc, fun z hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩,
    pair_mem_cohenLe.mpr ⟨hpr, hr, fun z hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩⟩

/-- Reflections are transported from a copy of a poset. -/
theorem Reflects.of_copy (hX : IsGenExt N N' P R G) (hK : Model N θ K) (hP : P ∈ K)
    {L c : ZFSet.{u}} (hQ : Q ∈ K) (hc : c ∈ K) (ht : ∀ ξ ∈ P, ∃ q ∈ Q, ZFSet.pair ξ q ∈ c)
    (hs : ∀ q ∈ Q, ∃ ξ ∈ P, ZFSet.pair ξ q ∈ c)
    (hle : ∀ ξ ∈ P, ∀ η ∈ P, ∀ p ∈ Q, ∀ q ∈ Q, ZFSet.pair ξ p ∈ c → ZFSet.pair η q ∈ c →
      (ZFSet.pair ξ η ∈ R ↔ ZFSet.pair p q ∈ L))
    (h : Reflects K Q L {q | q ∈ Q ∧ ∃ ξ ∈ G, ZFSet.pair ξ q ∈ c}) : Reflects K P R G := by
  intro p hp
  have hpP := hX.subset p hp
  obtain ⟨p₁, hp₁, h1⟩ := ht p hpP
  obtain ⟨p₂, ⟨hp₂, p', hp', h2⟩, h3, q₁, hq₁K, hq₁, h4, h5⟩ := h p₁ ⟨hp₁, p, hp, h1⟩
  have hp'P := hX.subset p' hp'
  obtain ⟨q, hqK, hq, h6⟩ := hK.witness hP (P := fun ξ ↦ ZFSet.pair ξ q₁ ∈ c)
    (R := fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) (by bounded) [q₁, c] (by simp [hq₁K, hc])
      (fun _ _ ↦ Iff.rfl) (hs q₁ hq₁)
  refine ⟨p', hp', (hle _ hp'P _ hpP _ hp₂ _ hp₁ h2 h1).mpr h3, q, hqK, hq,
    (hle _ hp'P _ hq _ hp₂ _ hq₁ h2 h6).mpr h4, fun r hr hrK hrq ↦ ?_⟩
  obtain ⟨r₁, hr₁K, hr₁, h7⟩ := hK.witness hQ (P := fun q ↦ ZFSet.pair r q ∈ c)
    (R := fun ρ ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2) (by bounded) [r, c] (by simp [hrK, hc])
      (fun _ _ ↦ Iff.rfl) (ht r hr)
  obtain ⟨t₁, ht₁, h8, h9⟩ := h5 r₁ hr₁ hr₁K ((hle _ hr _ hq _ hr₁ _ hq₁ h7 h6).mp hrq)
  obtain ⟨t, htP, h10⟩ := hs t₁ ht₁
  exact ⟨t, htP, (hle _ htP _ hp'P _ ht₁ _ hp₂ h10 h2).mpr h8,
    (hle _ htP _ hr _ ht₁ _ hr₁ h10 h7).mpr h9⟩

end TopologyByExample.GoodnessModels
