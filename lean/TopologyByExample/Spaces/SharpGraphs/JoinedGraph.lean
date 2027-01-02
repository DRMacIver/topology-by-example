/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SharpGraphs.PrimePieces
public import TopologyByExample.Theorems.HomeomorphismPieces.CutPoint
import TopologyByExample.Theorems.HomeomorphismPieces.SumGroups
import TopologyByExample.Theorems.HomeomorphismPieces.PointAtZeroGroups
import TopologyByExample.Spaces.SharpGraphs.SharpAlgebra

/-!
# Two uniquely homogeneous graphs joined at a point

We take uniquely homogeneous spaces whose homeomorphism groups have exponent two and three, and
join them at a new point. The space obtained is connected and metrizable, all its homeomorphisms
fix the new point, and the homeomorphism group is the product of the groups of the two pieces. So
it is an uncountable abelian group of exponent six, and there are three orbits. Two families of
homeomorphisms of the first piece converge to the identity and leave small neighbourhoods of the
new point invariant, while their compositions do not converge to the identity. So the
homeomorphism group is not a topological group in the compact-open topology.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.SharpGraphs

open CutPoint SumPieces PointAtZero

namespace JoinedGraph

/-- The exponents two and three. -/
def prime : Bool → Nat.Primes
  | true => ⟨2, Nat.prime_two⟩
  | false => ⟨3, Nat.prime_three⟩

/-- The two pieces. -/
abbrev Piece (b : Bool) : Type := PrimeGraph (prime b) ℕ

noncomputable instance (b : Bool) : MetricSpace (Piece b) := metrizableSpaceMetric _

/-- The function on a piece whose small values describe the neighbourhoods of the new point. -/
noncomputable def height (b : Bool) : Height (Piece b) := PrimeGraph.height (prime b)

end JoinedGraph

open JoinedGraph

/-- The uniquely homogeneous graphs of exponent two and three, joined at a new point. -/
abbrev JoinedGraph : Type := Join JoinedGraph.height

namespace JoinedGraph

/-- The sum of the two pieces. -/
private abbrev Sum : Type := Σ b, Piece b

attribute [local instance] Metric.Sigma.metricSpace

private theorem height_lt (b : Bool) : ∀ ε > 0, ∃ x, (height b).toFun x < ε :=
  PrimeGraph.exists_height_lt (prime b)

private theorem distinct (b c : Bool) (h : Nonempty (Piece b ≃ₜ Piece c)) : b = c := by
  have h1 := congrArg Subtype.val (PrimeGraph.eq_of_homeomorph ℕ h.some)
  revert h1
  clear h
  cases b <;> cases c <;> decide

private theorem splits : Splits Piece := exists_restrict distinct

private theorem fixes (f : JoinedGraph ≃ₜ JoinedGraph) : f (Join.pt height) = Join.pt height :=
  Join.fixes_pt (fun b ↦ PrimeGraph.noCut (prime b) ℕ) height_lt f

private theorem height_homeo (g : Sum ≃ₜ Sum) : ∀ ε > 0, ∃ δ > 0, ∀ x,
    (sumHeight height).toFun x < δ → (sumHeight height).toFun (g x) < ε := by
  obtain ⟨r, hr⟩ := splits g
  have h1 : g = sumMap r := Homeomorph.ext fun x ↦ hr x.1 x.2
  rw [h1]
  exact sumHeight_sumMap (fun b ↦ PrimeGraph.height_homeo (prime b)) r

instance : Nonempty JoinedGraph := ⟨Join.pt height⟩

/-- The function that describes the neighbourhoods of the new point is given by a series over a
dense sequence of the piece. It is continuous and positive, and its infimum is zero. The
homeomorphisms of the piece map points with small values to points with small values. -/
theorem height_spec (b : Bool) :
    (∃ c : ℕ → Piece b, DenseRange c ∧ ∀ x, (height b).toFun x = ∑' n, (1 / 2 : ℝ) ^ n *
      max 0 (1 - ‖PrimeGraph.row (prime b) x - PrimeGraph.row (prime b) (c n)‖)) ∧
    Continuous (height b).toFun ∧ (∀ x, 0 < (height b).toFun x) ∧
    (∀ ε > 0, ∃ x, (height b).toFun x < ε) ∧
    ∀ (f : Piece b ≃ₜ Piece b), ∀ ε > 0, ∃ δ > 0, ∀ x, (height b).toFun x < δ →
      (height b).toFun (f x) < ε :=
  ⟨⟨_, denseRange_denseSeq _, fun x ↦ by simp only [← dist_eq_norm]; rfl⟩, (height b).cont,
    (height b).pos, height_lt b, PrimeGraph.height_homeo (prime b)⟩

