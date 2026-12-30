/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Cube
public import TopologyByExample.Theorems.ConeSquare.Gluing
import TopologyByExample.Theorems.ConeSquare.Height

/-!
# Shrinking by tilting the attached intervals

When an ambient homeomorphism can carry the top of a cylinder to a union of
projection fibres, reparametrization controls the height on each fibre.
Working in a late cube factor leaves any chosen finite prefix unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

/-- A compact metric version of the two controls in Bing's shrinking criterion. -/
def SmallFibres {X Y : Type*} [MetricSpace X] [MetricSpace Y] (p : X → Y) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ e : X ≃ₜ X, (∀ z, dist (p (e z)) (p z) < ε) ∧
    ∀ z w, p z = p w → dist (e z) (e w) < ε

/-- Choose a compatible metric on the countable product. -/
abbrev cubeMetric : MetricSpace Q := TopologicalSpace.metrizableSpaceMetric Q

attribute [local instance] cubeMetric

/-- A sufficiently long prefix controls any given positive error. -/
theorem prefix_control {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, ∀ q r : Q, (split n q).1 = (split n r).1 → dist q r < ε := by
  let F := fun n : ℕ ↦ {z : Q × Q | ε ≤ dist z.1 z.2 ∧ ∀ i < n, z.1 i = z.2 i}
  have hc (n) : IsClosed (F n) := by
    have hdist : IsClosed {z : Q × Q | ε ≤ dist z.1 z.2} :=
      isClosed_le continuous_const (continuous_fst.dist continuous_snd)
    refine hdist.inter (?_ : IsClosed {z : Q × Q | ∀ i < n, z.1 i = z.2 i})
    simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply i).comp continuous_fst)
        ((continuous_apply i).comp continuous_snd)
  have hd : Antitone F := fun _ _ h _ hz ↦ ⟨hz.1, fun i hi ↦ hz.2 i (hi.trans_le h)⟩
  by_contra! h
  have hn (n) : (F n).Nonempty := by
    obtain ⟨q, r, he, hr⟩ := h n
    refine ⟨(q, r), hr, fun i hi ↦ ?_⟩
    exact (split_prefix n q ⟨i, hi⟩).symm.trans
      ((congrFun he ⟨i, hi⟩).trans (split_prefix n r ⟨i, hi⟩))
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    F hd.directed_ge hn (fun n ↦ (hc n).isCompact) hc
  have he : z.1 = z.2 := funext fun i ↦ (mem_iInter.mp hz (i + 1)).2 i i.lt_succ_self
  have h' := (mem_iInter.mp hz 0).1
  rw [he, dist_self] at h'
  exact hε.not_ge h'

namespace Arm

variable {X : Type*} {A : Set X}

/-- The projection that forgets the attached interval. -/
def forget (A : Set X) (z : Arm A × Q) : X × Q := (z.1.val.1, z.2)

/-- Height on the cylinder, extended by zero to the foot. -/
def height (A : Set X) (z : Arm A × Q) : I := z.1.val.2

/-- Forgetting the height is continuous. -/
theorem continuous_forget [TopologicalSpace X] (A : Set X) : Continuous (forget A) := by
  unfold forget
  fun_prop

/-- The height is continuous. -/
theorem continuous_height [TopologicalSpace X] (A : Set X) : Continuous (height A) := by
  unfold height
  fun_prop

private def rescale [TopologicalSpace X] (A : Set X) (g : I ≃ₜ I) (hg : g 0 = 0) :
    Arm A ≃ₜ Arm A where
  toFun z := ⟨(z.val.1, g z.val.2), z.property.imp_left fun h ↦ (congrArg g h).trans hg⟩
  invFun z := ⟨(z.val.1, g.symm z.val.2), z.property.imp_left fun h ↦
    g.symm_apply_eq.mpr (h.trans hg.symm)⟩
  left_inv z := Subtype.ext (Prod.ext rfl (g.symm_apply_apply _))
  right_inv z := Subtype.ext (Prod.ext rfl (g.apply_symm_apply _))

