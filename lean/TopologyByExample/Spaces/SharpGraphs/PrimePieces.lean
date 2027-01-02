/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SharpGraphs.NoCut
public import TopologyByExample.Theorems.HomeomorphismPieces.Heights
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.SharpGraphs.RowCompactOpen
import TopologyByExample.Spaces.SharpGraphs.TrivialField
import TopologyByExample.Spaces.SharpGraphs.ZeroModels
import TopologyByExample.Spaces.SharpGraphs.SharpCompactOpen

/-!
# Uniquely homogeneous graphs of prime exponent

For every prime number `p` there is a connected separable metric space without cut points, on which
the homeomorphism group acts sharply transitively and is an abelian group of exponent `p`. The
space carries a continuous positive function with infimum zero that is compatible with all
homeomorphisms. The spaces for different primes are not homeomorphic.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology Filter TopologicalSpace

namespace TopologyByExample.PrimePieces

open SharpGraphs PointAtZero

/-- The properties of the space for the exponent `p`. -/
structure Piece (p : ℕ) (A : Type) [MetricSpace A] : Prop where
  /-- The space is connected. -/
  conn : ConnectedSpace A
  /-- The space is separable. -/
  sep : SeparableSpace A
  /-- The space is uncountable. -/
  unc : Uncountable A
  /-- The homeomorphisms act sharply transitively. -/
  uh : UniquelyHomogeneousSpace A
  /-- The homeomorphisms commute. -/
  abel : AbelianHomeomorphismGroup A
  /-- The exponent of the homeomorphism group. -/
  exponent : ∀ f : A ≃ₜ A, (f : A → A)^[p] = id
  /-- There are no cut points. -/
  noCut : ∀ (P Q : Set A) a, IsClosed P → IsClosed Q → P ∪ Q = univ → P ∩ Q ⊆ {a} →
    P ⊆ {a} ∨ Q ⊆ {a}
  /-- There is a positive function compatible with the homeomorphisms. -/
  height : ∃ φ : Height A, (∀ ε > 0, ∃ x, φ.toFun x < ε) ∧
    ∀ f : A ≃ₜ A, ∀ ε > 0, ∃ δ > 0, ∀ x, φ.toFun x < δ → φ.toFun (f x) < ε

/-- The exponent is determined by the space. -/
theorem Piece.unique {p q : ℕ} (hp : p.Prime) (hq : q.Prime) {A B : Type} [MetricSpace A]
    [MetricSpace B] (hA : Piece p A) (hB : Piece q B) (e : A ≃ₜ B) : p = q := by
  by_contra hpq
  have := hA.unc
  obtain ⟨x, y, hxy⟩ := exists_pair_ne A
  obtain ⟨f, hf, -⟩ := hA.uh.out x y
  have h1 : IsPeriodicPt f p x := congrFun (hA.exponent f) x
  have h2 : IsPeriodicPt f q x := by
    have h3 := congrFun (hB.exponent ((e.symm.trans f).trans e)) (e x)
    have h4 (n : ℕ) : (((e.symm.trans f).trans e : B ≃ₜ B) : B → B)^[n] (e x) = e (f^[n] x) := by
      induction n with
      | zero => rfl
      | succ n ih =>
        rw [iterate_succ_apply', iterate_succ_apply', ih]
        simp
    rw [h4] at h3
    exact e.injective h3
  have h3 := h1.gcd h2
  rw [(Nat.coprime_primes hp hq).2 hpq] at h3
  exact hxy (h3.symm.trans hf)

private theorem hc (p : ℕ) [Fact p.Prime] :
    Compatible (rowQuadratic (Triv (ZMod p)) Unit ℕ) (fun _ ↦ False) () :=
  compatible_row not_false

private theorem metrizable {F : Type} [NormedField F] [TrivialNorm F]
    [CompleteSpace F] (S : RowSkeleton F Unit ℕ Unit ()) :
    MetrizableSpace (Sharp S fun _ ↦ False) := by
  have : MetrizableSpace (finPairs F Unit ℕ) := Topology.IsEmbedding.subtypeVal.metrizableSpace
  have : MetrizableSpace (finSupp F (ℕ × ℕ)) := Topology.IsEmbedding.subtypeVal.metrizableSpace
  exact Topology.IsEmbedding.subtypeVal.metrizableSpace

