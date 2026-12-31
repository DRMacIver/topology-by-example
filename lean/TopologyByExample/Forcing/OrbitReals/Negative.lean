/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReals.Code
public import TopologyByExample.Forcing.OrbitReals.Cone
public import TopologyByExample.Forcing.OrbitReals.Fixed
import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideFormula
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.Universe.QSet

/-!
# An old list of reals fails to be a Q-set

The first branch marks a subset of the fixed list. Were there a countable
code for this trace, some condition would force the identity. A singleton
flip can fix both the condition and the code, but it changes the branch.
Consequently the tower number stays small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitReals

open TransitiveModel OrbitTree TreePoset ForcingPoset

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {A D X x : ZFSet.{u}}

private theorem uniform_trace : Uniform.{u} fun _ _ ρ ↦
    Trace (ρ 0) (ρ 1) (read (ρ 0) (ρ 2) (ρ 3)) (ρ 4) := by
  unfold Trace rndBinSeqs
  uform_auto [term_read, CaptureIteration.words_term]

section

variable (hG : IsGeneric (B.poset B.index_top) G) (hd : D ∈ M.carrier)
  (a : Orbit.Action (B.poset B.index_top) (aleph1In M.carrier) A)
  (hfix : ∀ E ∈ M.carrier, E ⊆ (B.poset B.index_top).P → IsCountableIn M.carrier E →
    ∃ δ ∈ aleph1In M.carrier, ∀ p ∈ E, apply (apply A {δ}) p = p)
  (hflip : ∀ δ ∈ aleph1In M.carrier,
    branch (aleph1In M.carrier) D (B.coord (Orbit.move (B.poset B.index_top) A {δ} G) ∅) =
      Orbit.add (branch (aleph1In M.carrier) D (B.coord G ∅)) {δ})

include hd a hfix hflip

/-- The range of any fixed injection on the old `ω₁` is not a Q-set. -/
theorem not_isQSetIn (hx : x ∈ M.carrier) (hi : IsInjection (aleph1In M.carrier) X x) :
    ¬ IsQSetIn (M.extend _ hG).carrier (ran x) := by
  intro hq
  let P := B.poset B.index_top
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := B.subset_ext B.index_top hG
  have hb := read_mem (hs aleph1In_mem) (hs hd) (genericSet_mem_genericExtension _ hG.toIsFilter)
  obtain ⟨C, hC, hsub, ht⟩ := exists_trace (hs hx) hi hb ZFSet.sep_subset hq
  obtain ⟨τ, rfl⟩ := (Name.mem_extension_iff hG).mp hC
  obtain ⟨b, he⟩ := τ.exists_nice (prod_mem omega_mem rndBinSeqs_mem)
  have hh := P.on_cone (Name.env [P.checkName aleph1In_mem, P.checkName hx, P.checkName hd,
    P.genericName, b.asName]) _ uniform_trace hG
  simp only [forcing_simps] at hh
  have ht' : Trace (aleph1In M.carrier) x
      (read (aleph1In M.carrier) D (genericSet P G)) (b.asName.eval hG) := by
    rwa [he G hG, ZFSet.inter_eq_right_of_subset hsub]
  obtain ⟨p, hp, h⟩ := hh ht'
  obtain ⟨δ, hδ, hH, hp', he'⟩ := exists_fixed_flip hG (B.hasCCC B.index_top) a hfix hp
    (isCountableIn_prod omega_mem rndBinSeqs_mem isCountableIn_omega isCountableIn_rndBinSeqs) b
  have hc := h _ hH hp' δ hδ
  rw [he', read_eq hH, hflip δ hδ, Orbit.mem_add] at hc
  have hi' := ht' δ hδ
  rw [read_eq hG] at hi'
  have := hc.trans hi'.symm
  simp at this

/-- The fixed list refutes the consequence of a large tower number for sets of `ω₁` reals. -/
theorem towerNumberEqAleph1In : TowerNumberEqAleph1In (M.extend _ hG).carrier := by
  obtain ⟨x, hx, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn
    (cantorRealsIn_mem (M := M.carrier)) not_isCountableIn_cantorRealsIn
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := B.subset_ext B.index_top hG
  by_contra hn
  refine not_isQSetIn hG hd a hfix hflip hx hi
    (isQSetIn_of_not_towerNumberEqAleph1In hn (hs (ran_mem hx)) ?_ ?_)
  · intro y hy
    obtain ⟨hv, hf⟩ := mem_cantorRealsIn.mp (ran_subset_of_isFunc hi.1 hy)
    exact mem_cantorRealsIn.mpr ⟨hs hv, hf⟩
  rw [ccc_aleph1In_eq M _ (B.hasCCC B.index_top) hG]
  exact hasInjectionIn_ran_of_func (hs aleph1In_mem) (hs hx) hi.1

end

end TopologyByExample.Forcing.OrbitReals