/-- Every homeomorphism fixes the new point and maps each piece onto itself, where it is a
homeomorphism. Conversely, the common extension of homeomorphisms of the pieces that fixes the new
point is a homeomorphism. -/
theorem homeomorphisms :
    (∀ f : JoinedGraph ≃ₜ JoinedGraph, f (Join.pt height) = Join.pt height ∧
      (∀ b, f '' range (Join.incl height b) = range (Join.incl height b)) ∧
      ∃ r : ∀ b, Piece b ≃ₜ Piece b, ∀ b x, f (Join.incl height b x) = Join.incl height b (r b x)) ∧
    ∀ r : ∀ b, Piece b ≃ₜ Piece b, ∃ f : JoinedGraph ≃ₜ JoinedGraph,
      f (Join.pt height) = Join.pt height ∧
      ∀ b x, f (Join.incl height b x) = Join.incl height b (r b x) := by
  refine ⟨fun f ↦ ?_, fun r ↦ ⟨Ext.mapHomeo (sumMap r) (height_homeo _) (height_homeo _), rfl,
    fun _ _ ↦ rfl⟩⟩
  obtain ⟨g, hg⟩ := Ext.exists_restrict (fixes f)
  obtain ⟨r, hr⟩ := splits g
  have h1 (b : Bool) (x : Piece b) : f (Join.incl height b x) = Join.incl height b (r b x) :=
    (hg ⟨b, x⟩).trans (congrArg _ (hr b x))
  refine ⟨fixes f, fun b ↦ ?_, r, h1⟩
  rw [← range_comp, show f ∘ Join.incl height b = Join.incl height b ∘ r b from funext (h1 b),
    (r b).surjective.range_comp]

/-- The space is metrizable. -/
theorem metrizableSpace : MetrizableSpace JoinedGraph := inferInstance

/-- The space is connected. -/
theorem preconnectedSpace : PreconnectedSpace JoinedGraph := Join.preconnectedSpace height_lt

/-- The homeomorphism group is abelian. -/
theorem abelian : AbelianHomeomorphismGroup JoinedGraph :=
  Ext.abelian fixes (abelian_sigma splits fun _ ↦ QuadraticGraph.abelian _ _ _ _)

/-- The homeomorphism group has exponent six. -/
theorem torsion : TorsionHomeomorphismGroup JoinedGraph := by
  refine Ext.torsion fixes ⟨fun f ↦ ⟨6, by norm_num, funext fun ⟨b, x⟩ ↦ ?_⟩⟩
  obtain ⟨r, hr⟩ := splits f
  have h2 : (r b : Piece b → Piece b)^[6] = id := by
    obtain ⟨m, hm⟩ : ((prime b : Nat.Primes) : ℕ) ∣ 6 := by
      cases b
      · exact ⟨2, rfl⟩
      · exact ⟨3, rfl⟩
    rw [hm, iterate_mul, PrimeGraph.exponent, iterate_id]
  rw [iterate_sigma hr, h2]
  rfl

/-- Every homeomorphism fixes the new point. -/
theorem fixedPoint : HomeomorphismFixedPointProperty JoinedGraph := ⟨fun f ↦ ⟨_, fixes f⟩⟩

private theorem exists_move (b : Bool) (x y : Piece b) :
    ∃ f : JoinedGraph ≃ₜ JoinedGraph, f (Join.incl height b x) = Join.incl height b y := by
  obtain ⟨g, hg, -⟩ :=
    (QuadraticGraph.uniquelyHomogeneous (Triv (ZMod (prime b))) Unit ℕ Empty).out x y
  let G : Sum ≃ₜ Sum := sumMap (update (fun _ ↦ .refl _) b g)
  refine ⟨Ext.mapHomeo G (height_homeo G) (height_homeo G.symm), ?_⟩
  refine congrArg (Ext.of (φ := sumHeight height)) ((sumMap_apply _ b x).trans ?_)
  rw [update_self, hg]

/-- There are three orbits. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace JoinedGraph := by
  refine ⟨Finite.of_surjective (fun b : Option Bool ↦ (⟦b.elim (Join.pt height) fun i ↦
    Join.incl height i (Classical.arbitrary _)⟧ : Quotient (homeoOrbitSetoid JoinedGraph))) ?_⟩
  refine Quotient.ind fun x ↦ ?_
  rcases Join.cases' x with rfl | ⟨i, y, rfl⟩
  · exact ⟨none, rfl⟩
  · obtain ⟨f, hf⟩ := exists_move i (Classical.arbitrary _) y
    exact ⟨some i, Quotient.sound ⟨f, hf⟩⟩

