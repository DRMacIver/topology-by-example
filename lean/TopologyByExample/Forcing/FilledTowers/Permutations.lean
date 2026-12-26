/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Quotient
public import TopologyByExample.Forcing.PartitionTight.Uniform
public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Order
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.QSetIteration.Hit
import all TopologyByExample.Forcing.FilledTowers.Exists
import TopologyByExample.Forcing.FilledTowers.Follow
import TopologyByExample.Forcing.FilledTowers.Step
import TopologyByExample.Forcing.TowerAutomorphisms.Names
import all TopologyByExample.Forcing.TowerAutomorphisms.Permutations
import TopologyByExample.Forcing.Internal.Naturals

/-!
# The tower of permutations in the last model

The permutations of the stages with a tower forcing have the same properties as in
`TowerAutomorphisms`: each is definable and belongs to the next stage, the later ones agree with the
earlier ones, up to finite sets, on the sets of the earlier stage, and the permutation of the stage
`ζ` is generic over the extension by the stages before `ζ` for arithmetical properties of stems
which exchange one value with the permutation of the last tower stage before `ζ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel IndependentSplitting PartitionTight Encodable Tower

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

/-- Membership in a set of the model is an arithmetical property. -/
theorem ar_mem {W : Set ZFSet.{u}} {S : Set ℕ} (hS : S ∈ reals W) :
    Ar (reals W) fun n : ℕ ↦ n ∈ S := by
  simpa [Ar] using hS

/-- A relation coded by a set of the model is arithmetical. -/
theorem ar_pair {W : Set ZFSet.{u}} [TransitiveModel W] {R : ℕ → ℕ → Prop}
    (hR : {n : ℕ | R n.unpair.1 n.unpair.2} ∈ reals W) :
    Ar (reals W) fun p : ℕ × ℕ ↦ R p.1 p.2 :=
  ((ar_mem hR).comp arithClosed_reals (f := fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2)
    (Primrec₂.natPair.comp .fst .snd)).of_iff fun p ↦ by simp

section Top

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- The permutation of the stage `ζ` belongs to each later stage. -/
theorem tow_mem_stage (ok : D.Ok N.carrier) (hα : B.Index α) (hζ : ζ ∈ α) :
    {n : ℕ | tow D G ζ n.unpair.1 n.unpair.2} ∈ reals (St hG hα) := by
  have h := tow_mem_reals ok hα (res_gen hG hα) (trans (B.index_mem hα) hζ)
  rwa [tow_res B.index_top ok hG hα (B.index_subset hα) hζ] at h

/-- The permutations of the tower are permutations. -/
theorem exists_perm (ok : D.Ok N.carrier) (ht : IsTower D B)
    (hG : IsGeneric (B.poset B.index_top) G) (hζT : ζ ∈ D.T) :
    ∃ f : Equiv.Perm ℕ, ∀ i j, tow D G ζ i j ↔ f i = j := by
  have hζ := ok.T_sub hζT
  have hi := tow_inj ok ht B.index_top hG hζ hζT
  have ht' (i : ℕ) : ∃ j, tow D G ζ i j := by
    obtain ⟨n, hn, hc⟩ := exists_cut ok ht B.index_top hG hζ hζT (i + 1)
    obtain ⟨j, -, h⟩ := hc i (by omega)
    exact ⟨j, h⟩
  choose f hf using ht'
  have hb : Function.Bijective f := ⟨fun i i' h ↦ hi.inj (hf i) (h ▸ hf i'), fun j ↦ by
    obtain ⟨i, h⟩ := tow_surjective ok ht B.index_top hG hζ hζT j
    exact ⟨i, hi.func (hf i) h⟩⟩
  exact ⟨.ofBijective f hb, fun i j ↦ ⟨fun h ↦ hi.func (hf i) h, fun h ↦ h ▸ hf i⟩⟩

/-- **Coherence.** From some number on, the permutation of a later stage follows the permutation of
the stage `ζ` on each set of the stage `ζ + 1`. -/
theorem coherent (ok : D.Ok N.carrier) (hD : D.Full N.carrier) (ht : IsTower D B)
    (hζT : ζ ∈ D.T) (hζT' : ζ' ∈ D.T) (h : ζ ∈ ζ') {x : Set ℕ}
    (hx : x ∈ reals (St hG (B.index_succ (ok.T_sub hζT)))) :
    ∃ n, ∀ i, n ≤ i → ∀ y j, tow D G ζ' i y → tow D G ζ j y → (i ∈ x ↔ j ∈ x) := by
  have hζ := ok.T_sub hζT
  have hζ' := ok.T_sub hζT'
  -- the next stage with a tower forcing
  obtain ⟨γ, hγT, hγ, -⟩ := D.exists_next hζT hζT' (B.index_ordinal (B.index_lt hζ')) h
  have hγi := B.index_lt (ok.T_sub hγT)
  obtain ⟨ν, hν, hνx⟩ := exists_name hγi (res_gen hG _) (st_mono hG hγi (B.index_succ hζ)
    (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hγ.2.1)
      ((B.index_ordinal hγi).isTransitive _ hγ.2.1 ·)) hx)
  have hE := hD γ hγT ζ hγ ν hν
  have hev : ev (B.res G γ) ν = ev G ν :=
    (agree_res B.index_top ok hG hγi (B.index_subset hγi) (ok.closed γ hγT)).ev _ hE ζ
      hγ.2.1 ν (ZFSet.mem_singleton.mpr rfl)
  have hlow : low {ZFSet.pair ζ ν} ζ' = {ZFSet.pair ζ ν} := by
    refine ZFSet.ext fun z ↦ ⟨fun h ↦ low_subset h, fun hz ↦ ?_⟩
    obtain rfl := ZFSet.mem_singleton.mp hz
    exact pair_mem_low.mpr ⟨hz, h⟩
  obtain ⟨n, -, -, -, hn⟩ := exists_follows ok ht B.index_top hG hζ' hζT' hζ' hζT' hE hlow 0
  refine ⟨n, fun i hi y j h1 h2 ↦ ?_⟩
  have hxs (i : ℕ) : i ∈ x ↔ i ∈ ev G ν := by rw [← hev, hνx, zfNat_mem_natSet]
  rw [hxs, hxs]
  exact (hn ζ ν (ZFSet.mem_singleton.mpr rfl)).2.2 i hi y j h1 h2

/-- **Genericity.** Let `β` be the last tower stage before the tower stage `ζ`, and let `R` be an
arithmetical property of stems in the extension by the stages before `ζ`. Suppose that for each stem
`g` of large height there are an infinite set `P` and a function `v` such that `R` holds for all
continuations of `g` in which, from the height of `g` on, one number `i` of `P` takes a value which
the permutation of the stage `β` takes at a smaller number `j`, where `v j < i`. Then the
permutation of the stage `ζ` contains a stem with this property. -/
theorem exists_stem (ok : D.Ok N.carrier) (ht : IsTower D B) (hζT : ζ ∈ D.T) (hβ : D.Prev ζ β)
    {R : List (ℕ × ℕ) → Prop} (hR : Ar (reals (St hG (B.index_lt (ok.T_sub hζT)))) R) (m : ℕ)
    (hd : ∀ n g, m ≤ n → IsStem n g → ∃ P : Set ℕ, P.Infinite ∧ ∃ v : ℕ → ℕ,
      ∀ (C : ℕ) (l : List (ℕ × ℕ)) (i j y : ℕ), IsStem C (fun a b ↦ (a, b) ∈ l) →
        (∀ a b, g a b → (a, b) ∈ l) → n ≤ j → j < i → i < C → v j < i → i ∈ P → (i, y) ∈ l →
        tow D G β j y →
        (∀ a, n ≤ a → ∀ b x, (a, x) ∈ l → tow D G β b x → b < a → a = i) → R l) :
    ∃ l, R l ∧ (∃ C, IsStem C fun a b ↦ (a, b) ∈ l) ∧
      ∀ i j, (i, j) ∈ l → tow D G ζ i j := by
  have hζ := ok.T_sub hζT
  have hα := B.index_succ hζ
  have hK := res_gen hG (B.index_lt hζ)
  have hs : ζ ⊆ insert ζ ζ :=
    fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hrr := Book.res_res (G := G) hα (B.index_lt hζ) hs
  have hag {ζ' : ZFSet.{u}} (h : ζ' ∈ insert ζ ζ) := tow_res B.index_top ok hG hα
    (B.index_subset hα) h
  have hNW := ground_subset hG (B.index_lt hζ)
  obtain ⟨Δ, hΔ, h⟩ := exists_codes (D := D.toCode) (hNW ok.S_mem)
    (hNW (aleph1In_mem (M := N.carrier))) (hNW (trans aleph2In_mem hζ)) hR
  have hK' : IsGeneric (B.poset (B.index_lt hζ))
      (B.res (B.res G (insert ζ ζ)) ζ) := hrr.symm ▸ hK
  have hΔ' : Δ ∈ (N.extend _ hK').carrier := by
    have he : (N.extend _ hK').carrier = St hG (B.index_lt hζ) := by
      simp only [St, hrr]
    exact he ▸ hΔ
  obtain ⟨b, hb, C, hC, hbt⟩ := exists_stem_mem ok ht hζT hβ (res_gen hG hα) hK' hΔ'
    (fun b hb ↦ ((h b).mp hb).1) m fun n g hn hg ↦ by
      obtain ⟨P, hP, v, hv⟩ := hd n g hn hg
      refine ⟨P, hP, v, fun C s i j y h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 b hb hbs ↦ ?_⟩
      rw [hag (hs hβ.2.1)] at h9 h10
      have hl (i j : ℕ) : s i j ↔ (i, j) ∈ h1.finite.toFinset.toList := by simp
      have hs' : s = fun i j ↦ (i, j) ∈ h1.finite.toFinset.toList :=
        funext fun i ↦ funext fun j ↦ propext (hl i j)
      refine (h b).mpr ⟨hb, _, hv C _ i j y (hs' ▸ h1) (fun a b h ↦ (hl a b).mp (h2 a b h)) h3 h4
        h5 h6 h7 ((hl i y).mp h8) h9 (fun a ha b x hx ↦ h10 a ha b x ((hl a x).mpr hx)),
        fun i j ↦ ?_⟩
      rw [hbs]
      exact hl i j
  obtain ⟨-, l, hRl, hl⟩ := (h b).mp hb
  have hs' : D.st ζ b = fun i j ↦ (i, j) ∈ l :=
    funext fun i ↦ funext fun j ↦ propext (hl i j)
  rw [hs', hag (ZFSet.mem_insert _ _)] at hbt
  exact ⟨l, hRl, ⟨C, hs' ▸ hC⟩, hbt⟩

end Top

end TopologyByExample.Forcing.MixedTower
