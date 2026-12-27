/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowHandleFixed
public import TopologyByExample.Spaces.BlowUp.BlowAroundFixed
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LeafBundle024

/-!
# Adding two odd generators to the manifolds around finite orders

At each dimension at least eight in the sequence, use spheres of
dimensions three and the complementary dimension. The fundamental group
and torsion data are unchanged. Starting with a rationally acyclic
realization gives a homogeneous manifold separating the fixed-point
properties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BlowUp.Around

open CWTube CWComplexes McCord LocalModels

variable (P : Type) [PartialOrder P] [Fintype P] [PathConnectedSpace (Realization P)] (r : ℕ)

attribute [local instance] compact_original t2_original path_original

/-- The original manifold of face pairs is homogeneous. -/
theorem homogeneous_original : HomogeneousSpace (M P r) :=
  LocalModels.homogeneous ⟨2 * (m P r + 1), chart_original P r⟩

attribute [local instance] homogeneous_original

/-- Any positive pair of complementary dimensions can be used in the
sphere product. -/
def handle {k l : ℕ} (hk : 0 < k) (hl : 0 < l) (hd : k + l = 2 * (m P r + 1)) :
    Handle (ball P r) k l := by
  let hs := chain_bound (core P r) (vertices P r)
  let o := simplexOutside (chamber P r) hs
  refine Handle.ofOutside o ?_ hk hl hd
  intro i
  change Rest (chamber P r) at i
  change i.val.card - 1 ≤ _
  have h := hs _ i.property.1
  omega

namespace Handled

/-- The dimension complementary to the three-sphere, at least five. -/
def k := 4 * (Fintype.card P / 4 + r) + 5

omit [PartialOrder P] [PathConnectedSpace (Realization P)] in
theorem dim : k P r + 3 = 2 * (m P (r + 1) + 1) := by
  unfold m k
  omega

omit [PartialOrder P] [PathConnectedSpace (Realization P)] in
theorem five : 5 ≤ k P r := by unfold k; omega

omit [PartialOrder P] [PathConnectedSpace (Realization P)] in
theorem odd_k : Odd (k P r) := by
  refine ⟨2 * (Fintype.card P / 4 + r) + 2, ?_⟩
  unfold k
  omega

omit [PartialOrder P] [PathConnectedSpace (Realization P)] in
theorem distinct : k P r ≠ 3 := by have := five P r; omega

/-- Choose the sphere product and joining cylinder. -/
def data : Handle (ball P (r + 1)) (k P r) 3 :=
  handle P (r + 1) (by have := five P r; omega) (by decide) (dim P r)

/-- The blown-up connected sum. -/
abbrev T := (data P r).T

theorem cw : CWComplexSpace (T P r) := (data P r).cw

theorem compact : CompactSpace (T P r) := (data P r).compact

theorem path : PathConnectedSpace (T P r) := (data P r).path

theorem connected : PreconnectedSpace (T P r) := (data P r).connected

theorem nonempty : Nonempty (T P r) := (data P r).nonempty

theorem homogeneous : HomogeneousSpace (T P r) := (data P r).homogeneous

theorem manifold : Manifold false (T P r) := (data P r).manifold

theorem not_aspherical : ¬AsphericalSpace (T P r) :=
  (data P r).not_aspherical (odd P (r + 1)).pos

theorem no_fixed : ¬FixedPointProperty (T P r) := (data P r).no_fixed

attribute [local instance] cw compact path Around.path

/-- Neither modification changes the fundamental group of the order complex. -/
theorem pi (x : T P r) :
    ∃ p : Realization P, Nonempty
      (FundamentalGroup (T P r) x ≃* FundamentalGroup (Realization P) p) := by
  let h := data P r
  let a := h.pi (by have := five P r; omega) (by decide) x
  let y := CWConnectedSum.fst h.a (CWConnectedSum.productAttach (k P r) 3) (down h.c x)
  let b := piEquiv (core P (r + 1)) (unused P (r + 1)) y
  let z := projection (core P (r + 1)) (Realization.comparison y)
  exact (flags_pi P (extra P (r + 1)) (enough P (r + 1)) z).imp fun _ e ↦
    e.map fun f ↦ (a.trans b).trans f