/-- The homeomorphism group is uncountable. -/
theorem not_countableHomeo : ¬CountableHomeomorphismGroup JoinedGraph := by
  intro h
  have := h.out
  obtain ⟨x₀⟩ : Nonempty (Piece true) := inferInstance
  choose f hf using exists_move true x₀
  refine not_countable (α := Piece true) (Injective.countable (f := f) fun y z hyz ↦ ?_)
  exact (Join.isOpenEmbedding_incl true).injective
    ((hf y).symm.trans ((DFunLike.congr_fun hyz _).trans (hf z)))

/-- The space is not homogeneous. -/
theorem not_homogeneous : ¬HomogeneousSpace JoinedGraph := by
  intro h
  obtain ⟨f, hf⟩ := h.out (Join.pt height) (Join.incl height true (Classical.arbitrary _))
  exact Join.incl_ne_pt _ _ (hf.symm.trans (fixes f))

/-- The orbit of the new point is not open. -/
theorem not_openOrbits : ¬OpenOrbitsSpace JoinedGraph := by
  intro h
  have h1 : {y | ∃ f : JoinedGraph ≃ₜ JoinedGraph, f (Join.pt height) = y} =
      {Join.pt height} := by
    ext y
    exact ⟨fun ⟨f, hf⟩ ↦ hf.symm.trans (fixes f), fun h ↦ ⟨.refl _, h.symm⟩⟩
  obtain ⟨_, hx, y, rfl⟩ :=
    mem_closure_iff.1 (Join.pt_mem_closure height_lt true) _ (h1 ▸ h.out _) rfl
  exact Join.incl_ne_pt _ y hx

/-- The space is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace JoinedGraph :=
  Ext.not_cdh fixes (fun ε hε ↦ (height_lt true ε hε).elim fun x hx ↦ ⟨⟨true, x⟩, hx⟩)
    (not_cdh_sigma true (not_cdh_of_uniquelyHomogeneous inferInstance inferInstance) splits)

/-- The homeomorphism group is not a topological group in the compact-open topology. -/
theorem not_compactOpen : ¬CompactOpenHomeoGroup JoinedGraph := by
  obtain ⟨ι, l, s, t, o, hs, ht, hs', ht', hst⟩ := PrimeGraph.exists_discontinuous (prime true)
  let G (g : Piece true ≃ₜ Piece true) : Sum ≃ₜ Sum := sumMap (update (fun _ ↦ .refl _) true g)
  have hG (g : Piece true ≃ₜ Piece true) (x : Piece true) : G g ⟨true, x⟩ = ⟨true, g x⟩ := by
    rw [sumMap_apply, update_self]
  have hG' (g : Piece true ≃ₜ Piece true) (h : ∀ x, (height true).toFun (g x) =
      (height true).toFun x) (x : Sum) :
      (sumHeight height).toFun (G g x) = (sumHeight height).toFun x := by
    obtain ⟨_ | _, x⟩ := x
    · exact congrArg _ (sumMap_apply _ _ _)
    · rw [hG]
      exact h x
  let : TopologicalSpace (Piece true ≃ₜ Piece true) := compactOpenHomeoTopology _
  have hlim {r : ι → Piece true ≃ₜ Piece true}
      (h : Tendsto (fun i ↦ (r i).toContinuousMap) l (𝓝 (ContinuousMap.id (Piece true)))) :
      Tendsto (fun i ↦ (G (r i)).toContinuousMap) l (𝓝 (ContinuousMap.id Sum)) := by
    have h1 : Tendsto r l (𝓝 (Homeomorph.refl (Piece true))) := by
      rw [nhds_induced, tendsto_comap_iff]
      exact h
    have h2 := ((continuous_sumMap_update (A := Piece) true).tendsto _).comp h1
    have h3 : G (Homeomorph.refl (Piece true)) = Homeomorph.refl Sum := Homeomorph.ext fun x ↦ by
      refine (sumMap_apply _ _ _).trans ?_
      rw [update_eq_self (f := fun b ↦ Homeomorph.refl (Piece b))]
      rfl
    change Tendsto _ l (𝓝 (G (Homeomorph.refl (Piece true))).toContinuousMap) at h2
    rw [h3] at h2
    exact h2
  refine Ext.not_compactOpen height_homeo (s := fun i ↦ G (s i)) (t := fun i ↦ G (t i))
    (o := ⟨true, o⟩) (hs.mono fun i hi ↦ hG' _ hi) (ht.mono fun i hi ↦ hG' _ hi) (hlim hs')
    (hlim ht') fun h ↦ hst ?_
  refine (IsOpenEmbedding.sigmaMk (σ := Piece) (i := true)).isInducing.tendsto_nhds_iff.2
    (h.congr fun i ↦ ?_)
  rw [hG, hG]
  rfl

end JoinedGraph

end TopologyByExample.SharpGraphs
