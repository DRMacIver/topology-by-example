/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerCells.Span
public import TopologyByExample.Spaces.MengerCells.Growth
public import TopologyByExample.Theorems.GraphInvolutions.Contacts

/-!
# Disjoint compact connections from the contacts of a connected cluster

Adjoin a connected span of the children of each box meeting a prescribed closed set.
The resulting closed connected set has all its other points in the interior frame of the
cluster. Using a different colour for each of two closed sets keeps the connections apart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

open MengerCurve
open GraphInvolutions

variable {n : ℕ} {s : Set (Vertex n)} {F D K : Set MengerCurve} {c : Bool}

private theorem attach {ι : Type} [Finite ι] (hK : IsConnected K) (t : Set ι)
    (L : ι → Set MengerCurve) (hL : ∀ i, IsConnected (L i))
    (h : ∀ i ∈ t, (K ∩ L i).Nonempty) : IsConnected (K ∪ ⋃ i ∈ t, L i) := by
  refine ⟨hK.nonempty.mono subset_union_left, ?_⟩
  induction t, t.toFinite using Set.Finite.induction_on with
  | empty => simpa using hK.isPreconnected
  | @insert i t _ _ ih =>
    rw [biUnion_insert, union_left_comm, union_comm]
    have h₁ := ih fun j hj ↦ h j (Or.inr hj)
    have h₂ : ((K ∪ ⋃ j ∈ t, L j) ∩ L i).Nonempty :=
      (h _ (mem_insert _ _)).mono (inter_subset_inter_left _ subset_union_left)
    exact h₁.union' h₂ (hL i).isPreconnected

/-- Current stage of a bridge. The selected boxes cover the target, all their anchors lie
in the connection so far and their interior frame is within the allowed region. -/
private def Stage (F D : Set MengerCurve) (c : Bool) (n : ℕ) (K : Set MengerCurve) : Prop :=
  IsCompact K ∧ IsConnected K ∧ K ⊆ D ∧
    ∃ s : Set (Vertex n), F ⊆ cluster n s ∧ inside s c ⊆ D ∧ Spans K s c

private theorem Stage.near (h : Stage F D c n K) (x : MengerCurve) (hx : x ∈ F) :
    ∃ y ∈ K, dist x y ≤ mesh n := by
  obtain ⟨_, _, _, s, hs, _, hsp⟩ := h
  obtain ⟨v, hv, hxv⟩ := mem_cluster.mp (hs hx)
  obtain ⟨u, hu⟩ := v.property
  exact ⟨_, hsp v hv u hu, box_dist hxv (anchor_box hu c)⟩

