/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Restriction
public import TopologyByExample.Forcing.Capture.Mixed.AlignLimit.Site
public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Long

/-!
# Agreement on model conditions at the supremum

Even when the supremum is not in the models, the graph formed
from names at that cut gives the right image of every condition
in the first model. At uncountable cofinality each condition
already occurs at a smaller common cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureAlignLimit

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CapturePairing CaptureAlignment CaptureFlow

variable {Λ : Layout M} {κ : ZFSet.{u}}

variable {s₀ : Setup Λ X}

namespace Site

variable (s : Site s₀)

/-- The partial graph at the supremum is available in that universe. -/
theorem internal_map : s.g₀ ∈ s.world.carrier :=
  graph_mem s.here s₀.pair.iso.left.1 s₀.pair.iso.right.1 s₀.pair.iso.map_mem

/-- The partial view at the supremum is also available. -/
theorem internal_model : s.T₀ ∈ s.world.carrier :=
  genericSubmodel_mem _ s₀.pair.iso.left.1 s.here

/-- The partial view is included in the final view. -/
theorem sub_model : s.T₀ ⊆ s.T :=
  view_sub (Λ.cut s.hσ s.endpoint.mem s.le) s.hg

/-- The order at the supremum as read at the endpoint. -/
theorem ambient_eq : (Λ.old s.hg s.hσ s.le).P = s.ambient.P := by
  rw [Λ.old_eq]
  rfl

private theorem same {hi : i ∈ Λ.δ} (hg : IsGeneric (Λ.hor hi) G)
    (hj : j ∈ Λ.δ) (hs : j ⊆ i) (he : j = i) (s₀ : Setup Λ X) :
    Λ.old hg hj hs = Λ.order hg ∧
      s₀.image ((Λ.cut hj hi hs).generic hg) = s₀.image hg := by
  subst j
  refine ⟨CaptureNoNew.old_here hg hs, ?_⟩
  unfold Setup.image
  rw [part_self hg.toIsFilter]

/-- The image of a model condition belongs to the limit order at the supremum,
and agrees with the action of the partial graph. -/
theorem image (hx : x ∈ s.U) :
    apply s.g x ∈ s.ambient.P ∧ apply s.g₀ x = apply s.g x := by
  obtain ⟨hp, hk⟩ := ZFSet.mem_inter.mp hx
  rw [← s.ambient_eq]
  rcases s.cases with he | hn
  · obtain ⟨ho, hh⟩ := same s.hg s.hσ s.le he s₀
    change s.g₀ = s.g at hh
    rw [ho, hh]
    exact ⟨(s₀.current s.hg s.endpoint).image hk hp, rfl⟩
  obtain ⟨j, hjk, hj, hv⟩ := s₀.base.earlier s.hg s.limit hn s₀.pair.iso.model₁ s₀.sub
    s.endpoint.left hp hk
  have hu := s.endpoint.before hj hjk
  have hs := (Λ.ord.mem s.endpoint.mem).subset_of_mem hj
  have hjs := (Λ.ord.mem s.hσ).subset_of_mem (s.cuts (ZFSet.mem_inter.mpr ⟨hjk, hj⟩))
  have h := CaptureNoNew.between (Λ.old_live s.hg hu.mem hs) (Λ.old_live s.hg s.hσ s.le)
    hu.mem s.hσ hjs
  refine ⟨h.sub ((s₀.old s.hg s.endpoint hu hs).image hk hv), ?_⟩
  obtain ⟨-, hb, -⟩ := s.transfer _ s.hg j hu.mem hs _ _ s₀.pair.iso.model₁ s₀.sub
    s.endpoint.left hu.left
  have hjg := (Λ.cut hu.mem s.endpoint.mem hs).generic s.hg
  have hp' := (s₀.iso hjg hu).pair_mem (hb _ hv hk)
  have c := Λ.cut hu.mem s.hσ hjs
  have hv' := graph_sub c s.here s₀.K s₀.N s₀.h
  rw [c.part_part] at hv'
  exact apply_sub (s₀.iso s.hg s.endpoint)
    (graph_sub (Λ.cut s.hσ s.endpoint.mem s.le) s.hg _ _ _) (hv' hp')

end Site

namespace Site

variable (s : Site s₀)

/-- Masterhood and alignment at a listed cut are the same in the final
and intermediate universes. -/
theorem event (n : ℕ) :
    aligned (s.far n) s.T s.g = aligned (s.old n) s.T₀ s.g₀ := by
  trans aligned (s.far n) s.T₀ s.g₀
  swap
  · rw [s.unchanged]
    rfl
  obtain ⟨-, hb, hm⟩ := s.transfer _ s.hg _ (s.common n).mem (s.below n) _ _
    s₀.pair.iso.model₁ s₀.sub s.endpoint.left (s.common n).left
  have c := Λ.cut (s.common n).mem s.hσ (s.inside n)
  have hv := view_sub c s.here (K := s₀.K)
  rw [c.part_part] at hv
  have hy (x) (hp : x ∈ (s.far n).P) (hx : x ∈ s.T) : x ∈ s.T₀ := hv (hb x hp hx)
  ext p
  rw [mem_aligned, mem_aligned]
  constructor
  · rintro ⟨hp, ha⟩
    refine ⟨master_down s.sub_model hy hp, fun x hx hv q hq hqx ↦ ?_⟩
    have hx' := s.sub_model hx
    rw [(s.image (ZFSet.mem_inter.mpr ⟨(s.far_cut n).sub hv, hx'⟩)).2]
    exact ha _ hx' hv _ hq hqx
  rintro ⟨hp, ha⟩
  refine ⟨(hm _).mp (master_down hv (fun x hx h ↦ hb _ hx (s.sub_model h)) hp),
    fun x hx hv q hq hqx ↦ ?_⟩
  rw [← (s.image (ZFSet.mem_inter.mpr ⟨(s.far_cut n).sub hv, hx⟩)).2]
  exact ha _ (hy _ hv hx) hv _ hq hqx

/-- Projections of conditions already present at the supremum agree. -/
theorem projection (n : ℕ) (hx : x ∈ s.ambient.P) :
    shadow (s.far n) (Λ.order s.hg) x = shadow (s.old n) s.ambient x := by
  rw [s.unchanged]
  exact ((s.cut n).later (W := (Λ.world s.hg).carrier)
    ((Λ.cut s.hσ s.endpoint.mem s.le).extension s.G)).shadow_later
    s.system_cut hx

/-- The choice event for a label. -/
abbrev choices (n : ℕ) := piece (s.old n) s.ambient s.T₀ s.g₀

/-- Choices can be computed in the intermediate universe. -/
theorem choices_eq (n : ℕ) (hx : x ∈ s.U) :
    piece (s.far n) (Λ.order s.hg) s.T s.g x = s.choices n x := by
  unfold choices piece
  rw [s.event, s.projection n (s.included hx), (s.image hx).2, s.projection n (s.image hx).1]

/-- The action is monotone on model conditions in the intermediate order. -/
theorem map_le (hx : x ∈ s.U) (hy : y ∈ s.U) (hl : s.ambient.Le x y) :
    s.ambient.Le (apply s.g₀ x) (apply s.g₀ y) := by
  rw [(s.image hx).2, (s.image hy).2]
  exact (s.system_cut.le (s.image hx).1 (s.image hy).1).mp
    ((s₀.current s.hg s.endpoint).le (ZFSet.mem_inter.mp hx).2 (ZFSet.mem_inter.mp hy).2
      (s.system_cut.mono hl))

end Site

end TopologyByExample.Forcing.CaptureAlignLimit
