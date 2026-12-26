/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Quotient
public import TopologyByExample.Forcing.PartitionTight.Uniform
public import TopologyByExample.Forcing.TowerAutomorphisms.Coding
public import TopologyByExample.Forcing.TowerAutomorphisms.Order
public import TopologyByExample.Forcing.TowerAutomorphisms.PermTower
import TopologyByExample.Forcing.TowerAutomorphisms.Exists
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.TowerAutomorphisms.Follow
import TopologyByExample.Forcing.TowerAutomorphisms.Names
import TopologyByExample.Forcing.TowerAutomorphisms.Step
import TopologyByExample.Forcing.Internal.Naturals
import TopologyByExample.Forcing.MixedIteration.Book

/-!
# The tower of permutations in the last model

We collect the properties of the tower of permutations of the natural numbers which determine the
cardinal characteristics of the last model, in terms of sets of natural numbers.

* `exists_definable_tow`, `tow_mem_reals`: the tower is definable, and each permutation belongs to
  the next stage.
* `coherent`: the permutations of the stages `ζ < ζ'` map each set of the stage `ζ + 1` to the same
  set, except for finitely many numbers.
* `exists_stem`: the permutation of the stage `β + 1` is generic over the extension by the stages
  before `β + 1` for arithmetical properties of stems which exchange one value with the permutation
  of the stage `β`.
