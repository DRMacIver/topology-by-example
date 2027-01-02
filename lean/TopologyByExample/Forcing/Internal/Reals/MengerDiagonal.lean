/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerFactors
public import TopologyByExample.Forcing.Internal.Reals.MpPreservation
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Sequence.Binary
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A non-Menger product from a dominating family

One factor contains the eventually zero sequences and the other the eventually one
sequences. Their intersection is exactly the family of slow binary reals. In row `n`
the rectangles either witness disagreement of the two coordinates or exhibit two
changes of the first coordinate after `n`. These rectangles cover. Each proposed
selection misses a point on the diagonal, using a real changing too slowly for the
given bounds.

This argument works inside every transitive model in which the dominating number
is at most the reaping number, in particular when the dominating number is ℵ₁.
It gives explicit factors and a sequence of covers in that model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

open TransitiveModel Cylinders

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A x s i n : ZFSet.{u}}

/-- A rectangle visibly witnesses a disagreement or two changes after the given index. -/
@[expose] def RectWitness (n s t : ZFSet.{u}) : Prop :=
  (∃ i ∈ dom s, i ∈ dom t ∧ apply s i ≠ apply t i) ∨
    ∃ k ∈ dom s, ∃ j ∈ k, ∃ i ∈ j, n ⊆ i ∧ Alternates s i j k

/-- The sequence of rectangular covers testing disagreement or two changes of value. -/
@[expose] noncomputable def diagonalCover : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega, ∃ s ∈ rndBinSeqs, ∃ t ∈ rndBinSeqs,
    p = ZFSet.pair n (ZFSet.pair s t) ∧ RectWitness n s t)
    (ZFSet.prod ZFSet.omega (ZFSet.prod rndBinSeqs rndBinSeqs))

/-- The same code for the diagonal cover belongs to every model. -/
theorem diagonalCover_mem :
    diagonalCover ∈ powersetIn M (ZFSet.prod ZFSet.omega (ZFSet.prod rndBinSeqs rndBinSeqs)) := by
  refine (mem_powersetIn (prod_mem omega_mem (prod_mem rndBinSeqs_mem rndBinSeqs_mem))).mpr
    ⟨?_, ZFSet.sep_subset⟩
  unfold diagonalCover RectWitness Alternates
  in_model

private theorem mem_diagonalCover {t : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hs : s ∈ rndBinSeqs)
    (ht : t ∈ rndBinSeqs) : ZFSet.pair n (ZFSet.pair s t) ∈ diagonalCover ↔ RectWitness n s t := by
  refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
    ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩⟩, n, hn, s, hs, t, ht, rfl, h⟩⟩
  obtain ⟨-, m, -, u, -, v, -, he, h⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact h

private theorem alternates_iff {j k : ZFSet.{u}} (hx : x ∈ cantorRealsIn M)
    (hs : s ∈ rndBinSeqs) (hsx : s ⊆ x) (hk : k ∈ dom s) (hj : j ∈ k) (hi : i ∈ j) :
    Alternates s i j k ↔ Alternates x i j k := by
  have ho := isOrdinal_omega.mem (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs hs))
  have hj' := ho.isTransitive _ hk hj
  unfold Alternates
  rw [agree hx hs hsx hk, agree hx hs hsx hj', agree hx hs hsx (ho.isTransitive _ hj' hi)]

private theorem mem_of_both (hx : x ∈ side M A ∅) (hy : x ∈ side M A (zfNat 1)) : x ∈ A := by
  by_contra h
  obtain ⟨a, ha, h0⟩ := (mem_side.mp hx).2.resolve_left h
  obtain ⟨b, hb, h1⟩ := (mem_side.mp hy).2.resolve_left h
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  have hn := zfNat_mem_omega.{u} (max a b)
  exact empty_ne_zfNat_one ((h0 _ hn (zfNat_subset_iff.mpr (le_max_left _ _))).symm.trans
    (h1 _ hn (zfNat_subset_iff.mpr (le_max_right _ _))))

