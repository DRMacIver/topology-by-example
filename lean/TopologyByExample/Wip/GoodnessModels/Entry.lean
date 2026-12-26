/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.NewBranch
public import TopologyByExample.Wip.GoodnessModels.Stages
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.GoodnessModels.Bounded

/-!
# The first good submodel

Let `K` be a countable elementary submodel of the ground model with height `δ`, and consider a set
of numbers at `δ` which is given by the generic function of a stage `a` of a finite-support
iteration. Two situations are considered.

* The stage `a` belongs to `K`. Then the extension of `K` at the stage after `a` is good.
* The stage `a` does not belong to `K` and lies above all members of `K` below a limit `α` in `K`.
  Then the extension of `K` at the stage `α` is good.

In both cases a condition `p` mentions the numbers of only finitely many predecessors of `δ`. Let
`H` be the set of these predecessors. A labelled set of the submodel has a member in the submodel
whose patterns miss `H`, and by a further extension of the patterns one can find the least numbers
of their elements. These are finitely many numbers which `p` does not mention, and a stronger
condition puts all of them into the set of numbers at `δ`.

* `exists_candidate`: the search in the submodel;
* `exists_shows_of_decides`: the final density argument;
* `BookBase.goodAt_new`: the case `a ∈ K`;
* `BookBase.goodAt_sup`: the case `a ∉ K`;
* `mem_dataSet_of_decides`: the data along a branch;
* `BookBase.goodAt_branch_new`, `BookBase.goodAt_branch_sup`: the two cases for a branch.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Set

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit Forcing.Book IndependentSplitting