private theorem Stage.extend (h : Stage F D c n K) :
    ∃ K', Stage F D c (n + 1) K' ∧ K ⊆ K' ∧
      ∀ y ∈ K', y ∈ K ∨ ∃ x ∈ F, dist y x ≤ mesh n := by
  obtain ⟨hk, hconn, hsub, s, hs, hd, hsp⟩ := h
  let t := {v ∈ s | (cell n v ∩ F).Nonempty}
  let s' := parent ⁻¹' t
  choose L hL hL' hl hl' using fun v : Vertex n ↦
    compact_span (siblings_linked v) (siblings_nonempty v) c
  have htouch : ∀ v ∈ t, (K ∩ L v).Nonempty := fun v hv ↦ hsp.inter hv.1 (hl' v)
  have hint : inside s' c ⊆ D := by
    intro x hx
    apply hd
    refine ⟨hx.1, fun v hv ↦ ?_⟩
    obtain ⟨w, rfl, hw⟩ := (cell_children _ _).mp hv
    exact (hx.2 w hw).1
  have hcov : F ⊆ cluster (n + 1) s' := by
    intro x hx
    obtain ⟨v, hv, hxv⟩ := mem_cluster.mp (hs hx)
    obtain ⟨w, rfl, hw⟩ := (cell_children _ _).mp hxv
    exact mem_cluster.mpr ⟨w, ⟨hv, x, hxv, hx⟩, hw⟩
  refine ⟨K ∪ ⋃ v ∈ t, L v, ⟨hk.union (t.toFinite.isCompact_biUnion fun v _ ↦ hL v),
    attach hconn t L hL' htouch, union_subset hsub ?_, s', hcov, hint, ?_⟩,
    subset_union_left, ?_⟩
  · refine iUnion₂_subset fun v hv x hx ↦ hd ?_
    have he := hl v hx
    exact ⟨he.1, fun w hw ↦ (inside_parent he hw).symm ▸ hv.1⟩
  · intro w hw u hu
    exact Or.inr (mem_biUnion (show parent w ∈ t from hw)
      (hl' (parent w) w rfl u hu))
  · rintro y (hy | hy)
    · exact Or.inl hy
    obtain ⟨v, hv, hyv⟩ := mem_iUnion₂.mp hy
    obtain ⟨x, hx, hx'⟩ := hv.2
    exact Or.inr ⟨x, hx', box_dist (inside_siblings (hl v hyv)) hx⟩

/-- Any closed subset of a connected cluster is contained in a closed connected subset
of the cluster with all additional points in a prescribed interior frame. -/
theorem bridge (hs : (net n).Linked s) (hne : s.Nonempty) (hF : IsClosed F)
    (hsub : F ⊆ cluster n s) (c : Bool) :
    ∃ L, IsClosed L ∧ IsConnected L ∧ F ⊆ L ∧ L ⊆ F ∪ inside s c := by
  obtain ⟨K, hk, hconn, hsi, hsp⟩ := compact_span hs hne c
  refine grow hF (fun m ↦ Stage F (inside s c) c (n + m)) (fun m ↦ mesh (n + m)) ?_
    ⟨K, hk, hconn, hsi, s, hsub, Subset.rfl, hsp⟩ ?_ ?_
  · intro δ hδ
    obtain ⟨m, hm⟩ := mesh_small hδ
    exact ⟨m, fun i hi ↦ hm _ (by omega)⟩
  · intro _ _ h
    exact ⟨h.1.isClosed, h.2.1, h.2.2.1, Stage.near h⟩
  · exact fun _ _ h ↦ Stage.extend h

/-- The dual-box cluster is connected as it is the closed connection to itself. -/
theorem connected_cluster (hs : (net n).Linked s) (hne : s.Nonempty) :
    IsConnected (cluster n s) := by
  have hcl : IsClosed (cluster n s) := s.toFinite.isClosed_biUnion fun _ _ ↦ closed_box _ _
  obtain ⟨L, _, hL, h₁, h₂⟩ := bridge hs hne hcl Subset.rfl false
  exact (h₁.antisymm (h₂.trans (union_subset Subset.rfl inside_subset))).symm ▸ hL

private theorem outside {x : MengerCurve} (hx : x ∈ inside s c) :
    x ∉ cluster n sᶜ := by
  intro h
  obtain ⟨v, hv, hxv⟩ := mem_cluster.mp h
  exact hv (hx.2 v hxv)

/-- The disjoint bridge property for every connected union of dual boxes. -/
theorem bridges (hs : (net n).Linked s) (hne : s.Nonempty) :
    Bridges (cluster n s) (cluster n s ∩ cluster n sᶜ) := by
  intro A B hA hB ha hb hd
  have ha' := ha.trans inter_subset_left
  have hb' := hb.trans inter_subset_left
  obtain ⟨L, hl, hl', h₁, h₂⟩ := bridge hs hne hA ha' false
  obtain ⟨R, hr, hr', h₃, h₄⟩ := bridge hs hne hB hb' true
  refine ⟨L, R, hl, hr, hl', hr', h₁, h₃, h₂.trans (union_subset ha' inside_subset),
    h₄.trans (union_subset hb' inside_subset), disjoint_left.mpr ?_⟩
  intro x hx hy
  rcases h₂ hx with hx | hx <;> rcases h₄ hy with hy | hy
  · exact disjoint_left.mp hd hx hy
  · exact outside hy (ha hx).2
  · exact outside hx (hb hy).2
  · exact disjoint_left.mp disjoint_frames hx.1 hy.1

end TopologyByExample.MengerCells