private def splitOff [TopologicalSpace X] (A : Set X) (n : ℕ) :
    Arm A × Q ≃ₜ (Fin n → I) × Arm A × Q where
  toFun z := ((split n z.2).1, z.1, (split n z.2).2)
  invFun z := (z.2.1, (split n).symm (z.1, z.2.2))
  left_inv z := Prod.ext rfl ((split n).symm_apply_apply _)
  right_inv z := by
    change ((split n ((split n).symm _)).1, _, (split n ((split n).symm _)).2) = _
    rw [Homeomorph.apply_symm_apply]

variable [MetricSpace X]

/-- A tilt makes the top of the attached cylinder saturated for the
projection after an arbitrarily small change of the base coordinate. -/
def CanTilt (A : Set X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ e : Arm A × Q ≃ₜ Arm A × Q,
    (∀ z, dist (forget A (e z)).1 (forget A z).1 < ε) ∧
      ∀ z w, forget A (e z) = forget A (e w) → height A z = 1 → height A w = 1

private theorem tilt_tail (ht : CanTilt A) {ε : ℝ} (hε : 0 < ε) :
    ∃ e : Arm A × Q ≃ₜ Arm A × Q, (∀ z, dist (forget A (e z)) (forget A z) < ε) ∧
      ∀ z w, forget A (e z) = forget A (e w) → height A z = 1 → height A w = 1 := by
  obtain ⟨d, hd, hs⟩ := ht ε hε
  obtain ⟨n, hn⟩ := prefix_control hε
  let s := splitOff A n
  let e := s.trans (((Homeomorph.refl _).prodCongr d).trans s.symm)
  let a := fun z ↦ d (s z).2
  have ht' (z) : split n (e z).2 = ((s z).1, (a z).2) := (split n).apply_symm_apply _
  refine ⟨e, fun z ↦ ?_, fun z w he ↦ ?_⟩
  · rw [Prod.dist_eq, max_lt_iff]
    have hp := congrArg Prod.fst (ht' z)
    exact ⟨hd _, hn _ _ hp⟩
  · have hq := congrArg Prod.snd he
    have hf : split n (e z).2 = split n (e w).2 := congrArg (split n) hq
    rw [ht' z, ht' w] at hf
    have hx := congrArg Prod.fst he
    have hy := congrArg Prod.snd hf
    exact hs (s z).2 (s w).2 (Prod.ext hx hy)

/-- The two controls follow from a tilt by changing the height scale
and then applying the inverse homeomorphism. -/
theorem smallFibres [CompactSpace X] (hA : IsClosed A) (ht : CanTilt A) :
    SmallFibres (forget A) := by
  have : CompactSpace (Arm A) := compact hA
  intro ε hε
  obtain ⟨e, he, hs⟩ := tilt_tail ht (half_pos hε)
  obtain ⟨g, hg, hf⟩ := reparametrize_height (continuous_height A)
    ((continuous_forget A).comp e.continuous) hs hε
  let d := e.symm.trans ((rescale A g hg).prodCongr (Homeomorph.refl Q))
  have h (z) : dist (forget A (d z)) (forget A z) < ε / 2 := by
    have h' := he (e.symm z)
    rw [e.apply_symm_apply, dist_comm] at h'
    exact h'
  refine ⟨d, fun z ↦ (h z).trans (half_lt_self hε), fun z w hzw ↦ ?_⟩
  have hp : dist (forget A (d z)) (forget A (d w)) < ε := by
    have h' := h w
    rw [← hzw, dist_comm] at h'
    exact (dist_triangle _ _ _).trans_lt
      ((add_lt_add (h z) h').trans_eq (add_halves ε))
  rw [Prod.dist_eq, max_lt_iff] at hp
  rw [Prod.dist_eq, max_lt_iff, Subtype.dist_eq, Prod.dist_eq, max_lt_iff]
  refine ⟨⟨hp.1, hf (e.symm z) (e.symm w) ?_⟩, hp.2⟩
  rwa [comp_apply, comp_apply, e.apply_symm_apply, e.apply_symm_apply]

end Arm

end TopologyByExample.ConeSquare
