/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Diagonal
public import TopologyByExample.Forcing.NoNewReals.Eval

/-!
# Rows which preserve a given promise

Fix a promise and a possible limit point. For each name of a condition
record the rows at that point which suffice to preserve the promise.
The relation belongs to the first auxiliary model in the ground, since
it is defined in its extension and lives on a countable ground set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PartitionTight PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {θ β N K t p O q E : ZFSet.{u}}

namespace Diagram

variable (A : Diagram Q)

/-- The rows which work for the conditions listed in the evaluation map. -/
theorem promise_table (hN : Model V β N) (hK : K ∈ N) (hP : Q.P ∈ N) (hE : E ∈ N)
    (ht : t ∈ N) (hp : p ∈ A.single.poset.P) (hpN : p ∈ N) (hO : O ∈ N) :
    ∃ f ∈ N, f ⊆ ZFSet.prod K ZFSet.omega ∧ ∀ c ∈ K, ∀ k ∈ ZFSet.omega,
      ZFSet.pair c k ∈ f ↔ ∃ q ∈ Q.P, ZFSet.pair c q ∈ E ∧
        Keeps V {∅} A.J ∅ p O (apply A.π q) (row t k) := by
  have hd := A.data hN hP
  obtain ⟨U, hU, hUm⟩ := A.single.support_relation hN hd.pars hd.conds fun _ h ↦ h
  have hπ := hd.map
  have hR := hd.conds
  have hJ := hd.pars.ideal
  have hX := hd.pars.index
  have hz := A.single.index_mem hN hd.pars
  have hr := hd.pars.reals
  have hl := hd.pars.squares
  have hw := hN.omega_mem hP
  have ha := (pars_model hN hp hpN).2.1
  have hne : ∃ x, x ∈ N := ⟨K, hK⟩
  let R (r k : ZFSet.{u}) :=
    ∀ W ∈ A.J, ∃ b ∈ O, b ∉ W ∧
      (∀ i ∈ ({∅} : ZFSet.{u}), ∀ B ∈ realsIn V, ZFSet.pair i B ∈ b → ∀ s ∈ rlsq V,
        ZFSet.pair r (ZFSet.pair i s) ∈ U → ZFSet.pair i s ∉ sup p → NearIn s (· ∈ B)) ∧
      ∀ B ∈ realsIn V, ZFSet.pair ∅ B ∈ b → ∀ j ∈ ZFSet.omega, ZFSet.pair k j ∈ t → j ∈ B
  have hR' {r k} (hr : r ∈ A.single.poset.P) :
      R r k ↔ Keeps V {∅} A.J ∅ p O r (row t k) := by
    refine forall₂_congr fun W _ ↦ exists_congr fun b ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ and_congr ?_ ?_
    · unfold Fits
      refine forall₂_congr fun i _ ↦ forall₂_congr fun B _ ↦ imp_congr_right fun _ ↦
        forall₂_congr fun s _ ↦ ?_
      rw [hUm r hr]
    · exact forall₂_congr fun B _ ↦ imp_congr_right fun _ ↦
        ⟨fun h j hj ↦ h j (ZFSet.mem_sep.mp hj).1 (ZFSet.mem_sep.mp hj).2,
          fun h _ hj h' ↦ h (ZFSet.mem_sep.mpr ⟨hj, h'⟩)⟩
  let Good (z : ZFSet.{u}) :=
    ∃ c ∈ K, ∃ k ∈ ZFSet.omega, z = ZFSet.pair c k ∧ ∃ q ∈ Q.P, ZFSet.pair c q ∈ E ∧
      ∃ r ∈ A.single.poset.P, ZFSet.pair q r ∈ A.π ∧ R r k
  refine ⟨_, sep_mem_model hN (hN.prod_mem hK hw) (R := Good) (by unfold Good R NearIn; bdef hne),
    ZFSet.sep_subset, fun c hc k hk ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hc, hk⟩)]
  constructor
  · rintro ⟨_, _, _, _, hpair, q, hq, he, r, hr, hqr, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain rfl := (A.copy.pair_iff hq).mp hqr
    exact ⟨q, hq, he, (hR' hr).mp h⟩
  · rintro ⟨q, hq, he, h⟩
    exact ⟨c, hc, k, hk, rfl, q, hq, he, _, A.copy.map_mem hq,
      (A.copy.pair_iff hq).mpr rfl, (hR' (A.copy.map_mem hq)).mpr h⟩

end Diagram

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {C : ZFSet.{u}}

theorem ground_table (hn : NoNew P) (hK : Base P C θ K) (hN : Base P C β N)
    (hKN : K ∈ N) (hG : IsGeneric P G) (hk : GenFor P K G) (hn' : GenFor P N G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    {Q : ForcingPoset (M.extend P hG).carrier} (A : Diagram Q)
    (hP : Q.P ∈ genericSubmodel P K G) (ht : t ∈ N)
    (hp : p ∈ A.single.poset.P) (hpK : p ∈ genericSubmodel P K G) (hO : O ∈ pro p) :
    ∃ f ∈ N, ∀ c ∈ names P K, val G c ∈ Q.P → ∀ k ∈ ZFSet.omega,
      ZFSet.pair c k ∈ f ↔
        Keeps (M.extend P hG).carrier {∅} A.J ∅ p O (apply A.π (val G c)) (row t k) := by
  have hK' := lift_model hK hG hk h1
  have hN' := lift_model hN hG hn' h1
  have hsub := hN'.countable_subset (lifted_mem hN hG hKN) hK'.elem.2.1
  have hO' := hK'.countable_subset (pars_model hK' hp hpK).2.2.1
    ((mem_ctbl (proms_mem A.single.fams.index_mem A.single.ideal.mem)).mp (mem_conds hp).2.1).2.2 hO
  obtain ⟨E, hE, -, he⟩ := eval_table hN hKN hG
  obtain ⟨f, hf, hs, hm⟩ := A.promise_table hN' (hN.sub hG hKN) (hsub hP) hE
    (hN.sub hG ht) hp (hsub hpK) (hsub hO')
  refine ⟨f, pull_back hn hN hG hn' (hN.model.prod_mem hKN (hN.model.omega_mem hKN))
    (isCountableIn_prod hK.model.elem.1 omega_mem hK.model.elem.2.1 isCountableIn_omega) hf hs,
    fun c hc hv k hk ↦ ?_⟩
  rw [hm c (mem_names.mp hc).1 k hk]
  constructor
  · rintro ⟨q, _, h, h'⟩
    obtain rfl := (he c hc q).mp h
    exact h'
  · exact fun h ↦ ⟨_, hv, (he c hc _).mpr rfl, h⟩

end TopologyByExample.Forcing.PointProduct.Single