/-- The disagreement and two-change rectangles cover the whole product in every row. -/
theorem BlockFamily.covers (h : BlockFamily M A) :
    CoversProduct (side M A ∅) (side M A (zfNat 1)) diagonalCover := by
  intro n hn x hx y hy
  have hxc := (mem_side.mp hx).1
  have hyc := (mem_side.mp hy).1
  by_cases he : x = y
  · subst y
    have hxA := mem_of_both hx hy
    obtain ⟨i, hi, hni, hi0⟩ := h.both x hxA _ zero_mem_two n hn
    obtain ⟨j, hj, hij, hj1⟩ := h.both x hxA _ zfNat_one_mem_two _ (ZFSet.omega_succ hi)
    obtain ⟨k, hk, hjk, hk0⟩ := h.both x hxA _ zero_mem_two _ (ZFSet.omega_succ hj)
    obtain ⟨s, hs, hsx, hks⟩ := exists_prefix hxc hk
    have hji := hij (ZFSet.mem_insert _ _)
    have hkj := hjk (ZFSet.mem_insert _ _)
    refine ⟨s, hs, s, hs, (mem_diagonalCover hn hs hs).mpr
      (.inr ⟨k, hks, j, hkj, i, hji, hni, (alternates_iff hxc hs hsx hks hkj hji).mpr ?_⟩),
      hsx, hsx⟩
    rw [Alternates, hi0, hj1, hk0]
    exact ⟨empty_ne_zfNat_one, Ne.symm empty_ne_zfNat_one⟩
  · have hdiff : ∃ i ∈ ZFSet.omega, apply x i ≠ apply y i := by
      by_contra! h'
      exact he (isFunc_ext (mem_cantorRealsIn.mp hxc).2 (mem_cantorRealsIn.mp hyc).2 h')
    obtain ⟨i, hi, hxy⟩ := hdiff
    obtain ⟨s, hs, hsx, his⟩ := exists_prefix hxc hi
    obtain ⟨t, ht, hty, hit⟩ := exists_prefix hyc hi
    refine ⟨s, hs, t, ht, (mem_diagonalCover hn hs ht).mpr (.inl ⟨i, his, hit, ?_⟩), hsx, hty⟩
    rwa [agree hxc hs hsx his, agree hyc ht hty hit]

/-- Every internal selection misses some diagonal point. -/
theorem BlockFamily.not_selects (h : BlockFamily M A) {f : ZFSet.{u}}
    (hf : f ∈ omegaFunsIn M) :
    ¬ SelectsProduct (side M A ∅) (side M A (zfNat 1)) diagonalCover f := by
  obtain ⟨x, hx, hslow⟩ := h.slow f hf
  have hxc := h.binary hx
  have hx' (b) : x ∈ side M A b := mem_side.mpr ⟨hxc, .inl hx⟩
  intro hsel
  obtain ⟨n, hn, s, hs, t, ht, hp, ⟨hsx, htx⟩, hlen, -⟩ := hsel x (hx' _) x (hx' _)
  rcases (mem_diagonalCover hn hs ht).mp hp with ⟨i, his, hit, hne⟩ | ⟨k, hk, j, hj, i, hi, hni, h⟩
  · exact hne ((agree hxc hs hsx his).trans (agree hxc ht htx hit).symm)
  · have hkw := isOrdinal_omega.isTransitive _ (apply_mem_codomain (mem_omegaFunsIn.mp hf).2 hn)
      (hlen hk)
    exact hslow n hn k hkw (hlen hk) j hj i hi hni
      ((alternates_iff hxc hs hsx hk hj hi).mp h)

/-- The two factors supplied by the family witness failure of productivity. -/
theorem BlockFamily.counterexample (h : BlockFamily M A) :
    Counterexample M (side M A ∅) (side M A (zfNat 1)) := by
  refine ⟨h.side_mem zero_mem_two, h.side_mem zfNat_one_mem_two, h.menger_side zero_mem_two,
    h.menger_side zfNat_one_mem_two, fun hp ↦ ?_⟩
  obtain ⟨f, hf, hsel⟩ := hp diagonalCover diagonalCover_mem h.covers
  exact h.not_selects hf hsel

/-- Productivity fails if the dominating number is at most the reaping number. -/
theorem not_of_dominatingLeReaping (hd : DominatingLeReaping M) : ¬ Mp M :=
  let ⟨_, h⟩ := exists_blockFamily hd
  not_iff.mpr ⟨_, _, h.counterexample⟩

/-- Inside any model with dominating number ℵ₁, Menger productivity fails. -/
theorem not_of_dominatingNumberEqAleph1In (hd : DominatingNumberEqAleph1In M) : ¬ Mp M :=
  not_of_dominatingLeReaping (.of_aleph1 hd)

/-- A block family exists in every model of CH. -/
theorem exists_blockFamily_of_chIn (hc : CHIn M) : ∃ A, BlockFamily M A :=
  exists_blockFamily (.of_aleph1 (chIn_implies_dominatingNumberEqAleph1In hc))

/-- In particular CH gives a counterexample in the same model. -/
theorem not_of_chIn (h : CHIn M) : ¬ Mp M :=
  not_of_dominatingNumberEqAleph1In (chIn_implies_dominatingNumberEqAleph1In h)

assert_standard_axioms not_of_dominatingLeReaping
assert_standard_axioms not_of_dominatingNumberEqAleph1In

end TopologyByExample.Forcing.Internal.Mp
