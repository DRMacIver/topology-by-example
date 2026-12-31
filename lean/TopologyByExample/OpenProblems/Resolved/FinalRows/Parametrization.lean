/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Characters
import TopologyByExample.OpenProblems.Resolved.FinalRows.Cantor
import TopologyByExample.OpenProblems.Resolved.FinalRows.Kronecker
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

/-!
# Cantor parameters for characters of countable groups

Equip the group of characters with the topology of pointwise convergence.
A nonempty open constraint on the Cantor parameters lets us vary the
characters over a nonempty open set. Restricting a character to the
summands is continuous and surjective, so the approximation lemma applies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

variable {G : Type} [AddCommGroup G]

private instance dualTopology (G : Type) [AddCommGroup G] :
    TopologicalSpace (G →+ UnitAddCircle) :=
  .induced DFunLike.coe inferInstance

private theorem dual_embedding (G : Type) [AddCommGroup G] :
    IsClosedEmbedding (fun χ : G →+ UnitAddCircle ↦ ⇑χ) := by
  refine ⟨⟨⟨rfl⟩, DFunLike.coe_injective⟩, ?_⟩
  have he : range (fun χ : G →+ UnitAddCircle ↦ ⇑χ) =
      ⋂ x : G, ⋂ y : G, {f : G → UnitAddCircle | f (x + y) = f x + f y} := by
    ext f
    simp only [mem_iInter, mem_ofPred_eq]
    constructor
    · rintro ⟨χ, rfl⟩ x y
      exact map_add χ x y
    · exact fun h ↦ ⟨AddMonoidHom.mk' f h, rfl⟩
  rw [he]
  exact isClosed_iInter fun x ↦ isClosed_iInter fun y ↦
    isClosed_eq (continuous_apply (x + y)) ((continuous_apply x).add (continuous_apply y))

private theorem continuous_eval (x : G) :
    Continuous fun χ : G →+ UnitAddCircle ↦ χ x :=
  (continuous_apply x).comp (dual_embedding G).continuous

private theorem eventually_hits {m : ℕ} {s : ℕ → G} (hs : MixedGroups.Regular m s)
    {t : UnitAddCircle} (ht : m • t = 0) {U : Set UnitAddCircle} (hu : U ∈ 𝓝 t)
    {V : Set (G →+ UnitAddCircle)} (ho : IsOpen V) (hne : V.Nonempty) :
    ∀ᶠ n in atTop, ∃ χ ∈ V, χ (s n) ∈ U := by
  obtain ⟨W, hw, rfl⟩ := (dual_embedding G).isInducing.isOpen_iff.mp ho
  obtain ⟨χ, hχ⟩ := hne
  obtain ⟨F, P, hp, hsub⟩ := isOpen_pi_iff.mp hw χ hχ
  have he : ∀ᶠ ε in 𝓝 (0 : ℝ), ∀ x ∈ F, Metric.ball (χ x) ε ⊆ P x :=
    (eventually_all_finset F).mpr fun x hx ↦
      eventually_ball_subset ((hp x hx).1.mem_nhds (hp x hx).2)
  obtain ⟨ε, ⟨hF, hU⟩, hε⟩ := ((he.and (eventually_ball_subset hu)).filter_mono
    (nhdsWithin_le_nhds (s := Ioi 0)) |>.and self_mem_nhdsWithin).exists
  filter_upwards [eventually_approximate hs ht χ F hε] with n hn
  obtain ⟨ψ, hψ, hψt⟩ := hn
  refine ⟨ψ, hsub (fun x hx ↦ hF x hx ?_), hU ?_⟩
  · rw [Metric.mem_ball, dist_eq_norm]
    exact hψ x hx
  · rwa [Metric.mem_ball, dist_eq_norm]

private theorem continuous_restrict (I A : Type) [AddCommGroup A] :
    Continuous (Finsupp.liftAddHom (α := I) (M := A) (N := UnitAddCircle)).symm := by
  apply continuous_pi
  intro i
  apply (dual_embedding A).continuous_iff.mpr
  exact continuous_pi fun x ↦ continuous_eval (Finsupp.single i x)

/-- A countable group has a Cantor parametrization of its characters with robust tests
on regular sequences in every direct sum of copies of the group. -/
public theorem characters (A : Type) [AddCommGroup A] [Countable A] : Nonempty (Characters A) := by
  have : CompactSpace (A →+ UnitAddCircle) := (dual_embedding A).compactSpace
  have : MetrizableSpace (A →+ UnitAddCircle) := (dual_embedding A).metrizableSpace
  obtain ⟨q, hq, hs, hl⟩ := cantor_parameters (A →+ UnitAddCircle)
  refine ⟨⟨q, fun a ↦ (continuous_eval a).comp hq, hs, ?_⟩⟩
  intro I m s hreg t ht U hu V hv hne
  let e := Finsupp.liftAddHom (α := I) (M := A) (N := UnitAddCircle)
  have hn := (hl V hv hne).preimage e.symm.surjective
  filter_upwards [eventually_hits hreg ht hu
    (isOpen_interior.preimage (continuous_restrict I A)) hn] with n hn'
  obtain ⟨χ, hχ, hχs⟩ := hn'
  obtain ⟨x, hx, he⟩ := interior_subset hχ
  refine ⟨x, hx, ?_⟩
  change e (fun i ↦ q (x i)) (s n) ∈ U
  change (fun i ↦ q (x i)) = e.symm χ at he
  rwa [he, e.apply_symm_apply]

end TopologyByExample.OpenProblems.Resolved.FinalRows
