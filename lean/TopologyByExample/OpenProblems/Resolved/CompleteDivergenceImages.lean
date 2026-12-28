/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergencePrepare
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Reflecting lists and stems without reflecting their codes

For the construction following A. Dow's *Compact C-closed spaces need not be
sequential*, a condition outside the hull may use a large ordinal even for a
small list. Reflect the decoded list or the first component of the promise.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote Promise

variable (W : Run.{u}) {N p q a β : ZFSet.{u}}

/-- The ground parameters and reflection facts used for the second condition. -/
structure Ready (N : ZFSet.{u}) : Prop extends W.Cut N where
  answers : W.Answers N
  lists : finSeqs ZFSet.omega.{u} ∈ N
  split : W.D.e ∈ N
  promise : W.D.E ∈ N

/-- Availability of these hulls. -/
theorem large_ready : W.Large W.Ready := by
  have hf := finSeqs_mem_of_mem (M := W.M.carrier) omega_mem
  refine (W.large_cut.and (W.large_answers.and ((W.large_mem hf).and
    ((W.large_mem W.D.list_mem).and (W.large_mem W.D.table_mem))))).mono ?_
  rintro _ _ ⟨h, ha, hl, he, ht⟩
  exact ⟨h, ha, hl, he, ht⟩

variable {W}