theorem simply_iff : SimplyConnectedSpace (T P r) ↔ SimplyConnectedSpace (Realization P) :=
  Groups.simply (pi P r)

theorem abelian_iff :
    AbelianFundamentalGroupSpace (T P r) ↔ AbelianFundamentalGroupSpace (Realization P) :=
  Groups.abelian (pi P r)

theorem finite_iff :
    FiniteFundamentalGroupSpace (T P r) ↔ FiniteFundamentalGroupSpace (Realization P) :=
  Groups.finite (pi P r)

theorem torsionFree_iff :
    TorsionFreeFundamentalGroupSpace (T P r) ↔ TorsionFreeFundamentalGroupSpace (Realization P) :=
  Groups.torsionFree (pi P r)

theorem first_iff :
    TrivialFirstHomologySpace (T P r) ↔ TrivialFirstHomologySpace (Realization P) :=
  Groups.first (pi P r)

theorem homology_iff :
    TorsionFreeHomologySpace (T P r) ↔ TorsionFreeHomologySpace (Realization P) :=
  ((data P r).torsion_iff (distinct P r)).trans (Around.homology_iff P (r + 1))

variable (hp : RationallyAcyclicSpace (Realization P))

include hp

/-- The two odd generators and the projective generators. -/
theorem rational :
    RankOneHomology ℚ (T P r) ({3, k P r} ∪ degrees (m P (r + 1) + 1)) :=
  (data P r).rank_one (odd_k P r) (by decide) (distinct P r) (Around.rational P (r + 1) hp)

/-- The Euler characteristic is half the real dimension minus one. -/
theorem characteristic : HasEuler (T P r) (m P (r + 1) : ℤ) :=
  (data P r).characteristic (odd_k P r) (by decide) (distinct P r) (Around.rational P (r + 1) hp)

/-- The different parameters give different homotopy types. -/
theorem parameter {s : ℕ} (e : ContinuousMap.HomotopyEquiv (T P r) (T P s)) : r = s := by
  have he := (characteristic P r hp).unique (HasEulerOver.of_equiv
    (homotopyEquivSingularHomologyEquiv ℚ e) (characteristic P s hp))
  unfold m at he
  omega

theorem nonzero : ¬EulerCharacteristicZeroSpace (T P r) :=
  (data P r).nonzero (odd_k P r) (by decide) (distinct P r) (Around.rational P (r + 1) hp)
    (odd P (r + 1))

theorem not_rationallyAcyclic : ¬RationallyAcyclicSpace (T P r) :=
  (data P r).not_rationallyAcyclic (odd_k P r) (by decide) (distinct P r)
    (Around.rational P (r + 1) hp)

theorem not_hSpace : ¬AdmitsHSpaceStructure (T P r) :=
  (data P r).not_hSpace (odd_k P r) (by decide) (distinct P r) (Around.rational P (r + 1) hp)
    (odd P (r + 1))

/-- Every homeomorphism fixes a point. -/
theorem fixed_homeomorphism : HomeomorphismFixedPointProperty (T P r) :=
  (data P r).fixed_homeomorphism (odd_k P r) (by decide) (distinct P r)
    (Around.rational P (r + 1) hp) (odd P (r + 1))

/-- The same holds with any rationally acyclic compact CW factor. -/
theorem fixed_prod (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y]
    [RationallyAcyclicSpace Y] : HomeomorphismFixedPointProperty (T P r × Y) :=
  (data P r).fixed_prod (odd_k P r) (by decide) (distinct P r) (Around.rational P (r + 1) hp)
    (odd P (r + 1)) Y

end Handled
end TopologyByExample.BlowUp.Around