/-- For every prime number there is a space of that exponent. -/
theorem exists_piece (p : ℕ) (hp : p.Prime) :
    ∃ (A : Type) (_ : MetricSpace A), Piece p A := by
  have : Fact p.Prime := ⟨hp⟩
  let F := Triv (ZMod p)
  have hF : (p : F) = 0 := ZMod.natCast_self p
  obtain ⟨S⟩ := nonempty_rowSkeleton F Unit ℕ Unit ()
  have := separableSpace_finPairs (F := F) (D := Unit) (L := ℕ)
  have ha : Anchored S fun _ ↦ False := anchored_row S fun _ h ↦ (h rfl).elim
  let A := Sharp S fun _ ↦ False
  have hsep : SeparableSpace A := separable_graph _
  have hun : Uncountable A := uncountable_sharp S _
  have hconn : PreconnectedSpace A := preconnectedSpace_of_compatible (hc p)
  have : MetrizableSpace A := metrizable S
  have hvis (f : A ≃ₜ A) (x : A) :
      vis () (f x).val = vis () x.val + vis () (f origin).val := by
    conv_lhs => rw [eq_move (hc p) ha f, move_apply, vis_act, sign_of_not_refl not_false, one_smul]
  let π : A → Grid F ℕ := fun x ↦ (vis () x.val).2.2.1 0
  have hπ : Continuous π := by
    have h1 : Continuous fun x : A ↦ vis () x.val := (continuous_vis ()).comp continuous_subtypeVal
    exact (continuous_apply (A := fun _ : ℕ ↦ Grid F ℕ) 0).comp
      (continuous_fst.comp (continuous_snd.comp (continuous_snd.comp h1)))
  have hheight := exists_height hπ
    ⟨fun m ↦ seedPoint S _ ⟨(0, m), 0⟩, fun y ↦ by
      have h2 : {m : ℕ | π y m ≠ 0}.Finite :=
        ((mem_finPairs.mp (y.val.1 ()).2.property).1.image Prod.snd).subset fun m hm ↦
          ⟨(0, m), hm, rfl⟩
      have h3 := h2.compl_mem_cofinite
      rw [Nat.cofinite_eq_atTop] at h3
      filter_upwards [h3] with m hm
      have hm' : π y m = 0 := by
        by_contra h
        exact hm h
      have h4 : π (seedPoint S _ ⟨(0, m), 0⟩) m = Base.upTo 1 := by
        change ((seedPoint S (fun _ ↦ False) ⟨(0, m), 0⟩).val.1 ()).2.val.2.1 0 m = _
        rw [seedPoint_snd_fst]
        exact Rows.unit_self (0, m) _
      refine le_trans ?_ (BoundedContinuousFunction.dist_coe_le_dist m)
      rw [h4, hm', dist_zero_right, norm_unit_one]⟩
    fun f x y ↦ by
      have h1 (x : A) : π (f x) = π x + π (f origin) := by
        change (vis () (f x).val).2.2.1 0 = _
        rw [hvis]
        rfl
      rw [h1 x, h1 y, dist_add_right]
  let m : MetricSpace A := metrizableSpaceMetric A
  refine ⟨A, m, ?_⟩
  exact
    { conn := { toNonempty := ⟨origin⟩ }
      sep := hsep
      unc := hun
      uh := uniquelyHomogeneous (hc p) ha
      abel := abelian (hc p) ha fun _ ↦ not_false
      exponent := fun f ↦ funext fun x ↦ sharp_ext fun _ ↦ by
        have h1 (n : ℕ) :
            vis () (f^[n] x).val = vis () x.val + (n : F) • vis () (f origin).val := by
          induction n with
          | zero => simp
          | succ n ih =>
            rw [iterate_succ_apply', hvis, ih, Nat.cast_succ, add_smul, one_smul, add_assoc]
        exact (h1 p).trans (by rw [hF, zero_smul, add_zero]; rfl)
      noCut := fun P Q a hP hQ hPQ h ↦ SharpGraphs.noCut (hc p) hP hQ hPQ h
      height := hheight }

end TopologyByExample.PrimePieces