section General

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
variable {G : Set ZFSet.{u}} {C E H K O P Q R e h h' p z δ θ : ZFSet.{u}}

theorem Shows.mono {y : ZFSet.{u}} (hy : Shows O e h δ y)
    (hh : ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair δ n ∈ h → ZFSet.pair δ n ∈ h') : Shows O e h' δ y :=
  let ⟨k, hk, t, ht, h1, η, h2, h3, n, hn, h4, h5, h6⟩ := hy
  ⟨k, hk, t, ht, h1, η, h2, h3, n, hn, h4, hh n hn h5, h6⟩

/-- Let the set `Q` of conditions in the submodel contain a condition `p` which allows members of a
section without points in `H`. Then some condition of `Q` in the submodel puts into the section a
member of the submodel whose patterns show a hit as soon as finitely many numbers of predecessors
outside `H` belong to the set of numbers at the height of the submodel. -/
theorem exists_candidate (hK : Model N θ K) (hR : Rich (aleph1In N) K)
    (he : IsIndexing (aleph1In N) e) (hEK : E ∈ K)
    (hgrow : ∀ q ∈ P, ∀ s Y, ZFSet.pair q (ZFSet.pair s Y) ∈ E → ∀ H ∈ fins (aleph1In N),
      ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ ∃ Y', ZFSet.pair s Y' ∈ items (aleph1In N) ∧
        ZFSet.pair r (ZFSet.pair s Y') ∈ E ∧ ∀ y' ∈ Y', ∃ y ∈ Y, Grows (aleph1In N) H y' y)
    (hQK : Q ∈ K) (hQP : Q ⊆ P) (hp : p ∈ Q)
    (hdown : ∀ q ∈ Q, ∀ r ∈ P, ZFSet.pair r q ∈ R → r ∈ Q)
    (hδ : δ = Model.height N K) (hH : H ∈ fins δ)
    (hc : ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ∃ s Y, StemOf z s ∧ ZFSet.pair s Y ∈ items (aleph1In N) ∧
      ZFSet.pair r (ZFSet.pair s Y) ∈ E ∧ ∀ y ∈ Y, Misses (aleph1In N) H y) :
    ∃ t ∈ Q, t ∈ K ∧ ∃ s Y, StemOf z s ∧ ZFSet.pair s Y ∈ items (aleph1In N) ∧
      ZFSet.pair s Y ∈ K ∧ ZFSet.pair t (ZFSet.pair s Y) ∈ E ∧ ∃ A : Set ZFSet.{u}, A.Finite ∧
        (∀ η ∈ A, η ∈ δ ∧ η ∉ H) ∧ ∀ h, (∀ η ∈ A, ZFSet.pair δ (zfNat (idx e δ η)) ∈ h) →
          ∀ y ∈ Y, Shows (aleph1In N) e h δ y := by
  subst hδ
  set O := aleph1In N with hO
  set δ := Model.height N K with hδ'
  have hδ : δ ∈ O := hK.height_mem
  have hδO : δ ⊆ O := fun x hx ↦ (ZFSet.mem_inter.mp hx).2
  let B := ZFSet.sep (fun v ↦ ∃ q ∈ Q, ZFSet.pair q v ∈ E) (items O)
  have hB : B ∈ K := hK.sep hR.items (R := fun ρ ↦ ∃ q ∈ ρ 1, ZFSet.pair q (ρ 0) ∈ ρ 2)
    (by bounded) [Q, E] (by simp [hQK, hEK]) fun _ _ ↦ Iff.rfl
  have hHK := fins_height_subset hK hQK hH
  obtain ⟨Y, hY, hYz, hYH⟩ := exists_misses_mem (z := z) hK hR hB ZFSet.sep_subset hHK (by
    obtain ⟨r, hr, hrp, s, Y, hs, h1, h2, h3⟩ := hc
    exact ⟨Y, mem_zsect.mpr ⟨s, hs, ZFSet.mem_sep.mpr ⟨h1, r, hdown p hp r hr hrp, h2⟩⟩, h3⟩)
  obtain ⟨s, hs, hsY⟩ := mem_zsect.mp hYz
  obtain ⟨hsO, hsQ⟩ := ZFSet.mem_sep.mp hsY
  have hsK := hs.mem hK hY
  have hfin {Y s : ZFSet.{u}} (h : ZFSet.pair s Y ∈ items O) :=
    mem_fins.mp (ZFSet.pair_mem_prod.mp h).2
  obtain ⟨q, hqK, hq, hqE⟩ := hK.witness hQK (P := fun q ↦ ZFSet.pair q (ZFSet.pair s Y) ∈ E)
    (R := fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) (by bounded) [ZFSet.pair s Y, E]
      (by simp [hK.pair hsK hY, hEK]) (fun _ _ ↦ Iff.rfl) hsQ
  -- a bound for the numbers of the elements
  have hbd : ∃ m : ℕ, ∀ k t, ZFSet.pair k t ∈ Y → ∀ x ∈ t, idx e δ x ≤ m := by
    have h1 : (⋃ y ∈ {y | y ∈ Y}, {n | ∃ k t, y = ZFSet.pair k t ∧ ∃ x ∈ t, idx e δ x = n}).Finite
        := (hfin hsO).2.biUnion fun y hy ↦ by
      obtain ⟨k, hk, t, ht, rfl, -⟩ := hYH y hy
      refine ((mem_fins.mp ht).2.image (idx e δ)).subset ?_
      rintro n ⟨k', t', h1, x, hx, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact ⟨x, hx, rfl⟩
    obtain ⟨m, hm⟩ := h1.bddAbove
    exact ⟨m, fun k t hkt x hx ↦ hm (mem_biUnion hkt ⟨k, t, rfl, x, hx, rfl⟩)⟩
  obtain ⟨m, hm⟩ := hbd
  let H' := ZFSet.sep (fun η ↦ idx e δ η < m + 1) δ
  have hH'm {η : ZFSet.{u}} : η ∈ H' ↔ η ∈ δ ∧ idx e δ η < m + 1 := ZFSet.mem_sep
  have hH'f : {η | η ∈ H'}.Finite := (he.finite_lt hδ (m + 1)).subset fun η hη ↦ hH'm.mp hη
  have hH' : H' ∈ fins δ := mem_fins.mpr ⟨ZFSet.sep_subset, hH'f⟩
  have hH'K := fins_height_subset hK hQK hH'
  have hpar : ∀ x ∈ [E, s, Y, fins (patterns O), fins O, H'], x ∈ K := by
    simp [hEK, hsK, hY, hR.sets, hR.fins, hH'K]
  obtain ⟨t, htK, ht, htY⟩ := hK.witness hQK
    (P := fun t ↦ ∃ Y' ∈ fins (patterns O), ZFSet.pair t (ZFSet.pair s Y') ∈ E ∧
      ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H' y' y)
    (R := fun ρ ↦ ∃ Y' ∈ ρ 4, ZFSet.pair (ρ 0) (ZFSet.pair (ρ 2) Y') ∈ ρ 1 ∧ ∀ y' ∈ Y', ∃ y ∈ ρ 3,
      ∃ k ∈ ρ 5, ∃ a ∈ ρ 5, ∃ k' ∈ ρ 5, ∃ a' ∈ ρ 5, y = ZFSet.pair k a ∧ y' = ZFSet.pair k' a' ∧
        k' = k ∪ ρ 6 ∧ ∀ x ∈ k, x ∈ a' ↔ x ∈ a) (by bounded) _ hpar (fun _ _ ↦ Iff.rfl) (by
      obtain ⟨r, hr, hrq, Y', h1, h2, h3⟩ := hgrow q (hQP hq) s Y hqE H'
        (mem_fins.mpr ⟨fun x hx ↦ hδO ((mem_fins.mp hH').1 hx), hH'f⟩)
      exact ⟨r, hdown q hq r hr hrq, Y', (ZFSet.pair_mem_prod.mp h1).2, h2, h3⟩)
  obtain ⟨Y', hY'K, hY', htE, hg⟩ := hK.witness hR.sets
    (P := fun Y' ↦ ZFSet.pair t (ZFSet.pair s Y') ∈ E ∧ ∀ y' ∈ Y', ∃ y ∈ Y, Grows O H' y' y)
    (R := fun ρ ↦ ZFSet.pair (ρ 7) (ZFSet.pair (ρ 2) (ρ 0)) ∈ ρ 1 ∧ ∀ y' ∈ ρ 0, ∃ y ∈ ρ 3,
      ∃ k ∈ ρ 5, ∃ a ∈ ρ 5, ∃ k' ∈ ρ 5, ∃ a' ∈ ρ 5, y = ZFSet.pair k a ∧ y' = ZFSet.pair k' a' ∧
        k' = k ∪ ρ 6 ∧ ∀ x ∈ k, x ∈ a' ↔ x ∈ a) (by bounded)
    [E, s, Y, fins (patterns O), fins O, H', t] 
      (by simp [hEK, hsK, hY, hR.sets, hR.fins, hH'K, htK]) (fun _ _ ↦ Iff.rfl) htY
  refine ⟨t, ht, htK, s, Y', hs, ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp hsO).1, hY'⟩,
    hK.pair hsK hY'K, htE, {η | η ∈ H' ∧ η ∉ H}, hH'f.subset fun η hη ↦ hη.1,
      fun η hη ↦ ⟨(hH'm.mp hη.1).1, hη.2⟩, fun h hh y' hy' ↦ ?_⟩
  obtain ⟨y, hy, k, hk, a, ha, k', hk', a', ha', rfl, rfl, rfl, h1⟩ := hg y' hy'
  obtain ⟨k₁, -, a₁, -, h2, h3, x, hxa, hxk⟩ := hYH _ hy
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
  have hyK := hK.countable_subset hY (CccPrecaliber.isCountableIn_of_finite (hK.trans hY)
    (hfin hsO).2) hy
  have hkK := (hK.unpair hyK).1
  have hkδ {x : ZFSet.{u}} (hx : x ∈ k) : x ∈ δ := ZFSet.mem_inter.mpr
    ⟨hK.countable_subset hkK (CccPrecaliber.isCountableIn_of_finite (hK.trans hkK)
      (mem_fins.mp hk).2) hx, (mem_fins.mp hk).1 hx⟩
  have hxa' := (h1 x hxk).mpr hxa
  -- the element with the least number
  obtain ⟨η, ⟨hηa, hηδ⟩, hmin⟩ := exists_min_image {η | η ∈ a' ∧ η ∈ δ} (idx e δ)
    ((mem_fins.mp ha').2.subset fun η hη ↦ hη.1) ⟨x, hxa', hkδ hxk⟩
  have hηm : idx e δ η < m + 1 :=
    Nat.lt_succ_of_le ((hmin x ⟨hxa', hkδ hxk⟩).trans (hm _ _ hy x hxa))
  refine ⟨_, hk', a', ha', rfl, (hitsAt_iff he hδ).mpr ⟨η, hηa, hηδ, hh η ⟨hH'm.mpr ⟨hηδ, hηm⟩,
    fun h4 ↦ ?_⟩, fun ζ _ hζ hlt ↦ ⟨ZFSet.mem_union.mpr (.inr (hH'm.mpr ⟨hζ, hlt.trans hηm⟩)),
      fun h4 ↦ (hmin ζ ⟨h4, hζ⟩).not_gt hlt⟩⟩⟩
  obtain ⟨h5, h6⟩ := h3 η h4
  exact h6 ((h1 η h5).mp hηa)

theorem definable_mem_shown (hO : O ∈ N) (hK : K ∈ N) (he : e ∈ N) (hδ : δ ∈ N) (hz : z ∈ N) :
    Definable2 N (fun h v ↦ v ∈ shown K O e h δ z) := by
  have hF := fins_mem hO
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hS := fins_mem hω
  have hYs : fins (patterns O) ∈ N := fins_mem (pairSep_mem (by tvdef) hF hF)
  have hI : items O ∈ N := prod_mem (prod_mem hω hS) hYs
  have h1 : Definable2 N (fun h v ↦ v ∈ items O ∧ v ∈ K ∧ ∃ n ∈ ZFSet.omega.{u},
      ∃ a ∈ fins ZFSet.omega.{u}, ∃ Y ∈ fins (patterns O), v = ZFSet.pair (ZFSet.pair n a) Y ∧
        (∀ x ∈ ZFSet.omega.{u}, x ∈ a ↔ x ∈ z ∧ x ∈ n) ∧ ∀ y ∈ Y, Shows O e h δ y) := by
    unfold Shows HitsAt
    generalize fins (patterns O) = S, fins ZFSet.omega.{u} = S', fins O = F, items O = I at *
    tvdef
  exact h1.of_iff fun _ _ ↦ by simp only [shown, ZFSet.mem_sep]

/-- Let `Ψ r n` say that the condition `r` puts the number `n` into the set at `δ`. If below each
condition of the filter there is one which puts into the section an item of the submodel and into
the set at `δ` all numbers which are needed for a hit, then the section contains such an item. -/
theorem exists_shows_of_decides (hX : IsGenExt N N' P R G) (hO : O ∈ N) (hE : E ∈ N)
    (hT : IsTable P R G (items O) C E) (hK : K ∈ N) (he : e ∈ N) (hδ : δ ∈ O) (hz : z ∈ N)
    {Ψ : ZFSet.{u} → ZFSet.{u} → Prop} (hΨ : Definable2 N Ψ)
    (hΨh : ∀ r ∈ G, ∀ n ∈ ZFSet.omega.{u}, Ψ r n → ZFSet.pair δ n ∈ h)
    (H : ∀ p ∈ G, ∃ r ∈ P, ZFSet.pair r p ∈ R ∧ ∃ s Y, StemOf z s ∧ ZFSet.pair s Y ∈ items O ∧
      ZFSet.pair s Y ∈ K ∧ ZFSet.pair r (ZFSet.pair s Y) ∈ E ∧ ∃ A : Set ZFSet.{u}, A.Finite ∧
        (∀ n ∈ A, n ∈ ZFSet.omega.{u} ∧ Ψ r n) ∧ ∀ h, (∀ n ∈ A, ZFSet.pair δ n ∈ h) →
          ∀ y ∈ Y, Shows O e h δ y) :
    ∃ Y ∈ zsect C z, ∃ s, ZFSet.pair s Y ∈ items O ∧ ZFSet.pair s Y ∈ K ∧
      ∀ y ∈ Y, Shows O e h δ y := by
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hδN := trans hO hδ
  have h1 := definable_mem_shown hO hK he hδN hz
  have hI : items O ∈ N := prod_mem (prod_mem hω (fins_mem hω))
    (fins_mem (pairSep_mem (by have := fins_mem hO; tvdef) (fins_mem hO) (fins_mem hO)))
  have hU : fins (ZFSet.prod O ZFSet.omega) ∈ N := fins_mem (prod_mem hO hω)
  let Φ (r : ZFSet.{u}) : Prop := ∃ u ∈ fins (ZFSet.prod O ZFSet.omega), ∃ v ∈ items O,
    v ∈ shown K O e u δ z ∧ ZFSet.pair r v ∈ E ∧ ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair δ n ∈ u → Ψ r n
  have hΦ : Definable1 N Φ := by
    change Definable1 N fun r ↦ ∃ u ∈ fins (ZFSet.prod O ZFSet.omega), ∃ v ∈ items O,
      v ∈ shown K O e u δ z ∧ ZFSet.pair r v ∈ E ∧
        ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair δ n ∈ u → Ψ r n
    generalize fins (ZFSet.prod O ZFSet.omega) = U, items O = I at *
    tvdef [h1, hΨ]
  obtain ⟨p, hp, h2⟩ := hX.meets_dense (Φ := fun p ↦ Φ p ∨ ∀ r ∈ P, ZFSet.pair r p ∈ R → ¬Φ r)
    (by tvdef [hΦ]) fun q hq ↦ by
      by_cases h : ∃ r ∈ P, ZFSet.pair r q ∈ R ∧ Φ r
      · obtain ⟨r, hr, hrq, h⟩ := h
        exact ⟨r, hr, hrq, .inl h⟩
      · exact ⟨q, hq, hX.le_refl q hq, .inr fun r hr hrq h' ↦ h ⟨r, hr, hrq, h'⟩⟩
  obtain ⟨u, -, v, -, hv, hpv, h3⟩ := h2.resolve_right fun h2 ↦ by
    obtain ⟨r, hr, hrp, s, Y, hs, h3, h4, h5, A, hA, hAΨ, hAh⟩ := H p hp
    obtain ⟨u, hu, hum⟩ := exists_fin (prod_mem hO hω)
      (hA.image fun n ↦ ZFSet.pair δ n) fun x hx ↦ by
        obtain ⟨n, hn, rfl⟩ := hx
        exact ZFSet.pair_mem_prod.mpr ⟨hδ, (hAΨ n hn).1⟩
    refine h2 r hr hrp ⟨u, fins_eq (N := N) (prod_mem hO hω) ▸ hu, _, h3, mem_shown.mpr
      ⟨h3, h4, hs, hAh u fun n hn ↦ (hum _).mpr ⟨n, hn, rfl⟩⟩, h5, fun n _ hn ↦ ?_⟩
    obtain ⟨n', hn', h6⟩ := (hum _).mp hn
    exact (ZFSet.pair_inj.mp h6).2 ▸ (hAΨ n' hn').2
  obtain ⟨s, -, Y, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hv)
  obtain ⟨h4, h5, h6, h7⟩ := mem_shown.mp hv
  exact ⟨Y, mem_zsect.mpr ⟨s, h6, (hT.mem_iff _ h4).mpr ⟨p, hp, hpv⟩⟩, s, h4, h5, fun y hy ↦
    (h7 y hy).mono fun n hn h8 ↦ hΨh p hp n hn (h3 n hn h8)⟩

end General

section Stages

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {Z : Set ZFSet.{u}}
variable {I K a c d e h j n p q r s w x z α β γ δ ζ θ ξ : ZFSet.{u}}

/-- The condition `r` gives the generic function of stage `a` the value `j` at the place
`(δ, n)`. -/
def Decides (M : CTM.{u}) (d c a j δ r n : ZFSet.{u}) : Prop :=
  ∃ w ∈ aleph1In M.carrier, ∃ q ∈ cohen M.carrier, ZFSet.pair a w ∈ r ∧ ZFSet.pair w q ∈ c ∧
    ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.pair δ n) ξ ∈ d ∧ ZFSet.pair ξ j ∈ q

theorem definable_decides {N : Set ZFSet.{u}} [TransitiveModel N] (hN : M.carrier ⊆ N)
    (hd : d ∈ N) (hc : c ∈ N) (ha : a ∈ N) (hj : j ∈ N) (hδ : δ ∈ N) :
    Definable2 N (Decides M d c a j δ) := by
  have h1 := hN (aleph1In_mem (M := M.carrier))
  have h2 := hN (cohen_mem (N := M.carrier))
  unfold Decides
  generalize aleph1In M.carrier = O, cohen M.carrier = Q at *
  tvdef

/-- Along a branch with level `a` at `δ` a suitable value of the generic function of stage `a` puts
a number into the set of data at `δ`. -/
theorem mem_dataSet_of_decides (hG : IsGeneric (B.poset B.index_top) G) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c) (ha : a ∈ aleph2In M.carrier) (hg : B.Good a) (hC : CohenAt B c ha)
    {r' : ZFSet.{u}} (hδ : δ ∈ aleph1In M.carrier)
    (hl : IsLevel M (gs (G := G) B.index_top) a (s ∩ δ) (r' ∩ δ)) (hj : j = {∅} ↔ δ ∉ s)
    (hr : r ∈ G) (hn : n ∈ ZFSet.omega.{u}) (h : Decides M d c a j δ r n) :
    ZFSet.pair δ n ∈ dataSet M d c (gs (G := G) B.index_top) s r' := by
  obtain ⟨w, -, q, hq, h1, h2, ξ, -, h3, h4⟩ := h
  obtain rfl := (hd.pair_iff hδ (natural_mem_slot hn)).mp h3
  refine (isDataSet_dataSet δ hδ n hn).mpr ?_
  rw [dataAt_iff hG B.index_top ha hl, bitAt_iff_of_mem hG hd ha hg hc hC hδ hn hr h1 hq h2 h4, hj]
  tauto

/-- The places of the height of a submodel do not belong to the submodel. -/
theorem place_notMem (hK : Model M.carrier θ K) (hd : IsBlocks M.carrier d) (hdK : d ∈ K)
    (hn : n ∈ ZFSet.omega.{u}) : place d (Model.height M.carrier K) n ∉ K := fun h ↦ by
  have hδ := hK.height_mem
  have hpl := (hd.pair_iff hδ (natural_mem_slot hn) (ξ := place d _ n)).mpr rfl
  obtain ⟨x, hx, hxd, γ, hγ, m, hm, rfl⟩ := hK.witness hdK
    (P := fun x ↦ ∃ γ ∈ aleph1In M.carrier, ∃ m ∈ ZFSet.omega.{u},
      x = ZFSet.pair (ZFSet.pair γ m) (place d (Model.height M.carrier K) n))
    (R := fun ρ ↦ ∃ γ ∈ ρ 1, ∃ m ∈ ρ 2, ρ 0 = ZFSet.pair (ZFSet.pair γ m) (ρ 3)) (by bounded)
    [aleph1In M.carrier, ZFSet.omega, place d (Model.height M.carrier K) n]
    (by simp [hK.aleph1 hdK, hK.omega_mem hdK, h]) (fun _ _ ↦ Iff.rfl) ⟨_, hpl, _, hδ, n, hn, rfl⟩
  have h1 := (hd.place_inj hγ hδ (natural_mem_slot hm) (natural_mem_slot hn)
    ((hd.pair_iff hγ (natural_mem_slot hm)).mp hxd).symm).1
  have h2 := (hK.unpair (hK.unpair hx).1).1
  rw [h1] at h2
  exact ZFSet.mem_irrefl _ (ZFSet.mem_inter.mpr ⟨h2, hδ⟩)

/-- The predecessors of `δ` whose numbers are mentioned by the finite function `q`. -/
noncomputable def mentioned (e d q δ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun η ↦ ∃ i, ZFSet.pair (place d δ (zfNat (idx e δ η))) i ∈ q) δ

theorem mentioned_mem (hi : IsIndexing (aleph1In M.carrier) e) (hd : IsBlocks M.carrier d)
    (hq : q ∈ cohen M.carrier) (hδ : δ ∈ aleph1In M.carrier) : mentioned e d q δ ∈ fins δ := by
  refine mem_fins.mpr ⟨ZFSet.sep_subset, Set.Finite.of_finite_image
    (f := fun η ↦ place d δ (zfNat (idx e δ η))) ((finite_dom_cohen hq).subset ?_) ?_⟩
  · rintro _ ⟨η, hη, rfl⟩
    exact (ZFSet.mem_sep.mp hη).2
  · intro η hη ζ hζ h1
    have h2 := (hd.place_inj hδ hδ (natural_mem_slot (zfNat_mem_omega _))
      (natural_mem_slot (zfNat_mem_omega _)) h1).2
    exact hi.idx_injective hδ (ZFSet.mem_sep.mp hη).1 (ZFSet.mem_sep.mp hζ).1 (zfNat_injective h2)

/-- A finite function can be extended at the places which it does not mention. -/
theorem exists_code (hd : IsBlocks M.carrier d) (hc : IsCohenCode M c)
    (hq : q ∈ cohen M.carrier) (hδ : δ ∈ aleph1In M.carrier) (hj : j ∈ two) {A : Set ZFSet.{u}}
    (hA : A.Finite)
    (hAq : ∀ η ∈ A, ∀ i, ZFSet.pair (place d δ (zfNat (idx e δ η))) i ∉ q) :
    ∃ w ∈ aleph1In M.carrier, ∃ k ∈ cohen M.carrier, ZFSet.pair w k ∈ c ∧ q ⊆ k ∧
      ∀ r, ZFSet.pair a w ∈ r → ∀ η ∈ A, Decides M d c a j δ r (zfNat (idx e δ η)) := by
  have hs (η : ZFSet.{u}) := natural_mem_slot (zfNat_mem_omega.{u} (idx e δ η))
  obtain ⟨k, hk, hqk, hkA⟩ := exists_cohen_extend hq hj
    (hA.image fun η ↦ place d δ (zfNat (idx e δ η)))
      (fun ξ ⟨η, _, h⟩ ↦ h ▸ hd.place_mem hδ (hs η)) fun ξ ⟨η, hη, h⟩ ↦ h ▸ hAq η hη
  obtain ⟨w, hw, hwk⟩ := hc.surj k hk
  exact ⟨w, hw, k, hk, hwk, hqk, fun r hr η hη ↦ ⟨w, hw, k, hk, hr, hwk, _,
    hd.place_mem hδ (hs η), (hd.pair_iff hδ (hs η)).mpr rfl, hkA _ ⟨η, hη, rfl⟩⟩⟩

/-- **The new stage belongs to the submodel.** The extension at the stage after `a` is good, if the
set of numbers at the height of the submodel is given by the generic function of stage `a`. -/
theorem BookBase.goodAt_new (h' : BookBase B θ K (items (aleph1In M.carrier)))
    (hG : IsGeneric (B.poset B.index_top) G) (hR : Rich (aleph1In M.carrier) K)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier) (hd : IsBlocks M.carrier d)
    (hdK : d ∈ K) (hc : IsCohenCode M c) (hcK : c ∈ K) (hQK : cohen M.carrier ∈ K)
    (ha : a ∈ aleph2In M.carrier) (haK : a ∈ K) (haK' : insert a a ∈ K) (hg : B.Good a)
    (hC : CohenAt B c ha) (hZ : Z ⊆ St hG (B.index_lt ha)) (hj : j ∈ two)
    (hdata : ∀ r ∈ G, ∀ n ∈ ZFSet.omega.{u},
      Decides M d c a j (Model.height M.carrier K) r n →
        ZFSet.pair (Model.height M.carrier K) n ∈ h) :
    GoodAt (subSt G K (B.index_succ ha)) Z (aleph1In M.carrier) e h
      (Model.height M.carrier K) := by
  have hl := B.index_lt ha
  have hs' := B.index_succ ha
  have hs : a ⊆ insert a a := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hN := ground_subset hG hl
  have hgl := res_gen hG hl
  have hgi := res_gen hG hs'
  have hX := isGenExt_quot hG hl hs' hs
  have hm := h'.model_st hG hl haK
  have hK := h'.model
  have hS {x : ZFSet.{u}} (hx : x ∈ K) := h'.sub_st hG hl haK hx
  have hδ := hK.height_mem
  have h1 := aleph1_st hG hl
  have hht := h'.height_st hG hl haK
  have hjM : j ∈ M.carrier := (mem_two.mp hj).elim (· ▸ empty_mem _) (· ▸ one_mem _)
  have hP := h'.quot_mem_st hG hl haK hs' haK'
  have hOK := hS (h'.order_mem hs' haK')
  refine goodAt_of_forall (h'.model_st hG hs' haK') fun C hCK hCe z hz hcl ↦ ?_
  obtain ⟨E, hEK, hT⟩ := h'.exists_table_mem hG hs' haK' hCK
  have hTq := hT (quot G hl (insert a a)) ZFSet.sep_subset
  obtain ⟨E', hE', hsub, hmono, hgrow, hcl'⟩ := exists_table_grow hX hm (h'.rich_st hG hl haK hR)
    hP hOK (hS hEK) hCe hTq
  obtain ⟨Y, h2, s, h3, h4, h5⟩ := exists_shows_of_decides (K := K) hX (hN aleph1In_mem)
    (hN (hK.trans hEK)) hTq (hN hK.elem.1) (hN he) hδ (hZ hz)
    (definable_decides hN (hN hd.mem) (hN hc.mem) (hN (B.index_mem hl)) (hN hjM)
      (hN (trans aleph1In_mem hδ))) (fun r hr ↦ hdata r hr.1) fun p₁ hp₁ ↦ by
    obtain ⟨p, hp, hap, hpp⟩ := exists_top ha hgi hp₁
    obtain ⟨hw, hpw⟩ := dom_apply hs' hp.2 hap
    obtain ⟨q, hq, hwq⟩ := hc.total _ hw
    -- the part of `p` in the submodel
    obtain ⟨hq'K, hq', hqu⟩ := cohen_part hK hdK hq
    obtain ⟨v, hvK, hv, hvq⟩ := hK.witness (hK.aleph1 hdK)
      (P := fun v ↦ ZFSet.pair v (ZFSet.sep (· ∈ K) q) ∈ c)
      (R := fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) (by bounded) [ZFSet.sep (· ∈ K) q, c]
        (List.forall_mem_cons.mpr ⟨hq'K, by simp [hcK]⟩) (fun _ _ ↦ Iff.rfl) (hc.surj _ hq')
    have h0 := empty_mem_fsDomain (B.index_mem hl)
    have hv' : insert (ZFSet.pair a v) ∅ ∈ fsDomain M.carrier (insert a a) :=
      (insert_le (B := B) ha h0 hv (empty_mem_fsDomain (B.index_mem hs')) (by
        rw [show restrict (∅ : ZFSet.{u}) a = ∅ from by ext; simp [mem_restrict]]
        exact (B.poset hl).le_refl _ h0) fun _ h ↦ by
          obtain ⟨y, hy⟩ := mem_dom.mp h
          exact (ZFSet.notMem_empty _ hy).elim).mem_left
    have hv'a : apply (insert (ZFSet.pair a v) ∅) a = v :=
      apply_eq hs' hv' (ZFSet.mem_insert _ _)
    have hv'd : a ∈ dom (insert (ZFSet.pair a v) ∅) := mem_dom.mpr ⟨v, ZFSet.mem_insert _ _⟩
    have hv'K : insert (ZFSet.pair a v) ∅ ∈ subSt G K hl := by
      refine hm.finite_mem (hS hvK) (by simp) fun x hx ↦ ?_
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact hm.pair (hS haK) (hS hvK)
      · exact (ZFSet.notMem_empty _ hx).elim
    have hpv : (B.poset hs').Le p (insert (ZFSet.pair a v) ∅) := by
      refine (le_iff hs').mpr ⟨hp.2, hv', fun b hb ↦ ?_, fun b hb _ ↦ ?_⟩ <;>
        obtain ⟨y, hy⟩ := mem_dom.mp hb <;> rcases ZFSet.mem_insert_iff.mp hy with hy | hy
      · exact (ZFSet.pair_inj.mp hy).1 ▸ hap
      · exact (ZFSet.notMem_empty _ hy).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy
        rw [hv'a]
        exact hC.nameMem (restrict_mem_domain hs' hl hs hp.2) hw hv hq hq' hwq hvq ZFSet.sep_subset
      · exact (ZFSet.notMem_empty _ hy).elim
    let Q := ZFSet.sep (fun r ↦ ZFSet.pair r (insert (ZFSet.pair a v) ∅) ∈
      fsIterLe M.carrier B.f (insert a a)) (quot G hl (insert a a))
    have hQ : Q ∈ subSt G K hl := hm.sep hP (R := fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2)
      (by bounded) [insert (ZFSet.pair a v) ∅, fsIterLe M.carrier B.f (insert a a)]
        (List.forall_mem_cons.mpr ⟨hv'K, by simp [hOK]⟩) fun _ _ ↦ Iff.rfl
    have hH := mentioned_mem hi hd hq hδ
    obtain ⟨t, htQ, htK, s, Y, h2, h3, h4, h5, A, hA, hAδ, hAs⟩ := exists_candidate
      (P := quot G hl (insert a a)) (R := fsIterLe M.carrier B.f (insert a a)) (z := z) (Q := Q)
      hm (h1.symm ▸ h'.rich_st hG hl haK hR) (h1.symm ▸ hi) hE' (h1.symm ▸ hgrow) hQ
        ZFSet.sep_subset (ZFSet.mem_sep.mpr ⟨hX.subset p hp, hpv⟩) (fun x hx r hr hrx ↦
          ZFSet.mem_sep.mpr ⟨hr, (B.poset hs').le_trans hrx (ZFSet.mem_sep.mp hx).2⟩) hht.symm hH
            (h1.symm ▸ hcl' p hp z _ (hcl _ hH))
    rw [h1] at h3 hAs
    obtain ⟨htP, htv⟩ := ZFSet.mem_sep.mp htQ
    obtain ⟨htd, htG⟩ := (mem_quot hG hl hs' hs).mp htP
    have htr := restrict_mem_domain hs' hl hs htd
    have htK' := h'.ground_st hG hl haK htK (h'.domain_mem hs' haK') htd
    have hat := ((le_iff hs').mp htv).2.2.1 hv'd
    obtain ⟨hy, hty⟩ := dom_apply hs' htd hat
    have hyK := (dom_subset_of_mem hK hs' htd htK' hat).2
    obtain ⟨k, hkK, hk, hyk⟩ := hK.witness hQK (P := fun k ↦ ZFSet.pair (apply t a) k ∈ c)
      (R := fun ρ ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2) (by bounded) [apply t a, c]
        (by simp [hyK, hcK]) (fun _ _ ↦ Iff.rfl) (hc.total _ hy)
    have hqk : ZFSet.sep (· ∈ K) q ⊆ k := by
      have h6 := rel_of_le ha hg hgl htv hv'd ⟨htG, htr⟩
      rw [hv'a] at h6
      exact (hC _ hgl _ hy _ hv _ hk _ hq' hyk hvq).mp h6
    have hkc := hK.countable_subset hkK (CccPrecaliber.isCountableIn_of_finite (hK.trans hkK)
      (mem_cohen.mp hk).1)
    obtain ⟨x, hx, k', hk', hxk, hkk, hxA⟩ := exists_code (a := a) (e := e) hd hc
      (hqu k hk hkK hqk) hδ hj hA fun η hη i hi ↦ by
        rcases ZFSet.mem_union.mp hi with hi | hi
        · exact (hAδ η hη).2 (ZFSet.mem_sep.mpr ⟨(hAδ η hη).1, i, hi⟩)
        · exact place_notMem hK hd hdK (zfNat_mem_omega _) (hK.unpair (hkc hi)).1
    obtain ⟨u, hu, hup, hut⟩ := hgl.directed (⟨(restrict_mem_res hs' hl hs hgi hp).1.1,
      restrict_mem_domain hs' hl hs hp.2⟩ : restrict p a ∈ B.res G a)
        (⟨htG, htr⟩ : restrict t a ∈ B.res G a)
    have hrp := insert_le ha hu.2 hx hp.2 hup fun _ _ ↦ hC.nameMem hu.2 hx hw hk' hq hxk hwq
      fun y hy ↦ hkk (ZFSet.mem_union.mpr (.inl hy))
    have hrt := insert_le ha hu.2 hx htd hut fun _ _ ↦ hC.nameMem hu.2 hx hy hk' hk hxk hyk
      fun y hy ↦ hkk (ZFSet.mem_union.mpr (.inr hy))
    have hrd := hrp.mem_left
    have hr : insert (ZFSet.pair a x) u ∈ quot G hl (insert a a) :=
      (mem_quot hG hl hs' hs).mpr ⟨hrd, (Book.restrict_insert B ha hu.2 hx hrd).symm ▸ hu.1⟩
    refine ⟨_, hr, (B.poset hs').le_trans hrp hpp, s, Y, h2, h3,
      h'.ground_st hG hl haK h4 hR.items h3, hsub _ (hmono t htP _ hr _ hrt h5),
        (fun η ↦ zfNat (idx e (Model.height M.carrier K) η)) '' A, hA.image _, ?_, fun g hg' ↦
          hAs g fun η hη ↦ hg' _ ⟨η, hη, rfl⟩⟩
    rintro _ ⟨η, hη, rfl⟩
    exact ⟨zfNat_mem_omega _, hxA _ (ZFSet.mem_insert _ _) η hη⟩
  exact ⟨Y, h2, s, h'.sub_st hG hs' haK' h4, h5⟩

/-- **The new stage does not belong to the submodel.** The extension at a limit `α` is good, if the
set of numbers at the height of the submodel is given by the generic function of a stage `a` below
`α` which lies above all members of the submodel below `α`. -/
theorem BookBase.goodAt_sup (h' : BookBase B θ K (items (aleph1In M.carrier)))
    (hG : IsGeneric (B.poset B.index_top) G) (hR : Rich (aleph1In M.carrier) K)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c) (hα : B.Index α) (hl : IsLim α) (hαK : α ∈ K) (hζ : ζ ∈ α)
    (hζK : ζ ∈ K) (hZ : Z ⊆ St hG (B.index_of_mem hα hζ)) (ha : a ∈ α) (haK : a ∉ K)
    (hsup : ∀ ξ ∈ α, ξ ∈ K → ξ ∈ a) (hC : CohenAt B c (B.index_subset hα ha)) (hj : j ∈ two)
    (hdata : ∀ r ∈ G, ∀ n ∈ ZFSet.omega.{u},
      Decides M d c a j (Model.height M.carrier K) r n →
        ZFSet.pair (Model.height M.carrier K) n ∈ h) :
    GoodAt (subSt G K hα) Z (aleph1In M.carrier) e h (Model.height M.carrier K) := by
  have hζ' := B.index_of_mem hα hζ
  have hζα := B.subset_of_mem hα hζ
  have ha' := B.index_of_mem hα ha
  have ha2 := B.index_subset hα ha
  have hN := ground_subset hG hζ'
  have hgα := res_gen hG hα
  have hX := isGenExt_quot hG hζ' hα hζα
  have hK := h'.model
  have hδ := hK.height_mem
  have hjM : j ∈ M.carrier := (mem_two.mp hj).elim (· ▸ empty_mem _) (· ▸ one_mem _)
  refine goodAt_of_forall (h'.model_st hG hα hαK) fun C hCK hCe z hz hcl ↦ ?_
  obtain ⟨E, hEK, hT⟩ := h'.exists_table_mem hG hα hαK hCK
  obtain ⟨Y, h2, s, h3, h4, h5⟩ := exists_shows_of_decides (K := K) hX (hN aleph1In_mem)
    (hN (hK.trans hEK)) (hT _ ZFSet.sep_subset) (hN hK.elem.1) (hN he) hδ (hZ hz)
    (definable_decides hN (hN hd.mem) (hN hc.mem) (hN (B.index_mem ha')) (hN hjM)
      (hN (trans aleph1In_mem hδ))) (fun r hr ↦ hdata r hr.1) fun p₁ hp₁ ↦ by
    -- a stronger condition with a value at `a`
    have hai := B.index_succ ha2
    have hsa : insert a a ⊆ α := fun z hz ↦ by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      exacts [ha, B.subset_of_mem hα ha hz]
    obtain ⟨p₂, hp₂, hap₂, -⟩ := exists_top ha2 (res_gen hG hai) (res_gen hG hai).one_mem
    obtain ⟨p, hp, hpp, hpp₂⟩ := hgα.directed hp₁
      (⟨hp₂.1, domain_mono hα hai hsa hp₂.2⟩ : p₂ ∈ B.res G α)
    have hap := ((le_iff hα).mp hpp₂).2.2.1 hap₂
    obtain ⟨hw, hpw⟩ := dom_apply hα hp.2 hap
    obtain ⟨q, hq, hwq⟩ := hc.total _ hw
    obtain ⟨ξ, hξ, hξK, hζξ, hb⟩ := h'.exists_bound hα hl hαK hζ hζK
      (A := {β | β ∈ dom p ∧ β ∈ K}) ((dom_finite hα hp.2).subset fun β hβ ↦ hβ.1)
        fun β hβ ↦ ⟨dom_subset hα hp.2 hβ.1, hβ.2⟩
    have hξ' := B.index_of_mem hα hξ
    have hξα := B.subset_of_mem hα hξ
    have hξa := hsup ξ hξ hξK
    have hm := h'.model_st hG hξ' hξK
    have hS {x : ZFSet.{u}} (hx : x ∈ K) := h'.sub_st hG hξ' hξK hx
    have hXξ := isGenExt_quot hG hξ' hα hξα
    have hP := h'.quot_mem_st hG hξ' hξK hα hαK
    have h1 := aleph1_st hG hξ'
    have hTq := hT (quot G hξ' α) ZFSet.sep_subset
    obtain ⟨E', hE', hsub, hmono, hgrow, hcl'⟩ := exists_table_grow hXξ hm
      (h'.rich_st hG hξ' hξK hR) hP (hS (h'.order_mem hα hαK)) (hS hEK) hCe hTq
    have hH := mentioned_mem hi hd hq hδ
    obtain ⟨t, htP, htK, s, Y, h2, h3, h4, h5, A, hA, hAδ, hAs⟩ := exists_candidate
      (P := quot G hξ' α) (R := fsIterLe M.carrier B.f α) (z := z) (Q := quot G hξ' α)
      hm (h1.symm ▸ h'.rich_st hG hξ' hξK hR) (h1.symm ▸ hi) hE' (h1.symm ▸ hgrow) hP
        (fun _ h ↦ h) (hXξ.subset p hp) (fun _ _ r hr _ ↦ hr) (h'.height_st hG hξ' hξK).symm hH
          (h1.symm ▸ hcl' p hp z _ (hcl _ hH))
    rw [h1] at h3 hAs
    obtain ⟨u, hu, hup, hut, hum⟩ := h'.exists_amalgam hG hα hαK hξ hξK hp
      (fun β hβ hβK ↦ hb β ⟨hβ, hβK⟩) htP htK
    obtain ⟨hud, huG⟩ := (mem_quot hG hξ' hα hξα).mp hu
    have huw := hum a _ (ZFSet.mem_asymm hξa) hpw
    obtain ⟨x, hx, k, hk, hxk, hqk, hxA⟩ := exists_code (a := a) (e := e) hd hc hq hδ hj hA
      fun η hη i hi ↦ (hAδ η hη).2 (ZFSet.mem_sep.mpr ⟨(hAδ η hη).1, i, hi⟩)
    obtain ⟨r, hr, hru, hrx, hres⟩ := exists_change hα ha hud huw hx (hC.nameMem
      (restrict_mem_domain hα ha' (B.subset_of_mem hα ha) hud) hx hw hk hq hxk hwq hqk)
    have hrξ : r ∈ quot G hξ' α := by
      have h6 := B.subset_of_mem ha' hξa
      refine (mem_quot hG hξ' hα hξα).mpr ⟨hr, ?_⟩
      rw [← restrict_restrict h6, hres, restrict_restrict h6]
      exact huG
    have hle := (B.poset hα).le_trans hru hut
    refine ⟨r, quot_anti hG hα hξ' hζ' hξα hζξ hrξ, (B.poset hα).le_trans hru
      ((B.poset hα).le_trans hup hpp), s, Y, h2, h3, h'.ground_st hG hξ' hξK h4 hR.items h3,
        hsub _ (hmono t htP _ hrξ _ hle h5),
          (fun η ↦ zfNat (idx e (Model.height M.carrier K) η)) '' A, hA.image _, ?_, fun g hg' ↦
            hAs g fun η hη ↦ hg' _ ⟨η, hη, rfl⟩⟩
    rintro _ ⟨η, hη, rfl⟩
    exact ⟨zfNat_mem_omega _, hxA _ hrx η hη⟩
  exact ⟨Y, h2, s, h'.sub_st hG hα hαK h4, h5⟩

/-- **Branches whose level at `δ` belongs to the submodel.** The extension at the stage after the
level is good for the data along the branch. -/
theorem BookBase.goodAt_branch_new (h' : BookBase B θ K (items (aleph1In M.carrier)))
    (hG : IsGeneric (B.poset B.index_top) G) (hR : Rich (aleph1In M.carrier) K)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier) (hd : IsBlocks M.carrier d)
    (hdK : d ∈ K) (hc : IsCohenCode M c) (hcK : c ∈ K) (hQK : cohen M.carrier ∈ K)
    (ha : a ∈ aleph2In M.carrier) (haK : a ∈ K) (haK' : insert a a ∈ K) (hg : B.Good a)
    (hC : CohenAt B c ha) (hZ : Z ⊆ St hG (B.index_lt ha))
    (hl : IsLevel M (gs (G := G) B.index_top) a (s ∩ Model.height M.carrier K)
      (r ∩ Model.height M.carrier K)) :
    GoodAt (subSt G K (B.index_succ ha)) Z (aleph1In M.carrier) e
      (dataSet M d c (gs (G := G) B.index_top) s r) (Model.height M.carrier K) := by
  by_cases hδ : Model.height M.carrier K ∈ s
  · exact h'.goodAt_new hG hR hi he hd hdK hc hcK hQK ha haK haK' hg hC hZ (mem_two.mpr (.inl rfl))
      fun r hr n ↦ mem_dataSet_of_decides hG hd hc ha hg hC h'.model.height_mem hl
        (by simp [hδ, zero_ne_one]) hr
  · exact h'.goodAt_new hG hR hi he hd hdK hc hcK hQK ha haK haK' hg hC hZ (mem_two.mpr (.inr rfl))
      fun r hr n ↦ mem_dataSet_of_decides hG hd hc ha hg hC h'.model.height_mem hl (by simp [hδ]) hr

/-- **Branches whose level at `δ` is a new supremum.** Let the level be the supremum of the ordinals
below the limit `α` to which an injection in the submodel gives numbers below `δ`. Then the
extension at `α` is good for the data along the branch. -/
theorem BookBase.goodAt_branch_sup (h' : BookBase B θ K (items (aleph1In M.carrier)))
    (hG : IsGeneric (B.poset B.index_top) G) (hR : Rich (aleph1In M.carrier) K)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c) (hα : B.Index α) (hl : IsLim α) (hαK : α ∈ K) (hζ : ζ ∈ α)
    (hζK : ζ ∈ K) (hZ : Z ⊆ St hG (B.index_of_mem hα hζ)) (ha : a ∈ α)
    (hg : B.Good a) (hC : CohenAt B c (B.index_subset hα ha)) {i : ZFSet.{u}} (hiK : i ∈ K)
    (hif : ZFSet.IsFunc α (aleph1In M.carrier) i)
    (hsup : IsSup α i a (Model.height M.carrier K))
    (hlev : IsLevel M (gs (G := G) B.index_top) a (s ∩ Model.height M.carrier K)
      (r ∩ Model.height M.carrier K)) :
    GoodAt (subSt G K hα) Z (aleph1In M.carrier) e
      (dataSet M d c (gs (G := G) B.index_top) s r) (Model.height M.carrier K) := by
  have hsup' : ∀ ξ ∈ α, ξ ∈ K → ξ ∈ a := fun ξ hξ hξK ↦ by
    obtain ⟨η, hη, -⟩ := hif.2 ξ hξ
    obtain ⟨η, hηK, hηO, hη⟩ := h'.model.witness (h'.model.aleph1 hiK)
      (P := fun η ↦ ZFSet.pair ξ η ∈ i) (R := fun ρ ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2) (by bounded)
        [ξ, i] (by simp [hξK, hiK]) (fun _ _ ↦ Iff.rfl)
          ⟨η, (ZFSet.pair_mem_prod.mp (hif.1 hη)).2, hη⟩
    exact hsup.1 ξ hξ η (ZFSet.mem_inter.mpr ⟨hηK, hηO⟩) hη
  have haK : a ∉ K := fun h ↦ ZFSet.mem_irrefl _ (hsup' a ha h)
  have ha2 := B.index_subset hα ha
  by_cases hδ : Model.height M.carrier K ∈ s
  · exact h'.goodAt_sup hG hR hi he hd hc hα hl hαK hζ hζK hZ ha haK hsup' hC
      (mem_two.mpr (.inl rfl)) fun r hr n ↦ mem_dataSet_of_decides hG hd hc ha2 hg hC
        h'.model.height_mem hlev (by simp [hδ, zero_ne_one]) hr
  · exact h'.goodAt_sup hG hR hi he hd hc hα hl hαK hζ hζK hZ ha haK hsup' hC
      (mem_two.mpr (.inr rfl)) fun r hr n ↦ mem_dataSet_of_decides hG hd hc ha2 hg hC
        h'.model.height_mem hlev (by simp [hδ]) hr

end Stages

end TopologyByExample.GoodnessModels