* `exists_stage_reals`: small sets belong to earlier stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel IndependentSplitting PartitionTight Encodable
open FilteredBook (exists_max)

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {G K : Set ZFSet.{u}} {α β ζ ζ' : ZFSet.{u}}

/-- The tower of permutations is definable in each extension. -/
theorem exists_definable_tow (ok : D.Ok N.carrier) (hα : B.Index α)
    (hK : IsGeneric (B.poset hα) K) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 (N.extend _ hK).carrier P ∧
      ∀ ζ i j, P ζ (zfNat i) (zfNat j) ↔ tow D K ζ i j := by
  obtain ⟨Q, hQ, hQn⟩ := exists_normal_set ok B
  have hs : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hF : genericSet (B.poset hα) K ∈ (N.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hW := hs (aleph1In_mem (M := N.carrier))
  have hQV := hs hQ
  have hSV := hs ok.S_mem
  refine ⟨fun ζ x y ↦ ∃ p ∈ genericSet (B.poset hα) K, p ∈ Q ∧ ∃ a ∈ aleph1In N.carrier,
    ZFSet.pair ζ a ∈ p ∧ ZFSet.pair ζ (ZFSet.pair a (ZFSet.pair x y)) ∈ D.S, by zfdef,
    fun ζ i j ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨p, hp, hpQ, a, -, hpa, h⟩
    have hp := (mem_genericSet hK.subset).mp hp
    have hpd := hK.subset hp
    refine ⟨p, hp, (hQn p (Book.domain_mono B.index_top hα (B.index_subset hα) hpd)).mp hpQ,
      mem_dom.mpr ⟨a, hpa⟩, ?_⟩
    rw [apply_eq_of_mem (cond_spec hα hpd).1 hpa]
    exact h
  · rintro ⟨p, hp, hn, hd, h⟩
    have hpd := hK.subset hp
    obtain ⟨h1, h2⟩ := (cond_spec hα hpd).2.2.2 ζ hd
    exact ⟨p, (mem_genericSet hK.subset).mpr hp,
      (hQn p (Book.domain_mono B.index_top hα (B.index_subset hα) hpd)).mpr hn, _, h1, h2, h⟩

/-- Each permutation of the tower belongs to the extension. -/
theorem tow_mem_reals (ok : D.Ok N.carrier) (hα : B.Index α) (hK : IsGeneric (B.poset hα) K)
    (hζ : ζ ∈ N.carrier) :
    {n : ℕ | tow D K ζ n.unpair.1 n.unpair.2} ∈ reals (N.extend _ hK).carrier := by
  obtain ⟨P, hP, h⟩ := exists_definable_tow ok hα hK
  obtain ⟨φ, hφ, hp⟩ := CreatureQSet.exists_graph_of_primrec (V := (N.extend _ hK).carrier)
    (f := Nat.pair) Primrec₂.natPair
  have hζ' : ζ ∈ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem hζ
  refine mem_reals (P := fun x ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair i j) x ∈ φ ∧ P ζ i j) (by zfdef [hP]) fun n ↦ ?_
  simp only [exists_mem_omega, hp, h, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨i, j, rfl, h⟩
    simpa using h
  · exact fun h ↦ ⟨_, _, (Nat.pair_unpair n).symm, h⟩

section Top

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- The permutation of the stage `ζ` belongs to each later stage. -/
theorem tow_mem_stage (ok : D.Ok N.carrier) (hα : B.Index α) (hζ : ζ ∈ α) :
    {n : ℕ | tow D G ζ n.unpair.1 n.unpair.2} ∈ reals (St hG hα) := by
  have h := tow_mem_reals ok hα (res_gen hG hα) (trans (B.index_mem hα) hζ)
  rwa [(agree_res B.index_top ok hG hα (B.index_subset hα)).tow ζ hζ] at h

/-- The permutations of the tower are permutations. -/
theorem exists_perm (ok : D.Ok N.carrier) (ht : IsTower D B)
    (hG : IsGeneric (B.poset B.index_top) G) (hζ : ζ ∈ aleph2In N.carrier) :
    ∃ f : Equiv.Perm ℕ, ∀ i j, tow D G ζ i j ↔ f i = j := by
  have hi := tow_inj ok ht B.index_top hG hζ
  have ht' (i : ℕ) : ∃ j, tow D G ζ i j := by
    obtain ⟨n, hn, hc⟩ := exists_cut ok ht B.index_top hG hζ (i + 1)
    obtain ⟨j, -, h⟩ := hc i (by omega)
    exact ⟨j, h⟩
  choose f hf using ht'
  have hb : Function.Bijective f := ⟨fun i i' h ↦ hi.inj (hf i) (h ▸ hf i'), fun j ↦ by
    obtain ⟨i, h⟩ := tow_surjective ok ht B.index_top hG hζ j
    exact ⟨i, hi.func (hf i) h⟩⟩
  exact ⟨.ofBijective f hb, fun i j ↦ ⟨fun h ↦ hi.func (hf i) h, fun h ↦ h ▸ hf i⟩⟩

/-- **Coherence.** From some number on, the permutation of a later stage follows the permutation of
the stage `ζ` on each set of the stage `ζ + 1`. -/
theorem coherent (ok : D.Ok N.carrier) (hD : D.Full N.carrier) (ht : IsTower D B)
    (hζ : ζ ∈ aleph2In N.carrier) (hζ' : ζ' ∈ aleph2In N.carrier) (h : ζ ∈ ζ') {x : Set ℕ}
    (hx : x ∈ reals (St hG (B.index_succ hζ))) :
    ∃ n, ∀ i, n ≤ i → ∀ y j, tow D G ζ' i y → tow D G ζ j y → (i ∈ x ↔ j ∈ x) := by
  obtain ⟨ν, hν, hνx⟩ := exists_name (B.index_succ hζ) (res_gen hG _) hx
  have hE := hD ζ hζ ν hν
  have hev : ev (B.res G (insert ζ ζ)) ν = ev G ν :=
    (agree_res B.index_top ok hG (B.index_succ hζ) (B.index_subset (B.index_succ hζ))).ev _ hE ζ
      (ZFSet.mem_insert _ _) ν (ZFSet.mem_singleton.mpr rfl)
  have hlow : low {ZFSet.pair ζ ν} ζ' = {ZFSet.pair ζ ν} := by
    refine ZFSet.ext fun z ↦ ⟨fun h ↦ low_subset h, fun hz ↦ ?_⟩
    obtain rfl := ZFSet.mem_singleton.mp hz
    exact pair_mem_low.mpr ⟨hz, h⟩
  obtain ⟨n, -, -, -, hn⟩ := exists_follows ok ht B.index_top hG hζ' hζ' hE hlow 0
  refine ⟨n, fun i hi y j h1 h2 ↦ ?_⟩
  have hxs (i : ℕ) : i ∈ x ↔ i ∈ ev G ν := by rw [← hev, hνx, zfNat_mem_natSet]
  rw [hxs, hxs]
  exact (hn ζ ν (ZFSet.mem_singleton.mpr rfl)).2.2 i hi y j h1 h2

/-- A set of size at most `ℵ₁` belongs to the extension by a proper initial part, and this can be
taken as large as we like. -/
theorem exists_stage_of_small {X J : ZFSet.{u}} (hX : X ∈ (N.extend _ hG).carrier)
    (hJ : J ∈ N.carrier) (hJ1 : HasInjectionIn N.carrier J (aleph1In N.carrier)) (hXJ : X ⊆ J)
    (hζ : ζ ∈ aleph2In N.carrier) :
    ∃ β, ∃ hβ : β ∈ aleph2In N.carrier, ζ ⊆ β ∧ X ∈ St hG (B.index_succ hβ) := by
  obtain ⟨γ, hγ, h⟩ := Book.exists_stage_forall hG [X] fun Y hY ↦ by
    obtain rfl := List.mem_singleton.mp hY
    exact ⟨hX, J, hJ, hJ1, hXJ⟩
  obtain ⟨β, hβ, h1, h2⟩ := exists_max (M := N) hζ hγ
  exact ⟨β, hβ, h1, st_mono hG (B.index_succ hβ) (B.index_lt hγ)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ (h2 h)) (h (res_gen hG _) X (List.mem_singleton.mpr rfl))⟩

/-- Every set of natural numbers belongs to an earlier stage. -/
theorem exists_stage_reals {x : Set ℕ} (hx : x ∈ reals (N.extend _ hG).carrier)
    (hζ : ζ ∈ aleph2In N.carrier) :
    ∃ β, ∃ hβ : β ∈ aleph2In N.carrier, ζ ⊆ β ∧ x ∈ reals (St hG (B.index_succ hβ)) :=
  exists_stage_of_small hG hx omega_mem
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)) (natSet_subset x) hζ

