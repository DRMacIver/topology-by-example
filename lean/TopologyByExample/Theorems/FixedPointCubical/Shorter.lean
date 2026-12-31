/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.FreeCap

/-!
# A strict decrease in the number of double curves

The new contacts are also old contacts and have not changed locally.
Consequently they form a union of old components, missing the chosen
one. No count of the number of faces created by surgery is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}
  {A B C D E Q V W : Set X} {j : X → X} {σ τ : Signs} {i : Axis}
  {u : Dir → Prop} {w : X → Pt}

theorem Mirror.decrease (h : Mirror π j) (hp : Sheet π)
    (hc : Crossing π S (j '' S) C) (hq : IsCompact Q)
    (ht : Trim S (j '' S) C Q) (hu : Q ⊆ S ∪ D)
    (hd : Disjoint D (j '' S)) (hf : Disjoint D (j '' D)) :
    (parts (Q ∩ j '' Q)).ncard < (parts (S ∩ j '' S)).ncard := by
  have h₁ (x : X) (hx : x ∈ Q) (hy : j x ∈ Q) : x ∈ S := by
    apply (hu hx).resolve_right
    intro hz
    rcases hu hy with hv | hv
    · exact disjoint_left.mp hd hz (h.mem.mpr hv)
    exact disjoint_left.mp hf hz (h.mem.mpr hv)
  have h₂ : Q ∩ j '' Q ⊆ S ∩ j '' S := by
    rintro x ⟨hx, hy⟩
    have he := h.mem.mp hy
    exact ⟨h₁ _ hx he, h.mem.mpr (h₁ _ he (by rwa [h.inv]))⟩
  have hn : Disjoint (Q ∩ j '' Q) C :=
    disjoint_left.mpr fun x hx ↦ (ht x ⟨hx.1, (h₂ hx).2⟩).2.1
  have he := hc.left.orthogonal.inter hc.right.orthogonal hp
  apply fewer (hq.isClosed.inter (hq.image h.continuous).isClosed)
    (he.parts_finite hp) hc.component hn h₂
  intro x hx
  have h₃ := (ht x ⟨hx.1, (h₂ hx).2⟩).2.2
  have h₄ := (ht (j x) ⟨h.mem.mp hx.2, h.mem_iff.mpr (h₂ hx).1⟩).2.2
  filter_upwards [h₃, h.continuous.continuousAt.eventually h₄] with y hy hz hu
  exact ⟨hy.mpr hu.1, h.mem.mpr (hz.mpr (h.mem.mp hu.2))⟩

theorem Mirror.shorten (h : Mirror π j) (hp : Sheet π) (ha : Fresh a)
    (hc : Cut π S (j '' S) C A B) (hk : Cut π (j '' S) S C D E)
    (he : D ∩ S = C) (hw : Side π S τ W) (hd : Beside (j '' S) C W D)
    (hv : Side π (j '' S) σ V) (hb : Beside S C V A)
    (hf : j '' C = C → V = j '' S ∪ (j '' W)ᶜ) (ho : parity π a (A ∪ D) ≠ 0) :
    ∃ Q, Sphere π Q ∧ parity π a Q ≠ 0 ∧
      (parts (Q ∩ j '' Q)).ncard < (parts (S ∩ j '' S)).ncard := by
  have hs := hc.crossing.left
  have ht := hc.crossing.right
  obtain ⟨w, hu, hg, -⟩ := guarded_push hp ha hs.orthogonal ht.orthogonal hc.crossing.trans σ
    isClosed_empty (disjoint_empty _)
  have hm := hc.cap hk hp he hv hw hb hd
  have h₁ := hm.sphere hp hu hs.orthogonal ht.orthogonal hs.injective ht.injective
  have h₂ := hg.parity hp hu.field hm.compact
  have h₃ := hu.trim hp hc hv hb hk.split.subset
  have h₄ := h.free_cap hp hk he hw hd hv hf hu
  obtain ⟨t, hq, hq', hq'', hl⟩ := (h₁.and (h₂.and (h₃.and h₄))).exists
  exact ⟨_, hq, hq'.trans_ne ho, h.decrease hp hc.crossing hq.compact hq''.1
    hq''.2.1 hq''.2.2 hl⟩

end TopologyByExample.FixedPointIndex.Cubical
