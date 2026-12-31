/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Early
public import TopologyByExample.Forcing.FreeHechler.Tests
public import TopologyByExample.Forcing.CoherentNormality.Prediction
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Separation in the free set and Hechler iteration

Suppose a condition forces a normalisation and a stronger one forces failure of a cut.
Prescribe the stronger condition only on one side of the pair. Both sides satisfy the
normalisation, and their maximum neighbourhood index at the offending point witnesses
a cut on the first side.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentNormality ForcingPoset

namespace Book

variable {M : CTM.{u}} {B : Book M} {A : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Mixed iterations with these presentations force the separation principle. -/
theorem HasPresentations.separation (h : B.HasPresentations A)
    (good : ∀ β ∈ aleph2In M.carrier, B.Good β)
    (hg : IsGeneric (B.poset B.index_top) G) : SeparationPrincipleIn (M.extend _ hg).carrier := by
  let P := B.poset B.index_top
  let W := aleph1In M.carrier
  intro E hE hm
  rw [B.aleph1_stage _ hg] at hm ⊢
  obtain ⟨γ, hγ, σ, _, he, hσ⟩ := early_relation hg (empty_mem _) (ZFSet.empty_subset _) hE
  have m : Monotone₄ W ZFSet.omega (σ.eval hg) := by
    intro a ha i hi b hb j hj k hk l hl hki hlj h
    exact (he a ha k hk b hb l (omega_subset_aleph1In hl)).mp
      (hm _ ha _ hi _ hb _ hj _ hk _ hl hki hlj
        ((he a ha i hi b hb j (omega_subset_aleph1In hj)).mpr h))
  obtain ⟨T, hT, tests⟩ := h.tests good hg hγ
  refine ⟨_, T.eval_mem hg, hT, fun p hp hpf hn ↦ ?_⟩
  have hn' : Normalises W ZFSet.omega (σ.eval hg) (T.eval hg) p := by
    intro a ha b hb hb' i hi j hj hai hbj
    have h := hn _ ha _ hb hb' i hi j hj hai hbj
    exact ⟨fun h' ↦ h.1 ((he a (hT ha) i hi b hb j (omega_subset_aleph1In hj)).mpr h'),
      fun h' ↦ h.2 ((he b hb j hj a (hT ha) i (omega_subset_aleph1In hi)).mpr h')⟩
  obtain ⟨τ, rfl⟩ := (Name.mem_extension_iff hg).mp hp
  have hf := P.cone_of_bounded [τ, σ, T, P.checkName aleph1In_mem, P.checkName omega_mem]
    ((PureDelta0.isFunc 3 4 0).and (normalises_def 3 4 1 2 0)) hg
  simp only [forcing_simps] at hf
  obtain ⟨c, hc, hf⟩ := hf ⟨hpf, hn'⟩
  obtain ⟨f, hfm, hff, hpair⟩ := tests c hc [τ]
  refine ⟨f, hfm, hff, fun d hd hcl g hg' hgd ↦ ?_⟩
  rcases ZFSet.eq_empty_or_nonempty d with rfl | ⟨a, ha⟩
  · exact ⟨_, ZFSet.omega_zero, fun _ hb ↦ (ZFSet.notMem_empty _ hb).elim⟩
  have hs := isOrdinal_aleph1In.isTransitive _ hd
  suffices ∃ j ∈ ZFSet.omega, ∀ b ∈ d, ∀ i ∈ ZFSet.omega, ZFSet.pair b i ∈ τ.eval hg →
      ¬ Rel₄ (σ.eval hg) b i g j by
    obtain ⟨j, hj, h⟩ := this
    exact ⟨j, hj, fun b hb i hi hp he' ↦ h b hb i hi hp
      ((he b (hs hb) i hi g hg' j (omega_subset_aleph1In hj)).mp he')⟩
  by_contra hbad
  have hh := (cone% P [p := τ, s := σ, u := P.checkName (trans aleph1In_mem hd),
      v := P.checkName (trans aleph1In_mem hg')] in _V =>
    ¬ ∃ j ∈ ZFSet.omega, ∀ b ∈ u, ∀ i ∈ ZFSet.omega, ZFSet.pair b i ∈ p →
      ZFSet.pair (ZFSet.pair b i) (ZFSet.pair v j) ∉ s) hg
  simp only [forcing_simps] at hh
  obtain ⟨q, hq, hq'⟩ := hh hbad
  obtain ⟨p, hp, hpc, hpq⟩ := hg.directed hc hq
  obtain ⟨L, R, hl, hr, hpl, hcr, el, er, same, sameT, flip⟩ :=
    hpair d hd ⟨⟨a, hs ha, ha⟩, hcl⟩ g hg' hgd p hp hpc
  have left := hf L hl (hl.upward hpl (hg.subset hc) hpc)
  have right := hf R hr hcr
  have bad := hq' L hl (hl.upward hpl (hg.subset hq) hpq)
  rw [(hσ _ hl el).1] at left bad
  rw [(hσ _ hr er).1] at right
  have hτ := same τ (.head _) (isFunction_of_isFunc left.1) (isFunction_of_isFunc right.1)
  exact bad (left.2.cut_of_opposite right.2 m hs hg' left.1 right.1
    (fun b hb i hi ↦ (hτ b hb i (omega_subset_aleph1In hi)).1.mp)
    (fun _ _ _ _ _ _ h ↦ h) sameT flip)

end Book

end TopologyByExample.Forcing