/-- The codes of the stems with an arithmetical property form a set. -/
theorem exists_codes {W : Set ZFSet.{u}} [TransitiveModel W] (hS : D.S ∈ W) {O : ZFSet.{u}}
    (hO : O ∈ W) (hζ : ζ ∈ W) {R : List (ℕ × ℕ) → Prop} (hR : Ar (reals W) R) :
    ∃ Δ ∈ W, ∀ b, b ∈ Δ ↔ b ∈ O ∧ ∃ l, R l ∧ ∀ i j, D.st ζ b i j ↔ (i, j) ∈ l := by
  have hA := arithClosed_reals (V := W)
  obtain ⟨ρ, hρ, h⟩ := MeasuredQSet.exists_rel (M := W) (R := fun n i j ↦
    ∃ l : List (ℕ × ℕ), encode l = n ∧ (i, j) ∈ l) (by arith hA)
  have hR' : natSet.{u} {n : ℕ | ∃ l : List (ℕ × ℕ), encode l = n ∧ R l} ∈ W := by
    have h : Ar (reals W) fun n : ℕ ↦ ∃ l : List (ℕ × ℕ), encode l = n ∧ R l := by arith hA [hR]
    exact mem_of_ar h
  refine ⟨_, sep_mem_of_definable (P := fun b ↦ ∃ n ∈ ZFSet.omega.{u},
    n ∈ natSet {n : ℕ | ∃ l : List (ℕ × ℕ), encode l = n ∧ R l} ∧
      ∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
        ZFSet.pair ζ (ZFSet.pair b (ZFSet.pair i j)) ∈ D.S ↔
          ZFSet.pair n (ZFSet.pair i j) ∈ ρ) (by zfdef) hO, fun b ↦ ?_⟩
  refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ?_)
  have hn (l : List (ℕ × ℕ)) (i j : ℕ) :
      ZFSet.pair (zfNat.{u} (encode l)) (ZFSet.pair (zfNat i) (zfNat j)) ∈ ρ ↔ (i, j) ∈ l := by
    rw [h]
    exact ⟨fun ⟨l', he, h⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨l, rfl, h⟩⟩
  constructor
  · rintro ⟨n, hnω, hnR, h1⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnω
    obtain ⟨l, rfl, hRl⟩ := zfNat_mem_natSet.mp hnR
    exact ⟨l, hRl, fun i j ↦ (h1 _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).trans (hn l i j)⟩
  · rintro ⟨l, hRl, hl⟩
    refine ⟨_, zfNat_mem_omega (encode l), zfNat_mem_natSet.mpr ⟨l, rfl, hRl⟩,
      fun i hi j hj ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact (hl i j).trans (hn l i j).symm

