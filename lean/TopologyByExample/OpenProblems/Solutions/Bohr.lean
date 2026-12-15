/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.Bohr.Product
public import TopologyByExample.OpenProblems.Solutions.Bohr.Degree
public import TopologyByExample.OpenProblems.Solutions.Bohr.Slices
public import TopologyByExample.OpenProblems.Solutions.Bohr.Offsets
public import TopologyByExample.OpenProblems.Solutions.Bohr.Family
public import TopologyByExample.OpenProblems.Solutions.Bohr.Parameters

/-!
# TBE-OP-0050: a syndetic set whose differences contain no Bohr neighbourhood

We follow *A Bohr recurrent set of integers with a finitely colorable
distance graph*, [Hexagon 2612.01885v1](https://hexagonmath.org/2612.01885v1),
submitted by Ryan Alweiss (2026). The preprint reports generation by OpenAI
Codex GPT-6.3 Astra Persistent. Its Corollary 2 is the conclusion needed here.

The modules in the Bohr directory give a self-contained variant of the argument.
A mixed-radix construction transfers finite cyclic colourings to the integers.
The cyclic examples are built from products with one exceptional axis per level.
A common offset choice controls the size of connected level slices, which can
therefore be coloured by the local rule. We use a different local rule, based
on a quaternion polynomial and contraction, in place of the obstruction
argument in §7. Other changes include sparse approximation by lifting into
Euclidean space in §5.1, deterministic step selection in §5.3 and four-point
offsets with a direct counting proof of anti-concentration in §6.1.

The target only asks for a syndetic set. The resulting palette has 192
colours at the finite cyclic stage. The proof makes no computability claim.

This formalization was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section


/-- Each rotation test has a sufficiently large finite cyclic product with
one permitted exceptional axis at each level. -/
public theorem axis_tests {n d : ℕ} (hn : 0 < n) {δ : ℝ} (hδ : 0 < δ) : AxisTests n d δ := by
  classical
  obtain ⟨L,m,_,hfamily⟩ := family (n := n) (d := d) hδ
  obtain ⟨K,hK⟩ := parameters n d L m
  obtain ⟨N,hN⟩ := small_colors K
  obtain ⟨p,hp,⟨s⟩⟩ := hK N
  obtain ⟨V,hg,hf,hc,B,θ,hodd,hcop,htests,hcard,hB,hl,hθ⟩ :=
    hfamily p s.b s.w s.hw s.hsep s.hb s.hslots s.hdim s.hg s.hm s.ha
  let X := (i : Fin n) → V i
  have hv : n * Fintype.card X < 2 ^ s.T := by
    rw [Fintype.card_pi]
    exact (Nat.mul_le_mul_left _ (Finset.prod_le_prod (fun i _ => hcard i))).trans_lt s.hv
  have hb (k : Fin n) (x : X) :
      Nat.card {y // Reach (IntervalEdge B 0 k.val) (2 * n + 1) x y} ≤ s.D k := by
    obtain ⟨M,hM,hle⟩ := s.hprefix k
    exact (ball_size B (fun i hi => (hB i).trans (hM i hi)) x _).trans hle
  have hsmall (k : Fin n) (x : X) (i : Fin n) (hi : k.val ≤ i.val + 1) :
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * (2 * (s.D k) ^ 2)) *
        (2 * (n * (2 * L + 2)) + 1) ≤ s.w i := by
    have hstep (j : Fin n) (hj : j.val < i.val + 1) : (B j).card ≤ (s.b i) ^ (6 + 2 * L) := by
      refine (hB j).trans (Nat.pow_le_pow_left ?_ _)
      rcases (show j ≤ i by omega).eq_or_lt with rfl | h
      · exact le_rfl
      have := s.hsep j i h
      omega
    exact (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _
      (ball_size B hstep x n))).trans (s.hsmall k i hi)
  obtain ⟨F,R,hR,hs,ha⟩ := choose_waves B (L := L) s.w s.D θ s.ht s.hd s.hw hv hb hsmall hθ
  have hball (x : X) (k : Fin n) :
      Nat.card {y // Reach (IntervalEdge B 0 k.val) n x y} ≤ s.T := by
    have hh : {y : X | Reach (IntervalEdge B 0 k.val) n x y} ⊆
        {y | Reach (IntervalEdge B 0 k.val) (2 * n + 1) x y} :=
      fun _ h => Reach.mono h (by omega)
    exact (Nat.card_mono (Set.toFinite _) hh).trans ((hb k x).trans (s.hdT k))
  obtain ⟨t,c,he⟩ := colour_slices hn B F R hR hs (fun k _ => ha k) hball hl
    (fun Y _ r hY => hN p hp Y r (hY.trans s.hp))
  exact ⟨V,hg,hf,hc,(fun i => B i),t,c,hodd,hcop,htests,he⟩

/-- The difference set of a syndetic set of integers need not be a Bohr
neighbourhood of zero. -/
public theorem op0050 : ¬ Opit2Ch38To55.PestovSyndeticDifferenceSetBohrNeighborhood :=
  not_syndetic_of_cyclic (cyclic_of_axes (fun _ _ _ hn hδ => axis_tests hn hδ))

end
end TopologyByExample.OpenProblems.Solutions.Bohr