/-- The actual enumeration for every promise of the hull belongs to the hull. -/
theorem Ready.codes (h : W.Ready N) (ha : a ∈ W.κ) (hn : a ∈ N) : W.codes a ∈ N := by
  have hd := h.bound a ha hn
  let D := ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ x = W.bound a) W.D.E
  have hm : D ∈ N := h.hull.sep h.promise (PureDelta0.bex_pair 0 (PureDelta0.eq 1 3))
    [W.bound a] (by simp [hd]) (fun _ _ ↦ Iff.rfl)
  have hp := pair_apply_mem W.D.func (show W.bound a ∈ dom W.D.E by
    rw [W.D.domain]; exact (W.bound_spec a).1)
  obtain ⟨z, hz, hz'⟩ := h.hull.witness hm ⟨_, ZFSet.mem_sep.mpr ⟨hp, _, _, rfl, rfl⟩⟩
  obtain ⟨he, x, y, rfl, rfl⟩ := ZFSet.mem_sep.mp hz
  rw [Run.codes, apply_eq_of_mem W.D.func he]
  exact (h.hull.proj hz').2

/-- A stem at a common promise consists entirely of small points. -/
theorem Cut.stem_small (h : W.Cut N) (ha : a ∈ W.κ) (hn : a ∈ N)
    (hp : p ∈ W.G) (hm : W.last a ∈ dom p) : W.points p a ⊆ W.cut N := by
  have hd : W.bound a ∈ W.cut N := ZFSet.mem_inter.mpr ⟨h.bound a ha hn, (W.bound_spec a).1⟩
  exact fun _ hi ↦ (isOrdinal_aleph1In.mem h.hull.cut).isTransitive _ hd (W.points_sub hp hm hi)

private theorem reflect_list (h : W.Ready N) (hp : p ∈ W.G) (hm : β ∈ dom p) (hn : β ∈ N) :
    ∃ q ∈ W.G, q ∈ N ∧ β ∈ dom q ∧ W.seq q β = W.seq p β := by
  have hs := (W.visible (W.occurs_at hp hm)).2
  have hs' := h.hull.small h.lists isCountableIn_finSeqs_omega hs
  let A := ZFSet.sep (fun q ↦ ∃ b v, ZFSet.pair b v ∈ q ∧ b = β ∧
    ZFSet.pair v (W.seq p β) ∈ W.D.e) W.Q.P
  have ha : A ∈ N := h.hull.sep h.hull.domain (PureDelta0.bex_pair_mem 0
    ((PureDelta0.eq 1 3).and (PureDelta0.pair_mem 0 4 5)))
    [β, W.seq p β, W.D.e] (by simp [hn, hs', h.split]) (fun _ _ ↦ Iff.rfl)
  have hc := W.code_mem hp hm
  obtain ⟨q, hq, ht⟩ := h.hull.reflect (fsIter_hasCCC W.M W.B.mem W.B.func _ W.B.index_top)
    W.generic ha ZFSet.sep_subset ⟨p, hp, ZFSet.mem_sep.mpr ⟨W.generic.subset hp, _, _,
      (Book.dom_apply W.B.index_top (W.generic.subset hp) hm).2, rfl,
      pair_apply_mem (isFunction_of_isFunc W.D.split.onto.1)
        ((dom_eq_of_isFunc W.D.split.onto.1).symm ▸ hc)⟩⟩
  obtain ⟨hqa, hqn⟩ := ZFSet.mem_inter.mp ht
  obtain ⟨hqp, _, v, hv, rfl, hv'⟩ := ZFSet.mem_sep.mp hqa
  exact ⟨_, hq, hqn, mem_dom.mpr ⟨_, hv⟩, by
    rw [seq, apply_eq_of_mem ((mem_fsDomain aleph2In_mem).mp hqp).2.2.1 hv,
      apply_eq_of_mem (isFunction_of_isFunc W.D.split.onto.1) hv']⟩

private theorem reflect_stem (h : W.Ready N) (hp : p ∈ W.G) (ha : a ∈ W.κ)
    (hm : W.last a ∈ dom p) (hn : W.last a ∈ N) :
    ∃ q ∈ W.G, q ∈ N ∧ W.last a ∈ dom q ∧ W.points q a = W.points p a := by
  have han := h.index a ha hn
  have hs := ((mem_finSubsetsIn_iff (trans aleph1In_mem (W.bound_spec a).1)).mp
    (W.finite_parts hp hm).1).2
  have hs' := h.hull.finite hs (fun _ hx ↦ (ZFSet.mem_inter.mp
    (h.toCut.stem_small ha han hp hm hx)).1)
  let A := ZFSet.sep (fun q ↦ ∃ b v, ZFSet.pair b v ∈ q ∧ b = W.last a ∧
    ∃ t z, ZFSet.pair t z ∈ W.codes a ∧ t = v ∧
      ∃ s J, z = ZFSet.pair s J ∧ s = W.points p a) W.Q.P
  have hx := h.codes ha han
  have hf := PureDelta0.bex_pair_mem.{u} 0 ((PureDelta0.eq 1 3).and
    (PureDelta0.bex_pair_mem 5 ((PureDelta0.eq 1 2).and
      (PureDelta0.bex_pair 0 (PureDelta0.eq 1 8)))))
  have hh : A ∈ N := h.hull.sep h.hull.domain hf [W.last a, W.points p a, W.codes a]
    (by simp [hn, hs', hx]) (fun _ _ ↦ Iff.rfl)
  obtain ⟨q, hq, ht⟩ := h.hull.reflect (fsIter_hasCCC W.M W.B.mem W.B.func _ W.B.index_top)
    W.generic hh ZFSet.sep_subset ⟨p, hp, ZFSet.mem_sep.mpr ⟨W.generic.subset hp, _, _,
      (Book.dom_apply W.B.index_top (W.generic.subset hp) hm).2, rfl, _, _,
      W.decode _ (W.code_mem hp hm), rfl, _, _, rfl, rfl⟩⟩
  obtain ⟨hqa, hqn⟩ := ZFSet.mem_inter.mp ht
  obtain ⟨hqp, _, v, hv, rfl, _, _, hv', rfl, s, J, rfl, rfl⟩ := ZFSet.mem_sep.mp hqa
  have hd := mem_dom.mpr ⟨_, hv⟩
  refine ⟨_, hq, hqn, hd, ?_⟩
  rw [← apply_eq_of_mem ((mem_fsDomain aleph2In_mem).mp hqp).2.2.1 hv] at hv'
  exact ((W.codes_spec a).unique (W.decode _ (W.code_mem hq hd)) hv').1

/-- All the old data that the reflected condition needs to extend at one coordinate. -/
def Copies (W : Run.{u}) (p β q : ZFSet.{u}) :=
  β ∈ dom q ∧ (W.Ordinary β → W.seq p β ⊆ W.seq q β) ∧
    ∀ a ∈ W.κ, β = W.last a → W.points p a ⊆ W.points q a

/-- The requirements on the copied entries persist under strengthening in G. -/
theorem Copies.mono {u : ZFSet.{u}} (h : W.Copies p β q) (hq : q ∈ W.G)
    (hu : u ∈ W.G) (hle : W.Q.Le u q) : W.Copies p β u := by
  have hd := W.supports hle h.1
  refine ⟨hd, fun ho ↦ ?_, ?_⟩
  · have hβ := stage hq h.1
    have hk := Book.res_generic W.B.index_top (W.B.index_lt hβ)
      (W.B.index_subset (W.B.index_lt hβ)) W.generic
    have hh := (W.ordinary_uses hβ ho _ hk _ (W.code_mem hu hd) _ (W.code_mem hq h.1)).mp
      (W.compare hu hle hβ h.1)
    exact fun _ hx ↦ hh (h.2.1 ho hx)
  · rintro a ha rfl
    exact fun _ hi ↦ (W.strengthens hu hq hle ha h.1).1 (h.2.2 a ha rfl hi)

/-- Copy the intersection of the old support with N, retaining any given
previously reflected request. -/
theorem Ready.copy (h : W.Ready N) (hp : p ∈ W.G) (hq : q ∈ W.G) (hn : q ∈ N) :
    ∃ u ∈ W.G, u ∈ N ∧ W.Q.Le u q ∧ ∀ β ∈ dom p, β ∈ N → W.Copies p β u := by
  have hf := IsFiniteIn.finite
    ((mem_fsDomain aleph2In_mem).mp (W.generic.subset hp)).2.2.2
  let F := {β | β ∈ dom p ∧ β ∈ N}
  have hr (β) (hx : β ∈ F) : ∃ u ∈ W.G, u ∈ N.toSet ∧ W.Copies p β u := by
    obtain ⟨hm, hh⟩ := hx
    by_cases ho : W.Ordinary β
    · obtain ⟨u, hu, hun, hβ, he⟩ := reflect_list h hp hm hh
      exact ⟨_, hu, hun, hβ, fun _ ↦ by rw [he],
        fun a ha h' ↦ (ho a ha h').elim⟩
    · unfold Ordinary at ho
      push Not at ho
      obtain ⟨a, ha, rfl⟩ := ho
      obtain ⟨u, hu, hun, hβ, he⟩ := reflect_stem h hp ha hm hh
      refine ⟨_, hu, hun, hβ, fun ho ↦ (ho a ha rfl).elim, ?_⟩
      intro b hb he'
      obtain rfl := (Slots.unique ha hb (ZFSet.mem_insert _ _) (ZFSet.mem_insert _ _) he').1
      rw [he]
  obtain ⟨u, hu, hun, hle, hh⟩ := (W.inside h.hull).meet hq hn
    (hf.subset (show F ⊆ _ from fun _ hx ↦ hx.1)) (W.Copies p)
    (fun _ _ _ _ h1 h2 hle hx ↦ hx.mono h1 h2 hle) hr
  exact ⟨u, hu, hun, hle, fun β hm hn ↦ hh β ⟨hm, hn⟩⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Run
