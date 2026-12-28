/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceRequests
public import TopologyByExample.Forcing.Constructible.Condensation

/-!
# Requests over the full iteration

For the proof following A. Dow's *Compact C-closed spaces need not be sequential*,
prepare a single reflection table for every instance of a predicate with ground
arguments. This also handles truth decisions in the unrestricted filter.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote

/-- A family of requests with parameter z and witness x. -/
abbrev Family := Run.{u} → ZFSet.{u} → ZFSet.{u} → Prop

/-- Set theory predicate used as a request. -/
abbrev Formula := Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop

variable (W : Run.{u}) {N Z X z x a i j : ZFSet.{u}} {P : Formula.{u}} {R : Family.{u}}

/-- Ground arguments of all requests. -/
def parameters := [W.D.param, W.O, W.κ, W.D.S.f, W.D.L, ZFSet.omega]

/-- Variables 0,1 are x,z. Variables 2,3 are their pair and the generic.
Variables 4 through 9 contain the ground data. -/
def args (z x : ZFSet.{u}) :=
  envCons x (envCons z (genericEnv W.Q.P W.G (ZFSet.pair z x) [] W.parameters))

/-- The entire family admits reflection at this hull. -/
def Handles (N Z X : ZFSet.{u}) (R : Family.{u}) :=
  ∀ z ∈ Z, z ∈ N → (∃ x ∈ X, R W z x) → ∃ x ∈ X, x ∈ N ∧ W.Secures N.toSet (fun U ↦ R U z x)

/-- A formula agrees with the desired requests on the specified domains. -/
def Expresses (Z X : ZFSet.{u}) (P : Formula.{u}) (R : Family.{u}) :=
  ∀ H : W.Alternative, ∀ z ∈ Z, ∀ x ∈ X,
    P (W.change H).N.carrier ((W.change H).args z x) ↔ R (W.change H) z x

/-- Reflection simultaneously for all instances of a uniform request. -/
theorem large_handles (hz : Z ∈ W.M.carrier) (hx : X ∈ W.M.carrier)
    (hp : PureFormula P) (he : W.Expresses Z X P R) :
    W.Large fun N ↦ W.Handles N Z X R := by
  have hc : ∀ c ∈ W.parameters, c ∈ W.M.carrier := by
    simp [parameters, W.D.param_mem, W.D.S.mem, W.D.layout_mem, O, κ, aleph1In_mem,
      aleph2In_mem, omega_mem]
  obtain ⟨E, hm, hf⟩ := reflect_formula W.Q
    (fsIter_hasCCC W.M W.B.mem W.B.func _ W.B.index_top) (PureFormula.bex_pair 0 hp)
    hz hx (names := []) (by simp) hc
  refine ((W.large_mem hm).and (W.large_mem hx)).mono ?_
  rintro N hn ⟨he', hx'⟩ z hz' hzn ⟨x, hxx, hr⟩
  have hw : P W.N.carrier (W.args z x) := (he ⟨W.G, W.generic⟩ z hz' x hxx).mpr hr
  obtain ⟨p, hpg, hpn, y, hy, hyn, hh⟩ := hf N hn he' hx' z hz' hzn W.G W.generic
    ⟨_, hxx, z, x, rfl, hw⟩
  refine ⟨y, hy, hyn, p, hpg, hpn, fun H hph ↦ (he H z hz' y hy).mp ?_⟩
  obtain ⟨z', y', heq, hv⟩ := hh H.val H.property hph
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair z y = ZFSet.pair z' y' from heq)
  exact hv

/-- Truth decisions for an arbitrary fixed parameter outside the hull. -/
theorem secure (hz : z ∈ W.M.carrier) (hx : x ∈ W.M.carrier) (hp : PureFormula P)
    {T : Run.{u} → Prop} (he : ∀ H : W.Alternative,
      P (W.change H).N.carrier ((W.change H).args z x) ↔ T (W.change H)) (ht : T W) :
    W.Secures Set.univ T := by
  have hh := W.large_handles (singleton_mem hz) (singleton_mem hx) hp
    (R := fun U _ _ ↦ T U) (by
      intro H u hu v hv
      rw [ZFSet.mem_singleton.mp hu, ZFSet.mem_singleton.mp hv]
      exact he H)
  obtain ⟨N, -, hn, hzn⟩ := (hh.and (W.large_mem hz)).get
  obtain ⟨_, -, -, q, hq, -, h⟩ := hn _ (ZFSet.mem_singleton.mpr rfl) hzn
    ⟨_, ZFSet.mem_singleton.mpr rfl, ht⟩
  exact ⟨_, hq, trivial, h⟩

/-- The formula for a bit of the schedule on the full generic. -/
theorem column (ha : a ∈ W.κ) (hi : i ∈ W.O) :
    Column W.D.S.f W.g a i 0 ↔ i ∈ W.r a := by
  rw [W.D.S.column_iff W.B.index_top W.generic ha hi 0, r, Schedule.branch, ZFSet.mem_sep,
    and_iff_right hi]
  rfl

/-- The same uniform test used in the order gives each pass value in the full generic. -/
theorem test_pass (ha : a ∈ W.κ) (hi : i ∈ W.O) (hj : j ∈ W.O) :
    test W.N.carrier W.D.param W.g a i j ↔ W.passes a i j := by
  have hs : W.M.carrier ⊆ W.N.carrier := subset_genericExtension _ W.generic.one_mem
  rw [Plan.param, test_iff (hs aleph1In_mem) (hs W.D.S.mem)
    (genericSet_mem_genericExtension _ W.generic.toIsFilter) (hs (trans aleph2In_mem ha)),
    path_eq W.D W.B.index_top W.generic ha, passes, R, relation_iff W.D hi hj]

end TopologyByExample.OpenProblems.Resolved.Dow.Run