/-- **Genericity.** Let `R` be an arithmetical property of stems in the extension by the stages
before `β + 1`. Suppose that for each stem `g` of large height there are an infinite set `P` and a
function `v` such that `R` holds for all continuations of `g` in which, from the height of `g` on,
one number `i` of `P` takes a value which the permutation of the stage `β` takes at a smaller number
`j`, where `v j < i`. Then the permutation of the stage `β + 1` contains a stem with this
property. -/
theorem exists_stem (ok : D.Ok N.carrier) (ht : IsTower D B) (hβ : β ∈ aleph2In N.carrier)
    {R : List (ℕ × ℕ) → Prop} (hR : Ar (reals (St hG (B.index_succ hβ))) R) (m : ℕ)
    (hd : ∀ n g, m ≤ n → IsStem n g → ∃ P : Set ℕ, P.Infinite ∧ ∃ v : ℕ → ℕ,
      ∀ (C : ℕ) (l : List (ℕ × ℕ)) (i j y : ℕ), IsStem C (fun a b ↦ (a, b) ∈ l) →
        (∀ a b, g a b → (a, b) ∈ l) → n ≤ j → j < i → i < C → v j < i → i ∈ P → (i, y) ∈ l →
        tow D G β j y →
        (∀ a, n ≤ a → ∀ b x, (a, x) ∈ l → tow D G β b x → b < a → a = i) → R l) :
    ∃ l, R l ∧ (∃ C, IsStem C fun a b ↦ (a, b) ∈ l) ∧
      ∀ i j, (i, j) ∈ l → tow D G (insert β β) i j := by
  have hζ := succ_mem_aleph2In hβ
  have hα := B.index_succ hζ
  have hK := res_gen hG (B.index_succ hβ)
  have hs : insert β β ⊆ insert (insert β β) (insert β β) :=
    fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hrr := Book.res_res (G := G) hα (B.index_succ hβ) hs
  have hag := agree_res B.index_top ok hG hα (B.index_subset hα)
  have hNW := ground_subset hG (B.index_succ hβ)
  obtain ⟨Δ, hΔ, h⟩ := exists_codes (hNW ok.S_mem) (hNW (aleph1In_mem (M := N.carrier)))
    (hNW (trans aleph2In_mem hζ)) hR
  have hK' : IsGeneric (B.poset (B.index_succ hβ))
      (B.res (B.res G (insert (insert β β) (insert β β))) (insert β β)) := hrr.symm ▸ hK
  have hΔ' : Δ ∈ (N.extend _ hK').carrier := by
    have he : (N.extend _ hK').carrier = St hG (B.index_succ hβ) := by
      simp only [St, hrr]
    exact he ▸ hΔ
  obtain ⟨b, hb, C, hC, hbt⟩ := exists_stem_mem ok ht hβ (res_gen hG hα) hK' hΔ'
    (fun b hb ↦ ((h b).mp hb).1) m fun n g hn hg ↦ by
      obtain ⟨P, hP, v, hv⟩ := hd n g hn hg
      refine ⟨P, hP, v, fun C s i j y h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 b hb hbs ↦ ?_⟩
      rw [hag.tow β (hs (ZFSet.mem_insert _ _))] at h9 h10
      have hl (i j : ℕ) : s i j ↔ (i, j) ∈ h1.finite.toFinset.toList := by simp
      have hs' : s = fun i j ↦ (i, j) ∈ h1.finite.toFinset.toList :=
        funext fun i ↦ funext fun j ↦ propext (hl i j)
      refine (h b).mpr ⟨hb, _, hv C _ i j y (hs' ▸ h1) (fun a b h ↦ (hl a b).mp (h2 a b h)) h3 h4
        h5 h6 h7 ((hl i y).mp h8) h9 (fun a ha b x hx ↦ h10 a ha b x ((hl a x).mpr hx)),
        fun i j ↦ ?_⟩
      rw [hbs]
      exact hl i j
  obtain ⟨-, l, hRl, hl⟩ := (h b).mp hb
  have hs' : D.st (insert β β) b = fun i j ↦ (i, j) ∈ l :=
    funext fun i ↦ funext fun j ↦ propext (hl i j)
  rw [hs', hag.tow _ (ZFSet.mem_insert _ _)] at hbt
  exact ⟨l, hRl, ⟨C, hs' ▸ hC⟩, hbt⟩

end Top

end TopologyByExample.Forcing.Tower
